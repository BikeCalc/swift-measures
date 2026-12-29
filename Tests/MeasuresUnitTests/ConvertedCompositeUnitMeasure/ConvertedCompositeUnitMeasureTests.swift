// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Testing

@testable import Measures

@Suite("Converted CompositeUnit Measure Tests")
internal struct ConvertedCompositeUnitMeasureTests {
    internal init() {}

    private static let conversionArguments: [(Measure<CompositeUnit>, Measure<CompositeUnit>)] = [
        (.init(1, .meter), .init(1, .meter)),
        (.init(100, .centimeter), .init(1, .meter)),
        (.init(1_000, .millimeter), .init(1, .meter)),
        (.init(10, .decimeter), .init(1, .meter)),
        (.init(0.1, .decameter), .init(1, .meter)),
        (.init(0.01, .hectometer), .init(1, .meter)),
        (.init(0.001, .kilometer), .init(1, .meter)),
        (.init(1_000_000, .micrometer), .init(1, .meter)),
        (.init(1, .dimensionless), .init(1, .dimensionless)),
        (.init(1, .cancelledMeters), .init(1, .dimensionless)),
        (.init(1, .dimensionless), .init(1, .cancelledMeters)),
        (.init(1, .cancelledMeters), .init(1, .cancelledMeters))
    ]

    private static let coherentConversionArguments: [(Measure<CompositeUnit>, Measure<CompositeUnit>)] = [
        (.init(100, .centimeter), .init(1, .meter)),
        (.init(2, CompositeUnit(Time.minute)), .init(120, CompositeUnit(Time.second))),
        (
            .init(0, CompositeUnit(ThermodynamicTemperature.celsius)),
            .init(273.15, CompositeUnit(ThermodynamicTemperature.kelvin))
        ),
        (.init(2, .cancelledMeters), .init(2, .dimensionless))
    ]

    @Test(
        "Initialization converts measures",
        arguments: Self.conversionArguments
    )
    internal func initializationConvertsMeasures(
        value: Measure<CompositeUnit>,
        expected: Measure<CompositeUnit>
    ) {
        @Converted(to: expected.unit) var result: Measure<CompositeUnit> = value
        #expect(result == expected)
    }

    @Test(
        "Assignment converts measures",
        arguments: Self.conversionArguments
    )
    internal func assignmentConvertsMeasures(
        value: Measure<CompositeUnit>,
        expected: Measure<CompositeUnit>
    ) {
        @Converted(to: expected.unit) var result: Measure<CompositeUnit> = .init(0, expected.unit)
        result = value
        #expect(result == expected)
    }

    @Test(
        "Coherent initialization converts measures",
        arguments: Self.coherentConversionArguments
    )
    internal func coherentInitializationConvertsMeasures(
        value: Measure<CompositeUnit>,
        expected: Measure<CompositeUnit>
    ) {
        @Converted(to: .coherent) var result: Measure<CompositeUnit> = value
        #expect(result == expected)
    }

    @Test(
        "Coherent assignment resolves the destination for each dimension",
        arguments: Self.coherentConversionArguments
    )
    internal func coherentAssignmentResolvesDestination(
        value: Measure<CompositeUnit>,
        expected: Measure<CompositeUnit>
    ) {
        @Converted(to: .coherent) var result: Measure<CompositeUnit> = .init(1, .meter)
        result = value
        #expect(result == expected)
        result = .init(200, .centimeter)
        #expect(result == .init(2, .meter))
    }
}
