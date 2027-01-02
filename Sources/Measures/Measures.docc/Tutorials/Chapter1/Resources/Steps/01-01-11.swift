import Measures

struct DataTransferRate: Unit {
    let scale: Scale

    let symbol: String

    init(
        scale: Scale,
        symbol: String
    ) {
        self.scale = scale
        self.symbol = symbol
    }

    init(
        memory: Memory,
        time: Time
    ) {
        let scale: Scale = Scale(
            coefficient: Quotient(memory.scale.coefficient, time.scale.coefficient)
        )
        let symbol: String = memory.symbol + "/" + time.symbol
        self.init(
            scale: scale,
            symbol: symbol
        )
    }

    static let base: Self = .init(
        scale: Scale(),
        symbol: "b/s"
    )

    let validRange: ClosedRange<Self.Value> = .zero ... .infinity
}
