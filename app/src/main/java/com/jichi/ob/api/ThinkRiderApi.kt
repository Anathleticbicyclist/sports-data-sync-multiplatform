package com.jichi.ob.api

import android.util.Log
import com.jichi.ob.GpxToFitConverter
import com.jichi.ob.model.ActivityRecord
import com.jichi.ob.model.DataSource
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import okhttp3.MediaType.Companion.toMediaType
import okhttp3.MultipartBody
import okhttp3.OkHttpClient
import okhttp3.Request
import okhttp3.RequestBody.Companion.toRequestBody
import org.json.JSONObject
import java.io.ByteArrayOutputStream
import java.util.concurrent.TimeUnit

/**
 * 智骑（ThinkRider）双向接入（v9.7.5）
 *
 * 方向：来源下载（我的路线 MyRoutes + origin.fit 全轨迹原件）+ 目标上传（PreImport 预检 → Import4Web 导入）。
 * API 网关 test.powerfun.com（前端 webnew.thinkrider.com 的 baseURL，2026-12 实测），
 * 文件 CDN file.thinkrider.com。登录为 query 传参（Phone/Pwd，字段名由服务端错误信息实测确认），
 * 鉴权用 JWT（Authorization: Bearer，实测 Cookie / Token 头三态均通，统一用 Bearer）。
 *
 * 下载产物策略（分平台适配，Pro 拍板）：
 *  - 智骑 origin.fit 为设备原生 FIT，保留原件直传（行者等宽容平台实测收录成功、设备信息保真）；
 *  - 黑鸟解析器不认原生多消息布局（实测 FIT_FILE_ERROR，file_id 单因素替换仍拒），
 *    由 UploadEngine 黑鸟分支调 [rebuildForStrictPlatforms] 重建为标准消息集（C86b 形态）再传。
 *
 * 上传产物铁律（智骑 PreImport 实测钉死）：
 *  file_id.type 必须为 enum（基础类型 0x00、宽 1 字节）值 4（其 "Activity"）；
 *  u32 宽度读不出（回执 "recieved File Type: " 为空）。上传前统一经 [fixFileTypeForUpload] 改写。
 *
 * 一期范围（如实标注）：来源仅覆盖「我的路线」MyRoutes；训练记录（MapRouteRecord，独立模型）的
 * 列表 API 未定位（Web 端穷举+抓包未见），标注待补，不假装全量。
 */
class ThinkRiderApi {

    companion object {
        private const val TAG = "ThinkRiderApi"
        private const val API_BASE = "https://test.powerfun.com"
        private const val FILE_BASE = "https://file.thinkrider.com"
        private const val UA = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"

        /** FIT file_id.type 的 enum 基础类型码（FIT 标准 base type 0x00=enum，宽 1 字节） */
        private const val FIT_BASE_ENUM = 0x00

        /**
         * 智骑上传产物适配：file_id.type 改写为 enum(1B) 值 4（"Activity"），
         * 重排 file_id 数据行、修正 header data_size、重算 Garmin CRC16。
         * 已是目标形态时原样返回（幂等）。任何解析异常时回传原字节（交给 PreImport 报错，不吞失败）。
         */
        fun fixFileTypeForUpload(fitData: ByteArray): ByteArray {
            return try {
                val d = fitData.copyOf()
                if (d.size < 16) return fitData
                val dataSize = (d[4].toInt() and 0xFF) or ((d[5].toInt() and 0xFF) shl 8) or
                    ((d[6].toInt() and 0xFF) shl 16) or ((d[7].toInt() and 0xFF) shl 24)
                val end = 14 + dataSize
                if (end > d.size) return fitData
                // 遍历消息，定位 file_id（global=0）定义与首条数据
                var i = 14
                var defLocal = -1
                var typeFieldOffset = -1     // type 字段在数据行内的字节偏移（改写前）
                var typeFieldSize = -1
                var dataRowStart = -1
                var dataRowSize = -1
                var preSize = 0              // type 字段之前的数据行字节数
                while (i < end) {
                    val h = d[i].toInt() and 0xFF
                    if (h and 0x80 != 0) {   // definition message
                        val local = h and 0x3F
                        val hasDev = h and 0x40 != 0
                        i += 1 + 1           // header + reserved
                        val arch = d[i].toInt() and 0xFF
                        i += 1
                        val global = if (arch == 0)
                            ((d[i].toInt() and 0xFF) or ((d[i + 1].toInt() and 0xFF) shl 8))
                        else
                            (((d[i].toInt() and 0xFF) shl 8) or (d[i + 1].toInt() and 0xFF))
                        i += 2
                        val nFields = d[i].toInt() and 0xFF
                        i += 1
                        var off = 0
                        var tOff = -1
                        var tSz = -1
                        repeat(nFields) {
                            val fn = d[i].toInt() and 0xFF
                            val sz = d[i + 1].toInt() and 0xFF
                            if (global == 0 && fn == 0) { tOff = off; tSz = sz }  // file_id.type
                            off += sz
                            i += 3
                        }
                        if (hasDev) {
                            val nDev = d[i].toInt() and 0xFF
                            i += 1
                            repeat(nDev) {
                                off += d[i + 1].toInt() and 0xFF
                                i += 3
                            }
                        }
                        if (global == 0 && tOff >= 0) {
                            defLocal = local
                            typeFieldOffset = tOff
                            typeFieldSize = tSz
                            dataRowSize = off
                            preSize = tOff
                        }
                    } else {                  // data message
                        val local = h and 0x3F
                        i += 1
                        if (local == defLocal && dataRowStart < 0 && dataRowSize > 0) {
                            dataRowStart = i
                            break            // file_id 数据行只有一条，找到即止
                        } else {
                            // 无对应定义信息时无法安全跳过，放弃改写
                            return fitData
                        }
                    }
                }
                if (defLocal < 0 || dataRowStart < 0 || typeFieldSize < 1) return fitData
                // 目标形态：type enum(1B)=4。若已满足则幂等返回
                if (typeFieldSize == 1 && d[dataRowStart + typeFieldOffset].toInt() == 4) return fitData
                // 重排数据行：保留 type 前字段 + [0x04] + type 后字段
                val rowEnd = dataRowStart + dataRowSize
                if (rowEnd > end) return fitData
                val newRow = ByteArrayOutputStream(dataRowSize)
                newRow.write(d, dataRowStart, preSize)
                newRow.write(4)
                newRow.write(d, dataRowStart + typeFieldOffset + typeFieldSize, dataRowSize - typeFieldOffset - typeFieldSize)
                val delta = 1 - typeFieldSize
                // 重组文件：header(14, data_size 待修) + [data_start..file_id def 前) + 新 def type 宽度改 1 + 新数据行 + 其余
                // 为最小扰动：仅当 typeFieldSize==4（u32 常见形态）时 def 字段宽改 1 会使 def 消息短 2 字节。
                // 统一做法——直接在副本上重建 file_id def+data 两段，尾部整体前移 delta。
                // 精确扫描 file_id 定义消息区间 [ds2, de2)
                var ds2 = -1
                var de2 = -1
                var k = 14
                while (k < end) {
                    val h = d[k].toInt() and 0xFF
                    if (h and 0x80 != 0) {
                        val local = h and 0x3F
                        val start = k
                        k += 2
                        val arch = d[k].toInt() and 0xFF
                        k += 1
                        val g = if (arch == 0)
                            ((d[k].toInt() and 0xFF) or ((d[k + 1].toInt() and 0xFF) shl 8))
                        else (((d[k].toInt() and 0xFF) shl 8) or (d[k + 1].toInt() and 0xFF))
                        k += 2
                        val nf = d[k].toInt() and 0xFF
                        k += 1 + nf * 3
                        if (h and 0x40 != 0) {
                            val nd = d[k].toInt() and 0xFF
                            k += 1 + nd * 3
                        }
                        if (g == 0) { ds2 = start; de2 = k; break }
                    } else break
                }
                if (ds2 < 0 || de2 < 0) return fitData
                // 新 def：复制原 def，仅把 type 字段宽度改 1、base 改 enum(0x00)
                val defLen = de2 - ds2
                val newDef = d.copyOfRange(ds2, de2)
                // type 字段定义位于 def 内：reserved(1)+arch(1)+global(2)+nfields(1)=5 偏移起，每字段 3B
                // 依 preSize 之前的字段宽度定位第几个字段——重新数字段序
                var fOff = ds2 + 6  // header(1)+reserved(1)+arch(1)+global(2)+nfields(1) 后第一字段
                var acc = 0
                var fieldIdx = -1
                val nFields = d[ds2 + 5].toInt() and 0xFF
                for (fi in 0 until nFields) {
                    val sz = d[fOff + fi * 3 + 1].toInt() and 0xFF
                    if (acc == typeFieldOffset) { fieldIdx = fi; break }
                    acc += sz
                }
                if (fieldIdx < 0) return fitData
                newDef[6 + fieldIdx * 3 + 1] = 1                    // size=1
                newDef[6 + fieldIdx * 3 + 2] = FIT_BASE_ENUM.toByte() // base type=enum
                // 拼接：header + [14, ds2) + 新 def + 新数据行 + [rowEnd, end) + CRC 区不动
                val body = ByteArrayOutputStream(d.size)
                body.write(d, 0, 14)
                body.write(d, 14, ds2 - 14)
                body.write(newDef)
                body.write(newRow.toByteArray())
                body.write(d, rowEnd, end - rowEnd)
                val bodyBytes = body.toByteArray()
                val newDataSize = bodyBytes.size - 14 - 2  // 减 header 与文件 CRC 2 字节区
                val result = bodyBytes.copyOf()
                result[4] = (newDataSize and 0xFF).toByte()
                result[5] = ((newDataSize shr 8) and 0xFF).toByte()
                result[6] = ((newDataSize shr 16) and 0xFF).toByte()
                result[7] = ((newDataSize shr 24) and 0xFF).toByte()
                // 重算 header CRC（0..10）与文件 CRC（12..14+data_size）
                val crc = fitCrc16(result, 0, 12)
                result[11] = (crc and 0xFF).toByte()
                result[12] = ((crc shr 8) and 0xFF).toByte()
                val fileCrc = fitCrc16(result, 0, 14 + newDataSize)
                val crcPos = 14 + newDataSize
                if (crcPos + 1 < result.size) {
                    result[crcPos] = (fileCrc and 0xFF).toByte()
                    result[crcPos + 1] = ((fileCrc shr 8) and 0xFF).toByte()
                }
                Log.d(TAG, "智骑产物适配: file_id.type→enum(1B)=4, ${fitData.size}→${result.size} bytes")
                result
            } catch (e: Exception) {
                Log.w(TAG, "fixFileTypeForUpload 异常，保留原字节: ${e.message}")
                fitData
            }
        }

        /** Garmin FIT CRC16（与 GpxToFitConverter.fitCrc 同口径） */
        private fun fitCrc16(data: ByteArray, from: Int, to: Int): Int {
            var crc = 0
            for (i in from until to) {
                var b = data[i].toInt() and 0xFF
                for (j in 0 until 8) {
                    val bit = (b xor crc) and 1
                    crc = crc shr 1
                    if (bit != 0) crc = crc xor 0xA001
                    b = b shr 8
                }
            }
            return crc and 0xFFFF
        }

        /**
         * 严格平台产物重建（黑鸟分支用）：解析原生 FIT → 轨迹点 → 构造 GPX → 自研转换器重建 C86b 形态。
         * 黑鸟实测拒收设备原生多消息布局（FIT_FILE_ERROR），file_id 单因素替换仍拒，
         * 重建为精简标准消息集后收录成功（r62 已证）。失败返回 null（调用方回退原件）。
         * 走 GPX 中转而非消息体直构：FitResult 精简字段（points/title/ascent/descent）+
         * 转换器 convert(gpx, sport) 老链路签名稳定，规避直构布局差异。
         */
        fun rebuildForStrictPlatforms(fitData: ByteArray): ByteArray? {
            return try {
                val parsed = com.jichi.ob.merge.FitParser.INSTANCE.parse(fitData) ?: return null
                val pts = parsed.points ?: return null
                if (pts.isEmpty()) return null
                val gpx = buildGpxFromPoints(pts)
                // sport 显式 2=骑行（sport 分流行者/黑鸟统一骑行口径）
                GpxToFitConverter.convert(gpx, 2)
            } catch (e: Exception) {
                Log.w(TAG, "rebuildForStrictPlatforms 失败: ${e.message}")
                null
            }
        }

        /** TrackPoint 列表 → GPX 字节（trkpt lat/lon/ele/time，时间 ISO8601 UTC） */
        private fun buildGpxFromPoints(pts: List<GpxToFitConverter.TrackPoint>): ByteArray {
            val sb = StringBuilder(pts.size * 96)
            sb.append("<?xml version=\"1.0\" encoding=\"UTF-8\"?>")
            sb.append("<gpx version=\"1.1\" creator=\"ThinkRiderApi\"><trk><name>ride</name><trkseg>")
            for (p in pts) {
                sb.append("<trkpt lat=\"").append(p.lat).append("\" lon=\"").append(p.lon).append("\">")
                sb.append("<ele>").append(p.ele).append("</ele>")
                sb.append("<time>").append(formatIsoUtc(p.ts)).append("</time>")
                sb.append("</trkpt>")
            }
            sb.append("</trkseg></trk></gpx>")
            return sb.toString().toByteArray(Charsets.UTF_8)
        }

        private fun formatIsoUtc(tsMs: Long): String {
            val sdf = java.text.SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss'Z'", java.util.Locale.US)
            sdf.timeZone = java.util.TimeZone.getTimeZone("UTC")
            return sdf.format(java.util.Date(tsMs))
        }

        /**
         * v9.7.5: 上传引擎入口（UploadEngine 智骑分支直接调用，显式 return 避免落穿下一 when 分支）。
         * GPX 源先转 FIT（官方 gpx2fit 优先、自研兜底、convertMinimal 兜底），再走 [uploadActivity]。
         */
        suspend fun uploadFromEngine(
            token: String,
            fitData: ByteArray,
            record: ActivityRecord,
            bridge: com.jichi.ob.util.WebBridge?
        ): com.jichi.ob.api.UploadEngine.UploadResult {
            return try {
                val fitBytes = if (GpxToFitConverter.isFit(fitData)) {
                    fitData
                } else {
                    val officialFit = try {
                        if (bridge != null) {
                            val f = bridge.convertGpxToFit(fitData, add8Hours = false)
                            Log.d(TAG, "智骑 GPX→FIT(官方gpx2fit): ${fitData.size} -> ${f.size} bytes")
                            f
                        } else null
                    } catch (e: Exception) {
                        Log.w(TAG, "智骑 官方gpx2fit转换失败: ${e.message}")
                        null
                    }
                    officialFit ?: try {
                        val f = GpxToFitConverter.convert(fitData, -1)
                        Log.d(TAG, "智骑 GPX→FIT(自研兜底): ${fitData.size} -> ${f.size} bytes")
                        f
                    } catch (e: Exception) {
                        Log.w(TAG, "智骑 自研转换也失败: ${e.message}")
                        GpxToFitConverter.convertMinimal(fitData, null)
                    }
                }
                val title = record.title.ifBlank { "骑行" }
                val err = ThinkRiderApi().uploadActivity(token, fitBytes, title)
                Log.d(TAG, "ThinkRider upload result: ${err ?: "ok"}")
                if (err == null) com.jichi.ob.api.UploadEngine.UploadResult(true, "", "智骑上传成功（异步生成我的路线）", false, false)
                else com.jichi.ob.api.UploadEngine.UploadResult(false, "", err, false, false)
            } catch (e: Exception) {
                Log.e(TAG, "ThinkRider upload error", e)
                com.jichi.ob.api.UploadEngine.UploadResult(false, "", "智骑上传失败: ${e.message}", false, false)
            }
        }
    }

    private val client = OkHttpClient.Builder()
        .connectTimeout(30, TimeUnit.SECONDS)
        .readTimeout(120, TimeUnit.SECONDS)
        .writeTimeout(300, TimeUnit.SECONDS)
        .followRedirects(true)
        .build()

    data class LoginResult(val token: String, val userId: String, val nickname: String)

    /**
     * 账号密码登录。POST /NoAuth/v1/Login?Phone=&Pwd=（query 传参，实测服务端字段名 Phone/Pwd）。
     * 返回 data.Token（JWT）/data.Id/data.NickName。
     */
    suspend fun login(phone: String, pwd: String): LoginResult? = withContext(Dispatchers.IO) {
        try {
            val url = "$API_BASE/NoAuth/v1/Login?Phone=${android.net.Uri.encode(phone)}&Pwd=${android.net.Uri.encode(pwd)}"
            val req = Request.Builder()
                .url(url)
                .addHeader("User-Agent", UA)
                .post(ByteArray(0).toRequestBody(null))
                .build()
            client.newCall(req).execute().use { resp ->
                val body = resp.body?.string() ?: return@withContext null
                Log.d(TAG, "login HTTP ${resp.code}: ${body.take(200)}")
                if (resp.code != 200) return@withContext null
                val json = try { JSONObject(body) } catch (_: Exception) { null } ?: return@withContext null
                val data = json.optJSONObject("data") ?: return@withContext null
                val token = data.optString("Token").takeIf { it.isNotBlank() } ?: return@withContext null
                LoginResult(
                    token = token,
                    userId = data.optString("Id"),
                    nickname = data.optString("NickName").ifBlank { "智骑用户" }
                )
            }
        } catch (e: Exception) {
            Log.e(TAG, "login error", e)
            null
        }
    }

    /** 校验 token：拉一页我的路线，HTTP 200 且 data 为数组即有效 */
    suspend fun validateToken(token: String): Boolean = withContext(Dispatchers.IO) {
        try {
            val req = Request.Builder()
                .url("$API_BASE/ApiNew/Map/MyRoutes?pageIndex=0&pageSize=1")
                .addHeader("Authorization", "Bearer $token")
                .addHeader("User-Agent", UA)
                .get().build()
            client.newCall(req).execute().use { resp ->
                if (resp.code != 200) return@withContext false
                val body = resp.body?.string() ?: return@withContext false
                val json = try { JSONObject(body) } catch (_: Exception) { null } ?: return@withContext false
                json.optJSONArray("data") != null
            }
        } catch (e: Exception) {
            Log.w(TAG, "validateToken error: ${e.message}")
            false
        }
    }

    /** 昵称：无独立 userinfo 接口，登录后由调用方缓存；此处兜底 */
    suspend fun getUsername(token: String): String? = withContext(Dispatchers.IO) {
        if (validateToken(token)) "智骑用户" else null
    }

    /**
     * 我的路线列表（MyRoutes）。pageIndex 为页码（0 起），映射 skip/limit。
     * 一期范围如实标注：仅路线（含导入件）；训练记录（MapRouteRecord）列表 API 待补。
     */
    suspend fun getActivities(token: String, skip: Int, limit: Int): List<ActivityRecord> =
        withContext(Dispatchers.IO) {
            try {
                val page = if (limit > 0) skip / limit else 0
                val req = Request.Builder()
                    .url("$API_BASE/ApiNew/Map/MyRoutes?pageIndex=$page&pageSize=$limit")
                    .addHeader("Authorization", "Bearer $token")
                    .addHeader("User-Agent", UA)
                    .get().build()
                client.newCall(req).execute().use { resp ->
                    val body = resp.body?.string() ?: return@withContext emptyList()
                    if (resp.code != 200) {
                        Log.w(TAG, "getActivities HTTP ${resp.code}: ${body.take(150)}")
                        return@withContext emptyList()
                    }
                    val json = try { JSONObject(body) } catch (_: Exception) { null }
                        ?: return@withContext emptyList()
                    val arr = json.optJSONArray("data") ?: return@withContext emptyList()
                    val out = ArrayList<ActivityRecord>(arr.length())
                    for (i in 0 until arr.length()) {
                        val o = arr.optJSONObject(i) ?: continue
                        val id = o.optLong("Id", -1L)
                        if (id <= 0) continue
                        val createTime = o.optString("CreateTime")     // ISO8601
                        out.add(
                            ActivityRecord(
                                id = id.toString(),
                                title = o.optString("Name").ifBlank { "智骑路线$id" },
                                startTime = createTime,
                                distance = o.optDouble("Distance", 0.0),   // km（实测单位）
                                duration = 0,                              // 列表无时长字段（如实 0）
                                source = DataSource.THINKRIDER,
                                extra = o.optString("ElevationPath"),      // data.json 直链（兜底线索）
                                startTimeMs = parseIsoMs(createTime),
                                sportType = null                           // 全参显式（对齐出包树 10 参构造，走真 ctor）
                            )
                        )
                    }
                    out
                }
            } catch (e: Exception) {
                Log.e(TAG, "getActivities error", e)
                emptyList()
            }
        }

    /** 下载 origin.fit 原件（全轨迹，保留设备原生消息布局；严格平台由上传侧重建） */
    suspend fun downloadFit(token: String, routeId: String): ByteArray? = withContext(Dispatchers.IO) {
        try {
            val req = Request.Builder()
                .url("$FILE_BASE/server/release/Content/MapFile/Route/$routeId/origin.fit")
                .addHeader("Authorization", "Bearer $token")
                .addHeader("User-Agent", UA)
                .get().build()
            client.newCall(req).execute().use { resp ->
                val bytes = resp.body?.bytes()
                if (resp.code != 200 || bytes == null || bytes.isEmpty()) {
                    Log.w(TAG, "downloadFit HTTP ${resp.code} route=$routeId")
                    return@withContext null
                }
                bytes
            }
        } catch (e: Exception) {
            Log.e(TAG, "downloadFit error", e)
            null
        }
    }

    /**
     * 上传（双向的"入"）：PreImport 预检 → Import4Web 导入。
     * 产物先经 [fixFileTypeForUpload] 适配（file_id.type=enum 1B 值 4，实测铁律）。
     * 返回 null=成功；否则为失败原因文本。
     */
    suspend fun uploadActivity(token: String, fitData: ByteArray, title: String): String? =
        withContext(Dispatchers.IO) {
            try {
                val adapted = fixFileTypeForUpload(fitData)
                // 1) PreImport 预检（multipart 字段名必须 file）
                val preBody = MultipartBody.Builder()
                    .setType(MultipartBody.FORM)
                    .addFormDataPart("file", "import.fit", adapted.toRequestBody("application/octet-stream".toMediaType()))
                    .build()
                val preReq = Request.Builder()
                    .url("$API_BASE/CycleComputer/PreImport")
                    .addHeader("Authorization", "Bearer $token")
                    .addHeader("User-Agent", UA)
                    .post(preBody).build()
                client.newCall(preReq).execute().use { resp ->
                    val body = resp.body?.string() ?: ""
                    Log.d(TAG, "PreImport HTTP ${resp.code}: ${body.take(300)}")
                    if (resp.code != 200) return@withContext "智骑上传失败: 预检HTTP ${resp.code} ${body.take(120)}"
                    // 拒收特征（实测）：Expected FIT File Type: Activity, recieved File Type: ...
                    if (body.contains("Expected FIT File Type") || body.contains("File Type")) {
                        val json = try { JSONObject(body) } catch (_: Exception) { null }
                        val errText = json?.optString("errMsg")?.takeIf { it.isNotBlank() }
                            ?: json?.optString("message")?.takeIf { it.isNotBlank() }
                            ?: body.take(160)
                        return@withContext "智骑上传失败: 预检拒收 $errText"
                    }
                }
                // 2) Import4Web 导入（file+title+remark）
                val impBody = MultipartBody.Builder()
                    .setType(MultipartBody.FORM)
                    .addFormDataPart("file", "import.fit", adapted.toRequestBody("application/octet-stream".toMediaType()))
                    .addFormDataPart("title", title)
                    .addFormDataPart("remark", "")
                    .build()
                val impReq = Request.Builder()
                    .url("$API_BASE/CycleComputer/Import4Web")
                    .addHeader("Authorization", "Bearer $token")
                    .addHeader("User-Agent", UA)
                    .post(impBody).build()
                client.newCall(impReq).execute().use { resp ->
                    val body = resp.body?.string() ?: ""
                    Log.d(TAG, "Import4Web HTTP ${resp.code}: ${body.take(300)}")
                    if (resp.code != 200) return@withContext "智骑上传失败: 导入HTTP ${resp.code} ${body.take(120)}"
                    val json = try { JSONObject(body) } catch (_: Exception) { null }
                    // 成功判据：data 返回导入 Id（实测 6779x），或 data 非空对象/数字
                    val data = json?.opt("data")
                    val ok = when (data) {
                        null -> json?.optBoolean("result", false) == true || json?.optString("errMsg").isNullOrEmpty()
                        is Number -> data.toLong() > 0
                        is JSONObject -> data.optLong("Id", 0L) > 0 || data.has("Id")
                        is String -> data.isNotBlank() && data != "0"
                        else -> false
                    }
                    if (ok) {
                        val idStr = when (data) {
                            is Number -> data.toString()
                            is JSONObject -> data.optString("Id")
                            is String -> data
                            else -> ""
                        }
                        return@withContext null.also {
                                    Log.d(TAG, "Import4Web 成功 id=$idStr（异步生成我的路线）")
                                }
                    }
                    return@withContext "智骑上传失败: ${json?.optString("errMsg")?.takeIf { it.isNotBlank() } ?: body.take(160)}"
                }
            } catch (e: Exception) {
                Log.e(TAG, "uploadActivity error", e)
                "智骑上传失败: ${e.message}"
            }
        }

    private fun parseIsoMs(s: String?): Long {
        if (s.isNullOrBlank()) return 0L
        return try {
            val t = s.trim()
            // 2026-12-12T12:30:59.000Z / 2026-07-25T04:33:32.
            val norm = t.trimEnd('.', 'Z').replace("T", " ").substringBefore('.')
            val m = Regex("""(\d{4})-(\d{2})-(\d{2})[ ]+(\d{2}):(\d{2}):(\d{2})""").find(norm)
                ?: return 0L
            val (y, mo, d, h, mi, sec) = m.destructured
            val c = java.util.Calendar.getInstance(java.util.TimeZone.getTimeZone("UTC"))
            c.clear()
            c.set(y.toInt(), mo.toInt() - 1, d.toInt(), h.toInt(), mi.toInt(), sec.toInt())
            c.timeInMillis
        } catch (_: Exception) { 0L }
    }
}
