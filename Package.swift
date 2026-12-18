// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "STLocation",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "STLocation",
            targets: ["STLocation"]
        ),
    ],
    dependencies: [
        .package(name: "STBaseProject", path: "../STBaseProject")
    ],
    targets: [
        .target(
            name: "STLocation",
            dependencies: [
                .product(name: "STBaseProject", package: "STBaseProject")
            ],
            path: "Sources",
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        ),
        .testTarget(
            name: "STLocationTests",
            dependencies: [
                "STLocation",
                .product(name: "STBaseProject", package: "STBaseProject")
            ],
            path: "Tests/STLocationTests"
        ),
    ],
    swiftLanguageVersions: [.v5]
)
