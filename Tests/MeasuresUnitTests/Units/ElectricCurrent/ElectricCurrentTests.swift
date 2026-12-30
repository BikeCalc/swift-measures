// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("ElectricCurrent Tests")
internal struct ElectricCurrentTests {
    internal init() {}

    private let relativeTolerance: Double = 1e-12

    @Test(
        "Multiplying by Time returns ElectricCharge",
        arguments: [
            (
                .milliampere, .millisecond,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000)), symbol: "mA·ms")
            ),
            (.ampere, .second, .init(scale: Scale(), symbol: "A·s")),
            (.kiloampere, .kilosecond, .init(scale: Scale(coefficient: 1_000_000), symbol: "kA·ks"))
        ] as Array<(ElectricCurrent, Time, ElectricCharge)>
    )
    internal func multiplyingByTimeReturnsElectricCharge(
        lhs: ElectricCurrent,
        rhs: Time,
        expected: ElectricCharge
    ) {
        let result: ElectricCharge = lhs * rhs
        let coefficient: Double = result.scale.coefficient.evaluated(as: Double.self)
        let expectedCoefficient: Double = expected.scale.coefficient.evaluated(as: Double.self)
        let constant: Double = result.scale.constant.evaluated(as: Double.self)
        let expectedConstant: Double = expected.scale.constant.evaluated(as: Double.self)
        #expect(abs(coefficient - expectedCoefficient) <= abs(expectedCoefficient) * self.relativeTolerance)
        #expect(constant == expectedConstant)
        #expect(result.symbol == expected.symbol)
    }

    @Test(
        "Dividing by ElectricPotential returns ElectricConductance",
        arguments: [
            (
                .milliampere, .kilovolt,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000)), symbol: "mA/kV")
            ),
            (.ampere, .volt, .init(scale: Scale(), symbol: "A/V")),
            (.kiloampere, .millivolt, .init(scale: Scale(coefficient: 1_000_000), symbol: "kA/mV"))
        ] as Array<(ElectricCurrent, ElectricPotential, ElectricConductance)>
    )
    internal func dividingByElectricPotentialReturnsElectricConductance(
        lhs: ElectricCurrent,
        rhs: ElectricPotential,
        expected: ElectricConductance
    ) {
        let result: ElectricConductance = lhs / rhs
        let coefficient: Double = result.scale.coefficient.evaluated(as: Double.self)
        let expectedCoefficient: Double = expected.scale.coefficient.evaluated(as: Double.self)
        let constant: Double = result.scale.constant.evaluated(as: Double.self)
        let expectedConstant: Double = expected.scale.constant.evaluated(as: Double.self)
        #expect(abs(coefficient - expectedCoefficient) <= abs(expectedCoefficient) * self.relativeTolerance)
        #expect(constant == expectedConstant)
        #expect(result.symbol == expected.symbol)
    }
}
