import Measures

struct DataTransferRate: Equatable, Unit {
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

    static let base: Self = .bitsPerSecond

    let validRange: ClosedRange<Self.Value> = .zero ... .infinity

    static let gigabitsPerSecond: Self = .init(
        memory: .gigabit,
        time: .second
    )

    static let megabytesPerSecond: Self = .init(
        memory: .megabyte,
        time: .second
    )

    static let megabitsPerSecond: Self = .init(
        memory: .megabit,
        time: .second
    )

    static let bitsPerSecond: Self = .init(
        memory: .bit,
        time: .second
    )
}
