// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "X1StartupMode",
    platforms: [.macOS(.v13)],
    products: [.library(name: "X1StartupMode", targets: ["X1StartupMode"])],
    targets: [
        .target(name: "X1StartupMode"),
        .testTarget(name: "X1StartupModeTests", dependencies: ["X1StartupMode"])
    ]
)
