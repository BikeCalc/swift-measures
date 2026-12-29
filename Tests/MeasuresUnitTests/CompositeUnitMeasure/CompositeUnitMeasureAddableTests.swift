// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("CompositeUnit Measure Addable Tests")
internal struct CompositeUnitMeasureAddableTests {
    internal init() {}

    private static let additionArguments:
        [(Measure<CompositeUnit>, Measure<CompositeUnit>.Addend, Measure<CompositeUnit>)] = [
            (.init(2.0, .meter), .init(3.0, .meter), .init(5.0, .meter)),
            (.init(3.0, .meter), .init(4.0, .meter), .init(7.0, .meter)),
            (.init(-2.0, .meter), .init(3.0, .meter), .init(1.0, .meter)),
            (.init(-3.0, .meter), .init(-4.0, .meter), .init(-7.0, .meter)),
            (.init(0.5, .meter), .init(1.5, .meter), .init(2.0, .meter)),
            (.init(1.5, .meter), .init(2.5, .meter), .init(4.0, .meter)),
            (.init(-0.5, .meter), .init(1.5, .meter), .init(1.0, .meter)),
            (.init(-1.5, .meter), .init(-2.5, .meter), .init(-4.0, .meter)),
            (.init(2.0, .meter), .init(300.0, .centimeter), .init(5.0, .meter)),
            (.init(200.0, .centimeter), .init(3.0, .meter), .init(500.0, .centimeter)),
            (.init(-2.0, .meter), .init(300.0, .centimeter), .init(1.0, .meter)),
            (.init(-200.0, .centimeter), .init(3.0, .meter), .init(100.0, .centimeter)),
            (.init(2.0, .dimensionless), .init(3.0, .dimensionless), .init(5.0, .dimensionless)),
            (.init(3.0, .dimensionless), .init(4.0, .dimensionless), .init(7.0, .dimensionless)),
            (.init(-2.0, .dimensionless), .init(3.0, .dimensionless), .init(1.0, .dimensionless)),
            (.init(-3.0, .dimensionless), .init(-4.0, .dimensionless), .init(-7.0, .dimensionless))
        ]

    @Test(
        "Addition succeeds",
        arguments: Self.additionArguments
    )
    internal func additionSucceeds(
        augend: Measure<CompositeUnit>,
        addend: Measure<CompositeUnit>.Addend,
        sum: Measure<CompositeUnit>
    ) {
        let result: Measure<CompositeUnit> = augend + addend
        #expect(result == sum)
    }

    @Test(
        "Addition equal succeeds",
        arguments: Self.additionArguments
    )
    internal func additionEqualSucceeds(
        augend: Measure<CompositeUnit>,
        addend: Measure<CompositeUnit>.Addend,
        sum: Measure<CompositeUnit>
    ) {
        var result: Measure<CompositeUnit> = augend
        result += addend
        #expect(result == sum)
    }

    @Test(
        "Adding succeeds",
        arguments: Self.additionArguments
    )
    internal func addingSucceeds(
        augend: Measure<CompositeUnit>,
        addend: Measure<CompositeUnit>.Addend,
        sum: Measure<CompositeUnit>
    ) throws {
        let result: Measure<CompositeUnit> = try augend.adding(addend)
        #expect(result == sum)
    }

    @Test(
        "Add succeeds",
        arguments: Self.additionArguments
    )
    internal func addSucceeds(
        augend: Measure<CompositeUnit>,
        addend: Measure<CompositeUnit>.Addend,
        sum: Measure<CompositeUnit>
    ) throws {
        var result: Measure<CompositeUnit> = augend
        try result.add(addend)
        #expect(result == sum)
    }
}

extension CompositeUnitMeasureAddableTests {
    @Test(
        "Addition is canonically commutative",
        arguments: Self.additionArguments.map { ($0.0, $0.1) }
    )
    internal func additionIsCanonicallyCommutative(
        augend: Measure<CompositeUnit>,
        addend: Measure<CompositeUnit>.Addend
    ) {
        let result: Bool = (augend + addend).isCanonicallyEqual(to: addend + augend)
        #expect(result == true)
    }
}

// MARK: - NaT

extension CompositeUnitMeasureAddableTests {
    @Test(
        "Adding to NaT returns NaT",
        arguments: [
            (.nat, .init(1, .meter)),
            (.nat, .nat),
            (.invalid, .init(1, .meter))
        ] as Array<(Measure<CompositeUnit>, Measure<CompositeUnit>)>
    )
    internal func addingToNaTReturnsNaT(
        augend: Measure<CompositeUnit>,
        addend: Measure<CompositeUnit>
    ) {
        let result: Measure<CompositeUnit> = augend + addend
        #expect(result.isNaT == true)
    }

    @Test(
        "Adding NaT returns NaT",
        arguments: [
            (.init(1, .meter), .nat),
            (.init(1, .meter), .invalid)
        ] as Array<(Measure<CompositeUnit>, Measure<CompositeUnit>)>
    )
    internal func addingNaTReturnsNaT(
        augend: Measure<CompositeUnit>,
        addend: Measure<CompositeUnit>
    ) {
        let result: Measure<CompositeUnit> = augend + addend
        #expect(result.isNaT == true)
    }
}
