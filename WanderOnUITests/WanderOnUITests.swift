import XCTest

final class WanderOnUITests: XCTestCase {
    func testNavigateToCreateReminder() {
        let app = XCUIApplication()
        app.launch()

        XCTAssertTrue(app.buttons["addReminderButton"].waitForExistence(timeout: 5))
        app.buttons["addReminderButton"].tap()
        XCTAssertTrue(app.staticTexts["createReminderTitle"].waitForExistence(timeout: 5))
    }
}
