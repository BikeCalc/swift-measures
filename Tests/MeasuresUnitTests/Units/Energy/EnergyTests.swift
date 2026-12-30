// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("Energy Tests")
internal struct EnergyTests {
    internal init() {}

    private let relativeTolerance: Double = 1e-12

    @Test(
        "Dividing by Mass returns AbsorbedDose",
        arguments: [
            (
                .millijoule, .megagram,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000)), symbol: "mJ/Mg")
            ),
            (.joule, .kilogram, .init(scale: Scale(), symbol: "J/kg")),
            (.kilojoule, .gram, .init(scale: Scale(coefficient: 1_000_000), symbol: "kJ/g"))
        ] as Array<(Energy, Mass, AbsorbedDose)>
    )
    internal func dividingByMassReturnsAbsorbedDose(
        lhs: Energy,
        rhs: Mass,
        expected: AbsorbedDose
    ) {
        let result: AbsorbedDose = lhs / rhs
        let coefficient: Double = result.scale.coefficient.evaluated(as: Double.self)
        let expectedCoefficient: Double = expected.scale.coefficient.evaluated(as: Double.self)
        let constant: Double = result.scale.constant.evaluated(as: Double.self)
        let expectedConstant: Double = expected.scale.constant.evaluated(as: Double.self)
        #expect(abs(coefficient - expectedCoefficient) <= abs(expectedCoefficient) * self.relativeTolerance)
        #expect(constant == expectedConstant)
        #expect(result.symbol == expected.symbol)
    }

    @Test(
        "Dividing by Time returns Power",
        arguments: [
            (
                .millijoule, .kilosecond,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000)), symbol: "mJ/ks")
            ),
            (.joule, .second, .init(scale: Scale(), symbol: "J/s")),
            (.kilojoule, .millisecond, .init(scale: Scale(coefficient: 1_000_000), symbol: "kJ/ms"))
        ] as Array<(Energy, Time, Power)>
    )
    internal func dividingByTimeReturnsPower(
        lhs: Energy,
        rhs: Time,
        expected: Power
    ) {
        let result: Power = lhs / rhs
        let coefficient: Double = result.scale.coefficient.evaluated(as: Double.self)
        let expectedCoefficient: Double = expected.scale.coefficient.evaluated(as: Double.self)
        let constant: Double = result.scale.constant.evaluated(as: Double.self)
        let expectedConstant: Double = expected.scale.constant.evaluated(as: Double.self)
        #expect(abs(coefficient - expectedCoefficient) <= abs(expectedCoefficient) * self.relativeTolerance)
        #expect(constant == expectedConstant)
        #expect(result.symbol == expected.symbol)
    }
}
