# AppLovin MAX - Chartboost Mediation Adapter (临时 SPM 代理)

> **Disclaimer / 声明**
>
> Unofficial temporary SPM proxy. **Not affiliated with AppLovin or Chartboost.**
> Binaries are downloaded from official URLs at build time; this repository does not redistribute SDK binaries.
> Repository naming is for dependency identification only. Remove this repo when official SPM is available.
>
> 非官方临时代理包，与 AppLovin、Chartboost 无任何关联。二进制仅在构建时从官方 URL 拉取，本仓库不上传 SDK 文件。官方发布 SPM 后请停用并改用官方包。

> **临时包**：AppLovin 官方发布 [AppLovin-MAX-Swift-Package-Chartboost](https://github.com/AppLovin) 后，请改用官方仓库。

合并了 `AppLovinMediationChartboostAdapter` 与 `ChartboostSDK`（Chartboost 无官方 SPM，SDK 二进制来自 S3）。

## 要求

- iOS 13.0+
- AppLovin MAX SDK 13.0.0+

## 安装

```swift
dependencies: [
    .package(url: "https://github.com/gfawnu/AppLovin-MAX-Swift-Package-Chartboost.git", exact: "9120000.0.0"),
]
```

Product: `AppLovinMediationChartboostAdapter`  
Target **Other Linker Flags** 添加 `-ObjC`。

## 版本

| Adapter | SPM tag |
|---------|---------|
| 9.12.0.0 | 9120000.0.0 |

## 维护

```bash
bash scripts/update_checksums.sh   # 打印新 checksum，手动写入 Package.swift
swift package resolve
```
