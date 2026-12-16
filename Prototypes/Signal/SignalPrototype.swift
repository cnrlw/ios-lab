import LabCore
import SwiftUI

/// Registration: the manifest and the root view. Listed in `App/Registry.swift`.
enum SignalPrototype {
    static let entry = PrototypeEntry(
        manifest: PrototypeManifest(
            id: "signal",
            name: "Signal",
            summary: "A circle on black. Tap to cycle green → yellow → red. Every tap is logged.",
            status: .exploring,
            updated: "2026-12-16",
            tags: ["tap", "haptics", "state machine", "logging"]
        ),
        makeRoot: { AnyView(SignalView()) }
    )
}
