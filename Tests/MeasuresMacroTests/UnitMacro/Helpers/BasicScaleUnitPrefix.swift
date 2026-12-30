// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Measures

@testable import CoreMeasureTypes

internal enum BasicScaleUnitPrefix: String {
    case large
    case none = ""
    case small

    internal var scale: Scale {
        switch self {
        case .large:
            return Scale(coefficient: NumericsExtended.Power(10, 3))
        case .none:
            return Scale()
        case .small:
            return Scale(coefficient: Quotient(1, NumericsExtended.Power(10, 3)))
        }
    }

    internal var symbol: String {
        switch self {
        case .large:
            return "L"
        case .none:
            return ""
        case .small:
            return "S"
        }
    }
}

// MARK: - CaseIterable

extension BasicScaleUnitPrefix: CaseIterable {}

// MARK: - Equatable

extension BasicScaleUnitPrefix: Equatable {}

// MARK: - RawRepresentable

extension BasicScaleUnitPrefix: RawRepresentable {}

// MARK: - UnitPrefix

extension BasicScaleUnitPrefix: UnitPrefix {}
