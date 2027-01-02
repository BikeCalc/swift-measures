// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("LuminousFlux Tests")
internal struct LuminousFluxTests {
    internal init() {}

    private let relativeTolerance: Double = 1e-12

    @Test(
        "Dividing by Area returns Illuminance",
        arguments: [
            (
                .millilumen, .squareKilometer,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000_000)), symbol: "mlm/km²")
            ),
            (.lumen, .squareMeter, .init(scale: Scale(), symbol: "lm/m²")),
            (
                .kilolumen, .squareMillimeter,
                .init(scale: Scale(coefficient: 1_000_000_000), symbol: "klm/mm²")
            )
        ] as Array<(LuminousFlux, Area, Illuminance)>
    )
    internal func dividingByAreaReturnsIlluminance(
        lhs: LuminousFlux,
        rhs: Area,
        expected: Illuminance
    ) {
        let result: Illuminance = lhs / rhs
        let coefficient: Double = result.scale.coefficient.evaluated(as: Double.self)
        let expectedCoefficient: Double = expected.scale.coefficient.evaluated(as: Double.self)
        let constant: Double = result.scale.constant.evaluated(as: Double.self)
        let expectedConstant: Double = expected.scale.constant.evaluated(as: Double.self)
        #expect(abs(coefficient - expectedCoefficient) <= abs(expectedCoefficient) * self.relativeTolerance)
        #expect(constant == expectedConstant)
        #expect(result.symbol == expected.symbol)
    }
}
