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

/// A unit of measure for frequency.
@CaseIterableUnits
@MetricUnits(name: "hertz", symbol: "Hz")
public struct Frequency {
    public let scale: Scale

    public let symbol: String

    public let dimension: Dimension = .init(time: -1)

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

    /// Creates a unit of frequency expressed in cycles per the specified time unit.
    ///
    /// - Parameter time: The time unit used as the denominator.
    internal init(per time: Time) {
        self.init(
            scale: Scale(
                coefficient: Quotient(1, time.scale.coefficient)
            ),
            symbol: "1/" + time.symbol
        )
    }
}

// MARK: - CanonicallyEquatable

extension Frequency: CanonicallyEquatable {}

// MARK: - Codable

extension Frequency: Codable {}

// MARK: - Comparable

extension Frequency: Comparable {}

// MARK: - ComposableUnit

extension Frequency: ComposableUnit {}

// MARK: - CustomDebugStringConvertible

extension Frequency: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension Frequency: CustomStringConvertible {}

// MARK: - DefinedUnit

extension Frequency: DefinedUnit {
    public static let base: Self = .hertz
}

// MARK: - Equatable

extension Frequency: Equatable {}

// MARK: - Hashable

extension Frequency: Hashable {}

// MARK: - Sendable

extension Frequency: Sendable {}
