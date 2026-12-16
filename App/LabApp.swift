import SwiftUI

/// App entry. Keep this file tiny: it only wires services into the root view.
@main
struct LabApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
                .preferredColorScheme(.dark)
        }
    }
}
