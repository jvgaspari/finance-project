# FinanceTrack 💰  
A modular SwiftUI expense tracking app designed to demonstrate clean architecture, testing, and scalability.

## 🧩 Project Overview
FinanceTrack is built using a **modular architecture** with Swift Package Manager, applying **MVVM + Clean Architecture** principles.  
Each module isolates a specific layer of responsibility, improving testability and reusability.

### 📦 Modules
| Module | Responsibility |
|---------|----------------|
| **CoreKit** | Models and domain logic (e.g. `Expense`, `ExpenseService`) |
| **ExpenseKit** | UI and ViewModels for expense-related features |
| **SharedUI** | Reusable UI components (buttons, typography, colors) |
| **ExpenseAPIKit** | Async networking layer (`async/await` + URLSession) |
| **FinanceTrack (App)** | Main SwiftUI entry point, integrates all modules |

---

## 🏗️ Architecture
