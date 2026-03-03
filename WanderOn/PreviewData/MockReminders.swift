import Foundation

enum MockReminders {
    static let items: [ReminderItem] = [
        ReminderItem(
            id: UUID(),
            title: "Buy groceries",
            notes: "Milk, eggs, fruit",
            dueDate: Date().addingTimeInterval(60 * 60 * 2),
            isCompleted: false,
            priority: .medium
        ),
        ReminderItem(
            id: UUID(),
            title: "Team sync",
            notes: "Prepare status update",
            dueDate: Date().addingTimeInterval(60 * 60 * 24),
            isCompleted: false,
            priority: .high
        ),
        ReminderItem(
            id: UUID(),
            title: "Morning run",
            notes: "5km easy pace",
            dueDate: Date().addingTimeInterval(-60 * 60 * 8),
            isCompleted: true,
            priority: .low
        )
    ]
}
