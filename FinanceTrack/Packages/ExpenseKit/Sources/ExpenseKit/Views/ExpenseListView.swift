import SwiftUI
import CoreKit

public struct ExpenseListView: View {
    @StateObject private var viewModel = ExpenseListViewModel()
    @State private var title = ""
    @State private var amount = ""

    public init() {}

    public var body: some View {
        VStack {
            HStack {
                TextField("Descrição", text: $title)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                TextField("Valor", text: $amount)
                    .keyboardType(.decimalPad)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                Button("Adicionar") {
                    if let value = Double(amount) {
                        viewModel.addExpense(title: title, amount: value)
                        title = ""
                        amount = ""
                    }
                }
            }
            .padding()

            List(viewModel.expenses) { expense in
                HStack {
                    VStack(alignment: .leading) {
                        Text(expense.title).font(.headline)
                        Text(expense.date, style: .date)
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    Spacer()
                    Text("R$ \(expense.amount, specifier: "%.2f")")
                        .bold()
                }
            }
        }
        .navigationTitle("Despesas")
        .onAppear {
            viewModel.loadExpenses()
        }
    }
}
