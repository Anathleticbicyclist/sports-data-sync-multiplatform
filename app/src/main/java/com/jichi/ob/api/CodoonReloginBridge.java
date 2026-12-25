package com.jichi.ob.api;

import android.util.Log;

import java.lang.reflect.Method;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.EmptyCoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;

/**
 * 9.8.5 咕咚自动重登桥（③）：替换 CodoonApi.reLoginIfNeeded 的调用点。
 * - 内存 lastMobile/lastPassword 为空时回落到保存的 codoon_account/codoon_password；
 * - 登录成功后把新 token/user_id 写回保存键，并把 lastMobile/lastPassword 对齐保存账号；
 * - 失败保留账号密码，返回 null（与原 reLoginIfNeeded 语义一致），不连环重试。
 */
public final class CodoonReloginBridge {
    private static final String TAG = "Credo";

    private CodoonReloginBridge() {
    }

    /** 与 reLoginIfNeeded 同形（同参同返回），非 suspend 版本。 */
    public static Object relogin(Object codoonApi, Object ignoredCont) {
        try {
            String mobile = fieldStr(codoonApi, "lastMobile");
            String password = fieldStr(codoonApi, "lastPassword");
            Object prefs = prefs();
            if (prefs == null) {
                Log.w(TAG, "咕咚自动重登：无法获取 PrefsManager");
                return null;
            }
            boolean fellBack = false;
            if (isEmpty(mobile)) {
                mobile = getterStr(prefs, "getCodoonAccount");
                fellBack = true;
            }
            if (isEmpty(password)) {
                password = getterStr(prefs, "getCodoonPassword");
                fellBack = true;
            }
            if (isEmpty(mobile) || isEmpty(password)) {
                Log.w(TAG, "咕咚无保存账号密码，跳过自动重登");
                return null;
            }
            // lastMobile/lastPassword 与保存账号对齐（③要求）
            try {
                Method rc = codoonApi.getClass().getMethod("restoreCredentials", String.class, String.class);
                rc.invoke(codoonApi, mobile, password);
            } catch (Throwable e) {
                setField(codoonApi, "lastMobile", mobile);
                setField(codoonApi, "lastPassword", password);
            }
            Log.i(TAG, (fellBack ? "咕咚用保存账号密码自动重登中（已对齐 lastMobile）" : "咕咚用内存凭据自动重登中"));

            Method login = codoonApi.getClass().getMethod("login", String.class, String.class,
                    Class.forName("kotlin.coroutines.Continuation"));
            Object rel = awaitSuspend(login, codoonApi, mobile, password);
            if (rel == null) {
                Log.w(TAG, "咕咚自动重登未取得登录结果（保留账号密码，不连环重试）");
                return null;
            }
            String token = invokeStr(rel, "getToken");
            String uid = invokeStr(rel, "getUserId");
            if (isEmpty(token)) {
                Log.w(TAG, "咕咚自动重登返回空 token，不写回");
                return rel;
            }
            Object p2 = prefs;
            tryInvoke1(p2, "saveCodoonToken", token);
            if (!isEmpty(uid)) {
                tryInvoke1(p2, "saveCodoonUserId", uid);
                setField(codoonApi, "lastUserId", uid);
            }
            try {
                String rt = invokeStr(rel, "getRefreshToken");
                if (!isEmpty(rt)) {
                    tryInvoke1(p2, "saveCodoonRefreshToken", rt);
                }
            } catch (Throwable ignored) {
            }
            Log.i(TAG, "咕咚自动重登成功，token/user_id 已写回保存键（不打印内容）");
            return rel;
        } catch (Throwable e) {
            Log.w(TAG, "咕咚自动重登失败（保留账号密码，不连环重试）: " + e);
            return null;
        }
    }

    // ---------------- 内部实现 ----------------

    private static Object prefs() {
        try {
            Class<?> at = Class.forName("android.app.ActivityThread");
            Object app = at.getMethod("currentApplication").invoke(null);
            if (app == null) {
                return null;
            }
            Class<?> pm = Class.forName("com.jichi.ob.util.PrefsManager");
            ConstructorCtor:
            for (java.lang.reflect.Constructor<?> ctor : pm.getConstructors()) {
                if (ctor.getParameterTypes().length == 1) {
                    return ctor.newInstance(app);
                }
            }
            return null;
        } catch (Throwable e) {
            return null;
        }
    }

    private static Object awaitSuspend(Method m, Object receiver, Object... args) throws Exception {
        BlockCont cont = new BlockCont();
        Object[] all = new Object[args.length + 1];
        System.arraycopy(args, 0, all, 0, args.length);
        all[args.length] = cont;
        Object r = m.invoke(receiver, all);
        if (r == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
            return cont.await();
        }
        // 修8：解包 Result$Failure，绝不把 Failure 对象返回调用方（调用方 check-cast LoginResult 会 ClassCastException）
        return UploadPipeline.unwrap(r);
    }

    private static final class BlockCont implements Continuation<Object> {
        private final CountDownLatch latch = new CountDownLatch(1);
        private volatile Object result;

        @Override
        public CoroutineContext getContext() {
            return EmptyCoroutineContext.INSTANCE;
        }

        @Override
        public void resumeWith(Object value) {
            result = value;
            latch.countDown();
        }

        Object await() throws Exception {
            if (!latch.await(2, TimeUnit.MINUTES)) {
                throw new RuntimeException("咕咚重登桥等待超时");
            }
            // 修8：失败结果解包后抛出，relogin() 外层 catch 转成 null 返回（调用方正常失败分支）
            return UploadPipeline.unwrap(result);
        }
    }

    private static String fieldStr(Object o, String name) {
        try {
            java.lang.reflect.Field f = o.getClass().getDeclaredField(name);
            f.setAccessible(true);
            Object v = f.get(o);
            return v == null ? null : v.toString();
        } catch (Throwable e) {
            return null;
        }
    }

    private static void setField(Object o, String name, String value) {
        try {
            java.lang.reflect.Field f = o.getClass().getDeclaredField(name);
            f.setAccessible(true);
            f.set(o, value);
        } catch (Throwable ignored) {
        }
    }

    private static String getterStr(Object prefs, String name) {
        try {
            Method m = prefs.getClass().getMethod(name);
            Object v = m.invoke(prefs);
            return v == null ? null : v.toString();
        } catch (Throwable e) {
            return null;
        }
    }

    private static String invokeStr(Object o, String name) {
        try {
            Method m = o.getClass().getMethod(name);
            Object v = m.invoke(o);
            return v == null ? null : v.toString();
        } catch (Throwable e) {
            return null;
        }
    }

    private static boolean tryInvoke1(Object prefs, String name, String arg) {
        try {
            Method m = prefs.getClass().getMethod(name, String.class);
            m.invoke(prefs, arg);
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static boolean isEmpty(String s) {
        return s == null || s.isEmpty();
    }
}
