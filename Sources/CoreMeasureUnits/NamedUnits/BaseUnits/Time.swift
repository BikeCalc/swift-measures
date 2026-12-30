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

/// A unit of measure for time.
@CaseIterableUnits
@MetricUnits(name: "second", symbol: "s")
public struct Time {
    public let scale: Scale

    public let symbol: String

    public let dimension: Dimension = .init(time: 1)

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

    /// Returns a unit of electric charge by multiplying the specified units.
    ///
    /// - Parameters:
    ///   - lhs: The time unit.
    ///   - rhs: The electric current unit.
    /// - Returns: A unit of electric charge.
    public static func * (
        lhs: Self,
        rhs: ElectricCurrent
    ) -> ElectricCharge {
        return .init(
            electricCurrent: rhs,
            time: lhs
        )
    }

    /// Returns a unit of magnetic flux by multiplying the specified units.
    ///
    /// - Parameters:
    ///   - lhs: The time unit.
    ///   - rhs: The electric potential unit.
    /// - Returns: A unit of magnetic flux.
    public static func * (
        lhs: Self,
        rhs: ElectricPotential
    ) -> MagneticFlux {
        return .init(
            electricPotential: rhs,
            time: lhs
        )
    }

    /// Returns a unit of energy by multiplying the specified units.
    ///
    /// - Parameters:
    ///   - lhs: The time unit.
    ///   - rhs: The power unit.
    /// - Returns: A unit of energy.
    public static func * (
        lhs: Self,
        rhs: Power
    ) -> Energy {
        return .init(
            power: rhs,
            time: lhs
        )
    }

    // MARK: Other Units

    /// The millennium unit of time.
    public static let millennium: Self = .init(
        scale: Scale(
            coefficient: Product(Self.year.scale.coefficient, 1_000)
        ),
        symbol: "mil"
    )

    /// The century unit of time.
    public static let century: Self = .init(
        scale: Scale(
            coefficient: Product(Self.year.scale.coefficient, 100)
        ),
        symbol: "cent"
    )

    /// The decade unit of time.
    public static let decade: Self = .init(
        scale: Scale(
            coefficient: Product(Self.year.scale.coefficient, 10)
        ),
        symbol: "dec"
    )

    /// The year unit of time.
    public static let year: Self = .init(
        scale: Scale(coefficient: 31_556_952),
        symbol: "yr"
    )

    /// The quarter unit of time.
    public static let quarter: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.year.scale.coefficient, 4)
        ),
        symbol: "qr"
    )

    /// The month unit of time.
    public static let month: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.year.scale.coefficient, 12)
        ),
        symbol: "mo"
    )

    /// The week unit of time.
    public static let week: Self = .init(
        scale: Scale(
            coefficient: Product(Self.day.scale.coefficient, 7)
        ),
        symbol: "wk"
    )

    /// The day unit of time.
    public static let day: Self = .init(
        scale: Scale(
            coefficient: Product(Self.hour.scale.coefficient, 24)
        ),
        symbol: "day"
    )

    /// The hour unit of time.
    public static let hour: Self = .init(
        scale: Scale(
            coefficient: Product(Self.minute.scale.coefficient, 60)
        ),
        symbol: "h"
    )

    /// The minute unit of time.
    public static let minute: Self = .init(
        scale: Scale(coefficient: 60),
        symbol: "min"
    )
}

// MARK: - CanonicallyEquatable

extension Time: CanonicallyEquatable {}

// MARK: - Codable

extension Time: Codable {}

// MARK: - Comparable

extension Time: Comparable {}

// MARK: - ComposableUnit

extension Time: ComposableUnit {}

// MARK: - CustomDebugStringConvertible

extension Time: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension Time: CustomStringConvertible {}

// MARK: - DefinedUnit

extension Time: DefinedUnit {
    public static let base: Self = .second
}

// MARK: - Equatable

extension Time: Equatable {}

// MARK: - Hashable

extension Time: Hashable {}

// MARK: - Sendable

extension Time: Sendable {}
