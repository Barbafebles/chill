// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "chill",
    platforms: [.macOS(.v13)],
    targets: [
        .executableTarget(name: "chill"),
        .testTarget(name: "chillTests", dependencies: ["chill"])
    ]
)
