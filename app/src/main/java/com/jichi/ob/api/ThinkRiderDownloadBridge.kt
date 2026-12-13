package com.jichi.ob.api

import kotlinx.coroutines.runBlocking

/**
 * v9.7.5：智骑 FIT 下载桥（自动同步）。
 *
 * 由 Kotlin 编译器生成字节码（kotlinc + d8 + baksmali），不手写 smali。
 * 起因：AutoSyncService / AutoSyncWorker 的 downloadActivity 桥块手改时误用
 * 非 suspend 签名 downloadFit(String,String)[B，而 ThinkRiderApi 真签名是
 * suspend downloadFit(String,String,Continuation)Object —— 自动同步走到必 NoSuchMethodError。
 *
 * 语义与 ThinkRiderApi.downloadFit 完全一致：
 * withContext(Dispatchers.IO) + OkHttp 同步 execute，非 200 / 空体返回 null，异常内部捕获返回 null，不向外抛。
 *
 * 线程约定（2026-12-13 证据）：调用点在 Dispatchers.IO（AutoSyncService.serviceScope）
 * 或 WorkManager 后台执行器（AutoSyncWorker.doWork）；runBlocking 只阻塞当前后台线程，
 * 内部 downloadFit 把网络任务投递 IO 线程池执行，不依赖被阻塞线程推进，无主线程阻塞、无死锁面。
 */
object ThinkRiderDownloadBridge {

    @JvmStatic
    fun downloadFit(token: String, routeId: String): ByteArray? =
        runBlocking { ThinkRiderApi().downloadFit(token, routeId) }
}
