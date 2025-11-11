import XCTest
import SwiftUI
@testable import ExpenseKit
@testable import CoreKit

@MainActor
final class ExpenseListViewTests: XCTestCase {

    func test_view_initializesWithoutCrashing() {
        // Given
        let view = ExpenseListView()
        let controller = UIHostingController(rootView: view)
        
        // When
        controller.loadViewIfNeeded()
        
        // Then
        XCTAssertNotNil(controller.view, "A ExpenseListView deve inicializar corretamente dentro de um UIHostingController.")
    }

    func test_viewModelStartsWithMockData() {
        // Given
        let viewModel = ExpenseListViewModel(service: ExpenseService())
        viewModel.loadExpenses()

        // Then
        XCTAssertFalse(
            viewModel.expenses.isEmpty,
            "A lista de despesas deve ser preenchida com dados mockados após o loadExpenses()."
        )
    }

    func test_addExpenseReflectsInViewModel() {
        // Given
        let viewModel = ExpenseListViewModel()
        let initialCount = viewModel.expenses.count

        // When
        viewModel.addExpense(title: "Teste", amount: 42.0)

        // Then
        XCTAssertEqual(viewModel.expenses.count, initialCount + 1)
        XCTAssertEqual(viewModel.expenses.last?.title, "Teste")
    }

    func test_view_canBeEmbeddedInNavigationView() {
        // Given
        let view = NavigationView { ExpenseListView() }
        let controller = UIHostingController(rootView: view)
        
        // When
        controller.loadViewIfNeeded()
        
        // Then
        XCTAssertNotNil(controller.view, "A ExpenseListView deve poder ser usada dentro de um NavigationView.")
    }
}
