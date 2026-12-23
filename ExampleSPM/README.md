# ExampleSPM

通过 **Swift Package Manager（本地路径引用）** 集成本库的示例工程，与 `Example/`（CocoaPods 版）并存。

## 运行

1. 用 Xcode 打开 `MMTToolForFlareIAPExample.xcodeproj`（不需要 workspace，也不需要 pod install）。
2. 工程已通过 `XCLocalSwiftPackageReference` 指向仓库根目录的 `Package.swift`，库源码改动即时生效，无需打 tag。
3. 选择模拟器直接 Run。真机运行需在 Signing & Capabilities 里选择你的 Team。

## 示例内容

- `ViewController.swift` 调用 `Flare.checkRecordSubscriptions` 拉取本机全部已验证交易，列表展示商品 ID、订阅过期时间与环境（Sandbox/Production）。
- 导航栏刷新按钮可重新拉取；无交易时显示空态提示。
- 采用 UIScene 生命周期（`SceneDelegate` + `Info.plist` 中显式的 `UIApplicationSceneManifest`）；Xcode 26 / iOS 26 SDK 起强制要求，旧式 AppDelegate 直接建 window 会启动闪退。
- 注意：仅靠 `INFOPLIST_KEY_UIApplicationSceneManifest_Generation = YES` 只会生成不含 `UISceneDelegateClassName` 的空 manifest，仍会闪退；必须用显式 Info.plist 指定 scene delegate。
- 部署目标 iOS 15.0（Xcode 26 支持的最低版本；库本身最低 iOS 13）。

## 说明

- 沙盒购买需要登录 Sandbox 测试账号并配置 StoreKit 商品，本示例只演示查询，不发起购买。
- 若要在主工程按远端方式集成，使用 `https://github.com/NealWills/MMTToolForFlareIAP.git` + 版本 tag。
