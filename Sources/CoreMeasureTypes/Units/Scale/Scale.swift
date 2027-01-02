// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import NumericsExtended

/// An affine transformation from a unit to its reference unit.
///
/// The coefficient and constant remain mathematical expressions until evaluation.
/// A valid scale has a finite positive coefficient and a finite constant in the chosen numeric type.
/// Equality and hashing preserve the structure of both expressions, including operand order.
/// Use `isCanonicallyEqual(to:)` on units to compare their evaluated conversion parameters and compatibility.
public typealias Scale = AffineTransformation<AnyMathematicalExpression, AnyMathematicalExpression>
