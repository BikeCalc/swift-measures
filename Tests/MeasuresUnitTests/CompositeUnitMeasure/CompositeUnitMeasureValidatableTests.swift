// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("CompositeUnit Measure Validatable Tests")
internal struct CompositeUnitMeasureValidatableTests {
    internal init() {}

    @Test(
        "Unbounded valid range succeeds",
        arguments: [
            -1,
            0,
            1
        ] as Array<Int>
    )
    internal func unboundedValidRangeSucceeds(value: Int) {
        let measure: Measure<CompositeUnit> = .init(value, .meter)
        #expect(measure.isValid == true)
    }

    @Test(
        "Unit conversion parameters determine validity",
        arguments: [
            (.init(1, .meter), true),
            (.init(1, CompositeUnit(coefficient: -1, symbol: "w")), false),
            (.init(1, CompositeUnit(coefficient: 1, constant: -1, symbol: "w")), true),
            (.init(1, CompositeUnit(coefficient: 0, symbol: "w")), false),
            (.init(1, CompositeUnit(coefficient: -0.0, symbol: "w")), false),
            (.init(1, CompositeUnit(coefficient: .infinity, symbol: "w")), false),
            (.init(1, CompositeUnit(coefficient: .negativeInfinity, symbol: "w")), false),
            (.init(1, CompositeUnit(coefficient: .nan, symbol: "w")), false),
            (.init(1, CompositeUnit(coefficient: .signalingNaN, symbol: "w")), false),
            (.init(1, CompositeUnit(coefficient: 1, constant: .infinity, symbol: "w")), false),
            (.init(1, CompositeUnit(coefficient: 1, constant: .negativeInfinity, symbol: "w")), false),
            (.init(1, CompositeUnit(coefficient: 1, constant: .nan, symbol: "w")), false),
            (.init(1, CompositeUnit(coefficient: 1, constant: .signalingNaN, symbol: "w")), false)
        ] as Array<(Measure<CompositeUnit>, Bool)>
    )
    internal func unitConversionParametersDetermineValidity(
        measure: Measure<CompositeUnit>,
        expected: Bool
    ) {
        let validatable: any Validatable = measure
        #expect(validatable.isValid == expected)
    }

    @Test(
        "Captured unit conversion parameters determine validity",
        arguments: [
            (1.0, 0.0, true),
            (0.01, -1.0, true),
            (-1.0, 0.0, false),
            (0.0, 0.0, false),
            (-0.0, 0.0, false),
            (.infinity, 0.0, false),
            (.negativeInfinity, 0.0, false),
            (.nan, 0.0, false),
            (.signalingNaN, 0.0, false),
            (1.0, .infinity, false),
            (1.0, .negativeInfinity, false),
            (1.0, .nan, false),
            (1.0, .signalingNaN, false)
        ] as Array<(Double, Double, Bool)>
    )
    internal func capturedUnitConversionParametersDetermineValidity(
        coefficient: Double,
        constant: Double,
        expected: Bool
    ) {
        let namedUnit: Length = .init(
            coefficient: coefficient,
            constant: constant,
            symbol: "w"
        )
        let capturedUnit: CompositeUnit = .init(namedUnit)
        let measure: Measure<CompositeUnit> = .init(1, capturedUnit)
        #expect(measure.isValid == expected)
    }
}

// MARK: - NaT

extension CompositeUnitMeasureValidatableTests {
    @Test(
        "Nonfinite values make measures invalid",
        arguments: [
            .infinity,
            .negativeInfinity,
            .nan,
            .signalingNaN
        ] as Array<Double>
    )
    internal func nonfiniteValuesMakeMeasuresInvalid(value: Double) {
        let measure: Measure<CompositeUnit> = .init(value, .meter)
        #expect(measure.isValid == false)
    }
}
