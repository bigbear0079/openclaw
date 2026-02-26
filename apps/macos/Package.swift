// swift-tools-version: 6.2
// Package manifest for the EryuanClaw macOS companion (menu bar app + IPC library).

import PackageDescription

let package = Package(
    name: "EryuanClaw",
    platforms: [
        .macOS(.v15),
    ],
    products: [
        .library(name: "EryuanClawIPC", targets: ["EryuanClawIPC"]),
        .library(name: "EryuanClawDiscovery", targets: ["EryuanClawDiscovery"]),
        .executable(name: "EryuanClaw", targets: ["EryuanClaw"]),
        .executable(name: "eryuanclaw-mac", targets: ["EryuanClawMacCLI"]),
    ],
    dependencies: [
        .package(url: "https://github.com/orchetect/MenuBarExtraAccess", exact: "1.2.2"),
        .package(url: "https://github.com/swiftlang/swift-subprocess.git", from: "0.1.0"),
        .package(url: "https://github.com/apple/swift-log.git", from: "1.8.0"),
        .package(url: "https://github.com/sparkle-project/Sparkle", from: "2.8.1"),
        .package(url: "https://github.com/steipete/Peekaboo.git", branch: "main"),
        .package(path: "../shared/EryuanClawKit"),
        .package(path: "../../Swabble"),
    ],
    targets: [
        .target(
            name: "EryuanClawIPC",
            dependencies: [],
            swiftSettings: [
                .enableUpcomingFeature("StrictConcurrency"),
            ]),
        .target(
            name: "EryuanClawDiscovery",
            dependencies: [
                .product(name: "EryuanClawKit", package: "EryuanClawKit"),
            ],
            path: "Sources/EryuanClawDiscovery",
            swiftSettings: [
                .enableUpcomingFeature("StrictConcurrency"),
            ]),
        .executableTarget(
            name: "EryuanClaw",
            dependencies: [
                "EryuanClawIPC",
                "EryuanClawDiscovery",
                .product(name: "EryuanClawKit", package: "EryuanClawKit"),
                .product(name: "EryuanClawChatUI", package: "EryuanClawKit"),
                .product(name: "EryuanClawProtocol", package: "EryuanClawKit"),
                .product(name: "SwabbleKit", package: "swabble"),
                .product(name: "MenuBarExtraAccess", package: "MenuBarExtraAccess"),
                .product(name: "Subprocess", package: "swift-subprocess"),
                .product(name: "Logging", package: "swift-log"),
                .product(name: "Sparkle", package: "Sparkle"),
                .product(name: "PeekabooBridge", package: "Peekaboo"),
                .product(name: "PeekabooAutomationKit", package: "Peekaboo"),
            ],
            exclude: [
                "Resources/Info.plist",
            ],
            resources: [
                .copy("Resources/EryuanClaw.icns"),
                .copy("Resources/DeviceModels"),
            ],
            swiftSettings: [
                .enableUpcomingFeature("StrictConcurrency"),
            ]),
        .executableTarget(
            name: "EryuanClawMacCLI",
            dependencies: [
                "EryuanClawDiscovery",
                .product(name: "EryuanClawKit", package: "EryuanClawKit"),
                .product(name: "EryuanClawProtocol", package: "EryuanClawKit"),
            ],
            path: "Sources/EryuanClawMacCLI",
            swiftSettings: [
                .enableUpcomingFeature("StrictConcurrency"),
            ]),
        .testTarget(
            name: "EryuanClawIPCTests",
            dependencies: [
                "EryuanClawIPC",
                "EryuanClaw",
                "EryuanClawDiscovery",
                .product(name: "EryuanClawProtocol", package: "EryuanClawKit"),
                .product(name: "SwabbleKit", package: "swabble"),
            ],
            swiftSettings: [
                .enableUpcomingFeature("StrictConcurrency"),
                .enableExperimentalFeature("SwiftTesting"),
            ]),
    ])
