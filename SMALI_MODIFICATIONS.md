# v9.2.2 Smali 源码与修改说明

> 本目录存放 v9.2.2 反编译后的完整 smali 源码，方便开发者基于 smali 进行二次开发和共创。

## 目录结构

```
smali_source/
├── com/jichi/ob/          # 完整 smali 源码（265个文件，含内部类）
│   ├── TimeZoneSettingsActivity.smali   # 【新增】时区设置二级页面
│   ├── api/UploadEngine.smali           # 【修改】新增 applyIgpTimezoneShift 静态方法
│   ├── util/FitTimeShift.smali          # 【修改】新增 shiftForIgpsportMinus -8h 方法
│   ├── ui/SyncSettingsFragment.smali    # 【修改】设置页入口跳转
│   ├── R$id.smali                       # 【修改】新增 containerTimezone, btnTimeZoneEntry
│   └── R$layout.smali                   # 【修改】新增 activity_timezone_settings
└── res/layout/
    ├── activity_timezone_settings.xml   # 【新增】时区设置页面布局
    └── fragment_sync_settings.xml       # 【修改】设置页底部新增入口
```

## 本次 v9.2.2 修改清单

### 1. 新增文件
- `TimeZoneSettingsActivity.smali` — 时区设置二级页面，动态生成11个平台UI
- `activity_timezone_settings.xml` — 时区设置页面布局（toolbar + ScrollView + container）

### 2. 修改文件
- `UploadEngine.smali`
  - 新增静态方法 `applyIgpTimezoneShift(Context, byte[], ActivityRecord): byte[]`
  - `access$uploadToIgpsport` 中调用时区修正（.locals=1，避免巨型方法VerifyError）
  - `uploadToIgpsport` 本身不做时区修正（回滚为原始逻辑）
- `FitTimeShift.smali` — 新增 `shiftForIgpsportMinus([BJ)[B` 方法（-8h）
- `SyncSettingsFragment.smali` — 设置页底部新增"上传iGP时区修正"入口
- `fragment_sync_settings.xml` — 新增 btnTimeZoneEntry 按钮
- `AndroidManifest.xml` — 注册 TimeZoneSettingsActivity
- `R$id.smali` — 新增 containerTimezone=0x7f080325, btnTimeZoneEntry=0x7f080326
- `R$layout.smali` — 新增 activity_timezone_settings=0x7f0b007a

### 3. 功能说明
- 设置页 → 上传iGP时区修正 → 二级页面
- 11个下载来源平台：迈金、佳明国际、佳明中国、Keep、行者、黑鸟、高驰中国、高驰国际、Wahoo、Intervals.icu、文件夹同步
- 每个平台分"当天运动数据"和"历史运动数据"两组设置
- 每组三选项：+8小时 / -8小时 / 不调整（默认不调整）
- FIT文件走 FitTimeShift，GPX文件走 GpxTimeFixer

## 编译方式

```bash
# 使用 apktool 回编译
java -jar apktool.jar b v917_decoded -o output.apk

# 签名（devRelease）
zipalign -f 4 output.apk output_aligned.apk
apksigner sign --ks jichi-ob-dev.keystore --ks-key-alias jichiobdev \
  --ks-pass pass:YOUR_KEYSTORE_PASSWORD --key-pass pass:YOUR_KEYSTORE_PASSWORD \
  --out jichi-ob-dev-9.2.2.apk output_aligned.apk
```

## 关键雷点（避免闪退）

1. **巨型方法禁止内联代码**：`uploadToIgpsport`（.locals=36）内联超过5条指令必触发 VerifyError，新功能必须封装独立静态方法，在 `access$xxx` 合成方法中调用
2. **invoke 调用必须核对参数数量**：`setChecked(Z)V` 需要2个寄存器（this + boolean），漏传会导致整个类被 Dalvik 拒绝
3. **寄存器范围**：`.locals>15` 时，`move-object` 不支持 v16+ 源寄存器，必须用 `move-object/from16`
4. **资源ID不能冲突**：新增 layout/id 必须检查 public.xml 中最大ID+1

---

## v9.2.4 Smali 修改说明（2026-10-21）

### 修改文件

1. **`api/UploadEngine.smali`**
   - `uploadToIgpsport` 方法签名增加 `isIntl:Z` 参数
   - 4处硬编码国内版URL改为按 `isIntl` 分支选择：
     - getSignedUrl：国内版 `prod.zh.igpsport.com` / 国际版 `prod.en.igpsport.com`
     - Origin：国内版 `app.igpsport.cn` / 国际版 `app.igpsport.com`
     - Referer：国内版 `app.igpsport.cn/` / 国际版 `app.igpsport.com/`
     - uploadByOss：国内版 `prod.zh.igpsport.com` / 国际版 `prod.en.igpsport.com`
   - `access$uploadToIgpsport` 同步增加Z参数，改用 `invoke-direct/range`

2. **`api/UploadEngine$upload$2.smali`**
   - pswitch_20（iGPSPORT国内版）调用点传 `const/4 v6, 0x0`（isIntl=false）
   - pswitch_22（iGPSPORT_INT国际版）调用点传 `const/4 v6, 0x1`（isIntl=true）

3. **`util/UpdateChecker.smali`**
   - 3处硬编码版本号 `9.2.2` → `9.2.4`（版本比较行、showUpToDate文案、showUpdateDialog文案）

4. **`res/layout/fragment_about.xml`**（新增到smali_source）
   - 更新日志改为 v9.2.4 / v9.2.3 / v9.2.2 三条简写

### 根因说明
- iGP国际版上传假成功：原代码4处URL全部硬编码国内版端点，国际版token调用国内版端点返回HTTP 200但数据静默丢弃（不进国际版账户）
- 检测更新失效：UpdateChecker硬编码当前版本号，升版本后未同步修改

## v9.4.0 临时码表全量并入（2026-10-26）

### 修改清单
- **`com/jichi/ob/MainActivity.smali`**：`checkTrialFeature` 由 private 改 public（`invoke-direct`→`invoke-virtual` 3 处），供码表/热力图入口门禁调用
- **新增 `com/jichi/bikecomputer/BikeComputerEntryClick.smali`**（码表入口门禁）：点击「临时码表」卡片 → checkTrialFeature 校验体验码 → false 弹体验弹窗返回，true 启动 com.jichi.bikecomputer.MainActivity
- **新增 `com/jichi/ob/heatmap/HeatmapEntryClick.smali`**（热力图入口门禁）：同上逻辑校验体验码后进入热力图
- **`res/layout/fragment_about.xml`**：热力图与实验室卡片之间新增 cardBikeComputer「临时码表」入口（背景 about_card_green）
- **新增 `res/layout/dialog_trial.xml`**：体验码弹窗 5 个独立功能行（新建任务/轨迹合并·贴纸/临时码表/热力图/体验码到期后）
- **新增 `res/values/bc_colors.xml` + `res/values-night/bc_colors.xml`**：码表 13 色（bc_accent/bc_bg/bc_danger/bc_white 等）深浅双版
- **`res/values-night/colors.xml`**：补 `about_card_green=#1E2F25`（深色下入口卡片深绿，文字可读）

### 码表并入方式
- 码表 5 个 Activity（Main/Bike/Sensor/Display/History）+ BikeService + 数据层（GpsTracker/BaroAltimeter/BleSensors/TrackStore）+ 导出（FIT/GPX）编译为独立 `classes4.dex` 追加进 APK（多 dex，桩类运行时解析到 OB 真实类）
- 码表 5 Activity 挂 `NightContext`（读 OB PrefsManager.getDarkMode 三态，createConfigurationContext 强制 uimode），深色模式跟随 OB
- 码表布局/资源全部 `bc_` 前缀并入 OB 资源树；R 映射 **bc_ 前缀优先**（修复 btnStop 与 OB 同名 id 冲突导致的记录页空指针闪退）
- 记录结束一键上传：已登录平台过滤 + 本地文件夹恒显（17 平台）
- 版本号三处对齐：build.gradle defaultConfig+dev flavor versionCode/versionName=94000/9.4.0 + 关于页 v9.4.0
- 独立码表 App（com.jichi.bikecomputer）停止维护

### 体验码门禁
- 新增功能（临时码表/热力图）点击需体验码：未通过 → 弹体验弹窗（5 功能行：新建任务/轨迹合并·贴纸/临时码表/热力图/体验码到期后），暂不使用可关闭
- 身体传感器（BODY_SENSORS）未授权不阻塞进入：Dialog「去系统设置/继续」，仅心率/步频不可用

### round9 修复：体验弹窗确认按钮 IllegalAccessError（v9.4.0 不变）
- `SyncSettingsFragment.smali`：`showTrialDialogForFeature$lambda$36` 由 **private** static final 改 **public** static final
- 崩溃：`SyncSettingsFragment$$ExternalSyntheticLambda27.onClick` 跨类 invoke-static 调用 private 方法 → IllegalAccessError（点体验弹窗确认按钮闪退）
- 全库扫描 3 个 dex 全部 lambda 类对宿主类 private 方法调用：仅此 1 处隐患，其余 0

### round10 修复：第三方FIT传佳明国际 HTTP 412（v9.4.1）
- 根因：迈金/iGPSPORT/行者等第三方原生 FIT 的 file_id manufacturer 非 Garmin，佳明国际 upload-service 校验拒绝（登录 owner 正常返回但 uploadId 空 → HTTP 412）；`FitDeviceFaker.fake()` 早已实现但全工程无业务调用点（死代码），设置里"伪装为佳明设备"开关只接了 UI 没接上传链路
- 改动：`GarminApi.smali` 的 `uploadActivity` 入口、fitData 参数处理前，先 `isAlreadyGarmin(fit)` 判断；非 Garmin 则 `fake(fit, true, 0)` 伪装为 Edge 830（manufacturer=1, product=0xc32），再上传；try/catch 兜底，伪装异常打日志「v9.4.1 FIT伪装异常」后用原文件上传，不阻断流程
- 已是 Garmin 的文件（GPX→FIT 转换器产物）自动跳过不重复处理
- 版本号对齐：apktool.yml 94001/9.4.1 + BuildConfig.VERSION_NAME + MainActivity.APP_VERSION + UpdateChecker + 关于页 fragment_about.xml（开发体验版v9.4.1/本次更新v9.4.1/更新日志三条简写）

---

## v9.5.4 / v9.5.5 Smali 修改说明（2026-11-05）

### 新增文件
- `com/jichi/ob/util/BrytonSite.smali` — 百锐腾站点静态缓存 + URL 工厂（cn=`http://www.brytonsports.cn`，int=`https://active.brytonsport.com`），含 `getUserId()/getToken()` 直读 SharedPreferences(`jichi_ob`) 与 cookie 补采
- `com/jichi/ob/ui/BrytonSitePicker.smali` / `BrytonSitePicker.smali` / `BrytonSiteRowClick.smali` — 国内站/国际站切换单选弹窗与点击回调

### 修改文件
- `util/PrefsManager.smali` — 新增 `KEY_BRYTON_SITE="bryton_site"`（默认 cn）、`getBrytonSite()/setBrytonSite()`，构造器调用 `BrytonSite.init(ctx)`
- `api/BrytonApi.smali` — BASE/LOGIN_URL 改为 <clinit> 按站点动态赋值；authHeaders 改为 Meteor 三件套（`X-User-Id` / `X-Auth-Token` / `x-api-key`）+ Cookie；FIT 下载 URL 改为 `GET {base}/api/activity?id={id}`
- `api/BrytonApi$*.smali` / `BrytonWebApi*.smali` / `BrytonWebUploader*.smali` — 所有 Bryton host 统一走 BrytonSite 工厂
- `ui/LoginWebActivity.smali` — 百锐腾登录入口按站点改写 URL；`detectIgpsport()` 的 JS 由只读 `persist:app-store` 改为多来源提取（`IGS--TOKEN` / persist / URL `?token=` / 全 localStorage / cookie），修复 iGPSPORT 国际区登录态识别不到
- `ui/LoginFragment.smali` — 百锐腾卡片标题显示「· 国内站/国际站」，详情弹窗增加站点切换行
- `api/IgpsportApi.smali` 及 5 个 `IgpsportApi$*.smali` — `authHeaders` 增加 intl 参数，Origin/Referer 按区域同源（int=.com / cn=.cn），下载请求 Referer 同步
- `api/UploadEngine.smali` — 移除 BRYTON 枚举映射，上传落 default「开发中」
- `ui/SyncSettingsFragment.smali` / `ui/CreateTaskFragment.smali` / `model/DataSource.smali` — 百锐腾不再作为上传目标（置灰/过滤/不可恢复）
- `util/UpdateChecker.smali` / `MainActivity.smali` / `BuildConfig.smali` — 版本号 9.5.5 对齐
- `res/layout/fragment_about.xml` — 更新日志改为 v9.5.5 / v9.5.4 / v9.5.3 三条简写 + 下载提示

### 编译注意（v9.5.5 实测踩坑）
1. 新增类后主 dex 类型数超过 65536，需把 `smali/io`、`smali/android`、`smali/_COROUTINE` 移到 `smali_classes5`
2. `fragment_about.xml` 引用的 `@id/cardBikeComputer` 需在 `res/values/ids.xml` + `public.xml` 补齐（原 APK 数值 0x7f080390）
3. 监听器接口方法名必须精确：`DialogInterface.OnClickListener` 是 `onClick(DialogInterface,int)`（写成 onItemClick 会 AbstractMethodError 闪退）

---

## v9.5.6 Smali 修改说明（2026-11-06）

### 新增文件
- `ui/SyncRunReport.smali` — 本次运行明细内存区（状态/标题/源/目标/详情/原因/分类/时间/ActivityRecord/平台）+ 失败原因分类 + 点选监听 + 摘要格式化
- `ui/SyncRunDetailDialog.smali` — 纯代码构建三段式明细弹窗（成功/跳过/失败，失败行带原因分类+原文+「重试」）
- `ui/SyncRunRetry.smali` — 单条重试后台线程（Continuation+CountDownLatch 桥接），复用 access\ / access\
- `heatmap/HeatmapTrackStore.smali` — 热力图本地轨迹统一扫描（MediaStore.Downloads / 裸 File 降级 / App 外部目录 / SAF 选择文件夹）
- `heatmap/HeatmapActivity\/\/\.smali` — 底图在线切换 / 选择文件夹 / 重新扫描监听

### 修改文件
- `MainActivity.smali`：recordSync 处单点打点 `SyncRunReport.note(...)`；uploadOneToTarget 记录目标平台；runTask/startSync 调 `begin()`
- `MainActivity\\.smali`：每条记录循环体记录开始明细
- `ui/SyncFragment.smali`：统计数字可点击 + 「本次运行明细」入口（新增 UI 代码块放在 onViewCreated 末尾，规避寄存器类型冲突）
- `heatmap/HeatmapTileLoader.smali`：瓦片源改合法 XYZ + OSM/Carto 回退；内存 LruCache + 磁盘缓存按 z/x/y_亮暗 分 key；连续失败熔断进离线
- `heatmap/HeatmapView.smali`：离线优先渲染（经纬网格底图 + 热力 + 状态条 + 图例 + 双击复位）
- `heatmap/HeatmapEngine.smali`：热力位图背景改全透明（原不透明底把地图完全盖住）
- `heatmap/HeatmapActivity.smali` / `\` / `\`：扫描入口改 `HeatmapTrackStore.scan(context)`，新增底图开关/选择文件夹按钮，空状态文案可操作
- `api/GarminApi.smali`：新增 `uploadActivityOnceCookiePost`（单次 OkHttp POST `/gc-api/upload-service/upload/`，Cookie/CSRF/Origin/Referer 全套头）；injectCookies 同凭证跳过；parseCredential 引用缓存；prepareWebView 轮询 500→250ms
- `api/GarminApi\\.smali`：CN/COM 先走单 POST，成功/409/明确失败即返回，401/403/HTML 回退旧链路
- `res/values/public.xml` + `ids.xml`：补齐 125 个缺失资源 id（按原 APK 数值），稳定 aapt2 id 分配
- 版本号对齐：apktool.yml（95600/9.5.6）、BuildConfig、UpdateChecker、MainActivity banner、fragment_about.xml

### 本轮踩坑（重要）
1. 往巨型方法（onViewCreated/buildUi）中间插入代码会改变寄存器类型流，ART 校验直接 VerifyError 闪退。新增 UI 代码应追加到方法末尾或封装独立静态方法；改完必须装机冒烟。
2. apktool 内置汇编器通过 ≠ 运行时校验通过，VerifyError 只有真机/模拟器启动才暴露。
3. 热力图读文件必须走 MediaStore/SAF（App 未声明存储权限），裸 File.listFiles() 在 Android 10+ 返回空。

---

## v9.5.7 Smali 修改说明（2026-11-06）

### 修改文件
1. **`ui/LoginWebActivity.smali`**
   - 核心修复：outbase 专属视口块 `const/4 v5` 由 0x0 改为 0x1，使 setUseWideViewPort、setLoadWithOverviewMode 均传 true，对齐正式版
   - 根因：两开关误设 false 导致网页视口/布局异常，JS 报 "Cannot read properties of undefined (reading 'ec')"，网页自行跳回 login.html 并清 cookie
   - onCreate 增加 setWebContentsDebuggingEnabled(true) 调试开关
2. **`api/GarminApi$ensureValidToken$2.smali`**
   - 第 386 行改为无条件 `goto :cond_e`：静默刷新失败后国内/国际都不做明文自动重登，返回原凭证，避免重复登录触发风控；原明文重登代码保留但不可达
3. **`MainActivity$checkAllLogins$1.smali`**
   - 持久化保证：唯一 clearCredential 前的平台判断，WAHOO/COROS_CN/COROS_INT/GARMIN_COM/GARMIN_CN 全部走保留分支，不清除凭证；佳明中国网页版登录态持久化
4. **`res/layout/fragment_about.xml`**
   - 更新日志第一条改为 v9.5.7 内容（修复 Outbase 登录、修复佳明检测逻辑）

### 本轮踩坑（重要）
- 修改二进制 AXML 文本时，手工重建字符串池（重算偏移/长度前缀/chunkSize/对齐）会被系统原生解析器判 "Corrupt XML binary file"，关于页 inflate 即闪退；自写结构校验脚本不可信，native 解析器与 logcat 才是权威。
- 正确做法：等长字节替换，把新文案调整到与旧字符串完全相同的 UTF-8 字节数，只换内容，长度前缀/偏移/chunkSize/文件大小全部不变，再装机验证。

### 验证
- 模拟器实测：Outbase 真实登录后 dashboard 稳定停留、无 'ec' 报错、不跳回 login；启动不闪退，关于页正常，四个 tab 切换正常。

---

## v9.6.3 / v9.6.4 行者 FIT 时间智能归一化（2026-11-10）

### 背景
行者存在两类 FIT：App 生成的规范文件 `local_timestamp - timestamp = +8h`（本就正确，多为当天）；服务器生成的不规范文件两者相等、缺时区偏移（多为历史）。iGPSPORT/迈金按 Garmin 标准用该差值反推时区，旧逻辑对所有行者 FIT 一刀切 +8h，导致当天文件被改成 +16h。

### 修改/新增文件
1. **新增 `util/FitUtcShift.smali`（v9.6.3，本次补入库）**：协议级白名单，仅改 `(mesg=34,field=5)` activity.local_timestamp，含 CRC 重算；含内部类 `$DefMsg`、`$FieldDef`。
2. **新增 `util/XingzheFitNormalizer.smali`（v9.6.4，Java 编译进 dex）**：读 activity 真实偏移——偏移=0 调 `FitUtcShift.shift(+28800)`；偏移=+8h 原样；其他/异常（Throwable 兜底）原样返回。
3. **`api/XingzheApi$downloadGpxOrFit$2.smali`**：仅 FIT 分支 return 前对字节数组调 `XingzheFitNormalizer.normalize`，两个 GPX 分支不动。
4. **`api/UploadEngine.smali`**：删除"行者 FIT 强制 +8h"整段，保留用户手动三选一开关（`{source}_same_day`/`{source}_history`）。

### 本轮踩坑（重要）
1. 手写 FIT 解析器时，定义消息的开发者字段并非总存在：必须按 record header 的 bit5(0x20) 判断，该位为 0 时没有 dev count 字节，误读会导致位置错位、findActivity 静默返回 null。
2. 下载点已自动归一化后，若用户在"上传 iGP 时区修正"里对行者又开 +8h，会叠加成 +16h（平台导回文件偏移 57600s 是关键证据）。根源归一化后行者手动开关应保持"不调整"。

### 验证
- 真实文件功能测试：历史文件（偏移 0）触发 1 次 shift(28800)，当天文件（+8h）返回原数组不触发。
- 真机实测：当天、历史两条记录 iGPSPORT 显示时间均正确。

---

## v9.6.5 迈金 FIT 时间形态判定（2026-11-11）

### 背景
迈金 `fit_content` 下发的 FIT 里 `record/start_time` 存的是 UTC 原值，iGPSPORT 直接把该数值当本地时间显示，造成活动时间早 8 小时（本地 09:14 显示 01:14）。迈金同一来源的文件存在三种形态，不能一刀切：

- 形态 A：`local_timestamp` 缺失或为 0（纯 UTC）
- 形态 B：`local_timestamp` 与 `record.timestamp` 相同（本地时间冒充 UTC）
- 形态 C：两者相差 +28800（规范分离）

### 新增 / 修改文件
1. **新增 `util/MageneFitTz.smali`**：严格结构解析（definition→字段表→按 gno / 字段号 / base type 定位，按 `arch` 判大端），两遍遍历；仅平移 base type = uint32 的时间字段，经纬度为 sint32 不受影响；改完重算尾部 CRC16；唯一入口 `normalizeAuto([B)[B`，形态 A 才 +28800 并补 `local_timestamp`，其余原样返回，幂等。
2. **`api/MageneApi$downloadFit$2.smali`**：在 fit_content 分支的 `MageneFitResult` 构造前对字节数组调 `MageneFitTz.normalizeAuto`（注意该分支 `v2` 才是 byte[]，`v3` 是 flag；另一分支 `{v3, v2}` 里 `v2` 是 `const/4 0x0`，挂错会类型不符）。
3. **`api/UploadEngine.smali`**：`applyIgpTimezoneShift` 入口判来源为 MAGENE 直接 `return-object v1`，避免下载已归一后上传阶段再叠加，其余来源与手选档位不受影响。

### 验证
- 离线：两份真实迈金样本（22463B / 8099B）record/start_time/local 全部 +28800，CRC PASS，810/278 点坐标逐点差 0.000000000000 度，二次调用不再改字节。
- 真机：下载→落盘→上传 iGPSPORT 全链路跑通，iGPSPORT 侧持有的文件与设备落盘件字节一致，时间字段即本地时间。
---

## v9.6.6 顽鹿 OTM 预导入 / 刷新令牌回写 / 403 风控异常分离（2026-11-12）

### 背景
顽鹿 OTM 新记录存在服务端可见但尚未落入迈金活动列表的延迟，拉列表前先调 capability_list 预导入补齐；`/api/token` 刷新成功后返回体里的新 refresh_token 需回写本地，否则下一轮过期仍沿用旧令牌；HTTP/业务 403 属风控拦截，与 401 登录过期语义不同，需拆成独立异常类型。

### 新增 / 修改文件
1. **新增 `smali_source/com/jichi/ob/util/MageneCapabilitySync.smali`**：拉取活动列表前 POST `/api/otm/ride_record/capability_list` 做预导入；读取 `data.sync.inserted`，同一 token 20s 内去重，最多 3 轮；全过程异常全部吞掉，不阻断列表主流程。
2. **新增 `smali_source/com/jichi/ob/util/MageneRefreshPersist.smali`**：`/api/token` 刷新成功后，将返回 `data` 中的 `refresh_token` 回写 SharedPreferences（prefs 名 `jichi_ob`，键 `magene_refresh_token`）。
3. **新增 `smali_source/com/jichi/ob/api/MageneRiskControlException.smali`**：独立风控异常类，与"登录已过期"分离。
4. **`smali_source/com/jichi/ob/api/MageneApi$getActivities$2.smali`**：在 `:cond_1` 挂钩点接入 `MageneCapabilitySync` 预导入。
5. **`smali_source/com/jichi/ob/api/MageneApi$refreshToken$2.smali`**：刷新成功分支挂钩 `MageneRefreshPersist` 回写新 refresh_token；403 判定跳 `:cond_risk`。

### 403 风控分离
- HTTP 403 与业务 code 403 都跳 `:cond_risk`，抛出 `MageneRiskControlException`；401 两处判定保持原样，仍走登录过期分支。

### 验证
- 待装机冒烟：预导入异常不阻断活动列表；刷新成功后本地新令牌生效；403 走风控分支，不被误判为登录过期。

## v9.6.7 Strava 网页登录闭环与上传（2026-11-13）

### 背景
9.6.7 官方版本带出 Strava 平台入口；本补丁树补齐「网页 cookie 登录 → 登录态显示 → FIT 上传」全链路，参考同作者 `wawajiao-sync` 的「凭证即 cookie」实现，不引入额外兜底逻辑。

### 新增文件
1. **`smali_source/com/jichi/ob/api/StravaApi.smali`**（配套 `$Companion` / `$Result` / `$SessionCheck` / `$NotLoggedInException` / `$RateLimitedException` / `$$ExternalSyntheticLambda0`）：`fetchCsrf` / `uploadFit` / `pollProgress`（三步上传协议）与 `hasSession`（`GET /upload/select`，仅 200 视为有效会话）。
2. **`smali_source/com/jichi/ob/api/StravaApi$upload$2.smali`**、**`smali_source/com/jichi/ob/api/UploadEngine$uploadToStrava$1.smali`**：上传协程体与续体。

### 修改文件
1. **`api/UploadEngine.smali`**：新增 `uploadToStravaWeb(Ljava/lang/String;[B)` 与 `access$uploadToStravaWeb`（凭证优先 → 空则读 prefs → 仍空报未登录）；`uploadToCoros` 删除 `0x5000`（20KB）判断。
2. **`api/UploadEngine$upload$2.smali`** / **`$WhenMappings.smali`**：新增 `:pswitch_strava` 分发与 when 映射表项。
3. **`api/CorosApi$uploadFit$2.smali`**：`if-ge v4, v13, :cond_4` 改 `goto :cond_4`，去除 20KB 上限。
4. **`ui/LoginWebActivity.smali`**：新增 `detectStrava()`（双域名取 cookie、`"; "` 拼接、长度 < 20 返回、`AtomicBoolean` CAS 重入保护）+ 两个 `public static final` 合成 lambda。
5. **`ui/LoginFragment.smali`**：删除 Strava「开发者登录」次级按钮块（含 `$$ExternalSyntheticLambda19`）。
6. **`MainActivity.smali`** / **`MainActivity$loginLauncher$1$3.smali`**：网页登录回传（`type` 以 `strava` 开头且 data 含 `=`）只调 `saveStravaWebCookie`，不进 OAuth 兑换；`$1$3` 二次兜底 `return-void`。
7. **`util/PrefsManager.smali`**：`isLoggedIn` 加 STRAVA 前置块 → `isStravaWebLoggedIn()`；`saveStravaCookie` 双写（`strava_cookie` + 静态副本 `fix3StravaCookie`）；`getStravaCookie` 回落静态副本；`isStravaWebLoggedIn` 真值修正（null/空串 → false）。
8. **`res/layout/fragment_about.xml`** / **`res/layout/activity_login_web.xml`** / **`BuildConfig.smali`**：关于页版本文案与网页登录页。

### 本轮踩坑（重要）
1. **Dalvik 助记符极性**：`if-nez` 是"寄存器 ≠ 0 才跳"，`if-eqz` 是"= 0 才跳"。`getStravaCookie` / `isStravaWebLoggedIn` / `uploadToStravaWeb` 四处长度与空值判定曾误用 `if-nez`，等价于「非空 → false」，表现为 cookie 明明已保存却恒显示未登录、上传 2ms 报「Strava 未登录」。四处已统一改 `if-eqz`。
2. **`UploadResult` 构造寄存器位次**：`new-instance v3` 后不能紧跟 `const/4 v3, 0x1`（会把 this 覆盖成 int，`VerifyError` 整类被校验器拒绝）。
3. **合成 lambda 访问级别**：跨类 `invoke-static` 的合成 lambda 必须 `public static final`，否则 `IllegalAccessError`（检测线程死亡→进程自杀）。
4. **SharedPreferences 不能外部改文件**：adb 直接改 `shared_prefs/*.xml` 会被应用内存 map 整表回写覆盖，不能作为「cookie 已落盘」的证据；验证必须在应用内写入。

### 验证
- 成品包反编逐方法核对 **19 项全 PASS**（明细见 `docs/9.6.7-发布核对.md` 第 3 节）。
- 模拟器：登录页显示「已登录平台（1）/ Strava ✓ 已登录」，日志 `cookie PRESENT -> true`。
- 真机：网页登录后日志「✅ Strava 网页登录成功，已保存 2428 字节 cookie」，上传不再报「Strava 未登录」。

---

## v9.6.8 自动登录闪退修复 / 百锐腾来源 / Strava 仅上传 / 多选闸门（2026-11-15）

### 背景
无网络、平台失效或连不通时，启动阶段循环闪退、无法进入；本版修复协程晚到回调与上下文装配问题，开放百锐腾（BRYTON）作为数据来源，Strava 仅保留上传目标、来源列表隐藏，多选目标接入内测资格闸门，并清理 fix3 诊断桩、对齐版本号与圆角启动图标。

### 新增文件
1. **`smali_source/com/jichi/ob/MainActivity$checkAllLogins$safeHandler.smali`**：协程异常兜底 `CoroutineExceptionHandler`，`checkAllLogins` 启动协程与 `Dispatchers.IO` 组合，`handleException` 仅记日志不重抛，兜住穿透到协程 machinery 的致命异常。
2. **`smali_source/com/jichi/ob/ui/SyncSettingsFragment$$ExternalSyntheticLambda36.smali`**：多选目标闸门通过后的 `Function0` 回调类，持 Fragment + 平台 tag。

### 修改文件
1. **闪退修复（195）**
   - `MainActivity.smali`：safeHandler 与 Dispatcher 组合改为 `invoke-interface CoroutineContext->plus`（修正首版误挂 AbstractCoroutineContextElement 的接口错配）；清掉 fix3 诊断桩；接入闸门准入与百锐腾下载分支；APP_VERSION `v9.6.8`。
   - `api/GarminApi` 五组共 15 个 WebView SCC 晚到回调守卫：fetchViaWebView / downloadViaWebView / uploadViaWebView / uploadBinaryViaWebView / downloadFitOnce，check 类加 `$done` BooleanRef 字段，`run()` 入口判已置位直接 return，各 resume 分支前置位 done；downloadFitOnce 与 uploadViaWebView 两组 BooleanRef 与 ContinuationImpl 寄存器分离修正。
2. **多选目标闸门（196）**
   - `util/TrialLicense.smali`：`isAllowed` 只读 license_period（LIFE→true；空→false；周期≥当前→true；解析失败/过期→false），移除首启 14 天 trial_start_time 宽免；三处文案改「未激活」。
   - `ui/SyncSettingsFragment.smali`：restoreSettings 回填历史多选后裁剪闸门；Lambda36 装配；静态方法 `onMultiTargetGatePassed`；Strava 来源两处排除。
3. **百锐腾来源接入（198）**
   - `model/DataSource$Companion.smali`：sourcePlatforms 25→26，BRYTON 追加在 CYCITY 后；targetPlatforms 不含 BRYTON。
   - `util/PrefsManager.smali`：isBrytonLoggedIn 校验 token/cookie/userId 三要素非空；isLoggedIn 路由到该判定。
   - `ui/MergeFragment.smali`：移除 BRYTON 硬编码跳过两段，跟随通用遍历。
4. **版本对齐（197）**：`BuildConfig.smali` VERSION_CODE 0x17a20 / VERSION_NAME `9.6.8`；`util/UpdateChecker.smali` 基准与两处提示文案 v9.6.8；`res/layout/fragment_about.xml` 关于页版本与最近三条日志。
5. **Strava 仅上传（194）**：来源 setupSourceButtons / updateSourceChips 两处排除 STRAVA；上传目标、登录闭环与 cookie-only 闸门保留。
6. **诊断桩清理（185）**：MainActivity 删除 fix3Diag / fix3Identity 及两处调用、三处 `[fix3]` 前缀；fix3StravaCookieOnly 业务闸门保留。
7. **启动图标（193 圆角）**：五尺寸 mipmap ic_launcher.png 改为圆角矩形 RGBA、四角透明，主体零裁切。

### 验证
- 白名单：资源 11 + smali 修改 23 + 新增 2，逐项在位；清单外文件 0 改动、0 删除。
- 模拟器两次冷启动进 MainActivity 无 FATAL；成品包反编逐方法核对全 PASS。

---

## v9.6.9 改动清单（2026-11）

### 新增文件
1. `api/FitDeviceFixer.smali`（含 `$Def.smali`、`$Def-IA.smali`）：佳明设备伪装重写——修正消息头标志位（0x80 压缩时间戳 / 0x40 定义消息）、16 项 nibble 表 CRC、0x20 开发者字段跳过，另补大端（arch=1）多字节读写。
2. `merge/MergeFitWriter.smali`：多日合并 FIT 写出器，逐条记录的 distance 按段号累加 offsetBefore，lap 距离/计时直填源段 session 原值。
3. `merge/MergeMetrics.smali`：合并指标聚合，新增 segStartSec / segDistM / segTimerSec 与 segIndexOf / offsetBefore。
4. `merge/SessionMetaReader.smali`（含 `$1`）：按段读取 session 的 start / total_distance / total_timer_time。
5. `merge/StickerPatch.smali`：贴纸统计直取六段 session 原值，短路 TrackPreviewView.computeStats() 的点列重算。

### 修改文件
1. `api/GarminApi.smali`：7277/7279/7285/7291 四处由 `FitDeviceFaker` 改指 `FitDeviceFixer`（isAlreadyGarmin / fake）。
2. `merge/TrackMerger.smali`：mergeSegments 去掉 90 秒截断与段间时间戳重建，v21 直接用原始 getTs()（六圈按段起点切分）。
3. `ui/MergeFragment.smali`（含 `$processLocalFiles$1`、`$doMerge$1`）：`processLocalFiles` 入口 `iput-object p2 -> mergeSegBytes`；`$processLocalFiles$1` 插入 summarize 与 setTotalDurationSec。
4. `MainActivity.smali:1071`：APP_VERSION → `v9.6.9`。
5. `res/values/strings.xml`：app_name `鸡翅幸哲迈进OB(开发体验版)`、launcher_name `迈向Ob`。
6. `res/layout/fragment_about.xml`：关于页最近三条日志（9.6.9/9.6.8/9.6.7），9.6.9 末段含「优化上传佳明伪装」；热力图文案删去 1-5 档表述。
7. `util/FileNameGenerator.smali`：品牌后缀 `_From_MaixiangOb`（大写字母唯一字面串）。

### 脱敏
- `util/TrialLicense.smali` 三处门禁盐值 → `GATE_SALT_PLACEHOLDER`。
- `BuildConfig.smali` 与 `api/WahooApi.smali` 的 Wahoo client id / secret → `YOUR_WAHOO_CLIENT_ID` / `YOUR_WAHOO_CLIENT_SECRET`。
- 从源码重编需在 `local.properties`（已 gitignore）注入真实 Wahoo 凭证与门禁盐值。

### 验证
- r21 devRelease 包 8,319,150 字节，证书 SHA-256 9b61509f72bf9481251bb2feda2ab1cd54c6acb43951aef57052224a6e368ba6，装机冷启动无 FATAL。
- 六段合并 OBMERGE：timer=117010.0 cal=20397 dist=940202.15625 max=14.920999526977539 map=116272；record 116801、首点 speed 5.361；六 lap 距离/计时与源段一致，合计 117010。
- 贴纸 3/4 页实测 940.2 km / 28.9 km/h / 32:30:10。

---

## v9.7.0 改动清单（2026-11-28）

> 主题：修复「上传 Outbase 却报 Strava 登录已失效」。本次只动 Outbase 上传的分发收尾，其余 14 个平台分支、Outbase 上传实现本身、Strava 分支一律不改。

### 根因（已在真机日志与 dex 双向确认）
`UploadEngine$upload$2`（`upload()` 的协程体）的分发表没有问题：`$EnumSwitchMapping$0` 里 OUTBASE→1，`packed-switch` 表 `index1 -> :pswitch_22` 正是 Outbase 分支，Strava 是 `index19 -> :pswitch_strava`，两者槽位互不干扰。

真正的问题在 `:pswitch_22`（Outbase 分支）的**结尾**：`access$uploadToOutbase` 返回后只做了 `check-cast v0, UploadResult`，**没有 return**，直接顺序落入紧随其后的 `:pswitch_strava`，于是同一个目标会被 Strava 分支再上传一次；没有 Strava 登录态时 `uploadToStravaWeb` 返回「Strava 登录已失效，请重新登录」，把 Outbase 的真实结果覆盖掉。真机日志里 2000~3014ms 的失败耗时，正是「Outbase 已传完 + Strava 分支空转」两段之和。全包内该文案只由 `uploadToStravaWeb` 产生，与 Outbase 会话有效性无关。

### 修改文件
1. `api/UploadEngine$upload$2.smali`：在 `:goto_19` 的 `check-cast v0, UploadResult` 之后补一条 `goto :goto_1a`，Outbase 分支拿到自己的结果就跳到方法末尾 `return-object v0`，不再流入 Strava 分支。净增 1 条指令，未增寄存器、未改 `.locals`、未动分发表。
2. `BuildConfig.smali`：`VERSION_CODE -> 0x17ae8`（97000），`VERSION_NAME -> "9.7.0"`。
3. `MainActivity.smali`：`APP_VERSION -> "v9.7.0"`。
4. `util/UpdateChecker.smali`：当前版本常量与两处「你的当前版本为 v9.6.x」同步改 v9.7.0。
5. `res/layout/fragment_about.xml`：关于页版本 `开发体验版 v9.7.0`；最近更新日志改为 9.7.0 / 9.6.9 / 9.6.8 / 9.6.7 四条（原有三条原文保留，新增 9.7.0 一条）。
6. `app/build.gradle`（参考树）：defaultConfig 与 dev flavor 的 `versionCode 97000` / `versionName "9.7.0"`；hw flavor（7.7.3-hw）不动。
7. `app/src/main/java/com/jichi/ob/api/UploadEngine.kt`（反编译参考树）：Outbase 分支改为 `DataSource.OUTBASE -> return@withContext uploadToOutbase(...)`，与 smali 行为对齐；`when` 其余分支原样保留。

### 未改动（重点核对项）
- `UploadEngine.smali` 中 `uploadToOutbase`、`uploadToStravaWeb`、`access$uploadToStravaWeb`：0 改动。
- `OutbaseApi.smali` / `OutbaseApi.kt`：0 改动；Outbase 上传仍走 CDN `h5/upload` + `api/h5/sport/upload/fit` 原链路。
- `UploadEngine$upload$2$WhenMappings.smali` 与 `packed-switch` 表：0 改动（Strava 分支保留，真实 Strava 目标仍走它的 `index19` 槽）。
- 其余平台分支（iGPSPORT/行者/迈金/黑鸟/百锐腾/捷安特/佳明×2/高驰×2/Wahoo/Intervals.icu/Komoot/松拓）：0 改动。

### 验证
- 指令级比对：base 与成品各 83,668 个方法，无新增/缺失；指令序列仅 5 个方法有差异——本方法（净 +1 条 `goto`）、`MainActivity.<clinit>`、`UpdateChecker` 三处版本文案。
- 文件级比对：回编后反编译与干净基准只差 apktool.yml、清单、关于页布局、本 smali、`BuildConfig`、`MainActivity`、`UpdateChecker` 七项；资源表、权限、组件零变化。
- 结构复核：成品反编译后 `:pswitch_22` 结尾为 `check-cast` + `goto :goto_1a`，`:pswitch_strava` 仅能从分发表 `index19` 进入。
- 真机验证：探针包确认旧包确实进的是 `uploadToStravaWeb`（报错带 `A|` 前缀）；本版出包后再跑 iGPSPORT→Outbase 手动同步，日志应为「📤 上传到 Outbase ...」→ 成功或「Outbase上传失败: ...」，不再出现 Strava 文案。

---

## v9.7.1 Smali 源码与修改说明

> 本节对应 `smali_source/` 现状：v9.7.1 实际出包源（5 个 dex 的 `com/jichi/ob` 已合并回写；Wahoo 开发者凭证与体验码盐值按仓库口径为占位符）。

### 修改清单（摘要）
1. **迈金 iGP 时区**：新增 `util/MageneIgpTz.smali` 时区修正器，接入 iGPSPORT 上传链路（全字段时区平移）。
2. **黑鸟 Outbase 稳定性**：上传失败/阶段日志与收尾修复（沿 9.7.0 分发收尾方向）。
3. **轨迹合并 A 档**：多日合并取各段码表原值、按天分圈口径修正。
4. **百锐腾映射**：BRYTON 平台映射补挂。
5. **同步目标持久化**：设置页目标选择保存/恢复。
6. **体验码门禁**：一对多选择/恢复钳制、自动同步开关（无码拦住回滚、有码正常开启排程）与 startAutoSync 入口共 5 处；分支方向逐条修正（曾两次 if 方向写反，已按真值表复核）。
7. **关于页**：新增「✉️ 邮件申请临时体验码」卡片（复制邮箱 / 打开邮件预填设备码）。
8. **同步页**：删除「本次运行明细」按钮及 4 个入口（attach/弹窗/数据保留）。
9. **临时码表导出**：首次导出目录创建失败修复。
10. **热力图**：线宽五档细线（滑条档位）。
11. **崩溃日志**：`ObCrashHandler` 早期注册 + 写失败回退标记，日志落公共目录 `Download/鸡翅幸哲迈进OB/crash/`。
12. **上传/下载标注**：来源行不标「暂不支持上传」，仅目标行 6 个未实现平台置灰标注（fb/kp/po/tp/2b/wi）。
13. **版本对齐**：`BuildConfig` → 9.7.1 / 0x17ae9（97001）；关于页、`app/build.gradle` 同步。

### 启动闪退修复（r31–r36 真机回归）
- 清单 `android:name` 改全限定 `com.jichi.ob.ObApp`（相对名按 dev 包名解析出不存在的类导致无日志闪退），并补 `com/jichi/ob/dev/ObApp.smali` 壳类双保险。
- `MainActivity.onCreate` 补回 v6（cacheDir last_crash）初始化，消除悬空寄存器。
- `AboutFragment.onViewCreated` 根布局存 v4，修复 3 处 findViewById 被 `move-result-object p1` 抢占。
- 全树悬空寄存器扫描与官方基线逐条一致（144 处，零新增）。

### 未改动（重点核对项）
- `TrialLicense` 门禁算法本体（体验码校验逻辑）：仅盐值字符串为占位符。
- AutoSyncWorker 运行期验证、五处门禁之外的各平台上传/下载实现：0 改动。

### 验证
- apktool 回编 → zipalign → apksigner（v1/v2/v3）全程通过；dexdump 方法边界核验无截断。
- 门禁分支真值表逐条核对（无码拦住回滚 / 有码正常开启排程）。
- 真机 r32 起可正常启动；r36 修复自动同步开关方向后待真机复验。
