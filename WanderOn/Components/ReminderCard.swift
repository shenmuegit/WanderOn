import SwiftUI

struct ReminderCardModel: Hashable {
    let id: UUID
    let title: String
    let notes: String
    let dueDate: Date
    let isCompleted: Bool
    let priority: ReminderPriority
}

struct ReminderCard: View {
    let model: ReminderCardModel
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(alignment: .top, spacing: AppSpacing.md) {
                Circle()
                    .fill(model.priority.color)
                    .frame(width: 12, height: 12)
                    .padding(.top, 5)

                VStack(alignment: .leading, spacing: AppSpacing.xs) {
                    Text(model.title)
                        .font(AppTypography.cardTitle)
                        .foregroundStyle(AppColor.titleText)
                        .strikethrough(model.isCompleted, color: AppColor.secondaryText)

                    Text(model.notes)
                        .font(AppTypography.body)
                        .foregroundStyle(AppColor.secondaryText)
                        .lineLimit(2)

                    Text(model.dueDate, style: .date)
                        .font(AppTypography.caption)
                        .foregroundStyle(AppColor.secondaryText)
                }

                Spacer(minLength: 0)

                Image(systemName: "chevron.right")
                    .foregroundStyle(AppColor.secondaryText)
                    .padding(.top, 4)
            }
            .padding(AppSpacing.md)
            .background(AppColor.cardBackground)
            .clipShape(RoundedRectangle(cornerRadius: AppSpacing.cardCornerRadius, style: .continuous))
            .shadow(color: .black.opacity(0.06), radius: 12, x: 0, y: 8)
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("reminderCard_\(model.id.uuidString)")
    }
}
