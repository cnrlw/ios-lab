import Foundation

// Model: pure Swift, Foundation only. No SwiftUI here, so the rules are easy to test
// and easy to move into Kit later if another prototype needs them.

/// The three states of the signal and the order they cycle in.
enum SignalLight: String, CaseIterable, Sendable {
    case green, yellow, red

    var next: SignalLight {
        switch self {
        case .green: .yellow
        case .yellow: .red
        case .red: .green
        }
    }
}
