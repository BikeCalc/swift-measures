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

/// A unit of measure for thermodynamic temperature.
@CaseIterableUnits
@MetricUnits(name: "kelvin", symbol: "K")
public struct ThermodynamicTemperature {
    public let scale: Scale

    public let symbol: String

    public let dimension: Dimension = .init(thermodynamicTemperature: 1)

    public let validRange: ClosedRange<Self.Value> = .zero ... .infinity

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

    // MARK: Customary and Imperial Units

    /// The Fahrenheit unit of thermodynamic temperature.
    public static let fahrenheit: Self = .init(
        scale: Scale(
            coefficient: Quotient(5, 9),
            constant: Quotient(Product(Quotient(45_967, 100), 5), 9)
        ),
        symbol: "°F"
    )

    // MARK: Other Metric Units

    /// The celsius unit of thermodynamic temperature.
    public static let celsius: Self = .init(
        scale: Scale(
            constant: Quotient(27_315, 100)
        ),
        symbol: "°C"
    )
}

// MARK: - CanonicallyEquatable

extension ThermodynamicTemperature: CanonicallyEquatable {}

// MARK: - Codable

extension ThermodynamicTemperature: Codable {}

// MARK: - Comparable

extension ThermodynamicTemperature: Comparable {}

// MARK: - ComposableUnit

extension ThermodynamicTemperature: ComposableUnit {}

// MARK: - CustomDebugStringConvertible

extension ThermodynamicTemperature: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension ThermodynamicTemperature: CustomStringConvertible {}

// MARK: - DefinedUnit

extension ThermodynamicTemperature: DefinedUnit {
    public static let base: Self = .kelvin
}

// MARK: - Equatable

extension ThermodynamicTemperature: Equatable {}

// MARK: - Hashable

extension ThermodynamicTemperature: Hashable {}

// MARK: - Sendable

extension ThermodynamicTemperature: Sendable {}
