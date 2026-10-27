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
        .package(url: "https://github.com/Vungle/VungleAdsSDK-SwiftPackageManager.git", .exact("7.7.8"))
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
            url: "https://github.com/admost/AMR-IOS-ADAPTER-LIFTOFF/releases/download/7.7.8/AMRAdapterVungle.xcframework.zip",
            checksum: "0d32f69bf83c431bd55db1b3b9b392b4fdd8e8400edb267c910904902452cc9b"
        )
    ]
)
