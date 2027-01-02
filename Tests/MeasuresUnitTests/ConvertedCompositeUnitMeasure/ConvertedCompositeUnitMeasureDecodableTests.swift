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

@Suite("Converted CompositeUnit Measure Decodable Tests")
internal struct ConvertedCompositeUnitMeasureDecodableTests {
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
            (#"{"unit":[],"value":1}"#, .init(1, .dimensionless))
        ] as Array<(String, Measure<CompositeUnit>)>
    )
    internal func decodeFromJSONSucceeds(
        json: String,
        value: Measure<CompositeUnit>
    ) throws {
        let data: Data = try #require(json.data(using: .utf8))
        let result: Converted<CompositeUnit> = try JSONDecoder().decode(
            Converted<CompositeUnit>.self,
            from: data
        )
        #expect(result.wrappedValue == value)
    }

    @Test(
        "Decode from JSON throws",
        arguments: [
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
                Converted<CompositeUnit>.self,
                from: data
            )
        }
    }
}

// MARK: - NaT

extension ConvertedCompositeUnitMeasureDecodableTests {
    private static let nonfiniteJSONArguments: Array<String> = [
        """
        {"unit":[{"exponent":1,"unit":{"dimension":{},"scale":{"aff":{"coef":"nan","cons":"nan"}},"symbol":"NaT"}}],\
        "value":"nan"}
        """,
        """
        {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":1,"cons":0}},"symbol":"m"}}],\
        "value":"nan"}
        """,
        """
        {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":1,"cons":0}},"symbol":"m"}}],\
        "value":"inf"}
        """,
        """
        {"unit":[{"exponent":1,"unit":{"dimension":{"length":1},"scale":{"aff":{"coef":1,"cons":0}},"symbol":"m"}}],\
        "value":"-inf"}
        """
    ]

    @Test(
        "Default JSON decoding rejects nonfinite strings",
        arguments: Self.nonfiniteJSONArguments
    )
    internal func defaultJSONDecodingRejectsNonfiniteStrings(json: String) throws {
        let data: Data = try #require(json.data(using: .utf8))
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(
                Converted<CompositeUnit>.self,
                from: data
            )
        }
    }

    @Test(
        "Configured JSON decoding produces the NaT sentinel",
        arguments: Self.nonfiniteJSONArguments
    )
    internal func configuredJSONDecodingPreservesNaT(json: String) throws {
        let data: Data = try #require(json.data(using: .utf8))
        let decoder: JSONDecoder = .init()
        decoder.nonConformingFloatDecodingStrategy = .convertFromString(
            positiveInfinity: "inf",
            negativeInfinity: "-inf",
            nan: "nan"
        )
        let result: Converted<CompositeUnit> = try decoder.decode(
            Converted<CompositeUnit>.self,
            from: data
        )
        #expect(result.wrappedValue.isNaT == true)
        #expect(result.wrappedValue.value.isNaN == true)
        #expect(result.wrappedValue.unit.scale.coefficient.evaluated(as: Double.self).isNaN == true)
        #expect(result.wrappedValue.unit.scale.constant.evaluated(as: Double.self).isNaN == true)
        #expect(result.wrappedValue.unit.symbol == "NaT")
        #expect(result.wrappedValue.unit.factors.count == 1)
        #expect(result.wrappedValue.unit.factors.first?.exponent == 1)
        #expect(result.wrappedValue.unit.dimension.isDimensionless == true)
    }
}
#endif
