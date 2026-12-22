// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "AMRAdapterLiftoff",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "AMRAdapterLiftoff",
            targets: ["AMRAdapterLiftoff"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/admost/AMR-IOS-SDK.git", from: "1.5.84"),
        .package(url: "https://github.com/Vungle/VungleAdsSDK-SwiftPackageManager.git", .exact("7.8.1"))
    ],
    targets: [
        .target(
            name: "AMRAdapterLiftoff",
            dependencies: [
                "AMRAdapterLiftoffLib",
                .product(name: "VungleAdsSDK", package: "VungleAdsSDK-SwiftPackageManager"),
                .product(name: "AMRSDK", package: "AMR-IOS-SDK")
            ],
            path: "AMRAdapterLiftoff",
            exclude: ["Libs"],
            linkerSettings: [
                .linkedLibrary("c++")
            ]
        ),
        .binaryTarget(
            name: "AMRAdapterLiftoffLib",
            url: "https://github.com/admost/AMR-IOS-ADAPTER-LIFTOFF/releases/download/7.8.1/AMRAdapterVungle.xcframework.zip",
            checksum: "7f0bf3300196b90672f7e35935611502c5cad1dc7c9e766d7758bb40e3ad7137"
        )
    ]
)
