import LabCore
import LabDesign
import SwiftUI

/// List of all prototypes. Shown when `Registry.launchID` is nil or from the dev menu.
struct LauncherView: View {
    let open: (String) -> Void

    var body: some View {
        NavigationStack {
            List(Registry.all) { entry in
                Button { open(entry.id) } label: {
                    PrototypeRow(manifest: entry.manifest)
                }
            }
            .navigationTitle("Lab")
        }
    }
}

struct PrototypeRow: View {
    let manifest: PrototypeManifest

    var body: some View {
        VStack(alignment: .leading, spacing: Space.xs) {
            HStack {
                Text(manifest.name).font(.headline).foregroundStyle(Palette.textPrimary)
                Spacer()
                Text(manifest.status.rawValue).font(.caption).foregroundStyle(Palette.textSecondary)
            }
            Text(manifest.summary).font(.subheadline).foregroundStyle(Palette.textSecondary)
        }
        .padding(.vertical, Space.xs)
    }
}
