import SwiftUI

@main
struct FinanceTrackApp: App {
    @StateObject private var expenseViewModel = ExpenseListViewModel()
    
    var body: some Scene {
        WindowGroup {
            NavigationView {
                ExpenseListView(viewModel: expenseViewModel)
            }
        }
    }
}
