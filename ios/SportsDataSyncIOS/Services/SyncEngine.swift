// 待真机验证（9.8.5：自愈/并行/计时）
// 同步引擎：下载 → 保存本地 → 上传到多目标。对应安卓 SyncCoordinator + UploadEngine + MainActivity.startSync/runTask。
//
// 共享类型以骨架组 Core/Models.swift 为准（本文件不重定义，只用它）：
// DataSource（23 个 case，rawValue 做键；displayName、supportsDownload、supportsUpload、
// isSemiAutoUpload、loginMethod 都在 Models.swift 里）、ActivityRecord（距离米、时长秒、
// startDate: Date、elevationGainMeters、sportType、remoteId、fileName）、SyncTask
// （id: UUID、name、source 单选、targets 多选、syncCount、skipCount、enabled、lastRun）、
// PlatformError、PlatformAPI（isLoggedIn / login / fetchActivities(limit:skip:) /
// downloadActivity / uploadActivity(data:fileName:activity:)）。
// 注意：Models.swift 的 SyncTask 没有 incremental / coordinateConvert / autoSync 字段，
// 这三个任务级开关由本引擎自己用 TaskOptions（按任务 id 存 UserDefaults）补，不改共享类型。
// 平台实现由平台组在 Platforms/*.swift 提供；PlatformRegistry 按 DataSource 取实例，
// 21 个平台全部已接线（Strava、Wahoo、MyWhoosh、Zwift、松拓、百锐腾、CyCity 均为已落盘文件）。
// 不要用安卓 WorkManager：iOS 后台同步见 Services/BackgroundSync.swift。

import Combine
import Compression
import Foundation

// MARK: - 平台注册表（21 个平台全部已接线；实例无状态，登录态在钥匙串里）

/// 坐标转换开关：下载的轨迹是 GCJ-02 时按此开关决定转不转 WGS-84。
/// 遵从它的平台：迈金、咕咚、Zepp（Keep 无开关，始终转换，不接这个协议）。
/// 引擎在下载前按任务开关设置该属性；平台内部只读这一个属性，绝不重复转换。
protocol CoordinateConvertible: PlatformAPI {
    var coordinateConvertEnabled: Bool { get set }
}

enum PlatformRegistry {
    /// 按平台取实现。实例是无状态 struct，每次取新的即可；登录态存在钥匙串里，不在实例里。
    static func platform(for source: DataSource) -> (any PlatformAPI)? {
        switch source {
        case .igpsport: return IgpsportAPI()
        case .igpsportIntl: return IgpsportIntlAPI()
        case .xingzhe: return XingzheAPI()
        case .magene: return MageneAPI()
        case .blackbird: return BlackbirdAPI()
        case .giant: return GiantAPI()
        case .outbase: return OutbaseAPI()
        case .intervalsIcu: return IntervalsIcuAPI()
        case .garminIntl: return GarminIntlAPI()
        case .garminCN: return GarminCNAPI()
        case .corosCN: return CorosCNAPI()
        case .corosIntl: return CorosIntlAPI()
        case .codoon: return CodoonAPI()
        case .zepp: return ZeppAPI()
        case .komoot: return KomootAPI()
        case .keep: return KeepAPI()
        case .strava: return StravaAPI()
        case .wahoo: return WahooAPI()
        case .myWhoosh: return MyWhooshAPI()
        case .zwift: return ZwiftAPI()
        case .suunto: return SuuntoAPI()
        case .bryton: return BrytonAPI()
        case .cycity: return CyCityAPI()
        case .thinkRider: return ThinkRiderAPI()
        case .localFolder: return LocalFolderAPI()
        case .twoBulu: return TwoBuluAPI()
        }
    }
}

// MARK: - 任务级开关（Models.swift 的 SyncTask 没有这三个字段，引擎自己补）

struct TaskOptions: Codable {
    /// 增量：跳过已同步过的（来源活动 + 目标）组合。默认开。
    var incremental: Bool = true
    /// 强制重传：忽略已同步记忆（对标安卓 SyncTask.force）。默认关。
    var force: Bool = false
    /// 迈金坐标转换（GCJ-02 → WGS-84）。默认关，与安卓一致。
    /// 安卓 PrefsManager.isGcj02Convert 默认 false（PrefsManager.kt:516），
    /// MainActivity:1266 只在开关开时才转。
    var coordinateConvert: Bool = false
    /// 咕咚坐标转换（GCJ-02 → WGS-84）。默认关，与安卓一致。
    /// 安卓 PrefsManager.isCodoonGcjConvertEnabled 默认 false（PrefsManager.kt:260），
    /// CodoonApi.gcjConvertEnabled 默认 false（CodoonApi.kt:65），下载时只在开关开时转（:337）。
    var codoonCoordinateConvert: Bool = false
    /// Zepp 坐标转换（GCJ-02 → WGS-84）。默认关，与安卓一致。
    /// 安卓 PrefsManager.isZeppGcjConvertEnabled 默认 false（PrefsManager.kt:272），
    /// ZeppApi.gcjConvertEnabled 默认 false（ZeppApi.kt:73），下载时只在开关开时转（:402）。
    var zeppCoordinateConvert: Bool = false
    /// 自动同步（后台跑本任务）。默认关。
    var autoSync: Bool = false
    /// 多来源：非空时逐个来源跑（目标排除来源自身）；空 = 只用 task.source（旧任务兼容）。
    var sources: [DataSource] = []
    /// 只推课表：不跑活动同步，只调 WorkoutSync（Intervals.icu 课表 → 智骑/迈金）。
    var workoutOnly: Bool = false
    /// 课表目标。workoutOnly 时为空则用 task.targets 与课表目标的交集；
    /// 非 workoutOnly 时非空且来源含 Intervals.icu 才附带推课表。
    var workoutTargets: [DataSource] = []
    /// 课表历史天数（往前推多少天的课表）。默认 0。
    var workoutHistoryDays: Int = 0
    /// 课表未来天数（往后推多少天的课表）。默认 7。
    var workoutFutureDays: Int = 7
    /// iGPSPORT 手动时区偏移：只看符号，负 = 减 8 小时、0 = 不移、正 = 加 8 小时
    /// （Views 组存 -8/0/8，引擎按符号归一，-1/0/1 同样可用）。手动优先：开时只移
    /// activity.local_timestamp（FIT）或 GPX 时间，不叠加行者 GPX 自动补偿。默认 0 关。
    var igpTimezoneShift: Int = 0
    /// 佳明设备伪装：上传佳明目标前把 FIT 改成佳明设备（FitDeviceFaker）。默认关。
    /// 体验码门禁在 Views 组做，引擎只按开关执行。
    var garminFake: Bool = false
    /// 佳明健康同步：来源与目标各含佳明（不同区）时逐日搬 wellness FIT。默认关。
    var garminWellness: Bool = false
    /// 佳明健康同步天数（从今天往前）。默认 7。
    var garminWellnessDays: Int = 7
    /// 迈金七牛直链坐标转换（安卓 isGcj02Qiniu）：只转 durl 分支，默认关。
    var qiniuCoordinateConvert: Bool = false

    init() {}
    init(from decoder: Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        incremental = try c.decodeIfPresent(Bool.self, forKey: .incremental) ?? true
        force = try c.decodeIfPresent(Bool.self, forKey: .force) ?? false
        coordinateConvert = try c.decodeIfPresent(Bool.self, forKey: .coordinateConvert) ?? false
        codoonCoordinateConvert = try c.decodeIfPresent(Bool.self, forKey: .codoonCoordinateConvert) ?? false
        zeppCoordinateConvert = try c.decodeIfPresent(Bool.self, forKey: .zeppCoordinateConvert) ?? false
        autoSync = try c.decodeIfPresent(Bool.self, forKey: .autoSync) ?? false
        // 以下为后加字段，旧数据没有这些键，decodeIfPresent 兜底默认值。
        sources = try c.decodeIfPresent([DataSource].self, forKey: .sources) ?? []
        workoutOnly = try c.decodeIfPresent(Bool.self, forKey: .workoutOnly) ?? false
        workoutTargets = try c.decodeIfPresent([DataSource].self, forKey: .workoutTargets) ?? []
        workoutHistoryDays = try c.decodeIfPresent(Int.self, forKey: .workoutHistoryDays) ?? 0
        workoutFutureDays = try c.decodeIfPresent(Int.self, forKey: .workoutFutureDays) ?? 7
        igpTimezoneShift = try c.decodeIfPresent(Int.self, forKey: .igpTimezoneShift) ?? 0
        garminFake = try c.decodeIfPresent(Bool.self, forKey: .garminFake) ?? false
        garminWellness = try c.decodeIfPresent(Bool.self, forKey: .garminWellness) ?? false
        garminWellnessDays = try c.decodeIfPresent(Int.self, forKey: .garminWellnessDays) ?? 7
        qiniuCoordinateConvert = try c.decodeIfPresent(Bool.self, forKey: .qiniuCoordinateConvert) ?? false
    }
}

// MARK: - 运行日志

enum SyncLogLevel: String, Codable {
    case info, success, skip, fail
}

struct SyncLogEntry: Identifiable, Codable {
    let id: UUID
    let time: Date
    let level: SyncLogLevel
    let message: String

    init(level: SyncLogLevel, message: String) {
        self.id = UUID()
        self.time = Date()
        self.level = level
        self.message = message
    }
}

// MARK: - 本地已下载活动（对应安卓 ActivityCache.Entry）

struct DownloadedActivity: Identifiable, Codable {
    let id: String
    /// 平台 rawValue（DataSource 没有 shortName，用 rawValue 做键）。
    let platformRawValue: String
    let title: String
    let sportType: String
    let startTimeMs: Int64
    let distanceKm: Double
    let durationSec: Int
    let fileName: String
    var elevationGainM: Double?
    var avgSpeedKmh: Double?

    var startDate: Date { Date(timeIntervalSince1970: TimeInterval(startTimeMs) / 1000) }
    var platformDisplayName: String {
        DataSource(rawValue: platformRawValue)?.displayName ?? platformRawValue
    }
}

// MARK: - 平台上下传统计（登录页卡片用）

struct PlatformStats: Codable {
    var downloaded: Int = 0
    var uploaded: Int = 0
}

// MARK: - 任务上次运行结果（不改 SyncTask 本身，引擎自己记）

struct TaskLastRun: Codable {
    var time: Date?
    var ok: Int = 0
    var skip: Int = 0
    var fail: Int = 0
    var detail: String = ""
}

// MARK: - 同步引擎

/// 同步引擎：一次同步 = 从来源拉取活动列表 → 逐条下载文件存本地 → 逐个上传到多目标。
/// 增量记忆：已同步过的（来源活动 + 目标）组合跳过，不重复上传；失败重试一次。
/// Keep 目标是半自动导入（DataSource.isSemiAutoUpload）：不直接上传，导出文件后请用户
/// 在 Keep App 内手动导入。
final class SyncEngine: ObservableObject {

    // MARK: 注入
    /// 按平台取实现，默认走 PlatformRegistry；测试时可注入假实现。
    private let platformProvider: (DataSource) -> (any PlatformAPI)?

    init(platformProvider: @escaping (DataSource) -> (any PlatformAPI)? = PlatformRegistry.platform) {
        self.platformProvider = platformProvider
        loadPersistedState()
    }

    // MARK: 发布状态
    @Published private(set) var tasks: [SyncTask] = []
    @Published private(set) var logs: [SyncLogEntry] = []
    @Published private(set) var isRunning = false
    @Published private(set) var runningTaskName: String?
    @Published private(set) var progressText = ""
    @Published private(set) var downloadedActivities: [DownloadedActivity] = []
    @Published private(set) var statsByPlatform: [String: PlatformStats] = [:]
    @Published private(set) var lastRuns: [UUID: TaskLastRun] = [:]
    @Published private(set) var totalOk = 0
    @Published private(set) var totalSkip = 0
    @Published private(set) var totalFail = 0
    /// Keep 半自动导出待分享的 FIT 文件：引擎生成后追加到这里，SyncView 接这个数组弹分享；
    /// 分享完调 consumeKeepExport(_:) 去掉并记已同步。没分享前不算同步成功。
    @Published var keepExportURLs: [URL] = []

    /// 每份待分享 Keep 文件对应的增量记忆键（"来源_活动id->keep"）：导出时与 URL 一起记，
    /// 分享确认后 consumeKeepExport 按这个键记已同步，下次增量不再重复导出同一条。
    /// "已分享"是用户自述，引擎无法核实文件是否真的进了 Keep App，按"用户确认即记"的口径做。
    private var keepExportSyncKeys: [URL: String] = [:]

    /// 分享完成（或用户取消分享后点了"已分享"）后：把该文件从待分享列表里去掉，
    /// 并按导出时记的键把这条活动记为"已同步到 Keep"，下次增量同步不再重复导出。
    func consumeKeepExport(_ url: URL) {
        keepExportURLs.removeAll { $0 == url }
        if let key = keepExportSyncKeys.removeValue(forKey: url) {
            var keys = syncedKeys
            keys.insert(key)
            syncedKeys = keys
        }
    }

    private var runTask: Task<Void, Never>?
    private var stopped = false

    // MARK: 持久化键
    private static let syncedKeysKey = "synced_keys_v1"
    private static let statsKey = "sync_stats_by_platform_v1"
    private static let lastRunsKey = "sync_last_runs_v1"
    private static let taskOptionsKey = "sync_task_options_v1"
    private static let indexFileName = "activities-index.json"

    /// 任务级开关（按任务 id 存）。Models.swift 的 SyncTask 没有这些字段，这里补。
    private var taskOptions: [String: TaskOptions] = [:]

    func options(for task: SyncTask) -> TaskOptions {
        taskOptions[task.id.uuidString] ?? TaskOptions()
    }

    func setOptions(_ options: TaskOptions, for task: SyncTask) {
        taskOptions[task.id.uuidString] = options
        saveTaskOptions()
    }

    func isAutoSync(_ task: SyncTask) -> Bool {
        task.enabled && options(for: task).autoSync
    }

    /// 已同步记忆：键 = "来源rawValue_活动id->目标rawValue"，存在即跳过。
    private var syncedKeys: Set<String> {
        get { Set(UserDefaults.standard.stringArray(forKey: Self.syncedKeysKey) ?? []) }
        set { UserDefaults.standard.set(Array(newValue), forKey: Self.syncedKeysKey) }
    }

    // MARK: 日志
    func log(_ message: String, level: SyncLogLevel = .info) {
        let entry = SyncLogEntry(level: level, message: message)
        logs.append(entry)
        if logs.count > 200 { logs.removeFirst(logs.count - 200) }
    }

    func clearLogs() { logs.removeAll() }

    // MARK: 任务管理（任务列表本身用骨架组 TaskStore 存，避免两处存两份）
    func addTask(_ task: SyncTask, options: TaskOptions = TaskOptions()) {
        TaskStore.add(task)
        taskOptions[task.id.uuidString] = options
        saveTaskOptions()
        tasks = TaskStore.tasks
        log("已新建任务「\(task.name)」")
    }

    func updateTask(_ task: SyncTask) {
        TaskStore.update(task)
        tasks = TaskStore.tasks
    }

    func deleteTask(_ task: SyncTask) {
        TaskStore.remove(task)
        taskOptions.removeValue(forKey: task.id.uuidString)
        saveTaskOptions()
        tasks = TaskStore.tasks
        log("已删除任务「\(task.name)」")
    }

    /// 复制任务：新 id、新名字“原名 副本”，其他配置与开关照搬。
    func duplicateTask(_ task: SyncTask) -> SyncTask {
        var copy = task
        copy.id = UUID()
        copy.name = task.name + " 副本"
        copy.lastRun = nil
        let opts = options(for: task)
        TaskStore.add(copy)
        taskOptions[copy.id.uuidString] = opts
        saveTaskOptions()
        tasks = TaskStore.tasks
        log("已复制任务「\(task.name)」")
        return copy
    }

    /// 测试任务：只检查来源登录态并拉 1 条，不下载不上传。
    func testTask(_ task: SyncTask) async -> String {
        guard let platform = platformProvider(task.source) else {
            return "\(task.source.displayName) 待接入，无法测试"
        }
        do {
            guard await platform.isLoggedIn() else {
                return "请先登录\(task.source.displayName)"
            }
            let list = try await platform.fetchActivities(limit: 1, skip: 0)
            return list.isEmpty
                ? "\(task.source.displayName) 已登录，但最近没有活动"
                : "测试通过：\(task.source.displayName) 最近有活动「\(list[0].title)」"
        } catch {
            return "测试失败：\(error.localizedDescription)"
        }
    }

    // MARK: 开始 / 停止
    /// 开始同步一个任务。调用方负责体验码门禁（一对多目标才验，一对一不验，见 TrialLicense）。
    func run(task: SyncTask) {
        guard !isRunning else { log("已有同步在运行", level: .fail); return }
        stopped = false
        isRunning = true
        runningTaskName = task.name
        runTask = Task { await self.execute(task: task) }
    }

    /// 一对一快速同步（不建任务）：来源单选、目标多选，数量与跳过数由调用方传入。
    /// 只建一个临时 SyncTask 跑 execute，不调 addTask、不进任务列表。
    func runQuick(source: DataSource, targets: [DataSource], count: Int, skip: Int,
                  coordinateConvert: Bool, codoonCoordinateConvert: Bool = false,
                  zeppCoordinateConvert: Bool = false, force: Bool = false) {
        let task = SyncTask(
            name: "\(source.displayName)→\(targets.map(\.displayName).joined(separator: "、"))",
            source: source, targets: targets,
            syncCount: count, skipCount: skip, enabled: true)
        var opts = TaskOptions()
        opts.coordinateConvert = coordinateConvert
        opts.codoonCoordinateConvert = codoonCoordinateConvert
        opts.zeppCoordinateConvert = zeppCoordinateConvert
        opts.force = force
        // 临时任务的开关只放内存，不写持久化 taskOptions：以前每次快速同步都
        // saveTaskOptions()，临时 UUID 的记录越积越多；跑完由 execute 的 defer 清掉。
        taskOptions[task.id.uuidString] = opts
        run(task: task)
    }

    func stop() {
        stopped = true
        runTask?.cancel()
        isRunning = false
        runningTaskName = nil
        progressText = ""
        log("已停止同步", level: .skip)
    }

    /// 同步页“开始同步”：按列表顺序逐个运行已启用任务。调用方负责体验码门禁。
    func runAllTasks() {
        guard !isRunning else { log("已有同步在运行", level: .fail); return }
        let enabledTasks = tasks.filter(\.enabled)
        guard !enabledTasks.isEmpty else {
            log("还没有可运行的同步任务，请先在设置页保存任务", level: .fail)
            return
        }
        stopped = false
        isRunning = true
        runTask = Task {
            for task in enabledTasks {
                if stopped || Task.isCancelled { break }
                await MainActor.run { self.runningTaskName = task.name }
                await self.execute(task: task, managesRunningState: false)
            }
            await MainActor.run {
                self.isRunning = false
                self.runningTaskName = nil
                self.progressText = ""
            }
        }
    }

    /// 清掉增量同步记忆：下次同步不再跳过已同步过的活动。
    func clearSyncedMemory() {
        syncedKeys = []
        log("已清空同步记忆，下次同步将重新检查全部活动", level: .skip)
    }

    /// 上传文件名兜底：迈金、黑鸟、iGPSPORT、行者等列表接口不给文件名，
    /// 记录里 fileName 为空时绝不能把空文件名发给目标平台（Outbase 会判定没收到 file）。
    /// 优先用本地已保存文件的正常文件名，其次按来源和活动 id 生成。
    private func normalizedUploadFileName(record: ActivityRecord, data: Data, savedURL: URL?) -> String {
        let ext = fileExtension(for: data)
        let rawName = record.fileName.trimmingCharacters(in: .whitespacesAndNewlines)
        let baseName = (rawName as NSString).lastPathComponent
        if !baseName.isEmpty, baseName.contains(".") {
            return baseName
        }
        if let savedURL {
            return savedURL.lastPathComponent
        }
        if !baseName.isEmpty {
            return "\(baseName).\(ext)"
        }
        return "\(record.source.rawValue)_\(record.id).\(ext)"
    }

    // MARK: GPX 时区适配

    /// 行者 GPX 上传到 iGPSPORT 前的时区补偿（对照安卓 UploadEngine.kt:113-124 两步法）：
    /// 行者 GPX 下载时已归一化为 UTC（GpxParser.fixXingzheGpx 减 8 小时）；但 iGPSPORT
    /// 按北京时间显示 GPX 时间（安卓实测：B 类国产直传 GPX 平台 UTC+8），上传前要加 8 小时回去。
    /// 只针对行者来源的 GPX、目标为 iGPSPORT 国内/国际（国际与国内共用同一后端域名，同一套解析）；
    /// FIT 不受影响（FIT 时间戳是标准 UTC）；迈金不用补偿（上传前 GPX 已转 FIT）。
    /// 注意：只在主同步循环用（数据是刚下载的、已归一化）；记录中心“重新上传”不用——
    /// 本地存的文件可能是修正前下载的（仍是北京时间标 Z），加 8 会错上加错，保持原样。
    private func adaptGpxForTarget(_ data: Data, source: DataSource, target: DataSource) -> Data {
        guard source == .xingzhe, (target == .igpsport || target == .igpsportIntl),
              !FitParser.isFit(data) else { return data }
        return GpxParser.fixGpxTime(data, offsetHours: -8)
    }

    // MARK: 执行

    /// 能收课表的目标（与 WorkoutSync.supportedTargets 一致）：
    /// iGPSPORT 国内/国际、百锐腾、迈金、智骑。
    private static let workoutCapableTargets: [DataSource] = [
        .igpsport, .igpsportIntl, .bryton, .magene, .thinkRider,
    ]

    /// 课表目标：workoutTargets 非空用它；为空用 task.targets 与课表目标的交集。
    private func resolvedWorkoutTargets(task: SyncTask, opts: TaskOptions) -> [DataSource] {
        if !opts.workoutTargets.isEmpty { return opts.workoutTargets }
        return task.targets.filter { Self.workoutCapableTargets.contains($0) }
    }

    /// 推一次课表（WorkoutSync 由课表组实现，引擎按约定接口调用并汇总结果）。
    @discardableResult
    private func runWorkoutSync(task: SyncTask, opts: TaskOptions,
                                targets: [DataSource]) async -> WorkoutSyncResult {
        log("📋 开始推送课表 → \(targets.map(\.displayName).joined(separator: "、"))（历史 \(opts.workoutHistoryDays) 天，未来 \(opts.workoutFutureDays) 天）")
        let result = await WorkoutSync.sync(
            targets: targets,
            historyDays: opts.workoutHistoryDays,
            futureDays: opts.workoutFutureDays,
            force: opts.force,
            log: { [weak self] message in self?.log(message) })
        log("📋 课表推送结束：共 \(result.listed) 节，上传 \(result.uploaded) · 跳过 \(result.skipped) · 失败 \(result.failed) · 无步骤 \(result.noSteps)",
            level: result.failed == 0 ? .success : .info)
        return result
    }

    /// 上传前按目标适配数据：
    /// - 目标 iGPSPORT（国内/国际）且手动时区偏移开（igpTimezoneShift != 0）：
    ///   FIT 只移 activity.local_timestamp ±28800（FitUtcShift），GPX 用
    ///   fixGpxTime 反向参数移 ±8 小时。手动优先，不叠加行者 GPX 自动补偿。
    /// - 手动关时走原自动补偿（行者 GPX → iGPSPORT 加 8 小时，adaptGpxForTarget）。
    /// - 目标佳明且 garminFake 开：FIT 先伪装成佳明设备（骑行 Edge 830，
    ///   跑步/徒步 Forerunner 945）；GPX 不伪装（佳明上传 GPX 时无设备字段可改）。
    private func adaptUploadData(_ data: Data, source: DataSource, target: DataSource,
                                 record: ActivityRecord, opts: TaskOptions) -> Data {
        var result = data
        if (target == .igpsport || target == .igpsportIntl), opts.igpTimezoneShift != 0 {
            let shift = opts.igpTimezoneShift > 0 ? 1 : -1
            result = FitParser.isFit(data)
                ? FitUtcShift.shift(data, bySeconds: shift * FitUtcShift.shift8h)
                : GpxParser.fixGpxTime(data, offsetHours: -shift * 8)
        } else {
            result = adaptGpxForTarget(data, source: source, target: target)
            // 智骑→iGPSPORT：缺 local_timestamp 补写 +8h（9.8.2，与安卓同口径），
            // 手动时区开时走上面分支，不叠加。
            if source == .thinkRider, target == .igpsport || target == .igpsportIntl,
               FitParser.isFit(result) {
                result = FitLocalTimestamp.ensure(result)
            }
        }
        if (target == .garminIntl || target == .garminCN), opts.garminFake,
           FitParser.isFit(result) {
            let sport = record.sportType.lowercased()
            let isCycling = !sport.contains("run") && !sport.contains("跑")
                && !sport.contains("hik") && !sport.contains("徒步") && !sport.contains("登山")
            result = FitDeviceFaker.fake(result, isCycling: isCycling)
        }
        return result
    }

    /// 记任务上次运行结果并落盘（活动同步与只推课表共用）。
    private func recordTaskRun(task: SyncTask, ok: Int, skipped: Int, failed: Int, detail: String) async {
        await MainActor.run {
            self.totalOk += ok
            self.totalSkip += skipped
            self.totalFail += failed
            var last = self.lastRuns[task.id] ?? TaskLastRun()
            last.time = Date()
            last.ok = ok
            last.skip = skipped
            last.fail = failed
            last.detail = detail
            self.lastRuns[task.id] = last
            self.saveLastRuns()
            var updated = task
            updated.lastRun = Date()
            TaskStore.update(updated)
            self.tasks = TaskStore.tasks
        }
    }

    private func execute(task: SyncTask, managesRunningState: Bool = true) async {
        defer {
            Task { @MainActor in
                if managesRunningState {
                    self.isRunning = false
                    self.runningTaskName = nil
                    self.progressText = ""
                }
                // 临时任务（不在任务列表里的快速同步）跑完清掉它的内存开关记录，
                // 不留持久化残留；正常任务的开关不动。
                if !TaskStore.tasks.contains(where: { $0.id == task.id }) {
                    self.taskOptions.removeValue(forKey: task.id.uuidString)
                    self.saveTaskOptions()
                }
            }
        }
        let opts = options(for: task)
        // 多来源：sources 非空逐个跑（去重保序），空则只跑 task.source（旧任务）。
        var sources: [DataSource] = []
        for source in (opts.sources.isEmpty ? [task.source] : opts.sources)
        where !sources.contains(source) {
            sources.append(source)
        }
        // 只推课表：不跑活动同步，推完结束。
        if opts.workoutOnly {
            let workoutTargets = resolvedWorkoutTargets(task: task, opts: opts)
            guard !workoutTargets.isEmpty else {
                log("任务「\(task.name)」只推课表，但没有课表目标（智骑/迈金）", level: .fail)
                return
            }
            let result = await runWorkoutSync(task: task, opts: opts, targets: workoutTargets)
            await recordTaskRun(
                task: task, ok: result.uploaded, skipped: result.skipped, failed: result.failed,
                detail: "只推课表→\(workoutTargets.map(\.displayName).joined(separator: "、")) 上传 \(result.uploaded) · 跳过 \(result.skipped) · 失败 \(result.failed)")
            log("🏁 任务「\(task.name)」完成（只推课表）", level: result.failed == 0 ? .success : .info)
            return
        }
        var ok = 0, skipped = 0, failed = 0
        var ranAnySource = false
        for source in sources {
            if stopped || Task.isCancelled { break }
            let targets = task.targets.filter { $0 != source }
            guard !targets.isEmpty else {
                log("⏭️ 跳过来源 \(source.displayName)：排除自身后没有同步目标", level: .skip)
                continue
            }
            ranAnySource = true
            let result = await executeSingleSource(
                task: task, source: source, targets: targets, opts: opts)
            ok += result.0
            skipped += result.1
            failed += result.2
        }
        guard ranAnySource else {
            log("任务「\(task.name)」没有同步目标", level: .fail)
            return
        }
        // 附带推课表：来源含 Intervals.icu 且配了课表目标时，活动同步后顺带推。
        if sources.contains(.intervalsIcu), !opts.workoutTargets.isEmpty,
           !stopped, !Task.isCancelled {
            await runWorkoutSync(task: task, opts: opts, targets: opts.workoutTargets)
        }
        // 佳明健康：开关开且来源/目标含佳明时逐日搬 wellness（内部再判配对）。
        if opts.garminWellness, !stopped, !Task.isCancelled {
            await runGarminWellness(task: task, sources: sources, opts: opts)
        }
        let detail = "\(sources.map(\.displayName).joined(separator: "、"))→\(task.targets.map(\.displayName).joined(separator: "、")) 成功 \(ok) · 跳过 \(skipped) · 失败 \(failed)"
        await recordTaskRun(task: task, ok: ok, skipped: skipped, failed: failed, detail: detail)
        log("🏁 任务「\(task.name)」完成：成功 \(ok) · 跳过 \(skipped) · 失败 \(failed)",
            level: failed == 0 ? .success : .info)
    }

    /// 单个来源跑一遍：拉列表 → 逐条下载 → 逐目标上传，返回 (成功, 跳过, 失败)。
    /// 多来源任务由 execute 逐个来源调用本方法，目标已排除来源自身。
    private func executeSingleSource(task: SyncTask, source: DataSource,
                                     targets: [DataSource], opts: TaskOptions) async -> (Int, Int, Int) {
        guard var sourcePlatform = platformProvider(source) else {
            log("\(source.displayName) 待接入，无法同步", level: .fail)
            return (0, 0, 1)
        }
        // 坐标转换开关真正生效：下载前按来源和任务开关设置平台属性（只设一次，不重复转换）。
        // Keep 无开关，始终转换，不走这里。
        if var convertible = sourcePlatform as? any CoordinateConvertible {
            switch source {
            case .magene: convertible.coordinateConvertEnabled = opts.coordinateConvert
            case .codoon: convertible.coordinateConvertEnabled = opts.codoonCoordinateConvert
            case .zepp: convertible.coordinateConvertEnabled = opts.zeppCoordinateConvert
            default: break
            }
            sourcePlatform = convertible
        }
        if source == .magene, var magene = sourcePlatform as? MageneAPI {
            magene.qiniuCoordinateConvertEnabled = opts.qiniuCoordinateConvert
            sourcePlatform = magene
        }
        do {
            if await !sourcePlatform.isLoggedIn() {
                // 9.8.5 同步前自愈：token 没了但账号密码还在时，先自动重登一次
                // （佳明/Keep 不在自愈名单，绝不新增自动登录尝试）。
                _ = await healLogin(source)
            }
            guard await sourcePlatform.isLoggedIn() else {
                log("请先登录\(source.displayName)", level: .fail)
                return (0, 0, 1)
            }
            await MainActor.run {
                self.log("━━━━━━━━━━━━━━━━━━━━━━")
                self.log("🚀 开始同步：\(source.displayName) → \(targets.map(\.displayName).joined(separator: "、"))（跳过\(task.skipCount)，同步\(task.syncCount)条）")
            }
            let records: [ActivityRecord]
            do {
                records = try await sourcePlatform.fetchActivities(limit: task.syncCount, skip: task.skipCount)
            } catch let e as PlatformError where Self.isAuthError(e) {
                // 列表拉取遇登录失效：自愈重登一次再拉（带冷却，见 healLogin）。
                guard await healLogin(source) else { throw e }
                records = try await sourcePlatform.fetchActivities(limit: task.syncCount, skip: task.skipCount)
            }
            // 9.8.5 记录级并行：来源与目标都不含佳明/Keep 时最多 3 条并行；
            // 含佳明或 Keep 一律串行（佳明限流、Keep 半自动导出都要串行）。
            let serialOnly = Self.isSerialOnly(source) || targets.contains(where: Self.isSerialOnly)
            if serialOnly || records.count <= 1 {
                var ok = 0, skipped = 0, failed = 0
                for record in records {
                    if stopped || Task.isCancelled { break }
                    let r = await processRecord(record, source: source, sourcePlatform: sourcePlatform,
                                                targets: targets, opts: opts)
                    ok += r.0; skipped += r.1; failed += r.2
                }
                return (ok, skipped, failed)
            }
            var ok = 0, skipped = 0, failed = 0
            var index = 0
            while index < records.count {
                if stopped || Task.isCancelled { break }
                let chunk = Array(records[index..<min(index + 3, records.count)])
                index += chunk.count
                let results = await withTaskGroup(of: (Int, Int, Int).self) { group in
                    for record in chunk {
                        group.addTask {
                            await self.processRecord(record, source: source, sourcePlatform: sourcePlatform,
                                                     targets: targets, opts: opts)
                        }
                    }
                    var collected: [(Int, Int, Int)] = []
                    for await r in group { collected.append(r) }
                    return collected
                }
                for r in results { ok += r.0; skipped += r.1; failed += r.2 }
            }
            return (ok, skipped, failed)
        } catch {
            await MainActor.run { self.log("❌ 拉取\(source.displayName)活动列表失败：\(error.localizedDescription)", level: .fail) }
            return (0, 0, 1)
        }
    }

    // MARK: - 9.8.5 登录自愈 / 并行 / 计时

    /// 佳明、Keep 永远串行（佳明限流冷却、Keep 半自动导入）。
    private static func isSerialOnly(_ source: DataSource) -> Bool {
        source == .garminIntl || source == .garminCN || source == .keep || source == .strava
    }

    private static func isAuthError(_ e: PlatformError) -> Bool {
        switch e {
        case .notLoggedIn, .authFailed(_): return true
        default: return false
        }
    }

    /// 可自愈平台：账号密码纯 API 登录且登录成功会写回账号密码的平台。
    /// 佳明绝不自动重登（不增加登录尝试、不绕 9.8.3 冷却/429）；Keep 不自动重登；
    /// 咕咚在平台内部已有 401 重登（列表+下载），引擎不再叠加；Wahoo 是 SAML 全流程
    /// 且有 token 数量上限，不自动跑；网页 Cookie / OAuth / API Key 平台无密码可重登。
    private static let healableSources: Set<DataSource> = [
        .magene, .giant, .komoot, .zepp, .myWhoosh, .thinkRider, .cycity, .zwift,
    ]

    /// 同步前自愈：用已存账号密码重登一次。同一平台 10 分钟冷却（UserDefaults 记
    /// 上次尝试时间，尝试前先记，失败也进冷却，防反复打登录接口）。
    /// 成功返回 true；不在名单 / 无已存密码 / 冷却中 / 登录失败返回 false，不抛错。
    private func healLogin(_ source: DataSource) async -> Bool {
        guard Self.healableSources.contains(source),
              let username = LoginStore.username(for: source), !username.isEmpty,
              let password = LoginStore.password(for: source), !password.isEmpty,
              let platform = platformProvider(source) else { return false }
        let key = "heal_last_attempt_\(source.rawValue)"
        let last = UserDefaults.standard.double(forKey: key)
        guard Date().timeIntervalSince1970 - last >= 600 else { return false }
        UserDefaults.standard.set(Date().timeIntervalSince1970, forKey: key)
        do {
            try await platform.login(username: username, password: password)
            await MainActor.run { self.log("🔄 \(source.displayName)登录已自动恢复") }
            return true
        } catch {
            await MainActor.run {
                self.log("⚠️ \(source.displayName)自动恢复登录失败：\(error.localizedDescription)", level: .fail)
            }
            return false
        }
    }

    // MARK: - 9.8.6 限流冷却退避

    /// 目标平台限流冷却截止时间（持久化，重启不丢）；0=无冷却。
    private func rateCooldownUntil(_ target: DataSource) -> TimeInterval {
        UserDefaults.standard.double(forKey: "rate_cooldown_until_\(target.rawValue)")
    }

    /// 触发限流：15→30→60 分钟封顶退避，返回本次冷却分钟数。
    private func triggerRateCooldown(_ target: DataSource) -> Int {
        let levelKey = "rate_cooldown_level_\(target.rawValue)"
        let level = UserDefaults.standard.integer(forKey: levelKey)
        let minutes = [15, 30, 60][min(level, 2)]
        UserDefaults.standard.set(level + 1, forKey: levelKey)
        UserDefaults.standard.set(Date().timeIntervalSince1970 + Double(minutes * 60),
                                  forKey: "rate_cooldown_until_\(target.rawValue)")
        return minutes
    }

    /// 上传成功清退避档位，下次限流从 15 分钟重新起。
    private func clearRateCooldownLevel(_ target: DataSource) {
        UserDefaults.standard.removeObject(forKey: "rate_cooldown_level_\(target.rawValue)")
        UserDefaults.standard.removeObject(forKey: "rate_cooldown_until_\(target.rawValue)")
    }

    /// 处理一条记录：增量跳过 → 下载 → 逐目标上传，返回 (成功, 跳过, 失败)。
    /// 串行与并行（最多 3 条）共用本方法；共享状态（日志/进度/已同步记忆/统计）
    /// 一律经 MainActor 修改，并行时不互相踩。
    private func processRecord(_ record: ActivityRecord, source: DataSource,
                               sourcePlatform: any PlatformAPI,
                               targets: [DataSource], opts: TaskOptions) async -> (Int, Int, Int) {
        let recordStart = Date()
        await MainActor.run { self.progressText = "正在处理「\(record.title)」" }
        // 增量：该活动已同步到全部目标就整条跳过。
        if opts.incremental && !opts.force {
            let allSynced = await MainActor.run {
                targets.allSatisfy { self.isSynced(record: record, target: $0) }
            }
            if allSynced {
                await MainActor.run { self.log("⏭️ 跳过已同步：\(record.title)", level: .skip) }
                return (0, 1, 0)
            }
        }
        var ok = 0, failed = 0, skippedCount = 0
        do {
            let downloadStart = Date()
            let data = try await sourcePlatform.downloadActivity(record)
            let downloadSec = Date().timeIntervalSince(downloadStart)
            // Keep 轨迹解密失败时给用户可见提示（否则只会静默滑向单点兜底）：
            // KeepAPI 只置位、不记密钥/IV；fallback 链路本身不受影响。
            if source == .keep && KeepAPI.lastGeoDecryptFailed {
                await MainActor.run {
                    self.log("⚠️ Keep 轨迹解密失败，已用备用方式：「\(record.title)」的轨迹可能只有一个点（里程与时长不受影响）", level: .info)
                }
            }
            let savedURL: URL? = await MainActor.run { self.saveLocally(record: record, data: data) }
            let uploadFileName = normalizedUploadFileName(record: record, data: data, savedURL: savedURL)
            let uploadStart = Date()
            for target in targets {
                if stopped || Task.isCancelled { break }
                if opts.incremental && !opts.force {
                    let synced = await MainActor.run { self.isSynced(record: record, target: target) }
                    if synced { continue }
                }
                // 9.8.6 限流冷却中：本轮停该目标，不上传、不写已同步标记，冷却到期补传。
                let cooldownUntil = rateCooldownUntil(target)
                if cooldownUntil > Date().timeIntervalSince1970 {
                    let remain = Int(ceil((cooldownUntil - Date().timeIntervalSince1970) / 60))
                    skippedCount += 1
                    await MainActor.run {
                        self.log("⏸️ \(target.displayName)限流冷却中（约\(remain)分钟后恢复），跳过「\(record.title)」，到期自动补传", level: .skip)
                    }
                    continue
                }
                // Keep 是半自动导入：不调上传接口。真的把 FIT 文件落到本地 Activities 目录
                //（已是 FIT 就用刚保存的文件；GPX 先转 FIT 再落盘），文件 URL 追加进
                // keepExportURLs，等用户在 SyncView 分享后去 Keep App 内手动导入。
                // 没分享前不记成功、不记已同步、不计上传数。
                if target.isSemiAutoUpload {
                    if let exportURL = keepExportFileURL(record: record, data: data, savedURL: savedURL) {
                        await MainActor.run {
                            self.keepExportURLs.append(exportURL)
                            self.keepExportSyncKeys[exportURL] = self.syncKey(record: record, target: target)
                        }
                        await MainActor.run {
                            self.log("📲 Keep 半自动导入：已生成 FIT 文件，请分享后在 Keep App 内手动导入「\(record.title)」", level: .info)
                        }
                    } else {
                        failed += 1
                        await MainActor.run {
                            self.log("❌ Keep 导出失败：没能生成 FIT 文件「\(record.title)」", level: .fail)
                        }
                    }
                    continue
                }
                guard let targetPlatform = platformProvider(target) else {
                    failed += 1
                    await MainActor.run { self.log("❌ \(target.displayName) 待接入：「\(record.title)」未上传", level: .fail) }
                    continue
                }
                if await !targetPlatform.isLoggedIn() {
                    // 目标登录失效先自愈一次（佳明/Keep 不在名单，直接落到请先登录）。
                    _ = await healLogin(target)
                }
                guard await targetPlatform.isLoggedIn() else {
                    failed += 1
                    await MainActor.run { self.log("❌ 请先登录\(target.displayName)", level: .fail) }
                    continue
                }
                // delay 分级：佳明/Keep 目标上传前间隔 300ms 防限流，其余目标不加间隔；
                // 失败重试间隔 1 秒（见下面重试循环）。
                if Self.isSerialOnly(target) {
                    try? await Task.sleep(nanoseconds: 300_000_000)
                }
                // 上传前适配（iGP 手动时区 / 行者 GPX 自动补偿 / 佳明伪装，
                // 见 adaptUploadData）：重试共用同一份已适配的数据。
                let uploadData = adaptUploadData(data, source: source, target: target,
                                                 record: record, opts: opts)
                // 失败重试一次；遇登录失效且自愈成功时再多试一次（不算普通重试）。
                var uploaded = false
                var duplicateSkip = false
                var rateLimitedStop = false
                var lastError: Error?
                var attempt = 0
                var healed = false
                while attempt < 2 {
                    attempt += 1
                    do {
                        try await targetPlatform.uploadActivity(
                            data: uploadData, fileName: uploadFileName, activity: record)
                        uploaded = true
                        break
                    } catch let pe as PlatformError {
                        lastError = pe
                        // duplicate：目标已有这条记录，判已同步跳过、写标记永不重试。
                        if case .duplicate = pe { duplicateSkip = true; break }
                        // 429 限流：停本轮该目标并冷却退避，不重试、不写标记。
                        if case .rateLimited = pe { rateLimitedStop = true; break }
                        if !healed, Self.isAuthError(pe),
                           await healLogin(target) {
                            healed = true
                            attempt -= 1
                            continue
                        }
                        if attempt < 2 {
                            try? await Task.sleep(nanoseconds: 1_000_000_000)
                        }
                    } catch {
                        lastError = error
                        if attempt < 2 {
                            try? await Task.sleep(nanoseconds: 1_000_000_000)
                        }
                    }
                }
                if duplicateSkip {
                    skippedCount += 1
                    await MainActor.run {
                        self.markSynced(record: record, target: target)
                        self.log("⏭️ \(target.displayName)已有这条记录，判已同步跳过：\(record.title)", level: .skip)
                    }
                } else if rateLimitedStop {
                    skippedCount += 1
                    let minutes = triggerRateCooldown(target)
                    await MainActor.run {
                        self.log("⏸️ \(target.displayName)触发限流，本轮停止上传该目标，冷却\(minutes)分钟后补传：\(record.title)", level: .skip)
                    }
                } else if uploaded {
                    ok += 1
                    clearRateCooldownLevel(target)
                    await MainActor.run {
                        self.markSynced(record: record, target: target)
                        self.log("✅ 已同步到\(target.displayName)：\(record.title)", level: .success)
                        self.recordUpload(platformRawValue: target.rawValue)
                    }
                } else {
                    failed += 1
                    await MainActor.run {
                        self.log("❌ 上传到\(target.displayName)失败：\(record.title)（\(lastError?.localizedDescription ?? "未知错误")）", level: .fail)
                    }
                }
            }
            // 三段计时：下载 / 上传 / 本条总耗时。
            let uploadSec = Date().timeIntervalSince(uploadStart)
            let totalSec = Date().timeIntervalSince(recordStart)
            await MainActor.run {
                self.log(String(format: "⏱️ 「%@」下载 %.1fs · 上传 %.1fs · 共 %.1fs",
                                record.title, downloadSec, uploadSec, totalSec))
            }
            return (ok, skippedCount, failed)
        } catch {
            await MainActor.run { self.log("❌ 下载失败：\(record.title)（\(error.localizedDescription)）", level: .fail) }
            return (0, 0, 1)
        }
    }


    // MARK: 佳明健康同步（GarminWellnessSync.kt）

    /// 佳明健康接口的下载/上传闭包（GarminIntlAPI / GarminCNAPI 的
    /// downloadWellnessZip / uploadWellnessFit，签名：下载 (yyyy-MM-dd) -> Data?，
    /// 上传 (Data, fileName) -> String?，nil=成功、含“重复”=已存在、其他=失败文案）。
    private func garminWellnessAPI(for source: DataSource)
        -> (download: (String) async -> Data?,
            upload: (Data, String) async -> String?)? {
        switch source {
        case .garminIntl:
            let api = GarminIntlAPI()
            return (download: { await api.downloadWellnessZip(date: $0) },
                    upload: { await api.uploadWellnessFit(data: $0, fileName: $1) })
        case .garminCN:
            let api = GarminCNAPI()
            return (download: { await api.downloadWellnessZip(date: $0) },
                    upload: { await api.uploadWellnessFit(data: $0, fileName: $1) })
        default:
            return nil
        }
    }

    /// 佳明健康逐日搬运：来源佳明逐日 downloadWellnessZip，解出全部 FIT，
    /// 逐个 uploadWellnessFit 到目标佳明（不同区）。来源/目标配不出佳明对时跳过并记日志。
    /// 汇总只记日志，不并入活动同步的成功/失败计数（口径不同，混在一起看不懂）。
    private func runGarminWellness(task: SyncTask, sources: [DataSource], opts: TaskOptions) async {
        let garminSources = sources.filter { $0 == .garminIntl || $0 == .garminCN }
        let garminTargets = task.targets.filter { $0 == .garminIntl || $0 == .garminCN }
        let pairs = garminSources.flatMap { source in
            garminTargets.filter { $0 != source }.map { (source: source, target: $0) }
        }
        guard !pairs.isEmpty else {
            log("⏭️ 佳明健康同步跳过：需来源和目标各含一个佳明且不同区（佳明中国 ↔ 佳明国际）", level: .skip)
            return
        }
        let days = min(max(opts.garminWellnessDays, 1), 90)
        let formatter = DateFormatter()
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.dateFormat = "yyyy-MM-dd"
        for pair in pairs {
            guard let sourceAPI = garminWellnessAPI(for: pair.source),
                  let targetAPI = garminWellnessAPI(for: pair.target) else { continue }
            log("❤️ 佳明健康同步：\(pair.source.displayName) → \(pair.target.displayName)（近 \(days) 天）")
            var ok = 0, duplicate = 0, failed = 0, noDataDays = 0
            for offset in 0..<days {
                if stopped || Task.isCancelled { break }
                guard let date = Calendar.current.date(
                    byAdding: .day, value: -offset, to: Date()) else { continue }
                let dateString = formatter.string(from: date)
                guard let zip = await sourceAPI.download(dateString), !zip.isEmpty else {
                    noDataDays += 1
                    continue
                }
                let fits = Self.unzipAllFit(zip)
                guard !fits.isEmpty else {
                    failed += 1
                    log("❌ 佳明健康 \(dateString)：下载包里没解出 FIT 文件", level: .fail)
                    continue
                }
                for fit in fits {
                    if stopped || Task.isCancelled { break }
                    let result = await targetAPI.upload(fit.data, fit.name)
                    if let result {
                        if result.contains("重复") {
                            duplicate += 1
                        } else {
                            failed += 1
                            log("❌ 佳明健康 \(dateString) \(fit.name)：\(result)", level: .fail)
                        }
                    } else {
                        ok += 1
                    }
                    // 上传间隔，免得佳明限流（安卓 UPLOAD_INTERVAL_MS 同意）。
                    try? await Task.sleep(nanoseconds: 300_000_000)
                }
            }
            log("❤️ 佳明健康同步完成：\(pair.source.displayName) → \(pair.target.displayName) 成功 \(ok) · 重复 \(duplicate) · 失败 \(failed) · 无数据 \(noDataDays) 天",
                level: failed == 0 ? .success : .info)
        }
    }

    /// 解 zip 里全部 .fit（wellness 包一天可含多个 FIT，GarminAPI 的
    /// garminUnzipFirstFit 只取第一个且是 private，引擎这里自备一份全量版；
    /// 裸 FIT 直接当一个文件返回）。deflate 解压与 GarminAPI 同法：
    /// 补 zlib 头 + Adler 占位走 Compression，待真机验证。
    private static func unzipAllFit(_ zipBytes: Data) -> [(name: String, data: Data)] {
        if FitParser.isFit(zipBytes) {
            return [(name: "wellness.fit", data: zipBytes)]
        }
        let bytes = [UInt8](zipBytes)
        func u16(_ o: Int) -> Int { Int(bytes[o]) | (Int(bytes[o + 1]) << 8) }
        func u32(_ o: Int) -> Int {
            Int(bytes[o]) | (Int(bytes[o + 1]) << 8)
                | (Int(bytes[o + 2]) << 16) | (Int(bytes[o + 3]) << 24)
        }
        var result: [(name: String, data: Data)] = []
        var offset = 0
        while offset + 30 <= bytes.count {
            guard bytes[offset] == 0x50, bytes[offset + 1] == 0x4B,
                  bytes[offset + 2] == 0x03, bytes[offset + 3] == 0x04 else { break }
            let method = u16(offset + 8)
            let compSize = u32(offset + 18)
            let nameLen = u16(offset + 26)
            let extraLen = u16(offset + 28)
            let nameStart = offset + 30
            let nameEnd = nameStart + nameLen
            guard nameEnd <= bytes.count else { break }
            let name = String(bytes: bytes[nameStart..<nameEnd], encoding: .utf8) ?? ""
            let dataStart = nameEnd + extraLen
            let dataEnd = dataStart + compSize
            guard dataEnd <= bytes.count else { break }
            if name.lowercased().hasSuffix(".fit") {
                let comp = Data(bytes[dataStart..<dataEnd])
                let data: Data?
                switch method {
                case 0: data = comp
                case 8: data = inflateRawDeflate(comp)
                default: data = nil
                }
                if let data, !data.isEmpty {
                    result.append((name: (name as NSString).lastPathComponent, data: data))
                }
            }
            offset = dataEnd
        }
        return result
    }

    private static func inflateRawDeflate(_ raw: Data) -> Data? {
        var wrapped = Data([0x78, 0x9C])
        wrapped.append(raw)
        wrapped.append(Data([0, 0, 0, 0]))
        var dstSize = max(raw.count * 4, 4096)
        for _ in 0..<8 {
            var dst = Data(count: dstSize)
            let decoded = wrapped.withUnsafeBytes { src in
                dst.withUnsafeMutableBytes { d in
                    compression_decode_buffer(
                        d.baseAddress!.assumingMemoryBound(to: UInt8.self), dstSize,
                        src.baseAddress!.assumingMemoryBound(to: UInt8.self), wrapped.count,
                        nil, COMPRESSION_ZLIB)
                }
            }
            if decoded > 0, decoded < dstSize { return dst.prefix(decoded) }
            if decoded == dstSize { dstSize *= 2; continue }
            return nil
        }
        return nil
    }

    // MARK: 增量记忆
    private func syncKey(record: ActivityRecord, target: DataSource) -> String {
        "\(record.source.rawValue)_\(record.id)->\(target.rawValue)"
    }

    private func isSynced(record: ActivityRecord, target: DataSource) -> Bool {
        syncedKeys.contains(syncKey(record: record, target: target))
    }

    private func markSynced(record: ActivityRecord, target: DataSource) {
        var keys = syncedKeys
        keys.insert(syncKey(record: record, target: target))
        syncedKeys = keys
    }

    /// 忽略记忆强制重传一条（记录中心“重新上传”用）。
    func reupload(activity: DownloadedActivity, to targets: [DataSource]) async {
        guard let data = localFileData(for: activity) else {
            log("本地文件已丢失，无法重新上传「\(activity.title)」", level: .fail)
            return
        }
        let uploadFileName = activity.fileName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            ? "\(activity.platformRawValue)_\(activity.id).\(fileExtension(for: data))"
            : (activity.fileName as NSString).lastPathComponent
        let record = ActivityRecord(
            id: activity.id,
            source: DataSource(rawValue: activity.platformRawValue) ?? .igpsport,
            title: activity.title,
            startDate: activity.startDate,
            distanceMeters: activity.distanceKm * 1000,
            durationSeconds: Double(activity.durationSec),
            elevationGainMeters: activity.elevationGainM ?? 0,
            sportType: activity.sportType,
            remoteId: activity.id,
            fileName: uploadFileName)
        for target in targets {
            guard let platform = platformProvider(target) else {
                log("❌ \(target.displayName) 待接入", level: .fail)
                continue
            }
            // 失败重试一次，与主同步 execute() 里 `for _ in 0..<2` 同口径。
            // 只记一行结果日志（成功/失败各一条），记录中心按"本次新增日志里提到该目标的那一条"取结果，行数不能变多。
            var uploaded = false
            var lastError: Error?
            for _ in 0..<2 {
                do {
                    try await platform.uploadActivity(data: data, fileName: uploadFileName, activity: record)
                    uploaded = true
                    break
                } catch {
                    lastError = error
                }
            }
            if uploaded {
                var keys = syncedKeys
                keys.insert("\(activity.platformRawValue)_\(activity.id)->\(target.rawValue)")
                syncedKeys = keys
                log("✅ 已重新上传到\(target.displayName)：\(activity.title)", level: .success)
                recordUpload(platformRawValue: target.rawValue)
            } else {
                log("❌ 重新上传到\(target.displayName)失败：\(lastError?.localizedDescription ?? "未知错误")", level: .fail)
            }
        }
    }

    // MARK: 本地存储（下载的文件 + 索引）
    var activitiesDirectory: URL {
        let dir = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("Activities", isDirectory: true)
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        return dir
    }

    private func fileExtension(for data: Data) -> String {
        if FitParser.isFit(data) { return "fit" }
        return "gpx"
    }

    /// Keep 半自动导出要交到用户手里的 FIT 文件 URL：已是 FIT 就用刚保存的本地文件；
    /// GPX 先转 FIT 再落盘（文件名与 saveLocally 同格式）。转不出或落不了盘返回 nil。
    private func keepExportFileURL(record: ActivityRecord, data: Data, savedURL: URL?) -> URL? {
        if FitParser.isFit(data) { return savedURL }
        do {
            let fit = try GpxParser.gpxToFit(data)
            let fitName = "\(record.source.rawValue)_\(record.id).fit"
            let fitURL = activitiesDirectory.appendingPathComponent(fitName)
            try fit.write(to: fitURL)
            return fitURL
        } catch {
            return nil
        }
    }

    /// 临时码表录完的文件进记录中心（E 组调）：把外部文件拷进 Activities 目录、按现有格式命名、
    /// 生成一条 DownloadedActivity 记进索引，记录中心能正常显示、删除、重新上传。
    /// 失败只记日志，不抛错（码表页不因入库失败而丢掉刚录的文件）。
    /// 每次导出都调：同一录制先导 GPX 后导 FIT 时，activityId 相同就更新同一条索引
    /// （换成新文件、删掉旧文件），不另建一条；不传 activityId 时仍按新建处理（兼容旧调用）。
    func importLocalActivity(fileURL: URL, title: String, sportType: String, startDate: Date,
                             distanceMeters: Double, durationSeconds: Double,
                             elevationGainMeters: Double, activityId: String? = nil) {
        guard let data = try? Data(contentsOf: fileURL), !data.isEmpty else {
            log("码表记录入库失败：读不到文件「\(title)」", level: .fail)
            return
        }
        let ext = FitParser.isFit(data) ? "fit" : "gpx"
        let id = activityId ?? UUID().uuidString
        let fileName = "bikeComputer_\(id).\(ext)"
        let destURL = activitiesDirectory.appendingPathComponent(fileName)
        do {
            try data.write(to: destURL)
        } catch {
            log("码表记录入库失败：写文件失败「\(title)」", level: .fail)
            return
        }
        let distanceKm = distanceMeters / 1000
        let avgSpeed: Double? = durationSeconds > 0 ? distanceKm / (durationSeconds / 3600) : nil
        let entry = DownloadedActivity(
            id: id, platformRawValue: "bikeComputer",
            title: title.isEmpty ? "码表记录" : title,
            sportType: sportType,
            startTimeMs: Int64(startDate.timeIntervalSince1970 * 1000),
            distanceKm: distanceKm, durationSec: Int(durationSeconds),
            fileName: fileName,
            elevationGainM: elevationGainMeters > 0 ? elevationGainMeters : nil,
            avgSpeedKmh: avgSpeed)
        if let existingIndex = downloadedActivities.firstIndex(where: {
            $0.id == id && $0.platformRawValue == "bikeComputer"
        }) {
            // 同一次录制的第二次导出：更新同一条索引，不重复建两条；
            // 旧格式文件删掉，免得 Activities 目录留孤儿文件。
            let oldFileName = downloadedActivities[existingIndex].fileName
            if oldFileName != fileName {
                try? FileManager.default.removeItem(at: activitiesDirectory.appendingPathComponent(oldFileName))
            }
            downloadedActivities[existingIndex] = entry
            downloadedActivities.sort { $0.startTimeMs > $1.startTimeMs }
            saveDownloadedIndex()
            log("码表记录已更新进记录中心「\(entry.title)」")
            return
        }
        downloadedActivities.insert(entry, at: 0)
        downloadedActivities.sort { $0.startTimeMs > $1.startTimeMs }
        saveDownloadedIndex()
        log("码表记录已进记录中心「\(entry.title)」")
    }

    @discardableResult
    private func saveLocally(record: ActivityRecord, data: Data) -> URL? {
        let ext = fileExtension(for: data)
        let fileName = "\(record.source.rawValue)_\(record.id).\(ext)"
        let url = activitiesDirectory.appendingPathComponent(fileName)
        do {
            try data.write(to: url)
        } catch {
            log("本地保存失败：\(record.title)（\(error.localizedDescription)）", level: .fail)
            return nil
        }
        if downloadedActivities.contains(where: { $0.id == record.id && $0.platformRawValue == record.source.rawValue }) {
            return url
        }
        let distanceKm = record.distanceMeters / 1000
        let avgSpeed: Double? = record.durationSeconds > 0
            ? distanceKm / (record.durationSeconds / 3600) : nil
        let entry = DownloadedActivity(
            id: record.id, platformRawValue: record.source.rawValue,
            title: record.title.isEmpty ? "未命名活动" : record.title,
            sportType: record.sportType,
            startTimeMs: Int64(record.startDate.timeIntervalSince1970 * 1000),
            distanceKm: distanceKm, durationSec: Int(record.durationSeconds),
            fileName: fileName,
            elevationGainM: record.elevationGainMeters > 0 ? record.elevationGainMeters : nil,
            avgSpeedKmh: avgSpeed)
        downloadedActivities.insert(entry, at: 0)
        downloadedActivities.sort { $0.startTimeMs > $1.startTimeMs }
        saveDownloadedIndex()
        var stats = statsByPlatform[record.source.rawValue] ?? PlatformStats()
        stats.downloaded += 1
        statsByPlatform[record.source.rawValue] = stats
        saveStats()
        return url
    }

    func localFileData(for activity: DownloadedActivity) -> Data? {
        try? Data(contentsOf: activitiesDirectory.appendingPathComponent(activity.fileName))
    }

    func localFileURL(for activity: DownloadedActivity) -> URL {
        activitiesDirectory.appendingPathComponent(activity.fileName)
    }

    /// 删除本地活动（含文件）。不删云端数据。
    func deleteLocal(activity: DownloadedActivity) {
        try? FileManager.default.removeItem(at: localFileURL(for: activity))
        downloadedActivities.removeAll { $0.id == activity.id }
        saveDownloadedIndex()
        log("已删除本地活动「\(activity.title)」")
    }

    private func recordUpload(platformRawValue: String) {
        var stats = statsByPlatform[platformRawValue] ?? PlatformStats()
        stats.uploaded += 1
        statsByPlatform[platformRawValue] = stats
        saveStats()
    }

    // MARK: 持久化
    private func loadPersistedState() {
        tasks = TaskStore.tasks
        if let data = UserDefaults.standard.data(forKey: Self.statsKey),
           let decoded = try? JSONDecoder().decode([String: PlatformStats].self, from: data) {
            statsByPlatform = decoded
        }
        if let data = UserDefaults.standard.data(forKey: Self.lastRunsKey),
           let decoded = try? JSONDecoder().decode([UUID: TaskLastRun].self, from: data) {
            lastRuns = decoded
        }
        if let data = UserDefaults.standard.data(forKey: Self.taskOptionsKey),
           let decoded = try? JSONDecoder().decode([String: TaskOptions].self, from: data) {
            taskOptions = decoded
            // 顺带清掉旧版本快速同步积存的临时任务开关：任务列表里没有的 id 一律丢掉，
            // 只留正常任务的持久化开关。
            taskOptions = taskOptions.filter { entry in
                TaskStore.tasks.contains { $0.id.uuidString == entry.key }
            }
            saveTaskOptions()
        }
        let indexURL = activitiesDirectory.appendingPathComponent(Self.indexFileName)
        if let data = try? Data(contentsOf: indexURL),
           let decoded = try? JSONDecoder().decode([DownloadedActivity].self, from: data) {
            downloadedActivities = decoded.sorted { $0.startTimeMs > $1.startTimeMs }
        }
    }

    private func saveStats() {
        if let data = try? JSONEncoder().encode(statsByPlatform) {
            UserDefaults.standard.set(data, forKey: Self.statsKey)
        }
    }

    private func saveLastRuns() {
        if let data = try? JSONEncoder().encode(lastRuns) {
            UserDefaults.standard.set(data, forKey: Self.lastRunsKey)
        }
    }

    private func saveTaskOptions() {
        if let data = try? JSONEncoder().encode(taskOptions) {
            UserDefaults.standard.set(data, forKey: Self.taskOptionsKey)
        }
    }

    private func saveDownloadedIndex() {
        let indexURL = activitiesDirectory.appendingPathComponent(Self.indexFileName)
        if let data = try? JSONEncoder().encode(downloadedActivities) {
            try? data.write(to: indexURL)
        }
    }
}
