import Foundation

/// Append-only event log stored as JSON Lines (one event per line).
///
/// Why JSON Lines: appending is cheap, a crash loses at most one line, and the file
/// opens in any text editor, spreadsheet tool, or `jq`.
///
/// Thread-safe and synchronous, so events stay in the order they were recorded.
public final class EventLog: @unchecked Sendable {
    public let fileURL: URL
    private let lock = NSLock()

    public init(fileURL: URL) {
        self.fileURL = fileURL
    }

    public func append(_ event: LabEvent) throws {
        var line = try Self.encoder().encode(event)
        line.append(0x0A) // "\n"
        try locked {
            let manager = FileManager.default
            if !manager.fileExists(atPath: fileURL.path) {
                try manager.createDirectory(
                    at: fileURL.deletingLastPathComponent(),
                    withIntermediateDirectories: true
                )
                manager.createFile(atPath: fileURL.path, contents: nil)
            }
            let handle = try FileHandle(forWritingTo: fileURL)
            defer { try? handle.close() }
            try handle.seekToEnd()
            try handle.write(contentsOf: line)
        }
    }

    /// All events, oldest first. Lines that fail to decode are skipped, not fatal.
    public func all() throws -> [LabEvent] {
        let data: Data = try locked {
            guard FileManager.default.fileExists(atPath: fileURL.path) else { return Data() }
            return try Data(contentsOf: fileURL)
        }
        let decoder = Self.decoder()
        return data
            .split(separator: 0x0A)
            .compactMap { try? decoder.decode(LabEvent.self, from: Data($0)) }
    }

    public func clear() throws {
        try locked {
            if FileManager.default.fileExists(atPath: fileURL.path) {
                try FileManager.default.removeItem(at: fileURL)
            }
        }
    }

    private func locked<T>(_ body: () throws -> T) rethrows -> T {
        lock.lock()
        defer { lock.unlock() }
        return try body()
    }

    // MARK: - Coding (ISO 8601 with milliseconds, e.g. 2026-12-16T21:04:05.123Z)

    static func encoder() -> JSONEncoder {
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.sortedKeys, .withoutEscapingSlashes]
        encoder.dateEncodingStrategy = .custom { date, encoder in
            var container = encoder.singleValueContainer()
            try container.encode(isoFormatter().string(from: date))
        }
        return encoder
    }

    static func decoder() -> JSONDecoder {
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .custom { decoder in
            let container = try decoder.singleValueContainer()
            let text = try container.decode(String.self)
            guard let date = isoFormatter().date(from: text) else {
                throw DecodingError.dataCorruptedError(
                    in: container, debugDescription: "Bad timestamp: \(text)")
            }
            return date
        }
        return decoder
    }

    private static func isoFormatter() -> ISO8601DateFormatter {
        let formatter = ISO8601DateFormatter()
        formatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return formatter
    }
}
