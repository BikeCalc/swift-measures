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

/// A unit of measure for equivalent dose.
@CaseIterableUnits
@MetricUnits(name: "sievert", symbol: "Sv")
public struct EquivalentDose {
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

    public let dimension: Dimension = .init(
        length: 2,
        time: -2
    )
}

// MARK: - CanonicallyEquatable

extension EquivalentDose: CanonicallyEquatable {}

// MARK: - Codable

extension EquivalentDose: Codable {}

// MARK: - Comparable

extension EquivalentDose: Comparable {}

// MARK: - ComposableUnit

extension EquivalentDose: ComposableUnit {}

// MARK: - CustomDebugStringConvertible

extension EquivalentDose: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension EquivalentDose: CustomStringConvertible {}

// MARK: - DefinedUnit

extension EquivalentDose: DefinedUnit {
    public static let base: Self = .sievert
}

// MARK: - Equatable

extension EquivalentDose: Equatable {}

// MARK: - Hashable

extension EquivalentDose: Hashable {}

// MARK: - Sendable

extension EquivalentDose: Sendable {}
