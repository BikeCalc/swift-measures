// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("CompositeUnit Measure Comparable Tests")
internal struct CompositeUnitMeasureComparableTests {
    internal init() {}

    private static let comparisonArguments: Array<ComparisonArgument<Measure<CompositeUnit>>> = [
        (.init(1, .meter), .init(1, .meter), false, true, false, true),
        (.init(1, .meter), .init(100, .centimeter), false, true, false, true),
        (.init(1, .meter), .init(2, .meter), true, true, false, false),
        (.init(2, .meter), .init(1, .meter), false, false, true, true),
        (.init(1, .foot), .init(1, .meter), true, true, false, false),
        (.init(1, .meter), .init(1, .foot), false, false, true, true),
        (.init(1, .dimensionless), .init(1, .dimensionless), false, true, false, true),
        (.init(1, .dimensionless), .init(2, .dimensionless), true, true, false, false),
        (.init(2, .dimensionless), .init(1, .dimensionless), false, false, true, true),
        (.init(1, .dimensionless), .init(1, .cancelledMeters), false, true, false, true)
    ]

    private static let rangeArguments: [(Measure<CompositeUnit>, Measure<CompositeUnit>, Measure<CompositeUnit>)] = [
        (.init(50, .centimeter), .init(1, .meter), .init(2, .meter)),
        (.init(1, .meter), .init(1, .meter), .init(2, .meter)),
        (.init(150, .centimeter), .init(1, .meter), .init(2, .meter)),
        (.init(2, .meter), .init(1, .meter), .init(2, .meter)),
        (.init(250, .centimeter), .init(1, .meter), .init(2, .meter)),
        (.init(1, .foot), .init(1, .yard), .init(2, .yard)),
        (.init(1, .yard), .init(1, .yard), .init(2, .yard)),
        (.init(5, .foot), .init(1, .yard), .init(2, .yard)),
        (.init(2, .yard), .init(1, .yard), .init(2, .yard)),
        (.init(7, .foot), .init(1, .yard), .init(2, .yard)),
        (.init(0, .dimensionless), .init(1, .dimensionless), .init(2, .dimensionless)),
        (.init(1, .dimensionless), .init(1, .dimensionless), .init(2, .dimensionless)),
        (.init(2, .dimensionless), .init(1, .dimensionless), .init(2, .dimensionless)),
        (.init(3, .dimensionless), .init(1, .dimensionless), .init(2, .dimensionless))
    ]

    @Test(
        "Is less than",
        arguments: Self.comparisonArguments.map { ($0.lhs, $0.rhs, $0.isLess) }
    )
    internal func isLessThan(
        lhs: Measure<CompositeUnit>,
        rhs: Measure<CompositeUnit>,
        isLessExpected: Bool
    ) {
        let lessThanResult: Bool = lhs < rhs
        #expect(lessThanResult == isLessExpected)
        let isLessResult: Bool = lhs.isLess(than: rhs)
        #expect(isLessResult == isLessExpected)
    }

    @Test(
        "Is less than or equal",
        arguments: Self.comparisonArguments.map { ($0.lhs, $0.rhs, $0.isLessThanOrEqual) }
    )
    internal func isLessThanOrEqualTo(
        lhs: Measure<CompositeUnit>,
        rhs: Measure<CompositeUnit>,
        isLessThanOrEqualExpected: Bool
    ) {
        let lessThanOrEqualResult: Bool = lhs <= rhs
        #expect(lessThanOrEqualResult == isLessThanOrEqualExpected)
        let isLessThanOrEqualResult: Bool = lhs.isLessThanOrEqual(to: rhs)
        #expect(isLessThanOrEqualResult == isLessThanOrEqualExpected)
    }

    @Test(
        "Is greater than",
        arguments: Self.comparisonArguments.map { ($0.lhs, $0.rhs, $0.isGreater) }
    )
    internal func isGreaterThan(
        lhs: Measure<CompositeUnit>,
        rhs: Measure<CompositeUnit>,
        isGreaterExpected: Bool
    ) {
        let greaterThanResult: Bool = lhs > rhs
        #expect(greaterThanResult == isGreaterExpected)
        let isGreaterResult: Bool = lhs.isGreater(than: rhs)
        #expect(isGreaterResult == isGreaterExpected)
    }

    @Test(
        "Is greater than or equal",
        arguments: Self.comparisonArguments.map { ($0.lhs, $0.rhs, $0.isGreaterThanOrEqual) }
    )
    internal func isGreaterThanOrEqualTo(
        lhs: Measure<CompositeUnit>,
        rhs: Measure<CompositeUnit>,
        isGreaterThanOrEqualExpected: Bool
    ) {
        let greaterThanOrEqualResult: Bool = lhs >= rhs
        #expect(greaterThanOrEqualResult == isGreaterThanOrEqualExpected)
        let isGreaterThanOrEqualResult: Bool = lhs.isGreaterThanOrEqual(to: rhs)
        #expect(isGreaterThanOrEqualResult == isGreaterThanOrEqualExpected)
    }

    @Test(
        "Is within closed range",
        arguments: Self.rangeArguments
    )
    internal func isWithinClosedRange(
        value: Measure<CompositeUnit>,
        lowerBound: Measure<CompositeUnit>,
        upperBound: Measure<CompositeUnit>
    ) {
        let range: ClosedRange<Measure<CompositeUnit>> = lowerBound ... upperBound
        let result: Bool = value.isWithin(range)
        #expect(result == range.contains(value))
    }

    @Test(
        "Is within bounds",
        arguments: Self.rangeArguments
    )
    internal func isWithinBounds(
        value: Measure<CompositeUnit>,
        lowerBound: Measure<CompositeUnit>,
        upperBound: Measure<CompositeUnit>
    ) {
        let result: Bool = value.isWithin(lowerBound, upperBound) == true
        #expect(result == (value >= lowerBound && value <= upperBound))
    }

    @Test(
        "Is between bounds",
        arguments: Self.rangeArguments
    )
    internal func isBetweenBounds(
        value: Measure<CompositeUnit>,
        lowerBound: Measure<CompositeUnit>,
        upperBound: Measure<CompositeUnit>
    ) {
        let result: Bool = value.isBetween(lowerBound, upperBound) == true
        #expect(result == (value > lowerBound && value < upperBound))
    }
}

// MARK: - NaT

extension CompositeUnitMeasureComparableTests {
    @Test(
        "NaT is unordered",
        arguments: [
            (.nat, .init(1, .meter)),
            (.init(1, .meter), .nat),
            (.nat, .nat),
            (.invalid, .init(1, .meter)),
            (.init(1, .meter), .invalid)
        ] as Array<(Measure<CompositeUnit>, Measure<CompositeUnit>)>
    )
    internal func natIsUnordered(
        lhs: Measure<CompositeUnit>,
        rhs: Measure<CompositeUnit>
    ) {
        let lessThanResult: Bool = lhs < rhs
        #expect(lessThanResult == false)
        let isLessResult: Bool = lhs.isLess(than: rhs)
        #expect(isLessResult == false)
        let lessThanOrEqualResult: Bool = lhs <= rhs
        #expect(lessThanOrEqualResult == false)
        let isLessThanOrEqualResult: Bool = lhs.isLessThanOrEqual(to: rhs)
        #expect(isLessThanOrEqualResult == false)
        let greaterThanResult: Bool = lhs > rhs
        #expect(greaterThanResult == false)
        let isGreaterResult: Bool = lhs.isGreater(than: rhs)
        #expect(isGreaterResult == false)
        let greaterThanOrEqualResult: Bool = lhs >= rhs
        #expect(greaterThanOrEqualResult == false)
        let isGreaterThanOrEqualResult: Bool = lhs.isGreaterThanOrEqual(to: rhs)
        #expect(isGreaterThanOrEqualResult == false)
    }

    @Test("NaT lies outside valid bounds")
    internal func natLiesOutsideBounds() {
        let value: Measure<CompositeUnit> = .nat
        let lowerBound: Measure<CompositeUnit> = .init(0, .meter)
        let upperBound: Measure<CompositeUnit> = .init(2, .meter)
        let isWithinResult: Bool = value.isWithin(lowerBound ... upperBound)
        #expect(isWithinResult == false)
        let isWithinResult2: Bool = value.isWithin(lowerBound, upperBound)
        #expect(isWithinResult2 == false)
        let isBetweenResult: Bool = value.isBetween(lowerBound, upperBound)
        #expect(isBetweenResult == false)
    }
}
