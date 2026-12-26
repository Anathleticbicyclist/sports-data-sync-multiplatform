[English](README_EN.md) | 中文

# 🚴 鸡翅幸哲迈进OB(开发体验版)

<p align="center"><img src="app_icon/app_icon_512.png" width="128" alt="App图标"/></p>

**让运动数据自由流动 — 二十+ 家平台运动数据互传工具**

[![Android](https://img.shields.io/badge/Platform-Android-green)](https://developer.android.com)
[![Kotlin](https://img.shields.io/badge/Language-Kotlin-blue)](https://kotlinlang.org)
[![License](https://img.shields.io/badge/License-MIT%20%2B%20NO%20CLAUDE-yellow)](LICENSE)
[![Version](https://img.shields.io/badge/Version-v9.8.6-brightgreen)]()
[![Dev](https://img.shields.io/badge/Type-开发体验版-orange)]()

一款 Android 运动数据迁移工具，支持在 **iGPSPORT（国内/国际）/ 行者 / 迈金 / 黑鸟单车 / 百锐腾 / 捷安特 / Outbase / Intervals.icu / 佳明（国际/中国）/ 高驰（中国/国际）/ Wahoo / Strava / MyWhoosh / Zwift / Keep / 咕咚 / Zepp / Komoot / 智骑 ThinkRider / CyCity / Suunto / 两步路 / Fitbit / Polar / Withings / TrainingPeaks** 等 25+ 家平台之间同步运动记录（FIT/GPX），支持国内区与国际区互传。能力边界如实标注：百锐腾支持下载（FIT/GPX）、上传开发中；捷安特、Outbase 仅支持上传；MyWhoosh、Zwift、咕咚、Zepp 仅作下载来源；Keep 下载 + 半自动导入；Strava 仅作上传目标（网页版上传，需网页登录），代码内有下载分支但需自备 Strava API 客户端凭证、App 未内置；Suunto 的 OAuth2 代码已接入但内置客户端凭证为空，需自备凭证后才可用；两步路登录可校验，记录仅读本地缓存、上传未实现，暂不能正常同步；Fitbit 仅拉取活动列表、无文件下载；Polar、Withings、TrainingPeaks 为实验室骨架，暂不可用；本地文件夹为手机本机存储目标，非平台。

An Android workout-data migration tool that syncs workout records (FIT/GPX) across **iGPSPORT (China / International) / Xingzhe / Magene / Blackbird / Bryton / Giant / Outbase / Intervals.icu / Garmin (International / China) / COROS (China / International) / Wahoo / Strava / MyWhoosh / Zwift / Keep / Codoon / Zepp / Komoot / ThinkRider / CyCity / Suunto / 2bulu / Fitbit / Polar / Withings / TrainingPeaks** — 25+ platforms in total. It supports transfers between China and international regions. Capability boundaries are stated as they are: Bryton supports download (FIT/GPX) with upload still in development; Giant and Outbase support upload only; MyWhoosh, Zwift, Codoon and Zepp are download-only sources; Keep supports download plus semi-automatic import; Strava is an upload target only (web upload, requires web login) — a download branch exists in the code but needs your own Strava API client credentials and none are built in; Suunto's OAuth2 code is wired up but its built-in client credentials are empty, so you must supply your own before it works; 2bulu can verify a login, but records are read from the local cache only and the upload call is not implemented, so it cannot sync normally yet; Fitbit only fetches the activity list with no file download; Polar, Withings and TrainingPeaks are lab skeletons and currently unusable; the local folder is on-device storage, not a platform.

> 📋 版本更新日志已移至文末：[📋 更新日志](#-更新日志)

> ⚠️ **开发版仅供测试体验**，部分平台功能有限制，详见下方"已知问题与限制"。

---

## 📱 应用信息

| 项目 | 内容 |
|------|------|
| 应用名称 | 鸡翅幸哲迈进OB(开发体验版) |
| 包名 | `com.jichi.ob.dev` |
| 当前版本 | v9.8.6 |
| 最低系统 | Android 8.0 (API 26) |
| 目标系统 | Android 16 (API 36) |
| 开发语言 | Kotlin |
| 稳定版下载 | [点击下载稳定版](https://github.com/Anathleticbicyclist/sync-igpsport-magene-onelap-xingzhe-data-to-outbase)（日常使用建议稳定版，更加稳定） |
| 体验版下载 | [v9.8.6 APK](https://github.com/Anathleticbicyclist/sports-data-sync-multiplatform/releases/download/v9.8.6/jichi-ob-dev-9.8.6.apk)（APK 仅作为 Release 资产，代码仓内不含安装包） |
| iOS 版 | [SportsDataSyncIOS-unsigned.ipa](https://github.com/Anathleticbicyclist/sports-data-sync-multiplatform/releases/download/v9.8.6/SportsDataSyncIOS-unsigned.ipa)（iOS 9.8.6 未签名 IPA，需自签安装，见下方说明） |
| 用户手册 | [v9.8.4 完整使用手册 (PDF)](docs/manual-v9.8.4.pdf) |
| 联系我们 | [加入Outbase俱乐部](https://outbase.cn/zeusfit/zeusfit-mk/sharePage.html?_bid=1005477&type=club&clubId=MTAxMjgz&timestamp=1787569599904&sign=b4604ad9041551e64ce90ea385a0029f)（反馈问题、测试新功能、与主理人交流） |

> 若github无法下载软件可关注抖音【多吃两口】从主页抖音群获取。

### 🍎 iOS 版说明（未签名 IPA）

- 版本：iOS 9.8.6，界面对标安卓四页（登录 / 设置 / 同步 / 关于），全屏显示。
- 功能与界面对齐安卓版，支持二十+平台运动数据互传，新增智骑 ThinkRider 训练记录拉取与 ICU 课表推送智骑&迈金（顽鹿），关于页含体验码邮件申请入口。体验功能可能有 Bug，欢迎邮件反馈。
- 安装方式：IPA 未签名，需用 AltStore 或 Sideloadly 自签安装到 iPhone；免费 Apple ID 签名证书 7 天过期，到期后需重新自签。
- 下载：[SportsDataSyncIOS-unsigned.ipa](https://github.com/Anathleticbicyclist/sports-data-sync-multiplatform/releases/download/v9.8.6/SportsDataSyncIOS-unsigned.ipa)，与 Android APK 同在 v9.8.6 Release 资产中。

> 🧩 源码说明（重要）：`smali_source/` 是 v9.7.4 时期的出包源历史快照（仅作结构参考，**勿据此回编 9.8.1**；其 `res/layout/fragment_about.xml` 已按 9.8.1 补齐关于页两卡，但 smali 指令仍是 9.7.4 快照；见 [smali_source/README.md](smali_source/README.md) 防呆说明，9.8.1 出包源以 Release 全量源码包为准）；`app/src/main/java/` 是 9.7.0 APK 的 Java/Kotlin 反编译参考树，文件已补齐（118 个，含合并、新建任务、体验码、热力图、临时码表），但**不能直接 gradle 编译**——它是反编译产物，且模型层仍是 9.6.8 版本。详见 [源码说明.md](源码说明.md)。

---

## 📱 界面预览（五个界面）

<p align="center">
  <img src="screenshots/page0_splash.png" width="170" alt="开屏动画"/>
  <img src="screenshots/page1_login.png" width="170" alt="登录页"/>
  <img src="screenshots/page2_settings.png" width="170" alt="数据同步设置页"/>
  <img src="screenshots/page3_sync.png" width="170" alt="同步页"/>
  <img src="screenshots/page4_about.png" width="170" alt="关于页"/>
</p>

<p align="center">
  <img src="screenshots/page5_darkmode.png" width="430" alt="深色模式全面适配"/>
</p>
<p align="center">v9.2.9 起深色模式全面适配：跟随系统 / 浅色 / 深色三态，登录、设置、同步、关于全页面深色化</p>

| 页面 | 功能 |
|------|------|
| 开屏动画 | 浅蓝渐变开屏，显示"鸡翅幸哲迈进OB · 让运动数据自由流动" |
| 登录 | 顶部品牌横幅；一键登录检测（检测按钮 + 自动检查登录态开关）；Outbase 独立专区；已登录平台(8)以卡片展示条数与上/下传统计，可重新登录；底部四 Tab |
| 数据同步设置 | 数据来源（单选）、同步目标（可多选，Keep 标注半自动导入）；提示已隐藏的来源/目标数量；同步数量与跳过条数滑块；迈金坐标 GCJ-02→WGS-84 三开关（七牛云建议关、fit_content 建议开、文件夹本地转换） |
| 同步 | 同步任务卡片（多来源×多目标，可运行、增量自动）、新建任务；统计卡片（上传/跳过/失败）；后台自动同步（检测间隔 15 分钟，WorkManager 跨开机恢复）；开始同步，停止/测试/复制/清记忆；运行日志（前台显示最近 3 条，可看完整日志、暂停滚动、清空） |
| 关于 | 版本信息与检查更新；记录中心、轨迹合并&透明贴纸、热力图、临时码表、实验室入口；本次更新(v9.8.6)；开源免费与赞赏支持 |

> **v7.7.7 起全面 UI 重塑**：扁平化、清新、前卫的设计风格（参考现代移动端设计语言），主色统一为天蓝 `#2B8CFF`，四个页面风格继承统一；平台品牌色小圆点是设计亮点（设置页选中时圆点点亮为对应品牌色）。

---

## ⚠️ 已知问题与限制

使用前请务必了解以下已知问题：

| 问题 | 影响范围 | 说明 | 状态 |
|------|---------|------|------|
| **佳明中国速度较慢** | 佳明中国上传/下载 | ~~佳明中国connectapi服务器处理速度较慢，上传约需30-60秒，获取活动列表约需10-30秒~~ **v7.9.0 已优化**：佳明中国改为 DI Token 直连 connectapi 取数/上传（不再走 WebView 慢路径），速度显著提升，与国际区一致 | v7.9.0已优化 |
| **迈金上传API直传** | 迈金作为同步目标 | **v7.6.3 已支持**：顽鹿OTM新上传接口API直传（`/api/otm/ride_record/upload/fit`，字段`jilu0`+token鉴权），上传后约15-20秒异步入库，可在顽鹿官网"自行车→OTM→我的活动"查看。**v7.6.7起为纯API直传（移除WebView兜底），后台自动同步也支持迈金** | v7.6.7已优化 |
| **迈金重启后需重新登录** | 迈金作为数据源/同步目标 | 应用重启后迈金(顽鹿OTM)登录态可能失效。已自动处理：启动时自动登录检测，失效自动用 refresh_token 刷新；仅当刷新失败时才需手动重新登录 | 自动处理 |
| **Outbase仅支持上传** | Outbase作为数据源 | Outbase为聚合上传平台，仅支持上传，不支持从Outbase下载 | 平台限制 |
| **黑鸟数据同步异常** | 黑鸟单车作为数据源 | **v7.6.5起已优化**：黑鸟导出从GPX升级为标准FIT构建（含累计distance字段），各平台解析一致，里程/均速/极速对齐原始数据。仍存在黑鸟平台自身解析问题（原始设备数据导入黑鸟后爬升等可能偏差），详见FAQ | v7.6.5已优化FIT格式，平台侧问题无法解决 |
| **行者手机记录数据无法入库顽鹿** | 行者手机App记录作为数据源 | 行者手机App导出的FIT文件格式不完全符合标准（data_size、CRC、时间戳等非标准写法），**顽鹿运动（迈金OTM）等解析严格的平台无法入库**（上传成功但列表无数据或显示异常）。**建议**：行者手机记录用户同步目标优先选择 Outbase（兼容性良好、可正常解析显示） | 平台兼容性问题，建议改用Outbase目标 |
| **iGPSPORT→Wahoo部分文件上传失败** | iGPSPORT上传到Wahoo | 部分iGPSPORT导出的FIT文件存在时间戳溢出（接近2^32）和字符串字段混入二进制数据的问题，导致Wahoo服务器解析失败（报错invalid ASCII control character或Mysql2::Error），这部分文件成功被解析的概率为50~80%，格式正常的文件可正常上传 | 已知问题，考虑FIT转GPX方案（可能丢失功率、心率、踏频等传感器数据） |
| **Wahoo令牌数量超限** | Wahoo登录 | Wahoo规定每个用户最多保留10枚未撤销令牌。**v7.6.0修复版起已彻底解决**：凭证自动复用/刷新，刷新后自动撤销旧令牌，不会累积超限。旧版本曾有此问题，升级到 v7.6.0 修复版即可；若当前账号已超限，按常见问题指引手动撤销一次即可恢复 | v7.6.0修复版已解决 |
| **两步验证(MFA)** | 佳明中国/国际登录 | 佳明账号若开启两步验证，需先在佳明App中关闭，当前版本不支持MFA验证码输入 | 已知限制 |
| **佳明频繁登录触发风控** | 佳明中国/国际登录 | 佳明对同一账号/设备/IP短时间频繁登录（尤其失败尝试）会临时限流（429）或触发人机验证，冷却期约数小时到一天（表现为"过一天才行"）。**请保证账号密码一次性输对**，**勿同时登录开发体验版与正式版**；若提示风控请勿反复尝试，等冷却期过后再登录 | 服务端风控，无法绕过；软件内已有失败提示 |
| **高驰活动列表仅200条** | 高驰作为数据源 | v7.6.3及之前版本，高驰活动列表只拉取第一页（每页最多200条），超过200条的活动无法获取。**v7.6.4 已修复**：改为循环翻页，支持拉取全部活动记录。升级到 v7.6.4 或更新版本即可 | v7.6.4已修复 |

---

## 📖 使用说明

### 快速开始

1. **安装APK**：下载最新版本APK，允许安装未知来源应用
2. **授予权限**：首次打开授予存储权限（用于保存下载的FIT文件）
3. **登录平台**：在登录页点击对应平台卡片，完成登录
4. **选择同步方向**：在同步设置页选择"数据来源"和"同步目标"
5. **设置参数**：调整同步数量、跳过数量（可选）
6. **开始同步**：点击"开始同步"按钮，查看运行日志

### 登录各平台

| 平台 | 登录方式 |
|------|---------|
| iGPSPORT | 账号登录 |
| 行者 | 账号登录 |
| 迈金 | 账号登录 |
| 智骑 ThinkRider | 账号登录（纯API） |
| 黑鸟单车 | 账号登录 |
| 百锐腾 | 账号登录 |
| 捷安特 | 账号登录（纯API直传） |
| Outbase | 手机号验证码登录 |
| Intervals.icu | 个人 API Key（官方开放 API 直传） |
| 佳明国际 | 账号登录 |
| 佳明中国 | 账号登录 |
| Keep | 手机号+密码登录（纯API） |
| 咕咚 | 手机号+密码登录（纯API） |
| Zepp | 邮箱/手机号+密码登录（纯API） |
| Komoot | 邮箱+密码登录（官方内部API，纯HTTP） |
| 松拓Suunto | OAuth2授权登录（需开发者凭证） |
| 高驰中国 | 账号登录 |
| 高驰国际 | 账号登录 |
| Strava | 网页账号登录（浏览器内登录成功后自动保存登录态） |
| Wahoo | 账号登录 |
| MyWhoosh | 账号+密码登录（纯API） |
| Zwift | 账号+密码登录（纯API） |
| CyCity | 手机号+密码登录 |
| 两步路（户外助手） | 网页账号登录（浏览器内登录后保存 Cookie） |
| TrainingPeaks | OAuth2 授权登录（实验室，未实现同步） |
| Fitbit | OAuth2 授权登录（实验室，仅活动列表） |
| Polar | OAuth2 授权登录（实验室骨架） |
| Withings | OAuth2 授权登录（实验室骨架） |
| 本地文件夹 | 系统文件夹授权（本机存储目标，非平台） |

> ⚠️ **佳明账号**：若开启两步验证(MFA)，需先在佳明App中关闭，当前版本不支持MFA验证码输入。**佳明对频繁登录有风控（限流/人机验证）**：请保证账号密码一次性输对，勿同时登录开发体验版与正式版；若登录失败提示风控，请勿反复尝试，过几小时或次日再登录。

### 同步操作

1. **数据来源**：选择从哪个平台下载活动记录（左侧四列网格，单选）
2. **同步目标**：选择上传到哪些平台（右侧四列网格，Outbase 与 Intervals.icu 并排一行，**支持多选**，一条运动自动分发到所有勾选目标）
3. **同步数量**：滑动条设置每次同步的活动数量（1~50条）
4. **跳过数量**：滑动条设置跳过最近的N条活动（用于增量同步）
5. **开始同步**：点击后自动执行"下载→保存→上传"流程
6. **停止同步**：同步过程中可随时点击停止

**同步流程**：
```
获取活动列表 → 下载FIT文件 → 保存到本地 → 上传到所有目标平台 → 记录同步记忆
```

### 高级功能

| 功能 | 说明 |
|------|------|
| **后台自动同步** | WorkManager系统调度，间隔15分钟~1小时可调，跨开机自动恢复，同步中显示前台通知，完成后显示可清除摘要通知 |
| **测试下载** | 单条下载验证，用于测试平台登录和下载功能是否正常 |
| **同步记忆** | 已同步的活动自动跳过，避免重复上传，上限10000条 |
| **清除同步记忆** | 清除所有同步记录，下次同步将重新全量上传 |
| **运行日志** | 实时显示同步过程中的详细日志，便于排查问题 |
| **文件本地存储** | 下载的FIT文件保存到 `Download/鸡翅幸哲迈进OB/` 目录 |

### 常见问题

**Q: 同步失败怎么办？**
A: 查看运行日志中的错误信息，常见原因：
- 登录态过期 → 重新登录对应平台
- 网络问题 → 检查网络连接
- 平台服务器限流 → 等待一段时间后重试
- 文件格式不支持 → 确认目标平台支持FIT格式

**Q: 为什么有些活动被跳过了？**
A: 已同步的活动会被自动跳过（同步记忆）。如需重新上传，点击"清除同步记忆"。

**Q: 下载的文件在哪里？**
A: 保存在手机存储的 `Download/鸡翅幸哲迈进OB/` 目录，可用文件管理器查看。

**Q: 佳明中国为什么这么慢？**
A: **v7.9.0 已优化**：此前佳明中国依赖 connectapi 服务器处理（上传约30-60秒），且部分操作走 WebView 慢路径；v7.9.0 改为 **DI Token 直连 connectapi** 取数与上传，速度与国际区一致，无需再等待长时间处理。

**Q: 佳明（中国/国际）经常登录不上，提示失败，过一天又好了？**
A: 这是**佳明服务端风控**。佳明对同一账号/设备/IP 短时间频繁登录（尤其失败尝试）会临时限流（429）或触发人机验证，冷却期约数小时到一天，冷却后自动恢复。这是佳明服务器机制，本软件无法绕过。请遵循以下建议：
- **保证账号密码一次性输对**，避免因输错触发风控
- **勿同时登录开发体验版与正式版**，同一账号多端交替登录会加速触发限流
- 若登录失败提示风控/限流，**请勿反复尝试**，等几小时或次日再登录
- 若账号开启两步验证(MFA)，需先在佳明App中关闭（本软件暂不支持MFA验证码）
- 已登录状态下正常同步不受影响，无需重复登录

**Q: 行者上传到iGPSPORT时间不对？**
A: 已解决。v7.5.2起行者→iGPSPORT改用GPX优先下载，时间戳正确，无8小时时差。

**Q: 行者手机记录的数据，同步到其他平台显示异常（无数据/解析失败）？**
A: 行者 App 导出的 FIT 文件格式不完全符合标准（data_size、CRC、时间戳等存在非标准写法）。**顽鹿运动（迈金 OTM）等解析严格的平台无法入库这部分手机记录的数据**（上传成功但列表中无数据或显示异常）；Outbase 对行者 FIT 兼容性良好，可正常解析显示。
- **建议**：使用行者手机 App 记录数据的用户，同步目标优先选择 **Outbase**，这是最稳妥的同步通道。

**Q: 上传到黑鸟失败（提示 FIT_FILE_ERROR / HTTP 500 / 文件无法解析）？**
A: 黑鸟要求标准 FIT 文件，历史版本 GPX 转 FIT 不完整导致黑鸟无法解析（v6.2.x 存在 FIT_FILE_ERROR；v6.4.1~v6.4.3 修复"黑鸟上传 HTTP 500"和"时间偏移8小时"，改用官方 gpx2fit 转换）。**v6.4.x 起已解决**，当前版本正常上传。若仍失败，多为源文件本身异常（如 iGPSPORT 导出的异常 FIT），可换数据源测试。

**Q: 黑鸟上传到其他平台失败，或公里数异常增加怎么办？**
A: 黑鸟单车作为**数据源**（黑鸟 → 其他平台）时，部分记录可能因黑鸟自身的记录格式与目标平台解析、适配方式的差异，出现**上传失败、乱码、距离/公里数异常增加**（数据被重复解析或多算）、字段错乱等问题。这是黑鸟数据的兼容性问题，**不是本软件故障**，且不同批次记录表现不一（有的正常、有的异常）。

推荐解决方案（**清洗法**）：把黑鸟数据**先同步到行者，再从行者转发到目标平台**。行者平台会对传入的 FIT/GPX 做一次完整的解析与重新标准化，相当于对黑鸟原始数据做了一遍**筛选和清洗**，转换后的数据能够更好地被其他平台识别，显著降低上传失败与公里数异常的概率。

操作步骤：
1. 来源选「黑鸟单车」→ 目标选「行者」，执行一次同步（黑鸟 → 行者）
2. 再来源选「行者」→ 目标选其他目标平台，执行一次同步（行者 → 目标）

> 💡 行者对数据的清洗/标准化作用，与迈金 GCJ-02 坐标转换类似，都是通过中间平台规范化后再分发，兼容性更好。若清洗后仍有单条记录异常，可换数据源或手动导出该条记录重新上传。

**Q: 黑鸟平台的数据为什么和原始设备（iGPSPORT/迈金等）对不上？**
A: 这是**黑鸟平台自身的解析问题**，不是本软件故障。经逐条对比验证：
- iGPSPORT码表原始FIT数据（距离/爬升/速度等）是准确的
- 将原始FIT导入黑鸟后，黑鸟官网/APP显示的部分数据（尤其爬升）可能与原始数据有明显差异（如爬升减半）
- 本软件从黑鸟API获取的数据，与黑鸟官网显示的数据一致；同步到其他平台后，其他平台显示的也是黑鸟的数据
- **结论**：数据差异产生在"原始设备→黑鸟"这一步，黑鸟对导入数据的重新解析/计算导致了偏差，本软件无法干预黑鸟平台的解析逻辑

**建议**：
- 若对数据精度要求高，优先使用原始设备（iGPSPORT/迈金等）作为数据源，跳过黑鸟中转
- 若必须使用黑鸟数据，可接受黑鸟平台的解析结果，或使用"行者清洗法"（见上一条）中转后再分发

**Q: 黑鸟作为数据源，哪些问题是本软件无法解决的？**
A: 以下问题源于黑鸟平台本身，本软件无法修复：
1. **爬升数据偏差**：黑鸟对导入数据的爬升重新计算，可能与原始设备差异较大（GPS海拔 vs 气压计海拔）
2. **部分记录缺失**：黑鸟API返回的活动列表可能不包含全部历史记录（官网有但API未返回）
3. **功率数据异常**：黑鸟API返回的功率字段可能偏高或偏低，本软件已做×0.78校准，但不同记录校准系数可能不同
4. **坐标偏移**：黑鸟使用GCJ-02坐标，上传到WGS84平台（佳明/Wahoo等）时本软件已自动转换，但转换精度有限

**Q: 黑鸟导出的FIT文件，各平台解析都一致吗？**
A: **v7.6.5起一致**。此前版本黑鸟导出为GPX格式，各平台对GPX的distance重算逻辑不同，导致距离不一致。v7.6.5改为直接构建标准FIT（含累计distance字段），各平台读取同一份数据，解析结果一致。经20条记录验证，里程/均速/极速/骑行时间与黑鸟原始数据对齐。

**Q: iGPSPORT 登录成功，但获取列表/上传报 403（Token has expired）？**
A: 这是"旧通行证"问题——登录页 WebView 残留了**过期的 localStorage/cookie**，重新登录时 app 提取到旧 token，看似登录成功实则已失效。
- 影响版本：**v7.6.0 修复版之前**的所有版本都可能遇到（登录态只解析 JWT 不校验有效期）
- **解决版本：v7.6.0 修复版起**，登录页提取 token 后会真实校验，无效自动清缓存强制重新登录
- 升级到 **v7.6.0 修复版或更新版本**即可；若已升级仍遇 403，到登录页重新登录一次（会自动清缓存）

**Q: iGPSPORT 登录页打开空白/加载不出来（尤其华为/鸿蒙旧机型）？**
A: 这是 App 内 WebView 内核较旧、跑不动新版 iGPSPORT 登录页导致的（常见于华为/鸿蒙旧机型，现象为登录页**白屏、一直转圈**；系统自带浏览器却能正常打开）。为此本仓库提供 **iGPSPORT 适配版（鸿蒙测试版 v7.7.3-hw）**：iGPSPORT 登录改为**手机号验证码登录**（原生表单，不依赖网页渲染），华为旧机型也能正常登录同步。
- 该版本**仅适配 iGPSPORT 登录方式**，其余功能与正式版一致
- 独立包名 `com.jichi.ob.hw`，可与正式版共存，互不影响
- **不使用 iGPSPORT / 非华为手机 / 登录页正常 → 请忽略此版本，使用正式版即可**
- 下载：`鸿蒙安卓卓易通特别适配版本/鸡翅幸哲迈进OB_鸿蒙测试版_v7.7.3-hw.apk`

**Q: 佳明中国批量上传失败，提示 "Required SETTINGS preface not received"？**
A: 这是 OkHttp HTTP/2 连接握手不稳定的连接层错误，与佳明服务器无关：
- 影响版本：v7.5.1 ~ v7.5.9（佳明中国可用但约24%上传失败率，下载偶发同因失败）
- **解决版本：v7.6.0 起**强制 HTTP/1.1 + 连接错误自动重试（最多3次），上传/下载均修复
- 升级到 **v7.6.0 或更新版本**即可

**Q: 开启自动同步后闪退？**
A: Android 14+ 前台服务类型问题，v7.5.5~v7.5.7 曾出现（InvalidForegroundServiceTypeException）。**v7.5.8 起已修复**（显式声明 DATA_SYNC 前台服务类型 + 全局崩溃捕获）。当前版本正常。

**Q: 日志显示"上传失败"但实际是重复文件（行者 9006 / Wahoo 422）？**
A: 重复文件被误计为"失败"的统计问题：
- 影响版本：v7.5.9 之前
- **解决版本：v7.5.9 起**统一归为"跳过"并自动记入同步记忆，下次检测直接跳过，统计更准确。当前版本正常。

**Q: 迈金同步提示"获取列表失败"或"同步失败"怎么办？**
A: 这是迈金(顽鹿OTM)登录态失效的已知问题。**v7.5.9 起已自动处理**：应用启动时会自动检测迈金登录态，若失效会尝试用 refresh_token 自动刷新（日志显示"🔄 迈金 登录态失效，已自动刷新"），无需手动操作。仅当 refresh_token 也失效（日志显示"❌ 迈金 登录失效，请重新登录"）时，需要手动重登：
1. 前往登录页重新登录迈金账号
2. 若首次登录后仍失败，可再点一次重新登录，直到活动列表加载成功
3. 登录态恢复后即可正常同步

> ⚠️ **提示**：若启动日志显示"❌ 迈金 登录失效，请重新登录"，说明自动刷新失败，需到登录页重新登录迈金；登录成功后下次启动即会自动检测并保持登录态。

**Q: 提示"Wahoo令牌数量超限"或登录报错"Too many unrevoked access tokens"怎么办？**
A: Wahoo规定每个用户在本应用下最多保留 **10枚未撤销令牌**。部分版本存在bug会导致频繁新建令牌、旧令牌未撤销不断累积，最终触发超限：

| 版本 | 是否有此问题 |
|------|-------------|
| v7.5.4 ~ v7.5.8 | ✅ 无问题（有令牌复用机制，登录前自动复用/刷新已有令牌） |
| **v7.5.9** | ❌ **有问题**（启动登录检测会清除Wahoo本地凭证，重登每次新建令牌） |
| **v7.6.0（首版）** | ❌ **有问题**（同上） |
| **v7.6.0（修复版）及以后** | ✅ 无问题（启动检测保留凭证 + 重登自动复用/刷新 + 刷新后自动撤销旧令牌） |

**请升级到 v7.6.0（修复版）或最新版本**，正常使用不会再触发令牌超限。

如果当前账号已经超限（日志提示已达10枚上限），需要先释放名额：
1. 打开手机上的 **Wahoo官方App**
2. 进入 **设置(Settings) → 已授权应用(Authorized Apps)**（旧版路径：Today → Profile → Authorized Apps）
3. 找到"鸡翅幸哲迈进OB"，点击 **撤销授权(Deauthorize)**
4. 回到本应用重新登录即可

> 💡 v7.6.0（修复版）起：重新登录时会**自动复用已有令牌**或**自动刷新**（不会新建多余令牌）；令牌刷新后会自动撤销旧令牌。若长期不用（超过60天），Wahoo会自动清理未撤销令牌。仅当所有旧令牌都失效时，才需要按上面步骤手动撤销释放名额。

**Q: 高驰活动列表只能拉取200条，超过200条无法获取怎么办？**
A: 这是高驰分页逻辑的 bug——活动列表接口每页最多返回200条，旧版本只请求第一页，导致超过200条的活动无法获取。

| 版本 | 是否有此问题 |
|------|-------------|
| v7.6.3 及之前 | ❌ 有问题（只拉第一页，最多200条） |
| **v7.6.4 及以后** | ✅ 已修复（循环翻页，支持拉取全部活动记录） |

**请升级到 v7.6.4 或最新版本**，高驰作为数据源时可拉取全部活动记录（同步数量设多少就拉多少，最多1000条）。

---

## ✨ 功能特性

### 平台数据互传

| 平台 | 下载(源) | 上传(目标) | 说明 |
|------|:---:|:---:|------|
| **iGPSPORT** | ✅ | ✅ | 迹驰码表数据，OSS直传上传；支持接收 Intervals.icu 课表推送 |
| **行者** | ✅ | ✅ | 行者APP数据，官方开放API |
| **迈金** | ✅ | ✅ | 顽鹿OTM API直传上传（v7.6.3），支持GCJ-02→WGS84坐标转换；支持接收 Intervals.icu 课表下发（v9.7.5） |
| **智骑 ThinkRider** | ✅ | ✅ | v9.7.5 新增：训练记录下载（按记录导出 FIT）+ 上传直传，双向互传 |
| **Intervals.icu** | ✅ | ✅ | 活动/FIT 下载 + FIT 上传（双向，官方开放 API）；课表下载并推送下发到 iGPSPORT / 百锐腾 / 智骑 / 迈金(顽鹿)（v9.7.5 起新增智骑、迈金） |
| **黑鸟单车** | ✅ | ✅ | v7.6.5起导出为标准FIT（含累计distance），各平台解析一致 |
| **百锐腾** | ✅ | 🚧 活动上传开发中 | v8.8.0起支持FIT下载（DDP协议）；支持接收 Intervals.icu 课表推送 |
| **捷安特** | ❌ | ✅ | 捷安特骑行，账号密码纯API直传（v7.7.4），暂不支持下载 |
| **Outbase** | ❌ | ✅ | 仅目标平台，聚合上传 |
| **佳明国际** | ✅ | ✅ | Garmin Connect国际区，mobile SSO+DI Token |
| **佳明中国** | ✅ | ✅ | Garmin Connect中国区，mobile SSO+DI Token（参考garth库），v7.9.0起 DI Token 直连 connectapi 取数/上传，速度与国际区一致 |
| **高驰中国** | ✅ | ✅ | COROS中国区，OSS+fit/import上传 |
| **高驰国际** | ✅ | ✅ | COROS国际/欧洲区，AWS S3上传 |
| **Strava** | ❌ | ✅ | 仅作上传目标（网页版上传，需网页登录）；代码内有下载分支，但需自备 Strava API 客户端凭证，App 未内置，来源侧不提供 |
| **Wahoo** | ✅ | ✅ | Wahoo官方API，直接登录+base64编码上传+轮询状态 |
| **Keep** | ✅ | ⚠️ 半自动 | 手机号+密码纯API登录，跑步/骑行/徒步记录下载为GPX（v7.9.2，自动识别运动类型）；上传为半自动引导（生成FIT后在Keep App手动导入） |
| **咕咚** | ✅ | ❌ | 咕咚运动数据，手机号+密码纯API登录（v7.9.5），Hike/Run/Ride 下载为GPX；官方无开放上传API |
| **Zepp** | ✅ | ❌ | 华米Zepp/小米运动数据，邮箱/手机号+密码纯API登录（v7.9.5），跑步/健走/骑行等下载为GPX；官方无开放上传API |
| **Komoot** | ✅ | ✅ | Komoot运动数据，邮箱+密码官方内部API登录（v7.9.6，参考Kompy开源方案），跑步/骑行/徒步等下载为GPX、上传支持FIT/GPX（sport自动映射）；国际平台WGS-84坐标无需转换 |
| **Suunto** | ✅ | ✅ | 松拓运动数据，OAuth2授权登录（v7.9.6，参考suunto-mcp开源方案，需apizone开发者凭证），下载FIT/上传仅FIT（GPX自动转FIT）；国际平台WGS-84坐标无需转换；⚠️ 内置客户端凭证为空（未内置 CLIENT_ID/SECRET），需自备 apizone 凭证后才可用 |
| **MyWhoosh** | ✅ | ❌ | 虚拟骑行平台，仅作下载数据源（账号密码API登录） |
| **Zwift** | ✅ | ❌ | 虚拟骑行平台，仅作下载数据源（S3直链下载） |
| **CyCity** | ✅ | ✅ | 手机号+密码登录，骑行记录下载 FIT、上传导入 FIT，双向互传；真机待确认，建议先传一条验证 |
| **iGPSPORT 国际** | ✅ | ✅ | iGPSPORT 国际区，官方第三方上传 API，FIT 直传，双向互传 |
| **两步路（户外助手）** | ⚠️ 仅缓存 | ❌ | 网页账号登录可校验登录态；运动记录仅读取本地缓存、上传接口未实现（只记日志不发送），暂不能正常同步 |
| **Fitbit** | ⚠️ 仅列表 | ❌ | 实验室 OAuth2：仅能拉取活动列表，无 FIT/GPX 文件下载，不能作为正常来源 |
| **Polar** | ❌ | ❌ | 实验室骨架，未实现同步 |
| **Withings** | ❌ | ❌ | 实验室骨架，未实现同步 |
| **TrainingPeaks** | ❌ | ❌ | 实验室骨架：OAuth 授权配置在，但无同步实现，课表与记录都传不出去 |
| **本地文件夹** | — | ✅ | 手机本机存储目标（非平台），按记录标题生成文件 |

**支持的同步组合**：
- 任意平台 → Outbase 上传
- iGPSPORT / 行者 / 迈金 / 黑鸟 / 佳明(CN/COM) / 高驰(CN/INT) / Wahoo / 智骑 / CyCity 之间任意互传
- Keep / 咕咚 / Zepp / Komoot / Suunto → 任意上传目标（自动识别运动类型）
- Intervals.icu 课表 → iGPSPORT / 百锐腾 / 智骑 / 迈金(顽鹿) 推送下发（v9.7.5）
- 国内区↔国际区互传：佳明国际↔佳明中国、高驰中国↔高驰国际

### 迈金坐标转换（亮点功能）

迈金设备导出的FIT文件使用 **GCJ-02（火星坐标）**，直接上传到支持 WGS84 坐标的平台会发生**坐标偏移**（青岛地区实测约450米），导致无法匹配赛段/路段、排行榜定位不准。

本软件内置 **GCJ-02 → WGS84 坐标转换引擎**（移植自开源算法，隐藏WebView执行JavaScript解析FIT二进制），迈金文件在上传前**自动完成坐标纠偏**：

- 上传到其他平台后**坐标无偏移**，可正常匹配赛段、路段、排行榜
- 引擎启动时自动就绪（日志"✅ 迈金坐标转换引擎已就绪"），全程无需手动操作
- 仅针对迈金（GCJ-02）文件启用，其他平台文件不受影响

### 核心功能

- **临时码表（v9.4.0 新增）**：首页「热力图」与「实验室」之间入口，支持骑行/跑步/徒步三种运动类型记录；GPS 定位 + 心率/功率/踏频/速度计/步频（身体传感器）蓝牙多设备连接；码表大屏显示可自定义（速度/功率/心率/踏频/海拔/坡度/气压/时间/距离/爬升等）；历史记录本地留存，支持 FIT/GPX 导出，记录结束一键上传已登录平台
- **数据来源记忆**：自动记住上次选择，重启恢复
- **文件本地存储**：下载文件保存到 `Download/鸡翅幸哲迈进OB/`
- **迈金坐标转换**：GCJ-02→WGS84自动纠偏（青岛实测偏移约450米），保证上传其他平台后坐标无偏移、可匹配赛段
- **同步记忆**：已同步记录自动跳过，上限10000条
- **Intervals.icu 课表推送（v9.7.5）**：课表下载后一键下发到 iGPSPORT / 百锐腾 / 智骑 / 迈金(顽鹿)；新建任务纯课表模式可勾选迈金/智骑目标，后台自动同步同样支持（自动去重防重复下发）
- **后台自动同步**：WorkManager系统调度，间隔15分钟~1小时，跨开机/杀进程后仍可执行，更省电
- **测试下载**：单条下载验证功能
- **登录状态显示**：已登录状态一目了然（v7.7.7 起未登录显示中性灰，不扎眼）
- **检查更新**：v7.7.6 起自动/手动检测 GitHub 开源项目最新版本，弹窗对比"开源最新版 vs 当前版"并提示结论，发现新版可一键跳转下载
- **平台品牌徽章**：v7.7.7 设置页每个平台按钮带品牌色小圆点，选中时点亮为对应品牌色（iGPSPORT橙红、行者蓝、迈金蓝、黑鸟绿、捷安特蓝、Outbase橙等）
- **🧩 轨迹合并 + 透明轨迹贴纸（v7.9.7 亮点）**：手动多选（单选 1 条可直接生成贴纸），自动拼接合并（按开始时间排序、剔除重叠、统一运动类型，心率/踏频/功率/海拔全程保留）；合并后默认只存本地、上传平台由你勾选；预览页支持 **Strava橙经典/速度色带/海拔色带/Outbase透明贴纸/极简天蓝** 5 种轨迹样式 + 3D 海拔剖面（x=距离/y=海拔/z=速度或心率）+ 数据摘要（总距离/时长/均速/爬升/平均心率/踏频/功率）；**透明贴纸为卖点级能力**：线条颜色可调（白/灰/黑/橙/天蓝/渐变）、字体颜色可调（白/灰/黑/橙/天蓝）、Strava 底部数据卡（距离/均速/时长/爬升/心率）或 Outbase 右下角标、**数据项可编辑（Outbase 式可点选 2~6 项展示信息，指标池含距离/时长/均速/最大速度/累计爬升/平均心率/平均功率/卡路里/平均踏频）**、可选叠加迷你 3D 海拔剖面、底部自动带软件名「鸡翅幸哲迈进OB」小细体水印，导出 1024×1024 透明 PNG 可直接叠加剪映/抖音等

---

## 🏗️ 关键技术

1. **佳明国际/中国 mobile SSO**：参考garth库，通过mobile SSO登录获取serviceTicket → OAuth1 preauthorized → OAuth2 exchange → DI Bearer token，访问connectapi.garmin.com/cn绕过Cloudflare；**v7.9.0**：中国区与国际区均改为 **DI Token 直连 connectapi** 取数/上传（中国区不再走 WebView 慢路径，速度与国际区一致），DI token 过期时用 refresh_token 静默续期（避免重复 SSO 触发风控），429 限流写入 24h 冷却
2. **Wahoo OAuth2直接登录**：OkHttp模拟浏览器完成SAML登录+OAuth2授权全流程，自动识别中文"授权"按钮，获取access_token（含workouts_write上传权限）
3. **Wahoo上传下载**：官方API，base64编码上传+轮询处理状态，支持FIT文件
4. **FIT坐标转换（迈金亮点）**：隐藏WebView执行JavaScript解析FIT二进制，迈金GCJ-02→WGS84自动纠偏，上传其他平台坐标无偏移、可匹配赛段
5. **协程异步**：全部网络请求Kotlin Coroutines，主线程安全
6. **后台自动同步（WorkManager方案）**：v7.5.5起改用WorkManager系统调度替代原前台Service方案。新方案跨开机自动恢复、杀进程/关APP后仍可执行、Doze省电模式下不受影响、仅在网络已连接时执行，更加省电可靠。代价是最低间隔15分钟（PeriodicWorkRequest系统限制），实际执行时间由系统优化不保证精确。状态栏通知：同步进行中显示前台通知（源→目标平台、当前动作、间隔），同步完成后显示可清除摘要通知（新上传X条/无最新、最近活动日期、下次检测时间）。**版本说明**：v7.5.5首次启用但不稳定（Android16+ InvalidForegroundServiceTypeException闪退），v7.5.6~v7.5.7持续修复仍未解决根因，**v7.5.8修复根因（ForegroundInfo三参数构造函数显式指定DATA_SYNC类型）后稳定，建议使用v7.5.8及以上版本**。v7.5.4及以前为前台Service方案（间隔精确可短至30秒，但耗电、国产ROM易被杀、不跨开机）。

---

## 🛠️ 构建说明

### 环境要求
- JDK 17
- Android SDK Platform 36 + Build Tools 35.0.0
- Gradle 8.13

### 构建步骤
```bash
git clone https://github.com/Anathleticbicyclist/sports-data-sync-multiplatform.git
cd sports-data-sync-multiplatform
echo "sdk.dir=/path/to/android-sdk" > local.properties
./gradlew assembleRelease
```

---

## 🧩 二次开发 / 衍生项目

欢迎基于本项目二次开发，以下是社区同学的衍生项目：

- **[kylin2005-art/sports-data-sync-web](https://github.com/kylin2005-art/sports-data-sync-web/tree/main)** — 由开发者 **@kylin** 基于本 Android 项目移植的 Web 端版本，并在二开基础上做了大量优化与增强。
  - 适合场景：不想装 APK、希望在网页里登录各平台；或想在本地电脑、云服务器、云电脑上 7×24 小时自动同步运动数据。
  - 开箱即用，可自部署，无需 Android 手机常驻。

---

## 🙏 鸣谢

### 🏢 平台鸣谢

感谢 iGPSPORT（国内/国际）、行者、迈金、黑鸟单车、百锐腾、捷安特、高驰（中国/国际）、佳明（国际/中国）、Wahoo、Outbase、Strava、Zwift、MyWhoosh、Keep、咕咚、Zepp、Komoot、智骑 ThinkRider、CyCity、Intervals.icu、两步路、Suunto、Fitbit、Polar、Withings、TrainingPeaks 为运动用户提供的数据记录与存储服务。

- iGPSPORT迹驰 — [Innovation for Great Performance @ SPORTS](https://www.igpsport.com)
- 行者 — [虽千万里 吾往矣](https://www.imxingzhe.com)
- 迈金Magene — [让运动更科学](https://www.magene.cn)
- 黑鸟单车 — [黑鸟单车 骑乐无穷](https://www.blackbirdsport.com)
- 百锐腾Bryton — [Engineered for Great Performance](https://www.brytonsport.com)
- 捷安特Giant — [骑乘的乐趣](https://www.giant.com.cn)
- Outbase — [用运动连接世界](https://outbase.cn)
- 佳明Garmin — [Engineered on the inside for life on the outside](https://www.garmin.com.cn)
- 高驰COROS — [保持专注 乐于创新 满怀热情](https://www.coros.com)
- Wahoo — [Create a full ecosystem of sensors and devices](https://www.wahoofitness.com)
- Keep — [自律给我自由](https://www.gotokeep.com)
- 咕咚Codoon — [快乐运动，用心生活](https://www.codoon.com)
- Zepp（华米） — [AMAZFIT 华米科技](https://www.huami.com)
- Komoot — [Adventure Awaits](https://www.komoot.com)
- Suunto（松拓） — [探索极限](https://www.suunto.com)
- CyCity — [官网](https://cycity.cc)

> 各平台运动数据的相关权益归该数据产生用户及相应平台依法各自享有。本工具仅用于用户本人数据在其已授权账号之间的迁移与备份，不得用于商业用途、批量数据爬取或任何侵犯他人合法权益的行为。用户应对其使用本工具处理数据的合法性负责，因数据迁移产生的纠纷由用户自行承担。

### 💛 项目的故事与支持者鸣谢

这个软件的起点，其实很小。2026 年，骑友素甲粉问起一件事：行者里的运动记录，能不能导到 Outbase？用 iGPSPORT 的人还算方便，记录可以经 Strava 同步过去；行者却没有这样一条现成的路。数据明明是自己的，换个平台看看，怎么就这么费劲？

为了解决这一件小事，我翻了不少 GitHub 上的开源代码，一点点摸清各家平台的脾气，做了第一版软件。那时它能做的事很有限，不过是把 iGPSPORT 和行者的记录同步到 Outbase。先在青岛 AUV 的骑友群里用起来，大家觉得顺手，新的想法也跟着来了：这个平台能不能也汇过去？那个平台呢？就这样，往 Outbase 汇聚的路，一条一条添了起来。

再往后，需求又往前走了一步。有人想把 iGPSPORT 的记录同步到迈金，也有人正好相反，想从迈金同步回 iGPSPORT。既然单向的路已经走通，何不让平台之间彼此相通？于是有了开发体验版「鸡翅幸哲迈进OB」，开始做多平台互传。

互传听起来只是多走几个方向，真正做起来，工作量却远比单向同步大得多。每个平台都要单独适配；同一份 FIT 文件，到了不同平台手里，解析的规矩并不一样，时间怎么算、数据怎么接收、哪些字段认、哪些不认，都可能冒出新的问题。常常是这边刚传通，那边又对不上；一个问题改好，另一个平台、另一个账号又出现新的情况。从 6.x 一路迭代到今天的 9.8.6，这个软件就是这样在一次次反馈、一次次修改里慢慢长大的。

说实话，我自己的需求，在 6.x 的时候其实就已经满足了。后来接进来的许多平台，我平时甚至用不上。支撑我继续往下做的，是看到越来越多的人真的在用它：记录不再被困在某一个平台里，想汇到 Outbase 可以汇，想在二十多个平台之间互传、单向同步也有路可走。运动数据能够自然流动，这件事本身，就值得开心。

而这一路，从来不是我一个人走过来的。许多朋友无偿打赏支持，把开发和运营的成本一点点分担了下来；也有朋友愿意提供自己的账号帮忙测试，让样本多一些、情况全一些，软件才能在更多人手里稳定运行。Bug 不断冒出来的时候，大家没有只是抱怨，而是耐心地把现象、截图和日志发过来，陪着我一版一版改。有些问题一次改不对，要来回试好几轮，他们也愿意等。没有这份耐心和信任，这个软件走不到今天。

所以这里的感谢，不只是礼貌。谢谢每一位提过需求、报过 Bug、帮过测试、打赏支持过项目的朋友。是你们，让一个起初只为解决一位骑友小问题的小工具，慢慢变成大家都用得上的开源软件。

**鸣谢名单**（以下朋友都以各自的方式支持过这个项目，排名不分先后，按拼音排序）：

| | | |
|---|---|---|
| Blue | D | lesoserious |
| Moy1 | N1d | Nyota |
| ongoing33 | peng | PUMA |
| rockozhao | 阿阳 | 阿泽阿 |
| 不瘦20斤不改名 | 不会摇车的Rui.Rui | 曹威操 |
| 初夏飞雪bab | 多多 | 凤倾 |
| 鸽子王腰果 | 郭冠含 | 海参 |
| 洪斌大哥 | 胶州一哥大沽河河长赵铁柱 | 江鹏 |
| 今晚打老虎 | 眷V恋 | 狂踹瘸子那条好腿👊 |
| 兰兰大王 | 老朴 | 李善青 |
| 罗昊 | 满城风雨 | 毛毛 |
| 七诗君 | 骑士 | 青岛AUV阿哲 |
| 青岛AUV俱乐部 | 青山依旧张指导 | 青丝暮成雪 |
| 清茶 | 清风过扇 | 全季以赴 |
| 素甲粉 | 我有一个朋友 | 羡阳 |
| 萧 | 小果冻儿 | 心急吃不了热豆付 |
| 言成 | 夜壶君 | 易石 |
| 一道杠红领巾 | 仗义多 | 赵烨龙 |
| 泽 | 。 |  |

以及没留下名字、或名字被遮住的**无名氏若干**。谢谢你们，往后的路，还请多多关照。

### 📦 开源项目鸣谢

本项目在开发过程中参考并借鉴了以下开源项目，在此向这些项目的作者表示衷心感谢：

1. **[garth](https://github.com/matin/garth)** — 佳明中国/国际mobile SSO登录+OAuth2认证核心算法参考，本项目佳明中国方案的重要理论基础
2. **[dwmer0308-a11y/magene-fit-strava-fix](https://github.com/dwmer0308-a11y/magene-fit-strava-fix)** — 迈金FIT文件GCJ-02→WGS84坐标转换核心算法，已移植到APP中（`assets/magene_fix.js`）
3. **[dofek/wahoolib](https://github.com/dofek/wahoolib)** — Wahoo OAuth2授权码捕获方案参考
4. **[running_page](https://github.com/yihong0618/running_page)** — 咕咚(Codoon)登录+签名+列表/详情逆向实现参考（scripts/codoon_sync.py），v7.9.5 咕咚数据源基于此实现
5. **[Mi-Fit-and-Zepp-workout-exporter](https://github.com/rolandsz/Mi-Fit-and-Zepp-workout-exporter)** 与 **hacking-mifit-api** — 华米Zepp三步登录+历史/详情接口逆向实现参考，v7.9.5 Zepp数据源基于此实现
6. **[Kompy](https://github.com/Tsadoq/kompy)** — Komoot 邮箱+密码纯API双向实现参考（认证/列表/下载/上传），v7.9.6 Komoot 双向同步基于此实现
7. **[suunto-mcp](https://github.com/googlarz/suunto-mcp)** — 松拓官方 Cloud API OAuth2 认证+列表/下载/三步上传实现参考，v7.9.6 Suunto 双向同步基于此实现
8. **Outbase 官方 gpx2fit 转换库** — GPX 转 FIT 的转换实现
9. **其他依赖库**：OkHttp、Kotlin Coroutines、Material Components for Android、AndroidX、WorkManager

### 🏠 开发者俱乐部

**鸡翅幸哲迈进OB同步工具开发者俱乐部**

欢迎加入开发者俱乐部，与主理人和其他开发者一起交流、测试、反馈：

🔗 [点击加入俱乐部](https://outbase.cn/zeusfit/zeusfit-mk/sharePage.html?_bid=1005477&type=club&clubId=MTAxMjgz&timestamp=1787569599904&sign=b4604ad9041551e64ce90ea385a0029f)

> 如有问题，欢迎加入俱乐部跟主理人反馈。开发中功能招募测试人员，欢迎联系主理人~

---

## 📋 更新日志

### v9.8.6

- 修复 Strava 重复记录判失败反复重试触发限流：重复判跳过并写同步标记，限流自动退避（15→30→60 分钟）；黑鸟重复同样判跳过。
- 修复本地文件夹授权只存读、重启后失效：改为读写一起存，老用户升级后请重新选择一次本地文件夹。
- 鸣谢新增羡阳，共 56 人。

iOS 版 v9.8.6 同步修复 Strava/黑鸟重复判跳过与限流退避，未签名 IPA 挂同一 Release。

### v9.8.5
- 修复佳明、咕咚等登录失效不自动重登与手动登录密码未更新，同步前自动恢复登录；上传记录并行提速并加分段计时。
- 版本号 9.8.5（versionCode 98005）

### v9.8.4
- 修复咕咚轨迹下载为空，室内轨迹冲编译。
- 版本号 9.8.4（versionCode 98004）

### v9.8.3
- 修复佳明国际账号登录失败。
- 版本号 9.8.3（versionCode 98003）

### v9.8.2
- 修复智骑上传iGPSPORT时间早8小时。
- 版本号 9.8.2（versionCode 98002）

### v9.8.1
- 修复一些bug，优化使用体验。
- 版本号 9.8.1（versionCode 98001）

### v9.7.5
- 新增智骑ThinkRider平台接入，新增ICU课表推送智骑&迈金(顽鹿)
- 版本号 9.7.5（versionCode 97005）

### v9.7.4
- 修复FIT格式被拒：GPX 转 FIT 的 file_id 定义与数据不一致、manufacturer/product 宽度超规范，导致行者 9008、黑鸟 FIT_FILE_ERROR、Outbase 处理失败；改规范布局，三平台实测通过
- 修复运动类型误判：walking/indoorwalking 常量污染不再误判跑步
- 修复上传全部失败：GPX 原文冒充 .fit 的回退分支堵死，转换失败如实上报
- 版本号 9.7.4（versionCode 97004）

### v9.7.3
- 修复KEEP上传Outbase全部"处理失败"：登山类 FIT sport=16 改映射 17=hiking；无轨迹训练不再把原始 GPX 当 .fit 上传，转最小合法 FIT
- 同款修复同步行者、迈金：GPX 转换失败不再回传原始 GPX 冒充 .fit
- 版本号 9.7.3（versionCode 97003）

### v9.7.2
- 优化APP上传算法，提高稳定性。
- 版本号 9.7.2（versionCode 97002）

### v9.7.1
- 优化迈金骑行台数据传输其他平台算法
- 优化黑鸟上传其他平台稳定性
- 优化数据合并算法
- 优化开发测试体验
- 版本号 9.7.1（versionCode 97001）

### v9.7.0
- 修复「上传 Outbase 却报 Strava 登录已失效」：Outbase 分支上传完没有 return，结果被紧邻的 Strava 分支覆盖；现在 Outbase 传完直接返回自己的结果，与 Strava 是否登录无关
- 本次仅改 Outbase 分发收尾一处（净增 1 条指令），其余 14 个平台分支、Outbase 上传实现、资源与权限零改动
- 版本号 9.7.0（versionCode 97000），关于页保留最近四条更新日志

### v9.6.9
- 多日轨迹合并重做：里程、计时、爬升、卡路里取各段码表原值，按天自动分圈，合并出的 FIT 可直接传回原平台
- 新增临时运动码表页：定位、速度、海拔与蓝牙传感器可导出 FIT、GPX
- 优化记录中心热力图；修复第三方 FIT 上传佳明国际（设备伪装头/CRC/大端读写，HTTP 412）

### v9.6.8
- 修复严重自动登录闪退Bug（平台失效、无网、连不通平台会循环闪退导致无法启动）
- 开放百锐腾（BRYTON）作为数据来源
- Strava 仅保留上传目标，来源下载列表隐藏
- 多选目标接入内测资格闸门；优化登录态判定与晚到回调守卫
- 启动图标改为圆角矩形、四角透明，主体零裁切

### v9.6.7
- 新增 Strava 同步：网页登录后自动保存登录态，登录页/首页正确显示「已登录」，记录可上传到 Strava（当前仅作上传目标）
- 新增迈金坐标转换，支持骑行台数据（GCJ-02→WGS-84，七牛云建议关、fit_content 建议开、本地文件夹可单独转换）
- 优化自动重登规则：检测失败进入冷却期，冷却期内不再反复自动登录，凭证保留、可手动重登
- 修复登录相关 bug：网页登录回调偶发被吞、登录成功后状态不刷新
- 高驰上传去除 20KB 小文件限制（保留 200MB 上限）

### v9.6.6
- 优化顽鹿运动OTM数据拉取

### v9.6.5
- 迈金FIT时间按文件形态判定：纯UTC文件在下载阶段把时间戳统一+8h，iGPSPORT 直接显示本地时间；本地冒充UTC、以及本就规范分离的文件保持原样，不再依赖"上传iGP时区修正"页的手动档位
- 修复 iGP 上传
- 优化迈金活动列表拉取

### v9.6.4
- 行者FIT时间智能修正：读取文件实际时区偏移（local_timestamp - timestamp），缺偏移的历史文件自动补+8h，本就正确的当天文件原样不动，当天/历史上传任何平台时间都正确
- 注意：行者已在下载时自动归一化，设置里"上传iGP时区修正"对行者保持"不调整"即可，无需再手动+8h

### v9.6.3
- 修复行者FIT上传iGPSPORT时间慢8小时问题
- **iGPSPORT时间识别机制说明**：iGPSPORT按FIT标准用 `local_timestamp - timestamp` 反推时区偏移，再用该偏移显示活动开始时间。行者FIT的timestamp字段本身是正确UTC时间，但local_timestamp字段偷懒直接复制了UTC值（缺了8小时时区偏移），导致iGP反推出偏移=0，把UTC钟面直接当本地时间显示，慢了8小时。本版修正方式：timestamp保持正确UTC不动，只补全activity.local_timestamp加8小时偏移，iGP即可正确显示北京时间。

### v9.6.2
- 行者上传iGPSPORT改FIT格式，恢复心率/踏频/海拔数据

### v9.6.1
- 修复迈金token过期后不自动刷新需重新登录问题

### v9.6.0
- iGPSPORT数据传输时间识别修复

### v9.5.7 (2026-11-06)
- 修复 Outbase 9.5.4~9.5.6 版本登录故障：WebView 视口开关与正式版相反导致网页 JS 报错跳回登录页，已对齐正式版
- 修复佳明账号检测逻辑：静默刷新失败后不再自动重登，避免重复自动登录引发风控，凭证保留可手动重登
- 佳明中国网页版登录态持久化，检测失效也不清除凭证

### v9.5.6 (2026-11-06)
- 同步页新增成功/跳过/失败明细，失败原因分类，失败条目可单条重试
- 热力图修复：本地轨迹读取（MediaStore/选择文件夹），离线网格渲染，底图缓存与失败熔断
- 佳明中国上传提速：单次 HTTP POST 替代逐条 WebView
- 修复启动级 VerifyError；补齐 125 个资源 id，消除码表 id 重排风险

### v9.5.5 (2026-11-05)
- iGPSPORT 国际区登录修复，上传/下载恢复
- 百锐腾改为仅下载源，支持国内/国际站切换
- 修复百锐腾切换国际站闪退，关于页/检查更新版本号修正

### v9.5.2 (2026-11-04)
- 修复临时码表入口闪退（恢复整套码表类）+ 关于页版本号显示修正

### v9.5.1 (2026-11-04)
- 修复佳明中国/国际 WebView 登录后拉取运动记录崩溃（NoSuchMethodError+VerifyError），403 自动刷新 CSRF token 重取记录

### v9.5.0 (2026-10-30)
- 佳明中国/国际上线网页登录，支持两步验证
- 修复佳明登录后拉取/上传被 Cloudflare 拦截：放开 HTTP/2 + 补浏览器请求头 + 403 自动刷新 CSRF

因缓存机制导致无法获取最新数据，迈金用户建议卸载本软件重新安装
若github无法下载软件可关注抖音【多吃两口】从主页抖音群获取。



## 📌 说明

**关于版本选择**
- ⚠️ 开发版仅供测试体验，部分平台功能有限制，详见上方"已知问题与限制"
- 日常使用建议下载[稳定版](https://github.com/Anathleticbicyclist/sync-igpsport-magene-onelap-xingzhe-data-to-outbase)，更加稳定可靠
- 应用信息表中的"稳定版下载"入口同样可获取稳定版


---

## 📄 免责声明 / Disclaimer

### 一、非官方关联声明 / Affiliation

本应用（鸡翅幸哲迈进OB，下称"本软件"）是由个人开发者维护的**非商业开源项目**，与 iGPSPORT（迹驰）、迈金（Magene）、黑鸟单车、行者、捷安特（Giant）、高驰（COROS）、佳明（Garmin）、Wahoo、Outbase、OneLap、Strava、Intervals.icu、CyCity 等任何平台、品牌、公司及其官方应用、官方网站**均无任何隶属、合作、授权或背书关系**。文中出现的平台名称、商标、Logo 均为其各自权利人所有，此处仅用于标识数据互通的对接对象，不构成任何关联、推荐或官方认可。本软件并非上述任一平台的官方工具，请勿将其视为官方出品。

This application (referred to as "the Software") is a non-commercial open-source project maintained by an individual developer, and has no affiliation, cooperation, authorization or endorsement relationship with iGPSPORT, Magene, Blackbird, Xingzhe, Giant, COROS, Garmin, Wahoo, Outbase, OneLap, Strava, Intervals.icu, CyCity or any other platform, brand, company, or their official applications or websites. All platform names, trademarks and logos appearing herein are the property of their respective owners, and are used solely to identify the connected objects for data interchange, without constituting any affiliation, recommendation or official recognition. This Software is not an official tool of any of the above platforms.

### 二、使用风险与责任豁免 / Use at Your Own Risk

本软件以"现状"（AS-IS）形式提供，不附带任何明示或默示的担保，包括但不限于适销性、特定用途适用性、无侵权及无缺陷的担保。用户理解并同意：因使用本软件（包括但不限于数据同步、跨平台转换、登录、上传、下载、自动同步等）而产生的任何直接或间接损失、数据丢失或损坏、账号异常、平台限制或封禁、第三方索赔等一切后果，**均由用户自行承担**，作者及本项目贡献者不承担任何责任。

The Software is provided on an "AS-IS" basis without any express or implied warranties, including but not limited to merchantability, fitness for a particular purpose, non-infringement and freedom from defects. The user understands and agrees that all consequences arising from the use of the Software (including but not limited to data synchronization, cross-platform conversion, login, upload, download and auto-sync), whether direct or indirect, such as loss, data loss or corruption, account abnormality, platform restriction or suspension, or third-party claims, shall be **borne solely by the user**, and neither the author nor any contributor of this project shall bear any liability.

### 三、数据与隐私声明 / Data & Privacy

1. 本软件**不向任何第三方或作者自有服务器收集、存储、传输或共享**您的个人数据、运动数据或账号凭证。
2. 活动数据**仅在您主动触发同步操作时**，上传至您在软件中明确选择的目标平台；未触发同步时不会发生任何上传行为。
3. 所有账号凭证（Token、Session、Cookie 等）**仅保存在您设备的本地存储中**，作者无法访问，亦不承担因设备丢失、Root/越狱、恶意软件或您主动泄露所导致的凭证安全责任。
4. 自动同步为本地定时任务，仅在您开启后于本机执行，同样不会上传至任何第三方服务器。

1. The Software **does not collect, store, transmit or share** your personal data, activity data or account credentials with any third party or any server controlled by the author.
2. Activity data is **only uploaded to the destination platforms you explicitly select in the Software when you actively trigger a synchronization**; no upload occurs unless a sync is triggered.
3. All account credentials (tokens, sessions, cookies, etc.) are **stored only in the local storage of your device**. The author has no access to them and bears no responsibility for credential security issues arising from device loss, rooting/jailbreaking, malware, or your own disclosure.
4. Auto-sync is a local scheduled task executed on your device only after you enable it, and likewise does not upload to any third-party server.

### 四、第三方平台服务条款 / Third-Party Terms

各运动平台对第三方客户端登录、数据上传及自动化操作可能设有各自的条款限制。用户在使用本软件前，应自行阅读并遵守各目标平台的《服务条款》《用户协议》与隐私政策。**因使用本软件而被某平台认定违反其条款，并由此受到账号限制、数据删除或其他措施的风险，由用户自行承担**，作者不予负责。建议用户合规、适度使用，避免触发平台风控。

Each sports platform may impose its own terms and restrictions on third-party client login, data upload and automated operations. Before using the Software, the user should read and comply with the Terms of Service, User Agreements and privacy policies of each destination platform. **Any risk of account restriction, data deletion or other measures resulting from a platform deeming the use of the Software to violate its terms shall be borne by the user**, and the author bears no responsibility. Users are advised to use the Software in a compliant and moderate manner to avoid triggering platform risk controls.

### 五、数据准确性与转换差异 / Data Accuracy

跨平台同步涉及 FIT/GPX 等文件格式的解析与转换，不同平台对文件规范的解析严格程度存在差异，可能出现里程、均速、轨迹点数等数据与源平台显示不一致的情况。本软件**不保证**转换后的数据与各平台官方数据完全一致，亦不对由此产生的任何统计偏差负责。建议用户在重要统计场景下，以各平台官方 App 或官方网页数据为准进行核对。

Cross-platform synchronization involves the parsing and conversion of file formats such as FIT/GPX. Different platforms differ in the strictness with which they parse file specifications, which may result in inconsistencies with the source platform regarding distance, average speed, track point count and other data. The Software **does not guarantee** that converted data will be fully consistent with the official data of each platform, and bears no responsibility for any resulting statistical deviation. Users are advised to verify against the official App or official website of each platform for important statistical purposes.

### 六、赞赏与捐赠 / Donation

本软件完全免费，不含任何强制收费。页面中的赞赏（打赏）为**用户自愿、无偿**的赠与行为，不构成购买商品或服务的对价，亦不构成用户与作者之间的任何服务合同关系；赞赏不代表对本软件的担保，亦不附带任何售后义务。

The Software is completely free of charge and contains no mandatory fees. Any tip or donation on the pages is a **voluntary and gratuitous gift** by the user, which does not constitute consideration for the purchase of goods or services, nor does it create any service contract relationship between the user and the author; a donation does not represent a warranty of the Software and carries no after-sales obligation.

### 七、项目变更与终止 / Change & Termination

本项目为个人开源项目，作者保留随时修改、更新、停止维护或终止本项目及其功能的全部权利，恕不逐一另行通知。任何版本的功能与兼容性均可能随各平台接口变化而改变。

This project is a personal open-source project. The author reserves all rights to modify, update, discontinue maintenance of, or terminate this project and its features at any time, without individual prior notice. The functionality and compatibility of any version may change with the evolution of each platform's interfaces.

### 八、适用法律与管辖 / Governing Law

本声明及本软件的使用行为受中华人民共和国法律管辖。因使用本软件产生的争议，双方应友好协商解决；协商不成的，提交作者所在地有管辖权的人民法院处理。

This Disclaimer and the use of the Software shall be governed by the laws of the People's Republic of China. Any dispute arising out of the use of the Software shall first be resolved through friendly consultation; failing which, the dispute shall be submitted to the competent People's Court at the author's place of domicile.

> 本免责声明为作者依法合规意识下起草的一般性说明，不构成法律意见。如涉及重大权益，建议咨询专业法律人士。


