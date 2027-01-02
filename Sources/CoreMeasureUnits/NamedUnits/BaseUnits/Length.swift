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

/// A unit of measure for length.
@CaseIterableUnits
@MetricUnits(name: "meter", symbol: "m")
public struct Length {
    public let scale: Scale

    public let symbol: String

    public let dimension: Dimension = .init(length: 1)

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

    /// Returns a unit of energy by multiplying the specified units.
    ///
    /// - Parameters:
    ///   - lhs: The length unit.
    ///   - rhs: The force unit.
    /// - Returns: A unit of energy.
    public static func * (
        lhs: Self,
        rhs: Force
    ) -> Energy {
        return .init(
            force: rhs,
            length: lhs
        )
    }

    /// Returns a unit of speed by dividing the specified units.
    ///
    /// - Parameters:
    ///   - lhs: The length unit.
    ///   - rhs: The time unit.
    /// - Returns: A unit of speed.
    public static func / (
        lhs: Self,
        rhs: Time
    ) -> Speed {
        return .init(
            length: lhs,
            time: rhs
        )
    }

    // MARK: Astronomical Units

    /// The parsec unit of length.
    public static let parsec: Self = .init(
        scale: Scale(
            coefficient: Product(3_086, NumericsExtended.Power(10, 13))
        ),
        symbol: "pc"
    )

    /// The light year unit of length.
    public static let lightYear: Self = .init(
        scale: Scale(
            coefficient: Product(94_607, NumericsExtended.Power(10, 11))
        ),
        symbol: "ly"
    )

    /// The astronomical unit unit of length.
    public static let astronomicalUnit: Self = .init(
        scale: Scale(coefficient: 149_600_000_000),
        symbol: "au"
    )

    // MARK: Customary and Imperial Units

    /// The nautical league unit of length.
    public static let nauticalLeague: Self = .init(
        scale: Scale(
            coefficient: Product(Self.nauticalMile.scale.coefficient, 3)
        ),
        symbol: "nlea"
    )

    /// The league unit of length.
    public static let league: Self = .init(
        scale: Scale(
            coefficient: Product(Self.mile.scale.coefficient, 3)
        ),
        symbol: "lea"
    )

    /// The nautical mile unit of length.
    public static let nauticalMile: Self = .init(
        scale: Scale(coefficient: 1_852),
        symbol: "nmi"
    )

    /// The mile unit of length.
    public static let mile: Self = .init(
        scale: Scale(
            coefficient: Quotient(201_168, 125)
        ),
        symbol: "mi"
    )

    /// The cable unit of length.
    public static let cable: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.nauticalMile.scale.coefficient, 10)
        ),
        symbol: "cb"
    )

    /// The furlong unit of length.
    public static let furlong: Self = .init(
        scale: Scale(
            coefficient: Quotient(25_146, 125)
        ),
        symbol: "fur"
    )

    /// The chain unit of length.
    public static let chain: Self = .init(
        scale: Scale(
            coefficient: Product(Self.inch.scale.coefficient, 792)
        ),
        symbol: "ch"
    )

    /// The rod unit of length.
    public static let rod: Self = .init(
        scale: Scale(
            coefficient: Product(Self.inch.scale.coefficient, 198)
        ),
        symbol: "rd"
    )

    /// The fathom unit of length.
    public static let fathom: Self = .init(
        scale: Scale(
            coefficient: Product(Self.inch.scale.coefficient, 72)
        ),
        symbol: "ftm"
    )

    /// The yard unit of length.
    public static let yard: Self = .init(
        scale: Scale(
            coefficient: Product(Self.inch.scale.coefficient, 36)
        ),
        symbol: "yd"
    )

    /// The foot unit of length.
    public static let foot: Self = .init(
        scale: Scale(
            coefficient: Product(Self.inch.scale.coefficient, 12)
        ),
        symbol: "ft"
    )

    /// The link unit of length.
    public static let link: Self = .init(
        scale: Scale(
            coefficient: Quotient(12_573, 62_500)
        ),
        symbol: "li"
    )

    /// The inch unit of length.
    public static let inch: Self = .init(
        scale: Scale(
            coefficient: Quotient(127, 5_000)
        ),
        symbol: "in"
    )

    /// The pica unit of length.
    public static let pica: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.inch.scale.coefficient, 6)
        ),
        symbol: "p"
    )

    /// The point unit of length.
    public static let point: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.inch.scale.coefficient, 72)
        ),
        symbol: "pt"
    )

    /// The thou unit of length.
    public static let thou: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.inch.scale.coefficient, 1_000)
        ),
        symbol: "th"
    )
}

// MARK: - CanonicallyEquatable

extension Length: CanonicallyEquatable {}

// MARK: - Codable

extension Length: Codable {}

// MARK: - Comparable

extension Length: Comparable {}

// MARK: - ComposableUnit

extension Length: ComposableUnit {}

// MARK: - CustomDebugStringConvertible

extension Length: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension Length: CustomStringConvertible {}

// MARK: - DefinedUnit

extension Length: DefinedUnit {
    public static let base: Self = .meter
}

// MARK: - Equatable

extension Length: Equatable {}

// MARK: - Hashable

extension Length: Hashable {}

// MARK: - Sendable

extension Length: Sendable {}
