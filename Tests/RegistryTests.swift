import XCTest
@testable import Lab

final class RegistryTests: XCTestCase {
    func testIDsAreUnique() {
        let ids = Registry.all.map(\.id)
        XCTAssertEqual(ids.count, Set(ids).count, "Two prototypes share an id: \(ids)")
    }

    func testIDsAreLowercaseWithoutSpaces() {
        for id in Registry.all.map(\.id) {
            XCTAssertEqual(id, id.lowercased(), id)
            XCTAssertFalse(id.contains(" "), id)
        }
    }

    func testLaunchIDExists() {
        if let launch = Registry.launchID {
            XCTAssertNotNil(Registry.entry(id: launch), "Registry.launchID '\(launch)' is not in Registry.all")
        }
    }

    func testManifestsAreFilledIn() {
        for manifest in Registry.all.map(\.manifest) {
            XCTAssertFalse(manifest.name.isEmpty, manifest.id)
            XCTAssertFalse(manifest.summary.isEmpty, manifest.id)
            XCTAssertNotNil(
                manifest.updated.range(of: #"^\d{4}-\d{2}-\d{2}$"#, options: .regularExpression),
                "\(manifest.id): updated must be YYYY-MM-DD"
            )
        }
    }
}
