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

@Suite("CompositeUnit Normalizable Tests")
internal struct CompositeUnitNormalizableTests {
    internal init() {}

    private static let normalizationArguments: [(CompositeUnit, Array<CompositeUnit.Factor>)] = [
        (.init(Time.second) * .meter, [.init(Length.meter, 1), .init(Time.second, 1)]),
        (.meter * .kilometer, [.init(Length.kilometer, 1), .init(Length.meter, 1)]),
        (.meter * .centimeter, [.init(Length.centimeter, 1), .init(Length.meter, 1)]),
        (.meter * (.meter ** -1) * .meter, [.init(Length.meter, -1), .init(Length.meter, 1), .init(Length.meter, 1)]),
        (.meter, [.init(Length.meter, 1)]),
        (.meter * .init(Time.second), [.init(Length.meter, 1), .init(Time.second, 1)]),
        (.centimeter * .meter, [.init(Length.centimeter, 1), .init(Length.meter, 1)]),
        (.cancelledMeters, [.init(Length.meter, -1), .init(Length.meter, 1)]),
        (.dimensionless, [])
    ]

    @Test(
        "Is normalizable",
        arguments: Self.normalizationArguments.map { $0.0 }
    )
    internal func isNormalizable(value: CompositeUnit) {
        #expect(value.isNormalizable == true)
    }

    @Test(
        "Is normalized",
        arguments: [
            (.init(Time.second) * .meter, false),
            (.meter * .kilometer, false),
            (.kilometer * .meter, true),
            (.meter * .centimeter, false),
            (.meter * (.meter ** -1) * .meter, false),
            (.meter, true),
            (.dimensionless, true),
            (.meter * .init(Time.second), true),
            (.centimeter * .meter, true),
            (.cancelledMeters, false)
        ] as Array<(CompositeUnit, Bool)>
    )
    internal func isNormalized(
        value: CompositeUnit,
        expected: Bool
    ) {
        #expect(value.isNormalized == expected)
    }

    @Test(
        "Normalization succeeds",
        arguments: Self.normalizationArguments
    )
    internal func normalizationSucceeds(
        value: CompositeUnit,
        expected: Array<CompositeUnit.Factor>
    ) {
        let result: CompositeUnit = value.normalized()
        #expect(result.factors == expected)
    }

    @Test(
        "Normalize succeeds",
        arguments: Self.normalizationArguments
    )
    internal func normalizeSucceeds(
        value: CompositeUnit,
        expected: Array<CompositeUnit.Factor>
    ) {
        var result: CompositeUnit = value
        result.normalize()
        #expect(result.factors == expected)
    }

    @Test(
        "Normalization is idempotent",
        arguments: Self.normalizationArguments.map { $0.0 }
    )
    internal func normalizationIsIdempotent(value: CompositeUnit) {
        let result: CompositeUnit = value.normalized().normalized()
        #expect(result == value.normalized())
    }
}
