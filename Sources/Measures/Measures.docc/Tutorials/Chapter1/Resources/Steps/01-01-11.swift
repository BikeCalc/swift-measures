import Measures

struct DataTransferRate: Unit {
    let coefficient: Self.Value

    let constant: Self.Value

    let symbol: String

    init(
        coefficient: Self.Value,
        constant: Self.Value = 0,
        symbol: String
    ) {
        self.coefficient = coefficient
        self.constant = constant
        self.symbol = symbol
    }

    init(
        memory: Memory,
        time: Time
    ) {
        let coefficient: Self.Value = memory.coefficient * (1 / time.coefficient)
        let symbol: String = memory.symbol + "/" + time.symbol
        self.init(
            coefficient: coefficient,
            symbol: symbol
        )
    }

    static let base: Self = .init(
        coefficient: 1,
        symbol: "b/s"
    )

    let validRange: ClosedRange<Self.Value> = .zero ... .infinity
}
