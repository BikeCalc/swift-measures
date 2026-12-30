// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import CoreMeasureUnits
@testable import Measures

@Suite("CompositeUnit Measure Tests")
internal struct CompositeUnitMeasureTests {
    internal init() {}

    private static let multiplicationArguments: [(Measure<CompositeUnit>, Measure<Length>, Measure<CompositeUnit>)] = [
        (
            .init(200, .centimeter),
            .init(3, .meter),
            .init(6, .init(dimension: .init(length: 2)))
        ),
        (
            .init(2, .init(Area.squareMeter)),
            .init(300, .centimeter),
            .init(6, .init(dimension: .init(length: 3)))
        ),
        (
            .init(0, .init(ThermodynamicTemperature.celsius)),
            .init(2, .meter),
            .init(546.3, .init(dimension: .init(length: 1, thermodynamicTemperature: 1)))
        )
    ]

    private static let divisionArguments: [(Measure<CompositeUnit>, Measure<Length>, Measure<CompositeUnit>)] = [
        (
            .init(6, .meter),
            .init(200, .centimeter),
            .init(3, .dimensionless)
        ),
        (
            .init(6, .init(Area.squareMeter)),
            .init(200, .centimeter),
            .init(3, .meter)
        ),
        (
            .init(0, .init(ThermodynamicTemperature.celsius)),
            .init(2, .meter),
            .init(136.575, .init(dimension: .init(length: -1, thermodynamicTemperature: 1)))
        )
    ]

    @Test(
        "Binary integer initialization succeeds",
        arguments: [
            (-2, -2.0),
            (0, 0.0),
            (2, 2.0)
        ] as Array<(Int, Double)>
    )
    internal func binaryIntegerInitializationSucceeds(
        value: Int,
        expected: Double
    ) {
        let measure: Measure<CompositeUnit> = .init(value, .meter)
        #expect(measure.value == expected)
        #expect(measure.unit == .meter)
    }

    @Test(
        "Binary floating-point initialization succeeds",
        arguments: [
            (.init(-1.5), -1.5),
            (.init(0), 0.0),
            (.init(1.5), 1.5)
        ] as Array<(Float, Double)>
    )
    internal func binaryFloatingPointInitializationSucceeds(
        value: Float,
        expected: Double
    ) {
        let measure: Measure<CompositeUnit> = .init(value, .centimeter)
        #expect(measure.value == expected)
        #expect(measure.unit == .centimeter)
    }

    @Test(
        "Multiplication operator composes coherent measures",
        arguments: Self.multiplicationArguments
    )
    internal func multiplicationOperatorComposesCoherentMeasures(
        multiplicand: Measure<CompositeUnit>,
        multiplier: Measure<Length>,
        expected: Measure<CompositeUnit>
    ) {
        let result: Measure<CompositeUnit> = multiplicand * multiplier
        #expect(result.isCanonicallyEqual(to: expected) == true)
        #expect(result.unit.scale.coefficient.evaluated(as: Double.self) == 1)
        #expect(result.unit.scale.constant.evaluated(as: Double.self) == 0)
    }

    @Test(
        "Multiplication method composes coherent measures",
        arguments: Self.multiplicationArguments
    )
    internal func multiplicationMethodComposesCoherentMeasures(
        multiplicand: Measure<CompositeUnit>,
        multiplier: Measure<Length>,
        expected: Measure<CompositeUnit>
    ) throws {
        let result: Measure<CompositeUnit> = try multiplicand.multiplying(by: multiplier)
        #expect(result.isCanonicallyEqual(to: expected) == true)
        #expect(result.unit.scale.coefficient.evaluated(as: Double.self) == 1)
        #expect(result.unit.scale.constant.evaluated(as: Double.self) == 0)
    }

    @Test(
        "Multiplication assignment composes coherent measures",
        arguments: Self.multiplicationArguments
    )
    internal func multiplicationAssignmentComposesCoherentMeasures(
        multiplicand: Measure<CompositeUnit>,
        multiplier: Measure<Length>,
        expected: Measure<CompositeUnit>
    ) {
        var result: Measure<CompositeUnit> = multiplicand
        result *= multiplier
        #expect(result.isCanonicallyEqual(to: expected) == true)
        #expect(result.unit.scale.coefficient.evaluated(as: Double.self) == 1)
        #expect(result.unit.scale.constant.evaluated(as: Double.self) == 0)
    }

    @Test(
        "Multiplication mutating composes coherent measures",
        arguments: Self.multiplicationArguments
    )
    internal func multiplicationMutatingComposesCoherentMeasures(
        multiplicand: Measure<CompositeUnit>,
        multiplier: Measure<Length>,
        expected: Measure<CompositeUnit>
    ) throws {
        var result: Measure<CompositeUnit> = multiplicand
        try result.multiply(by: multiplier)
        #expect(result.isCanonicallyEqual(to: expected) == true)
        #expect(result.unit.scale.coefficient.evaluated(as: Double.self) == 1)
        #expect(result.unit.scale.constant.evaluated(as: Double.self) == 0)
    }

    @Test(
        "Division operator composes coherent measures",
        arguments: Self.divisionArguments
    )
    internal func divisionOperatorComposesCoherentMeasures(
        dividend: Measure<CompositeUnit>,
        divisor: Measure<Length>,
        expected: Measure<CompositeUnit>
    ) {
        let result: Measure<CompositeUnit> = dividend / divisor
        #expect(result.isCanonicallyEqual(to: expected) == true)
        #expect(result.unit.scale.coefficient.evaluated(as: Double.self) == 1)
        #expect(result.unit.scale.constant.evaluated(as: Double.self) == 0)
    }

    @Test(
        "Division method composes coherent measures",
        arguments: Self.divisionArguments
    )
    internal func divisionMethodComposesCoherentMeasures(
        dividend: Measure<CompositeUnit>,
        divisor: Measure<Length>,
        expected: Measure<CompositeUnit>
    ) throws {
        let result: Measure<CompositeUnit> = try dividend.dividing(by: divisor)
        #expect(result.isCanonicallyEqual(to: expected) == true)
        #expect(result.unit.scale.coefficient.evaluated(as: Double.self) == 1)
        #expect(result.unit.scale.constant.evaluated(as: Double.self) == 0)
    }

    @Test(
        "Division assignment composes coherent measures",
        arguments: Self.divisionArguments
    )
    internal func divisionAssignmentComposesCoherentMeasures(
        dividend: Measure<CompositeUnit>,
        divisor: Measure<Length>,
        expected: Measure<CompositeUnit>
    ) {
        var result: Measure<CompositeUnit> = dividend
        result /= divisor
        #expect(result.isCanonicallyEqual(to: expected) == true)
        #expect(result.unit.scale.coefficient.evaluated(as: Double.self) == 1)
        #expect(result.unit.scale.constant.evaluated(as: Double.self) == 0)
    }

    @Test(
        "Division mutating composes coherent measures",
        arguments: Self.divisionArguments
    )
    internal func divisionMutatingComposesCoherentMeasures(
        dividend: Measure<CompositeUnit>,
        divisor: Measure<Length>,
        expected: Measure<CompositeUnit>
    ) throws {
        var result: Measure<CompositeUnit> = dividend
        try result.divide(by: divisor)
        #expect(result.isCanonicallyEqual(to: expected) == true)
        #expect(result.unit.scale.coefficient.evaluated(as: Double.self) == 1)
        #expect(result.unit.scale.constant.evaluated(as: Double.self) == 0)
    }
}

// MARK: - Composition - NaT

extension CompositeUnitMeasureTests {
    private static let natLeftOperandArguments: Array<(Measure<CompositeUnit>, Measure<CompositeUnit>)> = [
        (.nat, .init(1, .meter)),
        (.nat, .nat),
        (.invalid, .init(1, .meter))
    ]

    private static let natRightOperandArguments: Array<(Measure<CompositeUnit>, Measure<CompositeUnit>)> = [
        (.init(1, .meter), .nat),
        (.init(1, .meter), .invalid)
    ]

    @Test(
        "Multiplying a NaT measure returns NaT",
        arguments: Self.natLeftOperandArguments
    )
    internal func multiplyingNaTMeasureReturnsNaT(
        multiplicand: Measure<CompositeUnit>,
        multiplier: Measure<CompositeUnit>
    ) {
        let result: Measure<CompositeUnit> = multiplicand * multiplier
        #expect(result.isNaT == true)
    }

    @Test(
        "Multiplying by a NaT measure returns NaT",
        arguments: Self.natRightOperandArguments
    )
    internal func multiplyingByNaTMeasureReturnsNaT(
        multiplicand: Measure<CompositeUnit>,
        multiplier: Measure<CompositeUnit>
    ) {
        let result: Measure<CompositeUnit> = multiplicand * multiplier
        #expect(result.isNaT == true)
    }

    @Test(
        "Dividing a NaT measure returns NaT",
        arguments: Self.natLeftOperandArguments
    )
    internal func dividingNaTMeasureReturnsNaT(
        dividend: Measure<CompositeUnit>,
        divisor: Measure<CompositeUnit>
    ) {
        let result: Measure<CompositeUnit> = dividend / divisor
        #expect(result.isNaT == true)
    }

    @Test(
        "Dividing by a NaT measure returns NaT",
        arguments: Self.natRightOperandArguments
    )
    internal func dividingByNaTMeasureReturnsNaT(
        dividend: Measure<CompositeUnit>,
        divisor: Measure<CompositeUnit>
    ) {
        let result: Measure<CompositeUnit> = dividend / divisor
        #expect(result.isNaT == true)
    }
}
