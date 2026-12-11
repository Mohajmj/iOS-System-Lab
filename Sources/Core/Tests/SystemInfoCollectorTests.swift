import XCTest
@testable import iOSSystemLab

final class SystemInfoCollectorTests: XCTestCase {

    func testCollectorReturnsTenItems() {
        let items = SystemInfoCollector.collect()
        XCTAssertEqual(items.count, 10)
    }

    func testAllItemIDsAreUnique() {
        let items = SystemInfoCollector.collect()
        let ids = items.map(\.id)

        XCTAssertEqual(ids.count, Set(ids).count)
    }

    func testAllItemsHaveValues() {
        let items = SystemInfoCollector.collect()

        for item in items {
            XCTAssertFalse(item.name.isEmpty)
            XCTAssertFalse(item.value.isEmpty)
            XCTAssertFalse(item.section.isEmpty)
        }
    }

    func testSystemVersionExists() {
        let items = SystemInfoCollector.collect()

        XCTAssertTrue(
            items.contains { $0.id == "system-version" }
        )
    }

    func testThermalStateExists() {
        let items = SystemInfoCollector.collect()

        XCTAssertTrue(
            items.contains { $0.id == "thermal-state" }
        )
    }
}
