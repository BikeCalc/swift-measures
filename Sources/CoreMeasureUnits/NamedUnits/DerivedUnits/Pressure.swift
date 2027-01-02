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

/// A unit of measure for pressure.
@CaseIterableUnits
@MetricUnits(name: "pascal", symbol: "Pa")
public struct Pressure {
    public let scale: Scale

    public let symbol: String

    public let dimension: Dimension = .init(
        length: -1,
        mass: 1,
        time: -2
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

    /// Creates a unit of pressure from the specified units.
    ///
    /// The coefficient and symbol are formed by dividing the force unit by the area unit.
    ///
    /// - Parameters:
    ///   - force: The force unit.
    ///   - area: The area unit.
    internal init(
        force: Force,
        area: Area
    ) {
        self.init(
            scale: Scale(
                coefficient: Product(force.scale.coefficient, Quotient(1, area.scale.coefficient))
            ),
            symbol: force.symbol + "/" + area.symbol
        )
    }

    // MARK: Composite Units

    /// The pounds per square inch unit of pressure.
    public static let poundsPerSquareInch: Self = .init(
        scale: Scale(
            coefficient: Quotient(Force.poundForce.scale.coefficient, Area.squareInch.scale.coefficient)
        ),
        symbol: "psi"
    )

    /// The pounds per square foot unit of pressure.
    public static let poundsPerSquareFoot: Self = .init(
        force: .poundForce,
        area: .squareFoot
    )

    /// The newtons per square meter unit of pressure.
    public static let newtonsPerSquareMeter: Self = .init(
        force: .newton,
        area: .squareMeter
    )

    // MARK: Other Metric Units

    /// The bar unit of energy.
    public static let bar: Self = .init(
        scale: Scale(
            coefficient: NumericsExtended.Power(10, 5)
        ),
        symbol: "bar"
    )

    /// The millibar unit of energy.
    public static let millibar: Self = .init(
        scale: Scale(
            coefficient: NumericsExtended.Power(10, 2)
        ),
        symbol: "mbar"
    )

    // MARK: Other Units

    /// The atmosphere unit of energy.
    public static let atmosphere: Self = .init(
        scale: Scale(coefficient: 101_325),
        symbol: "atm"
    )

    /// The bar unit of energy.
    public static let torr: Self = .init(
        scale: Scale(
            coefficient: Quotient(Self.atmosphere.scale.coefficient, 760)
        ),
        symbol: "Torr"
    )

    /// The millitorr unit of energy.
    public static let millitorr: Self = .init(
        scale: Scale(
            coefficient: Product(Self.torr.scale.coefficient, Quotient(1, 1_000))
        ),
        symbol: "mTorr"
    )
}

// MARK: - CanonicallyEquatable

extension Pressure: CanonicallyEquatable {}

// MARK: - Codable

extension Pressure: Codable {}

// MARK: - Comparable

extension Pressure: Comparable {}

// MARK: - ComposableUnit

extension Pressure: ComposableUnit {}

// MARK: - CustomDebugStringConvertible

extension Pressure: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension Pressure: CustomStringConvertible {}

// MARK: - DefinedUnit

extension Pressure: DefinedUnit {
    public static let base: Self = .pascal
}

// MARK: - Equatable

extension Pressure: Equatable {}

// MARK: - Hashable

extension Pressure: Hashable {}

// MARK: - Sendable

extension Pressure: Sendable {}
