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

/// A unit of measure for electrical capacitance.
@CaseIterableUnits
@MetricUnits(name: "farad", symbol: "F")
public struct ElectricalCapacitance {
    public let scale: Scale

    public let symbol: String

    public let dimension: Dimension = .init(
        length: -2,
        mass: -1,
        time: 4,
        electricCurrent: 2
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

    /// Creates a unit of electrical capacitance from the specified units.
    ///
    /// The coefficient and symbol are formed by dividing the electric charge unit by the electric potential unit.
    ///
    /// - Parameters:
    ///   - electricCharge: The electric charge unit.
    ///   - electricPotential: The electric potential unit.
    internal init(
        electricCharge: ElectricCharge,
        electricPotential: ElectricPotential
    ) {
        self.init(
            scale: Scale(
                coefficient: Product(
                    electricCharge.scale.coefficient,
                    Quotient(1, electricPotential.scale.coefficient)
                )
            ),
            symbol: electricCharge.symbol + "/" + electricPotential.symbol
        )
    }
}

// MARK: - CanonicallyEquatable

extension ElectricalCapacitance: CanonicallyEquatable {}

// MARK: - Codable

extension ElectricalCapacitance: Codable {}

// MARK: - Comparable

extension ElectricalCapacitance: Comparable {}

// MARK: - ComposableUnit

extension ElectricalCapacitance: ComposableUnit {}

// MARK: - CustomDebugStringConvertible

extension ElectricalCapacitance: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension ElectricalCapacitance: CustomStringConvertible {}

// MARK: - DefinedUnit

extension ElectricalCapacitance: DefinedUnit {
    public static let base: Self = .farad
}

// MARK: - Equatable

extension ElectricalCapacitance: Equatable {}

// MARK: - Hashable

extension ElectricalCapacitance: Hashable {}

// MARK: - Sendable

extension ElectricalCapacitance: Sendable {}
