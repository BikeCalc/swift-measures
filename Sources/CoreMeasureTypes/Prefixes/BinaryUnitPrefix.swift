// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import NumericsExtended

/// A representation of a binary unit prefix.
@frozen
package enum BinaryUnitPrefix: String {
    /// A prefix that multiplies a unit by 1024⁸.
    case yobi

    /// A prefix that multiplies a unit by 1024⁷.
    case zebi

    /// A prefix that multiplies a unit by 1024⁶.
    case exbi

    /// A prefix that multiplies a unit by 1024⁵.
    case pebi

    /// A prefix that multiplies a unit by 1024⁴.
    case tebi

    /// A prefix that multiplies a unit by 1024³.
    case gibi

    /// A prefix that multiplies a unit by 1024².
    case mebi

    /// A prefix that multiplies a unit by 1024¹.
    case kibi

    /// A prefix that leaves a unit unchanged.
    case none = ""

    /// The transformation from the prefixed unit to its unprefixed unit.
    package var scale: Scale {
        switch self {
        case .yobi:
            return Scale(coefficient: Power(1_024, 8))
        case .zebi:
            return Scale(coefficient: Power(1_024, 7))
        case .exbi:
            return Scale(coefficient: Power(1_024, 6))
        case .pebi:
            return Scale(coefficient: Power(1_024, 5))
        case .tebi:
            return Scale(coefficient: Power(1_024, 4))
        case .gibi:
            return Scale(coefficient: Power(1_024, 3))
        case .mebi:
            return Scale(coefficient: Power(1_024, 2))
        case .kibi:
            return Scale(coefficient: Power(1_024, 1))
        case .none:
            return Scale()
        }
    }

    /// The symbol of this instance.
    package var symbol: String {
        switch self {
        case .yobi:
            return "Yi"
        case .zebi:
            return "Zi"
        case .exbi:
            return "Ei"
        case .pebi:
            return "Pi"
        case .tebi:
            return "Ti"
        case .gibi:
            return "Gi"
        case .mebi:
            return "Mi"
        case .kibi:
            return "Ki"
        case .none:
            return ""
        }
    }
}

// MARK: - CaseIterable

extension BinaryUnitPrefix: CaseIterable {}

// MARK: - Equatable

extension BinaryUnitPrefix: Equatable {
    package static func == (
        _ lhs: Self,
        _ rhs: Self
    ) -> Bool {
        return lhs.rawValue == rhs.rawValue
    }
}

// MARK: - RawRepresentable

extension BinaryUnitPrefix: RawRepresentable {
    package typealias RawValue = String
}

// MARK: - UnitPrefix

extension BinaryUnitPrefix: UnitPrefix {}
