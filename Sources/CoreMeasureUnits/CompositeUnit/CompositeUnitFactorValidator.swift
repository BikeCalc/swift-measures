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
    /// - Returns: A boolean value indicating whether every conversion definition and constant combination is valid.
    internal func validate() -> Bool {
        /// Checks that every factor's unit has a valid conversion, including inactive factors.
        ///
        /// - Returns: A boolean value indicating whether every unit's coefficient is finite and positive and its
        ///   constant is finite.
        func hasValidConversions() -> Bool {
            for factor in self.factors
            where factor.unit.scale.monotonicity(as: CompositeUnit.Value.self) != .strictlyIncreasing {
                return false
            }

            return true
        }

        /// Checks that nonzero constants are used only by a standalone active factor.
        ///
        /// - Returns: A boolean value indicating whether all active constants are zero or the sole active factor has
        ///   exponent one.
        func hasValidConstants() -> Bool {
            let activeFactors: Array<CompositeUnit.Factor> = self.factors
                .filter { $0.exponent != 0 }

            for factor in activeFactors
            where factor.unit.scale.linearity(as: CompositeUnit.Value.self) != .linear {
                guard activeFactors.count == 1 else {
                    return false
                }

                return factor.exponent == 1
            }

            return true
        }

        return hasValidConversions() == true
            && hasValidConstants() == true
    }
}
