// This source file is part of the Measures open source project
//
// Copyright (c) 2021-2026 A. H. de Quatre Ltd. and the Measures project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See LICENSE.md for license information
// See CONTRIBUTORS.txt for the list of Measures project authors

import SwiftSyntax

extension DeclGroupSyntax {
    /// Returns a boolean value indicating whether the declaration contains an initializer with the given labels.
    ///
    /// - Parameter labels: The argument labels in declaration order.
    /// - Returns: A boolean value indicating whether an initializer matches the labels.
    internal func hasInitializer(labels: Array<String>) -> Bool {
        return self.memberBlock.members.contains { member in
            guard let initializer: InitializerDeclSyntax = member.decl.as(InitializerDeclSyntax.self) else {
                return false
            }

            let parameters: FunctionParameterListSyntax = initializer.signature.parameterClause.parameters
            return parameters.map(\.firstName.text) == labels
        }
    }

    /// The names of the static properties declared directly by this declaration.
    internal var staticPropertyNames: Set<String> {
        return self.memberBlock.members.reduce(into: Set<String>()) { result, member in
            guard let variable: VariableDeclSyntax = member.decl.as(VariableDeclSyntax.self),
                variable.modifiers.contains(where: { $0.name.text == "static" }) == true
            else {
                return
            }

            for binding in variable.bindings {
                guard let identifier: IdentifierPatternSyntax = binding.pattern.as(IdentifierPatternSyntax.self) else {
                    continue
                }

                result.insert(identifier.identifier.text)
            }
        }
    }

    /// Returns the first attached macro that declares a unit with the given name.
    ///
    /// When multiple unit macros declare the same unprefixed unit, the first macro owns its generation.
    ///
    /// - Parameter name: The unprefixed unit name.
    /// - Returns: The name of the owning macro, or `nil` when no matching macro is attached.
    internal func unitMacroOwner(named name: String) -> String? {
        for element in self.attributes {
            guard case .attribute(let attribute) = element else {
                continue
            }

            guard case .argumentList(let arguments) = attribute.arguments,
                arguments.first?.expression.stringLiteralValue == name
            else {
                continue
            }

            return attribute.attributeName.trimmedDescription
        }

        return nil
    }
}
