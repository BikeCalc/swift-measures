// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("MagneticFlux Tests")
internal struct MagneticFluxTests {
    internal init() {}

    private let relativeTolerance: Double = 1e-12

    @Test(
        "Dividing by Area returns MagneticFluxDensity",
        arguments: [
            (
                .milliweber, .squareKilometer,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000_000)), symbol: "mWb/km²")
            ),
            (.weber, .squareMeter, .init(scale: Scale(), symbol: "Wb/m²")),
            (
                .kiloweber, .squareMillimeter,
                .init(scale: Scale(coefficient: 1_000_000_000), symbol: "kWb/mm²")
            )
        ] as Array<(MagneticFlux, Area, MagneticFluxDensity)>
    )
    internal func dividingByAreaReturnsMagneticFluxDensity(
        lhs: MagneticFlux,
        rhs: Area,
        expected: MagneticFluxDensity
    ) {
        let result: MagneticFluxDensity = lhs / rhs
        let coefficient: Double = result.scale.coefficient.evaluated(as: Double.self)
        let expectedCoefficient: Double = expected.scale.coefficient.evaluated(as: Double.self)
        let constant: Double = result.scale.constant.evaluated(as: Double.self)
        let expectedConstant: Double = expected.scale.constant.evaluated(as: Double.self)
        #expect(abs(coefficient - expectedCoefficient) <= abs(expectedCoefficient) * self.relativeTolerance)
        #expect(constant == expectedConstant)
        #expect(result.symbol == expected.symbol)
    }

    @Test(
        "Dividing by ElectricCurrent returns ElectricalInductance",
        arguments: [
            (
                .milliweber, .kiloampere,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000)), symbol: "mWb/kA")
            ),
            (.weber, .ampere, .init(scale: Scale(), symbol: "Wb/A")),
            (.kiloweber, .milliampere, .init(scale: Scale(coefficient: 1_000_000), symbol: "kWb/mA"))
        ] as Array<(MagneticFlux, ElectricCurrent, ElectricalInductance)>
    )
    internal func dividingByElectricCurrentReturnsElectricalInductance(
        lhs: MagneticFlux,
        rhs: ElectricCurrent,
        expected: ElectricalInductance
    ) {
        let result: ElectricalInductance = lhs / rhs
        let coefficient: Double = result.scale.coefficient.evaluated(as: Double.self)
        let expectedCoefficient: Double = expected.scale.coefficient.evaluated(as: Double.self)
        let constant: Double = result.scale.constant.evaluated(as: Double.self)
        let expectedConstant: Double = expected.scale.constant.evaluated(as: Double.self)
        #expect(abs(coefficient - expectedCoefficient) <= abs(expectedCoefficient) * self.relativeTolerance)
        #expect(constant == expectedConstant)
        #expect(result.symbol == expected.symbol)
    }
}
