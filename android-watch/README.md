# Yore's agent · ColorOS 手表包

- `applicationId`: `com.xiaoxuexiji.watch`
- `versionName`: `0.3.8`（`versionCode` 15）
- ABI: `armeabi-v7a` only
- WebView 壳 + `StudyHubNative.deepseekChat` / `StudyHubNative.deepseekSearch` 原生请求绕过 CORS
- `StudyHubNative.httpGet(id, cb, url)` 仅允许 https，作为通用 GET 备用通道
- `setDefaultFocusHighlightEnabled(false)` 去掉系统黄框
- 问答页可附题目照片（`accept="image/*"`）；若手表系统没有可用的文件选择器则无法塞图。OPPO Watch 3 等手表通常无摄像头，未做实机相机/选图验收。

```bash
../scripts/sync-www.sh
./gradlew :app:assembleRelease
../scripts/publish-apk.sh
```
