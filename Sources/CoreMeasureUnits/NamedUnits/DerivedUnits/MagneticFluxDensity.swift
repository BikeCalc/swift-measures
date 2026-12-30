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

/// A unit of measure for magnetic flux density.
@CaseIterableUnits
@MetricUnits(name: "tesla", symbol: "T")
public struct MagneticFluxDensity {
    public let scale: Scale

    public let symbol: String

    public let dimension: Dimension = .init(
        mass: 1,
        time: -2,
        electricCurrent: -1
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

    /// Creates a unit of magnetic flux density from the specified units.
    ///
    /// The coefficient and symbol are formed by dividing the magnetic flux unit by the area unit.
    ///
    /// - Parameters:
    ///   - magneticFlux: The magnetic flux unit.
    ///   - area: The area unit.
    internal init(
        magneticFlux: MagneticFlux,
        area: Area
    ) {
        self.init(
            scale: Scale(
                coefficient: Product(magneticFlux.scale.coefficient, Quotient(1, area.scale.coefficient))
            ),
            symbol: magneticFlux.symbol + "/" + area.symbol
        )
    }

    // MARK: Composite Units

    /// The weber per square meter unit of magnetic flux density.
    public static let weberPerSquareMeter: Self = .init(
        magneticFlux: .weber,
        area: .squareMeter
    )
}

// MARK: - CanonicallyEquatable

extension MagneticFluxDensity: CanonicallyEquatable {}

// MARK: - Codable

extension MagneticFluxDensity: Codable {}

// MARK: - Comparable

extension MagneticFluxDensity: Comparable {}

// MARK: - ComposableUnit

extension MagneticFluxDensity: ComposableUnit {}

// MARK: - CustomDebugStringConvertible

extension MagneticFluxDensity: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension MagneticFluxDensity: CustomStringConvertible {}

// MARK: - DefinedUnit

extension MagneticFluxDensity: DefinedUnit {
    public static let base: Self = .tesla
}

// MARK: - Equatable

extension MagneticFluxDensity: Equatable {}

// MARK: - Hashable

extension MagneticFluxDensity: Hashable {}

// MARK: - Sendable

extension MagneticFluxDensity: Sendable {}
