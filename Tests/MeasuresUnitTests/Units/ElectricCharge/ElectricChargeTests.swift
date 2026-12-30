// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("ElectricCharge Tests")
internal struct ElectricChargeTests {
    internal init() {}

    private let relativeTolerance: Double = 1e-12

    @Test(
        "Dividing by ElectricPotential returns ElectricalCapacitance",
        arguments: [
            (
                .millicoulomb, .kilovolt,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000)), symbol: "mC/kV")
            ),
            (.coulomb, .volt, .init(scale: Scale(), symbol: "C/V")),
            (.kilocoulomb, .millivolt, .init(scale: Scale(coefficient: 1_000_000), symbol: "kC/mV"))
        ] as Array<(ElectricCharge, ElectricPotential, ElectricalCapacitance)>
    )
    internal func dividingByElectricPotentialReturnsElectricalCapacitance(
        lhs: ElectricCharge,
        rhs: ElectricPotential,
        expected: ElectricalCapacitance
    ) {
        let result: ElectricalCapacitance = lhs / rhs
        let coefficient: Double = result.scale.coefficient.evaluated(as: Double.self)
        let expectedCoefficient: Double = expected.scale.coefficient.evaluated(as: Double.self)
        let constant: Double = result.scale.constant.evaluated(as: Double.self)
        let expectedConstant: Double = expected.scale.constant.evaluated(as: Double.self)
        #expect(abs(coefficient - expectedCoefficient) <= abs(expectedCoefficient) * self.relativeTolerance)
        #expect(constant == expectedConstant)
        #expect(result.symbol == expected.symbol)
    }

    @Test(
        "Dividing by Time returns ElectricCurrent",
        arguments: [
            (
                .millicoulomb, .kilosecond,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000)), symbol: "mC/ks")
            ),
            (.coulomb, .second, .init(scale: Scale(), symbol: "C/s")),
            (.kilocoulomb, .millisecond, .init(scale: Scale(coefficient: 1_000_000), symbol: "kC/ms"))
        ] as Array<(ElectricCharge, Time, ElectricCurrent)>
    )
    internal func dividingByTimeReturnsElectricCurrent(
        lhs: ElectricCharge,
        rhs: Time,
        expected: ElectricCurrent
    ) {
        let result: ElectricCurrent = lhs / rhs
        let coefficient: Double = result.scale.coefficient.evaluated(as: Double.self)
        let expectedCoefficient: Double = expected.scale.coefficient.evaluated(as: Double.self)
        let constant: Double = result.scale.constant.evaluated(as: Double.self)
        let expectedConstant: Double = expected.scale.constant.evaluated(as: Double.self)
        #expect(abs(coefficient - expectedCoefficient) <= abs(expectedCoefficient) * self.relativeTolerance)
        #expect(constant == expectedConstant)
        #expect(result.symbol == expected.symbol)
    }
}
