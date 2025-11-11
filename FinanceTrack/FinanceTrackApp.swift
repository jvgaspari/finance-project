import SwiftUI
import ExpenseKit

@main
struct FinanceTrackApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationView {
                ExpenseListView()
            }
        }
    }
}
