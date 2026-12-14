// 待真机验证
// 同步页：任务表单多来源 × 多目标（options.sources，至少 1 个来源；选第 2 个来源
// 不额外验码——新建任务入口已验）；设置页来源仍单选网格、目标多选网格
// （Keep 标注半自动导入），保存卡与任务表单共用课表/时区/伪装/健康字段、
// 同步数量与跳过条数滑块、同步任务卡片（可运行、增量自动）、
// 新建任务、统计卡片（成功/跳过/失败）、开始同步/停止、运行日志、
// 迈金坐标 GCJ-02→WGS-84 三开关（按安卓设置页原样保留）。
//
// 体验码门禁（只在原来那几个入口验，其他地方不验）：
// - 新建任务：验码，通过才打开新建表单；
// - 开始同步 / 运行任务：一对多目标（目标数 > 1，含纯课表课表目标 > 1）才验，一对一不验；
// - 佳明伪装开关开启时验码（门禁五处之一），无码开关回退为关；
//   没验过弹框并返回，验证成功后自动重跑（TrialLicense.checkTrialAndRun）。
// - 一对一同步、查看任务、看日志都不验码。
//
// 目标可选规则（按骨架组 Models.swift 的 DataSource 能力字段 + 平台注册表）：
// - 来源：supportsDownload 为 true 且注册表能返回实例的平台；
// - 目标：supportsUpload 为 true 且注册表能返回实例的平台；Keep 是半自动导入（isSemiAutoUpload），
//   始终可选，文件导出后请在 Keep App 内手动导入，无需 Keep 登录态；
// - 目标不能与来源相同；注册表返回 nil 的平台（待接入）不列出、不可选。
// - 任务卡片有编辑入口：改目标、数量、自动同步等开关，复用新建任务表单的字段。
// - Keep 半自动导入：引擎把 FIT 文件导出后放 keepExportURLs，本页弹出系统分享让用户
//   发出去、再去 Keep App 里手动导入；分享完成（或取消后点了“已分享”）才调
//   consumeKeepExport 去掉并记已同步（下次增量不再重复导出同一条），
//   没分享前界面上不写“已成功”。
// 注意：Models.swift 的口径与安卓有两处不一致（已在 Models.swift 里注明，
// 等汇总人确认）：捷安特/Intervals.icu 在安卓是只上传，骨架按双向；
// Komoot/松拓在安卓是双向，骨架按仅下载。这里先按骨架口径写。

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var engine: SyncEngine
    @EnvironmentObject private var license: TrialLicense
    @ObservedObject var loginStore: LoginPageStore

    @State private var selectedSource: DataSource?
    @State private var selectedTargets: Set<String> = []
    @State private var count = 10
    @State private var skip = 0
    @State private var taskName = ""
    @State private var autoSync = false
    @State private var forceSync = false
    @State private var incremental = true
    // 课表/时区/佳明伪装/健康：与任务表单共用同一套字段（TaskExtraOptions）。
    @State private var extra = TaskExtraOptions(options: TaskOptions())
    @State private var message: String?

    // 三开关：按安卓 PrefsManager 原样保留（键名与安卓一致，默认值也与安卓一致：三个默认都是关）。
    @AppStorage("gcj02_convert") private var mageneConvert = false
    @AppStorage("codoon_gcj_convert") private var codoonConvert = false
    @AppStorage("zepp_gcj_convert") private var zeppConvert = false

    private func isLoggedIn(_ ds: DataSource) -> Bool {
        if let checked = loginStore.loggedIn[ds.rawValue] {
            return checked
        }
        return LoginStore.isLoggedIn(ds)
    }

    private var allSources: [DataSource] {
        // Intervals.icu 是课表来源（纯课表/附带课表），即使 supportsDownload 口径
        // 尚未翻转也列出；其余来源按 supportsDownload + 注册表已接入过滤。
        DataSource.allCases.filter {
            ($0.supportsDownload || $0 == .intervalsIcu) && PlatformRegistry.platform(for: $0) != nil
        }
    }

    private var allTargets: [DataSource] {
        DataSource.allCases.filter {
            $0.supportsUpload && PlatformRegistry.platform(for: $0) != nil && $0 != selectedSource
        }
    }

    private var visibleSources: [DataSource] {
        allSources.filter { isLoggedIn($0) }
    }

    private var visibleTargets: [DataSource] {
        allTargets.filter { isLoggedIn($0) || $0.isSemiAutoUpload }
    }

    private var selectedTargetList: [DataSource] {
        DataSource.allCases.filter { selectedTargets.contains($0.rawValue) && $0 != selectedSource }
    }

    private var canSync: Bool {
        guard selectedSource != nil else { return false }
        // 纯课表模式不传活动：有课表目标即可保存/立即推送，不要求活动目标。
        if extra.workoutOnly { return !extra.workoutTargetList.isEmpty }
        return !selectedTargetList.isEmpty
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                AppPageTitle()
                settingsCard
                saveCard
                KeepShareBanner()
                if let message {
                    Text(message)
                        .font(.system(size: 14))
                        .foregroundStyle(Color.textSecondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .padding(.horizontal, 14)
            .padding(.bottom, 110)
        }
        .background(Color.appBackground)
        .navigationBarHidden(true)
        .onChange(of: selectedSource) { _, newSource in
            // 来源换掉 Intervals.icu 后清掉课表配置，免得保存出看不见的纯课表任务。
            if newSource != .intervalsIcu {
                extra.workoutOnly = false
                extra.workoutTargets = []
            }
        }
    }

    private var settingsCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("⚙️ 同步设置")
                .font(.system(size: 20, weight: .semibold))
                .foregroundStyle(Color.textPrimary)

            VStack(alignment: .leading, spacing: 10) {
                Text("数据来源（多来源任务请在同步页「新建任务」里选）:")
                    .font(.system(size: 16))
                    .foregroundStyle(Color.textPrimary)
                if visibleSources.isEmpty {
                    Text("还没有已登录的来源平台，请先去「登录」页登录。")
                        .font(.system(size: 14))
                        .foregroundStyle(Color.textSecondary)
                } else {
                    chipGrid(visibleSources) { ds in
                        platformChip(ds, selected: selectedSource == ds) {
                            selectedSource = ds
                            selectedTargets.remove(ds.rawValue)
                        }
                    }
                }
                Text("已隐藏 \(allSources.count - visibleSources.count) 个来源 / \(allTargets.count - visibleTargets.count) 个目标（未登录或不可用），登录后自动出现")
                    .font(.system(size: 13))
                    .foregroundStyle(Color.successGreen)
            }

            VStack(alignment: .leading, spacing: 10) {
                Text("同步目标（可多选）: 已选\(selectedTargetList.count)个")
                    .font(.system(size: 16))
                    .foregroundStyle(Color.textPrimary)
                if visibleTargets.isEmpty {
                    Text("还没有已登录的目标平台，请先去「登录」页登录。")
                        .font(.system(size: 14))
                        .foregroundStyle(Color.textSecondary)
                } else {
                    chipGrid(visibleTargets) { ds in
                        platformChip(ds, selected: selectedTargets.contains(ds.rawValue)) {
                            if selectedTargets.contains(ds.rawValue) {
                                selectedTargets.remove(ds.rawValue)
                            } else if selectedTargets.isEmpty {
                                selectedTargets.insert(ds.rawValue)
                            } else {
                                // 对标安卓：一对多选第 2 个目标时验码，没码不加入。
                                license.checkTrialAndRun { selectedTargets.insert(ds.rawValue) }
                            }
                        }
                    }
                }
                Text("Keep 为半自动导入目标：文件导出后请在 Keep App 内手动导入，无需 Keep 登录态。目标不能与来源相同。")
                    .font(.system(size: 13))
                    .foregroundStyle(Color.textSecondary)
            }

            sliderRow(icon: "📊", title: "同步数量", value: $count, range: 1...1000)
            sliderRow(icon: "⏭", title: "跳过条数", value: $skip, range: 0...10000)

            coordinateRow(
                title: "迈金 fit_content GCJ-02→WGS-84",
                description: "该通道绝大多数为 GCJ-02 坐标，建议开启",
                isOn: $mageneConvert
            )
            coordinateRow(
                title: "咕咚坐标转换 GCJ-02→WGS-84",
                description: "默认不转换；若实测轨迹偏移再开启",
                isOn: $codoonConvert
            )
            coordinateRow(
                title: "Zepp 坐标转换 GCJ-02→WGS-84",
                description: "默认不转换；若实测轨迹偏移再开启",
                isOn: $zeppConvert
            )
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .androidCard()
    }

    private var saveCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("＋ 保存为同步任务")
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(Color.textPrimary)
            Text("在上方选好来源/目标、调好参数后，保存为任务，可在同步页一键运行/自动同步")
                .font(.system(size: 14))
                .foregroundStyle(Color.textSecondary)
            TextField("任务名（如：迈金→Outbase）", text: $taskName)
                .font(.system(size: 15))
                .padding(.horizontal, 14)
                .padding(.vertical, 12)
                .background(Color(red: 0.96, green: 0.97, blue: 0.99))
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.divider, lineWidth: 1)
                )
            HStack {
                Text("自动同步（后台）")
                    .font(.system(size: 15))
                    .foregroundStyle(Color.textPrimary)
                Spacer()
                Toggle("", isOn: Binding(get: { autoSync }, set: { value in if value { license.checkTrialAndRun { autoSync = true } } else { autoSync = false } }))
                    .labelsHidden()
                    .tint(.brandBlue)
            }
            HStack {
                Text("增量同步（自动跳过已同步过的活动）")
                    .font(.system(size: 15))
                    .foregroundStyle(Color.textPrimary)
                Spacer()
                Toggle("", isOn: $incremental).labelsHidden().tint(.brandBlue)
            }
            HStack {
                Text("强制重传（忽略已同步记忆）")
                    .font(.system(size: 15))
                    .foregroundStyle(Color.textPrimary)
                Spacer()
                Toggle("", isOn: $forceSync).labelsHidden().tint(.brandBlue)
            }
            Divider()
            TaskExtraOptionsView(extra: $extra,
                                 showWorkout: selectedSource == .intervalsIcu)
            Button {
                saveTask()
            } label: {
                Text("保存任务")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Color.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 13)
                    .background(canSync ? Color.brandBlue : Color.gray.opacity(0.55))
                    .clipShape(RoundedRectangle(cornerRadius: 14))
            }
            .buttonStyle(.plain)
            .disabled(!canSync)

            Button {
                startQuickSync()
            } label: {
                HStack(spacing: 8) {
                    if engine.isRunning {
                        ProgressView().tint(.brandBlue)
                    }
                    Text(engine.isRunning ? "同步进行中…" : "立即同步")
                        .font(.system(size: 16, weight: .semibold))
                }
                .foregroundStyle(Color.brandBlue)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(Color.primaryLight.opacity(0.65))
                .clipShape(RoundedRectangle(cornerRadius: 14))
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(Color.brandBlue.opacity(0.35), lineWidth: 1)
                )
            }
            .buttonStyle(.plain)
            .disabled(!canSync || engine.isRunning)

            if !engine.progressText.isEmpty {
                Text(engine.progressText)
                    .font(.system(size: 13))
                    .foregroundStyle(Color.textSecondary)
            }
            if !canSync {
                Text(extra.workoutOnly
                     ? "纯课表模式：请选 Intervals.icu 来源和至少一个课表目标。"
                     : "请先选一个数据来源和至少一个同步目标。")
                    .font(.system(size: 13))
                    .foregroundStyle(Color.textSecondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .androidCard()
    }

    private func chipGrid<Content: View>(
        _ platforms: [DataSource],
        @ViewBuilder content: @escaping (DataSource) -> Content
    ) -> some View {
        LazyVGrid(
            columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: 4),
            spacing: 8
        ) {
            ForEach(platforms) { ds in
                content(ds)
            }
        }
    }

    private func platformChip(
        _ ds: DataSource,
        selected: Bool,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            ZStack(alignment: .topLeading) {
                VStack(spacing: 1) {
                    Text(ds.displayName)
                        .font(.system(size: 13, weight: selected ? .semibold : .regular))
                        .lineLimit(1)
                        .minimumScaleFactor(0.65)
                    if ds.isSemiAutoUpload {
                        Text("半自动导入")
                            .font(.system(size: 10))
                            .foregroundStyle(Color.orange)
                            .lineLimit(1)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding(.horizontal, 3)

                Circle()
                    .fill(ds.brandColor)
                    .frame(width: 8, height: 8)
                    .padding(.top, 7)
                    .padding(.leading, 8)
            }
            .frame(height: 56)
            .foregroundStyle(selected ? Color.brandBlue : Color.textPrimary)
            .background(selected ? Color.primaryLight.opacity(0.75) : Color(red: 0.95, green: 0.96, blue: 0.98))
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(selected ? Color.successGreen : Color.clear, lineWidth: 2)
            )
        }
        .buttonStyle(.plain)
    }

    private func sliderRow(icon: String, title: String, value: Binding<Int>, range: ClosedRange<Int>) -> some View {
        HStack(spacing: 10) {
            Text("\(icon) \(title)")
                .font(.system(size: 15))
                .foregroundStyle(Color.textPrimary)
                .frame(width: 104, alignment: .leading)
            Slider(
                value: Binding(
                    get: { Double(value.wrappedValue) },
                    set: { value.wrappedValue = Int($0) }
                ),
                in: Double(range.lowerBound)...Double(range.upperBound),
                step: 1
            )
            .tint(.brandBlue)
            Text("\(value.wrappedValue)")
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(Color.brandBlue)
                .frame(width: 58)
                .padding(.vertical, 6)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.brandBlue.opacity(0.55), lineWidth: 1)
                )
        }
    }

    private func coordinateRow(title: String, description: String, isOn: Binding<Bool>) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            HStack(spacing: 10) {
                Text("🗺 \(title)")
                    .font(.system(size: 15))
                    .foregroundStyle(Color.textPrimary)
                Spacer()
                Toggle("", isOn: isOn)
                    .labelsHidden()
                    .tint(.brandBlue)
            }
            Text(description)
                .font(.system(size: 13))
                .foregroundStyle(Color.textSecondary)
                .padding(.leading, 28)
        }
    }

    private func saveTask() {
        guard let source = selectedSource, canSync else { return }
        let targets = selectedTargetList
        let name = taskName.trimmingCharacters(in: .whitespacesAndNewlines)
        let save = {
            let task = SyncTask(
                name: name.isEmpty
                    ? "\(source.displayName) → \(targets.map(\.displayName).joined(separator: "、"))"
                    : name,
                source: source,
                targets: targets,
                syncCount: count,
                skipCount: skip,
                enabled: true
            )
            var options = TaskOptions()
            options.sources = [source]
            options.incremental = incremental
            options.force = forceSync
            options.coordinateConvert = mageneConvert
            options.codoonCoordinateConvert = codoonConvert
            options.zeppCoordinateConvert = zeppConvert
            options.autoSync = autoSync
            extra.apply(to: &options)
            engine.addTask(task, options: options)
            taskName = ""
            message = "已保存任务「\(task.name)」，去同步页点开始同步即可运行。"
        }
        save()
    }

    /// 立即同步：一对多目标（活动目标或课表目标 > 1）先验体验码，一对一直接跑。
    /// 纯课表模式只推课表（WorkoutSync），不跑活动同步；附带课表则活动同步
    /// 之外再推一次课表。
    private func startQuickSync() {
        guard let source = selectedSource else { return }
        let targets = selectedTargetList
        let workoutTargets = source == .intervalsIcu ? extra.workoutTargetList : []
        let historyDays = extra.workoutHistoryDays
        let futureDays = extra.workoutFutureDays
        let force = forceSync
        let pushWorkout = {
            Task {
                await WorkoutSync.sync(targets: workoutTargets,
                                       historyDays: historyDays,
                                       futureDays: futureDays,
                                       force: force) { message in
                    engine.log(message)
                }
            }
        }
        let run = {
            if extra.workoutOnly {
                pushWorkout()
            } else {
                engine.runQuick(
                    source: source,
                    targets: targets,
                    count: count,
                    skip: skip,
                    coordinateConvert: mageneConvert,
                    codoonCoordinateConvert: codoonConvert,
                    zeppCoordinateConvert: zeppConvert,
                    force: forceSync
                )
                if !workoutTargets.isEmpty { pushWorkout() }
            }
        }
        if targets.count > 1 || workoutTargets.count > 1 {
            license.checkTrialAndRun(run)
        } else {
            run()
        }
    }
}

struct SyncView: View {
    @EnvironmentObject private var engine: SyncEngine
    @EnvironmentObject private var license: TrialLicense

    @State private var showNewTask = false
    @State private var editTask: SyncTask?
    @State private var showFullLog = false
    @State private var showBackgroundInfo = false
    @State private var selectedTaskId: UUID?
    @State private var showClearMemoryConfirm = false

    private var selectedTask: SyncTask? {
        if let selectedTaskId,
           let task = engine.tasks.first(where: { $0.id == selectedTaskId }) {
            return task
        }
        return engine.tasks.first
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                AppPageTitle()
                taskSection
                statsCards
                detailButton
                backgroundSection
                startButton
                actionRow
                KeepShareBanner()
                logSection
            }
            .padding(.horizontal, 14)
            .padding(.bottom, 110)
        }
        .background(Color.appBackground)
        .navigationBarHidden(true)
        .sheet(isPresented: $showNewTask) {
            TaskFormSheet(existingTask: nil, initialOptions: TaskOptions(), title: "新建同步任务") { task, options in
                engine.addTask(task, options: options)
                selectedTaskId = task.id
            }
        }
        .sheet(item: $editTask) { task in
            TaskFormSheet(existingTask: task, initialOptions: engine.options(for: task), title: "编辑同步任务") { updated, options in
                engine.updateTask(updated)
                engine.setOptions(options, for: updated)
            }
        }
        .sheet(isPresented: $showFullLog) {
            FullLogSheet(engine: engine)
        }
        .alert("清空同步记忆？", isPresented: $showClearMemoryConfirm) {
            Button("取消", role: .cancel) {}
            Button("清空", role: .destructive) {
                engine.clearSyncedMemory()
            }
        } message: {
            Text("清空后，下次同步不再跳过已同步过的活动，可能重复上传。")
        }
    }

    private var taskSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("📦 同步任务")
                    .font(.system(size: 19, weight: .semibold))
                    .foregroundStyle(Color.textPrimary)
                Spacer()
                Text("\(engine.tasks.count) 个任务")
                    .font(.system(size: 14))
                    .foregroundStyle(Color.textSecondary)
            }

            if engine.tasks.isEmpty {
                Text("还没有同步任务。去「设置」页选好来源和目标保存任务，或点下方新建任务。")
                    .font(.system(size: 14))
                    .foregroundStyle(Color.textSecondary)
            }

            ForEach(engine.tasks) { task in
                SyncTaskCard(
                    task: task,
                    engine: engine,
                    license: license,
                    isSelected: selectedTask?.id == task.id,
                    onSelect: { selectedTaskId = task.id },
                    onEdit: { editTask = task }
                )
            }

            Button {
                license.checkTrialAndRun { showNewTask = true }
            } label: {
                Text("+  新建任务（多来源 × 多目标）")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(Color.brandBlue)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color.primaryLight.opacity(0.65))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            }
            .buttonStyle(.plain)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .androidCard()
    }

    private var statsCards: some View {
        HStack(spacing: 12) {
            statCard(title: "成功", value: engine.totalOk, color: .successGreen)
            statCard(title: "跳过", value: engine.totalSkip, color: Color(red: 0.55, green: 0.58, blue: 0.62))
            statCard(title: "失败", value: engine.totalFail, color: .errorRed)
        }
    }

    private func statCard(title: String, value: Int, color: Color) -> some View {
        VStack(spacing: 3) {
            Text("\(value)")
                .font(.system(size: 30, weight: .semibold))
                .foregroundStyle(color)
            Text(title)
                .font(.system(size: 14))
                .foregroundStyle(Color.textSecondary)
        }
        .frame(maxWidth: .infinity)
        .androidCard(padding: 14, cornerRadius: 18)
    }

    private var detailButton: some View {
        Button {
            showFullLog = true
        } label: {
            Text("📋 本次运行明细（点击查看成功/跳过/失败明细与失败原因，失败可单条重试）")
                .font(.system(size: 14))
                .foregroundStyle(Color.brandBlue)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity)
                .padding(.horizontal, 14)
                .padding(.vertical, 12)
                .background(Color.primaryLight.opacity(0.55))
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.brandBlue.opacity(0.30), lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
    }

    private var backgroundSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("⏰ 后台自动同步")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(Color.textPrimary)
                Toggle("", isOn: Binding(
                    get: { BackgroundSync.shared.isEnabled },
                    set: { value in
                        if value {
                            license.checkTrialAndRun {
                                BackgroundSync.shared.isEnabled = true
                                BackgroundSync.shared.autoTaskIds = engine.tasks
                                    .filter { engine.isAutoSync($0) }
                                    .map { $0.id.uuidString }
                                BackgroundSync.shared.scheduleRefresh()
                                BackgroundSync.shared.scheduleProcessing()
                            }
                            return
                        }
                        BackgroundSync.shared.isEnabled = value
                        if value {
                            BackgroundSync.shared.autoTaskIds = engine.tasks
                                .filter { engine.isAutoSync($0) }
                                .map { $0.id.uuidString }
                            BackgroundSync.shared.scheduleRefresh()
                            BackgroundSync.shared.scheduleProcessing()
                        } else {
                            BackgroundSync.shared.cancelAll()
                        }
                    }
                ))
                .labelsHidden()
                .tint(.brandBlue)
                Spacer()
                Button(showBackgroundInfo ? "收起" : "说明") {
                    showBackgroundInfo.toggle()
                }
                .font(.system(size: 14))
                .foregroundStyle(Color.brandBlue)
            }

            HStack {
                Text("检测间隔:")
                    .font(.system(size: 15))
                    .foregroundStyle(Color.textPrimary)
                Spacer()
                Text("15分钟（最早）")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(Color.brandBlue)
            }

            Text("💡 iOS 后台由系统调度：15 分钟只是最早间隔，不保证准时；任务级自动同步开启的任务才会跑。")
                .font(.system(size: 13))
                .foregroundStyle(Color.textSecondary)

            if showBackgroundInfo {
                Text(BackgroundSync.backgroundLimitNotice)
                    .font(.system(size: 13))
                    .foregroundStyle(Color.textSecondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .androidCard()
    }

    private var startButton: some View {
        VStack(spacing: 8) {
            Button {
                startAllTasks()
            } label: {
                HStack(spacing: 8) {
                    if engine.isRunning {
                        ProgressView().tint(.white)
                    }
                    Text(engine.isRunning ? "同步进行中…" : "🚴 开始同步")
                        .font(.system(size: 19, weight: .semibold))
                }
                .foregroundStyle(Color.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 16)
                .background(engine.tasks.contains(where: \.enabled) ? Color.brandBlue : Color.gray.opacity(0.55))
                .clipShape(RoundedRectangle(cornerRadius: 18))
            }
            .buttonStyle(.plain)
            .disabled(engine.isRunning || !engine.tasks.contains(where: \.enabled))

            if !engine.progressText.isEmpty {
                Text(engine.progressText)
                    .font(.system(size: 13))
                    .foregroundStyle(Color.textSecondary)
            }
        }
    }

    private var actionRow: some View {
        HStack(spacing: 10) {
            actionButton(title: "⏹ 停止", disabled: !engine.isRunning) {
                engine.stop()
            }
            actionButton(title: "🧪 测试", disabled: selectedTask == nil || engine.isRunning) {
                guard let task = selectedTask else { return }
                Task {
                    let result = await engine.testTask(task)
                    engine.log(result)
                }
            }
            actionButton(title: "📋 复制", disabled: selectedTask == nil) {
                guard let task = selectedTask else { return }
                let copy = engine.duplicateTask(task)
                selectedTaskId = copy.id
            }
            actionButton(title: "🗑 清记忆", disabled: false) {
                showClearMemoryConfirm = true
            }
        }
    }

    private func actionButton(title: String, disabled: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(disabled ? Color.textSecondary : Color.textPrimary)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 13)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 15))
                .overlay(
                    RoundedRectangle(cornerRadius: 15)
                        .stroke(Color.divider, lineWidth: 1)
                )
        }
        .buttonStyle(.plain)
        .disabled(disabled)
    }

    private var logSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("📋 运行日志")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(Color.textPrimary)
                Spacer()
                Button("完整日志") { showFullLog = true }
                    .font(.system(size: 14))
                    .foregroundStyle(Color.brandBlue)
                Button("清空") { engine.clearLogs() }
                    .font(.system(size: 14))
                    .foregroundStyle(Color.errorRed)
            }

            if engine.logs.isEmpty {
                Text("等待操作...")
                    .font(.system(size: 14))
                    .foregroundStyle(Color.textSecondary)
            } else {
                ForEach(engine.logs.suffix(3)) { entry in
                    logLine(entry)
                }
                Text("前台仅显示最近 3 条，完整记录点「完整日志」查看")
                    .font(.system(size: 12))
                    .foregroundStyle(Color.textSecondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .androidCard()
    }

    private func logLine(_ entry: SyncLogEntry) -> some View {
        HStack(alignment: .top, spacing: 7) {
            Text(entry.time, style: .time)
                .font(.system(size: 12))
                .foregroundStyle(Color.textSecondary)
            Text(entry.message)
                .font(.system(size: 13))
                .foregroundStyle(logColor(entry.level))
        }
    }

    private func logColor(_ level: SyncLogLevel) -> Color {
        switch level {
        case .success: return .successGreen
        case .skip: return .textSecondary
        case .fail: return .errorRed
        case .info: return .textPrimary
        }
    }

    private func startAllTasks() {
        let enabledTasks = engine.tasks.filter(\.enabled)
        let run = { engine.runAllTasks() }
        if enabledTasks.contains(where: { task in
            let opts = engine.options(for: task)
            return task.targets.count > 1
                || (opts.workoutOnly && opts.workoutTargets.count > 1)
        }) {
            license.checkTrialAndRun(run)
        } else {
            run()
        }
    }
}

// MARK: - Keep 待分享

private struct KeepShareBanner: View {
    @EnvironmentObject private var engine: SyncEngine
    @State private var shareURL: URL?
    @State private var cancelledURL: URL?

    var body: some View {
        Group {
            if let first = engine.keepExportURLs.first {
                VStack(alignment: .leading, spacing: 8) {
                    Text("待分享到 Keep（\(engine.keepExportURLs.count) 个文件）")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundStyle(Color.textPrimary)
                    Text("FIT 文件已生成，还没分享出去。请点分享发到微信 / 文件 App，再去 Keep App 里手动导入。")
                        .font(.system(size: 13))
                        .foregroundStyle(Color.textSecondary)
                    Button("分享 FIT 文件") { shareURL = first }
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(Color.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 11)
                        .background(Color.brandBlue)
                        .clipShape(RoundedRectangle(cornerRadius: 13))
                        .buttonStyle(.plain)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .androidCard()
            }
        }
        .sheet(isPresented: Binding(
            get: { shareURL != nil },
            set: { if !$0 { shareURL = nil } }
        )) {
            if let url = shareURL {
                ActivityShareSheet(url: url) { completed in
                    shareURL = nil
                    if completed {
                        engine.consumeKeepExport(url)
                    } else {
                        cancelledURL = url
                    }
                }
            }
        }
        .alert("分享已取消", isPresented: Binding(
            get: { cancelledURL != nil },
            set: { if !$0 { cancelledURL = nil } }
        )) {
            Button("已分享") {
                if let url = cancelledURL {
                    engine.consumeKeepExport(url)
                }
                cancelledURL = nil
            }
            Button("稍后再说", role: .cancel) { cancelledURL = nil }
        } message: {
            Text("如果已经把 FIT 文件发出去了，点“已分享”；还没分享的话，稍后可以重新分享，再去 Keep App 里手动导入。")
        }
    }
}

// MARK: - 同步任务卡片

private struct SyncTaskCard: View {
    let task: SyncTask
    @ObservedObject var engine: SyncEngine
    @ObservedObject var license: TrialLicense
    let isSelected: Bool
    let onSelect: () -> Void
    let onEdit: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    Text(task.name)
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundStyle(Color.textPrimary)
                    Text("\(sourceNames) → \(task.targets.map(\.displayName).joined(separator: "、"))")
                        .font(.system(size: 14))
                        .foregroundStyle(Color.textSecondary)
                }
                Spacer()
                Button {
                    runTask()
                } label: {
                    Text(engine.isRunning ? "运行中…" : "▶ 运行")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(Color.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(Color.brandBlue)
                        .clipShape(Capsule())
                }
                .buttonStyle(.plain)
                .disabled(engine.isRunning || !task.enabled)
            }

            HStack(spacing: 8) {
                Text(engine.isAutoSync(task) ? "增量·自动" : "增量")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(Color.brandBlue)
                Text(lastRunText)
                    .font(.system(size: 13))
                    .foregroundStyle(Color.textSecondary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.75)
                Spacer()
                Button("📊 详情", action: onEdit)
                    .font(.system(size: 13))
                    .foregroundStyle(Color.brandBlue)
                Button("🗑") { engine.deleteTask(task) }
                    .font(.system(size: 14))
                    .foregroundStyle(Color.errorRed)
            }

            HStack(spacing: 16) {
                Button("编辑", action: onEdit)
                Button("复制") { _ = engine.duplicateTask(task) }
                Button("测试") {
                    Task {
                        let result = await engine.testTask(task)
                        engine.log(result)
                    }
                }
                Spacer()
                Text("同步 \(task.syncCount) 条 · 跳过前 \(task.skipCount) 条")
                    .font(.system(size: 12))
                    .foregroundStyle(Color.textSecondary)
            }
            .font(.system(size: 13))
            .foregroundStyle(Color.brandBlue)
            .buttonStyle(.plain)
        }
        .padding(14)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(isSelected ? Color.brandBlue : Color.divider, lineWidth: isSelected ? 1.5 : 1)
        )
        .contentShape(RoundedRectangle(cornerRadius: 16))
        .onTapGesture { onSelect() }
    }

    /// 多来源任务显示 options.sources 全部来源；旧任务（sources 为空）显示 task.source。
    private var sourceNames: String {
        let sources = engine.options(for: task).sources
        return (sources.isEmpty ? [task.source] : sources)
            .map(\.displayName).joined(separator: "、")
    }

    private var lastRunText: String {
        if let last = engine.lastRuns[task.id], let time = last.time {
            return "最近: \(time.formatted(.dateTime.month(.twoDigits).day(.twoDigits).hour(.twoDigits(amPM: .omitted)).minute(.twoDigits))) 成功\(last.ok) 跳\(last.skip) 败\(last.fail)"
        }
        if let lastRun = task.lastRun {
            return "最近: \(lastRun.formatted(.dateTime.month(.twoDigits).day(.twoDigits).hour(.twoDigits(amPM: .omitted)).minute(.twoDigits)))"
        }
        return "尚未运行"
    }

    /// 运行任务：一对多目标（活动目标或纯课表课表目标 > 1）先验体验码，
    /// 一对一直接跑；验证成功后自动重跑。
    private func runTask() {
        let run = { engine.run(task: task) }
        let opts = engine.options(for: task)
        if task.targets.count > 1 || (opts.workoutOnly && opts.workoutTargets.count > 1) {
            license.checkTrialAndRun(run)
        } else {
            run()
        }
    }
}

// MARK: - 课表 / 时区 / 佳明伪装 / 健康（任务表单与设置页保存卡共用同一套字段）

/// 课表推送目标（固定五家：iGPSPORT 国内/国际、百锐腾、迈金、智骑）。
/// 不按 supportsUpload 过滤——课表推送与活动上传是两条路（如百锐腾活动上传
/// 口径翻转前课表目标也要可选）。
let workoutTargetSources: [DataSource] = [.igpsport, .igpsportIntl, .bryton, .magene, .thinkRider]

/// TaskOptions 里课表/时区/伪装/健康那组字段的界面状态。
/// 保存时 apply(to:) 写回 options；编辑时 init(options:) 回填。
struct TaskExtraOptions {
    var workoutOnly: Bool
    var workoutTargets: Set<String>
    var workoutHistoryDays: Int
    var workoutFutureDays: Int
    /// iGPSPORT 时区修正：0 不调整 / 8 加 8 小时 / -8 减 8 小时。
    var igpTimezoneShift: Int
    var garminFake: Bool
    var garminWellness: Bool
    var garminWellnessDays: Int
    var qiniuCoordinateConvert: Bool

    init(options: TaskOptions) {
        workoutOnly = options.workoutOnly
        workoutTargets = Set(options.workoutTargets.map(\.rawValue))
        // 滑杆范围：历史 0–90 天、未来 1–90 天；回填值先夹进范围，
        // 免得旧数据/默认值越界时滑杆位置对不上显示数字。
        workoutHistoryDays = min(max(options.workoutHistoryDays, 0), 90)
        workoutFutureDays = min(max(options.workoutFutureDays, 1), 90)
        igpTimezoneShift = [0, 8, -8].contains(options.igpTimezoneShift)
            ? options.igpTimezoneShift : 0
        garminFake = options.garminFake
        garminWellness = options.garminWellness
        garminWellnessDays = min(max(options.garminWellnessDays, 1), 90)
        qiniuCoordinateConvert = options.qiniuCoordinateConvert
    }

    var workoutTargetList: [DataSource] {
        workoutTargetSources.filter { workoutTargets.contains($0.rawValue) }
    }

    func apply(to options: inout TaskOptions) {
        options.workoutOnly = workoutOnly
        options.workoutTargets = workoutTargetList
        options.workoutHistoryDays = workoutHistoryDays
        options.workoutFutureDays = workoutFutureDays
        options.igpTimezoneShift = igpTimezoneShift
        options.garminFake = garminFake
        options.garminWellness = garminWellness
        options.garminWellnessDays = garminWellnessDays
        options.qiniuCoordinateConvert = qiniuCoordinateConvert
    }
}

/// 课表/时区/伪装/健康字段组。showWorkout 为真（来源含 Intervals.icu）才显示
/// 纯课表开关与课表目标；时区/伪装/健康常显。
/// 佳明伪装开启时验体验码（门禁五处之一）：无码弹框、开关保持关（回退），
/// 验证通过后自动打开（TrialLicense.checkTrialAndRun）。
struct TaskExtraOptionsView: View {
    @Binding var extra: TaskExtraOptions
    let showWorkout: Bool
    @EnvironmentObject private var license: TrialLicense

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            if showWorkout {
                Toggle("纯课表模式（只推 Intervals.icu 课表，不传活动）",
                       isOn: $extra.workoutOnly)
                VStack(alignment: .leading, spacing: 6) {
                    Text(extra.workoutOnly
                         ? "课表目标（多选，至少选 1 个）"
                         : "附带课表目标（多选，不选则只传活动）")
                        .font(.system(size: 15, weight: .medium))
                    ForEach(workoutTargetSources) { ds in
                        Toggle(ds.displayName, isOn: Binding(
                            get: { extra.workoutTargets.contains(ds.rawValue) },
                            set: { if $0 { extra.workoutTargets.insert(ds.rawValue) }
                                   else { extra.workoutTargets.remove(ds.rawValue) } }))
                    }
                    daysSlider(title: "课表历史", value: $extra.workoutHistoryDays, range: 0...90)
                    daysSlider(title: "课表未来", value: $extra.workoutFutureDays, range: 1...90)
                    Text("迈金 / 智骑课表推送待真机验证。")
                        .font(.caption).foregroundStyle(.secondary)
                }
                Divider()
            }

            VStack(alignment: .leading, spacing: 6) {
                Text("iGPSPORT 时区修正")
                    .font(.system(size: 15, weight: .medium))
                Picker("iGPSPORT 时区修正", selection: $extra.igpTimezoneShift) {
                    Text("不调整").tag(0)
                    Text("+8 小时").tag(8)
                    Text("-8 小时").tag(-8)
                }
                .pickerStyle(.segmented)
                Text("传到 iGPSPORT 显示时间差 8 小时时再选；手动修正优先，不与自动修正叠加。")
                    .font(.caption).foregroundStyle(.secondary)
            }

            Toggle("佳明伪装（伪装佳明设备上传，需体验码）", isOn: Binding(
                get: { extra.garminFake },
                set: { value in
                    if value {
                        // 无码：弹体验码框，开关保持关；验过自动打开。
                        license.checkTrialAndRun { extra.garminFake = true }
                    } else {
                        extra.garminFake = false
                    }
                }))

            Toggle("佳明健康数据同步", isOn: $extra.garminWellness)
            Toggle("迈金七牛直链坐标转换（GCJ-02→WGS-84）", isOn: $extra.qiniuCoordinateConvert)
            if extra.garminWellness {
                Stepper("健康数据同步天数：\(extra.garminWellnessDays) 天（1–90）",
                        value: $extra.garminWellnessDays, in: 1...90)
            }
        }
        .font(.system(size: 15))
    }

    private func daysSlider(title: String, value: Binding<Int>,
                            range: ClosedRange<Int>) -> some View {
        HStack(spacing: 10) {
            Text(title).frame(width: 72, alignment: .leading)
            Slider(value: Binding(
                get: { Double(value.wrappedValue) },
                set: { value.wrappedValue = Int($0) }),
                in: Double(range.lowerBound)...Double(range.upperBound), step: 1)
            .tint(.brandBlue)
            Text("\(value.wrappedValue) 天")
                .font(.system(size: 15, weight: .semibold))
                .foregroundStyle(Color.brandBlue)
                .frame(width: 56)
        }
    }
}

// MARK: - 新建 / 编辑任务表单（多来源 × 多目标；编辑时带入原任务与原开关，保存时保留原 id）

private struct TaskFormSheet: View {
    let existingTask: SyncTask?
    let initialOptions: TaskOptions
    let title: String
    let onSave: (SyncTask, TaskOptions) -> Void

    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject private var license: TrialLicense
    @State private var name = ""
    @State private var sources: Set<String> = []
    @State private var targets: Set<String> = []
    @State private var count = 10
    @State private var skip = 0
    @State private var incremental = true
    @State private var force = false
    @State private var coordinateConvert = false
    @State private var codoonCoordinateConvert = false
    @State private var zeppCoordinateConvert = false
    @State private var autoSync = false
    @State private var extra: TaskExtraOptions

    init(existingTask: SyncTask?, initialOptions: TaskOptions, title: String,
         onSave: @escaping (SyncTask, TaskOptions) -> Void) {
        self.existingTask = existingTask
        self.initialOptions = initialOptions
        self.title = title
        self.onSave = onSave
        _name = State(initialValue: existingTask?.name ?? "")
        // 来源回填：options.sources 非空用它；旧任务 sources 为空时用 task.source。
        let initialSources = initialOptions.sources.isEmpty
            ? (existingTask.map { [$0.source] } ?? [])
            : initialOptions.sources
        _sources = State(initialValue: Set(initialSources.map(\.rawValue)))
        _targets = State(initialValue: Set((existingTask?.targets ?? []).map(\.rawValue)))
        _count = State(initialValue: existingTask?.syncCount ?? 10)
        _skip = State(initialValue: existingTask?.skipCount ?? 0)
        _incremental = State(initialValue: initialOptions.incremental)
        _force = State(initialValue: initialOptions.force)
        _coordinateConvert = State(initialValue: initialOptions.coordinateConvert)
        _codoonCoordinateConvert = State(initialValue: initialOptions.codoonCoordinateConvert)
        _zeppCoordinateConvert = State(initialValue: initialOptions.zeppCoordinateConvert)
        _autoSync = State(initialValue: initialOptions.autoSync)
        _extra = State(initialValue: TaskExtraOptions(options: initialOptions))
    }

    /// 来源：能下载且注册表已接入的平台（待接入的不列出）。
    /// Intervals.icu 是课表来源，即使 supportsDownload 口径尚未翻转也列出。
    private var availableSources: [DataSource] {
        DataSource.allCases.filter {
            ($0.supportsDownload || $0 == .intervalsIcu) && PlatformRegistry.platform(for: $0) != nil
        }
    }

    private var selectedSourceList: [DataSource] {
        DataSource.allCases.filter { sources.contains($0.rawValue) }
    }

    /// 目标：能上传且注册表已接入的平台（待接入的不列出），不含已选来源。
    private var availableTargets: [DataSource] {
        DataSource.allCases.filter {
            $0.supportsUpload && PlatformRegistry.platform(for: $0) != nil
                && !sources.contains($0.rawValue)
        }
    }

    private var selectedTargetList: [DataSource] {
        DataSource.allCases.filter {
            targets.contains($0.rawValue) && !sources.contains($0.rawValue)
        }
    }

    private var canSave: Bool {
        guard !selectedSourceList.isEmpty else { return false }
        // 纯课表模式不传活动：有课表目标即可保存，不要求活动目标。
        if extra.workoutOnly { return !extra.workoutTargetList.isEmpty }
        return !selectedTargetList.isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("任务名称") {
                    TextField("例如：行者 → 佳明中国", text: $name)
                }
                Section("数据来源（多选，至少选 1 个）") {
                    // 选第 2 个来源不额外验码——新建任务入口已验（编辑不验）。
                    ForEach(availableSources) { ds in
                        Toggle(ds.displayName, isOn: Binding(
                            get: { sources.contains(ds.rawValue) },
                            set: { on in
                                if on {
                                    sources.insert(ds.rawValue)
                                    targets.remove(ds.rawValue)
                                } else {
                                    sources.remove(ds.rawValue)
                                    // 来源里没了 Intervals.icu，课表字段一并清掉，
                                    // 免得保存出一个看不见的纯课表/附带课表配置。
                                    if ds == .intervalsIcu {
                                        extra.workoutOnly = false
                                        extra.workoutTargets = []
                                    }
                                }
                            }))
                    }
                }
                Section("同步目标（多选）") {
                    ForEach(availableTargets) { ds in
                        Toggle(ds.displayName + (ds.isSemiAutoUpload ? "（半自动导入）" : ""),
                               isOn: Binding(
                                get: { targets.contains(ds.rawValue) },
                                set: { if $0 { if targets.isEmpty { targets.insert(ds.rawValue) } else { license.checkTrialAndRun { targets.insert(ds.rawValue) } } } else { targets.remove(ds.rawValue) } }))
                    }
                    if extra.workoutOnly {
                        Text("纯课表模式下活动目标可不选；选了也不会传活动，只推课表。")
                            .font(.caption).foregroundStyle(.secondary)
                    }
                }
                Section("课表 / 时区 / 佳明") {
                    TaskExtraOptionsView(extra: $extra,
                                         showWorkout: sources.contains(DataSource.intervalsIcu.rawValue))
                }
                Section("数量") {
                    Stepper("同步数量：\(count) 条（1–1000）", value: $count, in: 1...1000)
                    Stepper("跳过条数：\(skip) 条（0–10000）", value: $skip, in: 0...10000)
                    Toggle("增量同步（自动跳过已同步过的活动）", isOn: $incremental)
                    Toggle("强制重传（忽略已同步记忆）", isOn: $force)
                    Toggle("迈金坐标转换（GCJ-02 → WGS-84）", isOn: $coordinateConvert)
                    Toggle("咕咚坐标转换（GCJ-02 → WGS-84）", isOn: $codoonCoordinateConvert)
                    Toggle("Zepp 坐标转换（GCJ-02 → WGS-84）", isOn: $zeppCoordinateConvert)
                    Toggle("自动同步（后台，iOS 系统调度，不保证准时）", isOn: Binding(get: { autoSync }, set: { value in if value { license.checkTrialAndRun { autoSync = true } } else { autoSync = false } }))
                }
            }
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("取消") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("保存") {
                        let sourceList = selectedSourceList
                        guard let firstSource = sourceList.first, canSave else { return }
                        let targetList = selectedTargetList
                        let defaultName = "\(sourceList.map(\.displayName).joined(separator: "、"))→"
                            + (extra.workoutOnly
                               ? "课表\(extra.workoutTargetList.count) 个目标"
                               : "\(targetList.count) 个目标")
                        let task = SyncTask(
                            id: existingTask?.id ?? UUID(),
                            name: name.isEmpty ? defaultName : name,
                            // SyncTask.source 仍是单值：存第一个来源，
                            // 全部来源在 options.sources 里，引擎按它跑多来源。
                            source: firstSource,
                            targets: targetList,
                            syncCount: count, skipCount: skip,
                            enabled: existingTask?.enabled ?? true,
                            lastRun: existingTask?.lastRun)
                        var options = TaskOptions()
                        options.sources = sourceList
                        options.incremental = incremental
                        options.force = force
                        options.coordinateConvert = coordinateConvert
                        options.codoonCoordinateConvert = codoonCoordinateConvert
                        options.zeppCoordinateConvert = zeppCoordinateConvert
                        options.autoSync = autoSync
                        extra.apply(to: &options)
                        onSave(task, options)
                        dismiss()
                    }
                    .disabled(!canSave)
                }
            }
        }
    }
}

// MARK: - 系统分享（Keep 半自动导入：把 FIT 文件交到用户手里）

/// UIActivityViewController 包装：分享完成返回 true，用户取消返回 false。
struct ActivityShareSheet: UIViewControllerRepresentable {
    let url: URL
    let onDone: (Bool) -> Void

    func makeUIViewController(context: Context) -> UIActivityViewController {
        let controller = UIActivityViewController(activityItems: [url], applicationActivities: nil)
        controller.completionWithItemsHandler = { _, completed, _, _ in
            onDone(completed)
        }
        return controller
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

// MARK: - 完整日志（暂停滚动 / 清空 / 复制）

private struct FullLogSheet: View {
    @ObservedObject var engine: SyncEngine
    @Environment(\.dismiss) private var dismiss
    @State private var pauseScroll = false
    @State private var copied = false

    var body: some View {
        NavigationStack {
            VStack {
                ScrollViewReader { proxy in
                    ScrollView {
                        LazyVStack(alignment: .leading, spacing: 6) {
                            ForEach(engine.logs) { entry in
                                HStack(alignment: .top, spacing: 6) {
                                    Text(entry.time, style: .time)
                                        .font(.caption2).foregroundStyle(.tertiary)
                                    Text(entry.message).font(.caption)
                                }
                                .id(entry.id)
                            }
                        }
                        .padding()
                    }
                    .onChange(of: engine.logs.count) { _, _ in
                        guard !pauseScroll, let last = engine.logs.last else { return }
                        withAnimation { proxy.scrollTo(last.id, anchor: .bottom) }
                    }
                }
                HStack(spacing: 12) {
                    Toggle("暂停滚动", isOn: $pauseScroll)
                    Spacer()
                    Button(copied ? "已复制" : "复制日志") {
                        UIPasteboard.general.string = engine.logs
                            .map { "\($0.time) \($0.message)" }.joined(separator: "\n")
                        copied = true
                    }
                    Button("清空") { engine.clearLogs() }
                        .foregroundStyle(.red)
                }
                .font(.subheadline)
                .padding()
            }
            .navigationTitle("完整日志")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("关闭") { dismiss() }
                }
            }
        }
    }
}
