package com.jichi.ob.api;

import android.util.Log;

import java.lang.reflect.Method;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * 9.8.5 登录自愈桥（修6）。
 *
 * 触发面：打开 App（kick）、一键检测（clearOnInvalid 失效分支）、同步前（kickSync）。
 * 规则：
 *  - 30 分钟冷却：按平台记「上次尝试」时间，冷却内不再尝试（失败保账号密码、不连环重试）；
 *  - 佳明完全不参与（不增加登录尝试，不碰 9.8.3 账号×区域冷却/429/fatal 通道）；
 *  - 失败只记 markReloginFail，绝不清理账号密码；
 *  - 成功写回 token/user_id，计数如实（检测内自愈成功计入「刷新」并从「失效」扣除）。
 */
public final class AutoHeal {
    private static final String TAG = "AutoHeal";
    private static final long COOLDOWN_MS = 30L * 60L * 1000L;

    private static volatile Object mainRef;
    private static final ConcurrentHashMap<String, Long> LAST_ATTEMPT = new ConcurrentHashMap<>();
    private static final AtomicInteger CHECK_HEALED = new AtomicInteger();
    private static final ConcurrentHashMap<String, Boolean> HEALED_NAMES = new ConcurrentHashMap<>();

    private AutoHeal() {
    }

    /** 打开 App 埋点（onCreate，prefs 与各 Api 初始化之后）：记录 main 并后台自愈一轮。 */
    public static void kick(Object main) {
        kick(main, 0);
    }

    /** 打开 App 埋点（兼容双参旧签名）。 */
    public static void kick(final Object main, int flags) {
        mainRef = main;
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                healAll("App启动");
            }
        }, "autoheal-kick");
        t.setDaemon(true);
        t.start();
    }

    /** 同步前埋点（runTask/startSync 入口）：同步开跑前把能恢复的登录先恢复（同步等待完成，无轮询竞态）。 */
    public static void kickSync(Object main) {
        mainRef = main;
        healAll("同步前");
    }

    /** 一键检测失效分支（clearOnInvalid cond_53 与 checkAllLogins cond_55 共用，修6①）：
     *  平台已判失效，直接用保存账号密码重登一次，成功计入「刷新」并从「失效」扣除。 */
    public static void tryHealFromCheck(Object prefs, Object ds) {
        String name = enumName(ds);
        if (name == null || name.contains("GARMIN")) {
            return;
        }
        // 五轮：同一轮检测内每平台最多一次自愈尝试（clearOnInvalid 与 cond_55 两处入口去重，防连环重试）
        if (!ATTEMPTED.add(name)) {
            Log.i(TAG, "↩️ " + name + " 本轮检测已尝试过自愈，跳过重复尝试（防连环重试）");
            return;
        }
        if (healOne(prefs, name, "检测自愈", true) == R_OK) {
            CHECK_HEALED.incrementAndGet();
            HEALED_NAMES.put(name, Boolean.TRUE);
        }
    }

    /** 本轮检测内已尝试自愈的平台（resetCheckHealed 清空）。 */
    private static final java.util.Set<String> ATTEMPTED =
            java.util.Collections.newSetFromMap(new ConcurrentHashMap<String, Boolean>());

    /** 检测内自愈成功数（供检测汇总把该数计入「刷新成功」、从「失效」扣除，修掉永远 0 刷新）。 */
    public static int getCheckHealed() {
        return CHECK_HEALED.get();
    }

    public static void resetCheckHealed() {
        CHECK_HEALED.set(0);
        HEALED_NAMES.clear();
        ATTEMPTED.clear();
    }

    /** 检测汇总前把自愈成功的平台从失效名单移除（已恢复的不算失效）。
     *  五轮：返回实际从失效名单里移除的条数——汇总端只用这个数去扣失效/加刷新，
     *  绝不拿 getCheckHealed()（含 cond_55 未计入失效的平台）去扣别人家的失效数。 */
    public static int dropHealed(java.util.List list) {
        int removed = 0;
        try {
            if (list == null || HEALED_NAMES.isEmpty()) {
                return 0;
            }
            java.util.Iterator<?> it = list.iterator();
            while (it.hasNext()) {
                Object o = it.next();
                String n = (o instanceof Enum) ? ((Enum<?>) o).name() : String.valueOf(o);
                if (HEALED_NAMES.containsKey(n)) {
                    it.remove();
                    removed++;
                }
            }
            if (removed > 0) {
                Log.i(TAG, "🧮 检测自愈: 从失效名单移除 " + removed + " 个平台（自愈成功总数" + CHECK_HEALED.get() + "）");
            }
        } catch (Throwable ignored) {
        }
        return removed;
    }

    private static final int R_OK = 1;
    private static final int R_COOL = 2;
    private static final int R_SKIP = 3;
    private static final int R_FAIL = 0;
    /** 五轮：token 探活有效——不重登、不烧冷却（单独计数，绝不合进「无凭证跳过」充数）。 */
    private static final int R_VALID = 4;

    private static void healAll(String scene) {
        try {
            Object prefs = UploadPipeline.prefsOfPublic(mainRef);
            if (prefs == null) {
                Log.w(TAG, "⚠️ prefs 未就绪，跳过自愈（" + scene + "）");
                return;
            }
            String[] plats = {"CODOON", "KEEP", "KOMOT", "ZEPP", "MYWHOOSH", "ZWIFT"};
            int ok = 0, fail = 0, cool = 0, skip = 0, valid = 0;
            for (String p : plats) {
                int r = healOne(prefs, p, scene, false);
                if (r == R_OK) {
                    ok++;
                } else if (r == R_COOL) {
                    cool++;
                } else if (r == R_VALID) {
                    valid++;
                } else if (r == R_SKIP) {
                    skip++;
                } else {
                    fail++;
                }
            }
            Log.i(TAG, "🩺 自愈汇总（" + scene + "）: 成功" + ok + " / 失败" + fail
                    + " / 冷却跳过" + cool + " / 有效跳过" + valid + " / 无凭证跳过" + skip);
        } catch (Throwable e) {
            Log.w(TAG, "⚠️ 自愈异常: " + e);
        }
    }

    /** 单平台自愈（修6②二轮）：先判 token 有效性（getUsername 探活），有效不登录、不烧冷却；
     *  无保存账号密码跳过不烧冷却；仅确认失效才烧 30 分钟冷却并用保存账号密码重登（失败保账号密码）。 */
    private static int healOne(Object prefs, String plat, String scene) {
        return healOne(prefs, plat, scene, false);
    }

    private static int healOne(Object prefs, String plat, String scene, boolean knownInvalid) {
        if (plat.contains("GARMIN")) {
            return R_SKIP;
        }
        Long last = LAST_ATTEMPT.get(plat);
        if (last != null && System.currentTimeMillis() - last < COOLDOWN_MS) {
            Log.i(TAG, "⏳ " + plat + " 自愈冷却中（30分钟），跳过（" + scene + "）");
            return R_COOL;
        }
        String cap = camel(plat);
        String acc = str(invokeNoArg(prefs, "get" + cap + "Account"));
        String pwd = str(invokeNoArg(prefs, "get" + cap + "Password"));
        if (acc.length() == 0 || pwd.length() == 0) {
            // 修6②：无保存账号密码跳过时不烧 30 分钟冷却
            Log.i(TAG, "➡️ " + plat + " 无保存账号密码，跳过自愈（不烧冷却）（" + scene + "）");
            return R_SKIP;
        }
        Object api = apiOf(plat);
        if (api == null) {
            // Api 实例还没建好不算尝试，不烧冷却
            Log.w(TAG, "⚠️ " + plat + " Api 实例不可得，跳过自愈（不计尝试）");
            return R_SKIP;
        }
        if (!knownInvalid) {
            // 修6②：先探活——token 有效就不登录、不烧冷却（禁止每次冷启动/同步前无条件直登）
            if (probeValid(api, plat, cap, prefs)) {
                Log.i(TAG, "✅ " + plat + " token 有效，无需重登（" + scene + "）");
                return R_VALID;
            }
            Log.w(TAG, "🔎 " + plat + " token 探活判定失效，进入保存账号密码重登（" + scene + "）");
        }
        LAST_ATTEMPT.put(plat, System.currentTimeMillis());
        try {
            Object loginResult = callSuspend(api, "login", acc, pwd);
            if (loginResult == null) {
                markFail(prefs, plat);
                Log.w(TAG, "❌ " + plat + " 自愈重登失败，保留账号密码，30 分钟内不连环重试（" + scene + "）");
                return R_FAIL;
            }
            // 修2(五轮)：写回按平台补齐（Zepp appToken 先判 error；MyWhoosh whooshId/refreshToken；Zwift playerId/refreshToken）
            if (!writeback(prefs, plat, cap, loginResult)) {
                markFail(prefs, plat);
                Log.w(TAG, "❌ " + plat + " 重登返回不可用结果（写回失败），保留账号密码（" + scene + "）");
                return R_FAIL;
            }
            clearFail(prefs, plat);
            Log.i(TAG, "✅ " + plat + " 自愈重登成功，token 已写回（" + scene + "）");
            return R_OK;
        } catch (Throwable e) {
            markFail(prefs, plat);
            Log.w(TAG, "❌ " + plat + " 自愈异常，保留账号密码: " + e);
            return R_FAIL;
        }
    }

    /** 修6②(五轮)：token 有效性探活。
     *  六平台 getUsername 全是 suspend（参数末尾跟 Continuation），反射 getMethod(非 suspend 签名) 永远找不到、
     *  旧实现恒 false → healAll 无条件直登。这里改走与 login 同形的 callSuspend：
     *  Codoon(token,uid)、Komoot(email,token) 双参，Keep/Zepp/MyWhoosh/Zwift 单参 token。 */
    private static boolean probeValid(Object api, String plat, String cap, Object prefs) {
        try {
            String token = str(invokeNoArg(prefs, "get" + cap + "Token"));
            if (token.length() == 0) {
                Log.i(TAG, "🔍 " + plat + " 无保存 token，探活直接判失效");
                return false;
            }
            Object uname;
            try {
                if ("CODOON".equals(plat)) {
                    uname = callSuspend(api, "getUsername", token,
                            str(invokeNoArg(prefs, "get" + cap + "UserId")));
                } else if ("KOMOT".equals(plat)) {
                    uname = callSuspend(api, "getUsername",
                            str(invokeNoArg(prefs, "get" + cap + "Account")), token);
                } else {
                    uname = callSuspend(api, "getUsername", token);
                }
            } catch (Throwable e) {
                Log.w(TAG, "⚠️ " + plat + " 探活调用异常，按失效处理: " + e);
                return false;
            }
            String u = str(uname);
            Log.i(TAG, "🔍 " + plat + " 探活 getUsername 结果: " + (u.length() > 0 ? "有效" : "空/无效"));
            return u.length() > 0;
        } catch (Throwable e) {
            return false;
        }
    }

    private static void markFail(Object prefs, String plat) {
        try {
            Object d = dsConst(plat);
            if (d != null) {
                prefs.getClass().getMethod("markReloginFail",
                        Class.forName("com.jichi.ob.model.DataSource")).invoke(prefs, d);
            }
        } catch (Throwable ignored) {
        }
    }

    private static void clearFail(Object prefs, String plat) {
        try {
            Object d = dsConst(plat);
            if (d != null) {
                prefs.getClass().getMethod("clearReloginFail",
                        Class.forName("com.jichi.ob.model.DataSource")).invoke(prefs, d);
            }
        } catch (Throwable ignored) {
        }
    }

    /** 修2(五轮)：按平台写回真实凭据字段（对齐 PrefsManager 实际 save 方法与各 LoginResult 字段）。
     *  返回 false = 登录结果不可用（如 Zepp 带 error、主 token 为空），不得计成功。 */
    private static boolean writeback(Object prefs, String plat, String cap, Object loginResult) {
        try {
            if ("ZEPP".equals(plat)) {
                String err = firstStr(loginResult, "getError");
                if (err.length() > 0 && !"null".equals(err)) {
                    Log.w(TAG, "❌ ZEPP 登录结果带 error，按失败处理（不打原文，error长度" + err.length() + "）");
                    return false;
                }
                String appToken = firstStr(loginResult, "getAppToken", "getToken");
                if (appToken.length() == 0) {
                    return false;
                }
                save(prefs, "saveZeppToken", appToken);
                save(prefs, "saveZeppUserId", firstStr(loginResult, "getUserId"));
                return true;
            }
            if ("MYWHOOSH".equals(plat)) {
                String token = firstStr(loginResult, "getToken");
                if (token.length() == 0) {
                    return false;
                }
                save(prefs, "saveMywhooshToken", token);
                save(prefs, "saveMywhooshWhooshId", firstStr(loginResult, "getWhooshId"));
                save(prefs, "saveMywhooshRefreshToken", firstStr(loginResult, "getRefreshToken"));
                return true;
            }
            if ("ZWIFT".equals(plat)) {
                String token = firstStr(loginResult, "getToken");
                if (token.length() == 0) {
                    return false;
                }
                save(prefs, "saveZwiftToken", token);
                save(prefs, "saveZwiftPlayerId", firstStr(loginResult, "getPlayerId"));
                save(prefs, "saveZwiftRefreshToken", firstStr(loginResult, "getRefreshToken"));
                return true;
            }
            // CODOON / KEEP / KOMOT
            String token = firstStr(loginResult, "getToken", "getAccessToken");
            if (token.length() == 0) {
                return false;
            }
            save(prefs, "save" + cap + "Token", token);
            save(prefs, "save" + cap + "UserId", firstStr(loginResult, "getUserId", "getUid"));
            save(prefs, "save" + cap + "RefreshToken", firstStr(loginResult, "getRefreshToken"));
            return true;
        } catch (Throwable e) {
            Log.w(TAG, "写回异常: " + e);
            return false;
        }
    }

    private static void save(Object prefs, String setter, String value) {
        if (prefs == null || value == null || value.length() == 0 || "null".equals(value)) {
            return;
        }
        try {
            prefs.getClass().getMethod(setter, String.class).invoke(prefs, value);
        } catch (Throwable ignored) {
        }
    }

    private static String firstStr(Object o, String... methods) {
        for (String m : methods) {
            String s = str(invokeNoArg(o, m));
            if (s.length() > 0) {
                return s;
            }
        }
        return "";
    }

    private static Object apiOf(String plat) {
        String[][] accs = {
                {"CODOON", "access$getCodoonApi$p"},
                {"KEEP", "access$getKeepApi$p"},
                {"KOMOT", "access$getKomootApi$p"},
                {"ZEPP", "access$getZeppApi$p"},
                {"MYWHOOSH", "access$getMywhooshApi$p"},
                {"ZWIFT", "access$getZwiftApi$p"},
        };
        for (String[] a : accs) {
            if (a[0].equals(plat)) {
                try {
                    Method m = Class.forName("com.jichi.ob.MainActivity")
                            .getMethod(a[1], Class.forName("com.jichi.ob.MainActivity"));
                    return m.invoke(null, mainRef);
                } catch (Throwable e) {
                    return null;
                }
            }
        }
        return null;
    }

    /** DataSource 枚举常量反查（按枚举名取公有静态字段）。 */
    private static Object dsConst(String plat) {
        try {
            return Class.forName("com.jichi.ob.model.DataSource").getField(plat).get(null);
        } catch (Throwable e) {
            return null;
        }
    }

    private static Object callSuspend(Object api, String method, String... args) throws Exception {
        Method found = null;
        for (Method m : api.getClass().getDeclaredMethods()) {
            if (m.getName().equals(method) && m.getParameterTypes().length == args.length + 1) {
                found = m;
                break;
            }
        }
        if (found == null) {
            return null;
        }
        found.setAccessible(true);
        UploadPipeline.BlockCont cont = new UploadPipeline.BlockCont();
        Object[] all = new Object[args.length + 1];
        System.arraycopy(args, 0, all, 0, args.length);
        all[args.length] = cont;
        Object r = found.invoke(api, all);
        if (r == kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
            return cont.await();
        }
        return UploadPipeline.unwrap(r);
    }

    /** 修7：枚举 KOMOT ↔ PrefsManager getKomootXxx（双 o）特判。 */
    private static String camel(String enumName) {
        if ("KOMOT".equals(enumName)) {
            return "Komoot";
        }
        String lower = enumName.toLowerCase();
        return Character.toUpperCase(lower.charAt(0)) + lower.substring(1);
    }

    private static String enumName(Object ds) {
        try {
            if (ds instanceof Enum) {
                return ((Enum<?>) ds).name();
            }
            return String.valueOf(ds);
        } catch (Throwable e) {
            return null;
        }
    }

    private static String str(Object o) {
        return (o == null) ? "" : String.valueOf(o);
    }

    private static Object invokeNoArg(Object target, String method, Object... args) {
        if (target == null) {
            return null;
        }
        try {
            Class<?>[] sig = new Class<?>[args.length];
            for (int i = 0; i < args.length; i++) {
                sig[i] = args[i] == null ? Object.class : args[i].getClass();
            }
            Method m = target.getClass().getMethod(method, sig);
            return m.invoke(target, args);
        } catch (Throwable e) {
            return null;
        }
    }
}
