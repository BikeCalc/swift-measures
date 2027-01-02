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

@Suite("Length Measure Encodable Tests")
internal struct LengthMeasureEncodableTests {
    internal init() {}

    @Test(
        "Encode to JSON succeeds",
        arguments: [
            (.init(1, .meter), #"{"unit":{"scale":{"aff":{"coef":1,"cons":0}},"symbol":"m"},"value":1}"#),
            (
                .init(100, .centimeter),
                """
                {"unit":{"scale":{"aff":{"coef":{"quot":{"divd":1,"divr":{"pow":{"base":10,"exp":2}}}},"cons":0}},\
                "symbol":"cm"},"value":100}
                """
            ),
            (
                .init(-2, .yard),
                """
                {"unit":{"scale":{"aff":{"coef":{"prod":{"muld":{"quot":{"divd":127,"divr":5000}},"mulr":36}},\
                "cons":0}},\
                "symbol":"yd"},"value":-2}
                """
            )
        ] as Array<(Measure<Length>, String)>
    )
    internal func encodeToJSONSucceeds(
        value: Measure<Length>,
        json: String
    ) throws {
        let encoder: JSONEncoder = .init()
        encoder.outputFormatting = .sortedKeys
        let result: Data = try encoder.encode(value)
        let expected: Data = try #require(json.data(using: .utf8))
        #expect(result == expected)
    }
}

// MARK: - NaT

extension LengthMeasureEncodableTests {
    @Test(
        "Default JSON encoding rejects NaT",
        arguments: [
            .nat,
            .init(Double.nan, .meter),
            .init(Double.infinity, .meter),
            .init(Double.negativeInfinity, .meter)
        ] as Array<Measure<Length>>
    )
    internal func defaultJSONEncodingRejectsNaT(value: Measure<Length>) {
        #expect(throws: EncodingError.self) {
            try JSONEncoder().encode(value)
        }
    }

    @Test(
        "Configured JSON encoding preserves NaT representation",
        arguments: [
            (
                .nat,
                #"{"unit":{"scale":{"aff":{"coef":"nan","cons":"nan"}},"symbol":"NaT"},"value":"nan"}"#
            ),
            (
                .init(Double.nan, .meter),
                #"{"unit":{"scale":{"aff":{"coef":1,"cons":0}},"symbol":"m"},"value":"nan"}"#
            ),
            (
                .init(Double.infinity, .meter),
                #"{"unit":{"scale":{"aff":{"coef":1,"cons":0}},"symbol":"m"},"value":"inf"}"#
            ),
            (
                .init(Double.negativeInfinity, .meter),
                #"{"unit":{"scale":{"aff":{"coef":1,"cons":0}},"symbol":"m"},"value":"-inf"}"#
            )
        ] as Array<(Measure<Length>, String)>
    )
    internal func configuredJSONEncodingPreservesNaT(
        value: Measure<Length>,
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
