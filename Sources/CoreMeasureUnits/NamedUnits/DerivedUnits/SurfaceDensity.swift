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

/// A unit of measure for surface density.
@CaseIterableUnits
public struct SurfaceDensity {
    public let scale: Scale

    public let symbol: String

    public let dimension: Dimension = .init(
        length: -2,
        mass: 1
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

    /// Creates a unit of surface density from the specified units.
    ///
    /// The coefficient and symbol are formed by dividing the mass unit by the area unit.
    ///
    /// - Parameters:
    ///   - mass: The mass unit.
    ///   - area: The area unit.
    internal init(
        mass: Mass,
        area: Area
    ) {
        self.init(
            scale: Scale(
                coefficient: Product(mass.scale.coefficient, Quotient(1, area.scale.coefficient))
            ),
            symbol: mass.symbol + "/" + area.symbol
        )
    }

    // MARK: Composite Units

    /// The pounds per square foot unit of surface density.
    public static let poundsPerSquareFoot: Self = .init(
        mass: .pound,
        area: .squareFoot
    )

    /// The kilograms per square meter unit of surface density.
    public static let kilogramsPerSquareMeter: Self = .init(
        mass: .kilogram,
        area: .squareMeter
    )

    /// The grams per square meter unit of surface density.
    public static let gramsPerSquareMeter: Self = .init(
        mass: .gram,
        area: .squareMeter
    )
}

// MARK: - CanonicallyEquatable

extension SurfaceDensity: CanonicallyEquatable {}

// MARK: - Codable

extension SurfaceDensity: Codable {}

// MARK: - Comparable

extension SurfaceDensity: Comparable {}

// MARK: - ComposableUnit

extension SurfaceDensity: ComposableUnit {}

// MARK: - CustomDebugStringConvertible

extension SurfaceDensity: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension SurfaceDensity: CustomStringConvertible {}

// MARK: - DefinedUnit

extension SurfaceDensity: DefinedUnit {
    public static let base: Self = .kilogramsPerSquareMeter
}

// MARK: - Equatable

extension SurfaceDensity: Equatable {}

// MARK: - Hashable

extension SurfaceDensity: Hashable {}

// MARK: - Sendable

extension SurfaceDensity: Sendable {}
