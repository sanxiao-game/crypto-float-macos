// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "CryptoFloat",
    platforms: [
        .macOS(.v12)
    ],
    products: [
        .executable(
            name: "CryptoFloat",
            targets: ["CryptoFloat"]
        )
    ],
    targets: [
        .executableTarget(
            name: "CryptoFloat",
            path: "Sources"
        )
    ]
)
