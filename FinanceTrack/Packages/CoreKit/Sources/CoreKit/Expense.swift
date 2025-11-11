import Foundation

public struct Expense: Identifiable, Codable {
    public let id: UUID
    public var title: String
    public var amount: Double
    public var date: Date

    public init(
        id: UUID = UUID(),
        title: String,
        amount: Double,
        date: Date = Date()
    ) {
        self.id = id
        self.title = title
        self.amount = amount
        self.date = date
    }
}
