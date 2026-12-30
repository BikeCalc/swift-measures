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

@Suite("CompositeUnit CanonicallyEquatable Tests")
internal struct CompositeUnitCanonicallyEquatableTests {
    internal init() {}

    @Test(
        "Canonical equality succeeds",
        arguments: [
            (.init(Length.nanometer) / .init(Length.nanometer), .dimensionless, true),
            (.dimensionless, .init(Length.nanometer) / .init(Length.nanometer), true),
            (.meter * .centimeter, .centimeter * .meter, true),
            (.meter, .centimeter, false),
            (.meter, .init(Time.second), false),
            (.init(ThermodynamicTemperature.celsius), .init(ThermodynamicTemperature.kelvin), false)
        ] as Array<(CompositeUnit, CompositeUnit, Bool)>
    )
    internal func canonicalEqualitySucceeds(
        lhs: CompositeUnit,
        rhs: CompositeUnit,
        expected: Bool
    ) {
        let result: Bool = lhs.isCanonicallyEqual(to: rhs)
        #expect(result == expected)
    }
}
