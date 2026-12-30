// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "Swaccess",
    platforms: [.macOS(.v14), .iOS(.v17), .tvOS(.v17)],
    products: [
        .library(name: "Swaccess", targets: ["Swaccess"])
    ],
    targets: [
        .target(name: "Swaccess")
    ]
)
