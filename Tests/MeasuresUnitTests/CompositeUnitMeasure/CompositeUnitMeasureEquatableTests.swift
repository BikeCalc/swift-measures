// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("CompositeUnit Measure Equatable Tests")
internal struct CompositeUnitMeasureEquatableTests {
    internal init() {}

    private static let equalityArguments: [(Measure<CompositeUnit>, Measure<CompositeUnit>, Bool)] = [
        (.init(1, .meter), .init(1, .meter), true),
        (.init(1, .meter), .init(2, .meter), false),
        (.init(1, .meter), .init(100, .centimeter), false),
        (.init(1, .foot), .init(1, .foot), true),
        (.init(1, .foot), .init(2, .foot), false),
        (.init(1, .foot), .init(12, .inch), false),
        (.init(1, .dimensionless), .init(1, .dimensionless), true),
        (.init(1, .dimensionless), .init(2, .dimensionless), false),
        (.init(-1, .dimensionless), .init(-1, .dimensionless), true),
        (.init(1, .dimensionless), .init(1, .cancelledMeters), false)
    ]

    @Test(
        "Equality succeeds",
        arguments: Self.equalityArguments
    )
    internal func equalitySucceeds(
        lhs: Measure<CompositeUnit>,
        rhs: Measure<CompositeUnit>,
        expected: Bool
    ) {
        let result: Bool = lhs == rhs
        #expect(result == expected)
    }

    @Test(
        "Inequality succeeds",
        arguments: Self.equalityArguments
    )
    internal func inequalitySucceeds(
        lhs: Measure<CompositeUnit>,
        rhs: Measure<CompositeUnit>,
        expected: Bool
    ) {
        let result: Bool = lhs != rhs
        #expect(result == !expected)
    }

    @Test(
        "Is equal succeeds",
        arguments: Self.equalityArguments
    )
    internal func isEqualSucceeds(
        lhs: Measure<CompositeUnit>,
        rhs: Measure<CompositeUnit>,
        expected: Bool
    ) {
        let result: Bool = lhs.isEqual(to: rhs)
        #expect(result == expected)
    }

    @Test(
        "Is unequal succeeds",
        arguments: Self.equalityArguments
    )
    internal func isUnequalSucceeds(
        lhs: Measure<CompositeUnit>,
        rhs: Measure<CompositeUnit>,
        expected: Bool
    ) {
        let result: Bool = lhs.isUnequal(to: rhs)
        #expect(result == !expected)
    }
}

// MARK: - NaT

extension CompositeUnitMeasureEquatableTests {
    @Test(
        "NaT is unequal",
        arguments: [
            (.nat, .init(1, .meter)),
            (.init(1, .meter), .nat),
            (.nat, .nat),
            (.invalid, .init(1, .meter)),
            (.init(1, .meter), .invalid)
        ] as Array<(Measure<CompositeUnit>, Measure<CompositeUnit>)>
    )
    internal func natIsUnequal(
        lhs: Measure<CompositeUnit>,
        rhs: Measure<CompositeUnit>
    ) {
        let equalityResult: Bool = lhs == rhs
        #expect(equalityResult == false)
        let inequalityResult: Bool = lhs != rhs
        #expect(inequalityResult == true)
    }
}
