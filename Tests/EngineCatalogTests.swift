import XCTest
@testable import iOSSystemLab

final class EngineCatalogTests: XCTestCase {

    func testEngineCount() {
        XCTAssertEqual(EngineCatalog.totalCount, 16)
    }

    func testStandardEngineCount() {
        XCTAssertEqual(EngineCatalog.engines(in: .standard).count, 8)
    }

    func testJailbreakEngineCount() {
        XCTAssertEqual(EngineCatalog.engines(in: .jailbreak).count, 8)
    }

    func testAllEngineIDsAreUnique() {
        let ids = EngineCatalog.all.map(\.id)
        XCTAssertEqual(ids.count, Set(ids).count)
    }

    func testSystemSearchExists() {
        XCTAssertNotNil(EngineCatalog.find("system-search"))
    }

    func testKernelSearchRequiresImport() {
        XCTAssertEqual(
            EngineCatalog.find("kernel-search")?.access,
            .requiresImport
        )
    }
}
