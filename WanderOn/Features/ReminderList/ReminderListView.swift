import SwiftUI

struct ReminderListView: View {
    @EnvironmentObject private var router: AppRouter
    @Namespace private var filterAnimation

    @State private var reminders: [ReminderItem] = MockReminders.items
    @State private var selectedFilter: ReminderFilter = .all

    private var filteredReminders: [ReminderItem] {
        reminders.filtered(by: selectedFilter)
    }

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            AppColor.background.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: AppSpacing.lg) {
                    header
                    filters
                    content
                }
                .padding(AppSpacing.md)
            }

            addButton
                .padding(.trailing, AppSpacing.lg)
                .padding(.bottom, AppSpacing.lg)
        }
        .navigationTitle("Reminders")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: AppSpacing.xs) {
            Text("Plan your day")
                .font(AppTypography.pageTitle)
                .foregroundStyle(AppColor.titleText)

            Text("Keep track of tasks and due dates")
                .font(AppTypography.body)
                .foregroundStyle(AppColor.secondaryText)
        }
    }

    private var filters: some View {
        HStack(spacing: AppSpacing.sm) {
            ForEach(ReminderFilter.allCases) { filter in
                Button {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                        selectedFilter = filter
                    }
                } label: {
                    Text(filter.rawValue)
                        .font(AppTypography.caption)
                        .foregroundStyle(selectedFilter == filter ? .white : AppColor.secondaryText)
                        .padding(.horizontal, AppSpacing.md)
                        .padding(.vertical, AppSpacing.sm)
                        .background {
                            if selectedFilter == filter {
                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                    .fill(AppColor.primary)
                                    .matchedGeometryEffect(id: "filter-pill", in: filterAnimation)
                            } else {
                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                    .fill(.white)
                            }
                        }
                }
                .buttonStyle(.plain)
            }
        }
    }

    @ViewBuilder
    private var content: some View {
        if filteredReminders.isEmpty {
            EmptyStateView(
                title: "No reminders",
                subtitle: "Create your first reminder to get started.",
                actionTitle: "Add Reminder"
            ) {
                router.push(.createReminder)
            }
        } else {
            LazyVStack(spacing: AppSpacing.md) {
                ForEach(filteredReminders) { reminder in
                    ReminderCard(model: toCardModel(reminder)) {
                        router.push(.reminderDetail(reminder))
                    }
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                }
            }
            .animation(.easeInOut(duration: 0.22), value: filteredReminders)
        }
    }

    private var addButton: some View {
        Button {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.75)) {
                router.push(.createReminder)
            }
        } label: {
            Image(systemName: "plus")
                .font(.system(size: 20, weight: .bold))
                .foregroundStyle(.white)
                .frame(width: 58, height: 58)
                .background(AppColor.primary)
                .clipShape(Circle())
                .shadow(color: AppColor.primary.opacity(0.35), radius: 18, x: 0, y: 10)
        }
        .buttonStyle(.plain)
        .accessibilityIdentifier("addReminderButton")
    }

    private func toCardModel(_ item: ReminderItem) -> ReminderCardModel {
        ReminderCardModel(
            id: item.id,
            title: item.title,
            notes: item.notes,
            dueDate: item.dueDate,
            isCompleted: item.isCompleted,
            priority: item.priority
        )
    }
}
