import Foundation
import Combine
import CoreKit

@MainActor
final class ExpenseListViewModel: ObservableObject {
    @Published var expenses: [Expense] = []
    
    func addExpense(title: String, amount: Double) {
        let newExpense = Expense(title: title, amount: amount)
        expenses.append(newExpense)
    }
}
