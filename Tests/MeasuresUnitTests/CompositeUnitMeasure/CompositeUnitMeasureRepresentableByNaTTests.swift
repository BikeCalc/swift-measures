// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("CompositeUnit Measure RepresentableByNaT Tests")
internal struct CompositeUnitMeasureRepresentableByNaTTests {
    internal init() {}
}

// MARK: - Dimensionless

extension CompositeUnitMeasureRepresentableByNaTTests {
    @Test("A dimensionless measure is not NaT")
    internal func dimensionlessMeasureIsNotNaT() {
        let unit: CompositeUnit = CompositeUnit(Length.meter) / CompositeUnit(Length.meter)
        let measure: Measure<CompositeUnit> = .init(1, unit)
        #expect(measure.unit.dimension.isDimensionless == true)
        #expect(measure.isNaT == false)
    }
}

// MARK: - Finite Values

extension CompositeUnitMeasureRepresentableByNaTTests {
    @Test(
        "Finite values with valid conversion parameters are not NaT",
        arguments: [-1.0, -0.0, 0.0, 1.0] as Array<Double>,
        [
            (1.0, 0.0),
            (2.0, -1.0),
            (0.5, 1.0)
        ] as Array<(Double, Double)>
    )
    internal func finiteValuesAreNotNaT(
        value: Double,
        conversion: (Double, Double)
    ) {
        let unit: CompositeUnit = .init(
            coefficient: conversion.0,
            constant: conversion.1,
            symbol: "w"
        )
        let measure: Measure<CompositeUnit> = .init(value, unit)
        #expect(measure.isNaT == false)
    }
}

// MARK: - NaT

extension CompositeUnitMeasureRepresentableByNaTTests {
    @Test("NaT is available through the protocol")
    internal func natIsAvailableThroughProtocol() {
        let measure: Measure<CompositeUnit> = genericNaT()
        #expect(measure.isNaT == true)
        #expect(measure.value.isNaN == true)
        #expect(measure.unit.coefficient.isNaN == true)
        #expect(measure.unit.constant.isNaN == true)
        #expect(measure.unit.symbol == "NaT")
        #expect(measure.unit.dimension.isDimensionless == true)
    }

    @Test(
        "Nonfinite values are NaT",
        arguments: [
            .nan,
            .signalingNaN,
            .infinity,
            .negativeInfinity
        ] as Array<Double>
    )
    internal func nonfiniteValuesAreNaT(value: Double) {
        let measure: Measure<CompositeUnit> = .init(value, CompositeUnit(Length.meter))
        #expect(measure.isNaT == true)
    }

    @Test(
        "Invalid conversion parameters are NaT",
        arguments: [
            (.nan, 0.0),
            (.signalingNaN, 0.0),
            (.infinity, 0.0),
            (.negativeInfinity, 0.0),
            (0.0, 0.0),
            (-0.0, 0.0),
            (-1.0, 0.0),
            (1.0, .nan),
            (1.0, .signalingNaN),
            (1.0, .infinity),
            (1.0, .negativeInfinity)
        ] as Array<(Double, Double)>
    )
    internal func invalidConversionParametersAreNaT(
        coefficient: Double,
        constant: Double
    ) {
        let unit: CompositeUnit = .init(
            coefficient: coefficient,
            constant: constant,
            symbol: "w"
        )
        let measure: Measure<CompositeUnit> = .init(1, unit)
        #expect(measure.isNaT == true)
    }
}
