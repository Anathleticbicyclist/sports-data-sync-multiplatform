// 待真机验证
// 两步路（2bulu.com）— 对照安卓 TwoBuluApi.kt（TwoBuluApi.java 反编译）
//
// 安卓口径：
// - 登录态是网页 Cookie（PrefsManager.getTwoBuluCookie），没有账号密码接口；
//   iOS 存钥匙串（LoginStore token_twoBulu），login(username:password:) 把 password 当 Cookie 存。
// - 验登录：GET https://www.2bulu.com/community/queryList.htm 带 Cookie + 移动 UA，
//   响应不含 "nologin" 且长度 > 50 才算登录有效。
// - 活动列表不拉服务器：读本地缓存（安卓 ActivityCache 按 TWO_BULU 查），
//   缓存由网页里点下载 KML 时 saveKmlDownload 落盘入库；iOS 同口径：
//   KML 文件存 Documents/TwoBulu/，索引存 UserDefaults（two_bulu_cache_index_v1），
//   fetchActivities 只读索引 + 扫描目录里未入索引的 .kml。
// - 下载：读本地 KML 转 GPX 返回（KML 坐标是 lon,lat[,ele]，gx:Track 另有 <when> 时间列）。
//   本地文件丢了但索引里留了 kmlURL 且 Cookie 还在时，重新下载一份再转。
// - 上传：安卓 uploadFile 未实现（只记日志返回 false），iOS 抛 unsupported，
//   DataSource.twoBulu 的 supportsUpload 为 false，界面不要摆成上传目标。

import Foundation

struct TwoBuluAPI: PlatformAPI {
    let source: DataSource = .twoBulu

    static let loginURL = "https://www.2bulu.com"
    private static let home = "https://www.2bulu.com"
    private static let mobileUA =
        "Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36"
    private static let indexKey = "two_bulu_cache_index_v1"

    // MARK: 本地缓存索引

    private struct CacheEntry: Codable {
        var id: String
        var title: String
        var startTimeMs: Int64
        var distanceKm: Double
        var durationSec: Int
        var fileName: String
        var kmlURL: String
    }

    private static var cacheDirectory: URL {
        let dir = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("TwoBulu", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }

    private static func loadIndex() -> [CacheEntry] {
        guard let data = UserDefaults.standard.data(forKey: indexKey),
              let entries = try? JSONDecoder().decode([CacheEntry].self, from: data)
        else { return [] }
        return entries
    }

    private static func saveIndex(_ entries: [CacheEntry]) {
        if let data = try? JSONEncoder().encode(entries) {
            UserDefaults.standard.set(data, forKey: indexKey)
        }
    }

    private static func upsertIndex(_ entry: CacheEntry) {
        var entries = loadIndex()
        entries.removeAll { $0.id == entry.id }
        entries.append(entry)
        entries.sort { $0.startTimeMs > $1.startTimeMs }
        saveIndex(entries)
    }

    /// trackId 清洗成文件名安全串（安卓 Regex("[^A-Za-z0-9._-]") 换 "_"）。
    private static func safeId(_ trackId: String) -> String {
        String(trackId.map { ch in
            ch.isLetter || ch.isNumber || ch == "." || ch == "_" || ch == "-" ? ch : "_"
        })
    }

    // MARK: 登录

    /// 只看钥匙串里有没有 Cookie，不发网络请求（协议口径）。实测有效性调 verifyLogin()。
    func isLoggedIn() async -> Bool {
        LoginStore.isLoggedIn(source)
    }

    /// 把 password 当 Cookie 存（username 忽略）。存完验一次登录：
    /// 明确失效（响应含 nologin）就清掉并抛错；网络不通时保留已存 Cookie 不抛错，
    /// 免得离线粘贴的有效 Cookie 被误删，真正用时再由 verifyLogin 判断。
    func login(username: String, password: String) async throws {
        let cookie = password.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cookie.isEmpty else {
            throw PlatformError.authFailed("两步路没有账号密码登录，请粘贴网页登录后的 Cookie")
        }
        LoginStore.saveToken(cookie, for: source)
        if let valid = await verifyLogin(), !valid {
            LoginStore.clearToken(for: source)
            throw PlatformError.authFailed("两步路 Cookie 已失效，请重新在网页登录后粘贴")
        }
    }

    /// 验登录（安卓 verifyLogin）：GET /community/queryList.htm，
    /// 响应不含 "nologin" 且长度 > 50 为有效。没存 Cookie 返回 false；
    /// 网络失败返回 nil（判断不了，别当失效处理）。
    func verifyLogin() async -> Bool? {
        guard let cookie = LoginStore.token(for: source), !cookie.isEmpty else { return false }
        guard let url = URL(string: "\(Self.home)/community/queryList.htm") else { return false }
        do {
            let (data, _) = try await HTTPClient.shared.requestRaw(
                url: url,
                headers: ["Cookie": cookie, "User-Agent": Self.mobileUA],
                timeout: 30)
            let text = String(data: data, encoding: .utf8) ?? ""
            return !text.contains("nologin") && text.count > 50
        } catch {
            return nil
        }
    }

    /// 退出登录：清 Cookie（本地缓存的 KML 不删，安卓 logout 同样只清 Cookie）。
    func logout() {
        LoginStore.clearToken(for: source)
    }

    // MARK: KML 入库（网页下载入口，安卓 saveKmlDownload）

    /// 下载 KML 并入库：GET kmlURL 带 Cookie + Referer 轨迹页，存
    /// Documents/TwoBulu/2bulu_<trackId>.kml，索引 upsert。内容 < 100 字节视为失败
    /// （安卓同口径）。供登录页/网页组在用户点两步路下载时调用。
    @discardableResult
    static func saveKmlDownload(kmlURL: String, trackId: String) async throws -> ActivityRecord {
        guard let cookie = LoginStore.token(for: .twoBulu), !cookie.isEmpty else {
            throw PlatformError.notLoggedIn
        }
        guard let url = URL(string: kmlURL) else {
            throw PlatformError.parse("两步路 KML 地址无效")
        }
        let (data, response) = try await HTTPClient.shared.requestRaw(
            url: url,
            headers: [
                "Cookie": cookie,
                "User-Agent": mobileUA,
                "Referer": "\(home)/track/t-\(trackId).htm",
            ],
            timeout: 120)
        guard response.statusCode == 200, data.count >= 100 else {
            throw PlatformError.network("两步路 KML 下载失败（HTTP \(response.statusCode)，\(data.count) 字节）")
        }
        return try registerLocalKml(data: data, trackId: trackId, kmlURL: kmlURL)
    }

    /// 已有 KML 数据直接入库（文件导入等入口用）：落盘 + 索引 upsert，返回活动记录。
    @discardableResult
    static func registerLocalKml(data: Data, trackId: String, title: String? = nil,
                                 kmlURL: String = "") throws -> ActivityRecord {
        let safe = safeId(trackId)
        let fileName = "2bulu_\(safe).kml"
        let fileURL = cacheDirectory.appendingPathComponent(fileName)
        do {
            try data.write(to: fileURL)
        } catch {
            throw PlatformError.network("两步路 KML 保存失败：\(error.localizedDescription)")
        }
        let points = (try? parseKml(data)) ?? []
        let startMs = points.first(where: { $0.timestamp > 0 })
            .map { Int64($0.timestamp * 1000) }
            ?? Int64(Date().timeIntervalSince1970 * 1000)
        let entry = CacheEntry(
            id: "2bulu_\(safe)",
            title: title ?? kmlName(data) ?? "两步路轨迹 \(safe)",
            startTimeMs: startMs,
            distanceKm: GeoUtils.totalDistanceMeters(points: points) / 1000,
            durationSec: durationSeconds(points: points),
            fileName: fileName,
            kmlURL: kmlURL)
        upsertIndex(entry)
        return record(from: entry)
    }

    // MARK: 列表 / 下载 / 上传

    /// 读本地缓存（安卓同口径，不拉服务器）：索引 + 目录里未入索引的 .kml，
    /// 按开始时间倒序，skip/limit 切片（limit <= 0 按 50，安卓同款）。
    func fetchActivities(limit: Int, skip: Int) async throws -> [ActivityRecord] {
        var entries = Self.loadIndex()
        let indexedNames = Set(entries.map(\.fileName))
        let files = (try? FileManager.default.contentsOfDirectory(
            at: Self.cacheDirectory, includingPropertiesForKeys: [.contentModificationDateKey])) ?? []
        for file in files where file.pathExtension.lowercased() == "kml"
            && !indexedNames.contains(file.lastPathComponent) {
            let mtime = (try? file.resourceValues(forKeys: [.contentModificationDateKey]))?
                .contentModificationDate ?? Date()
            let base = file.deletingPathExtension().lastPathComponent
            entries.append(CacheEntry(
                id: base, title: "两步路轨迹 \(base)",
                startTimeMs: Int64(mtime.timeIntervalSince1970 * 1000),
                distanceKm: 0, durationSec: 0,
                fileName: file.lastPathComponent, kmlURL: ""))
        }
        entries.sort { $0.startTimeMs > $1.startTimeMs }
        let take = limit > 0 ? limit : 50
        return entries.dropFirst(max(0, skip)).prefix(take).map { Self.record(from: $0) }
    }

    /// 读本地 KML 转 GPX。文件丢了但索引留了 kmlURL 且 Cookie 在时重新下载；
    /// 都没有就抛错，不编造空轨迹。
    func downloadActivity(_ activity: ActivityRecord) async throws -> Data {
        let fileName = activity.fileName.isEmpty
            ? "\(activity.id).kml"
            : (activity.fileName as NSString).lastPathComponent
        let fileURL = Self.cacheDirectory.appendingPathComponent(fileName)
        var data = try? Data(contentsOf: fileURL)
        if data == nil,
           let entry = Self.loadIndex().first(where: { $0.id == activity.id }),
           !entry.kmlURL.isEmpty {
            let trackId = activity.id.hasPrefix("2bulu_")
                ? String(activity.id.dropFirst("2bulu_".count)) : activity.id
            _ = try await Self.saveKmlDownload(kmlURL: entry.kmlURL, trackId: trackId)
            data = try? Data(contentsOf: fileURL)
        }
        guard let kml = data else {
            throw PlatformError.network("两步路本地 KML 文件已丢失，请重新在两步路网页下载该轨迹")
        }
        let points = try Self.parseKml(kml)
        guard !points.isEmpty else {
            throw PlatformError.parse("两步路 KML 里没有轨迹点")
        }
        return Data(GpxBuilder.build(points: points, title: activity.title).utf8)
    }

    /// 安卓未实现上传，这里同样不支持（supportsUpload 已为 false，正常不会走到）。
    func uploadActivity(data: Data, fileName: String, activity: ActivityRecord) async throws {
        throw PlatformError.unsupported("两步路只支持下载，上传未实现（安卓同样未实现）")
    }

    // MARK: KML 解析

    private static func record(from entry: CacheEntry) -> ActivityRecord {
        ActivityRecord(
            id: entry.id, source: .twoBulu, title: entry.title,
            startDate: Date(timeIntervalSince1970: TimeInterval(entry.startTimeMs) / 1000),
            distanceMeters: entry.distanceKm * 1000,
            durationSeconds: Double(entry.durationSec),
            elevationGainMeters: 0, sportType: "cycling",
            remoteId: entry.id, fileName: entry.fileName)
    }

    private static func durationSeconds(points: [TrackPoint]) -> Int {
        let times = points.map(\.timestamp).filter { $0 > 0 }
        guard let first = times.first, let last = times.last, last > first else { return 0 }
        return Int(last - first)
    }

    /// KML 里第一个 <name>（文档/轨迹名），没有返回 nil。
    private static func kmlName(_ data: Data) -> String? {
        guard let text = String(data: data, encoding: .utf8),
              let regex = try? NSRegularExpression(pattern: "<name>([^<]+)</name>"),
              let match = regex.firstMatch(
                in: text, range: NSRange(location: 0, length: (text as NSString).length)),
              match.numberOfRanges == 2
        else { return nil }
        let name = (text as NSString).substring(with: match.range(at: 1))
            .trimmingCharacters(in: .whitespacesAndNewlines)
        return name.isEmpty ? nil : name
    }

    /// 解析 KML 轨迹点：<coordinates> 里空格分隔的 lon,lat[,ele] 三元组（可多段），
    /// 以及 gx:Track 的 <gx:coord>lon lat ele</gx:coord> + <when> 时间列（按序配对）。
    /// 两步路导出的 KML 以 coordinates 为主；时间缺失的点 timestamp 记 0，
    /// 后续 GPX→FIT 按索引补时间（与 GpxParser 口径一致）。
    static func parseKml(_ data: Data) throws -> [TrackPoint] {
        guard let text = String(data: data, encoding: .utf8) else {
            throw PlatformError.parse("两步路 KML 不是 UTF-8 文本")
        }
        var points: [TrackPoint] = []

        // gx:Track：<when> 与 <gx:coord> 两列按序配对。
        let whens = matches(in: text, pattern: "<when>([^<]+)</when>")
        let gxCoords = matches(in: text, pattern: "<gx:coord>([^<]+)</gx:coord>")
        if !gxCoords.isEmpty {
            for (i, coord) in gxCoords.enumerated() {
                let parts = coord.split(whereSeparator: { $0 == " " || $0 == "\t" })
                    .compactMap { Double($0) }
                guard parts.count >= 2 else { continue }
                var ts: TimeInterval = 0
                if i < whens.count, let date = parseKmlTime(whens[i]) {
                    ts = date.timeIntervalSince1970
                }
                points.append(TrackPoint(
                    lat: parts[1], lon: parts[0],
                    ele: parts.count >= 3 ? parts[2] : 0, timestamp: ts))
            }
            if !points.isEmpty { return points }
        }

        // LineString <coordinates>：lon,lat[,ele] 三元组，空白分隔，可跨行多段。
        for block in matches(in: text, pattern: "<coordinates>([\\s\\S]*?)</coordinates>") {
            for tuple in block.split(whereSeparator: { $0.isWhitespace }) {
                let parts = tuple.split(separator: ",").compactMap { Double($0) }
                guard parts.count >= 2 else { continue }
                points.append(TrackPoint(
                    lat: parts[1], lon: parts[0],
                    ele: parts.count >= 3 ? parts[2] : 0))
            }
        }
        return points
    }

    private static func matches(in text: String, pattern: String) -> [String] {
        guard let regex = try? NSRegularExpression(pattern: pattern) else { return [] }
        let ns = text as NSString
        return regex.matches(in: text, range: NSRange(location: 0, length: ns.length))
            .compactMap { $0.numberOfRanges == 2 ? ns.substring(with: $0.range(at: 1)) : nil }
    }

    private static func parseKmlTime(_ s: String) -> Date? {
        let trimmed = s.trimmingCharacters(in: .whitespacesAndNewlines)
        let iso = ISO8601DateFormatter()
        iso.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        if let date = iso.date(from: trimmed) { return date }
        iso.formatOptions = [.withInternetDateTime]
        return iso.date(from: trimmed)
    }
}
