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

@Suite("CompositeUnit Measure Invertible Tests")
internal struct CompositeUnitMeasureInvertibleTests {
    internal init() {}

    private static let reciprocalArguments: Array<(Measure<CompositeUnit>, Double)> = [
        (.init(2.0, .meter), 0.5),
        (.init(-2.0, .meter), -0.5),
        (.init(200.0, .centimeter), 0.5),
        (.init(-200.0, .centimeter), -0.5)
    ]

    @Test(
        "Reciprocal",
        arguments: Self.reciprocalArguments
    )
    internal func reciprocal(
        value: Measure<CompositeUnit>,
        expected: Double
    ) throws {
        let result: Measure<CompositeUnit>.Reciprocal = try #require(value.reciprocal)
        #expect(result.value == expected)
        #expect(result.unit.dimension == .init(length: -1))
        #expect(result.unit.scale.coefficient.evaluated(as: Double.self) == 1.0)
        #expect(result.unit.scale.constant.evaluated(as: Double.self) == 0.0)
        #expect(value.isInvertible == true)
    }

    @Test(
        "Is invertible",
        arguments: Self.reciprocalArguments.map { $0.0 }
    )
    internal func isInvertible(dividend: Measure<CompositeUnit>) {
        let result: Bool = dividend.isInvertible
        #expect(result == true)
    }
}

// MARK: - Greatest Finite Magnitude

extension CompositeUnitMeasureInvertibleTests {
    @Test(
        "Reciprocal of greatest finite magnitude returns nil",
        arguments: [
            .greatestFiniteMagnitude,
            -.greatestFiniteMagnitude
        ] as Array<Double>
    )
    internal func reciprocalOfGreatestFiniteMagnitudeReturnsNil(magnitude: Double) {
        let value: Measure<CompositeUnit> = .init(magnitude, .meter)
        #expect(value.reciprocal == nil)
    }

    @Test(
        "Greatest finite magnitude is not invertible",
        arguments: [
            .greatestFiniteMagnitude,
            -.greatestFiniteMagnitude
        ] as Array<Double>
    )
    internal func greatestFiniteMagnitudeIsNotInvertible(magnitude: Double) {
        let value: Measure<CompositeUnit> = .init(magnitude, .meter)
        #expect(value.isInvertible == false)
    }

    @Test("Reciprocal returns nil when coherent conversion overflows")
    internal func reciprocalReturnsNilWhenCoherentConversionOverflows() {
        let unit: CompositeUnit = .init(
            scale: Scale(coefficient: NumericsExtended.Power(2, 1_023)),
            symbol: "w"
        )
        let value: Measure<CompositeUnit> = .init(2.0, unit)
        #expect(value.reciprocal == nil)
        #expect(value.isInvertible == false)
    }
}

// MARK: - IntMin

extension CompositeUnitMeasureInvertibleTests {
    @Test("Reciprocal with Int.min dimension exponent returns nil")
    internal func reciprocalWithIntMinDimensionExponentReturnsNil() {
        let unit: CompositeUnit = .init(dimension: .init(length: Int.min))
        let value: Measure<CompositeUnit> = .init(1.0, unit)
        #expect(value.reciprocal == nil)
        #expect(value.isInvertible == false)
    }
}

// MARK: - NaT

extension CompositeUnitMeasureInvertibleTests {
    private static let natArguments: Array<Measure<CompositeUnit>> = [
        .nat,
        .init(Double.nan, .meter),
        .init(Double.signalingNaN, .meter)
    ]

    @Test(
        "Reciprocal of NaT returns nil",
        arguments: Self.natArguments
    )
    internal func reciprocalOfNaTReturnsNil(value: Measure<CompositeUnit>) {
        #expect(value.reciprocal == nil)
    }

    @Test(
        "NaT is not invertible",
        arguments: Self.natArguments
    )
    internal func natIsNotInvertible(value: Measure<CompositeUnit>) {
        #expect(value.isInvertible == false)
    }
}

// MARK: - Negative Infinity

extension CompositeUnitMeasureInvertibleTests {
    @Test("Reciprocal of negative infinity returns nil")
    internal func reciprocalOfNegativeInfinityReturnsNil() {
        let value: Measure<CompositeUnit> = .init(Double.negativeInfinity, .meter)
        #expect(value.reciprocal == nil)
    }

    @Test("Negative infinity is not invertible")
    internal func negativeInfinityIsNotInvertible() {
        let value: Measure<CompositeUnit> = .init(Double.negativeInfinity, .meter)
        #expect(value.isInvertible == false)
    }
}

// MARK: - Negative Zero

extension CompositeUnitMeasureInvertibleTests {
    @Test("Reciprocal of negative zero returns nil")
    internal func reciprocalOfNegativeZeroReturnsNil() {
        let value: Measure<CompositeUnit> = .init(-0.0, .meter)
        #expect(value.reciprocal == nil)
    }

    @Test("Negative zero is not invertible")
    internal func negativeZeroIsNotInvertible() {
        let value: Measure<CompositeUnit> = .init(-0.0, .meter)
        #expect(value.isInvertible == false)
    }
}

// MARK: - Least Nonzero Magnitude

extension CompositeUnitMeasureInvertibleTests {
    @Test("Reciprocal of least nonzero magnitude returns nil")
    internal func reciprocalOfLeastNonzeroMagnitudeReturnsNil() {
        let value: Measure<CompositeUnit> = .init(Double.leastNonzeroMagnitude, .meter)
        #expect(value.reciprocal == nil)
        #expect(value.isInvertible == false)
    }
}

// MARK: - Positive Infinity

extension CompositeUnitMeasureInvertibleTests {
    @Test("Reciprocal of positive infinity returns nil")
    internal func reciprocalOfPositiveInfinityReturnsNil() {
        let value: Measure<CompositeUnit> = .init(Double.infinity, .meter)
        #expect(value.reciprocal == nil)
    }

    @Test("Positive infinity is not invertible")
    internal func positiveInfinityIsNotInvertible() {
        let value: Measure<CompositeUnit> = .init(Double.infinity, .meter)
        #expect(value.isInvertible == false)
    }
}

// MARK: - Positive Zero

extension CompositeUnitMeasureInvertibleTests {
    @Test("Reciprocal of positive zero returns nil")
    internal func reciprocalOfPositiveZeroReturnsNil() {
        let value: Measure<CompositeUnit> = .init(0.0, .meter)
        #expect(value.reciprocal == nil)
    }

    @Test("Positive zero is not invertible")
    internal func positiveZeroIsNotInvertible() {
        let value: Measure<CompositeUnit> = .init(0.0, .meter)
        #expect(value.isInvertible == false)
    }
}
