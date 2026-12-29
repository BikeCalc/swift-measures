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
        time: -1,
        substanceAmount: 1
    )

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
            coefficient: substanceAmount.coefficient * (1 / time.coefficient),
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
