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
            exact: "0.1.3"
        ),
    ],
    targets: [
        .binaryTarget(
            name: "joe",
            url: "https://github.com/kitknox/joe-rootshell/releases/download/v0.1.4/joe.xcframework.zip",
            checksum: "36abc9ee599e676a5d29868d75005b0c09b9dadfc29903550823a1569c8b529c"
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
