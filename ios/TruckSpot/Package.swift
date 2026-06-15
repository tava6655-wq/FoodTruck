// swift-tools-version: 5.7
import PackageDescription

let package = Package(
    name: "TruckSpot",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "TruckSpot",
            targets: ["TruckSpot"]),
    ],
    dependencies: [
        // Add dependencies here
    ],
    targets: [
        .target(
            name: "TruckSpot",
            dependencies: [],
            path: "TruckSpot"
        ),
        .testTarget(
            name: "TruckSpotTests",
            dependencies: ["TruckSpot"],
            path: "TruckSpotTests"
        ),
    ]
)
