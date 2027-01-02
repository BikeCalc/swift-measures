// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("SubstanceAmount Tests")
internal struct SubstanceAmountTests {
    internal init() {}

    private let relativeTolerance: Double = 1e-12

    @Test(
        "Dividing by Time returns CatalyticActivity",
        arguments: [
            (
                .millimole, .kilosecond,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000)), symbol: "mmol/ks")
            ),
            (.mole, .second, .init(scale: Scale(), symbol: "mol/s")),
            (.kilomole, .millisecond, .init(scale: Scale(coefficient: 1_000_000), symbol: "kmol/ms"))
        ] as Array<(SubstanceAmount, Time, CatalyticActivity)>
    )
    internal func dividingByTimeReturnsCatalyticActivity(
        lhs: SubstanceAmount,
        rhs: Time,
        expected: CatalyticActivity
    ) {
        let result: CatalyticActivity = lhs / rhs
        let coefficient: Double = result.scale.coefficient.evaluated(as: Double.self)
        let expectedCoefficient: Double = expected.scale.coefficient.evaluated(as: Double.self)
        let constant: Double = result.scale.constant.evaluated(as: Double.self)
        let expectedConstant: Double = expected.scale.constant.evaluated(as: Double.self)
        #expect(abs(coefficient - expectedCoefficient) <= abs(expectedCoefficient) * self.relativeTolerance)
        #expect(constant == expectedConstant)
        #expect(result.symbol == expected.symbol)
    }
}
