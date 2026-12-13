# smali_source 目录说明（防呆，勿在此改码）

1. 本目录是历史快照镜像，与 tree 不同步。
   实测：本目录 1211 个 .smali；PrefsManager 镜像 288 个方法，而 tree 生效份 296 个方法，已落后。

2. 本目录不是构建输入，不进 APK。
   实测：dev_cloud 三个 gradle 文件对 smali_source 的引用均为 0；apktool 出包源唯一是 baseline_official/tree。

3. tree 是唯一准绳。
   改码只改 baseline_official/tree；本目录同步与否不影响任何产物。

4. 不要在本目录改码，也不要据此判断功能有无。
   功能有无以 tree 现状 + 真机行为为准；本目录仅供历史参考，已过期的内容不可作为依据。
