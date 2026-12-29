// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("Converted CompositeUnit Measure Equatable Tests")
internal struct ConvertedCompositeUnitMeasureEquatableTests {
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
        (.init(1, .cancelledMeters), .init(1, .cancelledMeters), true),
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
        let lhsWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: lhs,
            to: lhs.unit
        )
        let rhsWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: rhs,
            to: rhs.unit
        )
        let result: Bool = lhsWrapper == rhsWrapper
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
        let lhsWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: lhs,
            to: lhs.unit
        )
        let rhsWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: rhs,
            to: rhs.unit
        )
        let result: Bool = lhsWrapper != rhsWrapper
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
        let lhsWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: lhs,
            to: lhs.unit
        )
        let rhsWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: rhs,
            to: rhs.unit
        )
        let result: Bool = lhsWrapper.isEqual(to: rhsWrapper)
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
        let lhsWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: lhs,
            to: lhs.unit
        )
        let rhsWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: rhs,
            to: rhs.unit
        )
        let result: Bool = lhsWrapper.isUnequal(to: rhsWrapper)
        #expect(result == !expected)
    }
}

// MARK: - NaT

extension ConvertedCompositeUnitMeasureEquatableTests {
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
        let lhsWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: lhs,
            to: .meter
        )
        let rhsWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: rhs,
            to: .meter
        )
        let equalityResult: Bool = lhsWrapper == rhsWrapper
        #expect(equalityResult == false)
        let inequalityResult: Bool = lhsWrapper != rhsWrapper
        #expect(inequalityResult == true)
    }
}
