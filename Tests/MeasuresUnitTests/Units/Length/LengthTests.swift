// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("Length Tests")
internal struct LengthTests {
    internal init() {}

    private let relativeTolerance: Double = 1e-12

    @Test(
        "Multiplying by Force returns Energy",
        arguments: [
            (
                .millimeter, .millinewton,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000)), symbol: "mN·mm")
            ),
            (.meter, .newton, .init(scale: Scale(), symbol: "N·m")),
            (.kilometer, .kilonewton, .init(scale: Scale(coefficient: 1_000_000), symbol: "kN·km"))
        ] as Array<(Length, Force, Energy)>
    )
    internal func multiplyingByForceReturnsEnergy(
        lhs: Length,
        rhs: Force,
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
        "Dividing by Time returns Speed",
        arguments: [
            (
                .millimeter, .kilosecond,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000)), symbol: "mm/ks")
            ),
            (.meter, .second, .init(scale: Scale(), symbol: "m/s")),
            (.kilometer, .millisecond, .init(scale: Scale(coefficient: 1_000_000), symbol: "km/ms"))
        ] as Array<(Length, Time, Speed)>
    )
    internal func dividingByTimeReturnsSpeed(
        lhs: Length,
        rhs: Time,
        expected: Speed
    ) {
        let result: Speed = lhs / rhs
        let coefficient: Double = result.scale.coefficient.evaluated(as: Double.self)
        let expectedCoefficient: Double = expected.scale.coefficient.evaluated(as: Double.self)
        let constant: Double = result.scale.constant.evaluated(as: Double.self)
        let expectedConstant: Double = expected.scale.constant.evaluated(as: Double.self)
        #expect(abs(coefficient - expectedCoefficient) <= abs(expectedCoefficient) * self.relativeTolerance)
        #expect(constant == expectedConstant)
        #expect(result.symbol == expected.symbol)
    }
}
