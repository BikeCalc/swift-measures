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

/// A unit of measure for illuminance.
@CaseIterableUnits
@MetricUnits(name: "lux", symbol: "lx")
public struct Illuminance {
    public let scale: Scale

    public let symbol: String

    public let dimension: Dimension = .init(
        length: -2,
        luminousIntensity: 1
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

    /// Creates a unit of illuminance from the specified units.
    ///
    /// The coefficient and symbol are formed by dividing the luminous flux unit by the area unit.
    ///
    /// - Parameters:
    ///   - luminousFlux: The luminous flux unit.
    ///   - area: The area unit.
    internal init(
        luminousFlux: LuminousFlux,
        area: Area
    ) {
        self.init(
            scale: Scale(
                coefficient: Product(luminousFlux.scale.coefficient, Quotient(1, area.scale.coefficient))
            ),
            symbol: luminousFlux.symbol + "/" + area.symbol
        )
    }

    // MARK: Composite Units

    /// The lumen per square meter unit of illuminance.
    public static let lumenPerSquareMeter: Self = .init(
        luminousFlux: .lumen,
        area: .squareMeter
    )
}

// MARK: - CanonicallyEquatable

extension Illuminance: CanonicallyEquatable {}

// MARK: - Codable

extension Illuminance: Codable {}

// MARK: - Comparable

extension Illuminance: Comparable {}

// MARK: - ComposableUnit

extension Illuminance: ComposableUnit {}

// MARK: - CustomDebugStringConvertible

extension Illuminance: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension Illuminance: CustomStringConvertible {}

// MARK: - DefinedUnit

extension Illuminance: DefinedUnit {
    public static let base: Self = .lux
}

// MARK: - Equatable

extension Illuminance: Equatable {}

// MARK: - Hashable

extension Illuminance: Hashable {}

// MARK: - Sendable

extension Illuminance: Sendable {}
