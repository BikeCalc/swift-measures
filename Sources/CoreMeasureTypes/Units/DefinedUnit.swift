// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import NumericsExtended

/// A unit with an explicit conversion definition and a shared base unit.
///
/// Conformance does not require an SI dimension. Units that support dimensional composition also conform to
/// `ComposableUnit`.
///
/// The default Codable implementations preserve the scale's expressions and the unit's symbol.
/// The concrete unit type supplies the dimension.
public protocol DefinedUnit: Unit {
    /// The shared reference unit through which values of this unit type are converted.
    static var base: Self { get }
}

extension DefinedUnit
where Self: Decodable {
    public init(from decoder: Decoder) throws {
        let container: KeyedDecodingContainer<Self.CodingKeys> = try decoder.container(
            keyedBy: Self.CodingKeys.self
        )
        let scale: Scale = try container.decode(
            Scale.self,
            forKey: .scale
        )
        let symbol: String = try container.decode(
            String.self,
            forKey: .symbol
        )

        self.init(
            scale: scale,
            symbol: symbol
        )
    }
}

extension DefinedUnit
where Self: Encodable {
    public func encode(to encoder: Encoder) throws {
        var container: KeyedEncodingContainer<Self.CodingKeys> = encoder.container(keyedBy: Self.CodingKeys.self)
        try container.encode(
            self.scale,
            forKey: .scale
        )
        try container.encode(
            self.symbol,
            forKey: .symbol
        )
    }
}

extension DefinedUnit
where Self: CustomDebugStringConvertible {
    public var debugDescription: String {
        var fields: Array<String> = [
            "scale: \(String(reflecting: self.scale))",
            "symbol: \(String(reflecting: self.symbol))"
        ]

        if let unit = self as? any ComposableUnit {
            fields.append("dimension: \(String(reflecting: unit.dimension))")
        }

        return "\(Self.self)(\(fields.joined(separator: ", ")))"
    }
}
