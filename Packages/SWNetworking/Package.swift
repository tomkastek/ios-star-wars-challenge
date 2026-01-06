// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "SWNetworking",
		platforms: [
			.iOS(.v26)
		],
    products: [
        .library(
            name: "SWNetworking",
            targets: ["SWNetworking"]
        ),
    ],
    targets: [
        .target(
            name: "SWNetworking"
        ),

    ]
)
