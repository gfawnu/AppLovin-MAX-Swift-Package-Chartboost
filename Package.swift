// swift-tools-version: 5.6
// 临时代理包：AppLovin 官方发布 Chartboost SPM 后请改用官方仓库并删除本包。

import PackageDescription

let package = Package(
    name: "AppLovinMediationChartboostAdapter",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "AppLovinMediationChartboostAdapter",
            targets: ["AppLovinMediationChartboostAdapterTarget"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/AppLovin/AppLovin-MAX-Swift-Package.git", from: "13.0.0"),
    ],
    targets: [
        .target(
            name: "AppLovinMediationChartboostAdapterTarget",
            dependencies: [
                .target(name: "AppLovinMediationChartboostAdapter"),
                .target(name: "ChartboostSDK"),
                .product(name: "AppLovinSDK", package: "AppLovin-MAX-Swift-Package"),
            ],
            path: "Sources"
        ),
        .binaryTarget(
            name: "AppLovinMediationChartboostAdapter",
            url: "https://artifacts.applovin.com/ios/com/applovin/mediation/chartboost-adapter/AppLovinMediationChartboostAdapter-9.12.0.0.zip",
            checksum: "7c2b8f83473373b49a962b706b67155cbb52cb5d4d8089caf52324392c2cbb9f"
        ),
        .binaryTarget(
            name: "ChartboostSDK",
            url: "https://s3.amazonaws.com/chartboost/sdk/9.12.0/Chartboost-iOS-9.12.0.zip",
            checksum: "8a611fed3d3e76be3faf13ffcfda6703c90abcbf415d610a6270d515dc9ae271"
        ),
    ]
)
