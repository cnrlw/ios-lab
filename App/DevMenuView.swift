import LabCore
import LabDesign
import SwiftUI

/// Opened by shaking the device. Switch prototypes, read and export the event log.
struct DevMenuView: View {
    @Binding var activeID: String?
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List {
                Section("Prototypes") {
                    ForEach(Registry.all) { entry in
                        Button {
                            activeID = entry.id
                            dismiss()
                        } label: {
                            HStack {
                                PrototypeRow(manifest: entry.manifest)
                                if entry.id == activeID {
                                    Image(systemName: "checkmark").foregroundStyle(Palette.green)
                                }
                            }
                        }
                    }
                    Button("Show launcher") {
                        activeID = nil
                        dismiss()
                    }
                }
                Section("Data") {
                    NavigationLink("Event log") { EventLogView() }
                }
                Section("This launch") {
                    LabeledContent("Session", value: String(Services.session.uuidString.prefix(8)))
                    LabeledContent("Build", value: Bundle.main.buildDescription)
                }
            }
            .navigationTitle("Dev menu")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) { Button("Done") { dismiss() } }
            }
        }
    }
}

private extension Bundle {
    var buildDescription: String {
        let version = infoDictionary?["CFBundleShortVersionString"] as? String ?? "?"
        let build = infoDictionary?["CFBundleVersion"] as? String ?? "?"
        return "\(version) (\(build))"
    }
}
