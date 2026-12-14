// 待真机验证
// 轨迹合并：多选本地活动，合并成一条；透明贴纸导出。对应安卓 ui/MergeFragment +
// merge/TrackMerger.java + StickerCore.java。
//
// 体验码门禁：入口在关于页，点入口时先验码（TrialLicense.checkTrialAndRun），
// 有码才进本页；本页内部不再重复验码。
//
// 合并实现（与安卓 v9.6.9 TrackMerger.mergePointGroups / mergeSegments 同款口径）：
// - 每段的里程 / 计时 / 爬升 / 下降 / 卡路里取各段码表原值求和，不现算：
//   FIT 段取 session 的 total_distance / total_timer_time / 爬升 / 卡路里 / file_id
//   （FitParser 的 FitSummary）；GPX 段取记录中心的距离/时长，爬升取记录中心原值，
//   没有才按 8 米基准法从轨迹点算（安卓 TrackMerger 同款去噪口径）。
// - 运动类型跟着原活动走：取时间最早那段的 sport（FIT session sport / GPX <name>/<type> 猜，
//   猜不到看记录中心 sportType），跑步合并出来就是跑步 FIT，sub_sport 骑行 7 / 跑步 2 / 徒步 3。
// - 按天自动分圈：每段开头必是圈起点，一天内跨过午夜也切圈；lap 起点下标 + 每圈爬升/下降
//   传给 FitBuilder（FitBuildOptions.lapStarts/lapAscents/lapDescents）。
// - 保留原始时间戳，不做时间压缩；无时间戳的点按上一毫秒 +1 补，时间不单调递增的点丢弃
//   （安卓 mergeSegments 同款）。
// - 贴纸导出：SwiftUI + ImageRenderer 画一张真透明底小卡片（不画任何底色，
//   卡片上用 Canvas 画合并轨迹线），导出 PNG 分享。
// - 标题可编辑（GPX 内部标题、贴纸、上传标题都跟它走）；列表可搜索筛选；
// - 合并结果可直接选目标上传（复用 SyncEngine.reupload，多目标验码，
//   Keep 半自动导入不列、走分享 FIT 手动导入）。

import SwiftUI

struct MergeView: View {
    @EnvironmentObject private var engine: SyncEngine
    @EnvironmentObject private var license: TrialLicense
    @State private var selectedIds: Set<String> = []
    @State private var searchText = ""
    @State private var mergeTitle = "合并轨迹"
    @State private var mergedResult: String?
    @State private var mergedGPXURL: URL?
    @State private var mergedFITURL: URL?
    @State private var stickerImage: UIImage?
    @State private var busy = false
    // 合并产物（上传/贴纸重渲染用）：合并点列、统计、运动类型。
    @State private var mergedPoints: [TrackPoint] = []
    @State private var mergedSport: FitSport = .cycling
    @State private var mergedDistanceKm: Double = 0
    @State private var mergedDurationSec: Int = 0
    @State private var mergedElevationM: Double = 0
    @State private var mergedDate = Date()
    @State private var mergedCount = 0
    @State private var mergedLapCount = 0
    @State private var mergedStamp = 0
    // 合并后直接上传：所选目标与逐条结果。
    @State private var uploadTargets: Set<String> = []
    @State private var uploadBusy = false
    @State private var uploadResults: [String] = []

    private var filteredActivities: [DownloadedActivity] {
        guard !searchText.isEmpty else { return engine.downloadedActivities }
        return engine.downloadedActivities.filter {
            $0.title.localizedCaseInsensitiveContains(searchText)
                || $0.platformDisplayName.localizedCaseInsensitiveContains(searchText)
                || $0.sportType.localizedCaseInsensitiveContains(searchText)
        }
    }

    /// 合并结果能直接上传的目标：能上传且注册表已接入；Keep 半自动导入不列
    /// （走下方分享 FIT 手动导入，与记录中心重新上传同一口径）。
    private var uploadableTargets: [DataSource] {
        DataSource.allCases.filter {
            $0.supportsUpload && !$0.isSemiAutoUpload
                && PlatformRegistry.platform(for: $0) != nil
        }
    }

    private var selectedActivities: [DownloadedActivity] {
        engine.downloadedActivities
            .filter { selectedIds.contains($0.id) }
            .sorted { $0.startTimeMs < $1.startTimeMs }
    }

    var body: some View {
        VStack(spacing: 0) {
            if engine.downloadedActivities.isEmpty {
                ContentUnavailableView(
                    "还没有本地活动",
                    systemImage: "square.stack.3d.up",
                    description: Text("先在同步页同步几条活动，再回来选它们合并。"))
            } else {
                List(filteredActivities) { activity in
                    HStack {
                        Image(systemName: selectedIds.contains(activity.id)
                              ? "checkmark.circle.fill" : "circle")
                            .foregroundStyle(selectedIds.contains(activity.id) ? Color.brandBlue : Color.gray)
                        VStack(alignment: .leading, spacing: 2) {
                            Text(activity.title).font(.headline).lineLimit(1)
                            Text("\(activity.platformDisplayName) · \(activity.startDate, style: .date) · \(String(format: "%.2f", activity.distanceKm)) 公里 · \(activity.fileName.hasSuffix(".fit") ? "FIT" : "GPX")")
                                .font(.caption).foregroundStyle(.secondary)
                        }
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        if selectedIds.contains(activity.id) {
                            selectedIds.remove(activity.id)
                        } else {
                            selectedIds.insert(activity.id)
                        }
                    }
                }
                .listStyle(.plain)
            }

            ScrollView {
            VStack(spacing: 10) {
                HStack(spacing: 8) {
                    Text("合并标题").font(.caption).foregroundStyle(.secondary)
                    TextField("合并轨迹", text: $mergeTitle)
                        .textFieldStyle(.roundedBorder)
                        .font(.subheadline)
                }
                Text("已选 \(selectedIds.count) 条（至少选 2 条）")
                    .font(.caption).foregroundStyle(.secondary)
                Button(busy ? "正在合并…" : "合并成一条") { merge() }
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(selectedIds.count >= 2 ? Color.brandBlue : Color.gray)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .disabled(selectedIds.count < 2 || busy)
                if let mergedResult {
                    Text(mergedResult)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                if let mergedGPXURL {
                    ShareLink(item: mergedGPXURL, preview: SharePreview("合并后的轨迹（GPX）", image: Image(systemName: "map"))) {
                        Label("分享 / 保存合并后的 GPX 文件", systemImage: "square.and.arrow.up")
                    }
                    .font(.subheadline)
                }
                if let mergedFITURL {
                    ShareLink(item: mergedFITURL, preview: SharePreview("合并后的轨迹（FIT）", image: Image(systemName: "map"))) {
                        Label("分享 / 保存合并后的 FIT 文件", systemImage: "square.and.arrow.up")
                    }
                    .font(.subheadline)
                }
                if let stickerImage {
                    ShareLink(item: Image(uiImage: stickerImage),
                              preview: SharePreview("轨迹贴纸", image: Image(uiImage: stickerImage))) {
                        Label("分享透明贴纸（PNG）", systemImage: "square.and.arrow.up")
                    }
                    .font(.subheadline)
                }
                if mergedFITURL != nil {
                    uploadSection
                }
            }
            .padding()
            }
            .frame(maxHeight: 460)
            .background(Color(.secondarySystemBackground))
        }
        .scrollContentBackground(.hidden)
        .background(Color.appBackground)
        .toolbar(.visible, for: .navigationBar)
        .navigationTitle("轨迹合并")
        .navigationBarTitleDisplayMode(.inline)
        .searchable(text: $searchText, prompt: "搜索标题 / 平台 / 运动类型")
        .onChange(of: mergeTitle) { _, _ in
            // 标题改了：贴纸重渲染、GPX 内部标题重写（FIT 无标题字段，
            // 上传标题在上传时取当前标题）。
            guard !mergedPoints.isEmpty else { return }
            stickerImage = makeStickerImage()
            if let mergedGPXURL {
                try? GpxBuilder.buildData(points: mergedPoints,
                                          title: effectiveTitle,
                                          sport: mergedSport).write(to: mergedGPXURL)
            }
        }
    }

    private var effectiveTitle: String {
        let trimmed = mergeTitle.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.isEmpty ? "合并轨迹" : trimmed
    }

    // MARK: 合并结果直接上传（多目标验码；一对一不验）

    private var uploadSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("合并结果直接上传到（多选）")
                .font(.subheadline.bold())
            Text("Keep 是半自动导入，不在这里上传：用上方分享 FIT 文件，再去 Keep App 手动导入。")
                .font(.caption).foregroundStyle(.secondary)
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(uploadableTargets) { ds in
                        Button(ds.displayName) {
                            if uploadTargets.contains(ds.rawValue) {
                                uploadTargets.remove(ds.rawValue)
                            } else {
                                uploadTargets.insert(ds.rawValue)
                            }
                        }
                        .font(.subheadline)
                        .padding(.horizontal, 12).padding(.vertical, 6)
                        .background(uploadTargets.contains(ds.rawValue)
                                    ? Color.brandBlue : Color(.secondarySystemBackground))
                        .foregroundStyle(uploadTargets.contains(ds.rawValue) ? .white : .primary)
                        .clipShape(Capsule())
                    }
                }
            }
            Button(uploadBusy ? "正在上传…" : "上传到所选目标") { startUpload() }
                .font(.headline)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 11)
                .background(uploadTargets.isEmpty ? Color.gray : Color.brandBlue)
                .foregroundStyle(.white)
                .clipShape(RoundedRectangle(cornerRadius: 12))
                .disabled(uploadTargets.isEmpty || uploadBusy)
            ForEach(Array(uploadResults.enumerated()), id: \.offset) { _, line in
                Text(line).font(.caption).foregroundStyle(.secondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func startUpload() {
        let targets = uploadableTargets.filter { uploadTargets.contains($0.rawValue) }
        guard !targets.isEmpty else { return }
        // 多目标验码（入口已验过一次，这里按一对多口径再确认；一对一不验）。
        if targets.count > 1 && !license.isAllowed {
            license.checkTrialAndRun { Task { await performUpload(targets: targets) } }
        } else {
            Task { await performUpload(targets: targets) }
        }
    }

    /// 复用引擎 reupload：把合并 FIT 当一条本地活动逐个目标传，
    /// 逐条按引擎日志记结果（与记录中心重新上传同一口径）。
    private func performUpload(targets: [DataSource]) async {
        guard let fitURL = mergedFITURL else { return }
        await MainActor.run { uploadBusy = true; uploadResults = [] }
        let activity = DownloadedActivity(
            id: "merged_\(mergedStamp)",
            platformRawValue: "merged",
            title: effectiveTitle,
            sportType: mergedSport == .running ? "running"
                : mergedSport == .hiking ? "hiking" : "cycling",
            startTimeMs: Int64(mergedDate.timeIntervalSince1970 * 1000),
            distanceKm: mergedDistanceKm,
            durationSec: mergedDurationSec,
            fileName: fitURL.lastPathComponent,
            elevationGainM: mergedElevationM > 0 ? mergedElevationM : nil,
            avgSpeedKmh: nil)
        var lines: [String] = []
        for target in targets {
            guard let platform = PlatformRegistry.platform(for: target) else {
                lines.append("❌ \(target.displayName) 待接入，无法上传")
                continue
            }
            guard await platform.isLoggedIn() else {
                lines.append("❌ 未登录\(target.displayName)，请先去登录页登录再回来上传")
                continue
            }
            let beforeCount = engine.logs.count
            await engine.reupload(activity: activity, to: [target])
            let newLogs = Array(engine.logs.dropFirst(beforeCount))
            if let line = newLogs.last(where: { $0.message.contains(target.displayName) }) {
                lines.append(line.message)
            } else {
                lines.append("❌ 上传到\(target.displayName)结束，但没有收到明确结果，请去同步页查看运行日志")
            }
            await MainActor.run { uploadResults = lines }
        }
        await MainActor.run { uploadBusy = false; uploadResults = lines }
    }

    @MainActor
    private func makeStickerImage() -> UIImage? {
        let sportNameCN = mergedSport == .running ? "跑步"
            : mergedSport == .hiking ? "徒步" : "骑行"
        return StickerCardView(
            title: effectiveTitle,
            distanceKm: mergedDistanceKm, durationSec: mergedDurationSec,
            date: mergedDate, activityCount: mergedCount, sportName: sportNameCN,
            lapCount: mergedLapCount, points: mergedPoints).renderedImage()
    }

    // MARK: 合并（安卓 TrackMerger 口径）

    /// 一段待合并的活动：轨迹点 + 各段码表原值（里程/计时/爬升/下降/卡路里/file_id）。
    private struct SegmentData {
        var points: [TrackPoint]
        var sport: FitSport
        var subSport: FitSport.SubSport
        var distanceMeters: Double
        var timerSeconds: Int64
        var calories: Int
        var ascentMeters: Double
        var descentMeters: Double
        var manufacturer: Int
        var product: Int
        var serialNumber: UInt32
        var firstTimestamp: TimeInterval
    }

    private func merge() {
        busy = true
        mergedResult = nil
        mergedGPXURL = nil
        mergedFITURL = nil
        stickerImage = nil
        mergedPoints = []
        uploadResults = []
        let title = effectiveTitle
        Task {
            var segments: [SegmentData] = []
            var skippedNotes: [String] = []
            for activity in selectedActivities {
                guard let data = engine.localFileData(for: activity) else {
                    skippedNotes.append("「\(activity.title)」文件读不出来，已跳过")
                    continue
                }
                do {
                    if FitParser.isFit(data) {
                        let fit = try FitParser.parse(data)
                        let s = fit.summary
                        let sport = sportOf(summarySport: s.sport, title: activity.title, sportType: activity.sportType)
                        // 爬升/下降取 session 原值；原值是 0 时才按 8 米基准法从点列算（安卓同款去噪）。
                        let computed = ascentDescent(points: fit.points)
                        segments.append(SegmentData(
                            points: fit.points, sport: sport, subSport: subSportOf(sport),
                            distanceMeters: s.totalDistanceMeters > 0 ? s.totalDistanceMeters : activity.distanceKm * 1000,
                            timerSeconds: s.timerSeconds > 0 ? s.timerSeconds : Int64(activity.durationSec),
                            calories: s.totalCalories,
                            ascentMeters: s.ascentMeters > 0 ? Double(s.ascentMeters) : computed.ascent,
                            descentMeters: s.descentMeters > 0 ? Double(s.descentMeters) : computed.descent,
                            manufacturer: s.manufacturer, product: s.product, serialNumber: s.serialNumber,
                            firstTimestamp: fit.points.first(where: { $0.timestamp > 0 })?.timestamp ?? 0))
                    } else {
                        let gpx = try GpxParser.parse(data)
                        let sport = gpx.sport ?? sportOf(summarySport: -1, title: activity.title, sportType: activity.sportType)
                        let computed = ascentDescent(points: gpx.points)
                        segments.append(SegmentData(
                            points: gpx.points, sport: sport, subSport: subSportOf(sport),
                            distanceMeters: activity.distanceKm * 1000,
                            timerSeconds: Int64(activity.durationSec),
                            calories: gpx.meta.calories,
                            ascentMeters: (activity.elevationGainM ?? 0) > 0 ? (activity.elevationGainM ?? 0) : computed.ascent,
                            descentMeters: computed.descent,
                            manufacturer: 255, product: 1, serialNumber: 0,
                            firstTimestamp: gpx.points.first(where: { $0.timestamp > 0 })?.timestamp ?? 0))
                    }
                } catch {
                    skippedNotes.append("「\(activity.title)」解析失败，已跳过（\(error.localizedDescription)）")
                }
            }
            // 段按开始时间排序（无时间的段排最后），空段丢掉。
            segments = segments.filter { !$0.points.isEmpty }.sorted {
                if $0.firstTimestamp == 0 || $1.firstTimestamp == 0 { return $0.firstTimestamp > $1.firstTimestamp }
                return $0.firstTimestamp < $1.firstTimestamp
            }
            guard !segments.isEmpty else {
                await MainActor.run {
                    busy = false
                    mergedResult = "没有可合并的轨迹点。" + skippedNotes.joined(separator: "；")
                }
                return
            }
            // 拼点列：保留原始时间戳；无时间戳的点按上一毫秒 +1 补；时间不单调递增的点丢弃。
            // lap 起点：每段开头必是圈起点；同一段内跨过午夜（本地日期变了）也切一圈。
            var points: [TrackPoint] = []
            var lapStarts: [Int] = [0]
            var keptSegments: [SegmentData] = []
            var lastTs: TimeInterval = -1
            var lastDay: DateComponents?
            let calendar = Calendar.current
            for segment in segments {
                var firstInSegment = true
                for var point in segment.points {
                    let newTs: TimeInterval
                    if point.timestamp > 0 {
                        newTs = point.timestamp
                    } else {
                        newTs = lastTs < 0 ? 1 : lastTs + 1
                    }
                    guard newTs > lastTs else { continue }
                    let day = calendar.dateComponents([.year, .month, .day], from: Date(timeIntervalSince1970: newTs))
                    if firstInSegment {
                        if !points.isEmpty { lapStarts.append(points.count) }
                        keptSegments.append(segment)
                        firstInSegment = false
                    } else if let prev = lastDay, prev != day {
                        lapStarts.append(points.count)
                    }
                    lastDay = day
                    point.timestamp = newTs
                    points.append(point)
                    lastTs = newTs
                }
            }
            guard !points.isEmpty else {
                await MainActor.run {
                    busy = false
                    mergedResult = "合并后没有有效轨迹点。" + skippedNotes.joined(separator: "；")
                }
                return
            }
            // 总量全部取各段码表原值求和（不是现算的）。
            let totalDistanceM = keptSegments.reduce(0) { $0 + $1.distanceMeters }
            let totalTimerSec = keptSegments.reduce(Int64(0)) { $0 + $1.timerSeconds }
            let totalCalories = keptSegments.reduce(0) { $0 + $1.calories }
            let totalAscent = keptSegments.reduce(0) { $0 + $1.ascentMeters }
            let totalDescent = keptSegments.reduce(0) { $0 + $1.descentMeters }
            // 运动类型跟着原活动走：时间最早且实际贡献了点的那段。
            let firstSegment = keptSegments.first ?? segments[0]
            let sport = firstSegment.sport
            let subSport = firstSegment.subSport
            // 每圈爬升/下降（8 米基准法，圈内重算，与各段原值口径一致）。
            let lapRanges: [Range<Int>] = lapStarts.enumerated().map { idx, s in
                s..<(idx + 1 < lapStarts.count ? lapStarts[idx + 1] : points.count)
            }
            var lapAscents: [Double] = []
            var lapDescents: [Double] = []
            for range in lapRanges {
                let stat = ascentDescent(points: Array(points[range]))
                lapAscents.append(stat.ascent)
                lapDescents.append(stat.descent)
            }
            let stamp = Int(Date().timeIntervalSince1970)
            let gpxURL = engine.activitiesDirectory.appendingPathComponent("merged_\(stamp).gpx")
            let fitURL = engine.activitiesDirectory.appendingPathComponent("merged_\(stamp).fit")
            do {
                try GpxBuilder.buildData(points: points, title: title, sport: sport).write(to: gpxURL)
                var options = FitBuildOptions()
                options.manufacturer = firstSegment.manufacturer
                options.product = firstSegment.product
                options.serialNumber = firstSegment.serialNumber
                options.timerSeconds = totalTimerSec
                options.totalCalories = totalCalories
                options.overrideDistanceMeters = totalDistanceM
                options.overrideAscentMeters = totalAscent
                options.overrideDescentMeters = totalDescent
                options.lapStarts = lapStarts
                options.lapAscents = lapAscents
                options.lapDescents = lapDescents
                let fitData = FitBuilder.build(points: points, sport: sport, subSport: subSport, options: options)
                try fitData.write(to: fitURL)
            } catch {
                await MainActor.run {
                    busy = false
                    mergedResult = "保存合并文件失败：\(error.localizedDescription)"
                }
                return
            }
            // 真透明贴纸：不画任何底色，运动类型跟着原活动走，轨迹线画在卡片上。
            let sportNameCN = sport == .running ? "跑步" : sport == .hiking ? "徒步" : "骑行"
            let sticker = StickerCardView(
                title: title,
                distanceKm: totalDistanceM / 1000, durationSec: Int(totalTimerSec),
                date: selectedActivities.first?.startDate ?? Date(),
                activityCount: keptSegments.count, sportName: sportNameCN,
                lapCount: lapRanges.count, points: points)
            let renderedSticker = await MainActor.run { sticker.renderedImage() }
            await MainActor.run {
                busy = false
                stickerImage = renderedSticker
                mergedPoints = points
                mergedSport = sport
                mergedDistanceKm = totalDistanceM / 1000
                mergedDurationSec = Int(totalTimerSec)
                mergedElevationM = totalAscent
                mergedDate = selectedActivities.first?.startDate ?? Date()
                mergedCount = keptSegments.count
                mergedLapCount = lapRanges.count
                mergedStamp = stamp
                mergedGPXURL = gpxURL
                mergedFITURL = fitURL
                var text = "已合并 \(keptSegments.count) 条\(sportNameCN)活动（\(points.count) 个轨迹点），按天分了 \(lapRanges.count) 圈；总距离 \(String(format: "%.2f", totalDistanceM / 1000)) 公里，总计时 \(formattedDuration(Int(totalTimerSec)))，爬升 \(String(format: "%.0f", totalAscent)) 米，卡路里 \(totalCalories) 千卡（各段码表原值求和）。"
                if !skippedNotes.isEmpty { text += "\n" + skippedNotes.joined(separator: "\n") }
                mergedResult = text
                engine.log("已合并 \(keptSegments.count) 条\(sportNameCN)活动为一条（\(points.count) 个轨迹点，分 \(lapRanges.count) 圈）", level: .success)
            }
        }
    }

    private func formattedDuration(_ seconds: Int) -> String {
        let h = seconds / 3600, m = (seconds % 3600) / 60
        if h > 0 { return "\(h)小时\(m)分" }
        return "\(m)分"
    }

    /// FIT session sport → FitSport；未知时从标题 / 记录中心 sportType 猜，猜不到按骑行兜底。
    private func sportOf(summarySport: Int, title: String, sportType: String) -> FitSport {
        if let sport = FitSport(rawValue: summarySport) { return sport }
        if let detected = FitSport.detect(fromName: title) { return detected.sport }
        if let detected = FitSport.detect(fromName: sportType) { return detected.sport }
        switch sportType.lowercased() {
        case "running": return .running
        case "hiking": return .hiking
        case "walking": return .walking
        case "swimming": return .swimming
        default: return .cycling
        }
    }

    /// 安卓 saveMerge 同款 sub_sport：骑行 7（road）、跑步 2（street）、徒步 3（trail）。
    private func subSportOf(_ sport: FitSport) -> FitSport.SubSport {
        switch sport {
        case .cycling: return .road
        case .running: return .street
        case .hiking: return .trail
        default: return .generic
        }
    }

    /// 爬升/下降：海拔基准只在单点变化 ≥8 米时更新（安卓 TrackMerger 同款去噪口径）。
    private func ascentDescent(points: [TrackPoint]) -> (ascent: Double, descent: Double) {
        var ascent = 0.0, descent = 0.0
        var base: Double?
        for point in points where point.ele > 0 {
            guard let b = base else { base = point.ele; continue }
            let delta = point.ele - b
            if delta >= 8 {
                ascent += delta
                base = point.ele
            } else if delta <= -8 {
                descent += -delta
                base = point.ele
            }
        }
        return (ascent, descent)
    }
}

// MARK: - 真透明贴纸卡片

/// 贴纸不画任何底色（之前是 85% 不透明白底卡片）；ImageRenderer 设为不透明 = false，
/// 导出的 PNG 背景就是透明的，贴到照片上不会盖住一块白底。
private struct StickerCardView: View {
    let title: String
    let distanceKm: Double
    let durationSec: Int
    let date: Date
    let activityCount: Int
    let sportName: String
    let lapCount: Int
    let points: [TrackPoint]

    var body: some View {
        VStack(spacing: 4) {
            Text(title).font(.headline)
            trackLine
            Text(String(format: "%.2f 公里", distanceKm))
                .font(.system(size: 34, weight: .bold))
            Text("\(formattedDuration(durationSec)) · \(activityCount) 条活动合并 · \(lapCount) 圈")
                .font(.caption)
            Text(date, style: .date).font(.caption2)
            Text("鸡翅幸哲迈进Ob").font(.caption2)
        }
        .padding(.horizontal, 24)
        .padding(.vertical, 16)
        // 注意：这里故意不加 .background，透明底就靠这个。
    }

    /// 合并轨迹线（Canvas polyline）：经纬度等比缩放进卡片，经度按纬度余弦修正；
    /// 点太多时抽稀到约 2000 点再画，形状不变、渲染不卡。
    @ViewBuilder
    private var trackLine: some View {
        let coords = points.filter { $0.hasCoordinate }
        if coords.count > 1 {
            Canvas { context, size in
                let stride = max(1, coords.count / 2000)
                let sampled = Swift.stride(from: 0, to: coords.count, by: stride)
                    .map { coords[$0] }
                guard let minLat = sampled.map(\.lat).min(),
                      let maxLat = sampled.map(\.lat).max(),
                      let minLon = sampled.map(\.lon).min(),
                      let maxLon = sampled.map(\.lon).max() else { return }
                let cosLat = CGFloat(max(0.2, cos((minLat + maxLat) / 2 * .pi / 180)))
                let spanX = max(CGFloat(maxLon - minLon) * cosLat, 0.0001)
                let spanY = max(CGFloat(maxLat - minLat), 0.0001)
                let pad: CGFloat = 8
                let scale = min((size.width - pad * 2) / spanX,
                                (size.height - pad * 2) / spanY)
                let offsetX = (size.width - spanX * scale) / 2
                let offsetY = (size.height - spanY * scale) / 2
                var path = Path()
                for (index, point) in sampled.enumerated() {
                    let x = offsetX + CGFloat(point.lon - minLon) * cosLat * scale
                    let y = offsetY + CGFloat(maxLat - point.lat) * scale
                    if index == 0 { path.move(to: CGPoint(x: x, y: y)) }
                    else { path.addLine(to: CGPoint(x: x, y: y)) }
                }
                context.stroke(path, with: .color(.brandBlue),
                               style: StrokeStyle(lineWidth: 3, lineCap: .round, lineJoin: .round))
            }
            .frame(width: 260, height: 150)
        }
    }

    private func formattedDuration(_ seconds: Int) -> String {
        let h = seconds / 3600, m = (seconds % 3600) / 60
        if h > 0 { return "\(h)小时\(m)分" }
        return "\(m)分钟"
    }

    /// 渲染为透明底 PNG（ImageRenderer，iOS 16+）。
    @MainActor
    func renderedImage() -> UIImage? {
        let renderer = ImageRenderer(content: body)
        renderer.isOpaque = false
        renderer.scale = 3
        return renderer.uiImage
    }
}
