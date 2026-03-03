import SwiftUI

struct EmptyStateView: View {
    let title: String
    let subtitle: String
    let actionTitle: String?
    let action: (() -> Void)?

    var body: some View {
        VStack(spacing: AppSpacing.md) {
            Image(systemName: "checklist")
                .font(.system(size: 44))
                .foregroundStyle(AppColor.primary)

            Text(title)
                .font(AppTypography.sectionTitle)
                .foregroundStyle(AppColor.titleText)

            Text(subtitle)
                .font(AppTypography.body)
                .foregroundStyle(AppColor.secondaryText)
                .multilineTextAlignment(.center)

            if let actionTitle, let action {
                PrimaryButton(title: actionTitle, action: action)
                    .frame(maxWidth: 180)
                    .padding(.top, AppSpacing.sm)
            }
        }
        .padding(AppSpacing.xl)
        .frame(maxWidth: .infinity)
    }
}
