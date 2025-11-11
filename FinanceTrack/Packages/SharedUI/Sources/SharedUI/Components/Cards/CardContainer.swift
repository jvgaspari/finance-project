import SwiftUI

public struct CardContainer<Content: View>: View {
    private let content: Content

    public init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            content
        }
        .padding(AppSpacing.lg)
        .background(AppColors.background)
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .softShadow()
    }
}
