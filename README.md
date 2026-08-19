# ⚠️ 已废弃 / Deprecated

> **本仓库已废弃，请勿继续使用。**
>
> AppLovin MAX 官方已发布 Chartboost mediation adapter 的 Swift Package，请改用官方仓库：
>
> **https://github.com/AppLovin/AppLovin-MAX-Swift-Package-Chartboost**

---

This repository is **deprecated** and no longer maintained.

AppLovin has published the official Chartboost mediation adapter for Swift Package Manager. Please migrate to:

**https://github.com/AppLovin/AppLovin-MAX-Swift-Package-Chartboost**

## 迁移 / Migration

将 `Package.swift` 中的依赖替换为官方地址，并按 adapter 版本选择对应 tag（例如 adapter `9.13.0.0` → tag `9130000.0.0`）：

```swift
dependencies: [
    .package(
        url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package-Chartboost.git",
        exact: "9130000.0.0"
    )
]
```

Product 名称不变：`AppLovinMediationChartboostAdapter`  
Target **Other Linker Flags** 仍需添加 `-ObjC`。

## 官方文档

- [AppLovin MAX iOS Integration Guide](https://support.applovin.com/en/max/ios/overview/integration)
- [Preparing mediated networks (SPM repos)](https://support.applovin.com/en/max/ios/preparing-mediated-networks)

## 历史说明

本仓库曾为非官方临时代理包，在官方尚未提供 SPM 时合并 `AppLovinMediationChartboostAdapter` 与 `ChartboostSDK` 二进制。官方 SPM 已包含完整依赖，无需再使用本仓库。
