import Foundation
import CoreKit

@MainActor
public final class ExpenseListViewModel: ObservableObject {
    @Published public private(set) var expenses: [Expense] = []
    private let service: ExpenseService

    public init(service: ExpenseService = ExpenseService()) {
        self.service = service
    }

    public func loadExpenses() {
        expenses = service.mockExpenses()
    }

    public func addExpense(title: String, amount: Double) {
        let newExpense = Expense(title: title, amount: amount)
        expenses.append(newExpense)
    }
}
