import SwiftUI

public struct ButtonPrimary: View {
    private let title: String
    private let action: () -> Void

    public init(title: String, action: @escaping () -> Void) {
        self.title = title
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            Text(title)
                .font(AppFonts.heading)
                .foregroundStyle(.white)
                .padding(AppSpacing.md)
                .frame(maxWidth: .infinity)
                .background(AppColors.primary)
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("ButtonPrimary.\(title)")
    }
}
