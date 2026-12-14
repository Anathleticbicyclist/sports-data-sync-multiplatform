// 待真机验证
// 关于页：版本 9.8.1、检查更新、记录中心 / 轨迹合并 / 热力图 / 临时码表 / 实验室入口、
// 本次更新（v9.8.1）、开发者俱乐部链接、鸣谢、开源免费与赞赏、
// 体验许可证入口、邮件申请临时体验码卡片。
// 对应安卓 ui/AboutFragment.kt + fragment_about.xml，文案按安卓原文。
//
// 体验码门禁（五处：新建任务、轨迹合并、上传佳明伪装、设置页一对多互传、
// 自动同步开启；一对一不验）：
// - 本页只有轨迹合并入口验码（checkTrialAndRun，有码进、没码弹框，
//   “暂不使用”只关弹窗）；热力图、临时码表、记录中心入口不验码，直接进。
// - “体验许可证”行：查看许可证类型/有效期、输入或更新体验码（安卓 showLicenseInfoDialog 对应功能）。
// - 本页本身不验码，App 能点进来，原 UI 不动。
//
// 开发者凭证内置、用户不填，本页没有凭证填写入口，也不可见、不可复制；
// 凭证缺失（如松拓授权）时在登录页如实提示联系开发者。

import SwiftUI
import UIKit

struct AboutView: View {
    @EnvironmentObject private var engine: SyncEngine
    @EnvironmentObject private var license: TrialLicense
    @EnvironmentObject private var updateChecker: UpdateCheckerStore

    @State private var navigateToMerge = false
    @State private var navigateToHeatmap = false
    @State private var navigateToBikeComputer = false
    @State private var showChangelog = false
    @State private var showDisclaimer = false

    private static let projectURL = URL(string: "https://github.com/Anathleticbicyclist/sports-data-sync-multiplatform")!
    private static let releaseURL = URL(string: "https://github.com/Anathleticbicyclist/sports-data-sync-multiplatform/releases/tag/v9.7.5")!
    // 开发者俱乐部：安卓 AboutFragment.kt 原文链接（Outbase 俱乐部页）。
    private static let clubURL = URL(string: "https://outbase.cn/zeusfit/zeusfit-mk/sharePage.html?_bid=1005477&type=club&clubId=MTAxMjgz&timestamp=1787569599904&sign=b4604ad9041551e64ce90ea385a0029f")!

    var body: some View {
        ScrollView {
            VStack(spacing: 14) {
                AppPageTitle()
                logoCard
                toolsSection
                openSourceNote
                updateCard
                linksCard
                licenseCard
                trialEmailCard
                thanksCard
                donationCard
            }
            .padding(.horizontal, 14)
            .padding(.bottom, 110)
        }
        .background(Color.appBackground)
        .navigationBarHidden(true)
        .navigationDestination(isPresented: $navigateToMerge) { MergeView() }
        .navigationDestination(isPresented: $navigateToHeatmap) { HeatmapView() }
        .navigationDestination(isPresented: $navigateToBikeComputer) { BikeComputerView() }
        .sheet(isPresented: $showChangelog) { ChangelogSheet() }
        .alert("声明", isPresented: $showDisclaimer) {
            Button("知道了", role: .cancel) {}
        } message: {
            Text(disclaimerText)
        }
    }

    // MARK: Logo / 版本
    private var logoCard: some View {
        HStack(spacing: 14) {
            BrandLogoMark(size: 68)
            VStack(alignment: .leading, spacing: 4) {
                Text("鸡翅幸哲迈进OB")
                    .font(.system(size: 21, weight: .bold))
                    .foregroundStyle(Color.textPrimary)
                Text("让运动数据自由流动")
                    .font(.system(size: 14))
                    .foregroundStyle(Color.textSecondary)
                Text("开发体验版 v9.8.1")
                    .font(.system(size: 14))
                    .foregroundStyle(Color.brandBlue)
            }
            Spacer()
            Button {
                Task { await updateChecker.check(force: true) }
            } label: {
                Text(updateChecker.isChecking ? "检查中…" : "检查更新")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(Color.brandBlue)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background(Color.primaryLight.opacity(0.65))
                    .clipShape(Capsule())
                    .overlay(
                        Capsule().stroke(Color.brandBlue.opacity(0.35), lineWidth: 1)
                    )
            }
            .buttonStyle(.plain)
            .disabled(updateChecker.isChecking)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .androidCard()
    }

    // MARK: 功能入口（安卓同款彩色大卡片）
    private var toolsSection: some View {
        VStack(spacing: 12) {
            NavigationLink {
                RecordCenterView()
            } label: {
                entryContent(
                    icon: "📚",
                    title: "记录中心",
                    subtitle: "跨平台按日期检索已同步记录",
                    background: Color.primaryLight.opacity(0.55),
                    border: Color.brandBlue.opacity(0.55)
                )
            }
            .buttonStyle(.plain)

            Button {
                license.checkTrialAndRun { navigateToMerge = true }
            } label: {
                entryContent(
                    icon: "🧩",
                    title: "轨迹合并&透明贴纸",
                    subtitle: "轨迹合并与透明贴纸",
                    background: Color.primaryLight.opacity(0.55),
                    border: Color.brandBlue.opacity(0.55)
                )
            }
            .buttonStyle(.plain)

            Button {
                navigateToHeatmap = true
            } label: {
                entryContent(
                    icon: "🔥",
                    title: "热力图",
                    subtitle: "本地轨迹叠加路线热度",
                    background: Color.primaryLight.opacity(0.55),
                    border: Color.brandBlue.opacity(0.55)
                )
            }
            .buttonStyle(.plain)

            Button {
                navigateToBikeComputer = true
            } label: {
                entryContent(
                    icon: "⏱",
                    title: "临时码表",
                    subtitle: "骑行·跑步·徒步记录",
                    background: Color(red: 0.91, green: 0.97, blue: 0.92),
                    border: Color.successGreen.opacity(0.65)
                )
            }
            .buttonStyle(.plain)

            NavigationLink {
                LabLoginView()
            } label: {
                entryContent(
                    icon: "🧪",
                    title: "实验室",
                    subtitle: "实验性平台登录",
                    background: Color(red: 1.0, green: 0.96, blue: 0.88),
                    border: Color.orange.opacity(0.65)
                )
            }
            .buttonStyle(.plain)
        }
    }

    private func entryContent(
        icon: String,
        title: String,
        subtitle: String,
        background: Color,
        border: Color
    ) -> some View {
        HStack(spacing: 12) {
            Text(icon)
                .font(.system(size: 25))
            Text(title)
                .font(.system(size: 19, weight: .semibold))
                .foregroundStyle(Color.textPrimary)
                .lineLimit(1)
                .minimumScaleFactor(0.8)
            Spacer()
            Text("\(subtitle) ›")
                .font(.system(size: 13))
                .foregroundStyle(Color.textSecondary)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .padding(.horizontal, 18)
        .padding(.vertical, 17)
        .background(background)
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(border, lineWidth: 1.2)
        )
    }

    private var openSourceNote: some View {
        Text("本项目完全开源免费，如觉得项目对你有帮助，可赞赏支持作者后续功能迭代与问题修复。")
            .font(.system(size: 15))
            .foregroundStyle(Color.textPrimary)
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity)
            .androidCard()
    }

    // MARK: 本次更新
    private var updateCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text("📋 本次更新 (v9.8.1)")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(Color.textPrimary)
                Spacer()
                Button("详情") { showChangelog = true }
                    .font(.system(size: 14))
                    .foregroundStyle(Color.brandBlue)
            }
Text("📦 v9.8.1 同步安卓 9.7.5 并补齐：智骑ThinkRider 接入（登录/拉取/下载/上传双向）；ICU 课表推送到 iGPSPORT/百锐腾/迈金/智骑（迈金、智骑待真机验证），支持纯课表模式与附带课表")
            Text("📦 任务多来源 × 多目标；iGPSPORT 时区修正（不调整/+8/-8）；佳明伪装上传（需体验码）与佳明健康数据同步")
            Text("📦 新增本地文件夹、两步路（网页登录取 Cookie）；百锐腾可上传；Intervals.icu 可下载")
            Text("📦 轨迹合并：标题可编辑、搜索筛选、合并结果选目标直接上传、贴纸带轨迹线；记录中心：运动类型筛选、时间/距离排序、全选批量删除")
            Text("📦 热力图：平台/日期筛选、导出 PNG 轨迹线图分享；临时码表：暂停/继续、计圈（导出 FIT/GPX 带圈）")
            Text("📦 iGPSPORT 只保留网页登录（去掉账号密码死路）；以上新增项待真机逐项验证")
            Text("📦 v9.6.8 修复严重自动登录闪退 Bug（平台失效、无网、连不通平台会循环闪退导致无法启动）")
            Text("📦 v9.6.7 新增 Strava 同步；迈金坐标转换支持骑行台；优化自动重登；高驰上传去除 20KB 限制")
        }
        .font(.system(size: 14))
        .foregroundStyle(Color.textPrimary)
        .frame(maxWidth: .infinity, alignment: .leading)
        .androidCard()
    }

    // MARK: 链接
    private var linksCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 0) {
                Text("鸡翅幸哲迈进OB同步工具:")
                Link("开发者俱乐部", destination: Self.clubURL)
                    .foregroundStyle(Color.brandBlue)
            }
            HStack(spacing: 0) {
                Text("➠更新地址鸡翅幸哲迈进OB（开发体验版） 开发版:")
                Link("Github项目", destination: Self.projectURL)
                    .foregroundStyle(Color.brandBlue)
            }
            HStack(spacing: 18) {
                Link("GitHub 项目主页", destination: Self.projectURL)
                Link("v9.7.5 Release 页", destination: Self.releaseURL)
            }
            .foregroundStyle(Color.brandBlue)
        }
        .font(.system(size: 14))
        .foregroundStyle(Color.textPrimary)
        .frame(maxWidth: .infinity, alignment: .leading)
        .androidCard()
    }

    // MARK: 体验许可证
    private var licenseCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("体验许可证")
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(Color.textPrimary)
            infoRow(title: "许可证类型", value: license.licenseType)
            infoRow(title: "有效期至", value: license.licenseExpiry)
            infoRow(title: "设备 ID", value: license.deviceId)
            infoRow(title: "本地活动", value: "\(engine.downloadedActivities.count) 条")
            Button("输入 / 更新体验码") {
                license.dialog = TrialDialogState(isFirstUse: license.isFirstUse)
            }
            .font(.system(size: 15, weight: .medium))
            .foregroundStyle(Color.brandBlue)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .androidCard()
    }

    // MARK: 邮件申请临时体验码（与安卓同位置、同文案、同按钮、同预填）
    private var trialEmailCard: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("✉️ 邮件申请临时体验码")
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(Color.textPrimary)
            Text("还没有体验码？请将本机设备码、昵称、抖音号和一句话申请发送至：")
                .font(.system(size: 14))
                .foregroundStyle(Color.textPrimary)
            Text("muse-am4w@muse.ai")
                .font(.system(size: 15, weight: .medium))
                .foregroundStyle(Color.brandBlue)
            Text("每周三 17:00 集中处理发放，仅发放临时体验码，请勿重复发送。")
                .font(.system(size: 14))
                .foregroundStyle(Color.textPrimary)
            HStack(spacing: 12) {
                Button("复制邮箱") {
                    UIPasteboard.general.string = "muse-am4w@muse.ai"
                }
                Button("打开邮件申请") {
                    openTrialEmail()
                }
            }
            .font(.system(size: 15, weight: .medium))
            .foregroundStyle(Color.brandBlue)
            Text("Bug 反馈也可发送至此邮箱，邮件主题请写明。")
                .font(.system(size: 13))
                .foregroundStyle(Color.textSecondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .androidCard()
    }

    private func openTrialEmail() {
        let subject = "临时体验码申请"
        let body = "设备码：\(license.deviceId)\n昵称：\n抖音号：\n一句话申请："
        var components = URLComponents()
        components.scheme = "mailto"
        components.path = "muse-am4w@muse.ai"
        components.queryItems = [
            URLQueryItem(name: "subject", value: subject),
            URLQueryItem(name: "body", value: body),
        ]
        if let url = components.url {
            UIApplication.shared.open(url)
        }
    }

    private func infoRow(title: String, value: String) -> some View {
        HStack {
            Text(title)
                .foregroundStyle(Color.textPrimary)
            Spacer()
            Text(value)
                .foregroundStyle(Color.textSecondary)
        }
        .font(.system(size: 14))
    }

    // MARK: 鸣谢
    private var thanksCard: some View {
        VStack(spacing: 7) {
            Text("🙏 鸣谢")
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(Color.brandBlue)
            Text("感谢iGPSPORT、迈金、黑鸟单车、百锐腾、行者、捷安特、高驰、佳明、Wahoo、Outbase、Keep、咕咚、Zepp、Komoot、Suunto为运动用户提供的数据记录与存储服务")
            Text("感谢以下人员(均为骑行爱称)为软件测试提供的帮助：素甲粉、青岛AUV阿哲、清茶、萧、洪斌大哥、鸽子王腰果、rockozhao、胶州一哥大沽河河长赵铁柱、海参、兰兰大王、。、初夏飞雪bab、心急吃不了热豆付、青山依旧张指导、阿泽阿、泽、无名氏、我有一个朋友、N1d、ongoing33、七诗君、赵烨龙、狂踹瘸子那条好腿👊、小果冻儿、今晚打老虎、仗义多、凤倾")
            Text("鸣谢青岛AUV俱乐部")
            Text("如有问题，欢迎加入Outbase俱乐部跟主理人反馈。开发者:多吃两口")
        }
        .font(.system(size: 13))
        .foregroundStyle(Color.textSecondary)
        .multilineTextAlignment(.center)
        .frame(maxWidth: .infinity)
        .androidCard()
    }

    // MARK: 赞赏与声明
    private var donationCard: some View {
        VStack(spacing: 12) {
            Text("💰 赞赏支持")
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(Color.textPrimary)
            HStack(alignment: .top, spacing: 18) {
                VStack(spacing: 4) {
                    Image("reward_wechat")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 132, height: 132)
                    Text("微信赞赏码")
                        .font(.system(size: 12))
                        .foregroundStyle(Color.textSecondary)
                }
                VStack(spacing: 4) {
                    Image("reward_alipay")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 118, height: 118)
                    Text("支付宝收款码")
                        .font(.system(size: 12))
                        .foregroundStyle(Color.textSecondary)
                }
            }
            Text("本项目完全开源免费，您的赞赏将支持后续功能迭代与问题修复")
                .font(.system(size: 13))
                .foregroundStyle(Color.textSecondary)
                .multilineTextAlignment(.center)
            Text("本软件完全免费。赞赏自愿、无偿，不构成购买，不附带售后义务。")
                .font(.system(size: 13))
                .foregroundStyle(Color.textSecondary)
                .multilineTextAlignment(.center)
            Text("本软件与 iGPSPORT、迈金、黑鸟单车、行者、捷安特、高驰、佳明、Wahoo、Outbase 等平台，以及 OneLap、Strava、Intervals.icu 等，均无任何隶属、合作、授权或背书关系，并非上述任一平台的官方出品。")
                .font(.system(size: 13))
                .foregroundStyle(Color.textSecondary)
            Button("📜 开源软件免责声明") { showDisclaimer = true }
                .font(.system(size: 15, weight: .medium))
                .foregroundStyle(Color.brandBlue)
        }
        .frame(maxWidth: .infinity)
        .androidCard()
    }

    private var disclaimerText: String {
        """
        本软件按“现状”提供，不附带任何明示或默示担保。因使用本软件（包括但不限于数据同步、格式转换、登录、上传、下载、自动同步）而产生的数据偏差或丢失、账号异常、平台限制或封禁、第三方索赔等一切后果，均由使用者自行承担，作者不承担任何责任。

        本软件不收集您的个人数据，亦不向任何第三方或作者服务器传输您的数据。账号凭证仅保存在设备本地；活动数据仅在您主动触发同步时，上传至您选择的目标平台。

        本软件完全免费。页面中的赞赏为自愿、无偿的赠与行为，不构成购买商品或服务的对价，亦不构成任何服务合同关系，不附带任何售后义务。

        运动数据格式转换后（距离、均速等）可能与来源平台官方值有出入，请以官方数据为准。
        """
    }
}

// MARK: - 本次更新

private struct ChangelogSheet: View {
@Environment(\.dismiss) private var dismiss

var body: some View {
NavigationStack {
List {
Section("本次更新 (v9.8.1)") {
Text("📦 v9.8.1 同步安卓 9.7.5 并补齐：智骑ThinkRider 接入（登录/拉取/下载/上传双向）；ICU 课表推送到 iGPSPORT/百锐腾/迈金/智骑（迈金、智骑待真机验证），支持纯课表模式与附带课表")
Text("📦 任务多来源 × 多目标；iGPSPORT 时区修正（不调整/+8/-8）；佳明伪装上传（需体验码）与佳明健康数据同步")
Text("📦 新增本地文件夹、两步路（网页登录取 Cookie）；百锐腾可上传；Intervals.icu 可下载")
Text("📦 轨迹合并：标题可编辑、搜索筛选、合并结果选目标直接上传、贴纸带轨迹线；记录中心：运动类型筛选、时间/距离排序、全选批量删除")
Text("📦 热力图：平台/日期筛选、导出 PNG 轨迹线图分享；临时码表：暂停/继续、计圈（导出 FIT/GPX 带圈）")
Text("📦 iGPSPORT 只保留网页登录（去掉账号密码死路）；以上新增项待真机逐项验证")
Text("📦 v9.6.8 修复严重自动登录闪退 Bug（平台失效、无网、连不通平台会循环闪退导致无法启动）")
Text("📦 v9.6.7 新增 Strava 同步；迈金坐标转换支持骑行台；优化自动重登；高驰上传去除 20KB 限制")
}
Section("已知待验证") {
Text("• 各平台登录与上传需真机逐个验证")
Text("• iOS 设备 ID 与体验码发码是否对得上")
Text("• Strava、Wahoo、MyWhoosh、Zwift、松拓、百锐腾、CyCity 平台文件已落盘、注册表已接入，登录与同步待真机逐个验证")
}
}
.navigationTitle("本次更新")
.navigationBarTitleDisplayMode(.inline)
.toolbar {
ToolbarItem(placement: .cancellationAction) {
Button("关闭") { dismiss()}
}
}
}
}
}
