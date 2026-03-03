import XCTest
@testable import WanderOn

final class ReminderFilterTests: XCTestCase {
    func testCompletedFilterOnlyReturnsCompletedItems() {
        let items = MockReminders.items
        let filtered = items.filtered(by: .completed)
        XCTAssertTrue(filtered.allSatisfy { $0.isCompleted })
    }
}
