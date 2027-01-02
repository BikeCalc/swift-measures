// swift-tools-version:6.4

import CompilerPluginSupport
import PackageDescription

let package: Package = .init(
    name: "swift-measures",
    defaultLocalization: "en",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .library(
            name: "Measures",
            targets: [
                "Measures"
            ]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/bikecalc/swift-numerics-extended.git",
            branch: "feature/mathematical-transformations"
        ),
        .package(
            url: "https://github.com/swiftlang/swift-docc-plugin.git",
            from: "1.5.0"
        ),
        .package(
            url: "https://github.com/swiftlang/swift-format.git",
            from: "603.0.0"
        ),
        .package(
            url: "https://github.com/swiftlang/swift-syntax.git",
            from: "603.0.2"
        )
    ],
    targets: [
        .plugin(
            name: "MeasuresLinterPlugin",
            capability: .command(
                intent: .custom(
                    verb: "lint",
                    description: "Lint all Swift source files"
                )
            ),
            dependencies: [
                .product(
                    name: "swift-format",
                    package: "swift-format"
                )
            ]
        ),
        .macro(
            name: "MeasuresMacroPlugin",
            dependencies: [
                "CoreMeasureTypes",
                .product(
                    name: "SwiftCompilerPlugin",
                    package: "swift-syntax"
                ),
                .product(
                    name: "SwiftDiagnostics",
                    package: "swift-syntax"
                ),
                .product(
                    name: "SwiftSyntax",
                    package: "swift-syntax"
                ),
                .product(
                    name: "SwiftSyntaxBuilder",
                    package: "swift-syntax"
                ),
                .product(
                    name: "SwiftSyntaxMacros",
                    package: "swift-syntax"
                )
            ]
        ),
        .target(
            name: "AdditionalMeasureUnits",
            dependencies: [
                "CoreMeasureTypes",
                "CoreMeasureUnits",
                "MeasuresMacro"
            ]
        ),
        .target(
            name: "CoreMeasureTypes",
            dependencies: [
                .product(
                    name: "NumericsExtended",
                    package: "swift-numerics-extended"
                )
            ]
        ),
        .target(
            name: "CoreMeasureUnits",
            dependencies: [
                "CoreMeasureTypes",
                "MeasuresMacro"
            ]
        ),
        .target(
            name: "FoundationIntegration",
            dependencies: [
                "CoreMeasureTypes"
            ]
        ),
        .target(
            name: "Measures",
            dependencies: [
                "AdditionalMeasureUnits",
                "CoreMeasureTypes",
                "CoreMeasureUnits",
                "FoundationIntegration",
                "MeasuresMacro",
                .product(
                    name: "NumericsExtended",
                    package: "swift-numerics-extended"
                )
            ]
        ),
        .target(
            name: "MeasuresMacro",
            dependencies: [
                "MeasuresMacroPlugin",
                .product(
                    name: "NumericsExtended",
                    package: "swift-numerics-extended"
                )
            ]
        ),
        .testTarget(
            name: "FoundationIntegrationTests",
            dependencies: [
                "FoundationIntegration",
                "Measures"
            ]
        ),
        .testTarget(
            name: "MeasuresMacroTests",
            dependencies: [
                "CoreMeasureTypes",
                "Measures",
                "MeasuresMacroPlugin",
                .product(
                    name: "SwiftSyntaxMacrosGenericTestSupport",
                    package: "swift-syntax"
                )
            ]
        ),
        .testTarget(
            name: "MeasuresUnitTests",
            dependencies: [
                "Measures"
            ]
        )
    ],
    swiftLanguageModes: [.v6]
)
