import SwiftUI

struct RootView: View {
    @EnvironmentObject private var router: AppRouter

    var body: some View {
        NavigationStack(path: $router.path) {
            ReminderListView()
                .navigationDestination(for: AppRoute.self) { route in
                    switch route {
                    case .reminderDetail(let reminder):
                        ReminderDetailView(reminder: reminder)
                    case .createReminder:
                        CreateReminderView()
                    }
                }
        }
    }
}
