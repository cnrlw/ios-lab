import Foundation
import LabCore
import SwiftUI

/// App-wide services. One place, so prototypes never build their own.
enum Services {
    /// Changes every launch. Every event carries it.
    static let session = UUID()

    /// `Documents/events.jsonl`. Visible in the Files app under On My iPhone → Lab.
    static let eventLog = EventLog(fileURL: URL.documentsDirectory.appending(path: "events.jsonl"))

    static func recorder(for prototypeID: String) -> EventRecorder {
        EventRecorder(prototype: prototypeID, session: session, log: eventLog)
    }
}

// MARK: - Environment

private struct RecorderKey: EnvironmentKey {
    static let defaultValue = EventRecorder.disabled
}

extension EnvironmentValues {
    /// The current prototype's event recorder. Read it with `@Environment(\.recorder)`.
    var recorder: EventRecorder {
        get { self[RecorderKey.self] }
        set { self[RecorderKey.self] = newValue }
    }
}
