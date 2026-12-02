// swift-tools-version:5.9
import PackageDescription

let release = "v2.0.11"
let checksums: [String: String] = [
    "MoaiSDK-Debug": "6b91f98142ff51922ae01693565a6f82f288fcd0edaee4c3a05d89934b223909",
    "MoaiSDK-Release": "eae2aee0ab621b3b650ea2810fa5ef50c04a8ea18de371a1d0fa10ee187aed8d",
]

let package = Package(
    name: "MoaiSDK",
    products: [
        .library(name: "MoaiSDK-Debug", targets: ["MoaiSDK-Debug"]),
        .library(name: "MoaiSDK-Release", targets: ["MoaiSDK-Release"]),
    ],
    targets: [
        .binaryTarget(
            name: "MoaiSDK-Debug",
            url: "https://github.com/mindsnacks/moai-dev/releases/download/\(release)/MoaiSDK-Debug.zip",
            checksum: checksums["MoaiSDK-Debug"]!
        ),
        .binaryTarget(
            name: "MoaiSDK-Release",
            url: "https://github.com/mindsnacks/moai-dev/releases/download/\(release)/MoaiSDK-Release.zip",
            checksum: checksums["MoaiSDK-Release"]!
        ),
    ]
)
