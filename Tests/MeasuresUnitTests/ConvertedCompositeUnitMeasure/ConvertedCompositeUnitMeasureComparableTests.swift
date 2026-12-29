// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("Converted CompositeUnit Measure Comparable Tests")
internal struct ConvertedCompositeUnitMeasureComparableTests {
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
        (.init(1, .cancelledMeters), .init(1, .dimensionless), .init(2, .dimensionless)),
        (.init(1.5, .dimensionless), .init(1, .dimensionless), .init(2, .dimensionless)),
        (.init(2, .cancelledMeters), .init(1, .dimensionless), .init(2, .dimensionless))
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
        let lhsWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: lhs,
            to: lhs.unit
        )
        let rhsWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: rhs,
            to: rhs.unit
        )
        let lessThanResult: Bool = lhsWrapper < rhsWrapper
        #expect(lessThanResult == isLessExpected)
        let isLessResult: Bool = lhsWrapper.isLess(than: rhsWrapper)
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
        let lhsWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: lhs,
            to: lhs.unit
        )
        let rhsWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: rhs,
            to: rhs.unit
        )
        let lessThanOrEqualResult: Bool = lhsWrapper <= rhsWrapper
        #expect(lessThanOrEqualResult == isLessThanOrEqualExpected)
        let isLessThanOrEqualResult: Bool = lhsWrapper.isLessThanOrEqual(to: rhsWrapper)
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
        let lhsWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: lhs,
            to: lhs.unit
        )
        let rhsWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: rhs,
            to: rhs.unit
        )
        let greaterThanResult: Bool = lhsWrapper > rhsWrapper
        #expect(greaterThanResult == isGreaterExpected)
        let isGreaterResult: Bool = lhsWrapper.isGreater(than: rhsWrapper)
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
        let lhsWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: lhs,
            to: lhs.unit
        )
        let rhsWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: rhs,
            to: rhs.unit
        )
        let greaterThanOrEqualResult: Bool = lhsWrapper >= rhsWrapper
        #expect(greaterThanOrEqualResult == isGreaterThanOrEqualExpected)
        let isGreaterThanOrEqualResult: Bool = lhsWrapper.isGreaterThanOrEqual(to: rhsWrapper)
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
        let valueWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: value,
            to: value.unit
        )
        let lowerBoundWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: lowerBound,
            to: lowerBound.unit
        )
        let upperBoundWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: upperBound,
            to: upperBound.unit
        )
        let range: ClosedRange<Converted<CompositeUnit>> = lowerBoundWrapper ... upperBoundWrapper
        let result: Bool = valueWrapper.isWithin(range)
        #expect(result == range.contains(valueWrapper))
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
        let valueWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: value,
            to: value.unit
        )
        let lowerBoundWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: lowerBound,
            to: lowerBound.unit
        )
        let upperBoundWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: upperBound,
            to: upperBound.unit
        )
        let result: Bool = valueWrapper.isWithin(lowerBoundWrapper, upperBoundWrapper) == true
        #expect(result == (valueWrapper >= lowerBoundWrapper && valueWrapper <= upperBoundWrapper))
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
        let valueWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: value,
            to: value.unit
        )
        let lowerBoundWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: lowerBound,
            to: lowerBound.unit
        )
        let upperBoundWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: upperBound,
            to: upperBound.unit
        )
        let result: Bool = valueWrapper.isBetween(lowerBoundWrapper, upperBoundWrapper) == true
        #expect(result == (valueWrapper > lowerBoundWrapper && valueWrapper < upperBoundWrapper))
    }
}

// MARK: - NaT

extension ConvertedCompositeUnitMeasureComparableTests {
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
        let lhsWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: lhs,
            to: .meter
        )
        let rhsWrapper: Converted<CompositeUnit> = .init(
            wrappedValue: rhs,
            to: .meter
        )
        let lessThanResult: Bool = lhsWrapper < rhsWrapper
        #expect(lessThanResult == false)
        let isLessResult: Bool = lhsWrapper.isLess(than: rhsWrapper)
        #expect(isLessResult == false)
        let lessThanOrEqualResult: Bool = lhsWrapper <= rhsWrapper
        #expect(lessThanOrEqualResult == false)
        let isLessThanOrEqualResult: Bool = lhsWrapper.isLessThanOrEqual(to: rhsWrapper)
        #expect(isLessThanOrEqualResult == false)
        let greaterThanResult: Bool = lhsWrapper > rhsWrapper
        #expect(greaterThanResult == false)
        let isGreaterResult: Bool = lhsWrapper.isGreater(than: rhsWrapper)
        #expect(isGreaterResult == false)
        let greaterThanOrEqualResult: Bool = lhsWrapper >= rhsWrapper
        #expect(greaterThanOrEqualResult == false)
        let isGreaterThanOrEqualResult: Bool = lhsWrapper.isGreaterThanOrEqual(to: rhsWrapper)
        #expect(isGreaterThanOrEqualResult == false)
    }

    @Test("NaT lies outside valid bounds")
    internal func natLiesOutsideBounds() {
        let value: Converted<CompositeUnit> = .init(wrappedValue: .nat, to: .meter)
        let lowerBound: Converted<CompositeUnit> = .init(wrappedValue: .init(0, .meter), to: .meter)
        let upperBound: Converted<CompositeUnit> = .init(wrappedValue: .init(2, .meter), to: .meter)
        let isWithinResult: Bool = value.isWithin(lowerBound ... upperBound)
        #expect(isWithinResult == false)
        let isWithinResult2: Bool = value.isWithin(lowerBound, upperBound)
        #expect(isWithinResult2 == false)
        let isBetweenResult: Bool = value.isBetween(lowerBound, upperBound)
        #expect(isBetweenResult == false)
    }
}
