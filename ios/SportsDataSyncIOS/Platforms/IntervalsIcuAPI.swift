// 待真机验证
// Intervals.icu — 对照安卓 IntervalsIcuApi.kt（v9.6.9）原样移植
//
// 登录：个人 API Key（在 intervals.icu 设置页底部复制），Basic auth——
//   用户名固定为字面 "API_KEY"，密码为真实 Key：
//   Authorization: Basic base64("API_KEY:{key}")。
//   参考官方 Cookbook：
//   curl -F file=@x.fit 'https://intervals.icu/api/v1/athlete/0/activities' -u API_KEY:<key>
// 校验：GET /api/v1/athlete/0/activities?oldest=...&newest=...（200=Key 有效，401=无效）。
//   本文件 login(username:password:) 把 password 当 API Key 用（username 忽略，安卓同款：
//   用户名固定 "API_KEY"），随后调当日窗口接口校验一次。
// 上传：POST /api/v1/athlete/0/activities?external_id={活动ID}
//   multipart 字段 file，支持 .fit/.tcx/.gpx/.zip/.gz；
//   external_id 用于去重/幂等（同一 external_id 重复上传会更新而非新增）。
// 列表：安卓 IntervalsIcuApi.kt 没有拉取活动列表的方法，只有 validateKey 用当日窗口
//   调一次列表接口校验 Key。本文件 fetchActivities 复用同一接口，窗口取最近 365 天
//   （oldest=今天-365天，newest=今天），再在客户端按 skip/limit 切片；
//   TODO: 待真机验证 — 安卓从未实现列表拉取，365 天窗口与字段映射（id/name/
//   start_date_local/distance 米/moving_time 秒）均以官方接口实际返回为准。
// 下载单个活动 FIT：GET /api/v1/activity/{id}/file（安卓 9.6.8 反编译
//   IntervalsIcuApi.java downloadActivityFit 实证；200 且 >1000 字节才算拿到）。
// 课表下载：GET /api/v1/athlete/0/events?oldest=&newest=（安卓 fetchCalendarWorkouts
//   实证），过滤 category==WORKOUT 且 workout_doc 非空，返回 [IcuCalendarWorkout]
//   （类型定义在 Services/WorkoutSync.swift）；推送见 WorkoutSync。
// 密钥：API Key 全部运行时注入，本文件不含任何真实 Key；Key 只保存在本机。
// 网络：状态敏感的调用走 HTTPClient.shared.requestRaw（非 2xx 不抛错，状态码和正文都返回；
//   超时走请求自带的值，上传 300 秒）。

import Foundation

struct IntervalsIcuAPI: PlatformAPI {
    let source: DataSource = .intervalsIcu

    static let loginURL = "https://intervals.icu/settings"

    private static let base = "https://intervals.icu/api/v1"
    private static let apiKeyUser = "API_KEY"
    /// 安卓课表/下载请求同款 UA。
    private static let userAgent =
        "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0 Safari/537.36"

    /// 当前 API Key（登录后由 login 写入钥匙串；App 层也可直接注入已保存的 Key）。
    func setApiKey(_ apiKey: String) { LoginStore.saveToken(apiKey, for: source) }

    /// 只看钥匙串里有没有 API Key，不发网络请求（协议口径）。
    /// 如需实测校验 Key，另调 validateKey(_:)。
    func isLoggedIn() async -> Bool {
        LoginStore.isLoggedIn(source)
    }

    /// 退出登录：清掉钥匙串里的 API Key。
    func logout() {
        LoginStore.clearToken(for: source)
        LoginStore.clearCredentials(for: source)
    }

    /// 账号密码表单入口：Intervals.icu 没有账号密码登录，只有 API Key 登录。
    /// 以前这里直接抛错（自检第 11 条）；现在改成把 password 当 API Key 调 login(apiKey:)，
    /// 登录页填了正确的 Key 就能登上。
    func login(username: String, password: String) async throws {
        try await login(apiKey: password)
    }

    /// API Key 登录：password 即 API Key（Basic auth 用户名固定为字面 "API_KEY"）。
    /// 登录成功后调当日窗口接口校验一次 Key 是否有效。
    func login(apiKey: String) async throws {
        let key = apiKey.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !key.isEmpty else {
            throw PlatformError.authFailed("请输入 Intervals.icu 的 API Key（设置页底部复制）")
        }
        guard await validateKey(key) else {
            throw PlatformError.authFailed("Intervals.icu API Key 无效或已失效，请重新登录")
        }
        LoginStore.saveToken(key, for: source)
    }

    /// 校验 API Key：拉取当日活动列表，200=有效。
    func validateKey(_ apiKey: String) async -> Bool {
        do {
            let today = dateString(Date())
            var request = URLRequest(url: URL(string: "\(Self.base)/athlete/0/activities?oldest=\(today)&newest=\(today)")!)
            request.httpMethod = "GET"
            request.timeoutInterval = 30
            request.setValue(basicAuth(apiKey), forHTTPHeaderField: "Authorization")
            let (_, response) = try await HTTPClient.shared.requestRaw(request)
            return response.statusCode == 200
        } catch {
            return false
        }
    }

    /// 列表：复用校验接口，窗口取最近 365 天，再在客户端按 skip/limit 切片。
    /// TODO: 待真机验证 — 安卓从未实现列表拉取，窗口与字段映射以官方接口实际返回为准。
    func fetchActivities(limit: Int, skip: Int) async throws -> [ActivityRecord] {
        let apiKey = try requireApiKey()
        let calendar = Calendar.current
        let newest = dateString(Date())
        let oldestDate = calendar.date(byAdding: .day, value: -365, to: Date()) ?? Date()
        let oldest = dateString(oldestDate)
        var request = URLRequest(url: URL(string: "\(Self.base)/athlete/0/activities?oldest=\(oldest)&newest=\(newest)")!)
        request.httpMethod = "GET"
        request.timeoutInterval = 120
        request.setValue(basicAuth(apiKey), forHTTPHeaderField: "Authorization")
        let (data, response) = try await HTTPClient.shared.requestRaw(request)
        let httpCode = response.statusCode
        if httpCode == 401 {
            throw PlatformError.authFailed("Intervals.icu API Key 无效或已失效，请重新登录")
        }
        guard httpCode == 200 else {
            throw PlatformError.network("Intervals.icu 列表失败 HTTP \(httpCode)")
        }
        guard let rows = try JSONSerialization.jsonObject(with: data) as? [[String: Any]] else {
            throw PlatformError.parse("Intervals.icu 列表解析失败")
        }
        var result: [ActivityRecord] = []
        for item in rows {
            let id = (item["id"] as? NSNumber)?.int64Value ?? 0
            if id <= 0 { continue }
            let name = (item["name"] as? String) ?? ""
            let startDateLocal = (item["start_date_local"] as? String) ?? ""
            let startMs = parseDateMs(startDateLocal)
            // 列表不给爬升：爬升记 0，类型默认骑行（下载后由 FitParser 解析补全）。
            result.append(ActivityRecord(
                id: String(id),
                source: source,
                title: name.isEmpty ? "运动 \(id)" : name,
                startDate: startMs > 0 ? Date(timeIntervalSince1970: TimeInterval(startMs) / 1000) : Date(timeIntervalSince1970: 0),
                // distance 单位为米
                distanceMeters: (item["distance"] as? NSNumber)?.doubleValue ?? 0,
                durationSeconds: Double((item["moving_time"] as? NSNumber)?.intValue
                    ?? (item["elapsed_time"] as? NSNumber)?.intValue ?? 0),
                elevationGainMeters: 0,
                sportType: "cycling",
                remoteId: String(id),
                fileName: ""
            ))
        }
        // 官方返回按时间倒序；按 skip/limit 切片
        let start = min(skip, result.count)
        let end = min(skip + limit, result.count)
        guard start < end else { return [] }
        return Array(result[start..<end])
    }

    /// 下载单个活动文件：GET /api/v1/activity/{id}/file，200 且 >1000 字节才算成功
    /// （安卓 downloadActivityFit 同款门槛，防错误页/空文件入库）。
    func downloadActivity(_ activity: ActivityRecord) async throws -> Data {
        let apiKey = try requireApiKey()
        let activityId = activity.remoteId.isEmpty ? activity.id : activity.remoteId
        guard !activityId.isEmpty,
              let encoded = activityId.addingPercentEncoding(
                withAllowedCharacters: .urlPathAllowed) else {
            throw PlatformError.parse("Intervals.icu 活动 id 为空，无法下载")
        }
        var request = URLRequest(url: URL(string: "\(Self.base)/activity/\(encoded)/file")!)
        request.httpMethod = "GET"
        request.timeoutInterval = 120
        request.setValue(basicAuth(apiKey), forHTTPHeaderField: "Authorization")
        request.setValue("application/octet-stream", forHTTPHeaderField: "Accept")
        request.setValue(Self.userAgent, forHTTPHeaderField: "User-Agent")
        let (data, response) = try await HTTPClient.shared.requestRaw(request)
        if response.statusCode == 401 {
            throw PlatformError.authFailed("Intervals.icu API Key 无效或已失效，请重新登录")
        }
        guard response.statusCode == 200, data.count > 1000 else {
            throw PlatformError.network(
                "Intervals.icu 下载失败 HTTP \(response.statusCode)（\(data.count) 字节）")
        }
        return data
    }

    /// 上传活动文件（.fit/.tcx/.gpx/.zip/.gz）；external_id 取活动 id，用于去重/幂等。
    func uploadActivity(data: Data, fileName: String, activity: ActivityRecord) async throws {
        let apiKey = try requireApiKey()
        let boundary = "Boundary-\(UUID().uuidString)"
        var body = Data()
        body.appendMultipartFile(field: "file", fileName: fileName, mimeType: "application/octet-stream", fileData: data, boundary: boundary)
        body.append("--\(boundary)--\r\n".data(using: .utf8)!)

        var urlString = "\(Self.base)/athlete/0/activities"
        if !activity.id.isEmpty, let encoded = activity.id.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) {
            urlString += "?external_id=\(encoded)"
        }
        var request = URLRequest(url: URL(string: urlString)!)
        request.httpMethod = "POST"
        request.timeoutInterval = 300
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        request.setValue(basicAuth(apiKey), forHTTPHeaderField: "Authorization")
        request.httpBody = body

        let (respData, resp) = try await HTTPClient.shared.requestRaw(request)
        let httpCode = resp.statusCode
        let text = String(data: respData, encoding: .utf8) ?? ""
        switch httpCode {
        case 200...299:
            return
        case 401:
            throw PlatformError.authFailed("Intervals.icu API Key 无效或已失效，请重新登录")
        case 429:
            throw PlatformError.network("Intervals.icu 接口限流，请稍后重试")
        default:
            throw PlatformError.network("Intervals.icu 上传失败 HTTP \(httpCode)：\(text.prefix(300))")
        }
    }

    /// 课表下载：GET /api/v1/athlete/0/events?oldest=&newest=，Basic API_KEY 鉴权；
    /// 窗口 oldest=今天-historyDays、newest=今天+futureDays-1（安卓同款）；
    /// 过滤 category==WORKOUT 且 workout_doc 非空。骑行类型过滤在 WorkoutSync 做。
    func fetchWorkouts(historyDays: Int, futureDays: Int) async throws -> [IcuCalendarWorkout] {
        let apiKey = try requireApiKey()
        let calendar = Calendar.current
        let today = Date()
        let oldestDate = calendar.date(byAdding: .day, value: -historyDays, to: today) ?? today
        let newestDate = calendar.date(byAdding: .day, value: futureDays - 1, to: today) ?? today
        let oldest = dateString(oldestDate)
        let newest = dateString(newestDate)
        var request = URLRequest(
            url: URL(string: "\(Self.base)/athlete/0/events?oldest=\(oldest)&newest=\(newest)")!)
        request.httpMethod = "GET"
        request.timeoutInterval = 60
        request.setValue(basicAuth(apiKey), forHTTPHeaderField: "Authorization")
        request.setValue(Self.userAgent, forHTTPHeaderField: "User-Agent")
        let (data, response) = try await HTTPClient.shared.requestRaw(request)
        if response.statusCode == 401 {
            throw PlatformError.authFailed("Intervals.icu API Key 无效或已失效，请重新登录")
        }
        guard response.statusCode == 200 else {
            throw PlatformError.network("Intervals.icu 课表拉取失败 HTTP \(response.statusCode)")
        }
        guard let rows = try JSONSerialization.jsonObject(with: data) as? [[String: Any]] else {
            throw PlatformError.parse("Intervals.icu 课表解析失败")
        }
        var result: [IcuCalendarWorkout] = []
        for item in rows {
            guard (item["category"] as? String) == "WORKOUT",
                  let doc = item["workout_doc"] as? [String: Any], !doc.isEmpty else {
                continue
            }
            let eventId = stringField(item, "id") ?? stringField(item, "eventId") ?? ""
            let name = stringField(item, "name") ?? "Workout"
            let description = stringField(item, "description") ?? ""
            let activityType = stringField(item, "activityType")
                ?? stringField(item, "type") ?? ""
            result.append(IcuCalendarWorkout(
                eventId: eventId,
                name: name.isEmpty ? "Workout" : name,
                description: description,
                activityType: activityType,
                workoutDoc: doc
            ))
        }
        return result
    }

    /// 安卓 optString 口径：字符串原样，数字转字符串，缺失/空返回 nil。
    private func stringField(_ item: [String: Any], _ key: String) -> String? {
        if let s = item[key] as? String, !s.isEmpty { return s }
        if let n = item[key] as? NSNumber { return n.stringValue }
        return nil
    }

    // MARK: - 内部

    private func requireApiKey() throws -> String {
        guard let apiKey = LoginStore.token(for: source), !apiKey.isEmpty else {
            throw PlatformError.notLoggedIn
        }
        return apiKey
    }

    /// Basic auth：用户名固定为字面 "API_KEY"，密码为真实 Key。
    private func basicAuth(_ apiKey: String) -> String {
        let credentials = "\(Self.apiKeyUser):\(apiKey)"
        return "Basic " + Data(credentials.utf8).base64EncodedString()
    }

    private func dateString(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        return formatter.string(from: date)
    }

    private func parseDateMs(_ string: String) -> Int {
        if string.isEmpty { return 0 }
        let iso = ISO8601DateFormatter()
        if let date = iso.date(from: string) {
            return Int(date.timeIntervalSince1970 * 1000)
        }
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        for format in ["yyyy-MM-dd'T'HH:mm:ss", "yyyy-MM-dd HH:mm:ss", "yyyy-MM-dd"] {
            formatter.dateFormat = format
            if let date = formatter.date(from: string) {
                return Int(date.timeIntervalSince1970 * 1000)
            }
        }
        return 0
    }
}
