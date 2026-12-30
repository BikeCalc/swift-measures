// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import CoreMeasureTypes
import CoreNumericOperators
import NumericsExtended

/// A unit formed from captured unit definitions and signed integer exponents.
///
/// Captured definitions preserve coefficients, constants, symbols, and SI dimensions independently of their original
/// Swift types. The composite coefficient, constant, symbol, and dimension are calculated from these factors.
/// Multiplication, division, and exponentiation preserve factor structure. Call `canonicalized()` to combine matching
/// definitions and order the resulting factors, or use `@Canonicalized` to do so automatically on assignment.
///
/// Symbols are display labels and are never parsed. Separate kilometer and hour factors can cancel against matching
/// factors; a defined speed unit labeled `km/h` remains one factor. Different definitions sharing a symbol remain
/// distinct during simplification. Equality and hashing compare the stored factors, including their order and symbols.
/// Use `isCanonicallyEqual(to:)` to compare the calculated dimension, coefficient, and constant instead.
///
/// A nonzero constant is supported only for a single active factor with exponent one. Unit multiplication and division
/// require zero constants; raising an offset unit permits only powers zero and one. Measure composition first converts
/// values to coherent SI units, applying constants to absolute values before performing arithmetic.
///
/// Encoding stores the factors. Decoding checks their conversion definitions and constant combinations, but does not
/// evaluate the resulting dimension or coefficient. Dimension arithmetic traps on integer overflow; derived
/// coefficients follow ordinary floating-point behavior.
///
/// For example:
///
/// ```swift
/// let speed: CompositeUnit = .init(Length.kilometer) / CompositeUnit(Time.hour)
/// let distance: CompositeUnit = (speed * CompositeUnit(Time.hour)).canonicalized()
///
/// print(distance.symbol)
/// // Prints "km"
/// ```
public struct CompositeUnit {
    /// A snapshot of a defined unit, independent of its concrete Swift type.
    internal struct Definition: Codable, Hashable, Sendable {
        /// The keys used to encode and decode a captured unit.
        private typealias CodingKeys = UnitCodingKeys

        /// The multiplicative scale relative to the coherent SI reference.
        internal let coefficient: CompositeUnit.Value

        /// The additive offset applied after scaling.
        internal let constant: CompositeUnit.Value

        /// The original display label, preserved without parsing.
        internal let symbol: String

        /// The physical dimension of the captured unit.
        internal let dimension: Dimension

        /// Captures an explicit unit definition without interpreting its symbol.
        fileprivate init(
            coefficient: CompositeUnit.Value,
            constant: CompositeUnit.Value,
            symbol: String,
            dimension: Dimension
        ) {
            self.coefficient = coefficient
            self.constant = constant
            self.symbol = symbol
            self.dimension = dimension
        }

        /// Captures the conversion and dimension information of a defined unit.
        ///
        /// - Parameter unit: A defined unit, including a developer-defined unit of an existing dimension.
        fileprivate init<UnitType>(_ unit: UnitType)
        where UnitType: ComposableUnit & DefinedUnit {
            self.coefficient = unit.coefficient
            self.constant = unit.constant
            self.symbol = unit.symbol
            self.dimension = unit.dimension
        }

        /// Decodes a captured unit, restoring omitted constants and dimension exponents as zero.
        ///
        /// - Parameter decoder: The decoder supplying the captured unit.
        /// - Throws: A decoding error if required fields are missing or present fields have invalid types.
        internal init(from decoder: any Decoder) throws {
            let container: KeyedDecodingContainer<Self.CodingKeys> = try decoder.container(
                keyedBy: Self.CodingKeys.self
            )
            self.coefficient = try container.decode(
                CompositeUnit.Value.self,
                forKey: .coefficient
            )
            self.constant = try container.decode(
                CompositeUnit.Value.self,
                forKey: .constant,
                defaultValue: 0
            )
            self.symbol = try container.decode(
                String.self,
                forKey: .symbol
            )
            self.dimension = try container.decode(
                Dimension.self,
                forKey: .dimension
            )
        }

        /// A boolean value indicating whether the conversion values are finite and the coefficient is positive.
        internal var hasValidConversion: Bool {
            return self.coefficient.isFinite == true
                && self.coefficient > 0
                && self.constant.isFinite == true
        }

        /// Encodes a captured unit, omitting zero constants and dimension exponents.
        ///
        /// - Parameter encoder: The encoder receiving the captured unit.
        /// - Throws: An encoding error if a value cannot be encoded.
        internal func encode(to encoder: any Encoder) throws {
            var container: KeyedEncodingContainer<Self.CodingKeys> = encoder.container(keyedBy: Self.CodingKeys.self)
            try container.encode(
                self.coefficient,
                forKey: .coefficient
            )

            if self.constant != 0 {
                try container.encode(
                    self.constant,
                    forKey: .constant
                )
            }

            try container.encode(
                self.symbol,
                forKey: .symbol
            )
            try container.encode(
                self.dimension,
                forKey: .dimension
            )
        }
    }

    /// A unit representation and its signed integer exponent.
    internal struct Factor: Codable, Comparable, Hashable, Sendable {
        /// The complete captured unit used to identify matching factors.
        internal let unit: CompositeUnit.Definition

        /// The signed power applied to the captured unit.
        internal let exponent: Int

        /// Creates a factor from a captured unit and an exponent.
        ///
        /// - Parameters:
        ///   - unit: The complete unit representation used for matching factors.
        ///   - exponent: The power applied to this unit.
        internal init(
            _ unit: CompositeUnit.Definition,
            _ exponent: Int = 1
        ) {
            self.unit = unit
            self.exponent = exponent
        }

        /// Creates a factor by capturing a defined unit and its exponent.
        ///
        /// - Parameters:
        ///   - unit: The defined unit whose conversion parameters, symbol, and dimension are preserved.
        ///   - exponent: The power applied to this unit, defaulting to one.
        internal init<UnitType>(
            _ unit: UnitType,
            _ exponent: Int = 1
        ) where UnitType: ComposableUnit & DefinedUnit {
            self.init(CompositeUnit.Definition(unit), exponent)
        }

        /// The unit's coefficient raised to this factor's exponent.
        internal var raisedCoefficient: CompositeUnit.Value {
            return self.unit.coefficient ** self.exponent
        }

        /// The same unit representation with its exponent negated.
        internal var inverted: Self {
            return .init(self.unit, -self.exponent)
        }

        /// Returns a boolean value indicating whether the value of the first argument is less than that of the second
        /// argument.
        ///
        /// Factors are ordered by SI dimension, coefficient, constant, symbol, and exponent, with dimensionless units
        /// last. This is the normalization order rather than a comparison of physical magnitudes.
        ///
        /// - Parameters:
        ///   - lhs: A value to compare.
        ///   - rhs: Another value to compare.
        /// - Returns: `true` when the first value precedes the second, and `false` otherwise.
        internal static func < (
            _ lhs: Self,
            _ rhs: Self
        ) -> Bool {
            let left: Array<Int> = lhs.unit.dimension.exponents
            let right: Array<Int> = rhs.unit.dimension.exponents
            let leftRank: Int = left.firstIndex(where: { $0 != 0 }) ?? left.count
            let rightRank: Int = right.firstIndex(where: { $0 != 0 }) ?? right.count

            if leftRank != rightRank {
                return leftRank < rightRank
            } else if left != right {
                return left.lexicographicallyPrecedes(right)
            } else if lhs.unit.coefficient != rhs.unit.coefficient {
                return lhs.unit.coefficient < rhs.unit.coefficient
            } else if lhs.unit.constant != rhs.unit.constant {
                return lhs.unit.constant < rhs.unit.constant
            } else if lhs.unit.symbol != rhs.unit.symbol {
                return lhs.unit.symbol < rhs.unit.symbol
            } else {
                return lhs.exponent < rhs.exponent
            }
        }
    }

    /// The complete source of truth; scale, offset, symbol, and dimension are derived from these factors.
    internal let factors: Array<Self.Factor>

    /// Creates a composite unit from one defined unit, retaining its offset.
    ///
    /// Captures conversion parameters, symbol, and dimension without validation or conversion to a coherent SI unit.
    /// Invalid conversion parameters are preserved, matching direct construction from conversion parameters. Measures
    /// using them report `isNaT` as `true` and `isValid` as `false`. Unit composition still requires valid factors.
    ///
    /// - Parameter unit: The defined unit to capture.
    public init<UnitType>(_ unit: UnitType)
    where UnitType: ComposableUnit & DefinedUnit {
        let factor: Self.Factor = .init(unit)
        self.factors = [factor]
    }

    /// Creates a composite unit preserving the supplied factors and their order.
    ///
    /// Offsets are permitted only for a single active factor with exponent one. Simplification and normalization are
    /// explicit operations; construction preserves duplicates and zero exponents. Derived coefficients and dimension
    /// exponents are evaluated only when needed.
    ///
    /// - Parameter factors: The factors to compose. An empty collection represents the dimensionless identity.
    private init(factors: Array<Self.Factor>) {
        let validator: CompositeUnitFactorValidator = .init(factors: factors)
        precondition(
            validator.validate() == true,
            "Factors require finite positive coefficients, finite constants, and valid constant combinations."
        )
        self.factors = factors
    }

    /// Builds the coherent reference using SI base-unit definitions in dimension order.
    internal var coherent: Self {
        return Self(dimension: self.dimension)
    }

    /// Creates a coherent SI reference directly from a physical dimension.
    ///
    /// Only nonzero dimension exponents produce factors. A dimensionless reference has no factors.
    ///
    /// - Parameter dimension: The exponents of the seven base quantities.
    internal init(dimension: Dimension) {
        let factors: Array<Self.Factor> = [
            .init(Length.base, dimension.length),
            .init(Mass.base, dimension.mass),
            .init(Time.base, dimension.time),
            .init(ElectricCurrent.base, dimension.electricCurrent),
            .init(ThermodynamicTemperature.base, dimension.thermodynamicTemperature),
            .init(SubstanceAmount.base, dimension.substanceAmount),
            .init(LuminousIntensity.base, dimension.luminousIntensity)
        ]
        self.init(factors: factors.filter { $0.exponent != 0 })
    }

    /// Multiplies units by combining their structured factors.
    ///
    /// - Parameters:
    ///   - lhs: The first unit, which must have zero offset.
    ///   - rhs: The second unit, which must have zero offset.
    /// - Returns: The composite product, retaining the concatenated factors.
    public static func * (
        _ lhs: Self,
        _ rhs: Self
    ) -> Self {
        precondition(
            lhs.constant == 0 && rhs.constant == 0,
            "Multiplication of units requires zero constants."
        )
        let factors: Array<Self.Factor> = lhs.factors + rhs.factors
        return .init(factors: factors)
    }

    /// Divides units by negating the divisor’s factor exponents.
    ///
    /// - Parameters:
    ///   - lhs: The numerator unit, which must have zero offset.
    ///   - rhs: The denominator unit, which must have zero offset.
    /// - Returns: The composite quotient, retaining the original and inverted factors.
    public static func / (
        _ lhs: Self,
        _ rhs: Self
    ) -> Self {
        precondition(
            lhs.constant == 0 && rhs.constant == 0,
            "Division of units requires zero constants."
        )
        let invertedFactors: Array<Self.Factor> = rhs.factors.map { $0.inverted }
        let factors: Array<Self.Factor> = lhs.factors + invertedFactors
        return .init(factors: factors)
    }

    /// Raises a unit by multiplying its factor exponents.
    ///
    /// - Parameters:
    ///   - lhs: The unit to raise; nonzero offsets permit only exponents zero and one.
    ///   - rhs: The integer exponent.
    /// - Returns: The identity for zero, the original unit for one, or the composite power.
    public static func ** (
        _ lhs: Self,
        _ rhs: Int
    ) -> Self {
        switch rhs {
        case 0:
            return .init(factors: [])
        case 1:
            return lhs
        default:
            precondition(
                lhs.constant == 0,
                "Exponentiation requires a zero constant unless the exponent is zero or one."
            )
            let factors: Array<Self.Factor> = lhs.factors.map { factor in
                return .init(factor.unit, factor.exponent * rhs)
            }
            return .init(factors: factors)
        }
    }
}

// MARK: - Canonicalizable

extension CompositeUnit: Canonicalizable {
    /// A boolean value indicating whether this unit can be converted to its canonicalized representation.
    ///
    /// Already canonical units are included. Normalization only reorders factors, so canonicalization is possible
    /// whenever the factors can be simplified.
    public var isCanonicalizable: Bool {
        return self.isSimplifiable
    }

    /// A boolean value indicating whether factors are nonzero, unique by unit representation, and already in normalized
    /// order.
    ///
    /// This checks whether the stored factors already have the structure produced by `canonicalized()`.
    public var isCanonicalized: Bool {
        return self.isSimplified == true && self.isNormalized == true
    }

    /// Simplifies matching factors and then orders their representations consistently.
    ///
    /// - Returns: The simplified and normalized unit, without conversion to coherent SI units.
    /// - Precondition: `isCanonicalizable` is `true`.
    public func canonicalized() -> Self {
        precondition(
            self.isCanonicalizable == true,
            "The composite unit must be canonicalizable."
        )
        return self.simplified().normalized()
    }
}

// MARK: - CanonicallyEquatable

extension CompositeUnit: CanonicallyEquatable {
    /// Returns a boolean value indicating whether two composite units have the same dimension and conversion.
    ///
    /// Matching factors cancel before their coefficients are evaluated, avoiding rounding from reciprocal products.
    ///
    /// - Parameter other: The composite unit to compare with this unit.
    /// - Returns: `true` if both units can be canonicalized and have matching dimensions, coefficients and constants.
    public func isCanonicallyEqual(to other: Self) -> Bool {
        guard self.isCanonicalizable == true,
            other.isCanonicalizable == true,
            self.isCompatible(with: other) == true
        else {
            return false
        }

        let lhs: Self = self.canonicalized()
        let rhs: Self = other.canonicalized()

        return lhs.coefficient == rhs.coefficient && lhs.constant == rhs.constant
    }
}

// MARK: - ComposableUnit

extension CompositeUnit: ComposableUnit {
    /// Creates a single dimensionless factor with the specified conversion parameters and symbol.
    ///
    /// - Parameters:
    ///   - coefficient: The multiplicative scale relative to the dimensionless reference.
    ///   - constant: The additive offset, defaulting to zero.
    ///   - symbol: The display label for the factor.
    public init(
        coefficient: Self.Value,
        constant: Self.Value = 0,
        symbol: String
    ) {
        let unit: Self.Definition = .init(
            coefficient: coefficient,
            constant: constant,
            symbol: symbol,
            dimension: .init()
        )
        let factor: Self.Factor = .init(unit)
        self.factors = [factor]
    }

    /// The product of the captured coefficients raised to their factor exponents.
    ///
    /// Evaluation follows stored factor order and may overflow or underflow.
    public var coefficient: Self.Value {
        return self.factors.reduce(1) { result, factor in
            // Coherent unit factors have scale one, regardless of their exponent.
            guard factor.unit.coefficient != 1 else {
                return result
            }

            return result * factor.raisedCoefficient
        }
    }

    /// The offset of the single active factor, or zero for an offset-free composition.
    public var constant: Self.Value {
        guard let factor: Self.Factor = self.factors.first(where: { $0.exponent != 0 }), factor.exponent == 1 else {
            return 0
        }
        return factor.unit.constant
    }

    /// The stored factors formatted with multiplication dots and signed superscript exponents.
    public var symbol: String {
        let formatter: CompositeUnitSymbolFormatter = .init(factors: self.factors)
        return formatter.format()
    }

    /// The product of the captured dimensions raised to their factor exponents.
    ///
    /// Integer overflow while combining dimension exponents traps.
    public var dimension: Dimension {
        return self.factors.reduce(Dimension()) { result, factor in
            return result * (factor.unit.dimension ** factor.exponent)
        }
    }

    /// The permitted values on the coherent SI reference scale.
    ///
    /// Pure thermodynamic temperature requires a nonnegative value in kelvins. All other dimensions use the
    /// unrestricted range, including compositions containing temperature with other dimensions.
    public var validRange: ClosedRange<Self.Value> {
        if self.dimension == Dimension(thermodynamicTemperature: 1) {
            return 0 ... .infinity
        } else {
            return .negativeInfinity ... .infinity
        }
    }
}

// MARK: - CustomDebugStringConvertible

extension CompositeUnit: CustomDebugStringConvertible {
    public var debugDescription: String {
        return """
            CompositeUnit(coefficient: \(self.coefficient), constant: \(self.constant), symbol: \
            \(self.symbol.debugDescription), dimension: \(self.dimension))
            """
    }
}

// MARK: - CustomStringConvertible

extension CompositeUnit: CustomStringConvertible {}

// MARK: - Decodable

extension CompositeUnit: Decodable {
    /// Decodes factors and validates their conversion definitions and constant combinations.
    ///
    /// The wire format is simply an array of factors; no redundant aggregate properties are encoded. Factors retain
    /// their order, duplicates, and zero exponents. Omitted constants and dimension entries default to zero;
    /// explicit zeros remain accepted. The single dimensionless NaT factor is also accepted when the
    /// decoder supports its NaN parameters. Derived coefficients and dimensions are not evaluated.
    ///
    /// - Parameter decoder: The decoder supplying the factor array.
    /// - Throws: A decoding error if a factor cannot be decoded, or if the factors describe neither a valid
    ///   composition nor the NaT representation.
    public init(from decoder: any Decoder) throws {
        let container: any SingleValueDecodingContainer = try decoder.singleValueContainer()
        let factors: Array<Self.Factor> = try container.decode(Array<Self.Factor>.self)
        let validator: CompositeUnitFactorValidator = .init(factors: factors)
        let isNaTRepresentation: Bool =
            factors.count == 1
            && factors[0].exponent == 1
            && factors[0].unit.dimension.isDimensionless == true
            && factors[0].unit.coefficient.isNaN == true
            && factors[0].unit.constant.isNaN == true
            && factors[0].unit.symbol == "NaT"

        guard validator.validate() == true || isNaTRepresentation == true else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Factors must describe a valid composition or the dimensionless NaT representation."
            )
        }

        self.factors = factors
    }
}

// MARK: - Encodable

extension CompositeUnit: Encodable {
    /// Encodes the captured unit definitions and their exponents as an array of factors.
    ///
    /// Zero constants and zero dimension entries are omitted. Factor order, duplicates, and zero factor exponents
    /// are preserved, and every factor retains its dimension object even when that object is empty.
    ///
    /// - Parameter encoder: The encoder receiving the factors in their stored order.
    /// - Throws: Any error encountered while encoding the factors.
    public func encode(to encoder: any Encoder) throws {
        var container: any SingleValueEncodingContainer = encoder.singleValueContainer()
        try container.encode(self.factors)
    }
}

// MARK: - Equatable

extension CompositeUnit: Equatable {
    /// Returns a boolean value indicating whether the stored factors match in the same order.
    ///
    /// Each factor's unit definition and exponent must match, including its symbol. No simplification, normalization,
    /// or derived arithmetic is performed. Use `isCanonicallyEqual(to:)` to compare the resulting dimensions and
    /// conversion definitions instead.
    ///
    /// - Parameters:
    ///   - lhs: The first unit to compare.
    ///   - rhs: The second unit to compare.
    /// - Returns: `true` if the stored factor arrays are equal; otherwise, `false`.
    public static func == (
        _ lhs: Self,
        _ rhs: Self
    ) -> Bool {
        return lhs.factors == rhs.factors
    }
}

// MARK: - Hashable

extension CompositeUnit: Hashable {
    /// Hashes the stored factors in their existing order, consistently with structural equality.
    ///
    /// - Parameter hasher: The hasher receiving this unit's factors.
    public func hash(into hasher: inout Hasher) {
        hasher.combine(self.factors)
    }
}

// MARK: - Normalizable

extension CompositeUnit: Normalizable {
    /// A boolean value indicating whether the factors can be placed in normalized order.
    ///
    /// Always returns `true` because reordering preserves the validity of the factor definitions and constants.
    internal var isNormalizable: Bool {
        return true
    }

    /// A boolean value indicating whether the stored factors are already in normalized order, independently of
    /// simplification.
    internal var isNormalized: Bool {
        for (previous, current) in zip(self.factors, self.factors.dropFirst())
        where current < previous {
            return false
        }

        return true
    }

    /// Returns the factors ordered by SI dimension, then by ascending coefficient within the same dimension.
    ///
    /// The first nonzero base dimension determines the group: length, mass, time, electric current, thermodynamic
    /// temperature, substance amount, then luminous intensity. Dimensionless units come last. Different derived
    /// dimensions within a group are ordered lexicographically by their exponent vectors. Equal dimensions and
    /// coefficients are ordered by constant, symbol, then factor exponent. Duplicates and zero exponents are retained.
    /// Reordering floating-point products may introduce rounding differences.
    ///
    /// - Returns: A consistently ordered unit without combining or cancelling factors.
    /// - Precondition: `isNormalizable` is `true`.
    internal func normalized() -> Self {
        precondition(
            self.isNormalizable == true,
            "The composite unit must be normalizable."
        )
        if self.isNormalized == true {
            return self
        }

        return .init(factors: self.factors.sorted())
    }
}

// MARK: - Sendable

extension CompositeUnit: Sendable {}

// MARK: - Simplifiable

extension CompositeUnit: Simplifiable {
    /// A boolean value indicating whether matching factor exponents can be summed without overflow.
    ///
    /// Attempts to build the simplified factors, returning `false` if an intermediate exponent sum overflows.
    internal var isSimplifiable: Bool {
        return self._simplified() != nil
    }

    /// A boolean value indicating whether every factor is nonzero and each unit representation occurs only once.
    internal var isSimplified: Bool {
        var units: Set<Self.Definition> = []

        for factor in self.factors
        where factor.exponent == 0 || units.insert(factor.unit).inserted == false {
            return false
        }

        return true
    }

    /// Combines identical unit representations, removing zero totals while retaining first active appearance order.
    ///
    /// Matching includes dimension, coefficient, constant, and symbol. Distinct custom units sharing a symbol remain
    /// separate. Exponent addition traps on overflow; floating-point scale calculations may round differently.
    ///
    /// - Returns: A composite unit with each surviving representation stored once.
    /// - Precondition: `isSimplifiable` is `true`.
    internal func simplified() -> Self {
        if self.isSimplified == true {
            return self
        }

        guard let factors: Array<Self.Factor> = self._simplified() else {
            preconditionFailure("The composite unit must be simplifiable.")
        }

        return .init(factors: factors)
    }

    /// Combines matching factors while preserving first active appearance order.
    ///
    /// Zero-exponent factors and zero totals are omitted. Exponent sums follow stored order.
    ///
    /// - Returns: The simplified factors, or `nil` if an intermediate exponent sum overflows.
    private func _simplified() -> Array<Self.Factor>? {
        var exponents: Dictionary<Self.Definition, Int> = [:]

        for factor in self.factors
        where factor.exponent != 0 {
            let sum = exponents[factor.unit, default: 0].addingReportingOverflow(factor.exponent)

            guard sum.overflow == false else {
                return nil
            }

            exponents[factor.unit] = sum.partialValue
        }

        var simplifiedFactors: Array<Self.Factor> = []

        for factor in self.factors
        where factor.exponent != 0 {
            guard let exponent: Int = exponents.removeValue(forKey: factor.unit), exponent != 0 else {
                continue
            }

            let simplifiedFactor: Self.Factor = .init(factor.unit, exponent)
            simplifiedFactors.append(simplifiedFactor)
        }

        return simplifiedFactors
    }
}
