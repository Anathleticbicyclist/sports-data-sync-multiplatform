// 待真机验证
// 热力图：把本地轨迹画在 MapKit 地图底图上，颜色按重叠次数算，线宽 1–5 可调。
// 对应安卓 heatmap/HeatmapActivity + HeatmapEngine（地图瓦片底图 + 按次数叠加热力）。
//
// 体验码门禁：热力图入口不验码（与临时码表同一口径），直接进本页。
// 平台/日期筛选只影响本页显示与导出图，不改本地数据。
// 导出 PNG：ImageRenderer 渲染轨迹线图（Canvas 按重叠次数上色）分享；
// 导出图不含 MapKit 地图底图，界面文案如实标注，不冒充地图截图。
//
// 画法说明：
// - 轨迹点从本地文件里取：GPX 用 GpxParser.parse，FIT 用 FitParser.parse，
//   都是骨架组 Core 的真实解析器。
// - 底图是 MapKit（MKMapView，系统地图瓦片），轨迹按真实经纬度画在地图上，
//   地图自己处理经纬比例，不再用灰底画布自己换算。
// - 颜色按重叠次数算：把地图切成约 100 米一格的格子，数每个格子被几条不同轨迹
//   走过；每段路的颜色取它两端格子的最大次数——1 次蓝、2 次绿、3 次黄、4 次橙、
//   5 次及以上红（与下方图例一一对应）。同一段路被走得越多，颜色越靠红
//   （蓝→绿→黄→橙→红是色相递进，不是亮度递进：黄色比蓝绿亮）。
// - 线宽档位 1–5 映射到地图上线宽：档位越小线越细；缩放不改变线宽档位。

import MapKit
import SwiftUI

struct HeatmapView: View {
    @EnvironmentObject private var engine: SyncEngine
    @State private var lineWidth: Double = 2
    @State private var allTracks: [HeatTrack] = []
    @State private var tracks: [[TrackPoint]] = []
    @State private var segments: [HeatSegment] = []
    @State private var region: MKCoordinateRegion?
    @State private var loadNote = ""
    @State private var selectedPlatform: String? = nil
    @State private var dateFilter: DateFilter = .all
    @State private var exportImage: UIImage?

    enum DateFilter: String, CaseIterable {
        case all = "全部"
        case month = "近 30 天"
        case quarter = "近 90 天"
        case year = "近 1 年"

        var cutoff: Date? {
            switch self {
            case .all: return nil
            case .month: return Date(timeIntervalSinceNow: -30 * 86_400)
            case .quarter: return Date(timeIntervalSinceNow: -90 * 86_400)
            case .year: return Date(timeIntervalSinceNow: -365 * 86_400)
            }
        }
    }

    /// 一条已加载轨迹 + 筛选用元数据（平台、开始时间）。
    struct HeatTrack {
        var platformRawValue: String
        var startDate: Date
        var points: [TrackPoint]
    }

    private var platforms: [String] {
        Array(Set(allTracks.map(\.platformRawValue))).sorted()
    }

    var body: some View {
        ScrollView {
        VStack(spacing: 12) {
            filterBar
            heatmapMap
            controls
            exportSection
            Text(loadNote).font(.caption).foregroundStyle(.secondary)
        }
        }
        .padding()
        .background(Color.appBackground)
        .toolbar(.visible, for: .navigationBar)
        .navigationTitle("热力图")
        .navigationBarTitleDisplayMode(.inline)
        .task { loadTracks() }
    }

    // MARK: 地图底图 + 热力轨迹
    private var heatmapMap: some View {
        HeatmapMapView(segments: segments, lineWidth: CGFloat(lineWidth), region: region)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .frame(maxWidth: .infinity, minHeight: 320)
            .overlay {
                if tracks.isEmpty {
                    Text("暂无可显示的轨迹\n先同步几条活动")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                }
            }
    }

    // MARK: 平台 / 日期筛选
    private var filterBar: some View {
        VStack(alignment: .leading, spacing: 8) {
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    filterChip(label: "全部平台", selected: selectedPlatform == nil) {
                        selectedPlatform = nil
                        applyFilters()
                    }
                    ForEach(platforms, id: \.self) { raw in
                        let name = DataSource(rawValue: raw)?.displayName ?? raw
                        filterChip(label: name, selected: selectedPlatform == raw) {
                            selectedPlatform = raw
                            applyFilters()
                        }
                    }
                }
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(DateFilter.allCases, id: \.rawValue) { filter in
                        filterChip(label: filter.rawValue, selected: dateFilter == filter) {
                            dateFilter = filter
                            applyFilters()
                        }
                    }
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private func filterChip(label: String, selected: Bool,
                            action: @escaping () -> Void) -> some View {
        Button(label, action: action)
            .font(.subheadline)
            .padding(.horizontal, 12).padding(.vertical, 6)
            .background(selected ? Color.brandBlue : Color(.secondarySystemBackground))
            .foregroundStyle(selected ? .white : .primary)
            .clipShape(Capsule())
    }

    // MARK: 导出 PNG（轨迹线图，不含地图底图）
    private var exportSection: some View {
        VStack(spacing: 8) {
            Button("生成导出图（PNG 轨迹线图）") {
                exportImage = renderExportImage()
            }
            .font(.subheadline.bold())
            .disabled(segments.isEmpty)
            if let exportImage {
                ShareLink(item: Image(uiImage: exportImage),
                          preview: SharePreview("热力图", image: Image(uiImage: exportImage))) {
                    Label("分享 / 保存热力图 PNG", systemImage: "square.and.arrow.up")
                }
                .font(.subheadline)
            }
            Text("导出图是轨迹线图（按重叠次数上色），不含地图底图；筛选与线宽跟当前页面一致。")
                .font(.caption).foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
    }

    @MainActor
    private func renderExportImage() -> UIImage? {
        let platformName = selectedPlatform
            .flatMap { DataSource(rawValue: $0)?.displayName } ?? "全部平台"
        let view = HeatmapExportView(
            segments: segments, lineWidth: CGFloat(lineWidth),
            title: "热力图 · \(platformName) · \(dateFilter.rawValue)",
            subtitle: "\(tracks.count) 条轨迹 · \(Date().formatted(date: .abbreviated, time: .omitted))")
        let renderer = ImageRenderer(content: view)
        renderer.scale = 2
        return renderer.uiImage
    }

    /// 按平台/日期筛选重算显示轨迹、热力分段与地图区域；旧导出图作废。
    private func applyFilters() {
        let cutoff = dateFilter.cutoff
        let filtered = allTracks.filter { track in
            if let selectedPlatform, track.platformRawValue != selectedPlatform {
                return false
            }
            if let cutoff, track.startDate < cutoff { return false }
            return true
        }
        tracks = filtered.map(\.points)
        segments = HeatSegment.build(from: tracks)
        region = HeatSegment.region(for: tracks)
        exportImage = nil
        loadNote = "已加载 \(allTracks.count) 条轨迹，当前筛选显示 \(tracks.count) 条"
    }

    // MARK: 线宽滑块（1–5，默认 2）+ 图例
    private var controls: some View {
        VStack(spacing: 8) {
            HStack {
                Text("线宽").font(.subheadline)
                Spacer()
                Text("\(Int(lineWidth))（1 最细，5 最粗）")
                    .font(.subheadline.bold())
            }
            Slider(value: $lineWidth, in: 1...5, step: 1)
            HStack(spacing: 12) {
                legendDot(.blue, "1次")
                legendDot(.green, "2次")
                legendDot(.yellow, "3次")
                legendDot(.orange, "4次")
                legendDot(.red, "5次及以上")
                Spacer()
            }
            Text("颜色从蓝到红，走过的次数越多")
                .font(.caption).foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .leading)
            Text("地图底图为 MapKit；GPX 与 FIT 轨迹都显示，轨迹按真实经纬比例画在地图上。")
                .font(.caption).foregroundStyle(.secondary)
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private func legendDot(_ color: Color, _ label: String) -> some View {
        HStack(spacing: 4) {
            Circle().fill(color).frame(width: 10, height: 10)
            Text(label).font(.caption)
        }
    }

    // MARK: 读本地轨迹（Core 的真实解析器）+ 按重叠次数分段
    private func loadTracks() {
        var loaded: [HeatTrack] = []
        var failed = 0
        for activity in engine.downloadedActivities {
            guard let data = engine.localFileData(for: activity) else { continue }
            do {
                let points: [TrackPoint]
                if FitParser.isFit(data) {
                    points = try GpxParser.fitToTrackPoints(data).points
                } else {
                    points = try GpxParser.parse(data).points
                }
                if points.count > 1 {
                    loaded.append(HeatTrack(platformRawValue: activity.platformRawValue,
                                            startDate: activity.startDate,
                                            points: points))
                }
            } catch {
                failed += 1
            }
        }
        allTracks = loaded
        applyFilters()
        if failed > 0 { loadNote += "；\(failed) 条解析失败" }
    }
}

// MARK: - 按重叠次数分段

/// 一段同色轨迹：连续若干个点，同属一个重叠次数档位，画成一条 MKPolyline。
struct HeatSegment: Equatable {
    var coordinates: [CLLocationCoordinate2D]
    var overlapCount: Int

    /// 重叠次数 → 颜色（与图例一一对应：1 蓝、2 绿、3 黄、4 橙、5+ 红）。
    var color: UIColor {
        switch overlapCount {
        case 1: return .systemBlue
        case 2: return .systemGreen
        case 3: return .systemYellow
        case 4: return .systemOrange
        default: return .systemRed
        }
    }

    static func == (lhs: HeatSegment, rhs: HeatSegment) -> Bool {
        lhs.overlapCount == rhs.overlapCount
            && lhs.coordinates.count == rhs.coordinates.count
            && zip(lhs.coordinates, rhs.coordinates).allSatisfy { $0.latitude == $1.latitude && $0.longitude == $1.longitude }
    }

    /// 格子边长（度）：约 0.001° ≈ 100 米。同一格子被几条不同轨迹走过，就是重叠次数。
    private static let cellSize = 0.001

    private static func cellKey(lat: Double, lon: Double) -> String {
        "\(Int(floor(lat / cellSize))):\(Int(floor(lon / cellSize)))"
    }

    /// 把每条轨迹按重叠次数切成同色小段：连续同档位的点并成一条线，减少地图覆盖物数量。
    static func build(from tracks: [[TrackPoint]]) -> [HeatSegment] {
        // 每条轨迹走过哪些格子（一条轨迹在同一个格子里只算一次）。
        var cellTrackCount: [String: Int] = [:]
        var trackCells: [Set<String>] = []
        for track in tracks {
            var cells = Set<String>()
            for point in track { cells.insert(cellKey(lat: point.lat, lon: point.lon)) }
            trackCells.append(cells)
            for cell in cells { cellTrackCount[cell, default: 0] += 1 }
        }
        var segments: [HeatSegment] = []
        for (trackIndex, track) in tracks.enumerated() {
            let cells = trackCells[trackIndex]
            _ = cells
            var runCoords: [CLLocationCoordinate2D] = []
            var runCount = 0
            func flush() {
                if runCoords.count > 1 {
                    segments.append(HeatSegment(coordinates: runCoords, overlapCount: runCount))
                }
                runCoords = []
            }
            for i in 0..<(track.count - 1) {
                let a = track[i], b = track[i + 1]
                // 该段路的重叠次数：取两端格子被走过的次数里较大的那个。
                let count = max(cellTrackCount[cellKey(lat: a.lat, lon: a.lon)] ?? 1,
                                cellTrackCount[cellKey(lat: b.lat, lon: b.lon)] ?? 1)
                let coordA = CLLocationCoordinate2D(latitude: a.lat, longitude: a.lon)
                let coordB = CLLocationCoordinate2D(latitude: b.lat, longitude: b.lon)
                if runCoords.isEmpty {
                    runCoords = [coordA, coordB]
                    runCount = count
                } else if count == runCount {
                    runCoords.append(coordB)
                } else {
                    flush()
                    runCoords = [coordA, coordB]
                    runCount = count
                }
            }
            flush()
        }
        return segments
    }

    /// 能框住全部轨迹点的地图区域（留 30% 边距）。
    static func region(for tracks: [[TrackPoint]]) -> MKCoordinateRegion? {
        let all = tracks.flatMap { $0 }
        guard let minLat = all.map(\.lat).min(), let maxLat = all.map(\.lat).max(),
              let minLon = all.map(\.lon).min(), let maxLon = all.map(\.lon).max(),
              maxLat > minLat, maxLon > minLon else { return nil }
        let center = CLLocationCoordinate2D(latitude: (minLat + maxLat) / 2, longitude: (minLon + maxLon) / 2)
        let span = MKCoordinateSpan(latitudeDelta: max((maxLat - minLat) * 1.3, 0.01),
                                    longitudeDelta: max((maxLon - minLon) * 1.3, 0.01))
        return MKCoordinateRegion(center: center, span: span)
    }
}

// MARK: - MapKit 底图（UIViewRepresentable）

private struct HeatmapMapView: UIViewRepresentable {
    var segments: [HeatSegment]
    var lineWidth: CGFloat
    var region: MKCoordinateRegion?

    func makeUIView(context: Context) -> MKMapView {
        let mapView = MKMapView()
        mapView.delegate = context.coordinator
        mapView.mapType = .standard
        return mapView
    }

    func updateUIView(_ mapView: MKMapView, context: Context) {
        context.coordinator.lineWidth = lineWidth
        // 轨迹变了才重建覆盖物 + 重置区域；只改线宽时不动区域，不打断用户正在看的地图。
        if context.coordinator.lastSegments != segments {
            context.coordinator.lastSegments = segments
            mapView.removeOverlays(mapView.overlays)
            context.coordinator.colors = [:]
            for segment in segments {
                let polyline = MKPolyline(coordinates: segment.coordinates, count: segment.coordinates.count)
                context.coordinator.colors[polyline] = segment.color
                mapView.addOverlay(polyline)
            }
            if let region {
                mapView.setRegion(region, animated: false)
            }
        }
        // 线宽变化时刷新已有渲染器的线宽。
        for overlay in mapView.overlays {
            if let renderer = mapView.renderer(for: overlay) as? MKPolylineRenderer {
                renderer.lineWidth = lineWidth
            }
        }
    }

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    final class Coordinator: NSObject, MKMapViewDelegate {
        var colors: [MKPolyline: UIColor] = [:]
        var lineWidth: CGFloat = 2
        var lastSegments: [HeatSegment] = []

        func mapView(_ mapView: MKMapView, rendererFor overlay: MKOverlay) -> MKOverlayRenderer {
            guard let polyline = overlay as? MKPolyline else {
                return MKOverlayRenderer(overlay: overlay)
            }
            let renderer = MKPolylineRenderer(polyline: polyline)
            renderer.strokeColor = colors[polyline] ?? .systemBlue
            renderer.lineWidth = lineWidth
            renderer.lineJoin = .round
            renderer.lineCap = .round
            return renderer
        }
    }
}


// MARK: - 导出图（轨迹线图：Canvas 按重叠次数上色，不含地图底图）

private struct HeatmapExportView: View {
    let segments: [HeatSegment]
    let lineWidth: CGFloat
    let title: String
    let subtitle: String

    var body: some View {
        VStack(spacing: 10) {
            Text(title).font(.headline)
            Canvas { context, size in
                let coords = segments.flatMap(\.coordinates)
                guard let minLat = coords.map(\.latitude).min(),
                      let maxLat = coords.map(\.latitude).max(),
                      let minLon = coords.map(\.longitude).min(),
                      let maxLon = coords.map(\.longitude).max() else { return }
                let cosLat = CGFloat(max(0.2, cos((minLat + maxLat) / 2 * .pi / 180)))
                let spanX = max(CGFloat(maxLon - minLon) * cosLat, 0.0001)
                let spanY = max(CGFloat(maxLat - minLat), 0.0001)
                let pad: CGFloat = 16
                let scale = min((size.width - pad * 2) / spanX,
                                (size.height - pad * 2) / spanY)
                let offsetX = (size.width - spanX * scale) / 2
                let offsetY = (size.height - spanY * scale) / 2
                for segment in segments {
                    var path = Path()
                    for (index, coord) in segment.coordinates.enumerated() {
                        let x = offsetX + CGFloat(coord.longitude - minLon) * cosLat * scale
                        let y = offsetY + CGFloat(maxLat - coord.latitude) * scale
                        if index == 0 { path.move(to: CGPoint(x: x, y: y)) }
                        else { path.addLine(to: CGPoint(x: x, y: y)) }
                    }
                    context.stroke(path,
                                   with: .color(Color(uiColor: segment.color)),
                                   style: StrokeStyle(lineWidth: lineWidth,
                                                      lineCap: .round, lineJoin: .round))
                }
            }
            .frame(width: 680, height: 680)
            .background(Color.white)
            HStack(spacing: 14) {
                legendDot(.blue, "1次")
                legendDot(.green, "2次")
                legendDot(.yellow, "3次")
                legendDot(.orange, "4次")
                legendDot(.red, "5次及以上")
            }
            Text(subtitle).font(.caption).foregroundStyle(.secondary)
            Text("鸡翅幸哲迈进Ob · 轨迹线图（不含地图底图）")
                .font(.caption2).foregroundStyle(.secondary)
        }
        .padding(24)
        .background(Color.white)
    }

    private func legendDot(_ color: Color, _ label: String) -> some View {
        HStack(spacing: 4) {
            Circle().fill(color).frame(width: 10, height: 10)
            Text(label).font(.caption)
        }
    }
}
