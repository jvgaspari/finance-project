import SwiftUI

public extension View {
    func softShadow() -> some View {
        shadow(color: .black.opacity(0.1), radius: 6, x: 0, y: 2)
    }
}
