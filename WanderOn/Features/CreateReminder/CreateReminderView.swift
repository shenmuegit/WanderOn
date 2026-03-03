import SwiftUI

struct CreateReminderView: View {
    @EnvironmentObject private var router: AppRouter

    @State private var title = ""
    @State private var notes = ""
    @State private var dueDate = Date().addingTimeInterval(60 * 60 * 24)
    @State private var priority: ReminderPriority = .medium

    var body: some View {
        ZStack {
            AppColor.background.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: AppSpacing.lg) {
                    Text("Create Reminder")
                        .font(AppTypography.pageTitle)
                        .foregroundStyle(AppColor.titleText)
                        .accessibilityIdentifier("createReminderTitle")

                    field(title: "Title") {
                        TextField("What do you need to do?", text: $title)
                            .textFieldStyle(.plain)
                    }

                    field(title: "Notes") {
                        TextField("Optional notes", text: $notes, axis: .vertical)
                            .lineLimit(4, reservesSpace: true)
                            .textFieldStyle(.plain)
                    }

                    field(title: "Due Date") {
                        DatePicker("", selection: $dueDate, displayedComponents: [.date, .hourAndMinute])
                            .labelsHidden()
                    }

                    field(title: "Priority") {
                        Picker("Priority", selection: $priority) {
                            ForEach(ReminderPriority.allCases) { item in
                                Text(item.rawValue).tag(item)
                            }
                        }
                        .pickerStyle(.segmented)
                    }

                    PrimaryButton(title: "Save Reminder") {
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.78)) {
                            router.pop()
                        }
                    }
                    .padding(.top, AppSpacing.sm)
                }
                .padding(AppSpacing.md)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }

    @ViewBuilder
    private func field<Content: View>(title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            Text(title)
                .font(AppTypography.caption)
                .foregroundStyle(AppColor.secondaryText)

            content()
                .padding(AppSpacing.md)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.white)
                .clipShape(RoundedRectangle(cornerRadius: AppSpacing.buttonCornerRadius, style: .continuous))
        }
    }
}
