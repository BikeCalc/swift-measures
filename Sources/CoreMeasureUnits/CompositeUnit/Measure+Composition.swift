// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import CoreMeasureTypes
import CoreNumericOperators
import NumericsExtended

// MARK: - CanonicallyEquatable

extension Measure
where UnitType: ComposableUnit {
    /// Returns a boolean value indicating whether this measure is canonically equal to the specified measure.
    ///
    /// The units must be compatible. For composable units, their physical dimensions must match. Both values are
    /// converted to their reference scale using their coefficients and constants, then compared exactly. Unit symbols
    /// are not compared.
    ///
    /// Conversion can introduce floating-point rounding. Equality is exact rather than approximate. NaT operands
    /// and nonfinite reference-scale values compare unequal, including when comparing a measure with itself.
    ///
    /// For example:
    ///
    /// ```swift
    /// let oneMeter: Measure<Length> = .init(1, .meter)
    /// let oneHundredCentimeters: Measure<CompositeUnit> = .init(100, CompositeUnit(Length.centimeter))
    ///
    /// print(oneMeter.isCanonicallyEqual(to: oneHundredCentimeters))
    /// // Prints "true"
    /// ```
    ///
    /// - Parameter other: The measure to compare with this measure.
    /// - Returns: `true` if the units are compatible and the converted values are exactly equal, and `false` otherwise.
    public func isCanonicallyEqual<Other>(to other: Measure<Other>) -> Bool
    where Other: ComposableUnit {
        guard self.isNaT == false, other.isNaT == false, self.unit.isCompatible(with: other.unit) == true else {
            return false
        }

        let lhsValue: Self.Value = self.value * self.unit.coefficient + self.unit.constant
        let rhsValue: Self.Value = other.value * other.unit.coefficient + other.unit.constant
        return lhsValue.isFinite == true && rhsValue.isFinite == true && lhsValue == rhsValue
    }
}

// MARK: - Convertible

extension Measure
where UnitType: ComposableUnit {
    /// Returns this measure converted to the specified unit.
    ///
    /// Conversion applies both units' coefficients and constants without simplifying or normalizing the destination
    /// unit. Values outside the unit's valid range are not rejected. NaT inputs, invalid destination conversion
    /// parameters, incompatible dimensions, and nonfinite conversion results return NaT of the destination unit type.
    ///
    /// Compatible composable units have matching physical dimensions. A NaT result uses the unit type's NaT
    /// representation rather than retaining the requested destination unit.
    ///
    /// For example:
    ///
    /// ```swift
    /// let distance: Measure<CompositeUnit> = .init(1, CompositeUnit(Length.meter))
    ///
    /// print(distance.converted(to: Length.centimeter))
    /// // Prints "100.0 cm"
    /// ```
    ///
    /// - Parameter unit: The unit to convert to.
    /// - Returns: A measure expressed in the destination unit, or NaT when conversion cannot produce a finite result.
    public func converted<Destination>(to unit: Destination) -> Measure<Destination>
    where Destination: ComposableUnit {
        guard self.isNaT == false,
            unit.coefficient.isFinite == true,
            unit.coefficient > 0,
            unit.constant.isFinite == true,
            self.unit.isCompatible(with: unit) == true
        else {
            return .nat
        }

        // Identical scales and offsets cancel; preserve the value without conversion rounding.
        if self.unit.coefficient == unit.coefficient, self.unit.constant == unit.constant {
            return .init(self.value, unit)
        }

        let referenceValue: Self.Value = self.value * self.unit.coefficient + self.unit.constant
        let value: Self.Value = (referenceValue - unit.constant) / unit.coefficient

        guard value.isFinite == true else {
            return .nat
        }

        return .init(value, unit)
    }

    /// Returns this measure expressed in its coherent SI unit, applying its scale and offset.
    ///
    /// NaT inputs and nonfinite reference values return NaT before constructing the coherent unit.
    ///
    /// - Returns: A measure in its coherent SI unit, or NaT if the source is NaT or the reference value is nonfinite.
    private func convertedToCoherentUnit() -> Measure<CompositeUnit> {
        guard self.isNaT == false else {
            return .nat
        }

        let value: Self.Value = self.value * self.unit.coefficient + self.unit.constant

        guard value.isFinite == true else {
            return .nat
        }

        let unit: CompositeUnit = .init(dimension: self.unit.dimension)
        return .init(value, unit)
    }
}

// MARK: - Divisible

extension Measure
where UnitType: ComposableUnit {
    /// Returns the quotient of two measures in a composite coherent SI unit.
    ///
    /// Each value is converted to its coherent SI unit before division, applying its coefficient and constant.
    /// Constants apply to absolute values, rather than differences. Valid ranges are not enforced. NaT operands,
    /// nonfinite coherent conversions, and nonfinite quotients return NaT, including division by zero.
    ///
    /// - Parameters:
    ///   - lhs: The numerator measure.
    ///   - rhs: The denominator measure.
    /// - Returns: The quotient with the numerator dimension divided by the denominator dimension, or NaT.
    public static func / <Other>(
        _ lhs: Self,
        _ rhs: Measure<Other>
    ) -> Measure<CompositeUnit>
    where Other: ComposableUnit {
        let left: Measure<CompositeUnit> = lhs.convertedToCoherentUnit()
        let right: Measure<CompositeUnit> = rhs.convertedToCoherentUnit()

        guard left.isNaT == false, right.isNaT == false else {
            return .nat
        }

        let value: Self.Value = left.value / right.value

        guard value.isFinite == true else {
            return .nat
        }

        return .init(value, (left.unit / right.unit))
    }

    /// Returns the quotient of this measure and another measure in coherent SI units.
    ///
    /// - Parameter divisor: The measure to divide by, applying its scale and constant first.
    /// - Returns: The quotient with a composite unit.
    /// - Throws: No errors in the current implementation; invalid conversions and nonfinite results produce NaT.
    public func dividing<Other>(by divisor: Measure<Other>) throws -> Measure<CompositeUnit>
    where Other: ComposableUnit {
        return self / divisor
    }
}

extension Measure
where UnitType == CompositeUnit {
    /// Stores the composite coherent SI quotient of the two measures in the left-hand-side variable.
    ///
    /// Applies the same conversions and NaT propagation as measure division. The stored dimension may change.
    ///
    /// - Parameters:
    ///   - lhs: The composite measure to replace.
    ///   - rhs: The measure used as the divisor.
    public static func /= <Other>(
        _ lhs: inout Self,
        _ rhs: Measure<Other>
    ) where Other: ComposableUnit {
        lhs = lhs / rhs
    }

    /// Replaces this measure with its composite coherent SI quotient with another measure.
    ///
    /// The stored dimension may change. Constants are applied to absolute values before division.
    ///
    /// - Parameter divisor: The measure used as the divisor.
    /// - Throws: No errors in the current implementation; invalid conversions and nonfinite results produce NaT.
    public mutating func divide<Other>(by divisor: Measure<Other>) throws
    where Other: ComposableUnit {
        self = try self.dividing(by: divisor)
    }
}

// MARK: - Invertible

extension Measure: Invertible
where UnitType: ComposableUnit {
    public typealias Reciprocal = Measure<CompositeUnit>

    /// Returns the reciprocal in coherent SI units with inverted dimensions.
    ///
    /// The coefficient and constant are applied before inversion. NaT, zero coherent values, nonfinite conversions,
    /// and nonnormal reciprocals (including subnormal results) return `nil`. A dimension exponent that cannot be negated
    /// also returns `nil`.
    /// Valid ranges are not enforced.
    ///
    /// For example:
    ///
    /// ```swift
    /// let distance: Measure<Length> = .init(200, .centimeter)
    ///
    /// print(distance.reciprocal?.description ?? "nil")
    /// // Prints "0.5 m⁻¹"
    /// ```
    public var reciprocal: Self.Reciprocal? {
        guard self.isNaT == false else {
            return nil
        }

        let value: Self.Value = self.value * self.unit.coefficient + self.unit.constant

        guard value.isFinite == true, value != 0 else {
            return nil
        }

        let result: Self.Value = 1 / value

        guard result.isNormal == true else {
            return nil
        }

        let dimension: Dimension = self.unit.dimension

        guard dimension.exponents.contains(Int.min) == false else {
            return nil
        }

        let unit: CompositeUnit = .init(dimension: dimension ** -1)
        return .init(result, unit)
    }

    /// A boolean value indicating whether a normal coherent reciprocal with inverted dimensions can be represented.
    ///
    /// Offsets apply before inversion, so zero Celsius is invertible while zero Kelvin is not.
    public var isInvertible: Bool {
        return self.reciprocal != nil
    }
}

// MARK: - Multipliable

extension Measure
where UnitType: ComposableUnit {
    /// Returns the product of two measures in a composite coherent SI unit.
    ///
    /// Each value is converted to its coherent SI unit before multiplication. Constants therefore apply to absolute
    /// values, rather than differences. NaT operands, nonfinite coherent conversions, and nonfinite products return
    /// NaT. Valid ranges are not enforced.
    ///
    /// For example:
    ///
    /// ```swift
    /// let area: Measure<CompositeUnit> = Measure<Length>(2, .meter) * Measure<Length>(3, .meter)
    ///
    /// print(area.converted(to: Area.squareMeter))
    /// // Prints "6.0 m²"
    /// ```
    ///
    /// - Parameters:
    ///   - lhs: The first measure.
    ///   - rhs: The second measure.
    /// - Returns: The product with the combined physical dimension, or NaT.
    public static func * <Other>(
        _ lhs: Self,
        _ rhs: Measure<Other>
    ) -> Measure<CompositeUnit>
    where Other: ComposableUnit {
        let left: Measure<CompositeUnit> = lhs.convertedToCoherentUnit()
        let right: Measure<CompositeUnit> = rhs.convertedToCoherentUnit()

        guard left.isNaT == false, right.isNaT == false else {
            return .nat
        }

        let value: Self.Value = left.value * right.value

        guard value.isFinite == true else {
            return .nat
        }

        return .init(value, (left.unit * right.unit))
    }

    /// Returns the product of this measure and another measure in coherent SI units.
    ///
    /// - Parameter multiplier: The measure to multiply by, applying its scale and constant first.
    /// - Returns: The product with a composite unit.
    /// - Throws: No errors in the current implementation; invalid conversions and nonfinite results produce NaT.
    public func multiplying<Other>(by multiplier: Measure<Other>) throws -> Measure<CompositeUnit>
    where Other: ComposableUnit {
        return self * multiplier
    }
}

extension Measure
where UnitType == CompositeUnit {
    /// Stores the composite coherent SI product of the two measures in the left-hand-side variable.
    ///
    /// Applies the same conversions and NaT propagation as measure multiplication. The stored dimension may change.
    ///
    /// - Parameters:
    ///   - lhs: The composite measure to replace.
    ///   - rhs: The measure used as the multiplier.
    public static func *= <Other>(
        _ lhs: inout Self,
        _ rhs: Measure<Other>
    ) where Other: ComposableUnit {
        lhs = lhs * rhs
    }

    /// Replaces this measure with its composite coherent SI product with another measure.
    ///
    /// The stored dimension may change. Constants are applied to absolute values before multiplication.
    ///
    /// - Parameter multiplier: The measure used as the multiplier.
    /// - Throws: No errors in the current implementation; invalid conversions and nonfinite results produce NaT.
    public mutating func multiply<Other>(by multiplier: Measure<Other>) throws
    where Other: ComposableUnit {
        self = try self.multiplying(by: multiplier)
    }
}

// MARK: - Raisable

extension Measure: Raisable
where UnitType: ComposableUnit & Equatable {
    public typealias Exponent = Int

    public typealias Power = Measure<CompositeUnit>

    /// Returns a boolean value indicating whether this measure is an integer power of a possibly different measure
    /// type.
    ///
    /// Dimensions determine the integer exponent whenever the base has a physical dimension. Both values are converted
    /// to coherent SI values, including offsets, and compared exactly. When both dimensions are dimensionless, the
    /// numeric `isPower(of:)` implementation determines the result.
    ///
    /// Invalid conversions, nonfinite coherent values, and zero bases with negative exponents return `false`. Physical
    /// valid ranges are not enforced. Evaluating a composite dimension uses ordinary integer arithmetic.
    ///
    /// For example:
    ///
    /// ```swift
    /// let area: Measure<Area> = .init(4, .squareMeter)
    /// let length: Measure<Length> = .init(2, .meter)
    ///
    /// print(area.isPower(of: length))
    /// // Prints "true"
    /// ```
    ///
    /// - Parameter other: The base measure, whose unit may have a different concrete type or dimension.
    /// - Returns: `true` if an integer power of the base represents this quantity; otherwise, `false`.
    public func isPower<Other>(of other: Measure<Other>) -> Bool
    where Other: ComposableUnit {
        guard self.isNaT == false, other.isNaT == false else {
            return false
        }

        let value: Self.Value = self.value * self.unit.coefficient + self.unit.constant
        let base: Self.Value = other.value * other.unit.coefficient + other.unit.constant

        guard value.isFinite == true, base.isFinite == true else {
            return false
        }

        var exponent: Self.Exponent?

        for (valueExponent, baseExponent) in zip(self.unit.dimension.exponents, other.unit.dimension.exponents) {
            if baseExponent == 0 {
                guard valueExponent == 0 else {
                    return false
                }
            } else {
                // Int.min divided by -1 has no representable integer result.
                guard valueExponent != Self.Exponent.min || baseExponent != -1 else {
                    return false
                }

                guard valueExponent % baseExponent == 0 else {
                    return false
                }

                let candidate: Self.Exponent = valueExponent / baseExponent

                if let exponent {
                    guard exponent == candidate else {
                        return false
                    }
                } else {
                    exponent = candidate
                }
            }
        }

        guard let exponent else {
            return value.isPower(of: base)
        }

        guard base != 0 || exponent >= 0 else {
            return false
        }

        let power: Self.Value = base ** exponent
        return power.isFinite == true && value == power
    }

    /// Returns this measure raised to an integer power in a composite coherent SI unit.
    ///
    /// The value is converted to its coherent SI unit before exponentiation, applying its coefficient and constant. The
    /// constant applies to an absolute value, rather than a difference. Valid ranges are not enforced. NaT operands,
    /// nonfinite coherent conversions, and nonfinite powers return NaT. An exponent of zero returns a dimensionless
    /// measure with value one only if the coherent conversion succeeds; NaT raised to zero remains NaT.
    ///
    /// - Parameters:
    ///   - lhs: The measure to raise to a power.
    ///   - rhs: The integer exponent.
    /// - Returns: The power with each physical dimension exponent multiplied by the specified exponent, or NaT.
    public static func ** (
        _ lhs: Self,
        _ rhs: Self.Exponent
    ) -> Self.Power {
        let coherent: Measure<CompositeUnit> = lhs.convertedToCoherentUnit()

        guard coherent.isNaT == false else {
            return .nat
        }

        let value: Self.Value = coherent.value ** rhs

        guard value.isFinite == true else {
            return .nat
        }

        return .init(value, (coherent.unit ** rhs))
    }

    /// Returns this measure raised to the specified integer exponent in coherent SI units.
    ///
    /// - Parameter exponent: The integer exponent.
    /// - Returns: The power with a composite unit.
    /// - Throws: No errors in the current implementation; invalid conversions and nonfinite results produce NaT.
    public func raising(to exponent: Self.Exponent) throws -> Self.Power {
        return self ** exponent
    }
}
