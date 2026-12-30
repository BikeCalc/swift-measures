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

/// A unit of measure for electrical resistance.
@CaseIterableUnits
@MetricUnits(name: "ohm", symbol: "Ω")
public struct ElectricalResistance {
    public let scale: Scale

    public let symbol: String

    public let dimension: Dimension = .init(
        length: 2,
        mass: 1,
        time: -3,
        electricCurrent: -2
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

    /// Creates a unit of electrical resistance from the specified units.
    ///
    /// The coefficient and symbol are formed by dividing the electric potential unit by the electric current unit.
    ///
    /// - Parameters:
    ///   - electricPotential: The electric potential unit.
    ///   - electricCurrent: The electric current unit.
    internal init(
        electricPotential: ElectricPotential,
        electricCurrent: ElectricCurrent
    ) {
        self.init(
            scale: Scale(
                coefficient: Product(
                    electricPotential.scale.coefficient,
                    Quotient(1, electricCurrent.scale.coefficient)
                )
            ),
            symbol: electricPotential.symbol + "/" + electricCurrent.symbol
        )
    }
}

// MARK: - CanonicallyEquatable

extension ElectricalResistance: CanonicallyEquatable {}

// MARK: - Codable

extension ElectricalResistance: Codable {}

// MARK: - Comparable

extension ElectricalResistance: Comparable {}

// MARK: - ComposableUnit

extension ElectricalResistance: ComposableUnit {}

// MARK: - CustomDebugStringConvertible

extension ElectricalResistance: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension ElectricalResistance: CustomStringConvertible {}

// MARK: - DefinedUnit

extension ElectricalResistance: DefinedUnit {
    public static let base: Self = .ohm
}

// MARK: - Equatable

extension ElectricalResistance: Equatable {}

// MARK: - Hashable

extension ElectricalResistance: Hashable {}

// MARK: - Sendable

extension ElectricalResistance: Sendable {}
