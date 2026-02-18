// swift-tools-version: 5.10

import PackageDescription

let package = Package(
  name: "KVProxy",
    platforms: [
      .iOS(.v16),
    ],
  products: [
    .library(
        name: "KVProxy",
        targets: ["KVProxy"]
    )
  ],
  targets: [
    .binaryTarget(
      name: "KVProxy",
      path: "../kvproxy-ios-core/KVProxy.xcframework.zip"
      // url: "https://github.com/kvproxy/kvproxy-ios/releases/download/1.0.0/KVProxy.xcframework.zip",
      // checksum: "1234567890"
    )
  ]
)
