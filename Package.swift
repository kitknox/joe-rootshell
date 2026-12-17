// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "joe",
    platforms: [
        .iOS(.v18),
        .macCatalyst(.v18),
        .visionOS(.v26),
    ],
    products: [
        .library(name: "joe", targets: ["joe", "JoeDependencies"]),
    ],
    dependencies: [
        .package(
            url: "https://github.com/kitknox/ios_system-rootshell.git",
            exact: "0.1.4"
        ),
    ],
    targets: [
        .binaryTarget(
            name: "joe",
            url: "https://github.com/kitknox/joe-rootshell/releases/download/v0.1.5/joe.xcframework.zip",
            checksum: "e17f349c41844747f238982000d76ddc9e1c5f098c3b8f6d5299dfa36abad1f2"
        ),
        .target(
            name: "JoeDependencies",
            dependencies: [
                .product(
                    name: "ios_system",
                    package: "ios_system-rootshell"
                ),
            ]
        ),
    ]
)
