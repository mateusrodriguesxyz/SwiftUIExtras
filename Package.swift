// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "SwiftUIExtras",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "SwiftUIExtras",
            targets: ["SwiftUIExtras"]),
    ],
    targets: [
        .target(
            name: "SwiftUIExtras"),
    ],
    swiftLanguageModes: [.version("5")]
)
