// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("Time Tests")
internal struct TimeTests {
    internal init() {}

    private let relativeTolerance: Double = 1e-12

    @Test(
        "Multiplying by ElectricCurrent returns ElectricCharge",
        arguments: [
            (
                .millisecond, .milliampere,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000)), symbol: "mA·ms")
            ),
            (.second, .ampere, .init(scale: Scale(), symbol: "A·s")),
            (.kilosecond, .kiloampere, .init(scale: Scale(coefficient: 1_000_000), symbol: "kA·ks"))
        ] as Array<(Time, ElectricCurrent, ElectricCharge)>
    )
    internal func multiplyingByElectricCurrentReturnsElectricCharge(
        lhs: Time,
        rhs: ElectricCurrent,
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
        "Multiplying by ElectricPotential returns MagneticFlux",
        arguments: [
            (
                .millisecond, .millivolt,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000)), symbol: "mV·ms")
            ),
            (.second, .volt, .init(scale: Scale(), symbol: "V·s")),
            (.kilosecond, .kilovolt, .init(scale: Scale(coefficient: 1_000_000), symbol: "kV·ks"))
        ] as Array<(Time, ElectricPotential, MagneticFlux)>
    )
    internal func multiplyingByElectricPotentialReturnsMagneticFlux(
        lhs: Time,
        rhs: ElectricPotential,
        expected: MagneticFlux
    ) {
        let result: MagneticFlux = lhs * rhs
        let coefficient: Double = result.scale.coefficient.evaluated(as: Double.self)
        let expectedCoefficient: Double = expected.scale.coefficient.evaluated(as: Double.self)
        let constant: Double = result.scale.constant.evaluated(as: Double.self)
        let expectedConstant: Double = expected.scale.constant.evaluated(as: Double.self)
        #expect(abs(coefficient - expectedCoefficient) <= abs(expectedCoefficient) * self.relativeTolerance)
        #expect(constant == expectedConstant)
        #expect(result.symbol == expected.symbol)
    }

    @Test(
        "Multiplying by Power returns Energy",
        arguments: [
            (
                .millisecond, .milliwatt,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000)), symbol: "mW·ms")
            ),
            (.second, .watt, .init(scale: Scale(), symbol: "W·s")),
            (.kilosecond, .kilowatt, .init(scale: Scale(coefficient: 1_000_000), symbol: "kW·ks"))
        ] as Array<(Time, Power, Energy)>
    )
    internal func multiplyingByPowerReturnsEnergy(
        lhs: Time,
        rhs: Power,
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
}
