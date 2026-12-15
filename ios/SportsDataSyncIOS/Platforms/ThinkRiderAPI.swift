// 待真机验证
// ThinkRiderAPI.swift — 智骑 ThinkRider（安卓 9.7.5 ThinkRiderApi.kt 移植）
// 登录 POST test.powerfun.com/NoAuth/v1/Login?Phone=&Pwd= → data.Token(JWT)/Id/NickName
// 列表 GET /MapRecord/v1/GetList?pageIndex=&pageSize=&keyword=&type=routes（训练记录，官网同款）
// 下载 GET newdev2.powerfun.com/mapRecord/GetFitFile?id={Id}（官网导出按钮同款）
// 上传 PreImport 预检 → Import4Web 导入（multipart file+title+remark）；
// 上传前 file_id.type 改写 enum(1B)=4（安卓实测铁律，u32 宽度智骑读不出）。
// 来源拉训练记录（实际骑的），不是「我的路线/我的上传」——拉路线等于把上传的又下载回来。
import Foundation

struct ThinkRiderAPI: PlatformAPI {
    let source: DataSource = .thinkRider
    private static let apiBase = "https://test.powerfun.com"
    private static let fileBase = "https://file.thinkrider.com"
    private static let ua = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"

    func isLoggedIn() async -> Bool { LoginStore.isLoggedIn(source) }
    func logout() { LoginStore.clearToken(for: source); LoginStore.clearCredentials(for: source) }

    func login(username: String, password: String) async throws {
        let enc = CharacterSet(charactersIn: "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-._~")
        let u = username.addingPercentEncoding(withAllowedCharacters: enc) ?? username
        let p = password.addingPercentEncoding(withAllowedCharacters: enc) ?? password
        let url = URL(string: "\(Self.apiBase)/NoAuth/v1/Login?Phone=\(u)&Pwd=\(p)")!
        let (data, http) = try await request(url: url, method: "POST", body: Data())
        guard http.statusCode == 200,
              let json = jsonObject(data), let d = json["data"] as? [String: Any],
              let token = d["Token"] as? String, !token.isEmpty else {
            throw PlatformError.authFailed("智骑登录失败：手机号或密码错误")
        }
        LoginStore.saveToken(token, for: source)
        LoginStore.saveCredentials(username: username, password: password, for: source)
    }

    func fetchActivities(limit: Int, skip: Int) async throws -> [ActivityRecord] {
        let token = try requireToken()
        let pageSize = max(limit, 1)
        let page = skip / pageSize
        let url = URL(string: "\(Self.apiBase)/MapRecord/v1/GetList?pageIndex=\(page)&pageSize=\(pageSize)&keyword=&type=routes")!
        let (data, http) = try await request(url: url, headers: auth(token))
        guard http.statusCode == 200 else { throw PlatformError.network("智骑训练记录列表 HTTP \(http.statusCode)") }
        guard let json = jsonObject(data) else { throw PlatformError.parse("智骑训练记录列表解析失败") }
        let arr = (json["data"] as? [[String: Any]])
            ?? ((json["data"] as? [String: Any])?["list"] as? [[String: Any]]) ?? []
        return arr.compactMap { o in
            let id = int64Field(o, "Id"); guard id > 0 else { return nil }
            let name = (o["RouteName"] as? String) ?? (o["Name"] as? String) ?? ""
            return ActivityRecord(
                id: "\(id)", source: .thinkRider,
                title: name.isEmpty ? "智骑训练\(id)" : name,
                startDate: parseIso((o["CreateTime"] as? String) ?? ""),
                distanceMeters: doubleField(o, "TotalDistance") * 1000,
                durationSeconds: Self.parseDuration(o["TrainingTime"]),
                elevationGainMeters: doubleField(o, "ElevationPath"),
                sportType: "cycling",
                remoteId: "\(id)", fileName: "thinkrider_\(id).fit")
        }
    }

    // TrainingTime 可能是秒数或 "HH:mm:ss"
    static func parseDuration(_ v: Any?) -> Double {
        if let n = v as? NSNumber { return n.doubleValue }
        guard let s = v as? String else { return 0 }
        if let d = Double(s) { return d }
        let parts = s.split(separator: ":").compactMap { Double($0) }
        guard !parts.isEmpty else { return 0 }
        return parts.reduce(0) { $0 * 60 + $1 }
    }

    func downloadActivity(_ activity: ActivityRecord) async throws -> Data {
        let token = try requireToken()
        let rid = activity.remoteId.isEmpty ? activity.id : activity.remoteId
        let url = URL(string: "https://newdev2.powerfun.com/mapRecord/GetFitFile?id=\(rid)")!
        let (data, http) = try await request(url: url, headers: auth(token))
        guard http.statusCode == 200, !data.isEmpty else {
            throw PlatformError.network("智骑训练记录下载失败（HTTP \(http.statusCode)）")
        }
        return data
    }

    func uploadActivity(data: Data, fileName: String, activity: ActivityRecord) async throws {
        let token = try requireToken()
        let adapted = Self.fixFileTypeForUpload(data)
        // 1) PreImport 预检
        let pre = try await multipart(url: URL(string: "\(Self.apiBase)/CycleComputer/PreImport")!,
                                      fields: [("file", "import.fit", adapted)], headers: auth(token))
        let preText = String(data: pre, encoding: .utf8) ?? ""
        if preText.contains("Expected FIT File Type") || preText.contains("File Type") {
            let msg = (jsonObject(pre)?["errMsg"] as? String) ?? String(preText.prefix(160))
            throw PlatformError.network("智骑上传失败：预检拒收 \(msg)")
        }
        // 2) Import4Web 导入
        let title = activity.title.isEmpty ? "骑行" : activity.title
        let imp = try await multipart(url: URL(string: "\(Self.apiBase)/CycleComputer/Import4Web")!,
                                      fields: [("file", "import.fit", adapted),
                                               ("title", nil, Data(title.utf8)),
                                               ("remark", nil, Data())], headers: auth(token))
        let json = jsonObject(imp)
        let d = json?["data"]
        let ok: Bool
        if let n = d as? NSNumber { ok = n.int64Value > 0 }
        else if let o = d as? [String: Any] { ok = o["Id"] != nil }
        else if let s = d as? String { ok = !s.isEmpty && s != "0" }
        else { ok = (json?["result"] as? Bool) == true || ((json?["errMsg"] as? String) ?? "").isEmpty }
        guard ok else {
            throw PlatformError.network("智骑上传失败：\((json?["errMsg"] as? String) ?? String((String(data: imp, encoding: .utf8) ?? "").prefix(160)))")
        }
    }

    // MARK: - file_id.type 改写（安卓 fixFileTypeForUpload 同口径）
    static func fixFileTypeForUpload(_ fit: Data) -> Data {
        var d = [UInt8](fit)
        guard d.count >= 16 else { return fit }
        let dataSize = Int(d[4]) | Int(d[5]) << 8 | Int(d[6]) << 16 | Int(d[7]) << 24
        let end = 14 + dataSize
        guard end <= d.count else { return fit }
        // 定位 file_id(global=0) 定义区间与 type 字段
        var i = 14, defStart = -1, defEnd = -1, typeOff = -1, typeSize = -1, rowSize = 0, fieldIdx = -1
        while i < end {
            let h = d[i]; guard h & 0x80 != 0 else { break }
            let start = i; i += 2
            let arch = d[i]; i += 1
            let global = arch == 0 ? Int(d[i]) | Int(d[i + 1]) << 8 : Int(d[i]) << 8 | Int(d[i + 1])
            i += 2
            let nf = Int(d[i]); i += 1
            var off = 0
            for fi in 0..<nf {
                let fn = d[i], sz = Int(d[i + 1])
                if global == 0 && fn == 0 { typeOff = off; typeSize = sz; fieldIdx = fi }
                off += sz; i += 3
            }
            if h & 0x40 != 0 { let nd = Int(d[i]); i += 1 + nd * 3; }
            if global == 0 { defStart = start; defEnd = i; rowSize = off; break }
        }
        guard defStart >= 0, typeOff >= 0, typeSize >= 1, fieldIdx >= 0 else { return fit }
        let rowStart = defEnd
        guard rowStart + rowSize <= end, d[rowStart] & 0x80 == 0 else { return fit }
        if typeSize == 1 && d[rowStart + typeOff + 1] == 4 { return fit } // 已是目标形态（+1 跳记录头）
        var newDef = Array(d[defStart..<defEnd])
        newDef[6 + fieldIdx * 3 + 1] = 1 // size=1
        newDef[6 + fieldIdx * 3 + 2] = 0 // base=enum
        var newRow: [UInt8] = [d[rowStart]]
        newRow += d[(rowStart + 1)..<(rowStart + 1 + typeOff)]
        newRow.append(4)
        newRow += d[(rowStart + 1 + typeOff + typeSize)..<(rowStart + 1 + rowSize)]
        var out: [UInt8] = []
        out += d[0..<defStart]; out += newDef; out += newRow
        out += d[(rowStart + 1 + rowSize)..<end]
        out += [0, 0] // 文件 CRC 占位
        let newSize = out.count - 14 - 2
        out[4] = UInt8(newSize & 0xFF); out[5] = UInt8((newSize >> 8) & 0xFF)
        out[6] = UInt8((newSize >> 16) & 0xFF); out[7] = UInt8((newSize >> 24) & 0xFF)
        let hcrc = crc16(out, 0, 12)
        out[11] = UInt8(hcrc & 0xFF); out[12] = UInt8((hcrc >> 8) & 0xFF)
        let fcrc = crc16(out, 0, 14 + newSize)
        out[14 + newSize] = UInt8(fcrc & 0xFF); out[15 + newSize] = UInt8((fcrc >> 8) & 0xFF)
        return Data(out)
    }
    private static func crc16(_ d: [UInt8], _ from: Int, _ to: Int) -> Int {
        var crc = 0
        for i in from..<to {
            var b = Int(d[i])
            for _ in 0..<8 {
                let bit = (b ^ crc) & 1; crc >>= 1
                if bit != 0 { crc ^= 0xA001 }
                b >>= 8
            }
        }
        return crc & 0xFFFF
    }

    // MARK: - 工具
    private func requireToken() throws -> String {
        if let t = LoginStore.token(for: source), !t.isEmpty { return t }
        throw PlatformError.notLoggedIn
    }
    private func auth(_ token: String) -> [String: String] {
        ["User-Agent": Self.ua, "Authorization": "Bearer \(token)"]
    }
    private func request(url: URL, method: String = "GET", headers: [String: String] = [:],
                         body: Data? = nil) async throws -> (Data, HTTPURLResponse) {
        var req = URLRequest(url: url); req.httpMethod = method; req.timeoutInterval = 120
        req.setValue(Self.ua, forHTTPHeaderField: "User-Agent")
        for (k, v) in headers { req.setValue(v, forHTTPHeaderField: k) }
        req.httpBody = body
        do { return try await HTTPClient.shared.requestRaw(req) }
        catch let e as PlatformError { throw e }
        catch { throw PlatformError.network(error.localizedDescription) }
    }
    private func multipart(url: URL, fields: [(String, String?, Data)],
                           headers: [String: String]) async throws -> Data {
        let boundary = "Boundary-\(UUID().uuidString)"
        var body = Data()
        for (name, fileName, value) in fields {
            body.append("--\(boundary)\r\n".data(using: .utf8)!)
            if let fileName {
                body.append("Content-Disposition: form-data; name=\"\(name)\"; filename=\"\(fileName)\"\r\n".data(using: .utf8)!)
                body.append("Content-Type: application/octet-stream\r\n\r\n".data(using: .utf8)!)
            } else {
                body.append("Content-Disposition: form-data; name=\"\(name)\"\r\n\r\n".data(using: .utf8)!)
            }
            body.append(value); body.append("\r\n".data(using: .utf8)!)
        }
        body.append("--\(boundary)--\r\n".data(using: .utf8)!)
        var h = headers; h["Content-Type"] = "multipart/form-data; boundary=\(boundary)"
        let (data, http) = try await request(url: url, method: "POST", headers: h, body: body)
        guard http.statusCode == 200 else { throw PlatformError.network("智骑上传失败（HTTP \(http.statusCode)）") }
        return data
    }
    private func parseIso(_ s: String) -> Date {
        let f = DateFormatter(); f.locale = Locale(identifier: "en_US_POSIX")
        f.timeZone = TimeZone(identifier: "UTC")
        for fmt in ["yyyy-MM-dd'T'HH:mm:ss.SSS'Z'", "yyyy-MM-dd'T'HH:mm:ss'Z'", "yyyy-MM-dd'T'HH:mm:ss", "yyyy-MM-dd HH:mm:ss"] {
            f.dateFormat = fmt; if let d = f.date(from: s) { return d }
        }
        return Date(timeIntervalSince1970: 0)
    }
}

private func jsonObject(_ data: Data) -> [String: Any]? {
    (try? JSONSerialization.jsonObject(with: data)) as? [String: Any]
}
private func doubleField(_ dict: [String: Any], _ key: String) -> Double {
    if let n = dict[key] as? NSNumber { return n.doubleValue }
    if let s = dict[key] as? String, let v = Double(s) { return v }
    return 0
}
private func int64Field(_ dict: [String: Any], _ key: String) -> Int64 {
    if let n = dict[key] as? NSNumber { return n.int64Value }
    if let s = dict[key] as? String, let v = Int64(s) { return v }
    return 0
}
