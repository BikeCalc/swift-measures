# ``Measures``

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

## Topics

### Start Here

- <doc:Installation>
- <doc:PackageArchitecture>
- <doc:FoundationIntegration>

### Articles

- <doc:UnderstandingTheInternationalSystemOfUnits>

### Tutorials

- <doc:/tutorials/TableOfContents>

### Converting Values

- ``/CoreMeasureTypes/Measure``
- ``/CoreMeasureTypes/Converted``
- ``/CoreMeasureTypes/Convertible``

### Validating Values

- ``/CoreMeasureTypes/Validatable``

### Formatting Values

- ``/FoundationIntegration/Formattable``
- ``/FoundationIntegration/MeasureFormatStyle``

### Defining Units

- ``/CoreMeasureTypes/Scale``
- ``/CoreMeasureTypes/Unit``
- ``/CoreMeasureTypes/ComposableUnit``
- ``/CoreMeasureTypes/DefinedUnit``

### Composing Units

- ``/CoreMeasureTypes/Dimension``
- ``/CoreMeasureUnits/CompositeUnit``
- ``/CoreMeasureUnits/CoreMeasureTypes/Measure``
- ``/CoreMeasureUnits/CoreMeasureTypes/Converted``

### Base Units

Dimensions defined by the seven base units of the International System of Units.

- ``/CoreMeasureUnits/ElectricCurrent``
- ``/CoreMeasureUnits/Length``
- ``/CoreMeasureUnits/LuminousIntensity``
- ``/CoreMeasureUnits/Mass``
- ``/CoreMeasureUnits/SubstanceAmount``
- ``/CoreMeasureUnits/ThermodynamicTemperature``
- ``/CoreMeasureUnits/Time``

### Derived Units

Dimensions derived from the base dimensions of the International System of Units.

- ``/CoreMeasureUnits/AbsorbedDose``
- ``/CoreMeasureUnits/Acceleration``
- ``/CoreMeasureUnits/Area``
- ``/CoreMeasureUnits/CatalyticActivity``
- ``/CoreMeasureUnits/Concentration``
- ``/CoreMeasureUnits/ElectricCharge``
- ``/CoreMeasureUnits/ElectricConductance``
- ``/CoreMeasureUnits/ElectricPotential``
- ``/CoreMeasureUnits/ElectricalCapacitance``
- ``/CoreMeasureUnits/ElectricalInductance``
- ``/CoreMeasureUnits/ElectricalResistance``
- ``/CoreMeasureUnits/Energy``
- ``/CoreMeasureUnits/EquivalentDose``
- ``/CoreMeasureUnits/Force``
- ``/CoreMeasureUnits/Frequency``
- ``/CoreMeasureUnits/Illuminance``
- ``/CoreMeasureUnits/LuminousFlux``
- ``/CoreMeasureUnits/MagneticFlux``
- ``/CoreMeasureUnits/MagneticFluxDensity``
- ``/CoreMeasureUnits/MolarMass``
- ``/CoreMeasureUnits/Power``
- ``/CoreMeasureUnits/Pressure``
- ``/CoreMeasureUnits/Radioactivity``
- ``/CoreMeasureUnits/Speed``
- ``/CoreMeasureUnits/SurfaceDensity``
- ``/CoreMeasureUnits/Volume``

### Additional Units

Dimensions provided beyond the International System of Units, including generally useful and community-requested
additions.

- ``/AdditionalMeasureUnits/Cadence``
- ``/AdditionalMeasureUnits/Memory``
