import Measures

let length: Measure<Length> = .init(4, .meter)
let width: Measure<Length> = .init(300, .centimeter)
let area: Measure<CompositeUnit> = length * width

print(area)
// Prints "12.0 m·m"

var areaUnit: CompositeUnit = area.unit

print(areaUnit.symbol)
// Prints "m·m"
