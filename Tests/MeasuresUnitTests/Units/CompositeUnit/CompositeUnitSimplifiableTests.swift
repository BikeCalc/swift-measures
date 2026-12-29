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

@Suite("CompositeUnit Simplifiable Tests")
internal struct CompositeUnitSimplifiableTests {
    internal init() {}

    private static let simplificationArguments: [(CompositeUnit, Array<CompositeUnit.Factor>)] = [
        (.meter * .meter, [.init(Length.meter, 2)]),
        ((.meter ** 3) / .meter, [.init(Length.meter, 2)]),
        (.init(Time.second) * .meter * .init(Time.second), [.init(Time.second, 2), .init(Length.meter, 1)]),
        (.meter, [.init(Length.meter, 1)]),
        (.meter * .centimeter, [.init(Length.meter, 1), .init(Length.centimeter, 1)]),
        (.init(Time.second) * .meter, [.init(Time.second, 1), .init(Length.meter, 1)]),
        (.dimensionless, []),
        (.cancelledMeters, [])
    ]

    @Test(
        "Is simplifiable",
        arguments: Self.simplificationArguments.map { $0.0 }
    )
    internal func isSimplifiable(value: CompositeUnit) {
        #expect(value.isSimplifiable == true)
    }

    @Test(
        "Is simplified",
        arguments: [
            (.meter * .meter, false),
            (.cancelledMeters, false),
            ((.meter ** 3) / .meter, false),
            (.init(Time.second) * .meter * .init(Time.second), false),
            (.meter, true),
            (.dimensionless, true),
            (.meter * .centimeter, true),
            (.init(Time.second) * .meter, true)
        ] as Array<(CompositeUnit, Bool)>
    )
    internal func isSimplified(
        value: CompositeUnit,
        expected: Bool
    ) {
        #expect(value.isSimplified == expected)
    }

    @Test(
        "Simplification succeeds",
        arguments: Self.simplificationArguments
    )
    internal func simplificationSucceeds(
        value: CompositeUnit,
        expected: Array<CompositeUnit.Factor>
    ) {
        let result: CompositeUnit = value.simplified()
        #expect(result.factors == expected)
    }

    @Test(
        "Simplify succeeds",
        arguments: Self.simplificationArguments
    )
    internal func simplifySucceeds(
        value: CompositeUnit,
        expected: Array<CompositeUnit.Factor>
    ) {
        var result: CompositeUnit = value
        result.simplify()
        #expect(result.factors == expected)
    }

    @Test(
        "Simplification is idempotent",
        arguments: Self.simplificationArguments.map { $0.0 }
    )
    internal func simplificationIsIdempotent(value: CompositeUnit) {
        let result: CompositeUnit = value.simplified().simplified()
        #expect(result == value.simplified())
    }
}
