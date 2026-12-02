// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MAS",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "MASFoundation", targets: ["MASFoundationWrapper"]),
        .library(name: "MASStorage", targets: ["MASStorage"]),
        .library(name: "MASProximity", targets: ["MASProximity"]),
        .library(name: "MASUI", targets: ["MASUI"])
    ],
    dependencies: [
        .package(url: "https://github.com/swift-server-community/mqtt-nio", exact: "2.13.0"),
        .package(url: "https://github.com/apple/swift-nio.git", exact: "2.101.3")
    ],
    targets: [
        .target(
            name: "MASFoundationWrapper",
            dependencies: [
                "MASFoundation",
                .product(name: "MQTTNIO", package: "mqtt-nio"),
                .product(name: "NIOCore", package: "swift-nio")
            ]
        ),
        .binaryTarget(
            name: "MASFoundation",
            url: "https://github.com/Broadcom/Layer7-Releases-SPM/releases/download/2.7.0/MASFoundation.xcframework.zip",
            checksum: "e9da4081de6dc535f72bea1fe74aa3c5766ebf3863b96e9c371bf728785fe674"
        ),
        .binaryTarget(
            name: "MASStorage",
            url: "https://github.com/Broadcom/Layer7-Releases-SPM/releases/download/2.7.0/MASStorage.xcframework.zip",
            checksum: "bd35f423ed4061bd40ac207e1ed234c7fe03867b60ba93c21f28b24890db8b9f"
        ),
        .binaryTarget(
            name: "MASProximity",
            url: "https://github.com/Broadcom/Layer7-Releases-SPM/releases/download/2.7.0/MASProximity.xcframework.zip",
            checksum: "ffeea1825523a05638a4120c00ef2eefa427351fc24c10be683e9bc6db175194"
        ),
        .binaryTarget(
            name: "MASUI",
            url: "https://github.com/Broadcom/Layer7-Releases-SPM/releases/download/2.7.0/MASUI.xcframework.zip",
            checksum: "eeeae97764f1832ad1b6f10efb173a901bc12109c6817d4d85e63df8941c5805"
        )
    ]
)
