// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "friction",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Friction", targets: ["Friction"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/quantity", branch: "main")
    ],
    targets: [
        .target(
            name: "Friction",
            dependencies: [
                .product(name: "Quantity", package: "quantity")
            ]
        ),
        .testTarget(
            name: "Friction Tests",
            dependencies: [
                .target(name: "Friction"),
                .product(name: "Quantity Test Support", package: "quantity"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
