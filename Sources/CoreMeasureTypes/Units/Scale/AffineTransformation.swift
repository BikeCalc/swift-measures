// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import NumericsExtended

extension AffineTransformation
where Coefficient == AnyMathematicalExpression, Constant == AnyMathematicalExpression {
    /// Creates a scale that multiplies a reading by a coefficient and adds a constant.
    ///
    /// - Parameters:
    ///   - coefficient: The multiplier applied to the reading, defaulting to one.
    ///   - constant: The offset added to the scaled reading, defaulting to zero.
    public init(
        coefficient: AnyMathematicalExpression.Expression = 1,
        constant: AnyMathematicalExpression.Expression = 0
    ) {
        self.init(
            coefficient: AnyMathematicalExpression(coefficient),
            constant: AnyMathematicalExpression(constant)
        )
    }
}

extension AffineTransformation {
    /// Returns a boolean value indicating whether both transformations have equal, finite parameters
    /// in the specified floating-point type.
    ///
    /// Different expressions can compare equal when their results round to the same value.
    ///
    /// - Parameters:
    ///   - other: The transformation to compare with this transformation.
    ///   - type: The floating-point type used to evaluate both coefficients and constants.
    /// - Returns: `true` if the evaluated coefficients and constants are finite and equal, otherwise `false`.
    package func isCanonicallyEqual<OtherCoefficient, OtherConstant, Value>(
        to other: AffineTransformation<OtherCoefficient, OtherConstant>,
        as type: Value.Type
    ) -> Bool
    where Value: FloatingPoint & Raisable, Value.Power == Value {
        let coefficient: Value = self.coefficient.evaluated(as: type)
        guard coefficient.isFinite == true, coefficient == other.coefficient.evaluated(as: type) else {
            return false
        }

        let constant: Value = self.constant.evaluated(as: type)
        return constant.isFinite == true && constant == other.constant.evaluated(as: type)
    }
}
