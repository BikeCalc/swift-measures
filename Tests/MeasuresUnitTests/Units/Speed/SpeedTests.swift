// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("Speed Tests")
internal struct SpeedTests {
    internal init() {}

    private let relativeTolerance: Double = 1e-12

    @Test(
        "Dividing by Time returns Acceleration",
        arguments: [
            (
                .init(scale: Scale(coefficient: Quotient(1, 1_000)), symbol: "mm/s"), .kilosecond,
                .init(scale: Scale(coefficient: Quotient(1, 1_000_000)), symbol: "mm/s/ks")
            ),
            (.metersPerSecond, .second, .init(scale: Scale(), symbol: "m/s/s")),
            (
                .init(scale: Scale(coefficient: 1_000), symbol: "km/s"), .millisecond,
                .init(scale: Scale(coefficient: 1_000_000), symbol: "km/s/ms")
            )
        ] as Array<(Speed, Time, Acceleration)>
    )
    internal func dividingByTimeReturnsAcceleration(
        lhs: Speed,
        rhs: Time,
        expected: Acceleration
    ) {
        let result: Acceleration = lhs / rhs
        let coefficient: Double = result.scale.coefficient.evaluated(as: Double.self)
        let expectedCoefficient: Double = expected.scale.coefficient.evaluated(as: Double.self)
        let constant: Double = result.scale.constant.evaluated(as: Double.self)
        let expectedConstant: Double = expected.scale.constant.evaluated(as: Double.self)
        #expect(abs(coefficient - expectedCoefficient) <= abs(expectedCoefficient) * self.relativeTolerance)
        #expect(constant == expectedConstant)
        #expect(result.symbol == expected.symbol)
    }
}
