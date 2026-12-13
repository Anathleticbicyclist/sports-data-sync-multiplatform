package com.jichi.ob.api

import com.jichi.ob.model.DataSource
import com.jichi.ob.util.PrefsManager

/**
 * v9.7.5：智骑登录回调桥。
 *
 * 非 suspend 普通入口，由 Kotlin 编译器生成字节码，替代在
 * MainActivity$openThinkriderLogin$2$1.invokeSuspend$lambda$0 中手改 smali——
 * 2026-12-13 VerifyError 教训：手改块借 v0 作 int scratch（move-result v0），
 * 与恢复态 null 占位（move-object x, v0）撞型，copy-reference v7<-v0 type=Integer，整类被拒。
 *
 * applyUsername：昵称非空直接用昵称，否则回退 ThinkRiderCheck.checkBlocking(已存 token)；
 *                两者皆空则不写入（与原手改块输出语义一致）。
 * failureMessage：lastLoginError 非空用之，否则默认“请检查网络连接与账号密码”。
 */
object ThinkRiderLoginBridge {

    @JvmStatic
    fun applyUsername(prefs: PrefsManager, ds: DataSource, nickname: String?) {
        val resolved: String? =
            if (!nickname.isNullOrEmpty()) nickname
            else ThinkRiderCheck.checkBlocking(prefs.getThinkriderToken())
        if (resolved != null) {
            prefs.saveUsername(ds, resolved)
        }
    }

    @JvmStatic
    fun failureMessage(lastError: String?): String =
        if (!lastError.isNullOrEmpty()) lastError else "请检查网络连接与账号密码"
}
