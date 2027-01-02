// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("Power Tests")
internal struct PowerTests {
    internal init() {}

    private let relativeTolerance: Double = 1e-12

    @Test(
        "Multiplying by Time returns Energy",
        arguments: [
            (
                .milliwatt, .millisecond,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000)), symbol: "mW·ms")
            ),
            (.watt, .second, .init(scale: Scale(), symbol: "W·s")),
            (.kilowatt, .kilosecond, .init(scale: Scale(coefficient: 1_000_000), symbol: "kW·ks"))
        ] as Array<(Power, Time, Energy)>
    )
    internal func multiplyingByTimeReturnsEnergy(
        lhs: Power,
        rhs: Time,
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
        "Dividing by ElectricCurrent returns ElectricPotential",
        arguments: [
            (
                .milliwatt, .kiloampere,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000)), symbol: "mW/kA")
            ),
            (.watt, .ampere, .init(scale: Scale(), symbol: "W/A")),
            (.kilowatt, .milliampere, .init(scale: Scale(coefficient: 1_000_000), symbol: "kW/mA"))
        ] as Array<(Power, ElectricCurrent, ElectricPotential)>
    )
    internal func dividingByElectricCurrentReturnsElectricPotential(
        lhs: Power,
        rhs: ElectricCurrent,
        expected: ElectricPotential
    ) {
        let result: ElectricPotential = lhs / rhs
        let coefficient: Double = result.scale.coefficient.evaluated(as: Double.self)
        let expectedCoefficient: Double = expected.scale.coefficient.evaluated(as: Double.self)
        let constant: Double = result.scale.constant.evaluated(as: Double.self)
        let expectedConstant: Double = expected.scale.constant.evaluated(as: Double.self)
        #expect(abs(coefficient - expectedCoefficient) <= abs(expectedCoefficient) * self.relativeTolerance)
        #expect(constant == expectedConstant)
        #expect(result.symbol == expected.symbol)
    }
}
