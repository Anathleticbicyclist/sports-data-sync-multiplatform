package com.jichi.ob.api;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Log;

import java.lang.reflect.Field;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.Locale;

/**
 * 9.8.6 Strava 去重与限流退避桥（修 Strava 每轮重复上传触发限流）。
 *
 * 接线（唯一漏斗）：UploadEngine.access$uploadToStravaWeb 改为调本类 wrap()，
 * 内部仍走真实方法 uploadToStravaWeb，行为只在结果分类上收口：
 *  - duplicate（POST 409 / 轮询 duplicate）→ skipped=true，调用方按「跳过」写同步标记，之后不再重试；
 *  - 429 限流 → 置冷却（本轮及冷却期内不再往 Strava 传），记录不写标记、不判永久失败，冷却后自动补传；
 *  - 其它结果原样返回，不改变既有判定。
 *
 * 另提供 normalizeDup()：给有「重复被判失败」同类缺陷的平台（本版仅黑鸟）做结果归一。
 *
 * 冷却时长依据（不拍脑袋）：Strava 官方限流窗口 = 每 15 分钟 100 次（另加日限），
 * 本工程代码未解析 X-RateLimit-* 响应头（UploadEngine/StravaApi 全文件无 getHeaderField 调用），
 * 因此拿不到服务端 reset 时刻，只能按「一个完整窗口」退避：首次 15 分钟；
 * 若冷却到期后 60 分钟内又被打回 429（说明窗口仍饱和），按 15→30→60 分钟封顶递进。
 */
public final class StravaGuard {
    private static final String TAG = "StravaGuard";
    private static final String PREF = "strava_guard";
    private static final String K_UNTIL = "cooldown_until";
    private static final String K_LAST = "last_429_at";
    private static final String K_LEVEL = "level";

    /** 一个完整限流窗口：15 分钟。 */
    static final long BASE_MS = 15L * 60L * 1000L;
    /** 重复 429 的判定窗口：60 分钟内再度 429 视为窗口仍饱和，冷却翻倍。 */
    static final long ESCALATE_WINDOW_MS = 60L * 60L * 1000L;

    private static volatile boolean loaded;
    private static volatile long memUntil;
    private static volatile long memLast;
    private static volatile int memLevel;
    private static volatile Field ctxField;
    private static volatile Method rawMethod;
    /** 重入保护：wrap 只允许单层进入，误接线时快速失败而不是 StackOverflow。 */
    private static final ThreadLocal<Boolean> IN_WRAP = new ThreadLocal<Boolean>();

    private StravaGuard() {
    }

    // ---------------- 对外接线点 ----------------

    /** Strava 上传唯一入口（替换 access$uploadToStravaWeb 的实现调用）。 */
    public static UploadEngine.UploadResult wrap(UploadEngine engine, String cookie, byte[] data) {
        if (Boolean.TRUE.equals(IN_WRAP.get())) {
            Log.e(TAG, "re-enter blocked (bad wiring)");
            return mk(false, "Strava 上传内部重入已阻断（接线错误，请报开发者）", false);
        }
        IN_WRAP.set(Boolean.TRUE);
        try {
            return wrapInner(engine, cookie, data);
        } finally {
            IN_WRAP.remove();
        }
    }

    private static UploadEngine.UploadResult wrapInner(UploadEngine engine, String cookie, byte[] data) {
        Context ctx = ctxOf(engine);
        load(ctx);
        long now = System.currentTimeMillis();
        long until = memUntil;
        if (until > now) {
            long min = (until - now + 59999L) / 60000L;
            if (min < 1L) {
                min = 1L;
            }
            Log.i(TAG, "strava cooldown active, remain=" + min + "min");
            return mk(false, "⏸ Strava 限流冷却中，还有 " + min + " 分钟；本轮不再尝试，冷却结束后自动补传", false);
        }

        UploadEngine.UploadResult r;
        try {
            r = raw(engine, cookie, data);
        } catch (Throwable t) {
            Log.w(TAG, "strava raw throw: " + brief(t));
            return mk(false, "Strava 上传异常：" + brief(t), false);
        }
        if (r == null) {
            return mk(false, "Strava 上传异常：无返回结果", false);
        }

        boolean ok = r.getSuccess();
        boolean pending = r.getPending();
        boolean skipped = r.getSkipped();
        String msg = r.getMessage() == null ? "" : r.getMessage();

        if (ok || pending || skipped) {
            clearCooldown(ctx);
            return r;
        }
        if (isDuplicateMsg(msg)) {
            clearCooldown(ctx);
            Log.i(TAG, "strava duplicate -> skip");
            return mk(false, "⏭ 已在 Strava 存在（重复记录），判定为同步跳过", true);
        }
        if (isRateLimitedMsg(msg)) {
            int lvl = nextLevel(memLevel, now, memLast);
            long cd = cooldownFor(lvl);
            memLevel = lvl;
            memLast = now;
            memUntil = now + cd;
            save(ctx, memUntil, memLast, memLevel);
            Log.w(TAG, "strava 429 -> cooldown " + (cd / 60000L) + "min level=" + lvl + " src=" + trim(msg));
            return mk(false, "⏸ Strava 请求过于频繁（限流），已暂停 Strava 上传 " + (cd / 60000L)
                    + " 分钟（本次不写同步标记，冷却后自动补传）", false);
        }
        return r;
    }

    /**
     * 结果归一：非成功但文案明确是「重复上传」的结果，改判 skipped=true。
     * 仅用于确认存在同类缺陷的平台（本版：黑鸟），不改变成功/待确认/其它失败。
     */
    public static UploadEngine.UploadResult normalizeDup(UploadEngine.UploadResult r) {
        if (r == null) {
            return null;
        }
        try {
            if (r.getSuccess()) {
                return r;
            }
            String msg = r.getMessage() == null ? "" : r.getMessage();
            if (isDuplicateMsg(msg)) {
                Log.i(TAG, "dup normalize -> skip: " + trim(msg));
                return mk(false, "⏭ 已在目标平台存在（重复上传），判定为同步跳过", true);
            }
        } catch (Throwable t) {
            Log.w(TAG, "normalizeDup skip: " + brief(t));
        }
        return r;
    }

    // ---------------- 纯逻辑（可桌面 JVM 直测） ----------------

    public static boolean isDuplicateMsg(String msg) {
        if (msg == null || msg.length() == 0) {
            return false;
        }
        String m = msg.toLowerCase(Locale.ROOT);
        if (m.contains("duplicate")) {
            return true;
        }
        if (m.contains("already exists") || m.contains("already exist")) {
            return true;
        }
        if (m.contains("http 409") || m.contains("409 conflict")) {
            // Strava POST /uploads 的 409 语义即「重复活动」；body 可能被截断/乱码，故按状态码兜底
            return true;
        }
        if (msg.contains("重复上传") || msg.contains("重复活动") || msg.contains("重复文件")) {
            return true;
        }
        if (msg.contains("已存在该活动") || msg.contains("已在佳明存在") || msg.contains("已在 Strava 存在")) {
            return true;
        }
        return false;
    }

    public static boolean isRateLimitedMsg(String msg) {
        if (msg == null || msg.length() == 0) {
            return false;
        }
        String m = msg.toLowerCase(Locale.ROOT);
        if (m.contains("429")) {
            return true;
        }
        if (m.contains("rate limit") || m.contains("too many requests") || m.contains("rate-limit")) {
            return true;
        }
        if (msg.contains("请求过于频繁") || msg.contains("被限流")) {
            return true;
        }
        return false;
    }

    /** 冷却等级 → 时长：15 / 30 / 60 分钟封顶。 */
    public static long cooldownFor(int level) {
        if (level <= 1) {
            return BASE_MS;
        }
        if (level == 2) {
            return 2L * BASE_MS;
        }
        return 4L * BASE_MS;
    }

    /** 等级递进：距上次 429 在 60 分钟内则 +1（封顶 3），否则回到 1。 */
    public static int nextLevel(int cur, long now, long last) {
        if (last <= 0L || now - last > ESCALATE_WINDOW_MS) {
            return 1;
        }
        int n = cur + 1;
        return n > 3 ? 3 : n;
    }

    /** 桌面 harness 用：一句话给出分类结论。 */
    public static String classify(String msg) {
        if (isDuplicateMsg(msg)) {
            return "DUPLICATE->skip";
        }
        if (isRateLimitedMsg(msg)) {
            return "RATELIMIT->cooldown";
        }
        return "OTHER->passthrough";
    }

    // ---------------- 内部 ----------------

    private static UploadEngine.UploadResult mk(boolean success, String message, boolean skipped) {
        return new UploadEngine.UploadResult(success, "", message, skipped, false);
    }

    /**
     * 直达 private 本体 uploadToStravaWeb(String, byte[])。
     * 绝不可调 access$uploadToStravaWeb —— 那个 accessor 已改为调本类 wrap()，
     * 调它 = wrap→raw→access→wrap 无限递归（r1 致命缺陷：StackOverflow 被捕获后全判失败，Strava 一条传不上去）。
     */
    private static UploadEngine.UploadResult raw(UploadEngine engine, String cookie, byte[] data) throws Exception {
        Method m = rawMethod;
        if (m == null) {
            m = UploadEngine.class.getDeclaredMethod("uploadToStravaWeb", String.class, byte[].class);
            m.setAccessible(true);
            rawMethod = m;
        }
        if (m.getName().startsWith("access$")) {
            throw new IllegalStateException("refuse accessor indirection: " + m.getName());
        }
        try {
            return (UploadEngine.UploadResult) m.invoke(engine, cookie, data);
        } catch (InvocationTargetException ite) {
            Throwable c = ite.getCause() == null ? ite : ite.getCause();
            throw new Exception(brief(c), c);
        }
    }

    private static Context ctxOf(UploadEngine engine) {
        try {
            Field f = ctxField;
            if (f == null) {
                f = UploadEngine.class.getDeclaredField("context");
                f.setAccessible(true);
                ctxField = f;
            }
            return (Context) f.get(engine);
        } catch (Throwable t) {
            Log.w(TAG, "ctx fail: " + brief(t));
            return null;
        }
    }

    private static SharedPreferences prefs(Context c) {
        return c == null ? null : c.getSharedPreferences(PREF, Context.MODE_PRIVATE);
    }

    private static void load(Context c) {
        if (loaded) {
            return;
        }
        synchronized (StravaGuard.class) {
            if (loaded) {
                return;
            }
            SharedPreferences sp = prefs(c);
            if (sp != null) {
                memUntil = sp.getLong(K_UNTIL, 0L);
                memLast = sp.getLong(K_LAST, 0L);
                memLevel = sp.getInt(K_LEVEL, 0);
            }
            loaded = true;
        }
    }

    private static void save(Context c, long until, long last, int level) {
        SharedPreferences sp = prefs(c);
        if (sp == null) {
            return;
        }
        try {
            sp.edit().putLong(K_UNTIL, until).putLong(K_LAST, last).putInt(K_LEVEL, level).apply();
        } catch (Throwable t) {
            Log.w(TAG, "save fail: " + brief(t));
        }
    }

    private static void clearCooldown(Context c) {
        if (memUntil == 0L && memLast == 0L && memLevel == 0) {
            return;
        }
        memUntil = 0L;
        memLast = 0L;
        memLevel = 0;
        save(c, 0L, 0L, 0);
    }

    private static String brief(Throwable t) {
        String s = t.getClass().getSimpleName();
        String m = t.getMessage();
        if (m != null && m.length() > 0) {
            s = s + ": " + trim(m);
        }
        return s;
    }

    private static String trim(String s) {
        if (s == null) {
            return "";
        }
        String one = s.replace('\n', ' ').replace('\r', ' ');
        return one.length() > 120 ? one.substring(0, 120) : one;
    }
}
