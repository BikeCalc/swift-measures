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

/// A unit of measure for catalytic activity.
@CaseIterableUnits
@MetricUnits(name: "katal", symbol: "kat")
public struct CatalyticActivity {
    public let scale: Scale

    public let symbol: String

    public let dimension: Dimension = .init(
        time: -1,
        substanceAmount: 1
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

    /// Creates a unit of catalytic activity from the specified units.
    ///
    /// The coefficient and symbol are formed by dividing the substance amount unit by the time unit.
    ///
    /// - Parameters:
    ///   - substanceAmount: The substance amount unit.
    ///   - time: The time unit.
    internal init(
        substanceAmount: SubstanceAmount,
        time: Time
    ) {
        self.init(
            scale: Scale(
                coefficient: Product(substanceAmount.scale.coefficient, Quotient(1, time.scale.coefficient))
            ),
            symbol: substanceAmount.symbol + "/" + time.symbol
        )
    }

    // MARK: Composite Units

    /// The mole per second unit of catalytic activity.
    public static let molePerSecond: Self = .init(
        substanceAmount: .mole,
        time: .second
    )
}

// MARK: - CanonicallyEquatable

extension CatalyticActivity: CanonicallyEquatable {}

// MARK: - Codable

extension CatalyticActivity: Codable {}

// MARK: - Comparable

extension CatalyticActivity: Comparable {}

// MARK: - ComposableUnit

extension CatalyticActivity: ComposableUnit {}

// MARK: - CustomDebugStringConvertible

extension CatalyticActivity: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension CatalyticActivity: CustomStringConvertible {}

// MARK: - DefinedUnit

extension CatalyticActivity: DefinedUnit {
    public static let base: Self = .katal
}

// MARK: - Equatable

extension CatalyticActivity: Equatable {}

// MARK: - Hashable

extension CatalyticActivity: Hashable {}

// MARK: - Sendable

extension CatalyticActivity: Sendable {}
