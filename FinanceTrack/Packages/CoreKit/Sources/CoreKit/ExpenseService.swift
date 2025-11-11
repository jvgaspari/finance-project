import Foundation

public final class ExpenseService {
    public init() {}

    public func mockExpenses() -> [Expense] {
        [
            Expense(title: "Café", amount: 8.5),
            Expense(title: "Transporte", amount: 20.0),
            Expense(title: "Almoço", amount: 35.0)
        ]
    }
}
