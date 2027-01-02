// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import CoreMeasureUnits
@testable import Measures

@Suite("CompositeUnit Tests")
internal struct CompositeUnitTests {
    internal init() {}

    @Test(
        "Dimension initialization includes only nonzero factors",
        arguments: [
            (.init(), [], [], ""),
            (.init(length: 1), ["m"], [1], "m"),
            (.init(time: -2), ["s"], [-2], "s⁻²"),
            (.init(length: 1, time: -2), ["m", "s"], [1, -2], "m·s⁻²")
        ] as Array<(Dimension, Array<String>, Array<Int>, String)>
    )
    internal func dimensionInitializationIncludesOnlyNonzeroFactors(
        dimension: Dimension,
        symbols: Array<String>,
        exponents: Array<Int>,
        symbol: String
    ) {
        let unit: CompositeUnit = .init(dimension: dimension)
        #expect(unit.factors.map { $0.unit.symbol } == symbols)
        #expect(unit.factors.map { $0.exponent } == exponents)
        #expect(unit.dimension == dimension)
        #expect(unit.scale.coefficient.evaluated(as: Double.self) == 1)
        #expect(unit.scale.constant.evaluated(as: Double.self) == 0)
        #expect(unit.symbol == symbol)
    }

    @Test(
        "Multiplication retains factors without converting or combining them",
        arguments: [
            (
                .centimeter,
                .meter,
                [.init(Length.centimeter, 1), .init(Length.meter, 1)],
                0.01,
                .init(length: 2),
                "cm·m"
            ),
            (.meter, .meter, [.init(Length.meter, 1), .init(Length.meter, 1)], 1.0, .init(length: 2), "m·m"),
            (
                .meter,
                .init(Time.second),
                [.init(Length.meter, 1), .init(Time.second, 1)],
                1.0,
                .init(length: 1, time: 1),
                "m·s"
            )
        ] as Array<(CompositeUnit, CompositeUnit, Array<CompositeUnit.Factor>, Double, Dimension, String)>
    )
    internal func multiplicationRetainsFactors(
        lhs: CompositeUnit,
        rhs: CompositeUnit,
        factors: Array<CompositeUnit.Factor>,
        coefficient: Double,
        dimension: Dimension,
        symbol: String
    ) {
        let unit: CompositeUnit = lhs * rhs
        #expect(unit.factors == factors)
        #expect(unit.scale.coefficient.evaluated(as: Double.self) == coefficient)
        #expect(unit.dimension == dimension)
        #expect(unit.symbol == symbol)
    }

    @Test(
        "Division negates every denominator exponent",
        arguments: [
            (.centimeter, .meter, [.init(Length.centimeter, 1), .init(Length.meter, -1)], 0.01, .init(), "cm·m⁻¹"),
            (
                .meter,
                .init(Time.second),
                [.init(Length.meter, 1), .init(Time.second, -1)],
                1.0,
                .init(length: 1, time: -1),
                "m·s⁻¹"
            ),
            (
                .centimeter,
                .meter / .init(Time.second),
                [.init(Length.centimeter, 1), .init(Length.meter, -1), .init(Time.second, 1)],
                0.01,
                .init(time: 1),
                "cm·m⁻¹·s"
            )
        ] as Array<(CompositeUnit, CompositeUnit, Array<CompositeUnit.Factor>, Double, Dimension, String)>
    )
    internal func divisionNegatesDenominatorExponents(
        lhs: CompositeUnit,
        rhs: CompositeUnit,
        factors: Array<CompositeUnit.Factor>,
        coefficient: Double,
        dimension: Dimension,
        symbol: String
    ) {
        let unit: CompositeUnit = lhs / rhs
        #expect(unit.factors == factors)
        #expect(unit.scale.coefficient.evaluated(as: Double.self) == coefficient)
        #expect(unit.dimension == dimension)
        #expect(unit.symbol == symbol)
    }

    @Test(
        "Exponentiation scales factor exponents",
        arguments: [
            (0, [], 1.0, .init(), ""),
            (1, [1, -1], 2.0, .init(length: 1, time: -1), "w·s⁻¹"),
            (2, [2, -2], 4.0, .init(length: 2, time: -2), "w²·s⁻²"),
            (-1, [-1, 1], 0.5, .init(length: -1, time: 1), "w⁻¹·s")
        ] as Array<(Int, Array<Int>, Double, Dimension, String)>
    )
    internal func exponentiationScalesFactorExponents(
        exponent: Int,
        exponents: Array<Int>,
        coefficient: Double,
        dimension: Dimension,
        symbol: String
    ) {
        let length: Length = .init(scale: Scale(coefficient: 2), symbol: "w")
        let source: CompositeUnit = .init(length) / .init(Time.second)
        let unit: CompositeUnit = source ** exponent
        #expect(unit.factors.map { $0.exponent } == exponents)
        #expect(unit.scale.coefficient.evaluated(as: Double.self) == coefficient)
        #expect(unit.dimension == dimension)
        #expect(unit.symbol == symbol)
    }
}
