import XCTest
import Combine
@testable import ExpenseKit
@testable import CoreKit

@MainActor
final class ExpenseListViewModelTests: XCTestCase {
    
    // MARK: - 1. Basic test: loading mock expenses
    
    func test_loadExpenses_populatesList() throws {
        // Given
        let service = ExpenseService()
        let viewModel = ExpenseListViewModel(service: service)
        
        // When
        viewModel.loadExpenses()
        
        // Then
        XCTAssertFalse(
            viewModel.expenses.isEmpty,
            "The expense list should not be empty after loading mock data."
        )
        XCTAssertEqual(
            viewModel.expenses.first?.title,
            "Café",
            "The first mock item should be 'Café'."
        )
    }
    
    // MARK: - 2. Add expense test
    
    func test_addExpense_increasesCount() throws {
        // Given
        let viewModel = ExpenseListViewModel()
        let initialCount = viewModel.expenses.count
        
        // When
        viewModel.addExpense(title: "Internet", amount: 99.90)
        
        // Then
        XCTAssertEqual(
            viewModel.expenses.count,
            initialCount + 1,
            "Adding a new expense should increase the total item count."
        )
        XCTAssertEqual(
            viewModel.expenses.last?.title,
            "Internet",
            "The title of the last expense should be 'Internet'."
        )
        XCTAssertEqual(
            viewModel.expenses.last?.amount,
            99.90,
            "The amount of the last expense should be 99.90."
        )
    }
    
    // MARK: - 3. Isolation test (should not accumulate data between calls)
    
    func test_loadExpenses_multipleCalls_shouldNotDuplicateData() throws {
        // Given
        let service = ExpenseService()
        let viewModel = ExpenseListViewModel(service: service)
        
        // When
        viewModel.loadExpenses()
        let firstCount = viewModel.expenses.count
        viewModel.loadExpenses()
        
        // Then
        XCTAssertEqual(
            viewModel.expenses.count,
            firstCount,
            "Repeated calls to loadExpenses() should not duplicate data."
        )
    }
    
    // MARK: - 4. Reactivity test (@Published)
    
    func test_expensesPublisher_emitsOnChange() async throws {
        // Given
        let viewModel = ExpenseListViewModel()
        let expectation = XCTestExpectation(description: "Waiting for expenses to update")
        var receivedUpdates = 0
        
        // When
        let cancellable = viewModel.$expenses
            .dropFirst() // ignore initial empty value
            .sink { _ in
                receivedUpdates += 1
                expectation.fulfill()
            }
        
        // Trigger update
        viewModel.addExpense(title: "Gasoline", amount: 50.0)
        
        // Then
        await fulfillment(of: [expectation], timeout: 2.0)
        XCTAssertEqual(receivedUpdates, 1, "The expenses publisher should emit exactly once after a change.")
        
        cancellable.cancel()
    }
}
