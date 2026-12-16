import LabCore
import SwiftUI

/// One prototype the app can show.
struct PrototypeEntry: Identifiable, Sendable {
    let manifest: PrototypeManifest
    let makeRoot: @MainActor @Sendable () -> AnyView

    var id: String { manifest.id }
}

/// Every prototype in the app, in launcher order.
/// `scripts/new-prototype.sh` adds new lines above the marker. Keep the marker.
enum Registry {
    static let all: [PrototypeEntry] = [
        SignalPrototype.entry,
        // @new-prototype-insert
    ]

    /// The prototype the app opens straight into. `nil` opens the launcher.
    /// Shake the phone at any time for the dev menu (switch prototype, see the event log).
    static let launchID: String? = "signal"

    static func entry(id: String) -> PrototypeEntry? {
        all.first { $0.id == id }
    }
}
