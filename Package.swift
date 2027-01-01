// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "openai-api",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "OpenAI", targets: ["OpenAI"]),
        .library(name: "OpenAI Agent Sessions", targets: ["OpenAI Agent Sessions"]),
        .library(name: "OpenAI HTTP Client", targets: ["OpenAI HTTP Client"]),
        .library(name: "OpenAI Language Model", targets: ["OpenAI Language Model"]),
        .library(name: "OpenAI Test Support", targets: ["OpenAI Test Support"]),
    ],
    traits: [
        .trait(name: "Agent", description: "OpenAI Agent Sessions: Codex's session records as the sessions of agent"),
        .trait(name: "HTTPClient", description: "OpenAI HTTP Client: the origin and the bearer key over http-client"),
        .trait(
            name: "LanguageModel",
            description: "OpenAI Language Model: a model of language-model served in the Chat Completions wire format"
        ),
        .trait(name: "Generator", description: "OpenAI Generator: writes each Generated folder of Sources from the pinned description"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/async-sequence", branch: "main"),
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/agent", branch: "main"),
        .package(url: "https://github.com/rule-codes/file-system", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-8601-1", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Either", "Form", "Interface", "JSON", "Multipart", "Stream"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["IETF_RFC_3986", "Macros"]),
        .package(
            url: "https://github.com/rule-codes/openapi",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["IETF_RFC_3339", "IETF_RFC_3986", "IETF_RFC_4648", "Macros"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/clock", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3339", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4648", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-6750", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/language-model", branch: "main"),
        .package(url: "https://github.com/rule-codes/json-schema", branch: "main"),
        .package(url: "https://github.com/rule-codes/time", branch: "main"),
    ],
    targets: [
        .target(
            name: "OpenAI Types 1",
            dependencies: [
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "JSON IETF RFC 4648", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "OpenAI Types 2",
            dependencies: [
                .target(name: "OpenAI Types 1"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "OpenAI Types 3",
            dependencies: [
                .target(name: "OpenAI Types 1"),
                .target(name: "OpenAI Types 2"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "OpenAI Types 4",
            dependencies: [
                .target(name: "OpenAI Types 1"),
                .target(name: "OpenAI Types 2"),
                .target(name: "OpenAI Types 3"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "OpenAI Types 5",
            dependencies: [
                .target(name: "OpenAI Types 1"),
                .target(name: "OpenAI Types 2"),
                .target(name: "OpenAI Types 3"),
                .target(name: "OpenAI Types 4"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "OpenAI Types",
            dependencies: [
                .target(name: "OpenAI Types 1"),
                .target(name: "OpenAI Types 2"),
                .target(name: "OpenAI Types 3"),
                .target(name: "OpenAI Types 4"),
                .target(name: "OpenAI Types 5"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "OpenAI Contracts 1",
            dependencies: [
                .target(name: "OpenAI Types"),
                .target(name: "OpenAI Types 1"),
                .target(name: "OpenAI Types 2"),
                .target(name: "OpenAI Types 3"),
                .target(name: "OpenAI Types 4"),
                .target(name: "OpenAI Types 5"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "OpenAI Contracts 2",
            dependencies: [
                .product(name: "Async Sequence", package: "async-sequence"),
                .target(name: "OpenAI Types"),
                .target(name: "OpenAI Types 1"),
                .target(name: "OpenAI Types 2"),
                .target(name: "OpenAI Types 3"),
                .target(name: "OpenAI Types 4"),
                .target(name: "OpenAI Types 5"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Multipart", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "HTTP Router Stream", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "OpenAI Contracts 3",
            dependencies: [
                .product(name: "Async Sequence", package: "async-sequence"),
                .target(name: "OpenAI Types"),
                .target(name: "OpenAI Types 1"),
                .target(name: "OpenAI Types 2"),
                .target(name: "OpenAI Types 3"),
                .target(name: "OpenAI Types 4"),
                .target(name: "OpenAI Types 5"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Multipart", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "HTTP Router Stream", package: "http-router"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "OpenAI Contracts 4",
            dependencies: [
                .product(name: "Async Sequence", package: "async-sequence"),
                .target(name: "OpenAI Types"),
                .target(name: "OpenAI Types 1"),
                .target(name: "OpenAI Types 2"),
                .target(name: "OpenAI Types 3"),
                .target(name: "OpenAI Types 4"),
                .target(name: "OpenAI Types 5"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Multipart", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "HTTP Router Stream", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "OpenAI Contracts 5",
            dependencies: [
                .target(name: "OpenAI Contracts 1"),
                .target(name: "OpenAI Contracts 2"),
                .target(name: "OpenAI Types"),
                .target(name: "OpenAI Types 1"),
                .target(name: "OpenAI Types 2"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "OpenAI",
            dependencies: [
                .product(name: "Async Sequence", package: "async-sequence"),
                .target(name: "OpenAI Contracts 1"),
                .target(name: "OpenAI Contracts 2"),
                .target(name: "OpenAI Contracts 3"),
                .target(name: "OpenAI Contracts 4"),
                .target(name: "OpenAI Contracts 5"),
                .target(name: "OpenAI Types"),
                .target(name: "OpenAI Types 1"),
                .target(name: "OpenAI Types 2"),
                .target(name: "OpenAI Types 3"),
                .target(name: "OpenAI Types 4"),
                .target(name: "OpenAI Types 5"),
                .product(name: "Byte", package: "byte"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router Multipart", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "HTTP Router Stream", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
            ]
        ),
        .target(
            name: "OpenAI Agent Sessions",
            dependencies: [
                .target(name: "OpenAI Types 1"),
                .product(name: "Agent", package: "agent", condition: .when(traits: ["Agent"])),
                .product(name: "Byte", package: "byte", condition: .when(traits: ["Agent"])),
                .product(name: "File System", package: "file-system", condition: .when(traits: ["Agent"])),
                .product(name: "ISO 8601-1", package: "iso-8601-1", condition: .when(traits: ["Agent"])),
                .product(name: "JSON", package: "json", condition: .when(traits: ["Agent"])),
                .product(name: "JSON Standard Library Integration", package: "json", condition: .when(traits: ["Agent"])),
            ]
        ),
        .target(
            name: "OpenAI HTTP Client",
            dependencies: [
                .target(name: "OpenAI"),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 6750", package: "ietf-rfc-6750", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .target(
            name: "OpenAI Language Model",
            dependencies: [
                .product(name: "Async Sequence", package: "async-sequence", condition: .when(traits: ["LanguageModel"])),
                .target(name: "OpenAI"),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["LanguageModel"])),
                .product(name: "JSON", package: "json", condition: .when(traits: ["LanguageModel"])),
                .product(name: "Language Model", package: "language-model", condition: .when(traits: ["LanguageModel"])),
                .product(name: "JSON Schema", package: "json-schema", condition: .when(traits: ["LanguageModel"])),
            ]
        ),
        .target(
            name: "OpenAI Test Support",
            dependencies: [
                .product(name: "Async Sequence", package: "async-sequence"),
                .target(name: "OpenAI"),
                .product(name: "Interface", package: "interface"),
            ]
        ),
        .executableTarget(
            name: "OpenAI Generator",
            dependencies: [
                .product(name: "OpenAPI Interface Command", package: "openapi", condition: .when(traits: ["Generator"]))
            ]
        ),
        .testTarget(
            name: "OpenAI Tests",
            dependencies: [.target(name: "OpenAI")]
        ),
        .testTarget(
            name: "OpenAI Types Tests",
            dependencies: [
                .target(name: "OpenAI Types"),
                .product(name: "Byte", package: "byte"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),
        .testTarget(
            name: "OpenAI Agent Sessions Tests",
            dependencies: [
                .product(name: "File System Test Support", package: "file-system", condition: .when(traits: ["Agent"])),
                .target(name: "OpenAI Types 1"),
                .target(name: "OpenAI Agent Sessions"),
                .product(name: "Agent", package: "agent", condition: .when(traits: ["Agent"])),
                .product(name: "Byte", package: "byte", condition: .when(traits: ["Agent"])),
                .product(name: "Clock Concurrency", package: "clock", condition: .when(traits: ["Agent"])),
            ]
        ),
        .testTarget(
            name: "OpenAI HTTP Client Tests",
            dependencies: [
                .target(name: "OpenAI"),
                .target(name: "OpenAI HTTP Client"),
                .target(name: "OpenAI Test Support"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),
        .testTarget(
            name: "OpenAI Test Support Tests",
            dependencies: [
                .target(name: "OpenAI"),
                .target(name: "OpenAI Test Support"),
                .product(name: "Interface", package: "interface"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "Byte", package: "byte"),
                .product(name: "JSON", package: "json"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
            ]
        ),
        .testTarget(
            name: "OpenAI Language Model Tests",
            dependencies: [
                .product(name: "Async Sequence", package: "async-sequence"),
                .target(name: "OpenAI"),
                .target(name: "OpenAI Language Model"),
                .target(name: "OpenAI Test Support"),
                .product(name: "Language Model", package: "language-model", condition: .when(traits: ["LanguageModel"])),
                .product(name: "Language Model Test Support", package: "language-model", condition: .when(traits: ["LanguageModel"])),
                .product(name: "JSON Schema", package: "json-schema", condition: .when(traits: ["LanguageModel"])),
                .product(name: "JSON", package: "json"),
                .product(name: "Time", package: "time", condition: .when(traits: ["LanguageModel"])),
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
