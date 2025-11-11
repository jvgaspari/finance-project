import Foundation

struct Expense: Identifiable, Codable {
    let id: UUID
    var title: String
    var amount: Double
    var date: Date

    init(id: UUID = UUID(), title: String, amount: Double, date: Date = Date()) {
        self.id = id
        self.title = title
        self.amount = amount
        self.date = date
    }
}
