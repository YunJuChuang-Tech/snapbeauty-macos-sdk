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
        .binaryTarget(name: "SnapBeautyMacOS", url: "https://github.com/YunJuChuang-Tech/snapbeauty-macos-sdk/releases/download/1.4.0/SnapBeauty-macOS-1.4.0.xcframework.zip", checksum: "f8cee9a19720f43cbc812a09eba732a9f260af10036bbeeaec0852e63ebc1740"),
        .binaryTarget(name: "SnapBeautyGPUMacOS", url: "https://github.com/YunJuChuang-Tech/snapbeauty-macos-sdk/releases/download/1.4.0/SnapBeautyGPU-macOS-1.4.0.xcframework.zip", checksum: "a81212c6ff895f5b9ad0534aa4a18820600033dfa1f0b8dfd4dcb855710ba8eb"),
        .target(
            name: "SnapBeautyMacOSResources",
            dependencies: ["SnapBeautyMacOS"],
            resources: [.copy("Resources/Assets"), .copy("Resources/Shaders")]
        ),
    ]
)
