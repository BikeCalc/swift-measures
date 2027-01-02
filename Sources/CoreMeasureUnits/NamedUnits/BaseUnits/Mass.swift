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

/// A unit of measure for mass.
@CaseIterableUnits
@MetricUnits(name: "gram", symbol: "g", coefficient: Quotient(1, 1_000))
public struct Mass {
    public let scale: Scale

    public let symbol: String

    public let dimension: Dimension = .init(mass: 1)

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

    /// Returns a unit of force by multiplying the specified units.
    ///
    /// - Parameters:
    ///   - lhs: The mass unit.
    ///   - rhs: The acceleration unit.
    /// - Returns: A unit of force.
    public static func * (
        lhs: Self,
        rhs: Acceleration
    ) -> Force {
        return .init(
            mass: lhs,
            acceleration: rhs
        )
    }

    /// Returns a unit of surface density by dividing the specified units.
    ///
    /// - Parameters:
    ///   - lhs: The mass unit.
    ///   - rhs: The area unit.
    /// - Returns: A unit of surface density.
    public static func / (
        lhs: Self,
        rhs: Area
    ) -> SurfaceDensity {
        return .init(
            mass: lhs,
            area: rhs
        )
    }

    /// Returns a unit of molar mass by dividing the specified units.
    ///
    /// - Parameters:
    ///   - lhs: The mass unit.
    ///   - rhs: The substance amount unit.
    /// - Returns: A unit of molar mass.
    public static func / (
        lhs: Self,
        rhs: SubstanceAmount
    ) -> MolarMass {
        return .init(
            mass: lhs,
            substanceAmount: rhs
        )
    }

    /// Returns a unit of concentration by dividing the specified units.
    ///
    /// - Parameters:
    ///   - lhs: The mass unit.
    ///   - rhs: The volume unit.
    /// - Returns: A unit of concentration.
    public static func / (
        lhs: Self,
        rhs: Volume
    ) -> Concentration {
        return .init(
            mass: lhs,
            volume: rhs
        )
    }

    // MARK: Astronomical Units

    /// The approximate solar mass in kilograms.
    public static let solar: Self = .init(
        scale: Scale(
            coefficient: Product(198_892_000_000, NumericsExtended.Power(10, 19))
        ),
        symbol: "Mo"
    )

    /// The approximate Jupiter mass in kilograms.
    public static let jupiter: Self = .init(
        scale: Scale(
            coefficient: Product(1_898, NumericsExtended.Power(10, 24))
        ),
        symbol: "Mj"
    )

    /// The approximate Earth mass in kilograms.
    public static let earth: Self = .init(
        scale: Scale(
            coefficient: Product(59_722, NumericsExtended.Power(10, 20))
        ),
        symbol: "Me"
    )

    // MARK: Imperial Units

    /// The imperial ton unit of mass.
    public static let imperialTon: Self = .init(
        scale: Scale(
            coefficient: Product(Self.pound.scale.coefficient, 2_240)
        ),
        symbol: "imp ton"
    )

    /// The imperial hundredweight unit of mass.
    public static let imperialHundredweight: Self = .init(
        scale: Scale(
            coefficient: Product(Self.pound.scale.coefficient, 112)
        ),
        symbol: "imp cwt"
    )

    /// The stone unit of mass.
    public static let stone: Self = .init(
        scale: Scale(
            coefficient: Product(Self.pound.scale.coefficient, 14)
        ),
        symbol: "st"
    )

    // MARK: Other Metric Units

    /// The metric ton unit of mass.
    public static let metricTon: Self = .init(
        scale: Self.megagram.scale,
        symbol: "t"
    )

    /// The carat unit of mass.
    public static let carat: Self = .init(
        scale: Scale(
            coefficient: Quotient(1, 5_000)
        ),
        symbol: "ct"
    )

    // MARK: Troy Units

    /// The troy pound unit of mass.
    public static let troyPound: Self = .init(
        scale: Scale(
            coefficient: Product(Self.troyOunce.scale.coefficient, 12)
        ),
        symbol: "tlb"
    )

    /// The troy ounce unit of mass.
    public static let troyOunce: Self = .init(
        scale: Scale(
            coefficient: Product(Self.grain.scale.coefficient, 480)
        ),
        symbol: "toz"
    )

    // MARK: U.S. Customary and Imperial Units

    /// The pound unit of mass.
    public static let pound: Self = .init(
        scale: Scale(
            coefficient: Quotient(45_359_237, 100_000_000)
        ),
        symbol: "lb"
    )

    /// The ounce unit of mass.
    public static let ounce: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.pound.scale.coefficient, 16)
        ),
        symbol: "oz"
    )

    /// The dram unit of mass.
    public static let dram: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.ounce.scale.coefficient, 16)
        ),
        symbol: "dr"
    )

    /// The pennyweight unit of mass.
    public static let pennyweight: Self = .init(
        scale: Scale(
            coefficient: Product(Self.grain.scale.coefficient, 24)
        ),
        symbol: "dwt"
    )

    /// The grain unit of mass.
    public static let grain: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.pound.scale.coefficient, 7_000)
        ),
        symbol: "gr"
    )

    // MARK: U.S. Customary Units

    /// The U.S. ton unit of mass.
    public static let usTon: Self = .init(
        scale: Scale(
            coefficient: Product(Self.pound.scale.coefficient, 2_000)
        ),
        symbol: "US ton"
    )

    /// The U.S. hundredweight unit of mass.
    public static let usHundredweight: Self = .init(
        scale: Scale(
            coefficient: Product(Self.pound.scale.coefficient, NumericsExtended.Power(10, 2))
        ),
        symbol: "US cwt"
    )

    /// The slug unit of mass.
    public static let slug: Self = .init(
        scale: Scale(
            coefficient: Quotient(145_939, 10_000)
        ),
        symbol: "slg"
    )

    /// The blob unit of mass.
    public static let blob: Self = .init(
        scale: Scale(
            coefficient: Product(Self.slug.scale.coefficient, 12)
        ),
        symbol: "blb"
    )
}

// MARK: - CanonicallyEquatable

extension Mass: CanonicallyEquatable {}

// MARK: - Codable

extension Mass: Codable {}

// MARK: - Comparable

extension Mass: Comparable {}

// MARK: - ComposableUnit

extension Mass: ComposableUnit {}

// MARK: - CustomDebugStringConvertible

extension Mass: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension Mass: CustomStringConvertible {}

// MARK: - DefinedUnit

extension Mass: DefinedUnit {
    public static let base: Self = .kilogram
}

// MARK: - Equatable

extension Mass: Equatable {}

// MARK: - Hashable

extension Mass: Hashable {}

// MARK: - Sendable

extension Mass: Sendable {}
