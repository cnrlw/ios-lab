import Foundation

/// The facts about a prototype that the launcher and dev menu show.
/// Keep it true: when the prototype changes, update `summary`, `status` and `updated`.
public struct PrototypeManifest: Sendable, Hashable, Codable, Identifiable {
    public enum Status: String, Sendable, Codable, CaseIterable {
        /// Being built or tried out.
        case exploring
        /// Worth keeping; a candidate to grow into a product.
        case keep
        /// Paused. Still runs, but nobody is working on it.
        case parked
    }

    /// Lowercase, no spaces. Also the folder name in `Prototypes/` (PascalCase there) and the
    /// value of `prototype` in every logged event.
    public let id: String
    public let name: String
    /// One sentence: what this prototype explores.
    public let summary: String
    public let status: Status
    /// ISO date (YYYY-MM-DD) of the last meaningful change.
    public let updated: String
    public let tags: [String]

    public init(
        id: String, name: String, summary: String,
        status: Status = .exploring, updated: String, tags: [String] = []
    ) {
        self.id = id
        self.name = name
        self.summary = summary
        self.status = status
        self.updated = updated
        self.tags = tags
    }
}
