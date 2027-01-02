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

/// A unit of measure for electric current.
@CaseIterableUnits
@MetricUnits(name: "ampere", symbol: "A")
public struct ElectricCurrent {
    public let scale: Scale

    public let symbol: String

    public let dimension: Dimension = .init(electricCurrent: 1)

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

    /// Creates a unit of electric current from the specified units.
    ///
    /// The coefficient and symbol are formed by dividing the electric charge unit by the time unit.
    ///
    /// - Parameters:
    ///   - electricCharge: The electric charge unit.
    ///   - time: The time unit.
    internal init(
        electricCharge: ElectricCharge,
        time: Time
    ) {
        self.init(
            scale: Scale(
                coefficient: Product(electricCharge.scale.coefficient, Quotient(1, time.scale.coefficient))
            ),
            symbol: electricCharge.symbol + "/" + time.symbol
        )
    }

    /// Returns a unit of electric charge by multiplying the specified units.
    ///
    /// - Parameters:
    ///   - lhs: The electric current unit.
    ///   - rhs: The time unit.
    /// - Returns: A unit of electric charge.
    public static func * (
        lhs: Self,
        rhs: Time
    ) -> ElectricCharge {
        return .init(
            electricCurrent: lhs,
            time: rhs
        )
    }

    /// Returns a unit of electric conductance by dividing the specified units.
    ///
    /// - Parameters:
    ///   - lhs: The electric current unit.
    ///   - rhs: The electric potential unit.
    /// - Returns: A unit of electric conductance.
    public static func / (
        lhs: Self,
        rhs: ElectricPotential
    ) -> ElectricConductance {
        return .init(
            electricCurrent: lhs,
            electricPotential: rhs
        )
    }

    // MARK: Composite Units

    /// The coulomb per second unit of electric current.
    public static let coulombPerSecond: Self = .init(
        electricCharge: .coulomb,
        time: .second
    )
}

// MARK: - CanonicallyEquatable

extension ElectricCurrent: CanonicallyEquatable {}

// MARK: - Codable

extension ElectricCurrent: Codable {}

// MARK: - Comparable

extension ElectricCurrent: Comparable {}

// MARK: - ComposableUnit

extension ElectricCurrent: ComposableUnit {}

// MARK: - CustomDebugStringConvertible

extension ElectricCurrent: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension ElectricCurrent: CustomStringConvertible {}

// MARK: - DefinedUnit

extension ElectricCurrent: DefinedUnit {
    public static let base: Self = .ampere
}

// MARK: - Equatable

extension ElectricCurrent: Equatable {}

// MARK: - Hashable

extension ElectricCurrent: Hashable {}

// MARK: - Sendable

extension ElectricCurrent: Sendable {}
