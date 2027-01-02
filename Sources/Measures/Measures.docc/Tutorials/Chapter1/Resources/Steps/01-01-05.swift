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
}
