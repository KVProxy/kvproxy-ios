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
      url: "https://github.com/kvproxy/kvproxy-ios/releases/download/1.0.0/KVProxy.xcframework.zip",
      checksum: "97e8c4428e70b7bdcf3863b9cc598d4740d0b222290ab8173407497f3c5935b7"
    )
  ]
)
