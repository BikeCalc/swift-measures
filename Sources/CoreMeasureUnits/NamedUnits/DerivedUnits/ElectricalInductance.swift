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

/// A unit of measure for electrical inductance.
@CaseIterableUnits
@MetricUnits(name: "henry", symbol: "H")
public struct ElectricalInductance {
    public let scale: Scale

    public let symbol: String

    public let dimension: Dimension = .init(
        length: 2,
        mass: 1,
        time: -2,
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

    /// Creates a unit of electrical inductance from the specified units.
    ///
    /// The coefficient and symbol are formed by dividing the magnetic flux unit by the electric current unit.
    ///
    /// - Parameters:
    ///   - magneticFlux: The magnetic flux unit.
    ///   - electricCurrent: The electric current unit.
    internal init(
        magneticFlux: MagneticFlux,
        electricCurrent: ElectricCurrent
    ) {
        self.init(
            scale: Scale(
                coefficient: Product(
                    magneticFlux.scale.coefficient,
                    Quotient(1, electricCurrent.scale.coefficient)
                )
            ),
            symbol: magneticFlux.symbol + "/" + electricCurrent.symbol
        )
    }

    // MARK: Composite Units

    /// The weber per ampere unit of electrical inductance.
    public static let weberPerAmpere: Self = .init(
        magneticFlux: .weber,
        electricCurrent: .ampere
    )
}

// MARK: - CanonicallyEquatable

extension ElectricalInductance: CanonicallyEquatable {}

// MARK: - Codable

extension ElectricalInductance: Codable {}

// MARK: - Comparable

extension ElectricalInductance: Comparable {}

// MARK: - ComposableUnit

extension ElectricalInductance: ComposableUnit {}

// MARK: - CustomDebugStringConvertible

extension ElectricalInductance: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension ElectricalInductance: CustomStringConvertible {}

// MARK: - DefinedUnit

extension ElectricalInductance: DefinedUnit {
    public static let base: Self = .henry
}

// MARK: - Equatable

extension ElectricalInductance: Equatable {}

// MARK: - Hashable

extension ElectricalInductance: Hashable {}

// MARK: - Sendable

extension ElectricalInductance: Sendable {}
