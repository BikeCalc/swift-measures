// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

#if canImport(Foundation)
import Foundation
import Testing

@testable import Measures

@Suite("CompositeUnit Measure Encodable Tests")
internal struct CompositeUnitMeasureEncodableTests {
    internal init() {}

    @Test(
        "Encode to JSON succeeds",
        arguments: [
            (
                .init(1, .meter),
                """
                {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":1,"cons":0}},\
                "symbol":"m"}}],\
                "value":1}
                """
            ),
            (
                .init(100, .centimeter),
                """
                {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":{"quot":{"divd":1,\
                "divr":{"pow":{"base":10,"exp":2}}}},"cons":0}},"symbol":"cm"}}],"value":100}
                """
            ),
            (
                .init(1_000, .millimeter),
                """
                {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":{"quot":{"divd":1,\
                "divr":{"pow":{"base":10,"exp":3}}}},"cons":0}},"symbol":"mm"}}],"value":1000}
                """
            ),
            (.init(1, .dimensionless), #"{"unit":[],"value":1}"#),
            (
                .init(20, CompositeUnit(ThermodynamicTemperature.celsius)),
                """
                {"unit":[{"exponent":1,"unit":{"dimension":{"thermodynamic_temperature":1},"scale":{"aff":{"coef":1,\
                "cons":{"quot":{"divd":27315,"divr":100}}}},"symbol":"°C"}}],"value":20}
                """
            ),
            (
                .init(10, CompositeUnit(Length.inch) / CompositeUnit(Time.minute)),
                """
                {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":{"quot":{"divd":127,\
                "divr":5000}},"cons":0}},"symbol":"in"}},{"exponent":-1,"unit":{"dimension":{"time":1},\
                "scale":{"aff":{"coef":60,"cons":0}},"symbol":"min"}}],"value":10}
                """
            )
        ] as Array<(Measure<CompositeUnit>, String)>
    )
    internal func encodeToJSONSucceeds(
        value: Measure<CompositeUnit>,
        json: String
    ) throws {
        let encoder: JSONEncoder = .init()
        encoder.outputFormatting = .sortedKeys
        let result: Data = try encoder.encode(value)
        let expected: Data = try #require(json.data(using: .utf8))
        #expect(result == expected)
        let decoded: Measure<CompositeUnit> = try JSONDecoder().decode(
            Measure<CompositeUnit>.self,
            from: result
        )
        #expect(decoded == value)
    }
}

// MARK: - NaT

extension CompositeUnitMeasureEncodableTests {
    @Test(
        "Default JSON encoding rejects NaT",
        arguments: [
            .nat,
            .init(Double.nan, .meter),
            .init(Double.infinity, .meter),
            .init(Double.negativeInfinity, .meter)
        ] as Array<Measure<CompositeUnit>>
    )
    internal func defaultJSONEncodingRejectsNaT(value: Measure<CompositeUnit>) {
        #expect(throws: EncodingError.self) {
            try JSONEncoder().encode(value)
        }
    }

    @Test(
        "Configured JSON encoding preserves NaT representation",
        arguments: [
            (
                .nat,
                """
                {"unit":[{"exponent":1,"unit":{"dimension":{},"scale":{"aff":{"coef":"nan","cons":"nan"}},\
                "symbol":"NaT"}}],\
                "value":"nan"}
                """
            ),
            (
                .init(Double.nan, .meter),
                """
                {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":1,"cons":0}},\
                "symbol":"m"}}],\
                "value":"nan"}
                """
            ),
            (
                .init(Double.infinity, .meter),
                """
                {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":1,"cons":0}},\
                "symbol":"m"}}],\
                "value":"inf"}
                """
            ),
            (
                .init(Double.negativeInfinity, .meter),
                """
                {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":1,"cons":0}},\
                "symbol":"m"}}],\
                "value":"-inf"}
                """
            )
        ] as Array<(Measure<CompositeUnit>, String)>
    )
    internal func configuredJSONEncodingPreservesNaT(
        value: Measure<CompositeUnit>,
        json: String
    ) throws {
        let encoder: JSONEncoder = .init()
        encoder.outputFormatting = .sortedKeys
        encoder.nonConformingFloatEncodingStrategy = .convertToString(
            positiveInfinity: "inf",
            negativeInfinity: "-inf",
            nan: "nan"
        )
        let result: Data = try encoder.encode(value)
        let expected: Data = try #require(json.data(using: .utf8))
        #expect(result == expected)
    }
}
#endif
