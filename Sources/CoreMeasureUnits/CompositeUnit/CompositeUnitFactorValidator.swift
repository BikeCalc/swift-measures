// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import CoreMeasureTypes
import NumericsExtended

/// Checks factor conversion definitions and constant combinations.
///
/// Validation preserves factor order and does not simplify, normalize, or inspect display symbols.
internal struct CompositeUnitFactorValidator {
    /// The factors to evaluate in their stored order.
    private let factors: Array<CompositeUnit.Factor>

    /// Creates a validator for a composite unit's factors.
    ///
    /// - Parameter factors: The factors to check; an empty collection represents the identity.
    internal init(factors: Array<CompositeUnit.Factor>) {
        self.factors = factors
    }

    /// Checks unit conversions and offset combinations without evaluating derived values.
    ///
    /// Nonzero offsets require a single active factor with exponent one. Zero exponents are inactive, but their unit
    /// definitions must still have finite positive coefficients and finite constants.
    ///
    /// - Parameter requiringLinearScales: Whether every active factor must have a linear scale.
    /// - Returns: A Boolean value indicating whether all scales and their offsets are valid for this composition.
    internal func validate(requiringLinearScales: Bool = false) -> Bool {
        var activeFactorCount: Int = 0
        var hasOffset: Bool = false

        for factor in self.factors {
            let scale: ResolvedTransformation<CompositeUnit.Value> = factor.unit.scale.resolved(
                as: CompositeUnit.Value.self
            )
            guard scale.monotonicity == .strictlyIncreasing else {
                return false
            }

            guard factor.exponent != 0 else {
                continue
            }

            activeFactorCount += 1
            if scale.linearity != .linear {
                guard requiringLinearScales == false, factor.exponent == 1 else {
                    return false
                }

                hasOffset = true
            }

            if hasOffset == true && activeFactorCount > 1 {
                return false
            }
        }

        return true
    }
}
