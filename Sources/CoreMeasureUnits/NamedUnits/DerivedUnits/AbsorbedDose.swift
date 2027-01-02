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

/// A unit of measure for absorbed dose.
@CaseIterableUnits
@MetricUnits(name: "gray", symbol: "Gy")
public struct AbsorbedDose {
    public let scale: Scale

    public let symbol: String

    public let dimension: Dimension = .init(
        length: 2,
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

    /// Creates a unit of absorbed dose from the specified units.
    ///
    /// The coefficient and symbol are formed by dividing the energy unit by the mass unit.
    ///
    /// - Parameters:
    ///   - energy: The energy unit.
    ///   - mass: The mass unit.
    internal init(
        energy: Energy,
        mass: Mass
    ) {
        self.init(
            scale: Scale(
                coefficient: Product(energy.scale.coefficient, Quotient(1, mass.scale.coefficient))
            ),
            symbol: energy.symbol + "/" + mass.symbol
        )
    }

    // MARK: Composite Units

    /// The joule per kilogram unit of absorbed dose.
    public static let joulePerKilogram: Self = .init(
        energy: .joule,
        mass: .kilogram
    )
}

// MARK: - CanonicallyEquatable

extension AbsorbedDose: CanonicallyEquatable {}

// MARK: - Codable

extension AbsorbedDose: Codable {}

// MARK: - Comparable

extension AbsorbedDose: Comparable {}

// MARK: - ComposableUnit

extension AbsorbedDose: ComposableUnit {}

// MARK: - CustomDebugStringConvertible

extension AbsorbedDose: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension AbsorbedDose: CustomStringConvertible {}

// MARK: - DefinedUnit

extension AbsorbedDose: DefinedUnit {
    public static let base: Self = .gray
}

// MARK: - Equatable

extension AbsorbedDose: Equatable {}

// MARK: - Hashable

extension AbsorbedDose: Hashable {}

// MARK: - Sendable

extension AbsorbedDose: Sendable {}
