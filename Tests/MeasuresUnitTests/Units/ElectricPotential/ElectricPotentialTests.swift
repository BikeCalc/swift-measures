// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("ElectricPotential Tests")
internal struct ElectricPotentialTests {
    internal init() {}

    private let relativeTolerance: Double = 1e-12

    @Test(
        "Multiplying by Time returns MagneticFlux",
        arguments: [
            (
                .millivolt, .millisecond,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000)), symbol: "mV·ms")
            ),
            (.volt, .second, .init(scale: Scale(), symbol: "V·s")),
            (.kilovolt, .kilosecond, .init(scale: Scale(coefficient: 1_000_000), symbol: "kV·ks"))
        ] as Array<(ElectricPotential, Time, MagneticFlux)>
    )
    internal func multiplyingByTimeReturnsMagneticFlux(
        lhs: ElectricPotential,
        rhs: Time,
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
        "Dividing by ElectricCurrent returns ElectricalResistance",
        arguments: [
            (
                .millivolt, .kiloampere,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000)), symbol: "mV/kA")
            ),
            (.volt, .ampere, .init(scale: Scale(), symbol: "V/A")),
            (.kilovolt, .milliampere, .init(scale: Scale(coefficient: 1_000_000), symbol: "kV/mA"))
        ] as Array<(ElectricPotential, ElectricCurrent, ElectricalResistance)>
    )
    internal func dividingByElectricCurrentReturnsElectricalResistance(
        lhs: ElectricPotential,
        rhs: ElectricCurrent,
        expected: ElectricalResistance
    ) {
        let result: ElectricalResistance = lhs / rhs
        let coefficient: Double = result.scale.coefficient.evaluated(as: Double.self)
        let expectedCoefficient: Double = expected.scale.coefficient.evaluated(as: Double.self)
        let constant: Double = result.scale.constant.evaluated(as: Double.self)
        let expectedConstant: Double = expected.scale.constant.evaluated(as: Double.self)
        #expect(abs(coefficient - expectedCoefficient) <= abs(expectedCoefficient) * self.relativeTolerance)
        #expect(constant == expectedConstant)
        #expect(result.symbol == expected.symbol)
    }
}
