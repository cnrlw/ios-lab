import SwiftUI

/// Shows the active prototype full screen, or the launcher when none is active.
/// Shake the device (Simulator: Device → Shake) to open the dev menu.
struct RootView: View {
    @State private var activeID: String? = Registry.launchID.flatMap { Registry.entry(id: $0)?.id }
    @State private var showDevMenu = false

    var body: some View {
        Group {
            if let id = activeID, let entry = Registry.entry(id: id) {
                entry.makeRoot()
                    .environment(\.recorder, Services.recorder(for: entry.id))
                    .id(entry.id) // fresh state when switching prototypes
            } else {
                LauncherView { activeID = $0 }
            }
        }
        .onReceive(NotificationCenter.default.publisher(for: .deviceDidShake)) { _ in
            showDevMenu = true
        }
        .sheet(isPresented: $showDevMenu) {
            DevMenuView(activeID: $activeID)
        }
    }
}
