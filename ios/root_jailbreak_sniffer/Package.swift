// swift-tools-version: 5.9
import PackageDescription

let package = Package(
  name: "root_jailbreak_sniffer",
  platforms: [
    .iOS("10.0")
  ],
  products: [
    .library(name: "root-jailbreak-sniffer", targets: ["root_jailbreak_sniffer"])
  ],
  dependencies: [
    .package(name: "FlutterFramework", path: "../FlutterFramework"),
    .package(url: "https://github.com/securing/IOSSecuritySuite.git", exact: "1.9.10")
  ],
  targets: [
    .target(
      name: "root_jailbreak_sniffer",
      dependencies: [
        .product(name: "FlutterFramework", package: "FlutterFramework"),
        .product(name: "IOSSecuritySuite", package: "IOSSecuritySuite")
      ]
    )
  ]
)
