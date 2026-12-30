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

/// A unit of measure for radioactivity.
@CaseIterableUnits
@MetricUnits(name: "becquerel", symbol: "Bq")
public struct Radioactivity {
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

    /// Creates a unit of radioactivity expressed in decays per the specified time unit.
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

extension Radioactivity: CanonicallyEquatable {}

// MARK: - Codable

extension Radioactivity: Codable {}

// MARK: - Comparable

extension Radioactivity: Comparable {}

// MARK: - ComposableUnit

extension Radioactivity: ComposableUnit {}

// MARK: - CustomDebugStringConvertible

extension Radioactivity: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension Radioactivity: CustomStringConvertible {}

// MARK: - DefinedUnit

extension Radioactivity: DefinedUnit {
    public static let base: Self = .becquerel
}

// MARK: - Equatable

extension Radioactivity: Equatable {}

// MARK: - Hashable

extension Radioactivity: Hashable {}

// MARK: - Sendable

extension Radioactivity: Sendable {}
