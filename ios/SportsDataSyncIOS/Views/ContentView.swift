// App 主界面：底部四个 Tab——登录 / 设置 / 同步 / 关于，与安卓一致。
// 视觉口径按安卓 v9.8.0：浅蓝白背景、白卡片、天蓝主色、固定浅色，不跟随系统深色模式。
//
// 注意：这里不做任何 App 级开屏门禁。体验码只在五处功能入口验（新建任务、
// 轨迹合并、上传佳明伪装、设置页一对多互传、自动同步开启；一对一不验，
// 热力图/临时码表入口不验），App 本身直接进得去。

import SwiftUI

extension Color {
    /// 主色：天蓝 #2B8CFF。
    static let brandBlue = Color(red: 0x2B / 255, green: 0x8C / 255, blue: 0xFF / 255)
    static let appBackground = Color(red: 0xF5 / 255, green: 0xF8 / 255, blue: 0xFC / 255)
    static let cardWhite = Color.white
    static let textPrimary = Color(red: 0x1F / 255, green: 0x29 / 255, blue: 0x37 / 255)
    static let textSecondary = Color(red: 0x9C / 255, green: 0xA3 / 255, blue: 0xAF / 255)
    static let divider = Color(red: 0xE8 / 255, green: 0xEE / 255, blue: 0xF4 / 255)
    static let primaryLight = Color(red: 0xEA / 255, green: 0xF4 / 255, blue: 0xFF / 255)
    static let successGreen = Color(red: 0x2E / 255, green: 0x9E / 255, blue: 0x5B / 255)
    static let errorRed = Color(red: 0xE5 / 255, green: 0x48 / 255, blue: 0x4D / 255)
}

extension DataSource {
    /// 登录页和设置页平台小圆点颜色，按安卓品牌色。
    var brandColor: Color {
        switch self {
        case .igpsport, .igpsportIntl: return Color(red: 1.0, green: 0.35, blue: 0.0)
        case .xingzhe: return Color(red: 0.10, green: 0.56, blue: 0.98)
        case .magene: return Color(red: 0.17, green: 0.42, blue: 0.69)
        case .blackbird: return Color(red: 0.18, green: 0.24, blue: 0.31)
        case .giant: return Color(red: 0.17, green: 0.29, blue: 0.61)
        case .outbase: return Color(red: 1.0, green: 0.42, blue: 0.0)
        case .intervalsIcu: return Color(red: 0.91, green: 0.36, blue: 0.24)
        case .garminIntl, .garminCN: return Color(red: 0.0, green: 0.23, blue: 0.44)
        case .corosCN, .corosIntl: return Color(red: 0.90, green: 0.33, blue: 0.23)
        case .strava: return Color(red: 0.99, green: 0.31, blue: 0.0)
        case .wahoo: return Color(red: 0.90, green: 0.0, blue: 0.07)
        case .myWhoosh: return Color(red: 0.91, green: 0.35, blue: 0.05)
        case .zwift: return Color(red: 0.42, green: 0.16, blue: 0.63)
        case .keep: return Color(red: 1.0, green: 0.72, blue: 0.0)
        case .codoon: return Color(red: 0.0, green: 0.71, blue: 0.63)
        case .zepp: return Color(red: 0.20, green: 0.34, blue: 0.84)
        case .komoot: return Color(red: 0.89, green: 0.14, blue: 0.21)
        case .suunto: return Color(red: 0.12, green: 0.53, blue: 0.90)
        case .bryton: return Color(red: 0.0, green: 0.65, blue: 0.32)
        case .cycity: return Color(red: 0.0, green: 0.62, blue: 0.55)
        case .thinkRider: return Color(red: 0.95, green: 0.45, blue: 0.10)
        case .localFolder: return Color(red: 0.45, green: 0.45, blue: 0.48)
        case .twoBulu: return Color(red: 0.16, green: 0.62, blue: 0.35)
        }
    }
}

/// 安卓同款白卡片：白底、大圆角、浅描边、极轻阴影。
struct AndroidCardModifier: ViewModifier {
    var padding: CGFloat = 16
    var cornerRadius: CGFloat = 20

    func body(content: Content) -> some View {
        content
            .padding(padding)
            .background(Color.cardWhite)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(Color.divider, lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.03), radius: 8, x: 0, y: 2)
    }
}

extension View {
    func androidCard(padding: CGFloat = 16, cornerRadius: CGFloat = 20) -> some View {
        modifier(AndroidCardModifier(padding: padding, cornerRadius: cornerRadius))
    }
}

/// 设置 / 同步 / 关于页顶部居中标题，与安卓一致。
struct AppPageTitle: View {
    var body: some View {
        Text("鸡翅幸哲迈进OB")
            .font(.system(size: 22, weight: .bold))
            .foregroundStyle(Color.textPrimary)
            .frame(maxWidth: .infinity)
            .padding(.top, 10)
            .padding(.bottom, 2)
    }
}

/// 关于页橙色品牌标记（不依赖 AppIcon 资源是否可读）。
struct BrandLogoMark: View {
    var size: CGFloat = 64

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: size * 0.24)
                .fill(
                    LinearGradient(
                        colors: [
                            Color(red: 1.0, green: 0.62, blue: 0.18),
                            Color(red: 0.98, green: 0.42, blue: 0.05),
                        ],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            HStack(spacing: size * 0.04) {
                Image(systemName: "wind")
                    .font(.system(size: size * 0.42, weight: .bold))
                Circle()
                    .fill(Color.white)
                    .frame(width: size * 0.11, height: size * 0.11)
            }
            .foregroundStyle(Color.white)
        }
        .frame(width: size, height: size)
    }
}

struct ContentView: View {
    @StateObject private var engine = SyncEngine()
    @StateObject private var license = TrialLicense()
    @StateObject private var updateChecker = UpdateCheckerStore()
    @StateObject private var loginStore = LoginPageStore()
    @Environment(\.openURL) private var openURL
    @State private var selectedTab = 0
    @State private var keepShareURL: URL?
    @State private var keepShareCancelledURL: URL?

    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()

            tabPage(0) {
                NavigationStack { LoginView(store: loginStore) }
            }
            tabPage(1) {
                NavigationStack { SettingsView(loginStore: loginStore) }
            }
            tabPage(2) {
                NavigationStack { SyncView() }
            }
            tabPage(3) {
                NavigationStack { AboutView() }
            }
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            bottomBar
        }
        .tint(.brandBlue)
        .preferredColorScheme(.light)
        .environmentObject(engine)
        .environmentObject(license)
        .environmentObject(updateChecker)
        // 体验码弹窗挂在根视图：只在功能入口验码时弹出，绝不在启动时弹。
        .trialDialog(license: license)
        // Keep 半自动导入的分享挂在根视图：设置页立即同步、同步页运行任务都能弹。
        .onChange(of: engine.keepExportURLs) { _, urls in
            if keepShareURL == nil, let first = urls.first {
                keepShareURL = first
            }
        }
        .sheet(isPresented: Binding(
            get: { keepShareURL != nil },
            set: { if !$0 { keepShareURL = nil } }
        )) {
            if let url = keepShareURL {
                ActivityShareSheet(url: url) { completed in
                    keepShareURL = nil
                    if completed {
                        engine.consumeKeepExport(url)
                    } else {
                        keepShareCancelledURL = url
                    }
                }
            }
        }
        .alert("分享已取消", isPresented: Binding(
            get: { keepShareCancelledURL != nil },
            set: { if !$0 { keepShareCancelledURL = nil } }
        )) {
            Button("已分享") {
                if let url = keepShareCancelledURL {
                    engine.consumeKeepExport(url)
                }
                keepShareCancelledURL = nil
            }
            Button("稍后再说", role: .cancel) { keepShareCancelledURL = nil }
        } message: {
            Text("如果已经把 FIT 文件发出去了，点“已分享”；还没分享的话，稍后可以在同步页重新分享，再去 Keep App 里手动导入。")
        }
        // 启动时静默查一次更新：24 小时内同版本不重复打扰，只有新版才弹窗。
        .task {
            await updateChecker.check(force: false)
        }
        .alert(item: $updateChecker.prompt) { prompt in
            switch prompt {
            case .message(let text):
                return Alert(
                    title: Text("检查更新"),
                    message: Text(text),
                    dismissButton: .cancel(Text("知道了"))
                )
            case .available(let version, let notes, let downloadURL):
                var text = "经检查更新，开源项目「鸡翅幸哲迈进OB(开发体验版)」最新版本为 \(version)\n你的当前版本为 v\(UpdateCheckerStore.currentVersion)\n\n检测到新版本，建议更新"
                if !notes.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                    text += "：\n\n更新内容：\n\(notes.trimmingCharacters(in: .whitespacesAndNewlines).prefix(400))"
                } else {
                    text += "。"
                }
                return Alert(
                    title: Text("发现新版本 \(version)"),
                    message: Text(text),
                    primaryButton: .default(Text("去更新")) {
                        if let url = URL(string: downloadURL) {
                            openURL(url)
                        }
                    },
                    secondaryButton: .cancel(Text("稍后"))
                )
            }
        }
    }

    @ViewBuilder
    private func tabPage<Content: View>(_ index: Int, @ViewBuilder content: () -> Content) -> some View {
        content()
            .opacity(selectedTab == index ? 1 : 0)
            .allowsHitTesting(selectedTab == index)
            .zIndex(selectedTab == index ? 1 : 0)
    }

    private var bottomBar: some View {
        VStack(spacing: 0) {
            Divider().overlay(Color.divider)
            HStack(spacing: 0) {
                tabButton(index: 0, title: "登录", systemImage: "person.fill")
                tabButton(index: 1, title: "设置", systemImage: "gearshape.fill")
                tabButton(index: 2, title: "同步", systemImage: "arrow.triangle.2.circlepath")
                tabButton(index: 3, title: "关于", systemImage: "info.circle.fill")
            }
            .padding(.top, 7)
            .padding(.bottom, 5)
        }
        .background(Color.white.ignoresSafeArea(edges: .bottom))
    }

    private func tabButton(index: Int, title: String, systemImage: String) -> some View {
        Button {
            selectedTab = index
        } label: {
            VStack(spacing: 3) {
                Image(systemName: systemImage)
                    .font(.system(size: 23, weight: .semibold))
                Text(title)
                    .font(.system(size: 12))
            }
            .foregroundStyle(selectedTab == index ? Color.brandBlue : Color(red: 0.62, green: 0.65, blue: 0.69))
            .frame(maxWidth: .infinity)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }
}
