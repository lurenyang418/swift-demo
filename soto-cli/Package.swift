// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "soto-cli",
    platforms: [
        .macOS(.v13)
    ],
     products: [
        .executable(name: "soto-cli", targets: ["soto-cli"])
    ],
    dependencies: [
        .package(url: "https://github.com/soto-project/soto.git", from: "7.0.0")
    ],
    targets: [
        .executableTarget(
            name: "soto-cli",
             dependencies: [
                .product(name: "SotoS3", package: "soto"),
            ]),
    ]
)
