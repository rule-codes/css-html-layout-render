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
        .library(name: "CSS HTML Layout Rendering", targets: ["CSS HTML Layout Rendering"])
    ],
    dependencies: [
        .package(
            url: "https://github.com/rule-codes/layout",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/css-html-render",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/css-standard", branch: "main"),
        .package(url: "https://github.com/rule-codes/html-render", branch: "main"),
        .package(url: "https://github.com/rule-codes/whatwg-html", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/dictionary-ordered",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/ownership-shared",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/hash-table",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/buffer-linear",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/buffer", branch: "main"),
        .package(url: "https://github.com/rule-codes/buffer-ring", branch: "main"),
        .package(url: "https://github.com/rule-codes/memory", branch: "main", traits: ["Lock", "Map", "Shared", "Cursor"]),
        .package(url: "https://github.com/rule-codes/memory-allocation", branch: "main", traits: ["MemoryAllocatorArena", "MemoryInline", "MemorySmall"]),
        .package(url: "https://github.com/rule-codes/storage", branch: "main", traits: ["Generational", "Memory"]),
        .package(url: "https://github.com/rule-codes/store", branch: "main"),
        .package(url: "https://github.com/rule-codes/ascii", branch: "main", traits: ["Coder", "Parser", "Serializer"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Carrier", "Map"]),
        .package(url: "https://github.com/rule-codes/ratio", branch: "main", traits: ["Bit", "Ordinal", "Difference"]),
        .package(url: "https://github.com/rule-codes/span", branch: "main", traits: ["Iterator", "Byte"]),
        .package(url: "https://github.com/rule-codes/finite", branch: "main", traits: ["Tagged"]),
        .package(url: "https://github.com/rule-codes/point", branch: "main", traits: ["Affine", "Tagged"]),
        .package(url: "https://github.com/rule-codes/displacement", branch: "main", traits: ["Tagged"]),
        .package(url: "https://github.com/rule-codes/affine", branch: "main", traits: ["Tagged", "Vector"]),
        .package(url: "https://github.com/rule-codes/binary", branch: "main", traits: ["Serializer"]),
        .package(url: "https://github.com/rule-codes/collection", branch: "main", traits: ["Repetition", "Search"]),
        .package(url: "https://github.com/rule-codes/coordinate", branch: "main", traits: ["Tagged"]),
        .package(url: "https://github.com/rule-codes/cyclic", branch: "main", traits: ["Index", "Tagged"]),
        .package(url: "https://github.com/rule-codes/difference", branch: "main", traits: ["Tagged"]),
        .package(url: "https://github.com/rule-codes/formatter", branch: "main", traits: ["Conversions", "Number", "Radix", "Tagged"]),
        .package(url: "https://github.com/rule-codes/geometry", branch: "main", traits: ["Affine"]),
        .package(url: "https://github.com/rule-codes/iterator", branch: "main", traits: ["Repetition", "Search"]),
        .package(
            url: "https://github.com/rule-codes/parser",
            branch: "main",
            traits: ["Always", "Append", "Choice", "Either", "Iterator", "IteratorLeaves", "Map", "Optic", "Pair", "Predicate", "Product", "Repetition", "Skip"]
        ),
        .package(url: "https://github.com/rule-codes/predicate", branch: "main", traits: ["Always"]),
        .package(url: "https://github.com/rule-codes/renderer", branch: "main"),
        .package(url: "https://github.com/rule-codes/serializer", branch: "main", traits: ["Always", "Byte", "Either", "Map", "Optic", "Pair", "Repetition"]),
        .package(url: "https://github.com/rule-codes/text", branch: "main", traits: ["Byte", "Casing"]),
        .package(url: "https://github.com/rule-codes/time", branch: "main", traits: ["Affine"]),
        .package(url: "https://github.com/rule-codes/translation", branch: "main", traits: ["Affine"]),
    ],
    targets: [
        .target(
            name: "CSS HTML Layout Rendering",
            dependencies: [
                .product(name: "Layout", package: "layout"),
                .product(name: "CSS HTML Rendering", package: "css-html-render"),
                .product(name: "CSS Standard", package: "css-standard"),
                .product(name: "HTML Rendering", package: "html-render"),
                .product(name: "WHATWG HTML Grouping", package: "whatwg-html"),
                .product(
                    name: "Dictionary Ordered",
                    package: "dictionary-ordered"
                ),
                .product(name: "Ownership Shared Primitive", package: "ownership-shared"),
                .product(name: "Hash Indexed Primitive", package: "hash-table"),
                .product(name: "Hash Table Primitive", package: "hash-table"),
                .product(name: "Buffer Linear Primitive", package: "buffer-linear"),
                .product(name: "Buffer", package: "buffer"),
                .product(name: "Buffer Linear Bounded Primitive", package: "buffer-linear"),
                .product(name: "Buffer Ring Primitive", package: "buffer-ring"),
                .product(name: "Memory Allocator Pool", package: "memory-allocation"),
                .product(name: "Memory Pool", package: "memory-allocation"),
                .product(name: "Memory Allocator", package: "memory-allocation"),
                .product(name: "Memory", package: "memory"),
                .product(name: "Storage", package: "storage"),
                .product(name: "Store", package: "store"),
            ]
        ),
        .testTarget(
            name: "CSS HTML Layout Rendering Tests",
            dependencies: [
                .target(name: "CSS HTML Layout Rendering"),
                .product(name: "CSS Standard", package: "css-standard"),
                .product(name: "Dictionary Ordered", package: "dictionary-ordered"),
                .product(name: "Dictionary Ordered Primitive", package: "dictionary-ordered"),
                .product(name: "HTML Rendering", package: "html-render"),
                .product(name: "Layout", package: "layout"),
            ],
            path: "Tests/CSS HTML Layout Rendering Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    let ecosystem: [SwiftSetting] = [
        .strictMemorySafety(),
        .enableUpcomingFeature("ExistentialAny"),
        .enableUpcomingFeature("InternalImportsByDefault"),
        .enableUpcomingFeature("MemberImportVisibility"),
        .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
        .enableExperimentalFeature("Lifetimes"),
        .enableUpcomingFeature("InferIsolatedConformances"),
    ]

    let package: [SwiftSetting] = []

    target.swiftSettings = (target.swiftSettings ?? []) + ecosystem + package
}
