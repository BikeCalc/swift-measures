// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("Mass Tests")
internal struct MassTests {
    internal init() {}

    private let relativeTolerance: Double = 1e-12

    @Test(
        "Multiplying by Acceleration returns Force",
        arguments: [
            (
                .gram, .init(scale: Scale(coefficient: Quotient(1, 1_000)), symbol: "mm/s²"),
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000)), symbol: "g·mm/s²")
            ),
            (.kilogram, .meterPerSquareSecond, .init(scale: Scale(), symbol: "kg·m/s²")),
            (
                .megagram, .init(scale: Scale(coefficient: 1_000), symbol: "km/s²"),
                .init(scale: Scale(coefficient: 1_000_000), symbol: "Mg·km/s²")
            )
        ] as Array<(Mass, Acceleration, Force)>
    )
    internal func multiplyingByAccelerationReturnsForce(
        lhs: Mass,
        rhs: Acceleration,
        expected: Force
    ) {
        let result: Force = lhs * rhs
        let coefficient: Double = result.scale.coefficient.evaluated(as: Double.self)
        let expectedCoefficient: Double = expected.scale.coefficient.evaluated(as: Double.self)
        let constant: Double = result.scale.constant.evaluated(as: Double.self)
        let expectedConstant: Double = expected.scale.constant.evaluated(as: Double.self)
        #expect(abs(coefficient - expectedCoefficient) <= abs(expectedCoefficient) * self.relativeTolerance)
        #expect(constant == expectedConstant)
        #expect(result.symbol == expected.symbol)
    }

    @Test(
        "Dividing by Area returns SurfaceDensity",
        arguments: [
            (
                .gram, .squareKilometer,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000_000)), symbol: "g/km²")
            ),
            (.kilogram, .squareMeter, .init(scale: Scale(), symbol: "kg/m²")),
            (
                .megagram, .squareMillimeter,
                .init(scale: Scale(coefficient: 1_000_000_000), symbol: "Mg/mm²")
            )
        ] as Array<(Mass, Area, SurfaceDensity)>
    )
    internal func dividingByAreaReturnsSurfaceDensity(
        lhs: Mass,
        rhs: Area,
        expected: SurfaceDensity
    ) {
        let result: SurfaceDensity = lhs / rhs
        let coefficient: Double = result.scale.coefficient.evaluated(as: Double.self)
        let expectedCoefficient: Double = expected.scale.coefficient.evaluated(as: Double.self)
        let constant: Double = result.scale.constant.evaluated(as: Double.self)
        let expectedConstant: Double = expected.scale.constant.evaluated(as: Double.self)
        #expect(abs(coefficient - expectedCoefficient) <= abs(expectedCoefficient) * self.relativeTolerance)
        #expect(constant == expectedConstant)
        #expect(result.symbol == expected.symbol)
    }

    @Test(
        "Dividing by SubstanceAmount returns MolarMass",
        arguments: [
            (
                .gram, .kilomole,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000)), symbol: "g/kmol")
            ),
            (.kilogram, .mole, .init(scale: Scale(), symbol: "kg/mol")),
            (.megagram, .millimole, .init(scale: Scale(coefficient: 1_000_000), symbol: "Mg/mmol"))
        ] as Array<(Mass, SubstanceAmount, MolarMass)>
    )
    internal func dividingBySubstanceAmountReturnsMolarMass(
        lhs: Mass,
        rhs: SubstanceAmount,
        expected: MolarMass
    ) {
        let result: MolarMass = lhs / rhs
        let coefficient: Double = result.scale.coefficient.evaluated(as: Double.self)
        let expectedCoefficient: Double = expected.scale.coefficient.evaluated(as: Double.self)
        let constant: Double = result.scale.constant.evaluated(as: Double.self)
        let expectedConstant: Double = expected.scale.constant.evaluated(as: Double.self)
        #expect(abs(coefficient - expectedCoefficient) <= abs(expectedCoefficient) * self.relativeTolerance)
        #expect(constant == expectedConstant)
        #expect(result.symbol == expected.symbol)
    }

    @Test(
        "Dividing by Volume returns Concentration",
        arguments: [
            (
                .gram, .cubicKilometer,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000_000_000)), symbol: "g/km³")
            ),
            (.kilogram, .cubicMeter, .init(scale: Scale(), symbol: "kg/m³")),
            (
                .megagram, .cubicMillimeter,
                .init(scale: Scale(coefficient: 1_000_000_000_000), symbol: "Mg/mm³")
            )
        ] as Array<(Mass, Volume, Concentration)>
    )
    internal func dividingByVolumeReturnsConcentration(
        lhs: Mass,
        rhs: Volume,
        expected: Concentration
    ) {
        let result: Concentration = lhs / rhs
        let coefficient: Double = result.scale.coefficient.evaluated(as: Double.self)
        let expectedCoefficient: Double = expected.scale.coefficient.evaluated(as: Double.self)
        let constant: Double = result.scale.constant.evaluated(as: Double.self)
        let expectedConstant: Double = expected.scale.constant.evaluated(as: Double.self)
        #expect(abs(coefficient - expectedCoefficient) <= abs(expectedCoefficient) * self.relativeTolerance)
        #expect(constant == expectedConstant)
        #expect(result.symbol == expected.symbol)
    }
}
