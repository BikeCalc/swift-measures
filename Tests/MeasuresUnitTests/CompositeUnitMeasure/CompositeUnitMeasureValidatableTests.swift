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
            (Scale(), true),
            (Scale(constant: -1), true),
            (Scale(coefficient: NaN()), false),
            (Scale(coefficient: Quotient(0, 0)), false),
            (Scale(coefficient: Quotient(1, 0)), false),
            (Scale(coefficient: Quotient(-1, 0)), false),
            (Scale(coefficient: 0), false),
            (Scale(coefficient: Product(-1, 0)), false),
            (Scale(coefficient: -1), false),
            (Scale(constant: NaN()), false),
            (Scale(constant: Quotient(0, 0)), false),
            (Scale(constant: Quotient(1, 0)), false),
            (Scale(constant: Quotient(-1, 0)), false)
        ] as Array<(Scale, Bool)>
    )
    internal func unitConversionParametersDetermineValidity(
        scale: Scale,
        expected: Bool
    ) {
        let unit: CompositeUnit = .init(
            scale: scale,
            symbol: "w"
        )
        let measure: Measure<CompositeUnit> = .init(1, unit)
        let validatable: any Validatable = measure
        #expect(validatable.isValid == expected)
    }

    @Test(
        "Captured unit conversion parameters determine validity",
        arguments: [
            (Scale(), true),
            (Scale(coefficient: Quotient(1, 100), constant: -1), true),
            (Scale(coefficient: NaN()), false),
            (Scale(coefficient: Quotient(0, 0)), false),
            (Scale(coefficient: Quotient(1, 0)), false),
            (Scale(coefficient: Quotient(-1, 0)), false),
            (Scale(coefficient: 0), false),
            (Scale(coefficient: Product(-1, 0)), false),
            (Scale(coefficient: -1), false),
            (Scale(constant: NaN()), false),
            (Scale(constant: Quotient(0, 0)), false),
            (Scale(constant: Quotient(1, 0)), false),
            (Scale(constant: Quotient(-1, 0)), false)
        ] as Array<(Scale, Bool)>
    )
    internal func capturedUnitConversionParametersDetermineValidity(
        scale: Scale,
        expected: Bool
    ) {
        let namedUnit: Length = .init(
            scale: scale,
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
