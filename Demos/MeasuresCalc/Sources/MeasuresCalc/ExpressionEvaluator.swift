// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import Measures

/// Evaluates parsed expressions through Measures and checks calculator-specific limits.
internal struct ExpressionEvaluator {
    /// Creates an expression evaluator.
    internal init() {}

    /// Evaluates an expression, preserving source locations on calculation errors.
    ///
    /// - Parameters:
    ///   - expression: The parsed expression to evaluate.
    ///   - variables: The measurements substituted for unknown identifiers.
    /// - Returns: The resulting composite measurement.
    /// - Throws: A calculation error for unresolved identifiers, incompatible units, or invalid arithmetic.
    internal func evaluate(
        _ expression: ParsedExpression,
        variables: Dictionary<String, Measure<CompositeUnit>> = [:]
    ) throws(CalculationError) -> Measure<CompositeUnit> {
        do throws(CalculationError) {
            if self.isUnitExpression(expression) == true {
                return try Measure(1, self.outputUnit(expression)).validated()
            }

            switch expression.kind {
            case .number(let value):
                let unit: CompositeUnit = Measure<CompositeUnit>.scalarUnit
                let measure: Measure<CompositeUnit> = .init(value, unit)
                return try measure.validated()
            case .unit(let unit):
                let measure: Measure<CompositeUnit> = .init(1, unit.unit)
                return try measure.validated()
            case .variable(let name):
                guard let measure: Measure<CompositeUnit> = variables[name] else {
                    throw CalculationError.unknownIdentifier(name)
                }

                return measure
            case .unary(let operation, let operand):
                let measure: Measure<CompositeUnit> = try self.evaluate(
                    operand,
                    variables: variables
                )

                if operation == .negative {
                    return try measure.negated()
                }

                return measure
            case .binary(let operation, let lhs, let rhs):
                let left: Measure<CompositeUnit> = try self.evaluate(
                    lhs,
                    variables: variables
                )

                // Juxtaposition attaches a unit to a numeric value, including its offset.
                if operation == .juxtapose, left.unit.dimension.isDimensionless == true,
                    self.isUnitExpression(rhs) == true
                {
                    let value: Double = left.converted(to: Measure<CompositeUnit>.scalarUnit).value
                    let unit: CompositeUnit = try self.outputUnit(rhs)
                    let measure: Measure<CompositeUnit> = .init(value, unit)
                    return try measure.validated()
                }

                let measure: Measure<CompositeUnit> = try self.evaluate(
                    rhs,
                    variables: variables
                )
                return try left.applying(
                    operation,
                    to: measure
                )
            }
        } catch let error {
            throw CalculationError(
                code: error.code,
                message: error.message,
                span: error.span ?? expression.span
            )
        }
    }

    /// Evaluates a unit expression without treating an offset as a multiplicative scale.
    ///
    /// - Parameter expression: An expression containing units, products, quotients, and integer powers.
    /// - Returns: The composite destination unit.
    /// - Throws: A calculation error for invalid unit syntax, unsupported offset composition, or invalid conversion
    ///   values.
    internal func outputUnit(_ expression: ParsedExpression) throws(CalculationError) -> CompositeUnit {
        let unit: CompositeUnit

        switch expression.kind {
        case .unit(let token):
            unit = token.unit
        case .binary(let operation, let lhs, let rhs):
            let left: CompositeUnit = try self.outputUnit(lhs)

            switch operation {
            case .multiply, .juxtapose, .divide:
                let right: CompositeUnit = try self.outputUnit(rhs)

                guard left.scale.linearity(as: CompositeUnit.Value.self) == .linear,
                    right.scale.linearity(as: CompositeUnit.Value.self) == .linear
                else {
                    throw CalculationError.offsetUnitComposition()
                }

                try Measure<CompositeUnit>.validateComposition(
                    left,
                    right,
                    operation: operation
                )
                unit = operation == .divide ? left / right : left * right
            case .power:
                guard self.isNumericExpression(rhs) == true else {
                    throw CalculationError.invalidOutputUnit()
                }

                let measure: Measure<CompositeUnit> = try self.evaluate(rhs)
                let exponent: Int = try measure.exponent()

                guard exponent == 0 || exponent == 1 || left.scale.linearity(as: CompositeUnit.Value.self) == .linear
                else {
                    throw CalculationError.offsetUnitComposition()
                }

                try Measure<CompositeUnit>.validatePower(
                    left,
                    exponent: exponent
                )
                unit = (left ** exponent)
            default:
                throw CalculationError.invalidOutputUnit()
            }
        default:
            throw CalculationError.invalidOutputUnit()
        }

        try Measure<CompositeUnit>.validateUnit(unit)
        return unit
    }

    /// Returns a boolean value indicating whether an expression contains only supported unit operations.
    ///
    /// - Parameter expression: The expression to inspect.
    /// - Returns: Whether the expression consists of units combined with products, quotients, or numeric powers.
    private func isUnitExpression(_ expression: ParsedExpression) -> Bool {
        switch expression.kind {
        case .unit:
            return true
        case .binary(let operation, let lhs, let rhs):
            switch operation {
            case .multiply, .juxtapose, .divide:
                return self.isUnitExpression(lhs) == true && self.isUnitExpression(rhs) == true
            case .power:
                return self.isUnitExpression(lhs) == true && self.isNumericExpression(rhs) == true
            default:
                return false
            }
        default:
            return false
        }
    }

    /// Returns a boolean value indicating whether an expression contains only numbers and arithmetic.
    ///
    /// - Parameter expression: The expression to inspect.
    /// - Returns: Whether the expression contains no units or unknown identifiers.
    private func isNumericExpression(_ expression: ParsedExpression) -> Bool {
        switch expression.kind {
        case .number:
            return true
        case .unary(_, let operand):
            return self.isNumericExpression(operand)
        case .binary(_, let lhs, let rhs):
            return self.isNumericExpression(lhs) == true && self.isNumericExpression(rhs) == true
        case .unit, .variable:
            return false
        }
    }
}
