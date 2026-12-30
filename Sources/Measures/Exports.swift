// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

@_exported import AdditionalMeasureUnits
@_exported import CoreMeasureTypes
@_exported import CoreMeasureUnits
@_exported import MeasuresMacro
@_exported import NumericsExtended
// Prefer the physical unit when importing Measures alongside the generic power expression.
@_exported import struct CoreMeasureUnits.Power

#if canImport(Foundation)
@_exported import FoundationIntegration
#endif
