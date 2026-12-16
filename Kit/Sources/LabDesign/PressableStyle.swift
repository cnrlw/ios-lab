#if canImport(SwiftUI)
import SwiftUI

/// Generic press feel: shrinks a little under the finger with `Motion.press`,
/// plus a light haptic on touch-down (iOS only).
/// For a custom active look, write your own `ButtonStyle` and read `configuration.isPressed`.
public struct PressableStyle: ButtonStyle {
    public var pressedScale: CGFloat

    public init(pressedScale: CGFloat = 0.94) {
        self.pressedScale = pressedScale
    }

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? pressedScale : 1)
            .animation(Motion.press, value: configuration.isPressed)
            #if os(iOS)
            .sensoryFeedback(Haptic.touchDown, trigger: configuration.isPressed) { _, isPressed in isPressed }
            #endif
    }
}
#endif
