// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import NumericsExtended

/// A representation of a metric unit prefix.
@frozen
package enum MetricUnitPrefix: String {
    /// A prefix that multiplies a unit by 1e+30.
    case quetta

    /// A prefix that multiplies a unit by 1e+27.
    case ronna

    /// A prefix that multiplies a unit by 1e+24.
    case yotta

    /// A prefix that multiplies a unit by 1e+21.
    case zetta

    /// A prefix that multiplies a unit by 1e+18.
    case exa

    /// A prefix that multiplies a unit by 1e+15.
    case peta

    /// A prefix that multiplies a unit by 1e+12.
    case tera

    /// A prefix that multiplies a unit by 1e+9.
    case giga

    /// A prefix that multiplies a unit by 1e+6.
    case mega

    /// A prefix that multiplies a unit by 1e+3.
    case kilo

    /// A prefix that multiplies a unit by 1e+2.
    case hecto

    /// A prefix that multiplies a unit by 1e+1.
    case deca

    /// A prefix that leaves a unit unchanged.
    case none = ""

    /// A prefix that multiplies a unit by 1e-1.
    case deci

    /// A prefix that multiplies a unit by 1e-2.
    case centi

    /// A prefix that multiplies a unit by 1e-3.
    case milli

    /// A prefix that multiplies a unit by 1e-6.
    case micro

    /// A prefix that multiplies a unit by 1e-9.
    case nano

    /// A prefix that multiplies a unit by 1e-12.
    case pico

    /// A prefix that multiplies a unit by 1e-15.
    case femto

    /// A prefix that multiplies a unit by 1e-18.
    case atto

    /// A prefix that multiplies a unit by 1e-21.
    case zepto

    /// A prefix that multiplies a unit by 1e-24.
    case yocto

    /// A prefix that multiplies a unit by 1e-27.
    case ronto

    /// A prefix that multiplies a unit by 1e-30.
    case quecto
}

extension MetricUnitPrefix {
    /// The transformation from the prefixed unit to its unprefixed unit.
    package var scale: Scale {
        // Split the largest powers to keep each integer factor exact in Double. For small prefixes, divide once per
        // factor instead of rounding after every division by ten.
        switch self {
        case .quetta:
            return Scale(coefficient: Product(Power(10, 12), Power(10, 18)))
        case .ronna:
            return Scale(coefficient: Product(Power(10, 12), Power(10, 15)))
        case .yotta:
            return Scale(coefficient: Product(Power(10, 12), Power(10, 12)))
        case .zetta:
            return Scale(coefficient: Power(10, 21))
        case .exa:
            return Scale(coefficient: Power(10, 18))
        case .peta:
            return Scale(coefficient: Power(10, 15))
        case .tera:
            return Scale(coefficient: Power(10, 12))
        case .giga:
            return Scale(coefficient: Power(10, 9))
        case .mega:
            return Scale(coefficient: Power(10, 6))
        case .kilo:
            return Scale(coefficient: Power(10, 3))
        case .hecto:
            return Scale(coefficient: Power(10, 2))
        case .deca:
            return Scale(coefficient: Power(10, 1))
        case .none:
            return Scale()
        case .deci:
            return Scale(coefficient: Quotient(1, Power(10, 1)))
        case .centi:
            return Scale(coefficient: Quotient(1, Power(10, 2)))
        case .milli:
            return Scale(coefficient: Quotient(1, Power(10, 3)))
        case .micro:
            return Scale(coefficient: Quotient(1, Power(10, 6)))
        case .nano:
            return Scale(coefficient: Quotient(1, Power(10, 9)))
        case .pico:
            return Scale(coefficient: Quotient(1, Power(10, 12)))
        case .femto:
            return Scale(coefficient: Quotient(1, Power(10, 15)))
        case .atto:
            return Scale(coefficient: Quotient(1, Power(10, 18)))
        case .zepto:
            return Scale(coefficient: Quotient(1, Power(10, 21)))
        case .yocto:
            return Scale(
                coefficient: Product(Quotient(1, Power(10, 12)), Quotient(1, Power(10, 12)))
            )
        case .ronto:
            return Scale(
                coefficient: Product(Quotient(1, Power(10, 12)), Quotient(1, Power(10, 15)))
            )
        case .quecto:
            return Scale(
                coefficient: Product(Quotient(1, Power(10, 12)), Quotient(1, Power(10, 18)))
            )
        }
    }

    /// The symbol of this instance.
    package var symbol: String {
        switch self {
        case .quetta:
            return "Q"
        case .ronna:
            return "R"
        case .yotta:
            return "Y"
        case .zetta:
            return "Z"
        case .exa:
            return "E"
        case .peta:
            return "P"
        case .tera:
            return "T"
        case .giga:
            return "G"
        case .mega:
            return "M"
        case .kilo:
            return "k"
        case .hecto:
            return "h"
        case .deca:
            return "da"
        case .none:
            return ""
        case .deci:
            return "d"
        case .centi:
            return "c"
        case .milli:
            return "m"
        case .micro:
            return "µ"
        case .nano:
            return "n"
        case .pico:
            return "p"
        case .femto:
            return "f"
        case .atto:
            return "a"
        case .zepto:
            return "z"
        case .yocto:
            return "y"
        case .ronto:
            return "r"
        case .quecto:
            return "q"
        }
    }
}

// MARK: - CaseIterable

extension MetricUnitPrefix: CaseIterable {}

// MARK: - Equatable

extension MetricUnitPrefix: Equatable {
    package static func == (
        _ lhs: Self,
        _ rhs: Self
    ) -> Bool {
        return lhs.rawValue == rhs.rawValue
    }
}

// MARK: - RawRepresentable

extension MetricUnitPrefix: RawRepresentable {
    package typealias RawValue = String
}

// MARK: - UnitPrefix

extension MetricUnitPrefix: UnitPrefix {}
