// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "Layer7MobileSDK",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "MASFoundation", targets: ["MASFoundationWrapper"]),
        .library(name: "MASStorage", targets: ["MASStorageWrapper"]),
        .library(name: "MASProximity", targets: ["MASProximityWrapper"]),
        .library(name: "MASUI", targets: ["MASUIWrapper"])
    ],
    dependencies: [
        .package(url: "https://github.com/swift-server-community/mqtt-nio", exact: "2.13.0"),
        .package(url: "https://github.com/apple/swift-nio.git", exact: "2.101.3")
    ],
    targets: [
        // MARK: - Wrapper Targets
        .target(
            name: "MASFoundationWrapper",
            dependencies: [
                "MASFoundation",
                .product(name: "MQTTNIO", package: "mqtt-nio"),
                .product(name: "NIOCore", package: "swift-nio")
            ]
        ),
        .target(
            name: "MASStorageWrapper",
            dependencies: [
                "MASStorage",
                "MASFoundationWrapper"
            ],
            linkerSettings: [
                .linkedLibrary("sqlite3")
            ]
        ),
        .target(
            name: "MASProximityWrapper",
            dependencies: [
                "MASProximity",
                "MASFoundationWrapper"
            ]
        ),
        .target(
            name: "MASUIWrapper",
            dependencies: [
                "MASUI",
                "MASFoundationWrapper",
                "MASProximityWrapper"
            ]
        ),

        // MARK: - Binary Targets
        .binaryTarget(
            name: "MASFoundation",
            url: "https://github.com/Broadcom/Layer7-Releases-SPM/releases/download/2.7.0/MASFoundation.xcframework.zip",
            checksum: "eb29ab527fd10c0f882d2c6e0538eb2109be9f4a217355206369a6d20b33f23b"
        ),
        .binaryTarget(
            name: "MASStorage",
            url: "https://github.com/Broadcom/Layer7-Releases-SPM/releases/download/2.7.0/MASStorage.xcframework.zip",
            checksum: "c4e22be03fc3a8ebdc817d7f05b33af9710c5cceea5b2735f7bb24e05a53f7a6"
        ),
        .binaryTarget(
            name: "MASProximity",
            url: "https://github.com/Broadcom/Layer7-Releases-SPM/releases/download/2.7.0/MASProximity.xcframework.zip",
            checksum: "cbc7d2cf1e15b40893137f377dd6bdd84313628a53b57d1dbccc77801dc9796f"
        ),
        .binaryTarget(
            name: "MASUI",
            url: "https://github.com/Broadcom/Layer7-Releases-SPM/releases/download/2.7.0/MASUI.xcframework.zip",
            checksum: "fcff51f7501605e191770fd286f25459242208cf8af0160055165e9d87caf0c4"
        )
    ]
)