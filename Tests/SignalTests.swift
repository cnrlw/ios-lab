import XCTest
@testable import Lab

final class SignalTests: XCTestCase {
    func testCyclesGreenYellowRedGreen() {
        XCTAssertEqual(SignalLight.green.next, .yellow)
        XCTAssertEqual(SignalLight.yellow.next, .red)
        XCTAssertEqual(SignalLight.red.next, .green)
    }

    func testThreeTapsReturnToStart() {
        for start in SignalLight.allCases {
            XCTAssertEqual(start.next.next.next, start)
        }
    }
}
