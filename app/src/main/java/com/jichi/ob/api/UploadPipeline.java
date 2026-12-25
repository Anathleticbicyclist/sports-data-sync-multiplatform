package com.jichi.ob.api;

import android.util.Log;

import java.io.File;
import java.io.FileOutputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.Collection;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentLinkedQueue;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.Semaphore;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.TimeoutException;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicLong;

import kotlin.Triple;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.EmptyCoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;

/**
 * 9.8.5 记录级并行上传桥（修4/修5 + 修1 分段计时）。
 *
 * 两条流水线共用：
 *  - runTask 流（access$downloadActivity / access$uploadOneToTarget）：uploadRecord 并行预计算 + consumeDelta 取结果；
 *  - startSync 流（downloadActivity$default / UploadEngine.upload）：attach 挂记录迭代器，
 *    pipedDownload/pipedUpload 同形替换为消费端，未命中时回退正常上传（修4：绝不直接计失败）。
 *
 * 修4 三条硬要求落实：
 *  - 结果键 = 记录 getId() + 目标名（真实稳定键，绝无 identityHashCode）；
 *  - consumeDelta/pipedUpload 查不到结果 → 回退正常上传，不计失败；
 *  - 在途记录用 CountDownLatch 收口，等待预取完成后仍无结果才回退，不重复上传。
 *
 * 计时（修1）：seg0~seg3 为无参静态方法，时间戳存桥内 ThreadLocal，smali 不出现任何宽寄存器。
 */
public final class UploadPipeline {
    private static final String TAG = "UploadPipeline";

    private static volatile Object mainRef;
    private static volatile Semaphore pipeSem = new Semaphore(1);
    private static final Object SER_LOCK = new Object();
    private static final AtomicBoolean DEGRADED = new AtomicBoolean(false);

    /** runTask 流：（记录×目标）→ Triple(ok,skip,fail)。 */
    private static final ConcurrentHashMap<String, Triple> DONE = new ConcurrentHashMap<>();
    /** startSync 流：（记录×目标）→ UploadEngine$UploadResult。 */
    private static final ConcurrentHashMap<String, Object> DONE_UP = new ConcurrentHashMap<>();
    /** startSync 流：记录 → 下载字节（预取命中）。 */
    private static final ConcurrentHashMap<String, byte[]> DL = new ConcurrentHashMap<>();
    /** startSync 流：记录 → 在途闩（预取中，消费端等待，防重复上传）。 */
    private static final ConcurrentHashMap<String, CountDownLatch> INFLIGHT = new ConcurrentHashMap<>();
    // 修A(三轮)：上传结果闸门——预取端上传完成后放下，消费端等待后取真实结果透传（计数=上传）
    private static final ConcurrentHashMap<String, CountDownLatch> UP_LATCH = new ConcurrentHashMap<>();
    private static final ConcurrentLinkedQueue<String> QUEUED = new ConcurrentLinkedQueue<>();
    private static final java.util.Set<String> CONSUMED =
            java.util.Collections.newSetFromMap(new ConcurrentHashMap<String, Boolean>());
    // 修7(二轮)：认领制——同一(记录,目标)只允许一端下载/上传；超时放弃的预取记录进 ABANDONED
    private static final java.util.Set<String> CLAIM_UP =
            java.util.Collections.newSetFromMap(new ConcurrentHashMap<String, Boolean>());
    private static final java.util.Set<String> CLAIM_DL =
            java.util.Collections.newSetFromMap(new ConcurrentHashMap<String, Boolean>());
    private static final java.util.Set<String> ABANDONED =
            java.util.Collections.newSetFromMap(new ConcurrentHashMap<String, Boolean>());
    /** 五轮：预取下载失败过的记录（消费端据此回退真实下载，不拿空字节冒充结果）。 */
    private static final java.util.Set<String> DL_FAIL =
            java.util.Collections.newSetFromMap(new ConcurrentHashMap<String, Boolean>());
    /** 五轮：真实 429/限流失败消息时间戳——由 smali 在 uploadOneToTarget 失败分支 1 行插入 noteUploadMsg 写入，
     *  使 runTask 流的降级判定拿到 UploadResult 的真实 message（Triple 只带三个 int，拿不到文案）。 */
    private static final AtomicLong LAST_RATE_LIMIT = new AtomicLong();

    private static final AtomicLong OK = new AtomicLong();
    private static final AtomicLong SKIP = new AtomicLong();
    private static final AtomicLong FAIL = new AtomicLong();

    // ---------- 修1：三段计时（无参静态，零宽寄存器） ----------
    // 索引：0=下载起点 1=转换起点 2=上传起点
    private static final ThreadLocal<long[]> SEG = new ThreadLocal<>();
    private static final AtomicLong SUM_DL = new AtomicLong();
    private static final AtomicLong SUM_CV = new AtomicLong();
    private static final AtomicLong SUM_UP = new AtomicLong();
    private static final AtomicLong SEG_N = new AtomicLong();

    /** 下载起点。 */
    public static void dl0() {
        segArr()[0] = System.currentTimeMillis();
    }

    /** 下载结束：打「下载」段。 */
    public static void dl1() {
        long now = System.currentTimeMillis();
        long t0 = segArr()[0];
        Log.i(TAG, "⏱ 分段计时-下载 " + (now - t0) + "ms");
        SUM_DL.addAndGet(now - t0);
    }

    /** 转换起点。 */
    public static void cv0() {
        segArr()[1] = System.currentTimeMillis();
    }

    /** 转换结束：打「转换」段。 */
    public static void cv1() {
        long now = System.currentTimeMillis();
        long t1 = segArr()[1];
        Log.i(TAG, "⏱ 分段计时-转换 " + (now - t1) + "ms");
        SUM_CV.addAndGet(now - t1);
    }

    /** 上传 HTTP 起点。 */
    public static void up0() {
        segArr()[2] = System.currentTimeMillis();
    }

    /** 上传 HTTP 结束：打「上传HTTP」段并给出三段累计。 */
    public static void up1() {
        long now = System.currentTimeMillis();
        long t2 = segArr()[2];
        Log.i(TAG, "⏱ 分段计时-上传HTTP " + (now - t2) + "ms");
        SUM_UP.addAndGet(now - t2);
        long n = SEG_N.incrementAndGet();
        Log.i(TAG, "⏱ 三段累计(样本" + n + "): 下载" + SUM_DL.get() + "ms / 转换" + SUM_CV.get()
                + "ms / 上传HTTP" + SUM_UP.get() + "ms");
    }

    private static long[] segArr() {
        long[] t = SEG.get();
        if (t == null) {
            t = new long[3];
            SEG.set(t);
        }
        return t;
    }

    /** 真实上传后的间隔（修5：佳明/Keep 150ms，普通目标 0）。 */
    public static void gapAfter(Object target) {
        if (isSerialTarget(target)) {
            sleepQuiet(150);
        }
    }

    /** 每个同步/任务开始时初始化：吃用户现有的上传并发设置（1~4）。
     *  修4(二轮)：清 srcDs/ds2/zFlag/iArg/objArg/recList/targets（防同一进程第二次同步换源串源），
     *  并按当前并发设置重建 lane 线程池（防改并发不生效）。 */
    public static void init(Object main) {
        mainRef = main;
        int w = readUploadWidth(main);
        pipeSem = new Semaphore(w);
        DEGRADED.set(false);
        // 六轮：清 429 降级时间戳——上一轮残留的 LAST_RATE_LIMIT 会让新一轮首条上传就被误降级
        LAST_RATE_LIMIT.set(0L);
        // 修4(二轮)：清流水线源/记录/目标态——防止第二次同步沿用上一轮的源与记录列表
        srcDs = null;
        ds2 = null;
        zFlag = false;
        iArg = 0;
        objArg = null;
        recList = null;
        targets = null;
        // 修4(二轮)：按当前并发重建 lane 池；旧池 shutdown（回收在跑任务，不接新任务）
        ExecutorService old = lane;
        lane = java.util.concurrent.Executors.newFixedThreadPool(w, new java.util.concurrent.ThreadFactory() {
            @Override
            public Thread newThread(Runnable r) {
                Thread t = new Thread(r, "jichi-ob-lane");
                t.setDaemon(true);
                return t;
            }
        });
        if (old != null) {
            try {
                old.shutdown();
            } catch (Throwable ignored) {
            }
        }
        // 五轮（背压）：runTask 流上传池改为「固定线程 + 无界队列」——上传慢于下载时只排队，
        // 队列满不再 AbortPolicy 假失败；拒绝仅发生在池 shutdown 之后，此时就地同步执行兜底。
        ExecutorService oldUp = uploadPool;
        uploadPool = new ThreadPoolExecutor(w + 4, w + 4, 60L, TimeUnit.SECONDS,
                new java.util.concurrent.LinkedBlockingQueue<Runnable>(),
                namedFactory("jichi-ob-upload"), new ThreadPoolExecutor.AbortPolicy());
        if (oldUp != null) {
            try {
                oldUp.shutdown();
            } catch (Throwable ignored) {
            }
        }
        UP_INFLIGHT.clear();
        DONE.clear();
        DONE_UP.clear();
        DL.clear();
        INFLIGHT.clear();
        QUEUED.clear();
        CONSUMED.clear();
        CLAIM_UP.clear();
        CLAIM_DL.clear();
        ABANDONED.clear();
        DL_FAIL.clear();
        UP_LATCH.clear();
        OK.set(0);
        SKIP.set(0);
        FAIL.set(0);
        SEG_N.set(0);
        SUM_DL.set(0);
        SUM_CV.set(0);
        SUM_UP.set(0);
        // 五轮：下载协程上下文按当前并发重算（改并发后不必重启进程）
        dlCtx = null;
        Log.i(TAG, "🚀 记录级并行已启用：" + w + " 路（读取现有上传并发设置 getUploadConcurrency；lane/upload 池已按并发重建，下载上下文已刷新）");
    }

    private static int readUploadWidth(Object main) {
        try {
            Object prefs = prefsOf(main);
            if (prefs != null) {
                Object v = prefs.getClass().getMethod("getUploadConcurrency").invoke(prefs);
                if (v instanceof Number) {
                    return Math.max(1, Math.min(4, ((Number) v).intValue()));
                }
            }
        } catch (Throwable ignored) {
        }
        return 1;
    }

    private static Object prefsOf(Object main) throws Exception {
        Method m = Class.forName("com.jichi.ob.MainActivity")
                .getMethod("access$getPrefs$p", Class.forName("com.jichi.ob.MainActivity"));
        return m.invoke(null, main);
    }

    /** AutoHeal 共用：取 PrefsManager。 */
    static Object prefsOfPublic(Object main) {
        try {
            return prefsOf(main);
        } catch (Throwable e) {
            return null;
        }
    }

    /** 修5 delay 分级：佳明/Keep 目标 150ms，普通目标 0。 */
    public static long gapMillis(Object targets) {
        if (targets instanceof Collection) {
            for (Object t : (Collection<?>) targets) {
                if (isSerialTarget(t)) {
                    return 150L;
                }
            }
            return 0L;
        }
        return isSerialTarget(targets) ? 150L : 0L;
    }

    // ================= runTask 流：timedDownload / uploadRecord / consumeDelta =================

    /** runTask 流下载点同形替换：包住 access$downloadActivity 并打「下载」段（修1 口径）。 */
    public static Object timedDownload(Object main, Object source, Object source2, Object act,
                                       boolean coordConvert, Object cont) {
        dl0();
        try {
            Method m = Class.forName("com.jichi.ob.MainActivity").getMethod(
                    "access$downloadActivity",
                    Class.forName("com.jichi.ob.MainActivity"),
                    Class.forName("com.jichi.ob.model.DataSource"),
                    Class.forName("com.jichi.ob.model.DataSource"),
                    Class.forName("com.jichi.ob.model.ActivityRecord"),
                    boolean.class,
                    Class.forName("kotlin.coroutines.Continuation"));
            Object r = awaitSuspend(m, null, main, source, source2, act, Boolean.valueOf(coordConvert));
            dl1();
            return r;
        } catch (Throwable e) {
            dl1();
            throw new RuntimeException(e);
        }
    }

    /** 下载成功后调用：对该记录的全部目标并行执行（转换+上传）。
     *  四轮（挂起修复）：本方法只把每条(记录×目标)提交给桥类自有上传池 jichi-ob-upload-N 后立即返回，
     *  协程 worker 不再被阻塞（原实现在线协程里同步跑 doUpload→awaitSuspend，4 路并发把 worker 占满必挂起）。
     *  结果由 consumeDelta 通过 UP_INFLIGHT 闩等待取回；池满则本(记录×目标)直接判失败回执。 */
    public static void uploadRecord(Object main, Object source, final Object act, Object targets,
                                    final byte[] data, final File file) {
        final String name = safeName(act);
        if (data == null || !(targets instanceof Collection)) {
            Log.w(TAG, "⚠️ 无数据或目标集合为空，跳过并行上传: " + name);
            return;
        }
        for (final Object target : (Collection<?>) targets) {
            if (target == null) {
                continue;
            }
            final String key = keyOf(act, target);
            final CountDownLatch latch = new CountDownLatch(1);
            UP_INFLIGHT.put(key, latch);
            final ExecutorService pool = uploadPool;
            final Runnable task = new Runnable() {
                    @Override
                    public void run() {
                        try {
                            if (isSerialTarget(target) || DEGRADED.get()) {
                                synchronized (SER_LOCK) {
                                    doUpload(main, source, act, data, file, name, target);
                                    // 修5(二轮)：只有佳明/Keep 真实上传后保留 150ms；普通目标（含降级）无固定 delay
                                    gapAfter(target);
                                }
                            } else {
                                pipeSem.acquire();
                                try {
                                    doUpload(main, source, act, data, file, name, target);
                                } finally {
                                    pipeSem.release();
                                }
                            }
                        } catch (Throwable e) {
                            Log.w(TAG, "⚠️ 记录上传异常已隔离(上传池): " + name + " -> "
                                    + safeName(target) + " / " + e);
                            merge(act, target, new Triple(0, 0, 1));
                        } finally {
                            UP_INFLIGHT.remove(key, latch);
                            latch.countDown();
                        }
                    }
                };
            try {
                pool.execute(task);
            } catch (java.util.concurrent.RejectedExecutionException rej) {
                // 五轮（背压）：无界队列下正常不会拒绝；只有池已 shutdown 才走到这里 → 就地同步执行，绝不假失败
                Log.w(TAG, "⚠️ 上传池已 shutdown，本(记录×目标)就地同步执行: " + name + " -> " + safeName(target));
                task.run();
            }
        }
    }

    /**
     * runTask 流上传阶段同形替换：取回该（记录×目标）已并行产生的结果；
     * 修4：查不到结果时回退正常上传（access$uploadOneToTarget），绝不直接计失败。
     */
    public static Object consumeDelta(Object main, Object source, Object act, Object data, Object file,
                                      Object name, Object target, Object cont) {
        String key = keyOf(act, target);
        // 修4(五轮)：入口先查 ABANDONED——已放弃的键一律走放弃分支，绝不回退真上传（防重复上传）
        if (ABANDONED.contains(key)) {
            Log.w(TAG, "⚠️ 该(记录×目标)已标记放弃，不回退重复上传（结果可能已上传，按失败回执）: "
                    + name + " -> " + safeName(target));
            FAIL.addAndGet(1);
            return new Triple(0, 0, 1);
        }
        // 四轮（挂起修复）：uploadRecord 已改为异步提交，这里先等在途闩拿到真实结果；
        // 超时/中断统一走放弃分支并标记，绝不重复上传（消费端与预取端二选一）。
        CountDownLatch inflight = UP_INFLIGHT.get(key);
        if (inflight != null) {
            try {
                if (!inflight.await(INFLIGHT_WAIT_MS, TimeUnit.MILLISECONDS)) {
                    ABANDONED.add(key);
                    Log.w(TAG, "⚠️ 并行上传等待超时(5min)，可能已上传，标记放弃且不重复上传: "
                            + name + " -> " + safeName(target));
                    FAIL.addAndGet(1);
                    return new Triple(0, 0, 1);
                }
            } catch (InterruptedException ie) {
                ABANDONED.add(key);
                Thread.currentThread().interrupt();
                Log.w(TAG, "⚠️ 并行上传等待被中断，可能已上传，标记放弃且不重复上传: "
                        + name + " -> " + safeName(target));
                FAIL.addAndGet(1);
                return new Triple(0, 0, 1);
            }
        }
        Triple tr = DONE.remove(key);
        if (tr != null) {
            Log.i(TAG, "✅ 并行预取命中: " + name + " -> " + safeName(target));
        } else {
            Log.w(TAG, "⚠️ 并行上传未产生结果，回退正常上传: " + name + " -> " + safeName(target));
            tr = fallbackUploadOneToTarget(main, source, act, data, file, name, target);
        }
        OK.addAndGet(num(tr.getFirst()));
        SKIP.addAndGet(num(tr.getSecond()));
        FAIL.addAndGet(num(tr.getThird()));
        if (DONE.isEmpty()) {
            Log.i(TAG, "🚀 并行上传批次汇总: 成功" + OK.get() + " / 跳过" + SKIP.get() + " / 失败" + FAIL.get());
        }
        return tr;
    }

    private static Triple fallbackUploadOneToTarget(Object main, Object source, Object act,
                                                    Object data, Object file, Object name, Object target) {
        try {
            Method m = Class.forName("com.jichi.ob.MainActivity").getMethod(
                    "access$uploadOneToTarget",
                    Class.forName("com.jichi.ob.MainActivity"),
                    Class.forName("com.jichi.ob.model.DataSource"),
                    Class.forName("com.jichi.ob.model.ActivityRecord"),
                    byte[].class, File.class, String.class,
                    Class.forName("com.jichi.ob.model.DataSource"),
                    Class.forName("kotlin.coroutines.Continuation"));
            Object r = awaitSuspend(m, null, main, source, act,
                    (byte[]) data, (File) file, String.valueOf(name), target);
            return (r instanceof Triple) ? (Triple) r : new Triple(0, 0, 1);
        } catch (Throwable e) {
            Log.w(TAG, "⚠️ 回退上传异常: " + name + " -> " + safeName(target) + " / " + e);
            return new Triple(0, 0, 1);
        }
    }

    private static void doUpload(Object main, Object source, Object act, byte[] data, File file,
                                 String name, Object target) {
        long t0 = System.currentTimeMillis();
        Triple tr;
        String failMsg = null;
        try {
            Method m = Class.forName("com.jichi.ob.MainActivity").getMethod(
                    "access$uploadOneToTarget",
                    Class.forName("com.jichi.ob.MainActivity"),
                    Class.forName("com.jichi.ob.model.DataSource"),
                    Class.forName("com.jichi.ob.model.ActivityRecord"),
                    byte[].class, File.class, String.class,
                    Class.forName("com.jichi.ob.model.DataSource"),
                    Class.forName("kotlin.coroutines.Continuation"));
            Object r = awaitSuspend(m, null, main, source, act, data, file, name, target);
            tr = (r instanceof Triple) ? (Triple) r : new Triple(0, 0, 1);
        } catch (Throwable e) {
            Log.w(TAG, "⚠️ 上传调用异常: " + name + " -> " + safeName(target) + " / " + e);
            failMsg = String.valueOf(e);
            tr = new Triple(0, 0, 1);
        }
        long ms = System.currentTimeMillis() - t0;
        merge(act, target, tr);
        Log.i(TAG, "上传段 " + name + " -> " + safeName(target) + " " + ms + "ms 成功" + tr.getFirst()
                + "/跳过" + tr.getSecond() + "/失败" + tr.getThird());
        // 修5(二轮)：只有 429/限流才降串行；普通失败不降级、不加 150ms
        // 五轮：Triple 不带文案，另外读 smali 插入点送进来的真实 UploadResult message 时间戳
        if (num(tr.getThird()) > 0 && (isRateLimit(failMsg) || recentRateLimit())) {
            degradeOnce();
        }
    }

    /** 修5(二轮)：429/限流判定（按失败消息/状态码），普通失败不命中。 */
    private static boolean isRateLimit(String msg) {
        if (msg == null) {
            return false;
        }
        String s = msg.toLowerCase();
        return s.contains("429") || s.contains("too many request") || s.contains("rate limit")
                || s.contains("ratelimit") || s.contains("限流") || s.contains("频繁");
    }

    /** 五轮（修6 runTask 流 429 降级）：smali 在 uploadOneToTarget 失败分支插入一行
     *  invoke-static {v2}, UploadPipeline->noteUploadMsg(String)，把 UploadResult 的真实 message 送进桥，
     *  桥只在命中 429/限流时才记时间戳；doUpload 判定时读取（120s 内有效）。 */
    public static void noteUploadMsg(String msg) {
        if (isRateLimit(msg)) {
            LAST_RATE_LIMIT.set(System.currentTimeMillis());
            Log.w(TAG, "🚦 捕获真实 429/限流失败消息，本批次按串行降级（文案含 429/限流关键字）");
        }
    }

    /** 近 120 秒内是否出现过真实的 429/限流失败消息。 */
    private static boolean recentRateLimit() {
        long t = LAST_RATE_LIMIT.get();
        return t > 0 && System.currentTimeMillis() - t < 120L * 1000L;
    }

    /** 修5(二轮)：startSync 流按 UploadResult 原始 message 判 429/限流后再降级。 */
    private static void maybeDegrade(Object result) {
        if (result == null) {
            return;
        }
        try {
            Object ok = result.getClass().getMethod("getSuccess").invoke(result);
            if (Boolean.TRUE.equals(ok)) {
                return;
            }
            Object msg = result.getClass().getMethod("getMessage").invoke(result);
            if (isRateLimit(msg == null ? null : String.valueOf(msg))) {
                degradeOnce();
            }
        } catch (Throwable ignored) {
        }
    }

    private static void degradeOnce() {
        if (DEGRADED.compareAndSet(false, true)) {
            Log.w(TAG, "⚠️ 检测到 429/限流，自动降回串行上传并保留间隔，剩余记录按串行跑完");
        }
    }

    // ================= startSync 流：attach / pipedDownload / pipedUpload =================

    /**
     * 四轮(挂起修复-2)：runTask 下载协程的上下文——「限定并发的 Dispatchers.IO」。
     * 证据：模拟器 true-run 线程 dump（deliver-9.8.5/r4-hang-trace01.txt）显示 64 个 IO 线程全满，
     * 其中 60 个停在 app 自己的 dlSem.acquire（MainActivity.kt:2604）、4 个停在 timedDownload；
     * runTask 对每条记录各起一个 async 协程并阻塞在 acquire，把共享 IO 池（64 线程上限）占满后，
     * 在途下载内部的 withContext(Dispatchers.IO) 永远拿不到线程 → 整任务挂起。
     * 这里把下载协程限定为并发 N 路（N = 上传并发 + 2，最小 4），最多只有 N 个线程被 acquire 占住，
     * 余下 IO 线程可继续跑 withContext(IO)，下载即可逐条推进。
     */
    private static volatile kotlin.coroutines.CoroutineContext dlCtx;

    public static kotlin.coroutines.CoroutineContext downloadContext() {
        kotlin.coroutines.CoroutineContext c = dlCtx;
        if (c != null) {
            return c;
        }
        synchronized (UploadPipeline.class) {
            if (dlCtx == null) {
                try {
                    Object io = Class.forName("kotlinx.coroutines.Dispatchers").getMethod("getIO").invoke(null);
                    int n = Math.max(4, readUploadWidth(mainRef) + 2);
                    Object lim = io.getClass().getMethod("limitedParallelism", int.class)
                            .invoke(io, Integer.valueOf(n));
                    dlCtx = (kotlin.coroutines.CoroutineContext) lim;
                    Log.i(TAG, "🧵 runTask 下载协程上下文已限定 " + n + " 路: " + dlCtx);
                } catch (Throwable e) {
                    Log.w(TAG, "⚠️ 下载协程上下文限定失败，回落默认上下文: " + e);
                    dlCtx = kotlin.coroutines.EmptyCoroutineContext.INSTANCE;
                }
            }
            return dlCtx;
        }
    }

    private static volatile List<?> recList;
    private static volatile Object srcDs;
    private static volatile Object ds2;
    private static volatile Boolean zFlag;
    private static volatile Integer iArg;
    private static volatile Object objArg;
    private static volatile Collection<?> targets;
    private static volatile ExecutorService lane;

    // ================= 四轮：挂起修复——桥类自有有界命名线程池 =================
    /** 挂起调用池：awaitSuspend 的 invoke+等待整体挪到这里执行，绝不占用调用方协程 worker。
     *  有界（8 线程 / 队列 32）+ 命名（jichi-ob-suspend-N）+ 拒绝即失败回执（AbortPolicy）。 */
    private static final ExecutorService SUSPEND_POOL = new ThreadPoolExecutor(
            8, 8, 60L, TimeUnit.SECONDS, new ArrayBlockingQueue<Runnable>(32),
            namedFactory("jichi-ob-suspend"), new ThreadPoolExecutor.AbortPolicy());

    /** runTask 流上传池：uploadRecord 只提交任务、立即返回，协程 worker 不再被阻塞。
     *  五轮（背压）：静态初值同样用无界队列 + 命名（jichi-ob-upload-N）——上传慢于下载时只排队，
     *  AbortPolicy 仅在池 shutdown 后可能触发（uploadRecord 就地同步执行兜底），不再「队列满判失败」；
     *  init() 再按当前上传并发重建。 */
    private static volatile ExecutorService uploadPool =
            new ThreadPoolExecutor(2, 8, 60L, TimeUnit.SECONDS,
                    new java.util.concurrent.LinkedBlockingQueue<Runnable>(),
                    namedFactory("jichi-ob-upload"), new ThreadPoolExecutor.AbortPolicy());

    /** runTask 流：（记录×目标）→ 预取上传在途闩（消费端据此等待，防重复上传）。 */
    private static final ConcurrentHashMap<String, CountDownLatch> UP_INFLIGHT = new ConcurrentHashMap<>();

    /** 等待在途结果上限（毫秒）：超时即判失败回执，绝不静默挂起。 */
    private static final long INFLIGHT_WAIT_MS = 5L * 60L * 1000L;

    private static ThreadFactory namedFactory(final String prefix) {        final AtomicLong seq = new AtomicLong();
        return new ThreadFactory() {
            @Override
            public Thread newThread(Runnable r) {
                Thread t = new Thread(r, prefix + "-" + seq.incrementAndGet());
                t.setDaemon(true);
                return t;
            }
        };
    }

    /** startSync 记录循环 next() 处同形插入：抓取状态机与记录列表上下文。
     *  三轮修：列表由调用点寄存器直传（startSync$5 v5），不再反射 ArrayList$Itr.this$0
     *  （隐藏API在高版本 Android 被拒，导致 recList 恒空、并行预取整段失效）。 */
    public static void attach(Object sm, Object iterator, Object list) {
        try {
            Object main = readField(sm, "this$0");
            if (main != null) {
                mainRef = main;
            }
            Object tr = readField(sm, "$targets");
            if (tr != null) {
                Object el = readField(tr, "element");
                if (el instanceof Collection) {
                    targets = (Collection<?>) el;
                }
            }
            if (list instanceof List) {
                recList = (List<?>) list;
            } else if (list instanceof Iterable && recList == null) {
                List<Object> copy = new java.util.ArrayList<>();
                for (Object o : (Iterable<?>) list) {
                    copy.add(o);
                }
                recList = copy;
            }
            int w = readUploadWidth(mainRef);
            if (lane == null || lane.isShutdown()) {
                lane = Executors.newFixedThreadPool(w);
            }
            Log.i(TAG, "🔗 startSync 并行上下文: 记录" + (recList == null ? "?" : recList.size())
                    + " 目标" + (targets == null ? "?" : targets.size()) + " 并发" + w);
        } catch (Throwable e) {
            Log.w(TAG, "⚠️ attach 失败，退回纯串行: " + e);
        }
    }

    /** 下载点同形替换：触发前向预取 + 命中/等待/回退；计时三段落在 uploadToMagene 的 seg0~seg3。
     *  修1(二轮)：描述符必须与 smali 调用点一致（cont 为 Lkotlin/coroutines/Continuation;）。 */
    public static Object pipedDownload(Object main, Object s1, Object s2, Object act,
                                       boolean z, Continuation<?> cont, int i, Object obj) {
        if (srcDs == null) {
            srcDs = s1;
            ds2 = s2;
            zFlag = z;
            iArg = i;
            objArg = obj;
        }
        CONSUMED.add(recKey(act));
        prefetchAhead(act);
        awaitInflight(act);
        String rk = recKey(act);
        byte[] got = DL.remove(rk);
        if (got != null) {
            Log.i(TAG, "✅ 下载预取命中: " + safeName(act));
            return got;
        }
        // 修5(五轮)：预取下载失败过（认领已释放）→ 消费端回退真实下载，绝不返回空字节冒充结果
        if (DL_FAIL.remove(rk)) {
            Log.w(TAG, "↩️ 预取下载失败过，消费端回退正常下载: " + safeName(act));
            return realDownload(main, s1, s2, act, z, cont, i, obj);
        }
        // 修7：下载也认领一次，防预取与回退重复下载
        if (!claim(CLAIM_DL, rk)) {
            byte[] again = DL.remove(rk);
            if (again != null) {
                Log.i(TAG, "✅ 下载预取迟到命中: " + safeName(act));
                return again;
            }
            Log.w(TAG, "⚠️ 预取下载在途（认领在预取端），本端放弃重复下载: " + safeName(act));
            return new byte[0];
        }
        return realDownload(main, s1, s2, act, z, cont, i, obj);
    }

    /** 回退正常下载（原 downloadActivity$default，cont 在签名中部）。 */
    private static Object realDownload(Object main, Object s1, Object s2, Object act,
                                       boolean z, Object cont, int i, Object obj) {
        dl0();
        Object r = invokeDownloadDefault(main, s1, s2, act, z, cont, i, obj);
        dl1();
        return r;
    }

    /** 上传点同形替换（startSync 流，返回 UploadEngine$UploadResult）：未命中回退正常上传。
     *  修1(二轮)：tag=String、map=Map、cont=Continuation，描述符与 smali 一致。 */
    public static Object pipedUpload(Object engine, Object target, String tag, byte[] data,
                                     Object act, Map<?, ?> map, Continuation<?> cont) {
        if (engineRef == null && engine != null) {
            engineRef = engine;
        }
        awaitInflight(act);
        String key = keyOf(act, target);
        Object hit = DONE_UP.remove(key);
        if (hit != null) {
            Log.i(TAG, "✅ 并行上传命中: " + safeName(act) + " -> " + safeName(target));
            return hit;
        }
        // 修7：消费端与预取端二选一（认领制），超时放弃预取结果并标记，绝不重复上传
        if (!claim(CLAIM_UP, key)) {
            // 修A(三轮)：认领在预取端→等预取真实结果并原样透传（真上传计「上传」，绝不误计「跳过」）
            CountDownLatch upLatch = UP_LATCH.get(key);
            if (upLatch != null) {
                try {
                    upLatch.await(5, TimeUnit.MINUTES);
                } catch (InterruptedException ignored) {
                }
            }
            Object real = DONE_UP.remove(key);
            if (real != null) {
                Log.i(TAG, "✅ 预取上传结果透传: " + safeName(act) + " -> " + safeName(target));
                return real;
            }
            Log.w(TAG, "⚠️ 预取上传结果超时未回执（可能已上传），按失败回执且不重复上传: "
                    + safeName(act) + " -> " + safeName(target));
            return makeResult(false, safeName(target), "预取上传结果超时未回执（可能已上传）", false, false);
        }
        // 回退正常上传（原 UploadEngine.upload）；修5：佳明/Keep 真实上传后保留 150ms 间隔
        try {
            Method m = Class.forName("com.jichi.ob.api.UploadEngine").getMethod(
                    "upload",
                    Class.forName("com.jichi.ob.model.DataSource"),
                    String.class, byte[].class,
                    Class.forName("com.jichi.ob.model.ActivityRecord"),
                    Map.class,
                    Class.forName("kotlin.coroutines.Continuation"));
            Object r = awaitSuspend(m, engine, target, tag, data, act, map);
            maybeDegrade(r);
            gapAfter(target);
            return r;
        } catch (RuntimeException e) {
            throw e;
        } catch (Throwable e) {
            throw new RuntimeException(e);
        }
    }

    private static void awaitInflight(Object act) {
        CountDownLatch latch = INFLIGHT.get(recKey(act));
        if (latch != null) {
            try {
                if (!latch.await(5, TimeUnit.MINUTES)) {
                    // 修7：超时放弃预取结果并标记；消费端/预取端由认领制二选一，防重复上传
                    ABANDONED.add(recKey(act));
                    Log.w(TAG, "⚠️ 预取在途等待超时，放弃预取结果并标记（认领制防重复上传）: " + safeName(act));
                }
            } catch (InterruptedException ignored) {
            }
        }
    }

    /** 前向预取：普通目标记录整条流水线（下载+转换+上传）并行；佳明/Keep 恒串行不预取。 */
    private static void prefetchAhead(Object current) {
        try {
            if (lane == null || recList == null || targets == null || DEGRADED.get()) {
                return;
            }
            if (hasSerialTarget()) {
                return;
            }
            int idx = -1;
            for (int i = 0; i < recList.size(); i++) {
                if (recList.get(i) == current) {
                    idx = i;
                    break;
                }
            }
            if (idx < 0) {
                return;
            }
            int win = Math.max(1, Math.min(8, readUploadWidth(mainRef) + 2));
            for (int j = idx + 1; j < recList.size() && j <= idx + win; j++) {
                final Object act = recList.get(j);
                String rk = recKey(act);
                if (CONSUMED.contains(rk) || QUEUED.contains(rk)) {
                    continue;
                }
                QUEUED.add(rk);
                final CountDownLatch latch = new CountDownLatch(1);
                INFLIGHT.put(rk, latch);
                lane.execute(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            pipelineRecord(act);
                        } catch (Throwable e) {
                            Log.w(TAG, "⚠️ 预取流水线异常已隔离: " + safeName(act) + " / " + e);
                        } finally {
                            latch.countDown();
                        }
                    }
                });
            }
        } catch (Throwable e) {
            Log.w(TAG, "⚠️ prefetchAhead 异常: " + e);
        }
    }

    private static boolean hasSerialTarget() {
        if (targets == null) {
            return true;
        }
        for (Object t : targets) {
            if (isSerialTarget(t)) {
                return true;
            }
        }
        return false;
    }

    /** 单条记录整条流水线：下载 → 落盘（转换口径） → 逐目标上传（结果存 DONE_UP/DL）。
     *  修7(二轮)：上传走 UploadEngine.upload 同形路径，真实 UploadResult 原样透传（保留 pending 语义与原始 message）；
     *  下载/上传均认领一次，与消费端二选一，绝不重复上传。 */
    private static void pipelineRecord(Object act) {
        String rk = recKey(act);
        if (CONSUMED.contains(rk) || ABANDONED.contains(rk)) {
            return;
        }
        if (!claim(CLAIM_DL, rk)) {
            return;
        }
        long t0 = System.currentTimeMillis();
        byte[] bytes = null;
        try {
            Object r = invokeDownloadDefault(mainRef, srcDs, ds2, act,
                    zFlag != null && zFlag, null, iArg != null ? iArg : 0, objArg);
            if (r instanceof byte[]) {
                bytes = (byte[]) r;
            }
        } catch (Throwable e) {
            Log.w(TAG, "⚠️ 预取下载失败: " + safeName(act) + " / " + e);
        }
        long t1 = System.currentTimeMillis();
        Log.i(TAG, "⏱ 分段计时-下载(预取) " + (t1 - t0) + "ms " + safeName(act));
        if (bytes == null || bytes.length < 100) {
            // 修5(五轮)：预取下载失败 → 释放下载认领并记 DL_FAIL，让消费端回退真实下载（不伪造空结果）
            DL_FAIL.add(rk);
            CLAIM_DL.remove(rk);
            Log.w(TAG, "⚠️ 预取下载失败/空数据，已释放认领交回消费端重下: " + safeName(act)
                    + "（" + (bytes == null ? "null" : bytes.length + "B") + "）");
            return;
        }
        DL.put(rk, bytes);
        File file = null;
        String name = safeName(act);
        try {
            Method isFit = Class.forName("com.jichi.ob.MainActivity")
                    .getMethod("access$isFit", Class.forName("com.jichi.ob.MainActivity"), byte[].class);
            boolean fit = Boolean.TRUE.equals(isFit.invoke(null, mainRef, bytes));
            String tag = fit ? "fit" : "gpx";
            Method gen = Class.forName("com.jichi.ob.util.FileNameGenerator")
                    .getMethod("generate",
                            Class.forName("com.jichi.ob.model.DataSource"),
                            Class.forName("com.jichi.ob.model.ActivityRecord"),
                            String.class);
            Object inst = Class.forName("com.jichi.ob.util.FileNameGenerator")
                    .getField("INSTANCE").get(null);
            String fn = (String) gen.invoke(inst, srcDs, act, tag);
            Method gcd = mainRef.getClass().getMethod("getCacheDir");
            file = new File((File) gcd.invoke(mainRef), fn);
            FileOutputStream fos = new FileOutputStream(file);
            try {
                fos.write(bytes);
            } finally {
                fos.close();
            }
            name = fn;
        } catch (Throwable e) {
            Log.w(TAG, "⚠️ 预取落盘失败: " + safeName(act) + " / " + e);
            // 预取没产出可用结果：收回下载认领并标记，交回消费端按原路径重来
            DL.remove(rk);
            DL_FAIL.add(rk);
            CLAIM_DL.remove(rk);
            return;
        }
        long t2 = System.currentTimeMillis();
        Log.i(TAG, "⏱ 分段计时-转换(预取落盘) " + (t2 - t1) + "ms " + safeName(act));
        if (targets == null) {
            return;
        }
        for (Object target : targets) {
            if (target == null || isSerialTarget(target)) {
                continue;
            }
            String key = keyOf(act, target);
            if (isSkippedLocal(act, target)) {
                continue;
            }
            // 修7(二轮)：认领制二选一——消费端已认领则预取端绝不重复上传
            // 修A(三轮)：先注册上传结果闸门，消费端据此等待真实结果
            CountDownLatch upLatch = UP_LATCH.get(key);
            if (upLatch == null) {
                upLatch = new CountDownLatch(1);
                CountDownLatch prev = UP_LATCH.putIfAbsent(key, upLatch);
                if (prev != null) {
                    upLatch = prev;
                }
            }
            if (!claim(CLAIM_UP, key)) {
                continue;
            }
            long t3 = System.currentTimeMillis();
            try {
                // 与消费端同形：UploadEngine.upload；真实 UploadResult 原样入 DONE_UP（保留 pending/message）
                Method m = Class.forName("com.jichi.ob.api.UploadEngine").getMethod(
                        "upload",
                        Class.forName("com.jichi.ob.model.DataSource"),
                        String.class, byte[].class,
                        Class.forName("com.jichi.ob.model.ActivityRecord"),
                        Map.class,
                        Class.forName("kotlin.coroutines.Continuation"));
                Object up = awaitSuspend(m, engineOf(), target, credentialOf(target), bytes, act, buildUploadMap());
                if (up != null) {
                    DONE_UP.put(key, up);
                } else {
                    DONE_UP.put(key, makeResult(false, safeName(target), "预取上传返回空结果", false, false));
                }
                Log.i(TAG, "⏱ 分段计时-上传HTTP(预取) " + (System.currentTimeMillis() - t3) + "ms "
                        + name + " -> " + safeName(target) + " -> " + up);
                // 修5(二轮)：仅 429/限流降串行
                maybeDegrade(up);
            } catch (Throwable e) {
                Log.w(TAG, "⚠️ 预取上传异常已隔离: " + name + " -> " + safeName(target) + " / " + e);
                // 修5(五轮)：预取上传失败必须把「真实失败结果」入库透传（pending=false + 原始 message），
                // 绝不造 pending=true 让消费端误以为还在跑
                Object failRes = makeResult(false, safeName(target),
                        "预取上传失败: " + e, false, false);
                if (failRes != null) {
                    DONE_UP.put(key, failRes);
                }
                if (isRateLimit(String.valueOf(e))) {
                    degradeOnce();
                }
            } finally {
                upLatch.countDown();
            }
        }
    }

    /** 认领制：同一键只允许第一次认领（预取端与消费端二选一）。 */
    private static boolean claim(java.util.Set<String> set, String key) {
        return set.add(key);
    }

    /** UploadEngine$UploadResult 构造（修7：仅用于「预取在途」等边界情形，pending 语义显式给出）。 */
    private static Object makeResult(boolean success, String targetId, String message,
                                     boolean pending, boolean skipped) {
        try {
            Class<?> c = Class.forName("com.jichi.ob.api.UploadEngine$UploadResult");
            return c.getConstructor(boolean.class, String.class, String.class, boolean.class, boolean.class)
                    .newInstance(success, targetId, message, pending, skipped);
        } catch (Throwable e) {
            Log.w(TAG, "⚠️ UploadResult 构造失败: " + e);
            return null;
        }
    }

    /** UploadEngine 实例（startSync 消费端持有；预取端同形调用）。
     *  修B(三轮)：UploadEngine 是 companion object 派生类、无 INSTANCE 字段，
     *  必须走 MainActivity 的 uploadEngine 访问器（与 startSync$5.smali 6558 同口径）；
     *  兜底用消费端首次 pipedUpload 捕获的实例。 */
    private static volatile Object engineRef;

    private static Object engineOf() {
        try {
            Method m = Class.forName("com.jichi.ob.MainActivity").getMethod(
                    "access$getUploadEngine$p", Class.forName("com.jichi.ob.MainActivity"));
            Object e = m.invoke(null, mainRef);
            if (e != null) {
                return e;
            }
        } catch (Throwable ignored) {
        }
        return engineRef;
    }

    /** 与消费端同口径的 tag（fit/gpx）。 */
    private static String fitTagOf(byte[] bytes) {
        try {
            Method isFit = Class.forName("com.jichi.ob.MainActivity")
                    .getMethod("access$isFit", Class.forName("com.jichi.ob.MainActivity"), byte[].class);
            return Boolean.TRUE.equals(isFit.invoke(null, mainRef, bytes)) ? "fit" : "gpx";
        } catch (Throwable e) {
            return "gpx";
        }
    }

    /** 修C(三轮)：上传 String 参数 = credential（非 fit/gpx tag）——与 startSync$5.smali 5383 同口径
     *  prefs.getCredential(target)；LOCAL_FOLDER 的 credential 即文件夹 URI（曾误传 tag 致 Invalid URI: fit/gpx）。 */
    private static String credentialOf(Object target) {
        try {
            Object prefs = prefsOf(mainRef);
            Object v = prefs.getClass().getMethod("getCredential",
                    Class.forName("com.jichi.ob.model.DataSource")).invoke(prefs, target);
            return v == null ? "" : String.valueOf(v);
        } catch (Throwable e) {
            return "";
        }
    }

    /** 与 startSync 主循环同口径的上传参数 map：行者 csrf 非空时 mapOf("csrf"->csrf)，否则空表
     *  （依据 MainActivity$startSync$5.smali 6182-6222：getXingzheCsrf → mapOf("csrf",csrf)/emptyMap）。 */
    private static Map<String, Object> buildUploadMap() {        Map<String, Object> m = new java.util.HashMap<>();
        try {
            Object prefs = prefsOf(mainRef);
            Object v = prefs.getClass().getMethod("getXingzheCsrf").invoke(prefs);
            String csrf = (v == null) ? null : String.valueOf(v);
            if (csrf != null && csrf.length() > 0 && !"null".equals(csrf)) {
                m.put("csrf", csrf);
            }
        } catch (Throwable ignored) {
        }
        return m;
    }

    /** 与主循环同口径的本地已同步判定：sourceShort_actId_to_targetShort。 */
    private static boolean isSkippedLocal(Object act, Object target) {
        try {
            Object prefs = prefsOf(mainRef);
            Method force = prefs.getClass().getMethod("isForceRetransmit");
            if (Boolean.TRUE.equals(force.invoke(prefs))) {
                return false;
            }
            String key = shortNameOf(srcDs) + "_" + idOf(act) + "_to_" + shortNameOf(target);
            Method isSynced = prefs.getClass().getMethod("isSynced", String.class);
            return Boolean.TRUE.equals(isSynced.invoke(prefs, key));
        } catch (Throwable e) {
            return false;
        }
    }

    /** 修7(二轮)：translate() 的恒 false/恒文案构造已废除——预取端直接透传 UploadEngine.upload 的
     *  真实 UploadResult（pending 语义与原始 message 保留）；仅「预取在途」边界情形用 makeResult 显式构造。 */

    /**
     * downloadActivity$default 的 cont 参数在签名中部（第 6 位），不能走“cont 追加到末尾”的通用等待。
     */
    private static Object invokeDownloadDefault(Object main, Object s1, Object s2, Object act,
                                                boolean z, Object cont, int i, Object obj) {
        try {
            Method m = findDownloadDefault();
            BlockCont bc = new BlockCont();
            Object useCont = (cont != null) ? cont : bc;
            Object r = m.invoke(null, main, s1, s2, act, z, useCont, i, obj);
            if (r == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
                return cont != null ? IntrinsicsKt.getCOROUTINE_SUSPENDED() : bc.await();
            }
            return unwrap(r);
        } catch (RuntimeException e) {
            throw e;
        } catch (Throwable e) {
            throw new RuntimeException(e);
        }
    }

    private static Method findDownloadDefault() throws Exception {
        for (Method m : Class.forName("com.jichi.ob.MainActivity").getDeclaredMethods()) {
            if (m.getName().equals("downloadActivity$default")) {
                m.setAccessible(true);
                return m;
            }
        }
        throw new NoSuchMethodException("downloadActivity$default");
    }

    // ================= 桥内公共：await / 键 / 杂项 =================

    /**
     * 四轮（挂起修复）：invoke + 等待挂起的整体执行体，只允许在桥类自有线程池里跑。
     * 调用方只等 Future，不直接执行 invoke，也不直接占着协程 worker 等闩。
     */
    private static Object invokeAndAwait(Method m, Object receiver, Object[] args) throws Exception {
        BlockCont cont = new BlockCont();
        Object[] all = new Object[args.length + 1];
        System.arraycopy(args, 0, all, 0, args.length);
        all[args.length] = cont;
        Object r = m.invoke(receiver, all);
        if (r == IntrinsicsKt.getCOROUTINE_SUSPENDED()) {
            return cont.await();
        }
        return unwrap(r);
    }

    /**
     * 四轮（挂起修复）：awaitSuspend 不再占用调用方协程 worker——
     * invoke+等待整体提交给桥类自有的有界命名线程池 jichi-ob-suspend-N，调用方只等 Future。
     * 三条硬要求：①有界（8 线程/队列 32，拒绝即失败回执，绝不无限排队）；
     * ②异常不吞（Failure 走 unwrap 正常返回结果，invoke 异常/池满/超时统一转成可捕获异常→失败结果）；
     * ③硬超时 5 分钟必出回执，绝不静默挂起。
     */
    static Object awaitSuspend(final Method m, final Object receiver, final Object... args) throws Exception {
        final Object[] pass = new Object[args.length];
        System.arraycopy(args, 0, pass, 0, args.length);
        Future<Object> future;
        try {
            future = SUSPEND_POOL.submit(new java.util.concurrent.Callable<Object>() {
                @Override
                public Object call() throws Exception {
                    return invokeAndAwait(m, receiver, pass);
                }
            });
        } catch (RejectedExecutionException rej) {
            Log.w(TAG, "⚠️ 挂起线程池已满，立即失败回执: " + m.getName());
            throw new RuntimeException("挂起线程池已满: " + m.getName(), rej);
        }
        try {
            return future.get(INFLIGHT_WAIT_MS, TimeUnit.MILLISECONDS);
        } catch (TimeoutException te) {
            future.cancel(true);
            Log.w(TAG, "⚠️ 挂起等待超时(5min)，立即失败回执: " + m.getName());
            throw new RuntimeException("挂起等待超时: " + m.getName(), te);
        } catch (ExecutionException ee) {
            Throwable cause = ee.getCause();
            if (cause instanceof Exception) {
                throw (Exception) cause;
            }
            throw new RuntimeException(cause);
        } catch (InterruptedException ie) {
            future.cancel(true);
            Thread.currentThread().interrupt();
            throw new RuntimeException("挂起等待被中断: " + m.getName(), ie);
        }
    }

    /** 修8：解包 Result$Failure，失败走正常失败分支（抛出调用方可捕获的异常），绝不把 Failure 对象返给调用方。 */
    static Object unwrap(Object r) {
        if (r != null && r.getClass().getName().equals("kotlin.Result$Failure")) {
            try {
                Throwable t = (Throwable) r.getClass().getField("exception").get(r);
                throw new RuntimeException("suspend 失败: " + t, t);
            } catch (RuntimeException e) {
                throw e;
            } catch (Throwable t) {
                throw new RuntimeException(t);
            }
        }
        return r;
    }

    static final class BlockCont implements Continuation<Object> {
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
            if (!latch.await(10, TimeUnit.MINUTES)) {
                throw new RuntimeException("上传桥等待超时");
            }
            return UploadPipeline.unwrap(result);
        }
    }

    private static boolean isSerialTarget(Object target) {
        String n = safeName(target);
        return n.contains("GARMIN") || n.contains("KEEP");
    }

    private static String safeName(Object ds) {
        try {
            if (ds instanceof Enum) {
                return ((Enum<?>) ds).name();
            }
            return String.valueOf(ds);
        } catch (Throwable e) {
            return "?";
        }
    }

    private static String shortNameOf(Object ds) {
        try {
            return String.valueOf(ds.getClass().getMethod("getShortName").invoke(ds));
        } catch (Throwable e) {
            return safeName(ds);
        }
    }

    private static String idOf(Object act) {
        try {
            return String.valueOf(act.getClass().getMethod("getId").invoke(act));
        } catch (Throwable e) {
            return safeName(act);
        }
    }

    /** 修4：真实稳定键（记录 getId() + 目标名），绝不使用 identityHashCode。 */
    static String keyOf(Object act, Object target) {
        return idOf(act) + "|" + safeName(target).toLowerCase(Locale.ROOT);
    }

    private static String recKey(Object act) {
        return "rec:" + idOf(act);
    }

    private static Object readField(Object o, String name) {
        if (o == null) {
            return null;
        }
        try {
            Field f = o.getClass().getDeclaredField(name);
            f.setAccessible(true);
            return f.get(o);
        } catch (Throwable e) {
            return null;
        }
    }

    private static void merge(Object act, Object target, Triple tr) {
        String key = keyOf(act, target);
        DONE.merge(key, tr, (a, b) -> new Triple(
                Integer.valueOf((int) (num(a.getFirst()) + num(b.getFirst()))),
                Integer.valueOf((int) (num(a.getSecond()) + num(b.getSecond()))),
                Integer.valueOf((int) (num(a.getThird()) + num(b.getThird())))));
    }

    private static long num(Object o) {
        return (o instanceof Number) ? ((Number) o).longValue() : 0L;
    }

    private static void sleepQuiet(long ms) {
        try {
            Thread.sleep(ms);
        } catch (InterruptedException ignored) {
        }
    }
}
