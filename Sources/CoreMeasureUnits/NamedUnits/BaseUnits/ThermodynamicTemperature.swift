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
    public let coefficient: Self.Value

    public let constant: Self.Value

    public let symbol: String

    public init(
        coefficient: Self.Value,
        constant: Self.Value = 0,
        symbol: String
    ) {
        self.coefficient = coefficient
        self.constant = constant
        self.symbol = symbol
    }

    public let dimension: Dimension = .init(thermodynamicTemperature: 1)

    public let validRange: ClosedRange<Self.Value> = .zero ... .infinity

    // MARK: Customary and Imperial Units

    /// The Fahrenheit unit of thermodynamic temperature.
    public static let fahrenheit: Self = .init(
        coefficient: 5 / 9,
        constant: 459.67 * 5 / 9,
        symbol: "°F"
    )

    // MARK: Other Metric Units

    /// The celsius unit of thermodynamic temperature.
    public static let celsius: Self = .init(
        coefficient: 1,
        constant: 273.15,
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
