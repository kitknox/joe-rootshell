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
            .upToNextMinor(from: "0.1.5")
        ),
    ],
    targets: [
        .binaryTarget(
            name: "joe",
            url: "https://github.com/kitknox/joe-rootshell/releases/download/v0.1.6/joe.xcframework.zip",
            checksum: "f5623894848ff9afe2ef38e4b92bc7fc9fc2af3c1ac2dc83bbfeab8bf31b163b"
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
