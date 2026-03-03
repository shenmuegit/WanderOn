import SwiftUI

enum ReminderPriority: String, CaseIterable, Hashable, Identifiable {
    case low = "Low"
    case medium = "Medium"
    case high = "High"

    var id: String { rawValue }

    var color: Color {
        switch self {
        case .low: return AppColor.lowPriority
        case .medium: return AppColor.mediumPriority
        case .high: return AppColor.highPriority
        }
    }
}

enum ReminderFilter: String, CaseIterable, Hashable, Identifiable {
    case all = "All"
    case today = "Today"
    case upcoming = "Upcoming"
    case completed = "Completed"

    var id: String { rawValue }
}

struct ReminderItem: Identifiable, Hashable {
    let id: UUID
    var title: String
    var notes: String
    var dueDate: Date
    var isCompleted: Bool
    var priority: ReminderPriority
}

extension Array where Element == ReminderItem {
    func filtered(by filter: ReminderFilter, now: Date = Date()) -> [ReminderItem] {
        let calendar = Calendar.current
        switch filter {
        case .all:
            return self
        case .today:
            return filter { calendar.isDate($0.dueDate, inSameDayAs: now) }
        case .upcoming:
            return filter { $0.dueDate > now && !calendar.isDate($0.dueDate, inSameDayAs: now) }
        case .completed:
            return filter { $0.isCompleted }
        }
    }
}
