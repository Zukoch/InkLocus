// swift-tools-version: 6.2
import PackageDescription

let deploymentTarget: SupportedPlatform = Context.environment["INKLOCUS_MACOS14"] == "1" ? .macOS("14.0") : .macOS("26.0")

let package = Package(
    name: "HortusApple",
    platforms: [deploymentTarget],
    products: [
        .library(name: "HortusCore", targets: ["HortusCore"]),
        .library(name: "HortusApple", targets: ["HortusApple"]),
    ],
    targets: [
        .systemLibrary(name: "HortusFFI", path: "Generated/HortusFFI"),
        .target(name: "HortusCore", dependencies: ["HortusFFI"], path: "Generated/HortusCore"),
        .target(name: "HortusApple", dependencies: ["HortusCore"]),
    ]
)
