// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "EryuanClawKit",
    platforms: [
        .iOS(.v18),
        .macOS(.v15),
    ],
    products: [
        .library(name: "EryuanClawProtocol", targets: ["EryuanClawProtocol"]),
        .library(name: "EryuanClawKit", targets: ["EryuanClawKit"]),
        .library(name: "EryuanClawChatUI", targets: ["EryuanClawChatUI"]),
    ],
    dependencies: [
        .package(url: "https://github.com/steipete/ElevenLabsKit", exact: "0.1.0"),
        .package(url: "https://github.com/gonzalezreal/textual", exact: "0.3.1"),
    ],
    targets: [
        .target(
            name: "EryuanClawProtocol",
            path: "Sources/EryuanClawProtocol",
            swiftSettings: [
                .enableUpcomingFeature("StrictConcurrency"),
            ]),
        .target(
            name: "EryuanClawKit",
            dependencies: [
                "EryuanClawProtocol",
                .product(name: "ElevenLabsKit", package: "ElevenLabsKit"),
            ],
            path: "Sources/EryuanClawKit",
            resources: [
                .process("Resources"),
            ],
            swiftSettings: [
                .enableUpcomingFeature("StrictConcurrency"),
            ]),
        .target(
            name: "EryuanClawChatUI",
            dependencies: [
                "EryuanClawKit",
                .product(
                    name: "Textual",
                    package: "textual",
                    condition: .when(platforms: [.macOS, .iOS])),
            ],
            path: "Sources/EryuanClawChatUI",
            swiftSettings: [
                .enableUpcomingFeature("StrictConcurrency"),
            ]),
        .testTarget(
            name: "EryuanClawKitTests",
            dependencies: ["EryuanClawKit", "EryuanClawChatUI"],
            path: "Tests/EryuanClawKitTests",
            swiftSettings: [
                .enableUpcomingFeature("StrictConcurrency"),
                .enableExperimentalFeature("SwiftTesting"),
            ]),
    ])
