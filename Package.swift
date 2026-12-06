// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "css-html-layout-render",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "CSS HTML Layout Render", targets: ["CSS HTML Layout Render"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/axis", branch: "main"),
        .package(url: "https://github.com/rule-codes/css-html-render", branch: "main"),
        .package(url: "https://github.com/rule-codes/geometry", branch: "main"),
        .package(url: "https://github.com/rule-codes/html-render", branch: "main"),
        .package(url: "https://github.com/rule-codes/layout", branch: "main"),
        .package(url: "https://github.com/rule-codes/w3c-css", branch: "main"),
        .package(url: "https://github.com/rule-codes/whatwg-html", branch: "main"),
    ],
    targets: [
        .target(
            name: "CSS HTML Layout Render",
            dependencies: [
                .product(name: "Axis", package: "axis"),
                .product(name: "CSS HTML Rendering", package: "css-html-render"),
                .product(name: "Geometry", package: "geometry"),
                .product(name: "HTML Render", package: "html-render"),
                .product(name: "Layout", package: "layout"),
                .product(name: "W3C CSS", package: "w3c-css"),
                .product(name: "WHATWG HTML", package: "whatwg-html"),
                .product(name: "W3C CSS Alignment", package: "w3c-css"),
                .product(name: "W3C CSS Values", package: "w3c-css"),
                .product(name: "W3C CSS Display", package: "w3c-css"),
                .product(name: "W3C CSS Flexbox", package: "w3c-css"),
            ]
        ),
        .testTarget(
            name: "CSS HTML Layout Render Tests",
            dependencies: [
                .target(name: "CSS HTML Layout Render"),
                .product(name: "CSS HTML Rendering", package: "css-html-render"),
                .product(name: "HTML Render", package: "html-render"),
                .product(name: "Layout", package: "layout"),
                .product(name: "W3C CSS", package: "w3c-css"),
                .product(name: "W3C CSS Values", package: "w3c-css"),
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
