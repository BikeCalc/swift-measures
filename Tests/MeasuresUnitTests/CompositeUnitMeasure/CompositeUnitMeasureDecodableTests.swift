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

@testable import CoreMeasureUnits
@testable import Measures

@Suite("CompositeUnit Measure Decodable Tests")
internal struct CompositeUnitMeasureDecodableTests {
    internal init() {}

    @Test(
        "Decode from JSON succeeds",
        arguments: [
            (
                """
                {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":1,"cons":0}},\
                "symbol":"m"}}],\
                "value":1}
                """,
                .init(1, .meter)
            ),
            (
                """
                {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":{"quot":{"divd":1,\
                "divr":{"pow":{"base":10,"exp":2}}}},"cons":0}},"symbol":"cm"}}],"value":100}
                """,
                .init(100, .centimeter)
            ),
            (
                """
                {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":{"quot":{"divd":1,\
                "divr":{"pow":{"base":10,"exp":3}}}},"cons":0}},"symbol":"mm"}}],"value":1000}
                """,
                .init(1_000, .millimeter)
            ),
            (#"{"unit":[],"value":1}"#, .init(1, .dimensionless)),
            (
                """
                {"unit":[{"exponent":1,"unit":{"dimension":{"thermodynamic_temperature":1},"scale":{"aff":{"coef":1,\
                "cons":{"quot":{"divd":27315,"divr":100}}}},"symbol":"°C"}}],"value":20}
                """,
                .init(20, CompositeUnit(ThermodynamicTemperature.celsius))
            ),
            (
                """
                {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":{"quot":{"divd":127,\
                "divr":5000}},"cons":0}},"symbol":"in"}},{"exponent":-1,"unit":{"dimension":{"time":1},\
                "scale":{"aff":{"coef":60,"cons":0}},"symbol":"min"}}],"value":10}
                """,
                .init(10, CompositeUnit(Length.inch) / CompositeUnit(Time.minute))
            )
        ] as Array<(String, Measure<CompositeUnit>)>
    )
    internal func decodeFromJSONSucceeds(
        json: String,
        value: Measure<CompositeUnit>
    ) throws {
        let data: Data = try #require(json.data(using: .utf8))
        let result: Measure<CompositeUnit> = try JSONDecoder().decode(
            Measure<CompositeUnit>.self,
            from: data
        )
        #expect(result == value)
    }

    @Test(
        "Decode from JSON throws",
        arguments: [
            #"{"unit":[{"exponent":1,"unit":{"coefficient":1,"dimension":{"length":1},"symbol":"m"}}],"value":1}"#,
            #"{"value":1}"#,
            """
            {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":1,"cons":0}},"symbol":"m"}}]}
            """,
            #"{"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"symbol":"m"}}],"value":1}"#,
            """
            {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":1,"cons":0}}}}],"value":1}
            """,
            #"{"unit":[{"exponent":1,"unit":{"scale":{"aff":{"coef":1,"cons":0}},"symbol":"m"}}],"value":1}"#,
            """
            {"unit":[{"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":1,"cons":0}},"symbol":"m"}}],"value":1}
            """,
            #"{"unit":"m","value":1}"#,
            """
            {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":1,"cons":0}},\
            "symbol":"m"}}],\
            "value":"1"}
            """,
            #"[1,"m"]"#,
            #"true"#,
            """
            {"unit":[{"exponent":1,"unit":{"dimension":{"thermodynamic_temperature":1},"scale":{"aff":{"coef":0,\
            "cons":0}},\
            "symbol":"K"}}],"value":1}
            """,
            """
            {"unit":[{"exponent":1,"unit":{"dimension":{"thermodynamic_temperature":1},"scale":{"aff":{"coef":-1,\
            "cons":0}},\
            "symbol":"K"}}],"value":1}
            """,
            """
            {"unit":[{"exponent":2,"unit":{"dimension":{"thermodynamic_temperature":1},"scale":{"aff":{"coef":1,\
            "cons":{"quot":{"divd":27315,"divr":100}}}},"symbol":"K"}}],"value":1}
            """,
            """
            {"unit":[{"exponent":-1,"unit":{"dimension":{"thermodynamic_temperature":1},"scale":{"aff":{"coef":1,\
            "cons":{"quot":{"divd":27315,"divr":100}}}},"symbol":"K"}}],"value":1}
            """,
            """
            {"unit":[{"exponent":1,"unit":{"dimension":{"thermodynamic_temperature":1},"scale":{"aff":{"coef":1,\
            "cons":{"quot":{"divd":27315,"divr":100}}}},"symbol":"K"}},{"exponent":1,"unit":{"dimension":{"length":1},\
            "scale":{"aff":{"coef":1,"cons":0}},"symbol":"m"}}],"value":1}
            """,
            """
            {"unit":[{"exponent":0,"unit":{"dimension":{"thermodynamic_temperature":1},"scale":{"aff":{"coef":0,\
            "cons":0}},\
            "symbol":"K"}}],"value":1}
            """,
            """
            {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":1,"cons":"0"}},\
            "symbol":"m"}}],\
            "value":1}
            """,
            """
            {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":1,"cons":null}},\
            "symbol":"m"}}],\
            "value":1}
            """,
            """
            {"unit":[{"exponent":1,"unit":{"dimension":{"length":"1"},"scale":{"aff":{"coef":1,"cons":0}},\
            "symbol":"m"}}],\
            "value":1}
            """,
            """
            {"unit":[{"exponent":1,"unit":{"dimension":{"length":null},"scale":{"aff":{"coef":1,"cons":0}},\
            "symbol":"m"}}],\
            "value":1}
            """,
            """
            {"unit":[{"exponent":1,"unit":{"dimension":{"length":0.5},"scale":{"aff":{"coef":1,"cons":0}},\
            "symbol":"m"}}],\
            "value":1}
            """
        ] as Array<String>
    )
    internal func decodeFromJSONThrows(json: String) throws {
        let data: Data = try #require(json.data(using: .utf8))
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(
                Measure<CompositeUnit>.self,
                from: data
            )
        }
    }
}

// MARK: - NaT

extension CompositeUnitMeasureDecodableTests {
    @Test(
        "Default JSON decoding rejects nonfinite strings",
        arguments: [
            """
            {"unit":[{"exponent":1,"unit":{"dimension":{},"scale":{"aff":{"coef":"nan","cons":"nan"}},\
            "symbol":"NaT"}}],\
            "value":"nan"}
            """,
            """
            {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":1,"cons":0}},\
            "symbol":"m"}}],\
            "value":"nan"}
            """,
            """
            {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":1,"cons":0}},\
            "symbol":"m"}}],\
            "value":"inf"}
            """,
            """
            {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":1,"cons":0}},\
            "symbol":"m"}}],\
            "value":"-inf"}
            """
        ] as Array<String>
    )
    internal func defaultJSONDecodingRejectsNonfiniteStrings(json: String) throws {
        let data: Data = try #require(json.data(using: .utf8))
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(
                Measure<CompositeUnit>.self,
                from: data
            )
        }
    }

    @Test(
        "Configured JSON decoding preserves NaT representation",
        arguments: [
            (
                """
                {"unit":[{"exponent":1,"unit":{"dimension":{},"scale":{"aff":{"coef":"nan","cons":"nan"}},\
                "symbol":"NaT"}}],\
                "value":"nan"}
                """,
                .nat
            ),
            (
                """
                {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":1,"cons":0}},\
                "symbol":"m"}}],\
                "value":"nan"}
                """,
                .init(Double.nan, .meter)
            ),
            (
                """
                {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":1,"cons":0}},\
                "symbol":"m"}}],\
                "value":"inf"}
                """,
                .init(Double.infinity, .meter)
            ),
            (
                """
                {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":1,"cons":0}},\
                "symbol":"m"}}],\
                "value":"-inf"}
                """,
                .init(Double.negativeInfinity, .meter)
            )
        ] as Array<(String, Measure<CompositeUnit>)>
    )
    internal func configuredJSONDecodingPreservesNaT(
        json: String,
        expected: Measure<CompositeUnit>
    ) throws {
        let data: Data = try #require(json.data(using: .utf8))
        let decoder: JSONDecoder = .init()
        decoder.nonConformingFloatDecodingStrategy = .convertFromString(
            positiveInfinity: "inf",
            negativeInfinity: "-inf",
            nan: "nan"
        )
        let result: Measure<CompositeUnit> = try decoder.decode(
            Measure<CompositeUnit>.self,
            from: data
        )
        #expect(result.isNaT == true)

        if expected.value.isNaN == true {
            #expect(result.value.isNaN == true)
        } else {
            #expect(result.value == expected.value)
        }

        if expected.unit.scale.coefficient.evaluated(as: Double.self).isNaN == true {
            #expect(result.unit.scale.coefficient.evaluated(as: Double.self).isNaN == true)
            #expect(result.unit.scale.constant.evaluated(as: Double.self).isNaN == true)
            #expect(result.unit.symbol == expected.unit.symbol)
        } else {
            #expect(result.unit == expected.unit)
        }

        #expect(result.unit.factors.count == expected.unit.factors.count)
        #expect(result.unit.factors.first?.exponent == expected.unit.factors.first?.exponent)
        #expect(result.unit.dimension == expected.unit.dimension)
    }
}
#endif
