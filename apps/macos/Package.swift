// swift-tools-version: 6.2
import PackageDescription

let deploymentTarget: SupportedPlatform = Context.environment["INKLOCUS_MACOS14"] == "1" ? .macOS("14.0") : .macOS("26.0")

let enableDebugInspection = Context.environment["HORTUS_DEBUG_INSPECTION"] == "1"

let package = Package(
    name: "Hortus",
    platforms: [deploymentTarget],
    dependencies: [
        .package(path: "../apple"),
        .package(url: "https://github.com/migueldeicaza/SwiftTerm.git", exact: "1.99.1", traits: []),
    ],
    targets: [
        .executableTarget(
            name: "Hortus",
            dependencies: [
                .product(name: "HortusCore", package: "apple"),
                .product(name: "HortusApple", package: "apple"),
                .product(name: "SwiftTerm", package: "SwiftTerm"),
            ],
            exclude: enableDebugInspection ? [] : ["Inspection"],
            swiftSettings: enableDebugInspection ? [.define("HORTUS_DEBUG_INSPECTION")] : []
        ),
        .testTarget(
            name: "HortusTests",
            dependencies: [
                "Hortus",
                .product(name: "SwiftTerm", package: "SwiftTerm"),
            ],
            swiftSettings: enableDebugInspection ? [.define("HORTUS_DEBUG_INSPECTION")] : []
        ),
    ]
)
