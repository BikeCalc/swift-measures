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

@Suite("CompositeUnit Canonicalizable Tests")
internal struct CompositeUnitCanonicalizableTests {
    internal init() {}

    private static let canonicalizationArguments: [(CompositeUnit, Array<CompositeUnit.Factor>)] = [
        (.init(Time.second) * .meter * .meter, [.init(Length.meter, 2), .init(Time.second, 1)]),
        (.meter * .init(Time.second) * .meter, [.init(Length.meter, 2), .init(Time.second, 1)]),
        (.meter, [.init(Length.meter, 1)]),
        (.meter * .centimeter, [.init(Length.centimeter, 1), .init(Length.meter, 1)]),
        (.centimeter * .meter, [.init(Length.centimeter, 1), .init(Length.meter, 1)]),
        (.init(Time.second) * .meter, [.init(Length.meter, 1), .init(Time.second, 1)]),
        (.dimensionless, []),
        (.cancelledMeters, [])
    ]

    @Test(
        "Is canonicalizable",
        arguments: Self.canonicalizationArguments.map { $0.0 }
    )
    internal func isCanonicalizable(value: CompositeUnit) {
        #expect(value.isCanonicalizable == true)
    }

    @Test(
        "Is canonicalized",
        arguments: [
            (.init(Time.second) * .meter * .meter, false),
            (.meter * .init(Time.second) * .meter, false),
            (.cancelledMeters, false),
            (.meter, true),
            (.dimensionless, true),
            (.meter * .centimeter, false),
            (.centimeter * .meter, true),
            (.init(Time.second) * .meter, false)
        ] as Array<(CompositeUnit, Bool)>
    )
    internal func isCanonicalized(
        value: CompositeUnit,
        expected: Bool
    ) {
        #expect(value.isCanonicalized == expected)
    }

    @Test(
        "Canonicalization succeeds",
        arguments: Self.canonicalizationArguments
    )
    internal func canonicalizationSucceeds(
        value: CompositeUnit,
        expected: Array<CompositeUnit.Factor>
    ) {
        let result: CompositeUnit = value.canonicalized()
        #expect(result.factors == expected)
    }

    @Test(
        "Canonicalize succeeds",
        arguments: Self.canonicalizationArguments
    )
    internal func canonicalizeSucceeds(
        value: CompositeUnit,
        expected: Array<CompositeUnit.Factor>
    ) {
        var result: CompositeUnit = value
        result.canonicalize()
        #expect(result.factors == expected)
    }

    @Test(
        "Canonicalization is idempotent",
        arguments: Self.canonicalizationArguments.map { $0.0 }
    )
    internal func canonicalizationIsIdempotent(value: CompositeUnit) {
        let result: CompositeUnit = value.canonicalized().canonicalized()
        #expect(result == value.canonicalized())
    }
}

// MARK: - NaT

extension CompositeUnitCanonicalizableTests {
    @Test("NaT is preserved")
    internal func natIsPreserved() {
        let unit: CompositeUnit = Measure<CompositeUnit>.nat.unit
        let result: CompositeUnit = unit.canonicalized()
        #expect(unit.isCanonicalizable == true)
        #expect(result.scale.coefficient.evaluated(as: CompositeUnit.Value.self).isNaN == true)
        #expect(result.scale.constant.evaluated(as: CompositeUnit.Value.self).isNaN == true)
        #expect(result.symbol == unit.symbol)
    }
}

// MARK: - Invalid Scale

extension CompositeUnitCanonicalizableTests {
    @Test("Invalid scales are preserved")
    internal func invalidScalesArePreserved() {
        let unit: CompositeUnit = .init(scale: Scale(coefficient: 0), symbol: "invalid")
        let result: CompositeUnit = unit.canonicalized()
        #expect(unit.isCanonicalizable == true)
        #expect(result == unit)
    }
}
