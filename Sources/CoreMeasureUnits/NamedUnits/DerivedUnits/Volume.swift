// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import CoreMeasureTypes
import MeasuresMacro
import NumericsExtended

/// A unit of measure for volume.
@CaseIterableUnits
@MetricUnits(name: "liter", symbol: "L", coefficient: Quotient(1, 1_000))
public struct Volume {
    public let scale: Scale

    public let symbol: String

    public let dimension: Dimension = .init(length: 3)

    /// Creates a unit with a transformation to its reference unit.
    ///
    /// - Parameters:
    ///   - scale: The transformation that converts values to the reference unit.
    ///   - symbol: The display symbol for the unit.
    public init(
        scale: Scale,
        symbol: String
    ) {
        self.scale = scale
        self.symbol = symbol
    }

    /// Creates a unit of volume by cubing the specified length unit.
    ///
    /// - Parameter length: The length unit to cube.
    internal init(cubing length: Length) {
        self.init(
            scale: Scale(
                coefficient: NumericsExtended.Power(length.scale.coefficient, 3)
            ),
            symbol: length.symbol + "³"
        )
    }

    // MARK: Composite Units

    /// The cubic mile unit of volume.
    public static let cubicMile: Self = .init(cubing: .mile)

    /// The cubic kilometer unit of volume.
    public static let cubicKilometer: Self = .init(cubing: .kilometer)

    /// The cubic meter unit of volume.
    public static let cubicMeter: Self = .init(cubing: .meter)

    /// The cubic yard unit of volume.
    public static let cubicYard: Self = .init(cubing: .yard)

    /// The cubic foot unit of volume.
    public static let cubicFoot: Self = .init(cubing: .foot)

    /// The cubic inch unit of volume.
    public static let cubicInch: Self = .init(cubing: .inch)

    /// The cubic centimeter unit of volume.
    public static let cubicCentimeter: Self = .init(cubing: .centimeter)

    /// The cubic millimeter unit of volume.
    public static let cubicMillimeter: Self = .init(cubing: .millimeter)

    // MARK: Imperial Units

    /// The imperial gallon unit of volume.
    public static let imperialGallon: Self = .init(
        scale: Scale(
            coefficient: Quotient(454_609, 100_000_000)
        ),
        symbol: "imp gal"
    )

    /// The imperial bushel unit of volume.
    public static let imperialBushel: Self = .init(
        scale: Scale(
            coefficient: Product(Self.imperialGallon.scale.coefficient, 8)
        ),
        symbol: "imp bu"
    )

    /// The imperial peck unit of volume.
    public static let imperialPeck: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.imperialBushel.scale.coefficient, 4)
        ),
        symbol: "imp pk"
    )

    /// The imperial quart unit of volume.
    public static let imperialQuart: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.imperialGallon.scale.coefficient, 4)
        ),
        symbol: "imp qt"
    )

    /// The imperial pint unit of volume.
    public static let imperialPint: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.imperialGallon.scale.coefficient, 8)
        ),
        symbol: "imp pt"
    )

    /// The imperial gill unit of volume.
    public static let imperialGill: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.imperialGallon.scale.coefficient, 32)
        ),
        symbol: "imp gi"
    )

    /// The imperial fluid ounce unit of volume.
    public static let imperialFluidOunce: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.imperialGallon.scale.coefficient, 160)
        ),
        symbol: "imp fl oz"
    )

    /// The imperial tablespoon unit of volume.
    public static let imperialTablespoon: Self = .init(
        scale: Scale(
            coefficient: Quotient(Product(Self.imperialFluidOunce.scale.coefficient, 5), 8)
        ),
        symbol: "imp tbsp"
    )

    /// The imperial teaspoon unit of volume.
    public static let imperialTeaspoon: Self = .init(
        scale: Scale(
            coefficient: Quotient(Product(Self.imperialFluidOunce.scale.coefficient, 5), 24)
        ),
        symbol: "imp tsp"
    )

    /// The imperial fluid dram unit of volume.
    public static let imperialFluidDram: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.imperialGallon.scale.coefficient, 1_280)
        ),
        symbol: "imp fl dr"
    )

    /// The imperial fluid scruple unit of volume.
    public static let imperialFluidScruple: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.imperialFluidDram.scale.coefficient, 3)
        ),
        symbol: "imp fl s"
    )

    /// The imperial minim unit of volume.
    public static let imperialMinim: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.imperialGallon.scale.coefficient, 76_800)
        ),
        symbol: "imp min"
    )

    // MARK: U.S. Dry Units

    /// The U.S. dry bushel unit of volume.
    public static let usDryBushel: Self = .init(
        scale: Scale(
            coefficient: Product(Self.cubicInch.scale.coefficient, Quotient(107_521, 50))
        ),
        symbol: "US bu"
    )

    /// The U.S. dry peck unit of volume.
    public static let usDryPeck: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.usDryBushel.scale.coefficient, 4)
        ),
        symbol: "US pk"
    )

    /// The U.S. dry quart unit of volume.
    public static let usDryQuart: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.usDryBushel.scale.coefficient, 32)
        ),
        symbol: "US dry qt"
    )

    /// The U.S. dry pint unit of volume.
    public static let usDryPint: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.usDryBushel.scale.coefficient, 64)
        ),
        symbol: "US dry pt"
    )

    // MARK: U.S. Liquid Units

    /// The U.S. liquid gallon unit of volume.
    public static let usLiquidGallon: Self = .init(
        scale: Scale(
            coefficient: Product(Self.cubicInch.scale.coefficient, 231)
        ),
        symbol: "US gal"
    )

    /// The U.S. liquid quart unit of volume.
    public static let usLiquidQuart: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.usLiquidGallon.scale.coefficient, 4)
        ),
        symbol: "US qt"
    )

    /// The U.S. liquid pint unit of volume.
    public static let usLiquidPint: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.usLiquidGallon.scale.coefficient, 8)
        ),
        symbol: "US pt"
    )

    /// The U.S. customary cup unit of volume.
    public static let usCup: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.usLiquidGallon.scale.coefficient, 16)
        ),
        symbol: "US cup"
    )

    /// The U.S. gill unit of volume.
    public static let usGill: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.usLiquidGallon.scale.coefficient, 32)
        ),
        symbol: "US gi"
    )

    /// The U.S. fluid ounce unit of volume.
    public static let usFluidOunce: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.usLiquidGallon.scale.coefficient, 128)
        ),
        symbol: "US fl oz"
    )

    /// The U.S. tablespoon unit of volume.
    public static let usTablespoon: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.usLiquidGallon.scale.coefficient, 256)
        ),
        symbol: "US tbsp"
    )

    /// The U.S. teaspoon unit of volume.
    public static let usTeaspoon: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.usLiquidGallon.scale.coefficient, 768)
        ),
        symbol: "US tsp"
    )

    /// The U.S. fluid dram unit of volume.
    public static let usFluidDram: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.usLiquidGallon.scale.coefficient, 1_024)
        ),
        symbol: "US fl dr"
    )

    /// The U.S. minim unit of volume.
    public static let usMinim: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.usLiquidGallon.scale.coefficient, 61_440)
        ),
        symbol: "US min"
    )

    /// The acre-foot unit of volume.
    public static let acreFoot: Self = .init(
        scale: Scale(
            coefficient: Product(Area.acre.scale.coefficient, Length.foot.scale.coefficient)
        ),
        symbol: Area.acre.symbol + "·" + Length.foot.symbol
    )

    // MARK: U.S. Nutrition Labeling Units

    /// The U.S. nutrition-label cup unit of volume.
    public static let usNutritionCup: Self = .init(
        scale: Scale(
            coefficient: Quotient(3, 12_500)
        ),
        symbol: "US nutrition cup"
    )

    /// The U.S. nutrition-label fluid ounce unit of volume.
    public static let usNutritionFluidOunce: Self = .init(
        scale: Scale(
            coefficient: Quotient(3, 100_000)
        ),
        symbol: "US nutrition fl oz"
    )

    /// The U.S. nutrition-label tablespoon unit of volume.
    public static let usNutritionTablespoon: Self = .init(
        scale: Scale(
            coefficient: Quotient(3, 200_000)
        ),
        symbol: "US nutrition tbsp"
    )

    /// The U.S. nutrition-label teaspoon unit of volume.
    public static let usNutritionTeaspoon: Self = .init(
        scale: Scale(
            coefficient: Quotient(1, 200_000)
        ),
        symbol: "US nutrition tsp"
    )
}

// MARK: - CanonicallyEquatable

extension Volume: CanonicallyEquatable {}

// MARK: - Codable

extension Volume: Codable {}

// MARK: - Comparable

extension Volume: Comparable {}

// MARK: - ComposableUnit

extension Volume: ComposableUnit {}

// MARK: - CustomDebugStringConvertible

extension Volume: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension Volume: CustomStringConvertible {}

// MARK: - DefinedUnit

extension Volume: DefinedUnit {
    public static let base: Self = .cubicMeter
}

// MARK: - Equatable

extension Volume: Equatable {}

// MARK: - Hashable

extension Volume: Hashable {}

// MARK: - Sendable

extension Volume: Sendable {}
