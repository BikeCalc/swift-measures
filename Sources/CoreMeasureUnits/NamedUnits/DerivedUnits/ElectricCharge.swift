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

/// A unit of measure for electric charge.
@CaseIterableUnits
@MetricUnits(name: "coulomb", symbol: "C")
public struct ElectricCharge {
    public let scale: Scale

    public let symbol: String

    public let dimension: Dimension = .init(
        time: 1,
        electricCurrent: 1
    )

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

    /// Creates a unit of electric charge from the specified units.
    ///
    /// The coefficient and symbol are formed by multiplying the electric current unit by the time unit.
    ///
    /// - Parameters:
    ///   - electricCurrent: The electric current unit.
    ///   - time: The time unit.
    internal init(
        electricCurrent: ElectricCurrent,
        time: Time
    ) {
        self.init(
            scale: Scale(
                coefficient: Product(electricCurrent.scale.coefficient, time.scale.coefficient)
            ),
            symbol: electricCurrent.symbol + "·" + time.symbol
        )
    }

    /// Returns a unit of electrical capacitance by dividing the specified units.
    ///
    /// - Parameters:
    ///   - lhs: The electric charge unit.
    ///   - rhs: The electric potential unit.
    /// - Returns: A unit of electrical capacitance.
    public static func / (
        lhs: Self,
        rhs: ElectricPotential
    ) -> ElectricalCapacitance {
        return .init(
            electricCharge: lhs,
            electricPotential: rhs
        )
    }

    /// Returns a unit of electric current by dividing the specified units.
    ///
    /// - Parameters:
    ///   - lhs: The electric charge unit.
    ///   - rhs: The time unit.
    /// - Returns: A unit of electric current.
    public static func / (
        lhs: Self,
        rhs: Time
    ) -> ElectricCurrent {
        return .init(
            electricCharge: lhs,
            time: rhs
        )
    }

    // MARK: Composite Units

    /// The ampere hour unit of electric charge.
    public static let ampereHour: Self = .init(
        electricCurrent: .ampere,
        time: .hour
    )

    /// The milliampere-hour unit of electric charge.
    public static let milliampereHour: Self = .init(
        electricCurrent: .milliampere,
        time: .hour
    )

    /// The ampere second unit of electric charge.
    public static let ampereSecond: Self = .init(
        electricCurrent: .ampere,
        time: .second
    )
}

// MARK: - CanonicallyEquatable

extension ElectricCharge: CanonicallyEquatable {}

// MARK: - Codable

extension ElectricCharge: Codable {}

// MARK: - Comparable

extension ElectricCharge: Comparable {}

// MARK: - ComposableUnit

extension ElectricCharge: ComposableUnit {}

// MARK: - CustomDebugStringConvertible

extension ElectricCharge: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension ElectricCharge: CustomStringConvertible {}

// MARK: - DefinedUnit

extension ElectricCharge: DefinedUnit {
    public static let base: Self = .coulomb
}

// MARK: - Equatable

extension ElectricCharge: Equatable {}

// MARK: - Hashable

extension ElectricCharge: Hashable {}

// MARK: - Sendable

extension ElectricCharge: Sendable {}
