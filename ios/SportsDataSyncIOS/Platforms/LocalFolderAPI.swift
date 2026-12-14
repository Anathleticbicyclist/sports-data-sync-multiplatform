// 待真机验证
// 本地文件夹 — 用户选的文件夹当平台，双向：列 .fit/.gpx 下载、把文件写回文件夹上传。
//
// 登录态 = security-scoped bookmark：Views 组用文件选择器（.fileImporter /
// UIDocumentPickerViewController，选目录）拿到 URL 后调 LocalFolderAPI.saveFolder(url:)，
// bookmark 存 UserDefaults（key local_folder_bookmark）。之后每次读写先解析 bookmark、
// startAccessingSecurityScopedResource，用完 stop。bookmark 失效（文件夹被移走/删掉）
// 时 isLoggedIn 为 false，用户重新选一次即可。
// login(username:password:) 不适用，抛 unsupported 提示选文件夹；
// DataSource.localFolder 的 loginMethod 是 .account 占位，登录页须特判。

import Foundation

struct LocalFolderAPI: PlatformAPI {
    let source: DataSource = .localFolder

    static let bookmarkKey = "local_folder_bookmark"
    private static let folderNameKey = "local_folder_name"

    // MARK: 文件夹选择（Views 调用）

    /// 保存用户选的文件夹：生成 bookmark 存 UserDefaults，并记文件夹名供界面显示。
    /// 调用方须在选择器回调里、URL 还带访问权时调本方法。返回是否保存成功
    /// （Views 组调用处不接 throws，故不抛错；失败时 isLoggedIn 仍为 false，
    /// 界面按未选文件夹显示，用户重选即可）。
    @discardableResult
    static func saveFolder(url: URL) -> Bool {
        let accessing = url.startAccessingSecurityScopedResource()
        defer { if accessing { url.stopAccessingSecurityScopedResource() } }
        // iOS 上文件选择器给的 URL 用普通 bookmark 即可持久化访问权，
        // 解析后配合 startAccessingSecurityScopedResource 使用。
        guard let bookmark = try? url.bookmarkData() else { return false }
        UserDefaults.standard.set(bookmark, forKey: bookmarkKey)
        UserDefaults.standard.set(url.lastPathComponent, forKey: folderNameKey)
        return true
    }

    /// 已选文件夹名（界面显示用），没选过返回 nil。
    static var folderName: String? {
        UserDefaults.standard.string(forKey: folderNameKey)
    }

    /// 解析 bookmark 拿文件夹 URL。bookmark 过期但还能解析时顺手重存一份；
    /// 解析不了返回 nil（文件夹被移走/删掉，用户需重选）。
    /// 返回的 URL 用前须 startAccessingSecurityScopedResource、用后 stop，
    /// 本文件内部读写都已配对处理；外部调用方自己配对。
    static func currentFolderURL() -> URL? {
        guard let bookmark = UserDefaults.standard.data(forKey: bookmarkKey) else { return nil }
        var stale = false
        guard let url = try? URL(
            resolvingBookmarkData: bookmark, options: [],
            relativeTo: nil, bookmarkDataIsStale: &stale)
        else { return nil }
        if stale {
            let accessing = url.startAccessingSecurityScopedResource()
            if let fresh = try? url.bookmarkData() {
                UserDefaults.standard.set(fresh, forKey: bookmarkKey)
            }
            if accessing { url.stopAccessingSecurityScopedResource() }
        }
        return url
    }

    /// 清除已选文件夹（退出登录）。
    static func clearFolder() {
        UserDefaults.standard.removeObject(forKey: bookmarkKey)
        UserDefaults.standard.removeObject(forKey: folderNameKey)
    }

    /// 在已选文件夹上执行一段读写，自动配对 security-scoped 访问权。
    private func withFolder<T>(_ body: (URL) throws -> T) throws -> T {
        guard let folder = Self.currentFolderURL() else {
            throw PlatformError.unsupported("还没选本地文件夹，请先在登录页选择一个文件夹")
        }
        let accessing = folder.startAccessingSecurityScopedResource()
        defer { if accessing { folder.stopAccessingSecurityScopedResource() } }
        return try body(folder)
    }

    // MARK: 登录

    /// bookmark 在且能解析才算已登录（不发网络请求，协议口径）。
    func isLoggedIn() async -> Bool {
        Self.currentFolderURL() != nil
    }

    /// 本地文件夹不用账号密码，选文件夹才是登录。
    func login(username: String, password: String) async throws {
        throw PlatformError.unsupported("本地文件夹不用登录，请点“选择文件夹”选一个文件夹")
    }

    func logout() {
        Self.clearFolder()
    }

    // MARK: 列表 / 下载 / 上传

    /// 列文件夹顶层的 .fit/.gpx（不递归子文件夹，避免把整个网盘目录扫进来），
    /// 按修改时间倒序，skip/limit 切片后只解析要返回的这几条的元数据
    /// （FIT 用 FitParser 摘要、GPX 用 GpxParser 点列；解析失败用文件名+修改时间兜底，
    /// 不因一条坏文件整表失败）。
    func fetchActivities(limit: Int, skip: Int) async throws -> [ActivityRecord] {
        try withFolder { folder in
            let urls = (try? FileManager.default.contentsOfDirectory(
                at: folder,
                includingPropertiesForKeys: [.contentModificationDateKey, .isRegularFileKey],
                options: [.skipsHiddenFiles])) ?? []
            let files = urls.filter {
                ["fit", "gpx"].contains($0.pathExtension.lowercased())
            }.sorted {
                modificationDate($0) > modificationDate($1)
            }
            let take = limit > 0 ? limit : files.count
            return files.dropFirst(max(0, skip)).prefix(take).map { record(for: $0) }
        }
    }

    /// 读文件夹里的文件原样返回（.fit/.gpx 都不转格式，引擎按目标需要处理）。
    func downloadActivity(_ activity: ActivityRecord) async throws -> Data {
        try withFolder { folder in
            let name = (activity.fileName.isEmpty ? activity.id : activity.fileName)
            let fileURL = folder.appendingPathComponent((name as NSString).lastPathComponent)
            guard let data = try? Data(contentsOf: fileURL), !data.isEmpty else {
                throw PlatformError.network("本地文件夹里找不到文件「\(fileURL.lastPathComponent)」，可能已被移走")
            }
            return data
        }
    }

    /// 把文件写进文件夹（同名覆盖：同步语义就是让文件夹里有这份文件，
    /// 增量记忆已防重复同步；原子写，写一半断电不留坏文件）。
    func uploadActivity(data: Data, fileName: String, activity: ActivityRecord) async throws {
        try withFolder { folder in
            var name = (fileName as NSString).lastPathComponent
            if name.isEmpty || !name.contains(".") {
                name = "\(activity.source.rawValue)_\(activity.id).\(FitParser.isFit(data) ? "fit" : "gpx")"
            }
            let fileURL = folder.appendingPathComponent(name)
            do {
                try data.write(to: fileURL, options: .atomic)
            } catch {
                throw PlatformError.network("写入本地文件夹失败：\(error.localizedDescription)")
            }
        }
    }

    // MARK: 元数据

    private func modificationDate(_ url: URL) -> Date {
        (try? url.resourceValues(forKeys: [.contentModificationDateKey]))?
            .contentModificationDate ?? .distantPast
    }

    private func record(for fileURL: URL) -> ActivityRecord {
        let fileName = fileURL.lastPathComponent
        let title = fileURL.deletingPathExtension().lastPathComponent
        let mtime = modificationDate(fileURL)
        if let data = try? Data(contentsOf: fileURL), !data.isEmpty {
            if FitParser.isFit(data), let parsed = try? FitParser.parse(data) {
                var record = parsed.toActivityRecord(
                    id: fileName, source: .localFolder, title: title, fileName: fileName)
                record.remoteId = fileName
                if parsed.summary.startTimestamp <= 0 { record.startDate = mtime }
                return record
            }
            if let parsed = try? GpxParser.parse(data), !parsed.points.isEmpty {
                let points = parsed.points
                let times = points.map(\.timestamp).filter { $0 > 0 }
                let elevation = GeoUtils.elevationGainLoss(points: points)
                return ActivityRecord(
                    id: fileName, source: .localFolder,
                    title: parsed.name ?? title,
                    startDate: times.first.map { Date(timeIntervalSince1970: $0) } ?? mtime,
                    distanceMeters: GeoUtils.totalDistanceMeters(points: points),
                    durationSeconds: (times.last ?? 0) > (times.first ?? 0)
                        ? (times.last ?? 0) - (times.first ?? 0) : 0,
                    elevationGainMeters: elevation.ascent,
                    sportType: "cycling", remoteId: fileName, fileName: fileName)
            }
        }
        return ActivityRecord(
            id: fileName, source: .localFolder, title: title, startDate: mtime,
            distanceMeters: 0, durationSeconds: 0, elevationGainMeters: 0,
            sportType: "cycling", remoteId: fileName, fileName: fileName)
    }
}
