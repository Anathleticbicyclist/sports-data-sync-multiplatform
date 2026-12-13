package com.jichi.ob.api

import android.util.Log
import com.jichi.ob.GpxToFitConverter
import com.jichi.ob.model.ActivityRecord
import com.jichi.ob.api.BlackbirdApi
import com.jichi.ob.api.BrytonApi
import com.jichi.ob.api.GiantApi
import com.jichi.ob.model.DataSource
import com.jichi.ob.model.UploadSupport
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import okhttp3.MediaType.Companion.toMediaType
import okhttp3.MultipartBody
import okhttp3.OkHttpClient
import okhttp3.Request
import okhttp3.RequestBody.Companion.toRequestBody
import org.json.JSONObject
import java.security.MessageDigest
import java.util.concurrent.TimeUnit
import com.jichi.ob.util.FileNameGenerator
import com.jichi.ob.util.GpxTimeFixer

/**
 * 统一上传引擎（v6.1.1 逆向流动核心）
 * 支持上传到：Outbase / iGPSPORT / 行者 / 迈金 / 黑鸟 / 捷安特
 * v7.8.0: 新增捷安特(纯API直传)；百锐腾仍为开发中
 */
class UploadEngine(private val context: android.content.Context? = null) {

    companion object {
        private const val TAG = "UploadEngine"

        /** v7.6.3: 顽鹿OTM新上传接口（2026-09实测可用，字段名 jilu0 + token鉴权） */
        private const val MAGENE_BASE = "https://otm.onelap.cn"
        private const val MAGENE_UPLOAD_URL = "$MAGENE_BASE/api/otm/ride_record/upload/fit"
    }

    /** v6.2.6: Outbase GPX→FIT 转换桥（Outbase官方gpx2fit库，复用WebBridge/bridge.html/gpx2fit.js） */
    private val outbaseBridge: com.jichi.ob.util.WebBridge? by lazy {
        context?.let { com.jichi.ob.util.WebBridge(it) }
    }

    private val client = OkHttpClient.Builder()
        .connectTimeout(30, TimeUnit.SECONDS)
        .readTimeout(120, TimeUnit.SECONDS)
        .writeTimeout(300, TimeUnit.SECONDS)
        .followRedirects(true)
        .build()

    private val outbaseApi = OutbaseApi()
    private val blackbirdApi = BlackbirdApi()
    private val brytonApi = BrytonApi()
    private val giantApi = GiantApi()
    private val garminApi = GarminApi()
    private val corosApi = CorosApi()
    private val intervalsIcuApi = IntervalsIcuApi()

    data class UploadResult(
        val success: Boolean,
        val targetId: String = "",
        val message: String = "",
        val skipped: Boolean = false,
        val pending: Boolean = false  // v9.7.5: 待确认标记（与出包树字段对齐；旧调用不传默认 false）
    )

    /**
     * 上传FIT文件到目标平台
     */
    suspend fun upload(
        target: DataSource,
        credential: String,
        fitData: ByteArray,
        record: ActivityRecord,
        extra: Map<String, String> = emptyMap()
    ): UploadResult = withContext(Dispatchers.IO) {
        val support = UploadSupport.fromDataSource(target)
        if (!support.available) {
            return@withContext UploadResult(false, message = "${target.displayName}上传功能${support.note}")
        }

        // ===== v6.3.17 统一时间适配矩阵（仅GPX，FIT不动）=====
        // 下载端统一产出【标准UTC带Z】GPX；上传端按目标平台时区输出。
        //  A) 走官方gpx2fit(Date.parse带Z按UTC)：Outbase/黑鸟 → 保持UTC
        //  B) 国产平台直接吃GPX、按GPX时钟数字显示：iGPSPORT/行者/迈金 → 需北京时间(UTC+8)
        val isGpxFile = !com.jichi.ob.GpxToFitConverter.isFit(fitData)

        // ===== v7.9.4: Keep 上传策略修正 =====
        // 用户反馈 iGPSPORT 对自研 FIT 解析严格（缺 header → id=null 不落库）。
        // ① GpxToFitConverter 已修复数据消息缺 header 缺陷（v7.9.4），自研 FIT 已标准合法；
        // ② 但用户明确要求 Keep 直传 GPX 保证运动类型可解析：iGPSPORT 支持 GPX 直传（.gpx 扩展名），
        //    且 Keep GPX 已带 <type> 运动类型标记 + GCJ→WGS-84 坐标转换，类型/坐标双正确。
        // 结论：iGPSPORT 恢复直传 GPX；Outbase 只收 FIT（CDN 硬编码 .fit）继续走修复后自研 FIT（sport 正确）；
        //    迈金（官方直传+坐标引擎）、黑鸟（自研FIT兼容存疑，保留官方gpx2fit）仍为例外。
        val isPreConverted = isGpxFile && record.source == DataSource.KEEP &&
            target != DataSource.MAGENE && target != DataSource.BLACKBIRD && target != DataSource.IGPSPORT
        // 预转换后统一使用的数据（Keep 场景下为 FIT，其余为原 GPX）
        val workingData: ByteArray = if (isPreConverted) {
            try {
                val f = com.jichi.ob.GpxToFitConverter.convert(fitData)
                Log.d(TAG, "Keep GPX预转FIT(自动识别sport): ${fitData.size} -> ${f.size} bytes (目标=${target.displayName})")
                f
            } catch (e: Exception) {
                Log.w(TAG, "Keep GPX预转FIT失败: ${e.message}")
                // v9.7.3：不再把原始 GPX 当 FIT 往下传，改生成最小合法 FIT；再失败保留原字节（旧口径）
                try {
                    com.jichi.ob.GpxToFitConverter.convertMinimalForRecord(fitData, record)
                } catch (e2: Exception) {
                    Log.w(TAG, "Keep GPX最小FIT也失败: ${e2.message}")
                    fitData
                }
            }
        } else fitData
        // 预转换后已为 FIT，不再参与 GPX 时区适配
        val isGpxForTimeFix = if (isPreConverted) false else isGpxFile

        // 第一步 源归一化为UTC：行者源是"北京时间标Z"，减8；黑鸟等源本就是UTC
        val utcData = if (isGpxForTimeFix && record.source == DataSource.XINGZHE) {
            try {
                val f = com.jichi.ob.util.GpxTimeFixer.fixGpxTime(workingData, 8)
                Log.d(TAG, "源归一化: 行者GPX减8→UTC，目标=${target.displayName}"); f
            } catch (e: Exception) { Log.w(TAG, "行者源归一化失败: ${e.message}"); workingData }
        } else workingData
        // 第二步 按目标时区：B类国产直传GPX平台 UTC+8，A类gpx2fit平台保持UTC
        // v6.4.1: 行者从localTimeTargets移除——行者上传强制GPX→FIT, FIT是标准UTC时间戳, 不需+8
        val localTimeTargets = setOf(DataSource.IGPSPORT, DataSource.MAGENE)
        val finalData = if (isGpxForTimeFix && localTimeTargets.contains(target)) {
            try {
                val f = com.jichi.ob.util.GpxTimeFixer.fixGpxTime(utcData, -8) // -8=加8→北京时间
                Log.d(TAG, "目标适配: ${record.source.displayName}→${target.displayName} GPX+8(北京显示)"); f
            } catch (e: Exception) { Log.w(TAG, "目标时区适配失败: ${e.message}"); utcData }
        } else utcData

        // v7.1.2: 回滚行者→iGPSPORT的FIT时间戳修正（多次尝试均导致iGPSPORT解析失败，不再处理时间问题）
        // 行者FIT直接上传iGPSPORT，不做任何修改
        val uploadData = finalData

        // v9.7.0 修复：Outbase 分支必须显式 return，上传完直接返回自己的结果。
        // v9.6.9 出包 dex 里，Outbase 分支执行完 uploadToOutbase 后没有返回，
        // 顺序落入紧邻的 Strava 分支（uploadToStravaWeb），结果被 Strava 覆盖，
        // 表现为上传 Outbase 却报「Strava 登录已失效，请重新登录」，与 Strava 凭证无关。
        when (target) {
            DataSource.OUTBASE -> return@withContext uploadToOutbase(credential, uploadData, record, extra)
            DataSource.IGPSPORT -> uploadToIgpsport(credential, uploadData, record, extra)
            // v9.7.5: 智骑分支显式 return（与 Outbase 同口径，杜绝落穿到下一分支被覆盖的老坑）
            DataSource.THINKRIDER -> return@withContext ThinkRiderApi.uploadFromEngine(credential, uploadData, record, outbaseBridge)
            DataSource.XINGZHE -> uploadToXingzhe(credential, uploadData, record, extra)
            DataSource.MAGENE -> uploadToMagene(credential, uploadData, record, extra)
            DataSource.BLACKBIRD -> uploadToBlackbird(credential, uploadData, record, extra)
            DataSource.BRYTON -> uploadToBryton(credential, uploadData, record, extra)
            DataSource.GIANT -> uploadToGiant(credential, uploadData, record, extra)
            DataSource.GARMIN_COM -> uploadToGarmin(credential, uploadData, record, DataSource.GARMIN_COM)
            DataSource.GARMIN_CN -> uploadToGarmin(credential, uploadData, record, DataSource.GARMIN_CN)
            DataSource.COROS_CN -> uploadToCoros(credential, uploadData, record)
            DataSource.COROS_INT -> uploadToCoros(credential, uploadData, record)
            DataSource.WAHOO -> uploadToWahoo(credential, uploadData, record)
            DataSource.INTERVALS_ICU -> uploadToIntervalsIcu(credential, uploadData, record, extra)
            DataSource.KOMOT -> uploadToKomoot(credential, uploadData, record)
            DataSource.SUUNTO -> uploadToSuunto(credential, uploadData, record)
            else -> UploadResult(false, message = "${target.displayName}上传功能开发中")
        }
    }

    /**
     * v7.9.6: Komoot 上传（官方内部API，POST 二进制，Basic(email, token)）。
     * - GPX：直接上传，query 带 sport（Komoot GPX 需要 sport 参数确定类型）
     * - FIT：直接上传（sport 已写入文件，无需 query）
     * 响应 201=新建 / 202=重复。
     */
    private suspend fun uploadToKomoot(
        credential: String, data: ByteArray, record: ActivityRecord
    ): UploadResult = withContext(Dispatchers.IO) {
        try {
            val email = (context?.let {
                com.jichi.ob.util.PrefsManager(it).getKomootAccount()
            }) ?: ""
            if (email.isBlank()) {
                return@withContext UploadResult(false, message = "Komoot上传失败: 未获取到账号邮箱")
            }
            val api = KomootApi()
            val isFit = com.jichi.ob.GpxToFitConverter.isFit(data)
            val sport = api.mapToKomootSport(record)
            val (ok, msg) = api.upload(email, credential, data, record, isFit, sport)
            UploadResult(ok, message = msg)
        } catch (e: Exception) {
            Log.e(TAG, "uploadToKomoot error", e)
            UploadResult(false, message = "Komoot上传失败: ${e.message}")
        }
    }

    /**
     * v7.9.6: Suunto 上传（三步：POST /v2/upload → PUT uploadUrl → 轮询状态）。
     * Suunto 仅接受 FIT，若上游是 GPX 先经 GpxToFitConverter 转换。
     */
    private suspend fun uploadToSuunto(
        credential: String, data: ByteArray, record: ActivityRecord
    ): UploadResult = withContext(Dispatchers.IO) {
        try {
            val subKey = (context?.let {
                com.jichi.ob.util.PrefsManager(it).getSuuntoSubscriptionKey()
            }) ?: ""
            if (subKey.isBlank()) {
                return@withContext UploadResult(false, message = "松拓上传失败: 未配置Subscription Key")
            }
            val fitData = if (com.jichi.ob.GpxToFitConverter.isFit(data)) data else {
                try {
                    Log.d(TAG, "松拓: GPX转FIT(${data.size} bytes)")
                    com.jichi.ob.GpxToFitConverter.convert(data)
                } catch (e: Exception) {
                    Log.w(TAG, "松拓GPX转FIT失败: ${e.message}")
                    data
                }
            }
            val (ok, msg) = SuuntoApi().upload(credential, subKey, fitData, record)
            UploadResult(ok, message = msg)
        } catch (e: Exception) {
            Log.e(TAG, "uploadToSuunto error", e)
            UploadResult(false, message = "松拓上传失败: ${e.message}")
        }
    }

    // ===== Outbase 上传（已验证可用）=====
    private suspend fun uploadToOutbase(
        sessionId: String, fitData: ByteArray, record: ActivityRecord, extra: Map<String, String>
    ): UploadResult {
        return try {
            // v6.3.5/v6.3.13: Outbase上传——GPX用官方gpx2fit转FIT（与正式版一致，能正确处理时间和心率）
            // v7.9.2: Keep运动类型修复——官方gpx2fit.js 无法识别 Keep 运动类型（默认骑行），
            //         Keep 来源直接走自研转换器（自动从 GPX <name> 读 running/cycling/hiking 标记写对 sport）
            val uploadData = if (com.jichi.ob.GpxToFitConverter.isFit(fitData)) {
                fitData
            } else if (record.source == DataSource.KEEP) {
                try {
                    val f = com.jichi.ob.GpxToFitConverter.convert(fitData)
                    Log.d(TAG, "Outbase Keep->FIT(自研, 自动识别sport): ${fitData.size} -> ${f.size} bytes")
                    f
                } catch (e: Exception) {
                    Log.w(TAG, "Outbase Keep自研转换失败: ${e.message}")
                    // v9.7.3: 不再把原始 GPX 当 .fit 上传（Outbase 按 FIT 解析必"处理失败"）——
                    // 改走 convertMinimal 生成最小合法 FIT（保留时长/距离/卡路里/心率）；
                    // convertMinimal 再失败由外层 catch 判失败，杜绝无效文件上传
                    com.jichi.ob.GpxToFitConverter.convertMinimal(fitData, parseEpoch(record.startTime))
                }
            } else {
                val officialFit = try {
                    if (outbaseBridge != null) {
                        val f = outbaseBridge!!.convertGpxToFit(fitData)
                        Log.d(TAG, "Outbase GPX->FIT(官方gpx2fit): ${fitData.size} -> ${f.size} bytes")
                        f
                    } else null
                } catch (e: Exception) {
                    Log.w(TAG, "Outbase 官方gpx2fit转换失败: ${e.message}")
                    null
                }
                officialFit ?: try {
                    val f = com.jichi.ob.GpxToFitConverter.convert(fitData)
                    Log.d(TAG, "Outbase GPX->FIT(自研兜底): ${fitData.size} -> ${f.size} bytes")
                    f
                } catch (e: Exception) {
                    Log.w(TAG, "Outbase 自研转换也失败: ${e.message}")
                    // v9.7.3: 转换彻底失败直接判失败，禁止把原始 GPX 当 .fit 回传 Outbase
                    return UploadResult(false, message = "Outbase FIT转换失败(源数据非FIT): ${e.message}")
                }
            }
            val fileName = FileNameGenerator.generate(DataSource.OUTBASE, record, "fit")
            val (msg, skipped, _) = outbaseApi.upload(sessionId, null, uploadData, fileName)
            // v7.9.4: Outbase 服务端处理为异步（"待处理"），大批量秒传易触发服务端限流导致"处理失败"。
            // 每条成功后节流 400ms，摊平上传频率，降低风控概率（271条≈2分钟，可接受）。
            kotlinx.coroutines.delay(400)
            UploadResult(!skipped && msg.contains("成功"), message = msg, skipped = skipped)
        } catch (e: Exception) {
            Log.e(TAG, "Outbase upload error", e)
            UploadResult(false, message = "Outbase上传失败: ${e.message}")
        }
    }

    // ===== iGPSPORT 上传（OSS直传流程，经网页版逆向验证：getSignedUrl→PUT→uploadByOss）=====
    // v6.2.3 修复：按文件类型选择扩展名（FIT用.fit，GPX用.gpx）。行者等来源下载的是GPX，
    // 若仍以.fit上传，iGPSPORT按FIT解析GPX会失败→不落库但接口返回success→误报"成功(id=null)"。
    // 同时OSS PUT 不能携带 Content-Type（否则OSS签名校验403 SignatureDoesNotMatch→文件未上传）。
    private fun uploadToIgpsport(
        token: String, fitData: ByteArray, record: ActivityRecord, extra: Map<String, String>
    ): UploadResult {
        val start = System.currentTimeMillis()
        return try {
            // 按文件头判断真实类型：FIT以 .FIT 开头（offset 8-9）
            val isFitFile = fitData.size >= 14 &&
                fitData[8] == '.'.code.toByte() && fitData[9] == 'F'.code.toByte()
            val ext = if (isFitFile) "fit" else "gpx"
            val fileName = FileNameGenerator.generate(DataSource.IGPSPORT, record, ext)
            val authHeaders = mapOf(
                "Authorization" to "Bearer $token",
                "User-Agent" to "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36",
                "Origin" to "https://app.igpsport.cn",
                "Referer" to "https://app.igpsport.cn/"
            )

            // 1) 获取OSS签名URL（扩展名须与文件类型一致，GPX用.gpx否则解析失败）
            val signedReq = Request.Builder()
                .url("https://prod.zh.igpsport.com/service/sportg/third-party-server/oss/getSignedUrl?fileExtension=.$ext")
                .apply { authHeaders.forEach { (k, v) -> addHeader(k, v) } }
                .get().build()
            client.newCall(signedReq).execute().use { resp ->
                val bodyStr = resp.body?.string()?.trim() ?: ""
                Log.d(TAG, "iGPSPORT getSignedUrl HTTP ${resp.code}: ${bodyStr.take(200)}")
                if (resp.code == 401 || resp.code == 403) {
                    return UploadResult(false, message = "iGPSPORT上传失败: 登录已过期(HTTP ${resp.code})，请重新登录igp")
                }
                if (resp.code != 200) {
                    return UploadResult(false, message = "iGPSPORT上传失败: 获取上传地址HTTP ${resp.code}")
                }
                val json = try { JSONObject(bodyStr) } catch (_: Exception) { null }
                // 返回结构: {"code":0,"message":"success","data":{"ossId":"...","signedUrl":"https://..."}}
                val dataObj = json?.optJSONObject("data")
                val signedUrl = dataObj?.optString("signedUrl", "") ?: ""
                val ossId = dataObj?.optString("ossId", "") ?: ""
                if (signedUrl.isEmpty()) {
                    return UploadResult(false, message = "iGPSPORT上传失败: 未获取到上传地址 ${bodyStr.take(100)}")
                }

                // 2) PUT 文件到OSS（v6.2.3: OSS签名URL绑定Content-Type校验，携带Content-Type会403
                //    SignatureDoesNotMatch→文件未上传。故先不带Content-Type直传，403/400时再尝试带Content-Type）
                val ossError = StringBuilder()
                var putCode: Int? = null
                // 尝试①：不带 Content-Type（OSS签名URL的标准直传方式，已验证HTTP 200）
                val putReq1 = Request.Builder()
                    .url(signedUrl)
                    .put(fitData.toRequestBody(null))
                    .build()
                client.newCall(putReq1).execute().use { pr ->
                    putCode = pr.code
                    if (pr.code in 200..299) {
                        // 成功，直接进入第3步
                    } else {
                        val errBody = pr.body?.string()?.trim() ?: ""
                        Log.w(TAG, "iGPSPORT OSS PUT#1 HTTP ${pr.code}: $errBody")
                        ossError.append("PUT#$putCode $errBody")
                        // 尝试②：带 Content-Type（兼容部分绑定Content-Type的签名URL）
                        if (pr.code == 403 || pr.code == 400) {
                            val putReq2 = Request.Builder()
                                .url(signedUrl)
                                .addHeader("Content-Type", "application/octet-stream")
                                .put(fitData.toRequestBody("application/octet-stream".toMediaType()))
                                .build()
                            client.newCall(putReq2).execute().use { pr2 ->
                                if (pr2.code in 200..299) {
                                    putCode = 200
                                } else {
                                    val errBody2 = pr2.body?.string()?.trim() ?: ""
                                    Log.w(TAG, "iGPSPORT OSS PUT#2 HTTP ${pr2.code}: $errBody2")
                                    ossError.append(" | PUT2#${pr2.code} $errBody2")
                                    putCode = pr2.code
                                }
                            }
                        }
                    }
                }
                if (putCode == null || putCode !in 200..299) {
                    return UploadResult(false, message = "iGPSPORT上传失败: OSS上传HTTP $putCode ${ossError.toString().take(200)}")
                }

                // 3) 通知iGPSPORT解析（uploadByOss）；v6.3.14补充title/name活动标题
                val actTitle = record.title.ifBlank { "骑行" }
                val body = JSONObject()
                    .put("fileName", fileName)
                    .put("ossName", ossId)
                    .put("title", actTitle)
                    .put("name", actTitle)
                    .put("activityName", actTitle)
                val notifyReq = Request.Builder()
                    .url("https://prod.zh.igpsport.com/service/web-gateway/web-analyze/activity/uploadByOss")
                    .apply { authHeaders.forEach { (k, v) -> addHeader(k, v) } }
                    .addHeader("Content-Type", "application/json")
                    .post(body.toString().toRequestBody("application/json".toMediaType()))
                    .build()
                client.newCall(notifyReq).execute().use { resp2 ->
                    val result = resp2.body?.string()?.trim() ?: ""
                    val cost = System.currentTimeMillis() - start
                    Log.d(TAG, "iGPSPORT uploadByOss HTTP ${resp2.code} (${cost}ms): ${result.take(300)}")
                    if (resp2.code == 200) {
                        val j2 = try { JSONObject(result) } catch (_: Exception) { null }
                        val code = j2?.optInt("code", -1) ?: -1
                        if (code == 200 || code == 0) {
                            // v8.1.6 实测结论：iGPSPORT uploadByOss 是【异步解析】——
                            // 只要 code∈{200,0} 即已入队处理，返回的 data 常为空（或为任务id），
                            // 数据随后在 iGPSPORT 端异步解析入库。此前把"data 为空"判为失败是误报，
                            // 导致明明已入库仍显示红色失败。data 非空时带上 id 便于核对。
                            var id = j2?.optString("data", "") ?: ""
                            if (id.isBlank() || id == "null") {
                                val dataObj = j2?.optJSONObject("data")
                                id = dataObj?.optString("id", "") ?: ""
                            }
                            if (id.isBlank() || id == "null") {
                                UploadResult(true, message = "iGPSPORT已接收，异步解析中，稍后可在iGPSPORT查看")
                            } else {
                                UploadResult(true, targetId = id, message = "iGPSPORT上传成功(id=$id)")
                            }
                        } else {
                            UploadResult(false, message = "iGPSPORT上传失败: ${result.take(150)}")
                        }
                    } else if (resp2.code == 401 || resp2.code == 403) {
                        UploadResult(false, message = "iGPSPORT上传失败: 登录已过期(HTTP ${resp2.code})")
                    } else {
                        UploadResult(false, message = "iGPSPORT上传失败: HTTP ${resp2.code} ${result.take(100)}")
                    }
                }
            }
        } catch (e: Exception) {
            Log.e(TAG, "iGPSPORT upload error", e)
            UploadResult(false, message = "iGPSPORT上传失败: ${e.message}")
        }
    }

    // ===== 行者 上传（网页版上传接口 api/v1/fit/upload）=====
    private suspend fun uploadToXingzhe(
        sessionId: String, fitData: ByteArray, record: ActivityRecord, extra: Map<String, String>
    ): UploadResult {
        val start = System.currentTimeMillis()
        return try {
            // v6.4.2修复: 行者接口只吃FIT, GPX必须先转FIT, 否则服务器HTTP 500
            // 用Outbase同款官方gpx2fit.js(WebBridge), 自研GpxToFitConverter兜底
            val uploadData = if (!GpxToFitConverter.isFit(fitData)) {
                val officialFit = try {
                    if (outbaseBridge != null) {
                        val f = outbaseBridge!!.convertGpxToFit(fitData, add8Hours = false)
                        Log.d(TAG, "行者 GPX→FIT(官方gpx2fit): ${fitData.size} -> ${f.size} bytes")
                        f
                    } else null
                } catch (e: Exception) {
                    Log.w(TAG, "行者 官方gpx2fit转换失败: ${e.message}")
                    null
                }
                officialFit ?: try {
                    val f = GpxToFitConverter.convert(fitData)
                    Log.d(TAG, "行者 GPX→FIT(自研兜底): ${fitData.size} -> ${f.size} bytes")
                    f
                } catch (e: Exception) {
                    Log.w(TAG, "行者 自研转换也失败: ${e.message}")
                    com.jichi.ob.GpxToFitConverter.convertMinimal(fitData, parseEpoch(record.startTime))
                }
            } else fitData

            val fileName = FileNameGenerator.generate(DataSource.XINGZHE, record, "fit")
            val csrf = extra["csrf"] ?: ""

            // 行者官方上传接口（v6.2.1 实测修复）：POST /api/v1/fit/upload/
            // 旧接口 /api/v1/workout/upload/ (file+随机uuid) 只存文件不解析 → 平台不显示(is_valid=0)
            // 正确接口需字段 fit_file + md5(文件MD5)，返回 data.workout_id 且 handle_msg=ok → 正常入库(is_valid=1)
            val md5 = MessageDigest.getInstance("MD5").digest(uploadData).joinToString("") { "%02x".format(it) }
            val body = MultipartBody.Builder()
                .setType(MultipartBody.FORM)
                .addFormDataPart("fit_file", fileName, uploadData.toRequestBody("application/octet-stream".toMediaType()))
                .addFormDataPart("md5", md5)
                .build()

            val reqBuilder = Request.Builder()
                .url("https://www.imxingzhe.com/api/v1/fit/upload/")
                .addHeader("Cookie", "sessionid=$sessionId${if (csrf.isNotEmpty()) "; csrftoken=$csrf" else ""}")
                .addHeader("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36")
                .addHeader("Referer", "https://www.imxingzhe.com/upload/fit")
                .addHeader("Accept", "application/json")
            if (csrf.isNotEmpty()) reqBuilder.addHeader("X-CSRFToken", csrf)
            val req = reqBuilder.post(body).build()

            client.newCall(req).execute().use { resp ->
                val result = resp.body?.string()?.trim() ?: ""
                val cost = System.currentTimeMillis() - start
                Log.d(TAG, "Xingzhe upload HTTP ${resp.code} (${cost}ms): ${result.take(300)}")
                // 行者认证失败返回特征：HTTP 401/403，或 body 含 "Authentication credentials / not provided"，
                // 或 body.code == 401（曾出现 HTTP 200 + code:401 的情况），统一识别为"登录已过期"
                val authFail = resp.code == 401 || resp.code == 403 ||
                    result.contains("Authentication credentials") ||
                    result.contains("credentials were not provided") ||
                    result.contains("not provided") ||
                    (try { JSONObject(result).optInt("code", -1) == 401 } catch (_: Exception) { false })
                when {
                    authFail ->
                        UploadResult(false, message = "行者上传失败: 行者登录已过期或失效，请重新登录行者")
                    resp.code == 200 -> {
                        val json = try { JSONObject(result) } catch (_: Exception) { null }
                        val code = json?.optInt("code", -1) ?: -1
                        val dataObj = json?.optJSONObject("data")
                        val workoutId = dataObj?.optLong("workout_id", 0L) ?: 0L
                        val handleMsg = dataObj?.optString("handle_msg", "") ?: ""
                        // 正确解析：返回 workout_id>0 且 handle_msg=ok（或含 msg=上传成功）
                        if (code == 0 && workoutId > 0) {
                            UploadResult(true, targetId = workoutId.toString(), message = "行者上传成功(id=$workoutId)")
                        } else {
                            // v7.5.9: 行者重复文件识别（code:9006 或 "文件已上传"）→ 归为跳过
                            val isDuplicate = result.contains("文件已上传") || result.contains("9006")
                            if (isDuplicate) {
                                UploadResult(false, message = "重复文件已上传过，自动跳过", skipped = true)
                            } else {
                                UploadResult(false, message = "行者上传失败: ${json?.optString("msg") ?: result.take(100)}")
                            }
                        }
                    }
                    else -> {
                        // v7.5.9: 行者重复文件识别（HTTP 400 + code:9006 + "文件已上传"）→ 归为跳过
                        val isDuplicate = resp.code == 400 && (result.contains("9006") || result.contains("文件已上传"))
                        if (isDuplicate) {
                            UploadResult(false, message = "重复文件已上传过，自动跳过", skipped = true)
                        } else {
                            UploadResult(false, message = "行者上传失败: HTTP ${resp.code} ${result.take(100)}")
                        }
                    }
                }
            }
        } catch (e: Exception) {
            Log.e(TAG, "Xingzhe upload error", e)
            UploadResult(false, message = "行者上传失败: ${e.message}")
        }
    }

    private suspend fun uploadToMagene(
        token: String, fitData: ByteArray, record: ActivityRecord, extra: Map<String, String>
    ): UploadResult {
        val start = System.currentTimeMillis()
        return try {
            if (token.isBlank()) return UploadResult(false, message = "迈金未登录，请先登录迈金")

            // v8.4.2: 迈金只收FIT。GPX源转FIT——直接用自研转换器（完整file_id/session/lap/activity/record消息流）。
            // 官方gpx2fit.js只生成file_id+record，缺session/lap/activity汇总，迈金异步入库时丢弃。
            var convertedNote: String
            val uploadBytes: ByteArray = if (GpxToFitConverter.isFit(fitData)) {
                convertedNote = ""
                fitData
            } else {
                Log.d(TAG, "迈金 GPX源 ${fitData.size} bytes，转FIT（自研完整消息流）...")
                try {
                    val f = GpxToFitConverter.convert(fitData)
                    convertedNote = " (GPX→FIT ${fitData.size}→${f.size}字节)"
                    f
                } catch (e: Exception) {
                    Log.w(TAG, "迈金 GPX->FIT失败: ${e.message}")
                    convertedNote = " (⚠️转换失败: ${e.message})"
                    com.jichi.ob.GpxToFitConverter.convertMinimal(fitData, parseEpoch(record.startTime))
                }
            }

            val fileName = FileNameGenerator.generate(DataSource.MAGENE, record, "fit")

            // v7.6.3: 顽鹿OTM新上传接口（2026-09-04 实测可用）
            // 关键：multipart 字段名必须是 jilu0（JS网页里是jilu但程序化上传需jilu0），
            // 鉴权 Authorization 直接带登录token，需带 Origin/Referer。
            // 上传为异步入库（约15-20秒出现在列表），接口返回 success_count>=1 即接收成功。
            val body = MultipartBody.Builder()
                .setType(MultipartBody.FORM)
                .addFormDataPart("jilu0", fileName, uploadBytes.toRequestBody("application/octet-stream".toMediaType()))
                .build()
            val req = Request.Builder()
                .url(MAGENE_UPLOAD_URL)
                .addHeader("User-Agent", "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/123.0.0.0 Safari/537.36")
                .addHeader("Authorization", token)
                .addHeader("Origin", MAGENE_BASE)
                .addHeader("Referer", MAGENE_BASE + "/analysis")
                .post(body)
                .build()
            client.newCall(req).execute().use { resp ->
                val result = resp.body?.string() ?: ""
                val cost = System.currentTimeMillis() - start
                Log.d(TAG, "Magene upload HTTP ${resp.code} (${cost}ms): ${result.take(200)}")
                if (resp.code == 200) {
                    // {"code":200,"message":"全部文件上传成功","data":{"success_count":1,...}}
                    val json = try { JSONObject(result) } catch (e: Exception) { null }
                    val code = json?.optInt("code", -1) ?: -1
                    val successCount = json?.optJSONObject("data")?.optInt("success_count", 0) ?: 0
                    if (code == 200 && successCount >= 1) {
                        return UploadResult(true, message = "迈金上传成功(OTM API)$convertedNote")
                    }
                }
                UploadResult(false, message = "迈金上传失败: HTTP ${resp.code} ${result.take(100)}")
            }
        } catch (e: Exception) {
            Log.e(TAG, "Magene upload error", e)
            UploadResult(false, message = "迈金上传失败: ${e.message}")
        }
    }

    // ===== 黑鸟单车 上传 =====
    private suspend fun uploadToBlackbird(
        cookie: String, fitData: ByteArray, record: ActivityRecord, extra: Map<String, String>
    ): UploadResult {
        val start = System.currentTimeMillis()
        return try {
            // v6.3.5: 黑鸟只接受FIT。GPX源必须用Outbase官方gpx2fit转FIT（自研转换器生成的FIT黑鸟无法解析）
            val fileName = FileNameGenerator.generate(DataSource.BLACKBIRD, record, "fit")
            val uploadBytes: ByteArray
            if (GpxToFitConverter.isFit(fitData)) {
                // v9.7.5: 智骑源 origin.fit 是设备原生多消息布局，黑鸟解析器实测拒收
                // （FIT_FILE_ERROR，file_id 单因素替换仍拒）→ 重建为标准消息集（C86b 形态）再传；
                // 其余来源 FIT 维持原字节直传（iGP 零改动口径，不动存量行为）。
                val rebuilt = if (record.source == DataSource.THINKRIDER) {
                    ThinkRiderApi.rebuildForStrictPlatforms(fitData)
                } else null
                uploadBytes = rebuilt ?: fitData
                Log.d(TAG, "黑鸟 源是FIT${if (rebuilt != null) "（智骑源已重建为标准消息集）" else "，直接上传"} ${fitData.size}→${uploadBytes.size} bytes")
            } else {
                Log.d(TAG, "黑鸟 GPX源 ${fitData.size} bytes，开始官方gpx2fit转换...")
                val officialFit = try {
                    if (outbaseBridge != null) {
                        val f = outbaseBridge!!.convertGpxToFit(fitData, add8Hours = false)
                        Log.d(TAG, "黑鸟 GPX->FIT(官方gpx2fit成功): ${fitData.size} -> ${f.size} bytes")
                        f
                    } else {
                        Log.e(TAG, "黑鸟 outbaseBridge为null，官方gpx2fit不可用！")
                        null
                    }
                } catch (e: Exception) {
                    Log.e(TAG, "黑鸟 官方gpx2fit转换异常: ${e.message}", e)
                    null
                }
                uploadBytes = if (officialFit != null) {
                    officialFit
                } else {
                    Log.w(TAG, "黑鸟 官方gpx2fit不可用，回退自研转换器（黑鸟可能拒绝该FIT）")
                    try {
                        val f = GpxToFitConverter.convert(fitData)
                        Log.d(TAG, "黑鸟 GPX->FIT(自研兜底): ${fitData.size} -> ${f.size} bytes")
                        f
                    } catch (e: Exception) {
                        Log.w(TAG, "黑鸟 自研转换也失败: ${e.message}，改最小FIT兜底")
                        com.jichi.ob.GpxToFitConverter.convertMinimalForRecord(fitData, record)
                    }
                }
            }
            val err = blackbirdApi.uploadActivity(cookie, uploadBytes, fileName)
            Log.d(TAG, "Blackbird upload result: ${err ?: "ok"} (${System.currentTimeMillis() - start}ms)")
            if (err == null) UploadResult(true, message = "黑鸟单车上传成功")
            else UploadResult(false, message = err)
        } catch (e: Exception) {
            Log.e(TAG, "Blackbird upload error", e)
            UploadResult(false, message = "黑鸟单车上传失败: ${e.message}")
        }
    }

    // ===== 百锐腾 上传（开发中，available=false 提前返回，此分支为占位）=====
    private suspend fun uploadToBryton(
        cookie: String, fitData: ByteArray, record: ActivityRecord, extra: Map<String, String>
    ): UploadResult = UploadResult(false, message = "百锐腾上传开发中")

    // ===== 捷安特 上传（v7.8.0：纯API直传，实测可用）=====
    private suspend fun uploadToGiant(
        token: String, fitData: ByteArray, record: ActivityRecord, extra: Map<String, String>
    ): UploadResult {
        val start = System.currentTimeMillis()
        return try {
            val fileName = FileNameGenerator.generate(DataSource.GIANT, record, "fit")
            val err = giantApi.uploadFit(token, fitData, fileName)
            Log.d(TAG, "Giant upload result: ${err ?: "ok"} (${System.currentTimeMillis() - start}ms)")
            if (err == null) UploadResult(true, message = "捷安特上传成功")
            else UploadResult(false, message = err)
        } catch (e: Exception) {
            Log.e(TAG, "Giant upload error", e)
            UploadResult(false, message = "捷安特上传失败: ${e.message}")
        }
    }

    // ===== Intervals.icu 上传（v7.8.5：官方API Key直传，幂等去重）=====
    private suspend fun uploadToIntervalsIcu(
        apiKey: String, fitData: ByteArray, record: ActivityRecord, extra: Map<String, String>
    ): UploadResult {
        val start = System.currentTimeMillis()
        return try {
            val fileName = FileNameGenerator.generate(DataSource.INTERVALS_ICU, record, "fit")
            // external_id 用源平台活动ID，重复上传幂等更新不新增
            val externalId = "${record.source.shortName}${record.id}"
            val err = intervalsIcuApi.uploadFit(apiKey, fitData, fileName, externalId)
            Log.d(TAG, "Intervals.icu upload result: ${err ?: "ok"} (${System.currentTimeMillis() - start}ms)")
            if (err == null) UploadResult(true, message = "Intervals.icu上传成功")
            else UploadResult(false, message = err)
        } catch (e: Exception) {
            Log.e(TAG, "Intervals.icu upload error", e)
            UploadResult(false, message = "Intervals.icu上传失败: ${e.message}")
        }
    }

    // ===== 佳明 上传（v6.5.0：FIT设备伪装 + upload-service/upload）=====
    /**
     * v7.6.9: 通用时间→epoch秒解析。支持 epoch秒/毫秒、yyyy-MM-dd HH:mm[:ss]、yyyy/MM/dd HH:mm[:ss]、ISO(T分隔)
     */
    private fun parseEpoch(s: String?): Long? {
        if (s.isNullOrBlank()) return null
        val t = s.trim()
        t.toLongOrNull()?.let { v -> return if (v > 1_000_000_000_000L) v / 1000 else v }
        var norm = t.replace('T', ' ').substringBefore('.')
        val m = Regex("""(\d{4})[-/](\d{1,2})[-/](\d{1,2})[ ]+(\d{1,2}):(\d{2})(?::(\d{2}))?""").find(norm) ?: return null
        val (y, mo, d, h, mi, sec) = m.destructured
        val c = java.util.Calendar.getInstance()
        c.clear()
        c.set(y.toInt(), mo.toInt() - 1, d.toInt(), h.toInt(), mi.toInt(), sec.toIntOrNull() ?: 0)
        return c.timeInMillis / 1000
    }

    private suspend fun uploadToGarmin(
        cred: String, fitData: ByteArray, record: ActivityRecord, target: DataSource
    ): UploadResult {
        return try {
            // 佳明接受 FIT/GPX/TCX；GPX源先转FIT（标准UTC）
            val fitBytes = if (GpxToFitConverter.isFit(fitData)) {
                fitData
            } else {
                val f = try {
                    if (outbaseBridge != null) {
                        val ff = outbaseBridge!!.convertGpxToFit(fitData, add8Hours = false)
                        Log.d(TAG, "佳明 GPX->FIT(官方gpx2fit): ${fitData.size} -> ${ff.size} bytes")
                        ff
                    } else null
                } catch (e: Exception) { Log.w(TAG, "佳明 官方gpx2fit失败: ${e.message}"); null }
                f ?: try {
                    val ff = GpxToFitConverter.convert(fitData)
                    Log.d(TAG, "佳明 GPX->FIT(自研兜底): ${fitData.size} -> ${ff.size} bytes"); ff
                } catch (e: Exception) { Log.w(TAG, "佳明 自研转换失败: ${e.message}"); fitData }
            }
            // v6.5.0: 非Garmin设备FIT被拒 → 伪装为 Garmin 设备
            // v8.5.8: 按运动类型分别伪装——骑行→Edge 830，跑步/徒步→Forerunner 945
            val isCycling = record.extra?.contains("骑行") == true ||
                record.extra?.contains("cycling") == true ||
                record.extra?.contains("ride") == true
            val faked = if (!FitDeviceFaker.isAlreadyGarmin(fitBytes)) {
                val devName = if (isCycling) "Edge 830" else "Forerunner 945"
                Log.d(TAG, "佳明 FIT设备伪装: $devName (运动类型=${record.extra})")
                FitDeviceFaker.fake(fitBytes, isCycling)
            } else fitBytes
            val fileName = FileNameGenerator.generate(target, record, "fit")
            val err = garminApi.uploadActivity(target, cred, faked, fileName)
            Log.d(TAG, "Garmin upload result: ${err ?: "ok"}")
            if (err == null) UploadResult(true, message = "${target.displayName}上传成功")
            // v7.6.0: 佳明重复活动(已在佳明存在) → 归为跳过，与Wahoo 422/行者9006一致
            else if (err.contains("重复活动")) UploadResult(false, message = "重复文件已上传过，自动跳过", skipped = true)
            // v7.7.2: 佳明国际DI通道上传403≈文件已入库但响应异常（用户实测确认）。
            // 等待佳明入库后用列表多次核对（时间±20分钟/标题匹配）区分真失败：
            // 核对到=已接收归成功；多次核对仍查不到=明确提示"未能确认请核对"，不静默成功也不谎报失败
            else if (err.contains("403")) {
                val recEpoch = parseEpoch(record.startTime)
                val title = record.title.trim()
                var received = false
                repeat(3) { attempt ->
                    if (received) return@repeat
                    // 首次立即核对（上传请求已耗时数十秒，文件大概率已入库，无需再等）；未查到再间隔5秒重试
                    if (attempt > 0) kotlinx.coroutines.delay(5000)
                    try {
                        val recent = garminApi.getActivities(target, cred, 0, 15)
                        received = recent.any { a ->
                            val timeMatch = recEpoch != null && run {
                                val ae = parseEpoch(a.startTime)
                                ae != null && Math.abs(ae - recEpoch) < 20 * 60
                            }
                            val titleMatch = title.isNotBlank() && a.title.isNotBlank() &&
                                (a.title.contains(title) || title.contains(a.title.trim()))
                            timeMatch || titleMatch
                        }
                        Log.d(TAG, "佳明403核对第${attempt + 1}次: ${if (received) "已找到" else "未找到"} (最近${recent.size}条)")
                    } catch (e: Exception) { Log.w(TAG, "佳明403核对异常: ${e.message}") }
                }
                if (received) UploadResult(true, message = "${target.displayName}已接收(403已确认)")
                else UploadResult(false, message = "${target.displayName}佳明返回403，未能确认是否已接收，请到佳明核对")
            }
            else UploadResult(false, message = err)
        } catch (e: Exception) {
            Log.e(TAG, "Garmin upload error", e)
            UploadResult(false, message = "${target.displayName}上传失败: ${e.message}")
        }
    }

    // ===== 高驰 上传（v6.5.0：OSS + fit/import）=====
    private suspend fun uploadToCoros(
        cred: String, fitData: ByteArray, record: ActivityRecord
    ): UploadResult {
        return try {
            // 高驰只接受FIT（20KB~200MB），GPX源先转FIT
            val fitBytes = if (GpxToFitConverter.isFit(fitData)) {
                fitData
            } else {
                val f = try {
                    if (outbaseBridge != null) {
                        val ff = outbaseBridge!!.convertGpxToFit(fitData, add8Hours = false)
                        Log.d(TAG, "高驰 GPX->FIT(官方gpx2fit): ${fitData.size} -> ${ff.size} bytes")
                        ff
                    } else null
                } catch (e: Exception) { Log.w(TAG, "高驰 官方gpx2fit失败: ${e.message}"); null }
                f ?: try {
                    val ff = GpxToFitConverter.convert(fitData)
                    Log.d(TAG, "高驰 GPX->FIT(自研兜底): ${fitData.size} -> ${ff.size} bytes"); ff
                } catch (e: Exception) { Log.w(TAG, "高驰 自研转换失败: ${e.message}"); com.jichi.ob.GpxToFitConverter.convertMinimalForRecord(fitData, record) }
            }
            if (fitBytes.size < 20 * 1024 || fitBytes.size > 200 * 1024 * 1024) {
                return UploadResult(false, message = "高驰文件大小需20KB~200MB（当前${fitBytes.size}字节）")
            }
            val fileName = FileNameGenerator.generate(DataSource.COROS_CN, record, "fit")
            val err = corosApi.uploadFit(cred, fitBytes, fileName, record.id)
            if (err == null) UploadResult(true, message = "高驰上传成功")
            else UploadResult(false, message = err)
        } catch (e: Exception) {
            Log.e(TAG, "Coros upload error", e)
            UploadResult(false, message = "高驰上传失败: ${e.message}")
        }
    }

    // ===== Wahoo 上传（v7.4.0: POST /v1/workout_file_uploads + 轮询状态）=====
    private suspend fun uploadToWahoo(
        credential: String,
        fitData: ByteArray,
        record: com.jichi.ob.model.ActivityRecord
    ): UploadResult {
        return try {
            val fileName = "Wahoo_${record.id}.fit"
            val (success, msg) = WahooApi().uploadFit(credential, fitData, fileName)
            // v7.5.9: Wahoo重复文件检测(HTTP 422 Duplicate workout file detected) → 归为"跳过"而非"失败"
            if (!success && msg.contains("Duplicate workout file detected")) {
                UploadResult(false, message = "重复文件已上传过，自动跳过", skipped = true)
            } else {
                UploadResult(success, message = msg)
            }
        } catch (e: Exception) {
            Log.e(TAG, "Wahoo upload error", e)
            UploadResult(false, message = "Wahoo上传失败: ${e.message}")
        }
    }
}
