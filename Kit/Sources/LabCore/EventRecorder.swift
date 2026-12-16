import Foundation

/// What a prototype uses to log. Already knows the prototype id and session,
/// so prototype code only says what happened:
///
///     recorder.record("tap", ["from": "green", "to": "yellow"])
public struct EventRecorder: Sendable {
    public let prototype: String
    public let session: UUID
    private let log: EventLog?

    public init(prototype: String, session: UUID, log: EventLog?) {
        self.prototype = prototype
        self.session = session
        self.log = log
    }

    /// Records nothing. Used by SwiftUI previews and tests.
    public static let disabled = EventRecorder(prototype: "preview", session: UUID(), log: nil)

    @discardableResult
    public func record(_ name: String, _ data: [String: String] = [:], at date: Date = Date()) -> LabEvent {
        let event = LabEvent(timestamp: date, session: session, prototype: prototype, name: name, data: data)
        do {
            try log?.append(event)
        } catch {
            // Logging must never crash a prototype. Surface it in the Xcode console instead.
            print("[EventRecorder] failed to write \(name): \(error)")
        }
        return event
    }
}
