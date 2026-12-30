// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import NumericsExtended

/// A unit with an affine conversion to its reference scale.
///
/// The scale maps readings to reference values. Conversion applies the inverse destination scale to the
/// reference value. The valid range is expressed on the reference scale.
///
/// Explicit initialization preserves the supplied conversion parameters and symbol, including nonfinite values.
/// This allows measures to represent NaT without requiring units to implement a separate sentinel. A usable
/// conversion requires a finite positive coefficient and a finite constant.
///
/// The default compatibility implementation accepts every instance of the same unit type. Types with dimensions that
/// vary between instances must provide a compatibility check; `ComposableUnit` compares their dimensions.
public protocol Unit {
    /// The numeric type used for conversion coefficients, constants, and valid ranges.
    typealias Value = Double

    /// Creates a unit with the specified transformation and symbol.
    ///
    /// Implementations must preserve the supplied scale and symbol, including nonfinite parameters for NaT.
    ///
    /// - Parameters:
    ///   - scale: The transformation that converts values to the reference unit.
    ///   - symbol: The display symbol for the unit.
    init(
        scale: Scale,
        symbol: String
    )

    /// The transformation to the reference unit.
    var scale: Scale { get }

    /// The display symbol for this unit.
    var symbol: String { get }

    /// The valid value range on the reference scale.
    var validRange: ClosedRange<Self.Value> { get }

    /// Returns a boolean value indicating whether values can be converted between these units.
    ///
    /// - Parameter other: The unit to check for conversion compatibility with this unit.
    /// - Returns: A boolean value indicating whether values can be converted between this unit and the other unit.
    func isCompatible(with other: Self) -> Bool
}

extension Unit {
    /// The keys used to encode and decode a unit.
    package typealias CodingKeys = UnitCodingKeys

    /// The multiplicative factor of the scale, which must be finite and positive for valid conversions.
    ///
    /// - Note: This property evaluates `scale.coefficient` as `Double`.
    @available(*, deprecated, message: "Use scale.coefficient.evaluated(as: Double.self) instead.")
    public var coefficient: Self.Value {
        return self.scale.coefficient.evaluated(as: Self.Value.self)
    }

    /// The additive offset of the scale, which must be finite for valid conversions.
    ///
    /// - Note: This property evaluates `scale.constant` as `Double`.
    @available(*, deprecated, message: "Use scale.constant.evaluated(as: Double.self) instead.")
    public var constant: Self.Value {
        return self.scale.constant.evaluated(as: Self.Value.self)
    }

    /// A boolean value indicating whether this unit has a usable affine mapping.
    package var hasValidScale: Bool {
        return self.scale.monotonicity(as: Self.Value.self) == .strictlyIncreasing
    }

    public var validRange: ClosedRange<Self.Value> {
        return .negativeInfinity ... .infinity
    }

    public func isCompatible(with other: Self) -> Bool {
        return true
    }
}

extension Unit
where Self: CanonicallyEquatable {
    public func isCanonicallyEqual(to other: Self) -> Bool {
        return self.isCompatible(with: other) == true
            && self.scale.isCanonicallyEqual(to: other.scale, as: Self.Value.self)
    }
}

extension Unit
where Self: Comparable {
    public static func < (
        _ lhs: Self,
        _ rhs: Self
    ) -> Bool {
        return lhs.scale.applied(at: 1.0) < rhs.scale.applied(at: 1.0)
    }
}

extension Unit
where Self: CustomStringConvertible {
    public var description: String {
        return self.symbol
    }
}
