import LabCore
import LabDesign
import SwiftUI

struct SignalView: View {
    @State private var light: SignalLight = .green
    @Environment(\.recorder) private var recorder

    var body: some View {
        ZStack {
            Palette.background.ignoresSafeArea()

            Button(action: advance) {
                // The label is only the hit area; SignalButtonStyle draws the circle.
                Color.clear
            }
            .buttonStyle(SignalButtonStyle(color: light.color))
            .aspectRatio(1, contentMode: .fit) // square…
            .containerRelativeFrame(.horizontal) { width, _ in width * 0.6 } // …60% of screen width
            .accessibilityLabel("Signal")
            .accessibilityValue(light.rawValue)
        }
        // Motion moment: colour change on tap — Motion.change
        .animation(Motion.change, value: light)
        // Haptic: tap committed — Haptic.commit
        .sensoryFeedback(Haptic.commit, trigger: light)
        .statusBarHidden()
        .persistentSystemOverlays(.hidden)
        .onAppear { recorder.record("launch", ["state": light.rawValue]) }
    }

    private func advance() {
        let from = light
        light = from.next
        recorder.record("tap", ["from": from.rawValue, "to": light.rawValue])
    }
}

/// Draws the circle and its active (pressed) state.
private struct SignalButtonStyle: ButtonStyle {
    let color: Color

    func makeBody(configuration: Configuration) -> some View {
        let pressed = configuration.isPressed
        return Circle()
            .fill(color)
            // Active state: brighter fill + glow in its own colour.
            .brightness(pressed ? 0.12 : 0)
            .shadow(color: color.opacity(pressed ? 0.75 : 0), radius: pressed ? 40 : 0)
            .scaleEffect(pressed ? 0.95 : 1)
            .contentShape(Circle())
            .overlay { configuration.label.contentShape(Circle()) }
            // Motion moment: finger down / up — Motion.press
            .animation(Motion.press, value: pressed)
            // Haptic: finger down — Haptic.touchDown
            .sensoryFeedback(Haptic.touchDown, trigger: pressed) { _, isPressed in isPressed }
    }
}

extension SignalLight {
    var color: Color {
        switch self {
        case .green: Palette.green
        case .yellow: Palette.yellow
        case .red: Palette.red
        }
    }
}

#Preview {
    SignalView()
}
