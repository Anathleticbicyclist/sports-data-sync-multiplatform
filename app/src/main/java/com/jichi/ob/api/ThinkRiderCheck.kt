package com.jichi.ob.api

import kotlinx.coroutines.runBlocking

/**
 * v9.7.5: 智骑登录检查桥。
 * 非 suspend 同步入口，由 Kotlin 编译器生成字节码，替代在协程状态机（checkAllLogins$1 /
 * fetchUsernameAfterLogin$3）中手改 smali —— 2026-12-12 VerifyError 教训：
 * 手改状态机借用恢复态寄存器（v11 Undefined）导致整类被拒。
 * 调用方为普通方法（checkAllLogins$app_devRelease 壳、openThinkriderLogin 登录回调），
 * 运行在 Dispatchers.IO，runBlocking 阻塞无害。
 */
object ThinkRiderCheck {
    @JvmStatic
    fun checkBlocking(token: String?): String? {
        if (token.isNullOrEmpty()) return null
        return try {
            runBlocking { ThinkRiderApi().getUsername(token) }
        } catch (e: Exception) {
            null
        }
    }
}
