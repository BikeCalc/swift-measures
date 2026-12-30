// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("Force Tests")
internal struct ForceTests {
    internal init() {}

    private let relativeTolerance: Double = 1e-12

    @Test(
        "Multiplying by Length returns Energy",
        arguments: [
            (
                .millinewton, .millimeter,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000)), symbol: "mN·mm")
            ),
            (.newton, .meter, .init(scale: Scale(), symbol: "N·m")),
            (.kilonewton, .kilometer, .init(scale: Scale(coefficient: 1_000_000), symbol: "kN·km"))
        ] as Array<(Force, Length, Energy)>
    )
    internal func multiplyingByLengthReturnsEnergy(
        lhs: Force,
        rhs: Length,
        expected: Energy
    ) {
        let result: Energy = lhs * rhs
        let coefficient: Double = result.scale.coefficient.evaluated(as: Double.self)
        let expectedCoefficient: Double = expected.scale.coefficient.evaluated(as: Double.self)
        let constant: Double = result.scale.constant.evaluated(as: Double.self)
        let expectedConstant: Double = expected.scale.constant.evaluated(as: Double.self)
        #expect(abs(coefficient - expectedCoefficient) <= abs(expectedCoefficient) * self.relativeTolerance)
        #expect(constant == expectedConstant)
        #expect(result.symbol == expected.symbol)
    }

    @Test(
        "Dividing by Area returns Pressure",
        arguments: [
            (
                .millinewton, .squareKilometer,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000_000)), symbol: "mN/km²")
            ),
            (.newton, .squareMeter, .init(scale: Scale(), symbol: "N/m²")),
            (
                .kilonewton, .squareMillimeter,
                .init(scale: Scale(coefficient: 1_000_000_000), symbol: "kN/mm²")
            )
        ] as Array<(Force, Area, Pressure)>
    )
    internal func dividingByAreaReturnsPressure(
        lhs: Force,
        rhs: Area,
        expected: Pressure
    ) {
        let result: Pressure = lhs / rhs
        let coefficient: Double = result.scale.coefficient.evaluated(as: Double.self)
        let expectedCoefficient: Double = expected.scale.coefficient.evaluated(as: Double.self)
        let constant: Double = result.scale.constant.evaluated(as: Double.self)
        let expectedConstant: Double = expected.scale.constant.evaluated(as: Double.self)
        #expect(abs(coefficient - expectedCoefficient) <= abs(expectedCoefficient) * self.relativeTolerance)
        #expect(constant == expectedConstant)
        #expect(result.symbol == expected.symbol)
    }
}
