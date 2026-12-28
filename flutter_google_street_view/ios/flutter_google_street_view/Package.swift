// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "flutter_google_street_view",
    platforms: [
        .iOS("15.0"),
    ],
    products: [
        .library(name: "flutter-google-street-view", targets: ["flutter_google_street_view"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(url: "https://github.com/googlemaps/ios-maps-sdk", "9.4.0"..<"10.0.0"),
    ],
    targets: [
        .target(
            name: "flutter_google_street_view_objc",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "GoogleMaps", package: "ios-maps-sdk"),
            ],
            cSettings: [
                .headerSearchPath("include/flutter_google_street_view"),
            ]
        ),
        .target(
            name: "flutter_google_street_view",
            dependencies: [
                "flutter_google_street_view_objc",
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "GoogleMaps", package: "ios-maps-sdk"),
            ]
        ),
    ]
)
