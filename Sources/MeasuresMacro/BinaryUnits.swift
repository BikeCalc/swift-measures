// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import NumericsExtended

// swift-format-ignore
/// Generates the complete set of binary-prefixed units for a measurable dimension.
///
/// - Parameter name: The unprefixed unit name.
/// - Parameter symbol: The unprefixed unit symbol.
/// - Parameter coefficient: A mathematical expression for the unprefixed unit's coefficient relative to the
///   dimension's base unit, defaulting to one.
@attached(member, names: arbitrary)
package macro BinaryUnits(
    name: String,
    symbol: String,
    coefficient: AnyMathematicalExpression.Expression = 1
) = #externalMacro(
    module: "MeasuresMacroPlugin",
    type: "BinaryUnitsMacro"
)
