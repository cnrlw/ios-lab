import LabCore
import LabDesign
import SwiftUI

/// Newest events first. Share exports the raw `events.jsonl` file (AirDrop, Files, Mail…).
struct EventLogView: View {
    @State private var events: [LabEvent] = []
    @State private var confirmClear = false

    var body: some View {
        List(events.reversed()) { event in
            VStack(alignment: .leading, spacing: Space.xs) {
                HStack {
                    Text(event.name).font(.headline)
                    Text(event.prototype).font(.caption).foregroundStyle(Palette.textSecondary)
                    Spacer()
                    Text(event.timestamp, format: .dateTime.hour().minute().second().secondFraction(.fractional(3)))
                        .font(.caption.monospacedDigit())
                        .foregroundStyle(Palette.textSecondary)
                }
                if !event.data.isEmpty {
                    Text(event.data.sorted { $0.key < $1.key }.map { "\($0.key): \($0.value)" }.joined(separator: "  "))
                        .font(.caption.monospaced())
                        .foregroundStyle(Palette.textSecondary)
                }
            }
        }
        .overlay {
            if events.isEmpty {
                ContentUnavailableView("No events yet", systemImage: "list.bullet.rectangle")
            }
        }
        .navigationTitle("Event log (\(events.count))")
        .toolbar {
            ToolbarItemGroup(placement: .primaryAction) {
                if !events.isEmpty {
                    ShareLink(item: Services.eventLog.fileURL)
                    Button("Clear", role: .destructive) { confirmClear = true }
                }
            }
        }
        .confirmationDialog("Delete all events?", isPresented: $confirmClear, titleVisibility: .visible) {
            Button("Delete all", role: .destructive) {
                try? Services.eventLog.clear()
                reload()
            }
        }
        .onAppear(perform: reload)
    }

    private func reload() {
        events = (try? Services.eventLog.all()) ?? []
    }
}
