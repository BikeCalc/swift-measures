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

/// A unit for measuring digital information.
@CaseIterableUnits
@MetricUnits(name: "byte", symbol: "B", coefficient: 8)
@BinaryUnits(name: "byte", symbol: "B", coefficient: 8)
@MetricUnits(name: "bit", symbol: "b")
@BinaryUnits(name: "bit", symbol: "b")
public struct Memory {
    public let scale: Scale

    public let symbol: String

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
}

// MARK: - CanonicallyEquatable

extension Memory: CanonicallyEquatable {}

// MARK: - Codable

extension Memory: Codable {}

// MARK: - Comparable

extension Memory: Comparable {}

// MARK: - CustomDebugStringConvertible

extension Memory: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension Memory: CustomStringConvertible {}

// MARK: - DefinedUnit

extension Memory: DefinedUnit {
    public static let base: Self = .bit
}

// MARK: - Equatable

extension Memory: Equatable {}

// MARK: - Hashable

extension Memory: Hashable {}

// MARK: - Sendable

extension Memory: Sendable {}
