// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("CompositeUnit Measure Subtractable Tests")
internal struct CompositeUnitMeasureSubtractableTests {
    internal init() {}

    private static let subtractionArguments:
        [(Measure<CompositeUnit>, Measure<CompositeUnit>.Subtrahend, Measure<CompositeUnit>)] = [
            (.init(3.0, .meter), .init(2.0, .meter), .init(1.0, .meter)),
            (.init(5.0, .meter), .init(3.0, .meter), .init(2.0, .meter)),
            (.init(-3.0, .meter), .init(2.0, .meter), .init(-5.0, .meter)),
            (.init(-5.0, .meter), .init(-3.0, .meter), .init(-2.0, .meter)),
            (.init(1.5, .meter), .init(0.5, .meter), .init(1.0, .meter)),
            (.init(3.5, .meter), .init(1.5, .meter), .init(2.0, .meter)),
            (.init(-1.5, .meter), .init(0.5, .meter), .init(-2.0, .meter)),
            (.init(-3.5, .meter), .init(-1.5, .meter), .init(-2.0, .meter)),
            (.init(3.0, .meter), .init(200.0, .centimeter), .init(1.0, .meter)),
            (.init(300.0, .centimeter), .init(2.0, .meter), .init(100.0, .centimeter)),
            (.init(-3.0, .meter), .init(200.0, .centimeter), .init(-5.0, .meter)),
            (.init(-300.0, .centimeter), .init(2.0, .meter), .init(-500.0, .centimeter)),
            (.init(3.0, .dimensionless), .init(2.0, .dimensionless), .init(1.0, .dimensionless)),
            (.init(5.0, .dimensionless), .init(3.0, .dimensionless), .init(2.0, .dimensionless)),
            (.init(-3.0, .dimensionless), .init(2.0, .dimensionless), .init(-5.0, .dimensionless)),
            (.init(-5.0, .dimensionless), .init(-3.0, .dimensionless), .init(-2.0, .dimensionless))
        ]

    @Test(
        "Subtraction succeeds",
        arguments: Self.subtractionArguments
    )
    internal func subtractionSucceeds(
        minuend: Measure<CompositeUnit>,
        subtrahend: Measure<CompositeUnit>.Subtrahend,
        difference: Measure<CompositeUnit>
    ) {
        let result: Measure<CompositeUnit> = minuend - subtrahend
        #expect(result == difference)
    }

    @Test(
        "Subtraction equal succeeds",
        arguments: Self.subtractionArguments
    )
    internal func subtractionEqualSucceeds(
        minuend: Measure<CompositeUnit>,
        subtrahend: Measure<CompositeUnit>.Subtrahend,
        difference: Measure<CompositeUnit>
    ) {
        var result: Measure<CompositeUnit> = minuend
        result -= subtrahend
        #expect(result == difference)
    }

    @Test(
        "Subtracting succeeds",
        arguments: Self.subtractionArguments
    )
    internal func subtractingSucceeds(
        minuend: Measure<CompositeUnit>,
        subtrahend: Measure<CompositeUnit>.Subtrahend,
        difference: Measure<CompositeUnit>
    ) throws {
        let result: Measure<CompositeUnit> = try minuend.subtracting(subtrahend)
        #expect(result == difference)
    }

    @Test(
        "Subtract succeeds",
        arguments: Self.subtractionArguments
    )
    internal func subtractSucceeds(
        minuend: Measure<CompositeUnit>,
        subtrahend: Measure<CompositeUnit>.Subtrahend,
        difference: Measure<CompositeUnit>
    ) throws {
        var result: Measure<CompositeUnit> = minuend
        try result.subtract(subtrahend)
        #expect(result == difference)
    }
}

extension CompositeUnitMeasureSubtractableTests {
    @Test(
        "Subtraction is not canonically commutative",
        arguments: Self.subtractionArguments.map { ($0.0, $0.1) }
    )
    internal func subtractionIsNotCanonicallyCommutative(
        minuend: Measure<CompositeUnit>,
        subtrahend: Measure<CompositeUnit>.Subtrahend
    ) {
        let result: Bool = (minuend - subtrahend).isCanonicallyEqual(to: subtrahend - minuend)
        #expect(result == false)
    }
}

// MARK: - NaT

extension CompositeUnitMeasureSubtractableTests {
    @Test(
        "Subtracting from NaT returns NaT",
        arguments: [
            (.nat, .init(1, .meter)),
            (.nat, .nat),
            (.invalid, .init(1, .meter))
        ] as Array<(Measure<CompositeUnit>, Measure<CompositeUnit>)>
    )
    internal func subtractingFromNaTReturnsNaT(
        minuend: Measure<CompositeUnit>,
        subtrahend: Measure<CompositeUnit>
    ) {
        let result: Measure<CompositeUnit> = minuend - subtrahend
        #expect(result.isNaT == true)
    }

    @Test(
        "Subtracting NaT returns NaT",
        arguments: [
            (.init(1, .meter), .nat),
            (.init(1, .meter), .invalid)
        ] as Array<(Measure<CompositeUnit>, Measure<CompositeUnit>)>
    )
    internal func subtractingNaTReturnsNaT(
        minuend: Measure<CompositeUnit>,
        subtrahend: Measure<CompositeUnit>
    ) {
        let result: Measure<CompositeUnit> = minuend - subtrahend
        #expect(result.isNaT == true)
    }
}
