// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("CompositeUnit Measure CustomDebugStringConvertible Tests")
internal struct CompositeUnitMeasureCustomDebugStringConvertibleTests {
    internal init() {}

    @Test(
        "Debug description succeeds",
        arguments: [
            (
                .init(1, .meter),
                """
                Measure<CompositeUnit>(1.0, CompositeUnit(scale: \
                AffineTransformation<AnyMathematicalExpression, AnyMathematicalExpression>(\
                coefficient: AnyMathematicalExpression(1), \
                constant: AnyMathematicalExpression(0)), symbol: "m", dimension: \
                Dimension(length: 1, mass: 0, time: 0, electricCurrent: 0, thermodynamicTemperature: 0, \
                substanceAmount: 0, luminousIntensity: 0)))
                """
            ),
            (
                .init(-1, .meter),
                """
                Measure<CompositeUnit>(-1.0, CompositeUnit(scale: \
                AffineTransformation<AnyMathematicalExpression, AnyMathematicalExpression>(\
                coefficient: AnyMathematicalExpression(1), \
                constant: AnyMathematicalExpression(0)), symbol: "m", dimension: \
                Dimension(length: 1, mass: 0, time: 0, electricCurrent: 0, thermodynamicTemperature: 0, \
                substanceAmount: 0, luminousIntensity: 0)))
                """
            ),
            (
                .init(100, .centimeter),
                """
                Measure<CompositeUnit>(100.0, CompositeUnit(scale: \
                AffineTransformation<AnyMathematicalExpression, AnyMathematicalExpression>(\
                coefficient: AnyMathematicalExpression(Quotient<Int, Power<Int, Int>>(1, Power<Int, Int>(10, 2))), \
                constant: AnyMathematicalExpression(0)), symbol: "cm", dimension: \
                Dimension(length: 1, mass: 0, time: 0, electricCurrent: 0, thermodynamicTemperature: 0, \
                substanceAmount: 0, luminousIntensity: 0)))
                """
            ),
            (
                .init(1, .dimensionless),
                """
                Measure<CompositeUnit>(1.0, CompositeUnit(scale: \
                AffineTransformation<AnyMathematicalExpression, AnyMathematicalExpression>(\
                coefficient: AnyMathematicalExpression(1), \
                constant: AnyMathematicalExpression(0)), symbol: "", dimension: \
                Dimension(length: 0, mass: 0, time: 0, electricCurrent: 0, thermodynamicTemperature: 0, \
                substanceAmount: 0, luminousIntensity: 0)))
                """
            )
        ] as Array<(Measure<CompositeUnit>, String)>
    )
    internal func debugDescriptionSucceeds(
        value: Measure<CompositeUnit>,
        expected: String
    ) {
        #expect(value.debugDescription == expected)
    }
}

// MARK: - NaT

extension CompositeUnitMeasureCustomDebugStringConvertibleTests {
    @Test("NaT debug description preserves diagnostics")
    internal func natDebugDescriptionPreservesDiagnostics() {
        let value: Measure<CompositeUnit> = .nat
        let expected: String = """
            Measure<CompositeUnit>(nan, CompositeUnit(scale: \
            AffineTransformation<AnyMathematicalExpression, AnyMathematicalExpression>(\
            coefficient: AnyMathematicalExpression(NaN()), \
            constant: AnyMathematicalExpression(NaN())), symbol: "NaT", dimension: \
            Dimension(length: 0, mass: 0, time: 0, electricCurrent: 0, thermodynamicTemperature: 0, \
            substanceAmount: 0, luminousIntensity: 0)))
            """
        #expect(value.debugDescription == expected)
    }
}
