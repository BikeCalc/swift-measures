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

@Suite("Converted Length Measure Decodable Tests")
internal struct ConvertedLengthMeasureDecodableTests {
    internal init() {}

    @Test(
        "Decode from JSON succeeds",
        arguments: [
            (#"{"unit":{"scale":{"aff":{"coef":1,"cons":0}},"symbol":"m"},"value":1}"#, .init(1, .meter)),
            (
                """
                {"unit":{"scale":{"aff":{"coef":{"quot":{"divd":1,"divr":{"pow":{"base":10,"exp":2}}}},"cons":0}},\
                "symbol":"cm"},"value":100}
                """, .init(100, .centimeter)
            ),
            (
                """
                {"unit":{"scale":{"aff":{"coef":{"quot":{"divd":1,"divr":{"pow":{"base":10,"exp":3}}}},"cons":0}},\
                "symbol":"mm"},"value":1000}
                """, .init(1_000, .millimeter)
            )
        ] as Array<(String, Measure<Length>)>
    )
    internal func decodeFromJSONSucceeds(
        json: String,
        value: Measure<Length>
    ) throws {
        let data: Data = try #require(json.data(using: .utf8))
        let result: Converted<Length> = try JSONDecoder().decode(
            Converted<Length>.self,
            from: data
        )
        #expect(result.wrappedValue == value)
    }

    @Test(
        "Decode from JSON throws",
        arguments: [
            #"{"value":1}"#,
            #"{"unit":{"scale":{"aff":{"coef":1,"cons":0}},"symbol":"m"}}"#,
            #"{"unit":"m","value":1}"#,
            #"[1,"m"]"#,
            #"true"#
        ] as Array<String>
    )
    internal func decodeFromJSONThrows(json: String) throws {
        let data: Data = try #require(json.data(using: .utf8))
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(
                Converted<Length>.self,
                from: data
            )
        }
    }
}

// MARK: - NaT

extension ConvertedLengthMeasureDecodableTests {
    private static let nonfiniteJSONArguments: Array<String> = [
        #"{"unit":{"scale":{"aff":{"coef":"nan","cons":"nan"}},"symbol":"NaT"},"value":"nan"}"#,
        #"{"unit":{"scale":{"aff":{"coef":1,"cons":0}},"symbol":"m"},"value":"nan"}"#,
        #"{"unit":{"scale":{"aff":{"coef":1,"cons":0}},"symbol":"m"},"value":"inf"}"#,
        #"{"unit":{"scale":{"aff":{"coef":1,"cons":0}},"symbol":"m"},"value":"-inf"}"#
    ]

    @Test(
        "Default JSON decoding rejects nonfinite strings",
        arguments: Self.nonfiniteJSONArguments
    )
    internal func defaultJSONDecodingRejectsNonfiniteStrings(json: String) throws {
        let data: Data = try #require(json.data(using: .utf8))
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(
                Converted<Length>.self,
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
        let result: Converted<Length> = try decoder.decode(
            Converted<Length>.self,
            from: data
        )
        #expect(result.wrappedValue.isNaT == true)
        #expect(result.wrappedValue.value.isNaN == true)
        #expect(result.wrappedValue.unit.scale.coefficient.evaluated(as: Double.self).isNaN == true)
        #expect(result.wrappedValue.unit.scale.constant.evaluated(as: Double.self).isNaN == true)
        #expect(result.wrappedValue.unit.symbol == "NaT")
    }
}
#endif
