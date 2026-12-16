import Foundation
import XCTest
@testable import LabCore

final class EventLogTests: XCTestCase {
    private var url: URL!

    override func setUp() {
        url = FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString)
            .appendingPathComponent("events.jsonl")
    }

    override func tearDown() {
        try? FileManager.default.removeItem(at: url.deletingLastPathComponent())
    }

    func testEmptyLogReadsAsEmpty() throws {
        XCTAssertEqual(try EventLog(fileURL: url).all(), [])
    }

    func testAppendThenReadKeepsOrderAndFields() throws {
        let log = EventLog(fileURL: url)
        let session = UUID()
        let a = LabEvent(session: session, prototype: "signal", name: "tap", data: ["from": "green", "to": "yellow"])
        let b = LabEvent(session: session, prototype: "signal", name: "tap", data: ["from": "yellow", "to": "red"])
        try log.append(a)
        try log.append(b)

        let events = try log.all()
        XCTAssertEqual(events.map(\.id), [a.id, b.id])
        XCTAssertEqual(events[1].data["to"], "red")
        XCTAssertEqual(events[0].session, session)
    }

    func testTimestampsKeepMilliseconds() throws {
        let log = EventLog(fileURL: url)
        let date = Date(timeIntervalSince1970: 1_800_000_000.123)
        try log.append(LabEvent(timestamp: date, session: UUID(), prototype: "p", name: "n"))
        let read = try XCTUnwrap(log.all().first)
        XCTAssertEqual(read.timestamp.timeIntervalSince1970, date.timeIntervalSince1970, accuracy: 0.001)
    }

    func testEachEventIsOneLine() throws {
        let log = EventLog(fileURL: url)
        for i in 0..<3 {
            try log.append(LabEvent(session: UUID(), prototype: "p", name: "n\(i)"))
        }
        let text = try String(contentsOf: url, encoding: .utf8)
        XCTAssertEqual(text.split(separator: "\n").count, 3)
    }

    func testBadLineIsSkipped() throws {
        let log = EventLog(fileURL: url)
        try log.append(LabEvent(session: UUID(), prototype: "p", name: "good"))
        let handle = try FileHandle(forWritingTo: url)
        try handle.seekToEnd()
        try handle.write(contentsOf: Data("not json\n".utf8))
        try handle.close()
        try log.append(LabEvent(session: UUID(), prototype: "p", name: "also good"))
        XCTAssertEqual(try log.all().map(\.name), ["good", "also good"])
    }

    func testClear() throws {
        let log = EventLog(fileURL: url)
        try log.append(LabEvent(session: UUID(), prototype: "p", name: "n"))
        try log.clear()
        XCTAssertEqual(try log.all(), [])
    }

    func testRecorderStampsPrototypeAndSession() throws {
        let log = EventLog(fileURL: url)
        let session = UUID()
        let recorder = EventRecorder(prototype: "signal", session: session, log: log)
        recorder.record("tap", ["to": "yellow"])
        let event = try XCTUnwrap(log.all().first)
        XCTAssertEqual(event.prototype, "signal")
        XCTAssertEqual(event.session, session)
        XCTAssertEqual(event.name, "tap")
    }

    func testDisabledRecorderWritesNothing() throws {
        EventRecorder.disabled.record("tap")
        XCTAssertFalse(FileManager.default.fileExists(atPath: url.path))
    }
}
