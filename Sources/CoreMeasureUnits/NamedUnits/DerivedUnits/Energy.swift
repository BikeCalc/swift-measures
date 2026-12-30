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

/// A unit of measure for energy.
@CaseIterableUnits
@MetricUnits(name: "joule", symbol: "J")
public struct Energy {
    public let scale: Scale

    public let symbol: String

    public let dimension: Dimension = .init(
        length: 2,
        mass: 1,
        time: -2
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

    /// Creates a unit of energy from the specified units.
    ///
    /// The coefficient and symbol are formed by multiplying the force unit by the length unit.
    ///
    /// - Parameters:
    ///   - force: The force unit.
    ///   - length: The length unit.
    internal init(
        force: Force,
        length: Length
    ) {
        self.init(
            scale: Scale(
                coefficient: Product(force.scale.coefficient, length.scale.coefficient)
            ),
            symbol: force.symbol + "·" + length.symbol
        )
    }

    /// Creates a unit of energy from the specified units.
    ///
    /// The coefficient and symbol are formed by multiplying the power unit by the time unit.
    ///
    /// - Parameters:
    ///   - power: The power unit.
    ///   - time: The time unit.
    internal init(
        power: Power,
        time: Time
    ) {
        self.init(
            scale: Scale(
                coefficient: Product(power.scale.coefficient, time.scale.coefficient)
            ),
            symbol: power.symbol + "·" + time.symbol
        )
    }

    /// Returns a unit of absorbed dose by dividing the specified units.
    ///
    /// - Parameters:
    ///   - lhs: The energy unit.
    ///   - rhs: The mass unit.
    /// - Returns: A unit of absorbed dose.
    public static func / (
        lhs: Self,
        rhs: Mass
    ) -> AbsorbedDose {
        return .init(
            energy: lhs,
            mass: rhs
        )
    }

    /// Returns a unit of power by dividing the specified units.
    ///
    /// - Parameters:
    ///   - lhs: The energy unit.
    ///   - rhs: The time unit.
    /// - Returns: A unit of power.
    public static func / (
        lhs: Self,
        rhs: Time
    ) -> Power {
        return .init(
            energy: lhs,
            time: rhs
        )
    }

    // MARK: Composite Units

    /// The kilowatt year unit of energy.
    public static let kilowattYear: Self = .init(
        power: .kilowatt,
        time: .year
    )

    /// The kilowatt hour unit of energy.
    public static let kilowattHour: Self = .init(
        power: .kilowatt,
        time: .hour
    )

    /// The watt-hour unit of energy.
    public static let wattHour: Self = .init(
        power: .watt,
        time: .hour
    )

    /// The kilowatt second unit of energy.
    public static let kilowattSecond: Self = .init(
        power: .kilowatt,
        time: .second
    )

    /// The newton-meter unit of energy.
    public static let newtonMeter: Self = .init(
        force: .newton,
        length: .meter
    )

    /// The watt-second unit of energy.
    public static let wattSecond: Self = .init(
        power: .watt,
        time: .second
    )

    // MARK: U.S. Customary and Imperial Units

    /// The foot-pound-force unit of energy.
    public static let footPoundForce: Self = .init(
        scale: Scale(
            coefficient: Product(Force.poundForce.scale.coefficient, Length.foot.scale.coefficient)
        ),
        symbol: Length.foot.symbol + "·" + Force.poundForce.symbol
    )

    /// The British thermal unit based on the International Table calorie.
    public static let britishThermalUnitInternationalTable: Self = .init(
        scale: Scale(
            coefficient: Quotient(52_752_792_631, 50_000_000)
        ),
        symbol: "Btu (IT)"
    )

    // MARK: Other Units

    /// The kilocalorie unit of energy.
    public static let kilocalorie: Self = .init(
        scale: Scale(
            coefficient: Product(Self.calorie.scale.coefficient, 1_000)
        ),
        symbol: "kcal"
    )

    /// The calorie unit of energy.
    public static let calorie: Self = .init(
        scale: Scale(
            coefficient: Quotient(523, 125)
        ),
        symbol: "cal"
    )
}

// MARK: - CanonicallyEquatable

extension Energy: CanonicallyEquatable {}

// MARK: - Codable

extension Energy: Codable {}

// MARK: - Comparable

extension Energy: Comparable {}

// MARK: - ComposableUnit

extension Energy: ComposableUnit {}

// MARK: - CustomDebugStringConvertible

extension Energy: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension Energy: CustomStringConvertible {}

// MARK: - DefinedUnit

extension Energy: DefinedUnit {
    public static let base: Self = .joule
}

// MARK: - Equatable

extension Energy: Equatable {}

// MARK: - Hashable

extension Energy: Hashable {}

// MARK: - Sendable

extension Energy: Sendable {}
