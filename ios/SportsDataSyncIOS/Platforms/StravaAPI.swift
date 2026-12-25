// 待真机验证
// StravaAPI.swift
// Strava — 对照安卓 DevOAuth2Api.kt（Strava 部分）/ MainActivity.kt（v9.6.9）原样移植
//
// 方向：仅上传目标。下载抛 unsupported。
//   注意：DevOAuth2Api.kt 里其实实现了 fetchStrava（GET /api/v3/athlete/activities），
//   但产品口径（README、Models.swift 的 supportsDownload）是 Strava 只当上传目标、
//   来源下载列表里隐藏，所以本文件 fetchActivities / downloadActivity 一律抛 unsupported。
// 登录：OAuth2 网页授权（实验室平台：用户自己申请开发者凭证后自填）。
//   1) 打开授权页（登录页组在 WebView 里开）：
//      https://www.strava.com/oauth/authorize?client_id={自填}&response_type=code
//      &redirect_uri=jichiob://strava&scope=activity:read_all,activity:write
//      &approval_prompt=auto
//   2) 用户在 Strava 网页上同意后回调 jichiob://strava?code=xxx，
//      登录页组拿到 code 调本文件的 exchangeCode(_:) 换 token，存钥匙串。
//   Strava 没有账号密码直登接口，所以 login(username:password:) 抛 unsupported。
//   凭证（client id / secret）存在钥匙串，key 是 config_stravaClientId /
//   config_stravaClientSecret（与 AppConfig 的 stravaClientId / stravaClientSecret
//   字段一致，关于页填入口用这两个字段）；注意：不要把真实值写进代码。
// 上传：POST https://www.strava.com/api/v3/uploads，multipart 表单：
//   data_type=fit/gpx/tcx（按文件扩展名）、name=文件名（去扩展名）、file=文件内容
//   （application/octet-stream），头 Authorization: Bearer {token}。
//   2xx 即已接收（Strava 侧异步处理）；失败时错误里带状态码与响应体。

import Foundation

// MARK: - 小工具（本文件内用）

private func stravaJSONDict(_ data: Data) -> [String: Any]? {
    (try? JSONSerialization.jsonObject(with: data)) as? [String: Any]
}

private func stravaFormEncode(_ s: String) -> String {
    let allowed = CharacterSet(charactersIn: "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-._~")
    return s.addingPercentEncoding(withAllowedCharacters: allowed) ?? s
}

private struct StravaTokenPair {
    var accessToken: String
    var refreshToken: String
    /// access_token 过期时间（Unix 秒；0 表示未知，按需刷新）。
    var expiresAt: Int64 = 0

    var isExpired: Bool {
        expiresAt > 0 && Int64(Date().timeIntervalSince1970) >= expiresAt - 60
    }

    func toJSON() -> String {
        let obj: [String: Any] = ["access_token": accessToken, "refresh_token": refreshToken, "expires_at": expiresAt]
        guard let data = try? JSONSerialization.data(withJSONObject: obj),
              let s = String(data: data, encoding: .utf8) else { return "" }
        return s
    }

    static func fromJSON(_ s: String) -> StravaTokenPair? {
        guard let data = s.data(using: .utf8), let obj = stravaJSONDict(data) else { return nil }
        let access = obj["access_token"] as? String ?? ""
        guard !access.isEmpty else { return nil }
        return StravaTokenPair(accessToken: access, refreshToken: obj["refresh_token"] as? String ?? "",
                               expiresAt: (obj["expires_at"] as? NSNumber)?.int64Value ?? 0)
    }
}

// MARK: - 引擎

private final class StravaEngine {
    static let authURL = "https://www.strava.com/oauth/authorize"
    static let tokenURL = "https://www.strava.com/oauth/token"
    static let uploadURL = "https://www.strava.com/api/v3/uploads"
    static let redirectURI = "jichiob://strava"
    static let loginURL = "https://www.strava.com/login"
    static let webUA = "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Mobile/15E148 Safari/604.1"
    static let scope = "activity:read_all,activity:write"
    static let ua = "OBA-Sync/8.2.9"

    // 开发者凭证 key（钥匙串，与 AppConfig 的 config_* 命名一致；AppConfig 已有 Strava 字段）。
    private static let clientIdKey = "config_stravaClientId"
    private static let clientSecretKey = "config_stravaClientSecret"

    /// 开发者凭证：每次调用时读 AppConfig.shared（关于页填了就生效，只存本机钥匙串）。
    static func clientCredentials() -> (clientId: String, clientSecret: String) {
        (AppConfig.shared.stravaClientId, AppConfig.shared.stravaClientSecret)
    }

    static func saveClientCredentials(clientId: String, clientSecret: String) {
        KeychainStore.set(clientId, for: clientIdKey)
        KeychainStore.set(clientSecret, for: clientSecretKey)
    }

    /// 授权 URL（登录页组在 WebView 里打开）。
    static func authorizationURL(clientId: String) -> String {
        "\(authURL)?client_id=\(clientId)&response_type=code&redirect_uri=\(redirectURI)&scope=\(scope)&approval_prompt=auto"
    }

    func loadTokens() -> StravaTokenPair? {
        guard let stored = LoginStore.token(for: .strava) else { return nil }
        return StravaTokenPair.fromJSON(stored)
    }

    func saveTokens(_ pair: StravaTokenPair) {
        LoginStore.saveToken(pair.toJSON(), for: .strava)
    }

    func clearTokens() { LoginStore.clearToken(for: .strava) }

    /// 授权码换 token（DevOAuth2Api.exchangeCode 的 Strava 分支）。
    /// 成功存钥匙串并返回 true；失败返回 false。
    func exchangeCode(_ code: String) async -> Bool {
        let (clientId, clientSecret) = Self.clientCredentials()
        guard !clientId.isEmpty, !clientSecret.isEmpty else { return false }
        guard let url = URL(string: Self.tokenURL) else { return false }
        let fields: [(String, String)] = [
            ("client_id", clientId),
            ("client_secret", clientSecret),
            ("code", code),
            ("grant_type", "authorization_code"),
            ("redirect_uri", Self.redirectURI),
        ]
        let bodyString = fields.map { "\(stravaFormEncode($0.0))=\(stravaFormEncode($0.1))" }.joined(separator: "&")
        do {
            var req = URLRequest(url: url)
            req.httpMethod = "POST"
            req.timeoutInterval = 30
            req.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
            req.setValue(Self.ua, forHTTPHeaderField: "User-Agent")
            req.httpBody = Data(bodyString.utf8)
            let (data, resp) = try await HTTPClient.shared.requestRaw(req)
            guard (200...299).contains(resp.statusCode),
                  let json = stravaJSONDict(data) else { return false }
            let access = json["access_token"] as? String ?? ""
            let refresh = json["refresh_token"] as? String ?? ""
            guard !access.isEmpty else { return false }
            let expiresIn = (json["expires_in"] as? NSNumber)?.int64Value ?? 0
            let expiresAt = expiresIn > 0 ? Int64(Date().timeIntervalSince1970) + expiresIn : 0
            saveTokens(StravaTokenPair(accessToken: access, refreshToken: refresh, expiresAt: expiresAt))
            return true
        } catch {
            return false
        }
    }

    /// 用 refresh_token 换新 token（POST /oauth/token，grant_type=refresh_token）。
    /// 成功存钥匙串并返回 true；没有 refresh_token 或刷新失败返回 false（调用方让用户重授权）。
    func refreshAccessToken() async -> Bool {
        guard let tokens = loadTokens(), !tokens.refreshToken.isEmpty else { return false }
        let (clientId, clientSecret) = Self.clientCredentials()
        guard !clientId.isEmpty, !clientSecret.isEmpty,
              let url = URL(string: Self.tokenURL) else { return false }
        let fields: [(String, String)] = [
            ("client_id", clientId),
            ("client_secret", clientSecret),
            ("refresh_token", tokens.refreshToken),
            ("grant_type", "refresh_token"),
        ]
        let bodyString = fields.map { "\(stravaFormEncode($0.0))=\(stravaFormEncode($0.1))" }.joined(separator: "&")
        do {
            var req = URLRequest(url: url)
            req.httpMethod = "POST"
            req.timeoutInterval = 30
            req.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
            req.setValue(Self.ua, forHTTPHeaderField: "User-Agent")
            req.httpBody = Data(bodyString.utf8)
            let (data, resp) = try await HTTPClient.shared.requestRaw(req)
            guard (200...299).contains(resp.statusCode),
                  let json = stravaJSONDict(data) else { return false }
            let access = json["access_token"] as? String ?? ""
            guard !access.isEmpty else { return false }
            let refresh = json["refresh_token"] as? String ?? tokens.refreshToken
            let expiresIn = (json["expires_in"] as? NSNumber)?.int64Value ?? 0
            let expiresAt = expiresIn > 0 ? Int64(Date().timeIntervalSince1970) + expiresIn : 0
            saveTokens(StravaTokenPair(accessToken: access, refreshToken: refresh, expiresAt: expiresAt))
            return true
        } catch {
            return false
        }
    }

    /// 网页登录 Cookie（LoginStore 里以 cookie: 前缀存，与 OAuth token JSON 区分）。
    func webCookie() -> String? {
        guard let stored = LoginStore.token(for: .strava), stored.hasPrefix("cookie:") else { return nil }
        let c = String(stored.dropFirst(7)); return c.isEmpty ? nil : c
    }
    func validateWebSession(_ cookie: String) async -> Bool {
        guard let url = URL(string: "https://www.strava.com/upload/select") else { return false }
        var req = URLRequest(url: url); req.timeoutInterval = 30
        req.setValue(cookie, forHTTPHeaderField: "Cookie"); req.setValue(Self.webUA, forHTTPHeaderField: "User-Agent")
        guard let (data, resp) = try? await HTTPClient.shared.requestRaw(req) else { return false }
        let html = String(data: data, encoding: .utf8) ?? ""
        return resp.statusCode == 200 && html.contains("csrf-token")
    }
    /// 网页 Cookie 上传（安卓 StravaApi 同路）：取 csrf，POST /upload/files，轮询 progress。
    func uploadViaWeb(data: Data, fileName: String, cookie: String) async throws {
        guard let selectURL = URL(string: "https://www.strava.com/upload/select") else { throw PlatformError.network("Strava 地址无效") }
        var req = URLRequest(url: selectURL); req.timeoutInterval = 30
        req.setValue(cookie, forHTTPHeaderField: "Cookie"); req.setValue(Self.webUA, forHTTPHeaderField: "User-Agent")
        let (htmlData, resp) = try await HTTPClient.shared.requestRaw(req)
        let html = String(data: htmlData, encoding: .utf8) ?? ""
        if resp.statusCode == 429 { throw PlatformError.rateLimited("Strava 请求过于频繁(429)，已触发限流冷却") }
        guard resp.statusCode == 200 else { throw PlatformError.authFailed("Strava 登录已失效(HTTP \(resp.statusCode))，请重新登录") }
        var csrf = ""
        for pattern in ["<meta[^>]+name=\"csrf-token\"[^>]+content=\"([^\"]+)\"", "<meta[^>]+content=\"([^\"]+)\"[^>]+name=\"csrf-token\""] {
            if let r = try? NSRegularExpression(pattern: pattern),
               let m = r.firstMatch(in: html, range: NSRange(html.startIndex..., in: html)),
               let range = Range(m.range(at: 1), in: html) { csrf = String(html[range]); break }
        }
        guard !csrf.isEmpty else { throw PlatformError.authFailed("Strava 页面未找到 csrf-token，请重新登录") }
        let boundary = "----WawajiaoBoundary"
        var body = Data()
        func field(_ n: String, _ v: String) {
            body.append("--\(boundary)\r\nContent-Disposition: form-data; name=\"\(n)\"\r\n\r\n\(v)\r\n".data(using: .utf8)!)
        }
        field("_method", "post"); field("authenticity_token", csrf)
        body.append("--\(boundary)\r\nContent-Disposition: form-data; name=\"files[]\"; filename=\"\(fileName)\"\r\nContent-Type: application/octet-stream\r\n\r\n".data(using: .utf8)!)
        body.append(data); body.append("\r\n--\(boundary)--\r\n".data(using: .utf8)!)
        guard let upURL = URL(string: "https://www.strava.com/upload/files") else { throw PlatformError.network("Strava 地址无效") }
        var up = URLRequest(url: upURL); up.httpMethod = "POST"; up.timeoutInterval = 120; up.httpBody = body
        up.setValue(cookie, forHTTPHeaderField: "Cookie"); up.setValue(Self.webUA, forHTTPHeaderField: "User-Agent")
        up.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        up.setValue(csrf, forHTTPHeaderField: "X-CSRF-Token"); up.setValue("XMLHttpRequest", forHTTPHeaderField: "X-Requested-With")
        up.setValue("https://www.strava.com/upload/select", forHTTPHeaderField: "Referer")
        up.setValue("https://www.strava.com", forHTTPHeaderField: "Origin")
        let (respData, upResp) = try await HTTPClient.shared.requestRaw(up)
        let text = String(data: respData, encoding: .utf8) ?? ""
        if upResp.statusCode == 429 { throw PlatformError.rateLimited("Strava 上传被限流(429)，已触发限流冷却") }
        guard (200...299).contains(upResp.statusCode) else {
            throw PlatformError.network("Strava 上传失败(HTTP \(upResp.statusCode))：\(text.prefix(200))")
        }
        if text.lowercased().contains("duplicate") { throw PlatformError.duplicate("Strava 已有这条记录（duplicate），判已同步跳过") }
        // 轮询处理进度（拿不到 id 就按已接收处理，与安卓一致的宽容口径）。
        var uploadId = ""
        if let r = try? NSRegularExpression(pattern: "\"id(_str)?\"\\s*:\\s*\"?(\\d+)"),
           let m = r.firstMatch(in: text, range: NSRange(text.startIndex..., in: text)),
           let range = Range(m.range(at: 2), in: text) { uploadId = String(text[range]) }
        guard !uploadId.isEmpty else { return }
        for _ in 0..<30 {
            try? await Task.sleep(nanoseconds: 2_000_000_000)
            guard let pURL = URL(string: "https://www.strava.com/upload/progress.json?ids[]=\(uploadId)") else { return }
            var pr = URLRequest(url: pURL); pr.timeoutInterval = 30
            pr.setValue(cookie, forHTTPHeaderField: "Cookie"); pr.setValue(Self.webUA, forHTTPHeaderField: "User-Agent")
            pr.setValue("application/json", forHTTPHeaderField: "Accept")
            pr.setValue("https://www.strava.com/upload/select", forHTTPHeaderField: "Referer")
            guard let (pData, _) = try? await HTTPClient.shared.requestRaw(pr),
                  let pText = String(data: pData, encoding: .utf8)?.lowercased() else { continue }
            if pText.contains("duplicate") { throw PlatformError.duplicate("Strava 已有这条记录（duplicate），判已同步跳过") }
            if pText.contains("\"complete\"") || pText.contains("\"completed\"") || pText.contains("\"done\"") { return }
            if pText.contains("\"failed\"") || pText.contains("\"invalid\"") {
                throw PlatformError.network("Strava 处理失败：\(pText.prefix(200))")
            }
        }
    }

    /// 上传前确保 token 有效：已知过期就先刷新；上传返回 401 时刷新一次再重试。
    /// 刷新失败抛错，让用户重新走网页授权。
    func uploadFile(data: Data, fileName: String) async throws {
        if let cookie = webCookie() {
            try await uploadViaWeb(data: data, fileName: fileName, cookie: cookie); return
        }
        guard var tokens = loadTokens(), !tokens.accessToken.isEmpty else {
            throw PlatformError.notLoggedIn
        }
        if tokens.isExpired {
            if await refreshAccessToken(), let fresh = loadTokens() {
                tokens = fresh
            } else {
                throw PlatformError.authFailed("Strava 登录已过期，刷新失败，请重新授权 Strava")
            }
        }
        do {
            try await uploadFileOnce(data: data, fileName: fileName, accessToken: tokens.accessToken)
        } catch let e as PlatformError {
            // 401 可能是 token 刚好过期：刷新一次再重试，仍失败就原错抛出。
            if case .network(let message) = e, message.contains("HTTP 401"),
               await refreshAccessToken(), let fresh = loadTokens() {
                try await uploadFileOnce(data: data, fileName: fileName, accessToken: fresh.accessToken)
                return
            }
            throw e
        }
    }

    /// 单次上传（DevOAuth2Api.uploadFile 的 Strava 分支）。
    /// 2xx 即已接收；失败抛 PlatformError（带状态码与响应体）。
    private func uploadFileOnce(data: Data, fileName: String, accessToken: String) async throws {
        guard let url = URL(string: Self.uploadURL) else {
            throw PlatformError.network("Strava 上传地址无效")
        }
        let ext = fileName.split(separator: ".").last.map(String.init)?.lowercased() ?? "fit"
        let dataType: String
        switch ext {
        case "fit": dataType = "fit"
        case "gpx": dataType = "gpx"
        case "tcx": dataType = "tcx"
        default: dataType = "fit"
        }
        let name = fileName.split(separator: ".").dropLast().joined(separator: ".")
        let boundary = "Boundary-\(UUID().uuidString)"
        var body = Data()
        func appendField(_ name: String, _ value: String) {
            body.append("--\(boundary)\r\n".data(using: .utf8)!)
            body.append("Content-Disposition: form-data; name=\"\(name)\"\r\n\r\n".data(using: .utf8)!)
            body.append("\(value)\r\n".data(using: .utf8)!)
        }
        appendField("data_type", dataType)
        appendField("name", name.isEmpty ? fileName : name)
        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append("Content-Disposition: form-data; name=\"file\"; filename=\"\(fileName)\"\r\n".data(using: .utf8)!)
        body.append("Content-Type: application/octet-stream\r\n\r\n".data(using: .utf8)!)
        body.append(data)
        body.append("\r\n--\(boundary)--\r\n".data(using: .utf8)!)
        var req = URLRequest(url: url)
        req.httpMethod = "POST"
        req.timeoutInterval = 120
        req.setValue("Bearer \(accessToken)", forHTTPHeaderField: "Authorization")
        req.setValue(Self.ua, forHTTPHeaderField: "User-Agent")
        req.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        req.httpBody = body
        let (respData, resp) = try await HTTPClient.shared.requestRaw(req)
        let text = String(data: respData, encoding: .utf8) ?? ""
        if resp.statusCode == 429 {
            throw PlatformError.rateLimited("Strava 上传被限流(429)，已触发限流冷却")
        }
        if text.lowercased().contains("duplicate") {
            throw PlatformError.duplicate("Strava 已有这条记录（duplicate），判已同步跳过")
        }
        guard (200...299).contains(resp.statusCode) else {
            throw PlatformError.network("Strava 上传失败 HTTP \(resp.statusCode)：\(text.prefix(200))")
        }
    }
}

// MARK: - 对外接口

/// Strava，仅上传目标。登录方式：OAuth2 网页授权（见文件头）。
public struct StravaAPI: PlatformAPI {
    public let source: DataSource = .strava
    public static let loginURL = StravaEngine.loginURL
    public func validateWebSession(_ cookie: String) async -> Bool { await engine.validateWebSession(cookie) }

    private let engine = StravaEngine()

    public init() {}

    /// 本地有没有凭证（不发网络请求）。
    public func isLoggedIn() async -> Bool { LoginStore.isLoggedIn(.strava) }

    public func login(username: String, password: String) async throws {
        // Strava 没有账号密码直登接口，只能走 OAuth2 网页授权。
        throw PlatformError.unsupported("Strava 不支持账号密码直登，请在网页上完成 Strava 授权（需先填入自己申请的开发者凭证）")
    }

    public func fetchActivities(limit: Int, skip: Int) async throws -> [ActivityRecord] {
        // 产品口径：Strava 只当上传目标，不当下载来源（虽然接口上有列表 API）。
        throw PlatformError.unsupported("Strava 仅作上传目标，不能从 Strava 下载活动")
    }

    public func downloadActivity(_ activity: ActivityRecord) async throws -> Data {
        throw PlatformError.unsupported("Strava 仅作上传目标，不能从 Strava 下载活动")
    }

    public func uploadActivity(data: Data, fileName: String, activity: ActivityRecord) async throws {
        try await engine.uploadFile(data: data, fileName: fileName)
    }

    /// 授权 URL（登录页组在 WebView 里打开；clientId 用用户自己填的）。
    public static func authorizationURL(clientId: String) -> String {
        StravaEngine.authorizationURL(clientId: clientId)
    }

    /// OAuth 回调地址（固定值，申请开发者应用时 redirect_uri 就填这个）。
    public static var redirectURI: String { StravaEngine.redirectURI }

    /// 用户自己申请的开发者凭证（client id / secret），存钥匙串，不进代码。
    public static func saveClientCredentials(clientId: String, clientSecret: String) {
        StravaEngine.saveClientCredentials(clientId: clientId, clientSecret: clientSecret)
    }

    /// WebView 拿到授权码（回调 jichiob://strava?code=xxx）后，调这个换 token。
    /// 成功返回 true，token 已存钥匙串。
    public func exchangeCode(_ code: String) async -> Bool {
        await engine.exchangeCode(code)
    }

    /// OAuth 回调拿到 code 后调这个换 token、存钥匙串（C 组登录页调用）。
    /// 失败抛 PlatformError.authFailed（不要静默返回 false，调用方要给用户报错）。
    /// clientId/secret 每次调用时读 AppConfig.shared（关于页填了就生效）。
    public func handleAuthorizationCode(_ code: String) async throws {
        guard await engine.exchangeCode(code) else {
            throw PlatformError.authFailed("Strava 换 token 失败：请检查关于页里填的 Strava 开发者凭证是否正确，再重新授权")
        }
    }

    /// 退出登录：清掉本平台凭证。
    public func logout() { engine.clearTokens() }
}

// TODO（待真机验证）：
// 1. 上传接口本身（POST /api/v3/uploads，multipart 字段名与 data_type 取值）是按
//    DevOAuth2Api.kt 移植的，Strava 侧是异步处理，2xx 只代表已接收，不代表已入库；
//    上传后是否入库、重名/重复文件如何处理，需真机验证。
// 2. token 刷新已实现（POST /oauth/token，grant_type=refresh_token；上传前已知过期
//    先刷新，上传遇 401 刷新一次再重试；刷新失败才抛错让用户重授权），待真机验证。
// 3. AppConfig 已有 Strava 字段（stravaClientId / stravaClientSecret，钥匙串 key 是
//    config_stravaClientId / config_stravaClientSecret）；关于页组接填入口时用这两个字段。
