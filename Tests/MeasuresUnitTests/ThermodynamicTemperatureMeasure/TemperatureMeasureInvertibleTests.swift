// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("ThermodynamicTemperature Measure Invertible Tests")
internal struct TemperatureMeasureInvertibleTests {
    internal init() {}

    private static let reciprocalArguments: Array<(Measure<ThermodynamicTemperature>, Double?)> = [
        (.init(0.0, .celsius), 1.0 / 273.15),
        (.init(273.15, .kelvin), 1.0 / 273.15),
        (.init(0.0, .kelvin), nil),
        (.init(-273.15, .celsius), nil),
        (.init(-1.0, .kelvin), -1.0)
    ]

    @Test(
        "Reciprocal applies the temperature offset before inversion",
        arguments: Self.reciprocalArguments
    )
    internal func reciprocalUsesCoherentTemperature(
        value: Measure<ThermodynamicTemperature>,
        expected: Double?
    ) {
        let result: Measure<ThermodynamicTemperature>.Reciprocal? = value.reciprocal
        #expect(result?.value == expected)
        #expect(value.isInvertible == (expected != nil))

        if let result {
            #expect(result.unit.dimension == .init(thermodynamicTemperature: -1))
            #expect(result.unit.scale.coefficient.evaluated(as: Double.self) == 1.0)
            #expect(result.unit.scale.constant.evaluated(as: Double.self) == 0.0)
        }
    }

    @Test(
        "Is invertible",
        arguments: Self.reciprocalArguments.map { ($0.0, $0.1 != nil) }
    )
    internal func isInvertible(
        dividend: Measure<ThermodynamicTemperature>,
        expected: Bool
    ) {
        let result: Bool = dividend.isInvertible
        #expect(result == expected)
    }
}
