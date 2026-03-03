import SwiftUI

struct ReminderDetailView: View {
    @EnvironmentObject private var router: AppRouter

    let reminder: ReminderItem

    var body: some View {
        ZStack {
            AppColor.background.ignoresSafeArea()

            VStack(alignment: .leading, spacing: AppSpacing.lg) {
                VStack(alignment: .leading, spacing: AppSpacing.md) {
                    Text(reminder.title)
                        .font(AppTypography.pageTitle)
                        .foregroundStyle(AppColor.titleText)

                    Text(reminder.notes)
                        .font(AppTypography.body)
                        .foregroundStyle(AppColor.secondaryText)

                    HStack(spacing: AppSpacing.sm) {
                        Label(reminder.dueDate.formatted(date: .abbreviated, time: .shortened), systemImage: "calendar")
                        Label(reminder.priority.rawValue, systemImage: "flag.fill")
                    }
                    .font(AppTypography.caption)
                    .foregroundStyle(AppColor.secondaryText)
                }
                .padding(AppSpacing.lg)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.white)
                .clipShape(RoundedRectangle(cornerRadius: AppSpacing.cardCornerRadius, style: .continuous))

                Spacer()

                PrimaryButton(title: "Back to list") {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        router.pop()
                    }
                }
            }
            .padding(AppSpacing.md)
        }
        .navigationTitle("Reminder")
        .navigationBarTitleDisplayMode(.inline)
    }
}
