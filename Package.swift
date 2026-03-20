// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MinDaha",
    platforms: [.macOS(.v13)],
    targets: [
        .executableTarget(
            name: "MinDaha",
            path: "MinDaha",
            exclude: ["Info.plist", "MinDaha.entitlements", "Assets.xcassets"]
        )
    ]
)
