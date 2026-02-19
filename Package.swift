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
      checksum: "400a584c67abb133b46066ac09297407dcdbb298b9097dd5e45f06729d0cf99c"
    )
  ]
)
