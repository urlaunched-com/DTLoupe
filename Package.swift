// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "DTLoupe",
    platforms: [
        .iOS("18.0"),
    ],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "DTLoupe",
            targets: ["DTLoupe"]
        ),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "DTLoupe",
            path: ".",
            exclude: [
                "LICENSE",
                "Readme.markdown",
                "Core/Resources/ResourceBundle-Info.plist",
                // Everything below is outside the library sources the app compiled through CocoaPods.
                "AppledocSettings.plist",
                "Core/DTLoupe-Prefix.pch",
                "DTLoupe.podspec",
                "DTLoupe.xcodeproj",
                "Demo",
                "Documentation",
                "Package.swift",
                "build.gradle",
                "gradle",
                "gradlew",
            ],
            resources: [
                .process("Core/Resources"),
            ],
            cSettings: [
                .define("NS_BLOCK_ASSERTIONS", to: "1", .when(configuration: .release)),
            ],
            swiftSettings: [
                .enableUpcomingFeature("MemberImportVisibility"),
            ],
            linkerSettings: [
                .linkedFramework("QuartzCore"),
            ]
        ),
    ]
)
