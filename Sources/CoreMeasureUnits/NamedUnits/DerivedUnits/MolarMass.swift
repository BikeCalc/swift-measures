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

/// A unit of measure for molar mass.
@CaseIterableUnits
public struct MolarMass {
    public let scale: Scale

    public let symbol: String

    public let dimension: Dimension = .init(
        mass: 1,
        substanceAmount: -1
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

    /// Creates a unit of molar mass from the specified units.
    ///
    /// The coefficient and symbol are formed by dividing the mass unit by the substance amount unit.
    ///
    /// - Parameters:
    ///   - mass: The mass unit.
    ///   - substanceAmount: The substance amount unit.
    internal init(
        mass: Mass,
        substanceAmount: SubstanceAmount
    ) {
        self.init(
            scale: Scale(
                coefficient: Product(mass.scale.coefficient, Quotient(1, substanceAmount.scale.coefficient))
            ),
            symbol: mass.symbol + "/" + substanceAmount.symbol
        )
    }

    // MARK: Composite Units

    /// The kilograms per mole unit of molar mass.
    public static let kilogramsPerMole: Self = .init(
        mass: .kilogram,
        substanceAmount: .mole
    )

    /// The grams per mole unit of molar mass.
    public static let gramsPerMole: Self = .init(
        mass: .gram,
        substanceAmount: .mole
    )
}

// MARK: - CanonicallyEquatable

extension MolarMass: CanonicallyEquatable {}

// MARK: - Codable

extension MolarMass: Codable {}

// MARK: - Comparable

extension MolarMass: Comparable {}

// MARK: - ComposableUnit

extension MolarMass: ComposableUnit {}

// MARK: - CustomDebugStringConvertible

extension MolarMass: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension MolarMass: CustomStringConvertible {}

// MARK: - DefinedUnit

extension MolarMass: DefinedUnit {
    public static let base: Self = .kilogramsPerMole
}

// MARK: - Equatable

extension MolarMass: Equatable {}

// MARK: - Hashable

extension MolarMass: Hashable {}

// MARK: - Sendable

extension MolarMass: Sendable {}
