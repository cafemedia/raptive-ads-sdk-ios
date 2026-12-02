// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "RaptiveAdsSDK",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "RaptiveAdsSDK",
            targets: ["RaptiveAdsSDKTarget"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/amzn/swift-package-manager-amazon-aps.git",
            exact: "5.6.6"
        )
    ],
    targets: [
        .target(
            name: "RaptiveAdsSDKTarget",
            dependencies: [
                .target(name: "RaptiveAdsSDK"),
                .target(name: "PrebidMobileOMSDK"),
                .target(name: "ConfiantSDK"),
                .product(name: "AmazonPublisherServicesSDK", package: "swift-package-manager-amazon-aps")
            ],
            path: "Sources/RaptiveAdsSDKTarget"
        ),
        .binaryTarget(
            name: "RaptiveAdsSDK",
            url: "https://raptive-maa-packages-development.s3.us-east-1.amazonaws.com/ios/releases/1.4.0/RaptiveAdsSDK-1.4.0.xcframework.zip",
            checksum: "0eb503936d3df4b5c7e597a862d560cc62450ad43ee71a54f61d933d9717cfea"
        ),
        .binaryTarget(
            name: "PrebidMobileOMSDK",
            url: "https://raptive-maa-packages-development.s3.us-east-1.amazonaws.com/ios/releases/1.4.0/OMSDK_Prebidorg-1.4.0.xcframework.zip",
            checksum: "20b9f944afc7b117f87b7b46ff4816621ed285e71e0f70bf870cff7690460530"
        ),
        .binaryTarget(
            name: "ConfiantSDK",
            url: "https://raptive-maa-packages-development.s3.us-east-1.amazonaws.com/ios/vendor/confiant/6.2.0/ConfiantSDK-6.2.0.xcframework.zip",
            checksum: "a9f6ed3d2d90e511586f0b30be4c26ae5645db327755da5b6128f4c14d38778d"
        )
    ]
)
