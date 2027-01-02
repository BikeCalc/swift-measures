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

/// A unit of measure for electric conductance.
@CaseIterableUnits
@MetricUnits(name: "siemens", symbol: "S")
public struct ElectricConductance {
    public let scale: Scale

    public let symbol: String

    public let dimension: Dimension = .init(
        length: -2,
        mass: -1,
        time: 3,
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

    /// Creates a unit of electric conductance from the specified units.
    ///
    /// The coefficient and symbol are formed by dividing the electric current unit by the electric potential unit.
    ///
    /// - Parameters:
    ///   - electricCurrent: The electric current unit.
    ///   - electricPotential: The electric potential unit.
    internal init(
        electricCurrent: ElectricCurrent,
        electricPotential: ElectricPotential
    ) {
        self.init(
            scale: Scale(
                coefficient: Product(
                    electricCurrent.scale.coefficient,
                    Quotient(1, electricPotential.scale.coefficient)
                )
            ),
            symbol: electricCurrent.symbol + "/" + electricPotential.symbol
        )
    }
}

// MARK: - CanonicallyEquatable

extension ElectricConductance: CanonicallyEquatable {}

// MARK: - Codable

extension ElectricConductance: Codable {}

// MARK: - Comparable

extension ElectricConductance: Comparable {}

// MARK: - ComposableUnit

extension ElectricConductance: ComposableUnit {}

// MARK: - CustomDebugStringConvertible

extension ElectricConductance: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension ElectricConductance: CustomStringConvertible {}

// MARK: - DefinedUnit

extension ElectricConductance: DefinedUnit {
    public static let base: Self = .siemens
}

// MARK: - Equatable

extension ElectricConductance: Equatable {}

// MARK: - Hashable

extension ElectricConductance: Hashable {}

// MARK: - Sendable

extension ElectricConductance: Sendable {}
