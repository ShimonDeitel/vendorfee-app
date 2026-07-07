import Foundation

struct Withdrawal: Identifiable, Codable, Equatable {
    var id: UUID = UUID()
    var bankName: String
    var feeAmount: Double
    var withdrawDate: Date
    var location: String
    var amountWithdrawn: Double

    init(id: UUID = UUID(), bankName: String = "", feeAmount: Double = 0.0, withdrawDate: Date = Date(), location: String = "", amountWithdrawn: Double = 0.0) {
        self.id = id
        self.bankName = bankName
        self.feeAmount = feeAmount
        self.withdrawDate = withdrawDate
        self.location = location
        self.amountWithdrawn = amountWithdrawn
    }
}
