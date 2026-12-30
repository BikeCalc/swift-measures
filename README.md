![](/Assets/GitHubBanner.png)

# Swift Measures

A Swift package for defining, converting, and composing units of measure.

## Overview

Measures provides strongly typed values and units for physical dimensions. It includes SI base and derived units, metric
and binary prefixes, commonly used customary and imperial units, and dimensional composition for related units such as
area, volume, speed, force, energy, and electrical quantities.

Applications can define domain-specific dimensions by creating a unit type that conforms to `Unit`. Values can then be
represented with `Measure`, converted between compatible units, or converted automatically with `Converted`.

`CompositeUnit` supports units whose physical dimensions are determined at runtime from the seven SI base quantities.
Multiply, divide, or raise measures to integer powers to calculate across dimensions, then convert the result back to a
compatible defined unit. Composite units preserve their factors. Use `canonicalized()` or `@Canonicalized` to combine
matching factors and order their representations.

## Requirements

- Swift 6.4+

Measures is written in Swift and avoids platform-specific APIs where possible.

## Installation

1. Add Measures to the dependencies in your `Package.swift` file:

    ```swift
    let package: Package = .init(
        ...
        dependencies: [
            .package(
                url: "https://github.com/bikecalc/swift-measures.git",
                from: "3.0.0"
            )
        ],
        ...
    )
    ```

2. Add the `Measures` product to the dependencies of the target that will import it. Replace `YourTarget` with the name
   of that target:

    ```swift
    let package: Package = .init(
        ...
        targets: [
            .target(
                name: "YourTarget",
                dependencies: [
                    .product(
                        name: "Measures",
                        package: "swift-measures"
                    )
                ]
            )
        ],
        ...
    )
    ```

3. Import the package in your source code:

    ```swift
    import Measures
    ```

## Demonstration

- Define a unit with a transformation to its reference unit:

  ```swift
  let inch: Length = .init(
      scale: Scale(coefficient: Quotient(127, 5_000)),
      symbol: "in"
  )
  let distance: Measure<Length> = .init(10.0, inch)
  print(distance.converted(to: .meter))
  // Prints "0.254 m"
  ```

  Custom units provide `scale` and `init(scale:symbol:)`. Use `Scale()` for the reference unit and
  `Scale(coefficient:constant:)` to supply a multiplier, an offset, or both. Derived units can reuse the expressions
  in `scale.coefficient` and `scale.constant`. The deprecated `Unit.coefficient` and `Unit.constant` properties
  still expose the evaluated `Double` values. Unit archives preserve the scale expressions and the symbol. For
  example, the inch above encodes as follows.

  ```json
  {"scale":{"coef":{"quot":{"divd":127,"divr":5000}},"cons":0},"symbol":"in"}
  ```

- Keep a `Measure` in one unit while calculating with another:

  ```swift
  @Converted(to: .metersPerSecond) var speed: Measure<Speed> = .init(36, .kilometersPerHour)
  print(speed)
  // Prints "10.0 m/s"

  speed += .init(18, .kilometersPerHour)
  print(speed)
  // Prints "15.0 m/s"

  speed *= 2
  print(speed)
  // Prints "30.0 m/s"

  print(speed.converted(to: .kilometersPerHour))
  // Prints "108.0 km/h"
  ```

  Beyond the operations shown here, `Measure` also supports subtraction, division by a scalar, and comparisons.

- Calculate across dimensions with `CompositeUnit`. Use `@Converted(to: .coherent)` to keep the result expressed in
  coherent SI units:

  ```swift
  let length: Measure<Length> = .init(4, .meter)
  let width: Measure<Length> = .init(300, .centimeter)

  @Converted(to: .coherent) var area: Measure<CompositeUnit> = length * width

  print(area)
  // Prints "12.0 m²"
  ```

- Format a `Measure` using a `Locale` while preserving its unit symbol. `Foundation` formatting is included through
  `Measures` on supported platforms:

  ```swift
  import Foundation
  import Measures

  let measure: Measure<Length> = .init(1_234.5, .meter)
  let formatter: Measure<Length>.FormatStyle = .measure()
  let locale: Locale = .init(identifier: "en_US")

  print(measure.formatted(formatter.locale(locale)))
  // Prints "1,234.5 m"
  ```

## Documentation

You can read more about this package by visiting the
[Documentation](https://bikecalc.github.io/swift-measures/documentation/measures).

## Contributing

Everyone is welcome to contribute to Measures. Please read our
[Contributing Guide](https://github.com/BikeCalc/.github/blob/main/CONTRIBUTING.md) and
[Code of Conduct](https://github.com/BikeCalc/.github/blob/main/CODE_OF_CONDUCT.md).

If you find a bug, please submit a
[Bug Report](https://github.com/bikecalc/swift-measures/issues/new?template=bug-report.yml).
If you would like to suggest a new capability or improvement, please submit a
[Feature Request](https://github.com/bikecalc/swift-measures/issues/new?template=feature-request.yml).

Report security vulnerabilities privately through the repository’s Security tab instead of opening a public issue.

## License

Distributed under Apache License v2.0 with Runtime Library Exception. See the [License](/LICENSE.md) for more
information.
