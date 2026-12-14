import XCTest
@testable import Taskdesk

final class LiveNavigationTests: XCTestCase {
    func testOnlyTheCurrentSocketOpeningConsumesTheURL() {
        let url = "https://example.invalid/requested"
        var navigation = LiveNavigation(pending: url)
        let first = navigation.begin()
        XCTAssertEqual(navigation.pending, url)
        // Ticket issued, but the first upgrade failed.
        let retry = navigation.begin()
        XCTAssertEqual(navigation.pending, url)
        navigation.opened(first)
        XCTAssertEqual(navigation.pending, url)
        navigation.opened(retry)
        navigation.begin()
        XCTAssertNil(navigation.pending)
    }
}
