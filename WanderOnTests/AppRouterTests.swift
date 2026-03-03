import XCTest
@testable import WanderOn

final class AppRouterTests: XCTestCase {
    func testPushAddsRoute() {
        let router = AppRouter()
        router.push(.createReminder)
        XCTAssertEqual(router.path.count, 1)
    }

    func testPopRemovesLastRoute() {
        let router = AppRouter()
        router.push(.createReminder)
        router.pop()
        XCTAssertEqual(router.path.count, 0)
    }

    func testResetClearsPath() {
        let router = AppRouter()
        router.push(.createReminder)
        router.push(.createReminder)
        router.reset()
        XCTAssertEqual(router.path.count, 0)
    }
}
