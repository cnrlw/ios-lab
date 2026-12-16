import Foundation

/// One thing that happened in a prototype. Written as one JSON line in `events.jsonl`.
///
/// Keep `name` short and verb-like ("tap", "level_start"). Put details in `data`.
/// `data` is `[String: String]` on purpose: easy to read, easy to export, no schema to migrate.
public struct LabEvent: Codable, Sendable, Equatable, Identifiable {
    public let id: UUID
    /// When it happened, stored with millisecond precision.
    public let timestamp: Date
    /// One UUID per app launch, so you can group events into sessions.
    public let session: UUID
    /// The prototype id from its manifest, e.g. "signal".
    public let prototype: String
    public let name: String
    public let data: [String: String]

    public init(
        id: UUID = UUID(),
        timestamp: Date = Date(),
        session: UUID,
        prototype: String,
        name: String,
        data: [String: String] = [:]
    ) {
        self.id = id
        self.timestamp = timestamp
        self.session = session
        self.prototype = prototype
        self.name = name
        self.data = data
    }
}
