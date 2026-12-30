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

/// A unit of measure for acceleration.
@CaseIterableUnits
public struct Acceleration {
    public let scale: Scale

    public let symbol: String

    public let dimension: Dimension = .init(
        length: 1,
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

    /// Creates a unit of acceleration from the specified units.
    ///
    /// The coefficient and symbol are formed by dividing the speed unit by the time unit.
    ///
    /// - Parameters:
    ///   - speed: The speed unit.
    ///   - time: The time unit.
    internal init(
        speed: Speed,
        time: Time
    ) {
        self.init(
            scale: Scale(
                coefficient: Product(speed.scale.coefficient, Quotient(1, time.scale.coefficient))
            ),
            symbol: speed.symbol + "/" + time.symbol
        )
    }

    /// Creates a unit of acceleration by dividing a length unit by the square of a time unit.
    ///
    /// - Parameters:
    ///   - length: The length unit.
    ///   - time: The time unit to square before dividing.
    internal init(
        length: Length,
        perSquare time: Time
    ) {
        self.init(
            scale: Scale(
                coefficient: Quotient(
                    length.scale.coefficient,
                    NumericsExtended.Power(time.scale.coefficient, 2)
                )
            ),
            symbol: length.symbol + "/" + time.symbol + "²"
        )
    }

    /// Returns a unit of force by multiplying the specified units.
    ///
    /// - Parameters:
    ///   - lhs: The acceleration unit.
    ///   - rhs: The mass unit.
    /// - Returns: A unit of force.
    public static func * (
        lhs: Self,
        rhs: Mass
    ) -> Force {
        return .init(
            mass: rhs,
            acceleration: lhs
        )
    }

    // MARK: Composite Units

    /// The meter per square second unit of acceleration.
    public static let meterPerSquareSecond: Self = .init(
        length: .meter,
        perSquare: .second
    )

    /// The foot per square second unit of acceleration.
    public static let footPerSquareSecond: Self = .init(
        length: .foot,
        perSquare: .second
    )
}

// MARK: - CanonicallyEquatable

extension Acceleration: CanonicallyEquatable {}

// MARK: - Codable

extension Acceleration: Codable {}

// MARK: - Comparable

extension Acceleration: Comparable {}

// MARK: - ComposableUnit

extension Acceleration: ComposableUnit {}

// MARK: - CustomDebugStringConvertible

extension Acceleration: CustomDebugStringConvertible {}

// MARK: - CustomStringConvertible

extension Acceleration: CustomStringConvertible {}

// MARK: - DefinedUnit

extension Acceleration: DefinedUnit {
    public static let base: Self = .meterPerSquareSecond
}

// MARK: - Equatable

extension Acceleration: Equatable {}

// MARK: - Hashable

extension Acceleration: Hashable {}

// MARK: - Sendable

extension Acceleration: Sendable {}
