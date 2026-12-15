// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "SnapBeautyMacOSDistribution",
    platforms: [.macOS(.v12)],
    products: [
        .library(name: "SnapBeautyMacOSSDK", targets: ["SnapBeautyMacOSResources"]),
        .library(name: "SnapBeautyGPUMacOS", targets: ["SnapBeautyGPUMacOS"]),
    ],
    targets: [
        .binaryTarget(name: "SnapBeautyMacOS", url: "https://github.com/YunJuChuang-Tech/snapbeauty-macos-sdk/releases/download/1.4.7/SnapBeauty-macOS-1.4.7.xcframework.zip", checksum: "edd1bf5f570ce77b440c7f63c831a47afee87f56f06b23b173fb87f5d7034f6e"),
        .binaryTarget(name: "SnapBeautyGPUMacOS", url: "https://github.com/YunJuChuang-Tech/snapbeauty-macos-sdk/releases/download/1.4.7/SnapBeautyGPU-macOS-1.4.7.xcframework.zip", checksum: "6a86f37540d93c7f068005a0d424c346ef18a4c39311ae1ae49dc353344c746a"),
        .target(
            name: "SnapBeautyMacOSResources",
            dependencies: ["SnapBeautyMacOS"],
            resources: [.copy("Resources/Assets"), .copy("Resources/Shaders")]
        ),
    ]
)
