package com.jichi.ob.api;

import android.util.Log;

import java.lang.reflect.Method;
import java.util.Locale;

/**
 * 9.8.5 失效清理与手动登录写回桥（①② + 修7/修9）。
 *
 * ① 失效清理只清 token/user_id（含 refresh token），保留账号与密码；
 *    修8(二轮)：该范围仅限登录自愈六平台（咕咚/Zepp/Komoot/Keep/MyWhoosh/Zwift）；
 *    其余平台（行者/iGPSPORT/Strava 等）恢复基线 clearCredential 全量清理，不改范围外行为；
 *    手动退出登录不走本桥，仍走 clearCredential 全清。
 * 修7：枚举 KOMOT ↔ PrefsManager getKomootXxx（双 o）特判，失效清理与回写两处对齐。
 * ② 手动登录密码一致性比对只打「保存密码与本次输入一致/不一致」，禁止打印哈希/长度/内容。
 * 修9：网页登录仅在登录成功（detected=true）时提示未更新保存密码（smali 条件已改）。
 * 修6：失效清理后触发 AutoHeal 自愈一次（30 分钟冷却，佳明除外）。
 */
public final class CredentialKeeper {
    private static final String TAG = "CredKeeper";

    private CredentialKeeper() {
    }

    /**
     * 失效清理（checkAllLogins 失效分支同形替换 clearCredential）：
     * 只清 token/user_id/refresh_token，账号与保存密码原样保留；随后尝试自愈重登一次。
     */
    public static void clearOnInvalid(Object prefs, Object ds) {
        String plat = safeName(ds);
        String key = camel(plat);
        // 修8(二轮)：恢复基线清理范围——只有登录自愈六平台（咕咚/Keep/Zepp/Komoot/MyWhoosh/Zwift）
        // 走「只清 token 系 + 自愈」；其余平台（行者/iGPSPORT/Strava/两步路/迈金/Suunto/Bryton/城际/本地目录等）
        // 原样调用 PrefsManager.clearCredential(DataSource) 基线全量清理（旧 cookie/session 不残留），不触发自愈。
        if (!isHealSix(plat)) {
            try {
                Method m = prefs.getClass().getDeclaredMethod("clearCredential",
                        Class.forName("com.jichi.ob.model.DataSource"));
                m.setAccessible(true);
                m.invoke(prefs, ds);
                Log.i(TAG, "失效清理完成: 平台=" + plat + " 基线全量清理 clearCredential（与基线行为一致）");
            } catch (Throwable e) {
                Log.w(TAG, "失效清理异常: " + e);
            }
            return;
        }
        // 只清 token 系（token / userId / refreshToken），绝不动账号与密码
        int cleared = 0;
        if (tryInvoke1(prefs, "save" + key + "Token", "")) {
            cleared++;
        }
        if (tryInvoke1(prefs, "save" + key + "UserId", "")) {
            cleared++;
        }
        tryInvoke1(prefs, "save" + key + "RefreshToken", "");
        Log.i(TAG, "失效清理完成: 平台=" + plat + " 仅清 token/user_id（清理项" + cleared + "），保留账号与保存密码");
        // 修6：检测自愈（失败保账号密码、30 分钟冷却、不连环重试；佳明不参与）
        try {
            AutoHeal.tryHealFromCheck(prefs, ds);
        } catch (Throwable e) {
            Log.w(TAG, "失效清理后自愈异常: " + e);
        }
    }

    /** 修8(二轮)：登录自愈六平台判定（Komoot 枚举名是 KOMOT）。 */
    private static boolean isHealSix(String name) {
        return "CODOON".equals(name) || "KEEP".equals(name) || "ZEPP".equals(name)
                || "KOMOT".equals(name) || "MYWHOOSH".equals(name) || "ZWIFT".equals(name);
    }

    /** 手动登录密码比对：只打「保存密码与本次输入一致/不一致」。 */
    public static void logPasswordCompare(Object prefs, String plat, String inputPassword) {
        try {
            String key = camel(plat);
            String saved = firstString(prefs, "get" + key + "Password");
            boolean same = saved != null && saved.equals(inputPassword);
            Log.i(TAG, "手动登录密码比对[" + plat + "]: 保存密码与本次输入" + (same ? "一致" : "不一致"));
        } catch (Throwable e) {
            Log.w(TAG, "密码比对异常: " + e);
        }
    }

    /** 佳明中国表单登录密码比对（寄存器友好封装）。 */
    public static void logCompareGarminCn(Object prefs, String inputPassword) {
        logPasswordCompare(prefs, "GARMIN_CN", inputPassword);
    }

    /** 佳明国际表单登录密码比对（寄存器友好封装）。 */
    public static void logCompareGarminCom(Object prefs, String inputPassword) {
        logPasswordCompare(prefs, "GARMIN_COM", inputPassword);
    }

    private static volatile long formSavedAt;

    /** 表单登录成功路径标记（此后紧接的 detected=true 不弹网页登录提示）。 */
    public static void noteFormLogin() {
        formSavedAt = System.currentTimeMillis();
    }

    /**
     * 检测成功的统一钩子（修9：smali 侧已改为仅 detected=true 才调用本方法）：
     * 仅密码类平台的网页登录成功才提示；表单登录刚写回密码的不提示。
     */
    public static void onWebLoginDetected(Object activity) {
        try {
            if (System.currentTimeMillis() - formSavedAt < 10000L) {
                return;
            }
            String loginType = null;
            try {
                Method m = Class.forName("com.jichi.ob.ui.LoginWebActivity")
                        .getMethod("access$getLoginType$p", Class.forName("com.jichi.ob.ui.LoginWebActivity"));
                Object v = m.invoke(null, activity);
                loginType = v == null ? null : v.toString();
            } catch (Throwable ignored) {
            }
            String t = loginType == null ? "" : loginType.toUpperCase(Locale.ROOT);
            // 修7：KOMOT/KOMOOT 两种写法都认
            if (t.contains("GARMIN") || t.contains("CODOON") || t.contains("KEEP") || t.contains("ZEPP")
                    || t.contains("KOMOT") || t.contains("MYWHOOSH") || t.contains("ZWIFT")
                    || t.contains("WAHOO") || t.contains("GIANT")) {
                showToast((android.content.Context) activity,
                        "网页登录未更新保存的登录密码，建议用表单登录一次以更新保存密码");
            }
        } catch (Throwable ignored) {
        }
    }

    private static void showToast(final android.content.Context ctx, final String msg) {
        new android.os.Handler(android.os.Looper.getMainLooper()).post(new Runnable() {
            @Override
            public void run() {
                try {
                    android.widget.Toast.makeText(ctx, msg, android.widget.Toast.LENGTH_LONG).show();
                } catch (Throwable ignored) {
                }
            }
        });
    }

    // ---------------- 内部实现 ----------------

    private static String camel(String plat) {
        if (plat == null || plat.isEmpty()) {
            return "";
        }
        // 修7：枚举 KOMOT 的 Prefs 方法是 getKomootXxx（双 o），特判对齐
        if ("KOMOT".equals(plat)) {
            return "Komoot";
        }
        if ("CYCITY".equals(plat)) {
            return "CyCity";
        }
        StringBuilder sb = new StringBuilder();
        for (String part : plat.toLowerCase(Locale.ROOT).split("_")) {
            if (!part.isEmpty()) {
                sb.append(Character.toUpperCase(part.charAt(0))).append(part.substring(1));
            }
        }
        return sb.toString();
    }

    private static String safeName(Object ds) {
        try {
            if (ds instanceof Enum) {
                return ((Enum<?>) ds).name();
            }
            return String.valueOf(ds);
        } catch (Throwable e) {
            return "";
        }
    }

    private static String firstString(Object prefs, String... methodNames) {
        for (String name : methodNames) {
            try {
                Method m = prefs.getClass().getMethod(name);
                Object v = m.invoke(prefs);
                if (v != null) {
                    return v.toString();
                }
            } catch (Throwable ignored) {
            }
        }
        return null;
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
}
