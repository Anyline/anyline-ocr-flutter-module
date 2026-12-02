// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "anyline_plugin",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(name: "anyline-plugin", targets: ["anyline_plugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/Anyline/anyline-ocr-spm-module.git", exact: "57.0.0")
    ],
    targets: [
        .target(
            name: "anyline_plugin",
            dependencies: [
                .product(name: "AnylinePackage", package: "anyline-ocr-spm-module")
            ],
            cSettings: [
                .headerSearchPath("include/anyline_plugin")
            ]
        )
    ]
)
