// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.
//
// Generated file. Do not edit.
//

import PackageDescription

let package = Package(
    name: "FlutterGeneratedPluginSwiftPackage",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(name: "FlutterGeneratedPluginSwiftPackage", type: .static, targets: ["FlutterGeneratedPluginSwiftPackage"])
    ],
    dependencies: [
        .package(name: "datadog_flutter_plugin_ios", path: "../.packages/datadog_flutter_plugin_ios-1.0.0-preview.1"),
        .package(name: "datadog_session_replay", path: "../.packages/datadog_session_replay-1.0.0-preview.17"),
        .package(name: "FlutterFramework", path: "../.packages/FlutterFramework")
    ],
    targets: [
        .target(
            name: "FlutterGeneratedPluginSwiftPackage",
            dependencies: [
                .product(name: "datadog-flutter-plugin-ios", package: "datadog_flutter_plugin_ios"),
                .product(name: "datadog-session-replay", package: "datadog_session_replay"),
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ]
        )
    ]
)
