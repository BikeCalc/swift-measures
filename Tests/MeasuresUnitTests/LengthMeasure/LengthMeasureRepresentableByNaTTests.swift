// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("Length Measure RepresentableByNaT Tests")
internal struct LengthMeasureRepresentableByNaTTests {
    internal init() {}
}

// MARK: - Finite Values

extension LengthMeasureRepresentableByNaTTests {
    @Test(
        "Finite values with valid conversion parameters are not NaT",
        arguments: [-1.0, -0.0, 0.0, 1.0] as Array<Double>,
        [
            Scale(),
            Scale(coefficient: 2, constant: -1),
            Scale(coefficient: Quotient(1, 2), constant: 1)
        ] as Array<Scale>
    )
    internal func finiteValuesAreNotNaT(
        value: Double,
        scale: Scale
    ) {
        let unit: Length = .init(
            scale: scale,
            symbol: "w"
        )
        let measure: Measure<Length> = .init(value, unit)
        #expect(measure.isNaT == false)
    }
}

// MARK: - NaT

extension LengthMeasureRepresentableByNaTTests {
    @Test("NaT is available through the protocol")
    internal func natIsAvailableThroughProtocol() {
        let measure: Measure<Length> = genericNaT()
        #expect(measure.isNaT == true)
        #expect(measure.value.isNaN == true)
        #expect(measure.unit.scale.coefficient.evaluated(as: Double.self).isNaN == true)
        #expect(measure.unit.scale.constant.evaluated(as: Double.self).isNaN == true)
        #expect(measure.unit.symbol == "NaT")
        #expect(measure.unit.dimension == Dimension(length: 1))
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
        let measure: Measure<Length> = .init(value, .meter)
        #expect(measure.isNaT == true)
    }

    @Test(
        "Invalid conversion parameters are NaT",
        arguments: [
            Scale(coefficient: NaN()),
            Scale(coefficient: Quotient(0, 0)),
            Scale(coefficient: Quotient(1, 0)),
            Scale(coefficient: Quotient(-1, 0)),
            Scale(coefficient: 0),
            Scale(coefficient: Product(-1, 0)),
            Scale(coefficient: -1),
            Scale(constant: NaN()),
            Scale(constant: Quotient(0, 0)),
            Scale(constant: Quotient(1, 0)),
            Scale(constant: Quotient(-1, 0))
        ] as Array<Scale>
    )
    internal func invalidConversionParametersAreNaT(scale: Scale) {
        let unit: Length = .init(
            scale: scale,
            symbol: "w"
        )
        let measure: Measure<Length> = .init(1, unit)
        #expect(measure.isNaT == true)
    }
}
