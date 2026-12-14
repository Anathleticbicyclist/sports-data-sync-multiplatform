// 待真机验证
// 登录页：顶部品牌横幅；一键登录检测；Outbase 独立专区（手机号验证码，在 WebView 里完成）；
// 已登录平台卡片（条数与上下传统计、可重新登录）；WebView 登录 + 原生账号密码表单兜底；
// 松拓 / Strava 走系统浏览器（ASWebAuthenticationSession，回调 jichiob）。
//
// 接口说明（以骨架组 Core/Models.swift 为准）：
// - 登录方式按 DataSource.loginMethod 分流：.account 走原生表单调 platform.login；
//   .web 走 WKWebView 打开各平台文件里的 static loginURL；.smsCode（Outbase）在 WebView
//   里完成手机号验证码登录，登录后从页面取 Sessionid 存 LoginStore；
//   .apiKey（Intervals.icu）走原生表单，用户名固定 "API_KEY"，密码就是 Key；
//   .oauth2（松拓）与 Strava 走 ASWebAuthenticationSession，回调拿到 code 后调平台的
//   handleAuthorizationCode 换 token（开发者凭证内置、用户不填；凭证缺失时如实提示
//   联系开发者，不让用户去关于页填写）。
// - 网页登录取凭证（iGPSPORT/行者/黑鸟/高驰/Outbase/百锐腾）：登录完成后从 WKWebView 的
//   Cookie / localStorage 里取对应平台的 token/sessionid/cookie，按各平台文件头注释
//   的名字取，存进 LoginStore.saveToken(_:for:)，再关弹窗、刷新卡片；取不到不静默关弹窗，
//   页内提示用户点“重新检测”，再取不到给明确文案。平台侧从 LoginStore 读凭证（高驰已是，
//   其余平台由平台组接；本页只负责存进 LoginStore、不往随手新建的平台实例上写）。
//   百锐腾例外：Cookie 串由本页存进 LoginStore，Meteor 会话（Meteor.loginToken /
//   Meteor.userId）由取凭证时调 BrytonAPI.setMeteorSession 写钥匙串（移动端 FIT 下载
//   的 X-User-Id / X-Auth-Token 就从这里读），Cookie 存时也走 BrytonAPI.setCookie。
// - PlatformAPI 协议里没有 logout()：退出登录用骨架组 Core/Storage.swift 的
//   LoginStore.clearToken / clearCredentials（清钥匙串里的凭证）。
// - 一键检测：网页登录类平台以钥匙串登录态为准（平台实例是内存态，刚存的凭证它还不知道），
//   注册表未接入的平台同样以钥匙串为准，已登上的 OAuth 登录态不被检测抹掉。
// - 松拓 / Strava 的 OAuth 不依赖注册表：授权流程直接建平台实例换 token，所以卡片上有
//   浏览器授权入口；注册表补上后行为不变。

import AuthenticationServices
import SwiftUI
import UniformTypeIdentifiers
import WebKit

// MARK: - 网页登录地址（各平台文件里的 static loginURL，原样引用，不编造地址）

enum WebLoginURL {
    static func url(for source: DataSource) -> URL? {
        let string: String?
        switch source {
        case .igpsport, .igpsportIntl: string = IgpsportAPI.loginURL
        case .xingzhe: string = XingzheAPI.loginURL
        case .magene: string = MageneAPI.loginURL
        case .blackbird: string = BlackbirdAPI.loginURL
        case .giant: string = GiantAPI.loginURL
        case .outbase: string = OutbaseAPI.loginURL
        case .intervalsIcu: string = IntervalsIcuAPI.loginURL
        case .garminIntl: string = GarminIntlAPI.loginURL
        case .garminCN: string = GarminCNAPI.loginURL
        case .corosCN: string = CorosCNAPI.loginURL
        case .corosIntl: string = CorosIntlAPI.loginURL
        case .bryton: string = BrytonAPI.loginURL
        case .strava: string = StravaAPI.loginURL
        // 两步路：官网网页登录后取 2bulu.com 的 Cookie（域名见 CyCityAPI 文件头注释）。
        case .twoBulu: string = "https://www.2bulu.com"
        // 本地文件夹没有网页登录，选文件夹走 fileImporter（见 LoginView）。
        default: string = nil // 该平台文件没有公开网页登录地址，待平台组提供。
        }
        guard let string else { return nil }
        return URL(string: string)
    }

    /// 网页登录真能取到凭证的平台（Coordinator.extractCredential 有对应分支）。
    /// 迈金 / 捷安特 / 佳明（中/国际）/ Intervals.icu 不在这里：取凭证对它们走
    /// 默认返回空，网页登完也拿不到任何东西；四者都有表单登录可走，所以卡片上
    /// 不摆“网页登录”按钮，别让用户点开一个登不上的网页。
    /// iGPSPORT / 行者 / 黑鸟 / 高驰 / Outbase / 百锐腾 / 两步路的网页登录不受影响。
    static func supportsWebLogin(_ source: DataSource) -> Bool {
        switch source {
        case .igpsport, .igpsportIntl, .xingzhe, .blackbird, .corosCN, .corosIntl, .outbase, .bryton, .strava, .twoBulu:
            return true
        default:
            return false
        }
    }

    /// OAuth 授权地址（松拓 / Strava，走 ASWebAuthenticationSession，回调 jichiob）。
    /// 约定：SuuntoAPI / StravaAPI 的 authorizationURL(clientId:) 拼出的 redirect_uri
    /// 必须用 jichiob:// 回调（Info.plist 注册该 Scheme），否则授权完跳不回 App。
    /// clientId 为空时返回 nil——凭证本应内置，缺失时卡片上如实提示联系开发者，
    /// 不打开空白授权页，也不让用户自己填。
    /// 注意：这个方法是幂等的，只用来判断按钮显隐——松拓反复调它不会改写钥匙串里的
    /// PKCE 校验码，返回的 URL 与校验码始终配对。真正开始授权用 freshOAuthURL(for:)。
    static func oauthURL(for source: DataSource) -> URL? {
        let string: String
        switch source {
        case .suunto:
            let clientId = AppConfig.shared.suuntoClientId
            guard !clientId.isEmpty else { return nil }
            string = SuuntoAPI.authorizationURL(clientId: clientId)
        case .strava:
            let clientId = AppConfig.shared.stravaClientId
            guard !clientId.isEmpty else { return nil }
            string = StravaAPI.authorizationURL(clientId: clientId)
        default:
            return nil
        }
        return URL(string: string)
    }

    /// 真正开始一次新授权用的地址（OAuthLoginHelper.start 在用户点按钮时调）。
    /// 松拓：每次生成全新的 PKCE 校验码并写钥匙串，授权页里的 challenge 与它配对；
    /// Strava：授权地址是纯拼接、无状态，与 oauthURL(for:) 行为一致。
    /// 不要在 body 里调这个判断按钮显隐——界面每次重渲染都会生成新校验码，
    /// 授权中途一刷新就会与已打开的授权页失配（PKCE 竞态）。
    static func freshOAuthURL(for source: DataSource) -> URL? {
        let string: String
        switch source {
        case .suunto:
            let clientId = AppConfig.shared.suuntoClientId
            guard !clientId.isEmpty else { return nil }
            string = SuuntoAPI.freshAuthorizationURL(clientId: clientId)
        case .strava:
            let clientId = AppConfig.shared.stravaClientId
            guard !clientId.isEmpty else { return nil }
            string = StravaAPI.authorizationURL(clientId: clientId)
        default:
            return nil
        }
        return URL(string: string)
    }

    /// OAuth 按钮点不了时告诉用户缺什么（目前只缺内置 clientId 这一种情况）。
    /// 开发者凭证内置、用户不填：缺失是发版问题，如实说联系开发者。
    static func oauthUnavailableReason(for source: DataSource) -> String? {
        switch source {
        case .suunto:
            return AppConfig.shared.suuntoClientId.isEmpty
                ? "松拓授权凭证未内置或已失效，请联系开发者更新版本后再试（无需在 App 内填写）。"
                : nil
        case .strava:
            return nil // 开发者凭证内置；没注入时只显示网页登录，不提示用户填。
        default:
            return nil
        }
    }
}

// MARK: - OAuth 登录共用流程（松拓 / Strava，登录页与实验室共用）

/// ASWebAuthenticationSession + jichiob 回调 + 授权码换 token。
/// 失败原因写进 store.oauthMessage，由调用方弹提示；成功直接把卡片置为已登录。
/// 注意：SuuntoAPI.authorizationURL / handleAuthorizationCode、StravaAPI 的
/// handleAuthorizationCode、AppConfig 的 stravaClientId/stravaClientSecret 由平台组/
/// 骨架组按约定提供；授权地址里的 redirect_uri 必须是 jichiob://，否则回调收不到。
final class OAuthLoginHelper: NSObject, ASWebAuthenticationPresentationContextProviding {
    private var session: ASWebAuthenticationSession?

    func presentationAnchor(for session: ASWebAuthenticationSession) -> ASPresentationAnchor {
        ASPresentationAnchor()
    }

    func start(for ds: DataSource, store: LoginPageStore) {
        // 开始新授权：调 freshOAuthURL，松拓在这里生成全新的 PKCE 校验码；
        // body 里判断按钮显隐调的是幂等的 oauthURL，不会中途改写校验码。
        guard let url = WebLoginURL.freshOAuthURL(for: ds) else {
            store.oauthMessage = WebLoginURL.oauthUnavailableReason(for: ds)
                ?? "\(ds.displayName) 的授权地址暂不可用，请稍后再试。"
            return
        }
        // 会话和弹出锚点要由本对象持有：ASWebAuthenticationSession 的
        // presentationContextProvider 是弱引用，临时对象会立刻释放导致登录弹不出来，
        // 会话本身也必须留着，否则开始后就被释放。
        let session = ASWebAuthenticationSession(url: url, callbackURLScheme: "jichiob") { callbackURL, error in
            Task {
                if let error {
                    await MainActor.run {
                        store.oauthMessage = "授权未完成：\(error.localizedDescription)"
                    }
                    return
                }
                guard let callbackURL,
                      let code = URLComponents(url: callbackURL, resolvingAgainstBaseURL: false)?
                        .queryItems?.first(where: { $0.name == "code" })?.value,
                      !code.isEmpty else {
                    await MainActor.run {
                        store.oauthMessage = "授权回调里没有拿到授权码，请重试。"
                    }
                    return
                }
                do {
                    switch ds {
                    case .suunto:
                        try await SuuntoAPI().handleAuthorizationCode(code)
                    case .strava:
                        try await StravaAPI().handleAuthorizationCode(code)
                    default:
                        break
                    }
                    await MainActor.run { store.loggedIn[ds.rawValue] = true }
                } catch {
                    await MainActor.run {
                        store.oauthMessage = "\(ds.displayName) 换 token 失败：\(error.localizedDescription)"
                    }
                }
            }
        }
        session.presentationContextProvider = self
        session.prefersEphemeralWebBrowserSession = false
        self.session = session
        session.start()
    }
}

// MARK: - 登录状态（本页自己维护；名字特意不叫 LoginStore，避免与 Core/Storage.swift 的同名类型冲突）

final class LoginPageStore: ObservableObject {
    @Published var loggedIn: [String: Bool] = [:]
    @Published var checking: Bool = false
    @Published var lastCheckText = "尚未检测"
    @Published var oauthMessage: String?
    @Published var autoCheck: Bool

    private let platformProvider: (DataSource) -> (any PlatformAPI)?

    init(platformProvider: @escaping (DataSource) -> (any PlatformAPI)? = PlatformRegistry.platform) {
        self.platformProvider = platformProvider
        // 安卓默认自动检查登录态；用户关过以后尊重用户选择。
        if UserDefaults.standard.object(forKey: "login_auto_check") == nil {
            self.autoCheck = true
        } else {
            self.autoCheck = UserDefaults.standard.bool(forKey: "login_auto_check")
        }
    }

    func platform(for ds: DataSource) -> (any PlatformAPI)? { platformProvider(ds) }

    /// 网页登录类平台：凭证只放钥匙串（LoginStore），平台实例是内存态，刚存的凭证它
    /// 还不知道，所以检测时钥匙串有凭证就算已登录，不只看实例的 isLoggedIn()。
    private static let webCredentialPlatforms: Set<DataSource> = [
        .igpsport, .igpsportIntl, .xingzhe, .blackbird, .corosCN, .corosIntl, .outbase, .bryton,
        .twoBulu,
    ]

    /// 一键检测全部平台登录态。
    func checkAll() async {
        await MainActor.run { checking = true }
        var valid = 0, invalid = 0, pending = 0
        for ds in DataSource.allCases {
            guard let platform = platformProvider(ds) else {
                // 注册表未接入：以钥匙串登录态为准；已通过 OAuth 登上的不抹掉。
                let previous = await MainActor.run { loggedIn[ds.rawValue] ?? false }
                let ok = LoginStore.isLoggedIn(ds) || previous
                await MainActor.run { loggedIn[ds.rawValue] = ok }
                if ok { valid += 1 } else { pending += 1 }
                continue
            }
            let ok: Bool
            if Self.webCredentialPlatforms.contains(ds) {
                if LoginStore.isLoggedIn(ds) {
                    ok = true
                } else {
                    ok = await platform.isLoggedIn()
                }
            } else {
                ok = await platform.isLoggedIn()
            }
            await MainActor.run { loggedIn[ds.rawValue] = ok }
            if ok { valid += 1 } else { invalid += 1 }
        }
        let text = "已登录 \(valid) 个 · 未登录 \(invalid) 个 · 待接入 \(pending) 个"
        await MainActor.run {
            checking = false
            lastCheckText = text
        }
    }

    func setAutoCheck(_ value: Bool) {
        autoCheck = value
        UserDefaults.standard.set(value, forKey: "login_auto_check")
    }
}

// MARK: - 登录页

struct LoginView: View {
    @EnvironmentObject private var engine: SyncEngine
    @ObservedObject var store: LoginPageStore
    @State private var webLoginPlatform: DataSource?
    @State private var formLoginPlatform: DataSource?
    @State private var showFolderImporter = false
    @State private var showUnlogged = false
    // OAuth 登录共用流程（松拓 / Strava）：会话与锚点由 helper 持有，见文件上方。
    @State private var oauthHelper = OAuthLoginHelper()

    private func isLoggedIn(_ ds: DataSource) -> Bool {
        if let checked = store.loggedIn[ds.rawValue] {
            return checked
        }
        return LoginStore.isLoggedIn(ds)
    }

    private var outbaseLoggedIn: Bool { isLoggedIn(.outbase) }

    private var loggedPlatforms: [DataSource] {
        DataSource.allCases.filter { $0 != .outbase && isLoggedIn($0) }
    }

    private var unloggedPlatforms: [DataSource] {
        DataSource.allCases.filter { !isLoggedIn($0) }
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                brandBanner
                checkCard
                if outbaseLoggedIn {
                    platformCard(.outbase)
                }
                if !loggedPlatforms.isEmpty {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("已登录平台 (\(loggedPlatforms.count))")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundStyle(Color.textPrimary)
                        LazyVGrid(
                            columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)],
                            spacing: 12
                        ) {
                            ForEach(loggedPlatforms) { ds in
                                platformCard(ds)
                            }
                        }
                    }
                }
                unloggedSection
            }
            .padding(.horizontal, 14)
            .padding(.top, 12)
            .padding(.bottom, 110)
        }
        .background(Color.appBackground)
        .navigationBarHidden(true)
        .task {
            if store.autoCheck {
                await store.checkAll()
            }
        }
        .alert("登录提示", isPresented: Binding(
            get: { store.oauthMessage != nil },
            set: { if !$0 { store.oauthMessage = nil } }
        )) {
            Button("知道了") { store.oauthMessage = nil }
        } message: {
            Text(store.oauthMessage ?? "")
        }
        .sheet(isPresented: Binding(
            get: { webLoginPlatform != nil },
            set: { if !$0 { webLoginPlatform = nil } }
        )) {
            if let ds = webLoginPlatform {
                WebLoginSheet(platform: ds, store: store)
            }
        }
        .sheet(isPresented: Binding(
            get: { formLoginPlatform != nil },
            set: { if !$0 { formLoginPlatform = nil } }
        )) {
            if let ds = formLoginPlatform {
                NativeLoginSheet(platform: ds, store: store)
            }
        }
        // 本地文件夹：选一个文件夹当数据来源/目标，保存交给 LocalFolderAPI
        // （书签/路径由它存，本页只传选中的 URL）。
        .fileImporter(isPresented: $showFolderImporter,
                      allowedContentTypes: [.folder]) { result in
            switch result {
            case .success(let url):
                let accessed = url.startAccessingSecurityScopedResource()
                LocalFolderAPI.saveFolder(url: url)
                if accessed { url.stopAccessingSecurityScopedResource() }
                store.loggedIn[DataSource.localFolder.rawValue] = true
            case .failure(let error):
                store.oauthMessage = "选择文件夹失败：\(error.localizedDescription)"
            }
        }
    }

    private func platformCard(_ ds: DataSource) -> some View {
        PlatformLoginCard(
            platform: ds,
            isLoggedIn: isLoggedIn(ds),
            hasImplementation: store.platform(for: ds) != nil,
            stats: engine.statsByPlatform[ds.rawValue] ?? PlatformStats(),
            onWebLogin: { webLoginPlatform = ds },
            onFormLogin: { formLoginPlatform = ds },
            onOAuthLogin: { startOAuth(for: ds) },
            onPickFolder: { showFolderImporter = true },
            onLogout: { logout(ds) }
        )
    }

    // MARK: 顶部品牌横幅（安卓同款蓝渐变）
    private var brandBanner: some View {
        VStack(spacing: 5) {
            Text("鸡翅幸哲迈进OB")
                .font(.system(size: 25, weight: .bold))
            Text("让运动数据自由流动")
                .font(.system(size: 16))
            Text("选择平台登录，即可跨平台同步骑行数据")
                .font(.system(size: 13))
                .opacity(0.88)
        }
        .foregroundStyle(Color.white)
        .frame(maxWidth: .infinity)
        .padding(.vertical, 22)
        .background(
            LinearGradient(
                colors: [
                    Color(red: 0.55, green: 0.77, blue: 1.0),
                    Color.brandBlue,
                ],
                startPoint: .leading,
                endPoint: .trailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 22))
    }

    // MARK: 一键登录检测
    private var checkCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("一键登录检测")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(Color.textPrimary)
                Spacer()
                Button {
                    Task { await store.checkAll() }
                } label: {
                    HStack(spacing: 6) {
                        if store.checking {
                            ProgressView().tint(.white)
                        }
                        Text(store.checking ? "检测中" : "检测")
                            .font(.system(size: 15, weight: .semibold))
                    }
                    .foregroundStyle(Color.white)
                    .padding(.horizontal, 22)
                    .padding(.vertical, 8)
                    .background(Color.brandBlue)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .buttonStyle(.plain)
                .disabled(store.checking)
            }
            Text("检测全部已登录平台的登录态（网络请求，约几秒）")
                .font(.system(size: 14))
                .foregroundStyle(Color.textSecondary)
            HStack {
                Text("自动检查登录态（会话内一次，后台静默）")
                    .font(.system(size: 14))
                    .foregroundStyle(Color.textSecondary)
                Spacer()
                Toggle("", isOn: Binding(
                    get: { store.autoCheck },
                    set: { store.setAutoCheck($0) }
                ))
                .labelsHidden()
                .tint(.brandBlue)
            }
            if store.lastCheckText != "尚未检测" {
                Text(store.lastCheckText)
                    .font(.system(size: 13))
                    .foregroundStyle(Color.textSecondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .androidCard()
    }

    // MARK: 未登录平台（安卓同款折叠入口）
    private var unloggedSection: some View {
        VStack(spacing: 12) {
            Button {
                withAnimation(.easeInOut(duration: 0.2)) {
                    showUnlogged.toggle()
                }
            } label: {
                HStack {
                    Text("未登录平台 (\(unloggedPlatforms.count))")
                        .font(.system(size: 18, weight: .semibold))
                    Spacer()
                    Text(showUnlogged ? "▴ 点击收起" : "▾ 点击展开")
                        .font(.system(size: 16, weight: .semibold))
                }
                .foregroundStyle(Color.brandBlue)
                .padding(.horizontal, 18)
                .padding(.vertical, 16)
                .background(Color.primaryLight.opacity(0.55))
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.brandBlue.opacity(0.35), lineWidth: 1)
                )
            }
            .buttonStyle(.plain)

            if showUnlogged {
                LazyVGrid(
                    columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible(), spacing: 12)],
                    spacing: 12
                ) {
                    ForEach(unloggedPlatforms) { ds in
                        platformCard(ds)
                    }
                }
            }
        }
    }

    // MARK: OAuth（系统浏览器，松拓 / Strava）
    private func startOAuth(for ds: DataSource) {
        oauthHelper.start(for: ds, store: store)
    }

    /// 退出登录：清掉钥匙串里的凭证（骨架组 Storage.swift 的 LoginStore）。
    /// 百锐腾多清 Meteor 会话（bryton_meteorLoginToken / bryton_meteorUserId，
    /// 与 BrytonAPI.logout() 同款），否则退出后移动端下载还能拿旧会话继续跑。
    private func logout(_ ds: DataSource) {
        LoginStore.clearToken(for: ds)
        LoginStore.clearCredentials(for: ds)
        if ds == .bryton {
            KeychainStore.delete("bryton_meteorLoginToken")
            KeychainStore.delete("bryton_meteorUserId")
        }
        store.loggedIn[ds.rawValue] = false
    }
}

// MARK: - 平台卡片（按钮按 DataSource.loginMethod 分流）

private struct PlatformLoginCard: View {
    let platform: DataSource
    let isLoggedIn: Bool
    let hasImplementation: Bool
    let stats: PlatformStats
    let onWebLogin: () -> Void
    let onFormLogin: () -> Void
    let onOAuthLogin: () -> Void
    let onPickFolder: () -> Void
    let onLogout: () -> Void

    /// 松拓 / Strava 的 OAuth 不走注册表（授权流程直接建平台实例换 token），
    /// 所以即使注册表还没接进来，卡片上也有浏览器授权入口。
    /// 本地文件夹（选文件夹）、两步路（网页登录取 Cookie）同理不依赖注册表。
    private var canOAuthLogin: Bool { platform == .suunto || platform == .strava }
    private var canLogin: Bool {
        hasImplementation || canOAuthLogin || platform == .localFolder || platform == .twoBulu
    }
    /// 只有网页登录、没有账号密码直登接口的平台：iGPSPORT（国内/国际）、
    /// 百锐腾、两步路。不摆账号密码按钮，免得用户点进一条死路。
    private var webLoginOnly: Bool {
        platform == .igpsport || platform == .igpsportIntl
            || platform == .bryton || platform == .twoBulu
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 7) {
                Circle()
                    .fill(platform.brandColor)
                    .frame(width: 11, height: 11)
                Text(platform.displayName)
                    .font(.system(size: 17, weight: .semibold))
                    .foregroundStyle(Color.textPrimary)
                    .lineLimit(1)
                    .minimumScaleFactor(0.75)
                Spacer(minLength: 4)
                if isLoggedIn {
                    Text("\(stats.downloaded + stats.uploaded) 条")
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundStyle(Color.white)
                        .padding(.horizontal, 9)
                        .padding(.vertical, 4)
                        .background(Color.brandBlue)
                        .clipShape(Capsule())
                } else if !canLogin {
                    Text("待接入")
                        .font(.system(size: 12))
                        .foregroundStyle(Color.orange)
                }
            }

            if isLoggedIn {
                Text("✅ 已登录")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(Color.successGreen)
                Text("↑ \(stats.uploaded)  ↓ \(stats.downloaded)")
                    .font(.system(size: 13))
                    .foregroundStyle(Color.textSecondary)
                loginButton("重新登录", action: loginAction)
                Button("退出登录", action: onLogout)
                    .font(.system(size: 13))
                    .foregroundStyle(Color.errorRed)
                    .frame(maxWidth: .infinity)
                    .buttonStyle(.plain)
            } else {
                Text(platform == .localFolder
                     ? "登录方式：选择本地文件夹"
                     : "登录方式：\(webLoginOnly ? "网页登录" : platform.loginMethod.displayName)")
                    .font(.system(size: 13))
                    .foregroundStyle(Color.textSecondary)
                loginButtons
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .androidCard(padding: 14, cornerRadius: 18)
    }

    @ViewBuilder
    private var loginButtons: some View {
        if !canLogin {
            Text("该平台正在接入中，登录入口稍后开放。")
                .font(.system(size: 13))
                .foregroundStyle(Color.textSecondary)
        } else {
            if platform == .localFolder {
                loginButton("选择文件夹", action: onPickFolder)
                Text("选一个存 FIT/GPX 的文件夹，即可当数据来源/同步目标。")
                    .font(.system(size: 12))
                    .foregroundStyle(Color.textSecondary)
            } else {
            switch platform.loginMethod {
            case .account:
                // iGPSPORT / 百锐腾 / 两步路没有账号密码直登接口，只给网页登录。
                if webLoginOnly {
                    loginButton("网页登录", action: onWebLogin)
                } else {
                    loginButton("账号密码登录", action: onFormLogin)
                    // 只给真能取到凭证的平台摆“网页登录”按钮。
                    if WebLoginURL.supportsWebLogin(platform) {
                        loginButton("网页登录", action: onWebLogin)
                    }
                }
            case .web:
                if platform == .strava {
                    loginButton("网页登录", action: onWebLogin)
                    oauthButton
                } else if webLoginOnly {
                    loginButton("网页登录", action: onWebLogin)
                } else {
                    loginButton("网页登录", action: onWebLogin)
                    loginButton("账号密码", action: onFormLogin)
                }
            case .oauth2:
                oauthButton
            case .smsCode:
                loginButton("手机号验证码登录", action: onWebLogin)
            case .apiKey:
                loginButton("填写 API Key 登录", action: onFormLogin)
            }
            }
        }
    }

    private func loginButton(_ title: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(Color.successGreen)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 9)
                .background(Color.primaryLight.opacity(0.65))
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
    }

    /// 浏览器授权登录按钮：授权地址有了就显示按钮；缺内置凭证就如实提示联系开发者。
    private var oauthButton: some View {
        Group {
            if WebLoginURL.oauthURL(for: platform) != nil {
                loginButton("浏览器授权登录", action: onOAuthLogin)
            } else if let reason = WebLoginURL.oauthUnavailableReason(for: platform) {
                Text(reason)
                    .font(.system(size: 13))
                    .foregroundStyle(Color.textSecondary)
            } else {
                Text("OAuth 授权地址待接入")
                    .font(.system(size: 13))
                    .foregroundStyle(Color.textSecondary)
            }
        }
    }

    private func loginAction() {
        if platform == .localFolder { onPickFolder(); return }
        switch platform.loginMethod {
        case .account: webLoginOnly ? onWebLogin() : onFormLogin()
        case .apiKey: onFormLogin()
        case .oauth2: onOAuthLogin()
        case .web: onWebLogin()
        case .smsCode: onWebLogin()
        }
    }
}

// MARK: - WebView 登录（登录成功自动保存登录态）
// 内部可见：实验室页（LabLoginView）复用同一套登录弹窗，不另写登录逻辑。
struct WebLoginSheet: View {
    let platform: DataSource
    @ObservedObject var store: LoginPageStore
    @Environment(\.dismiss) private var dismiss
    @State private var notice: String?
    @State private var checkNonce = 0

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Group {
                    if let url = WebLoginURL.url(for: platform) {
                        WebLoginWebView(url: url, platform: platform, store: store,
                                        checkNonce: $checkNonce) {
                            dismiss()
                        } onFailure: { message in
                            notice = message
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    } else {
                        ContentUnavailableView(
                            "登录页待接入",
                            systemImage: "globe",
                            description: Text("\(platform.displayName) 的网页登录地址由平台组提供，接入后在这里打开。也可以先用“账号密码登录”。"))
                    }
                }
                if WebLoginURL.url(for: platform) != nil {
                    VStack(spacing: 8) {
                        Text(webLoginHint)
                            .font(.caption).foregroundStyle(.secondary)
                        if let notice {
                            Text(notice).font(.caption).foregroundStyle(.orange)
                        }
                        Button("我已在网页里登录，重新检测") { checkNonce += 1 }
                            .font(.subheadline.bold())
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.white)
                }
            }
            .background(Color.appBackground)
            .preferredColorScheme(.light)
            .navigationTitle("\(platform.displayName) 网页登录")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("关闭") { dismiss() }
                }
            }
        }
    }

    /// 页内常驻提示：告诉用户登完 App 会自动取凭证关弹窗，取不到时点“重新检测”。
    private var webLoginHint: String {
        switch platform {
        case .igpsport, .igpsportIntl:
            return "在网页里登录 iGPSPORT 账号后，App 会自动从网页取 token 并关闭本页；如果登录后本页没有自动关闭，请点下方“重新检测”。"
        case .xingzhe:
            return "在网页里登录行者账号后，App 会自动从网页取 sessionid 并关闭本页；如果登录后本页没有自动关闭，请点下方“重新检测”。"
        case .blackbird:
            return "在网页里登录黑鸟账号后，App 会自动从网页取 Cookie 并关闭本页；如果登录后本页没有自动关闭，请点下方“重新检测”。"
        case .corosCN, .corosIntl:
            return "在网页里登录高驰账号后，App 会自动从网页取 CPL-coros-token 并关闭本页；如果登录后本页没有自动关闭，请点下方“重新检测”。"
        case .outbase:
            return "在网页里输入手机号、收短信验证码登录后，App 会自动取 Sessionid 并关闭本页；如果登录后本页没有自动关闭，请点下方“重新检测”。"
        case .bryton:
            return "在网页里登录百锐腾账号后，App 会自动取 Meteor 会话和 Cookie 并关闭本页；如果登录后本页没有自动关闭，请点下方“重新检测”。"
        case .twoBulu:
            return "在网页里登录两步路账号后，App 会自动取 Cookie 并关闭本页；如果登录后本页没有自动关闭，请点下方“重新检测”。"
        default:
            return "在网页里登录成功后，App 会自动检测并关闭本页；如果登录后本页没有自动关闭，请点下方“重新检测”。"
        }
    }
}

/// WKWebView 包装：页面加载完成后从 Cookie / localStorage 取对应平台的凭证，
/// 存进 LoginStore（钥匙串），通过即自动保存并关闭。
/// 凭证名以各平台文件头注释为准：
/// - iGPSPORT：localStorage persist:app-store → global.token；
/// - 行者：Cookie sessionid；
/// - 黑鸟：完整 Cookie；
/// - 高驰：Cookie CPL-coros-token / CPL-coros-region，存成 "token;regionId;cookie" 串
///   （CorosAPI 的 CorosCredential 就是这个格式）；
/// - Outbase：Cookie / localStorage / sessionStorage 里的 Sessionid。
/// - 百锐腾：localStorage 的 Meteor.loginToken / Meteor.userId（登录的真凭据，
///   正式版 BrytonWebApi / BrytonWebUploader 同款）+ brytonsport.com 的完整 Cookie。
///   Meteor 会话取到就调 BrytonAPI.setMeteorSession 写钥匙串，Cookie 串返回给 checkNow
///   走 BrytonAPI.setCookie 存；两个缺一个都不算登上（只有 Cookie 可能是未登录的
///   匿名 Cookie，只有 Meteor 会话则 REST 列表/下载没有 Cookie 头可用）。
/// 取不到不静默关弹窗：只在用户点“重新检测”时才给明确提示，初次打开登录页时不报错。
private struct WebLoginWebView: UIViewRepresentable {
    let url: URL
    let platform: DataSource
    @ObservedObject var store: LoginPageStore
    @Binding var checkNonce: Int
    let onSuccess: () -> Void
    let onFailure: (String) -> Void

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    func makeUIView(context: Context) -> WKWebView {
        let webView = WKWebView()
        webView.navigationDelegate = context.coordinator
        context.coordinator.webView = webView
        webView.load(URLRequest(url: url))
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {
        // 每次刷新都同步最新的回调（sheet 里的 notice setter 不能用创建时的旧闭包）。
        context.coordinator.parent = self
        if checkNonce != context.coordinator.lastNonce {
            context.coordinator.lastNonce = checkNonce
            Task { await context.coordinator.checkNow(reportFailure: true) }
        }
    }

    final class Coordinator: NSObject, WKNavigationDelegate {
        var parent: WebLoginWebView
        var webView: WKWebView?
        var lastNonce = 0
        init(_ parent: WebLoginWebView) { self.parent = parent }

        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            self.webView = webView
            Task { await checkNow(reportFailure: false) }
        }

        /// 取凭证 → 存 LoginStore → 刷新卡片 → 关弹窗。
        /// 取不到时不关弹窗；reportFailure 为 true（用户点了“重新检测”）才给明确提示。
        func checkNow(reportFailure: Bool) async {
            guard let webView else { return }
            if let value = await extractCredential(from: webView, manual: reportFailure),
               !value.isEmpty {
                // 百锐腾的 Cookie 走 BrytonAPI.setCookie 写钥匙串（里面就是
                // LoginStore.saveToken，外加一份内存态会话）；其余平台直接存 LoginStore。
                if parent.platform == .bryton {
                    BrytonAPI().setCookie(value)
                } else {
                    LoginStore.saveToken(value, for: parent.platform)
                }
                await MainActor.run {
                    parent.store.loggedIn[parent.platform.rawValue] = true
                    parent.onSuccess()
                }
                return
            }
            // 兜底：有些平台的实例自己能从钥匙串/内存认到登录态。
            if let platform = parent.store.platform(for: parent.platform),
               await platform.isLoggedIn() {
                await MainActor.run {
                    parent.store.loggedIn[parent.platform.rawValue] = true
                    parent.onSuccess()
                }
                return
            }
            if reportFailure {
                let message = "未取到\(parent.platform.displayName)的登录凭证。请确认已经在网页里登录成功（不要只打开登录页），再点一次“重新检测”；也可以直接关掉本页稍后再试。"
                await MainActor.run { parent.onFailure(message) }
            }
        }

        /// 按平台取凭证（存进 LoginStore 的那份值）。取不到返回 nil。
        /// manual 为真表示用户点了“重新检测”（本人确认已在网页登录）。
        private func extractCredential(from webView: WKWebView, manual: Bool) async -> String? {
            switch parent.platform {
            case .igpsport, .igpsportIntl:
                return await igpsportToken(from: webView)
            case .xingzhe:
                let cookies = await cookies(suffix: "imxingzhe.com", from: webView)
                return cookies.first(where: { $0.name.lowercased() == "sessionid" })?.value
            case .blackbird:
                let cookies = await cookies(suffix: "blackbirdsport.com", from: webView)
                guard !cookies.isEmpty else { return nil }
                return cookies.map { "\($0.name)=\($0.value)" }.joined(separator: "; ")
            case .corosCN, .corosIntl:
                let cookies = await cookies(suffix: "coros.com", from: webView)
                guard let token = cookies.first(where: { $0.name == "CPL-coros-token" })?.value,
                      !token.isEmpty else { return nil }
                let region = cookies.first(where: { $0.name == "CPL-coros-region" })?.value
                let regionId = Int(region ?? "") ?? (parent.platform == .corosCN ? 2 : 1)
                let cookieString = cookies.map { "\($0.name)=\($0.value)" }.joined(separator: "; ")
                return "\(token);\(regionId);\(cookieString)"
            case .outbase:
                // 登录页打开时就可能有匿名 Sessionid，未校验就保存会误报已登录、
                // 上传时才报 Please log in。必须经服务端校验有效才算登上。
                var candidates: [String] = []
                if let sessionId = await extractSessionId(from: webView) { candidates.append(sessionId) }
                let cookies = await cookies(suffix: "outbase.cn", from: webView)
                for cookie in cookies where cookie.name.lowercased() == "sessionid" {
                    if !candidates.contains(cookie.value) { candidates.append(cookie.value) }
                }
                for candidate in candidates where await OutbaseAPI().validateSession(candidate) == true {
                    return candidate
                }
                return nil
            case .bryton:
                return await brytonCredential(from: webView)
            case .twoBulu:
                // 两步路取 2bulu.com 的完整 Cookie。自动检测时要求有像登录态的
                // Cookie（session/token/auth/uid/user/login），免得未登录的匿名
                // Cookie 误报已登录；用户点“重新检测”确认已登录后，完整 Cookie
                // 直接保存（Cookie 名口径待真机核对，平台侧校验不过会如实报错）。
                let cookies = await cookies(suffix: "2bulu.com", from: webView)
                guard !cookies.isEmpty else { return nil }
                let authLike = cookies.contains { cookie in
                    let name = cookie.name.lowercased()
                    return ["session", "token", "auth", "uid", "user", "login"]
                        .contains { name.contains($0) }
                }
                guard authLike || manual else { return nil }
                return cookies.map { "\($0.name)=\($0.value)" }.joined(separator: "; ")
            case .strava:
                let cookies = await cookies(suffix: "strava.com", from: webView)
                guard cookies.contains(where: { $0.name.contains("session") || $0.name.contains("remember") }) else { return nil }
                let cookieString = cookies.map { "\($0.name)=\($0.value)" }.joined(separator: "; ")
                guard await StravaAPI().validateWebSession(cookieString) else { return nil }
                return "cookie:" + cookieString
            default:
                return nil
            }
        }

        /// 百锐腾取凭证：localStorage 的 Meteor.loginToken / Meteor.userId 是登录的真凭据
        ///（正式版 BrytonWebApi.kt：列表靠注入这两项保持登录态；BrytonWebUploader.kt：
        /// 登录态就在 localStorage 的这两项里），brytonsport.com 的完整 Cookie 是
        /// REST 列表/下载要带的 Cookie 头（正式版 BrytonApi.kt 全程只带 Cookie 头）。
        /// 两个都要有才返回 Cookie 串：只有 Cookie 可能是未登录的匿名 Cookie，
        /// 只有 Meteor 会话则 REST 列表/下载没有 Cookie 头可用。
        /// Meteor 会话取到就立即调 BrytonAPI.setMeteorSession 写钥匙串
        ///（bryton_meteorLoginToken / bryton_meteorUserId，移动端 FIT 下载的
        /// X-User-Id / X-Auth-Token 就从这里读）；Cookie 串由调用方走 setCookie 存。
        private func brytonCredential(from webView: WKWebView) async -> String? {
            let loginToken = (try? await webView.evaluateJavaScript(
                "localStorage.getItem('Meteor.loginToken') || ''")) as? String ?? ""
            let userId = (try? await webView.evaluateJavaScript(
                "localStorage.getItem('Meteor.userId') || ''")) as? String ?? ""
            guard !loginToken.isEmpty, !userId.isEmpty else { return nil }
            BrytonAPI().setMeteorSession(loginToken: loginToken, userId: userId)
            let cookies = await cookies(suffix: "brytonsport.com", from: webView)
            guard !cookies.isEmpty else { return nil }
            return cookies.map { "\($0.name)=\($0.value)" }.joined(separator: "; ")
        }

        /// 本 WebView 自己的 Cookie 仓里取指定域名的 Cookie。
        private func cookies(suffix: String, from webView: WKWebView) async -> [HTTPCookie] {
            await withCheckedContinuation { continuation in
                webView.configuration.websiteDataStore.httpCookieStore.getAllCookies { all in
                    continuation.resume(returning: all.filter { $0.domain.hasSuffix(suffix) })
                }
            }
        }

        /// iGPSPORT：按安卓正式版多来源提取 token。
        /// persist:app-store 里的 global 可能是 JSON 字符串，也可能是对象；
        /// 只按对象读会在真机已登录时仍取不到。返回原始 JWT，
        /// IgpsportAPI.authHeaders 会统一加 Bearer 前缀。
        private func igpsportToken(from webView: WKWebView) async -> String? {
            let script = """
            (function(){try{
              function parseMaybe(v){try{return JSON.parse(v);}catch(e){return null;}}
              function fromValue(v){
                if(!v)return '';
                var o=parseMaybe(v);
                if(o){
                  if(o.access_token)return o.access_token;
                  if(o.token)return o.token;
                  var g=o.global;
                  if(typeof g==='string'){var gg=parseMaybe(g);if(gg&&gg.token)return gg.token;}
                  if(g&&g.token)return g.token;
                }
                return v.length>20?v:'';
              }
              var t=fromValue(localStorage.getItem('IGS--TOKEN')||'');
              if(!t)t=fromValue(localStorage.getItem('persist:app-store')||'');
              if(!t){
                var h=location.href||'';
                var i=h.indexOf('token=');
                if(i>=0){
                  var rest=h.substring(i+6);
                  var j=rest.indexOf('&');
                  if(j>=0)rest=rest.substring(0,j);
                  if(rest.length>20)t=decodeURIComponent(rest);
                }
              }
              if(!t){
                var stores=[localStorage,sessionStorage];
                for(var si=0;si<stores.length&&!t;si++){
                  var store=stores[si];
                  for(var n=0;n<store.length;n++){
                    var k=store.key(n)||'';
                    var lk=k.toLowerCase();
                    if(k.indexOf('IGS')>=0||lk.indexOf('token')>=0){
                      t=fromValue(store.getItem(k)||'');
                      if(t)break;
                    }
                  }
                }
              }
              if(!t){
                var cs=(document.cookie||'').split(';');
                for(var q=0;q<cs.length;q++){
                  var c=cs[q].trim();
                  var eq=c.indexOf('=');
                  if(eq>0){
                    var name=c.substring(0,eq);
                    if(name.indexOf('IGS')===0||name.toLowerCase().indexOf('token')>=0){
                      t=decodeURIComponent(c.substring(eq+1));
                      if(t)break;
                    }
                  }
                }
              }
              if(!t||typeof t!=='string')return '';
              if(t.indexOf('Bearer ')===0)t=t.substring(7);
              if(t.length<20||t.indexOf('.')<0)return '';
              return t;
            }catch(e){return '';}})()
            """
            let value = (try? await webView.evaluateJavaScript(script)) as? String
            guard let value, !value.isEmpty else { return nil }
            return value
        }

        /// 从 Cookie / localStorage 里找 Sessionid。取不到返回 nil，不报错、不崩溃。
        private func extractSessionId(from webView: WKWebView) async -> String? {
            let scripts = [
                "document.cookie",
                "localStorage.getItem('Sessionid')",
                "sessionStorage.getItem('Sessionid')",
            ]
            for script in scripts {
                let value = (try? await webView.evaluateJavaScript(script)) as? String
                guard let value, !value.isEmpty else { continue }
                if let found = Self.sessionId(in: value) { return found }
            }
            return nil
        }

        private static func sessionId(in text: String) -> String? {
            // Cookie 形如 "Sessionid=xxx; ..."；localStorage 直接就是值本身。
            if text.contains("Sessionid=") {
                let parts = text.split(separator: ";")
                for part in parts {
                    let kv = part.trimmingCharacters(in: .whitespaces).split(separator: "=", maxSplits: 1)
                    if kv.count == 2, kv[0] == "Sessionid" { return String(kv[1]) }
                }
                return nil
            }
            return text.count > 8 ? text : nil
        }
    }
}

// MARK: - 原生账号密码表单（WebView 兜底；API Key 平台用户名固定 "API_KEY"）
// 内部可见：实验室页（LabLoginView）复用同一套登录弹窗，不另写登录逻辑。
struct NativeLoginSheet: View {
    let platform: DataSource
    @ObservedObject var store: LoginPageStore
    @Environment(\.dismiss) private var dismiss
    @State private var username = ""
    @State private var password = ""
    @State private var message: String?
    @State private var busy = false

    private var isApiKey: Bool { platform.loginMethod == .apiKey }

    var body: some View {
        NavigationStack {
            Form {
                Section(isApiKey ? "\(platform.displayName) API Key 登录" : "\(platform.displayName) 账号登录") {
                    if isApiKey {
                        Text("用户名固定为 API_KEY，下面填你的 API Key（在 Intervals.icu 设置页底部复制）。")
                            .font(.caption).foregroundStyle(.secondary)
                        SecureField("API Key", text: $password)
                    } else {
                        TextField("账号 / 手机号 / 邮箱", text: $username)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                        SecureField("密码", text: $password)
                    }
                }
                if let message {
                    Section { Text(message).font(.caption).foregroundStyle(.secondary) }
                }
                Section {
                    Button(busy ? "正在登录…" : "登录") { login() }
                        .disabled(busy || password.isEmpty || (!isApiKey && username.isEmpty))
                }
                Section {
                    Text("账号密码只发给 \(platform.displayName) 官方登录接口，保存在本机钥匙串，不上传到作者服务器。")
                        .font(.caption2).foregroundStyle(.tertiary)
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color.appBackground)
            .preferredColorScheme(.light)
            .navigationTitle("\(platform.displayName) 登录")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("取消") { dismiss() }
                }
            }
        }
    }

    private func login() {
        guard let platformImpl = store.platform(for: platform) else {
            message = "\(platform.displayName) 待接入"
            return
        }
        busy = true
        let user = isApiKey ? "API_KEY" : username
        Task {
            do {
                try await platformImpl.login(username: user, password: password)
                let ok = await platformImpl.isLoggedIn()
                await MainActor.run {
                    busy = false
                    store.loggedIn[platform.rawValue] = ok
                    if ok { dismiss() } else { message = "登录未成功，请检查账号密码" }
                }
            } catch {
                await MainActor.run {
                    busy = false
                    message = "登录失败：\(error.localizedDescription)"
                }
            }
        }
    }
}
