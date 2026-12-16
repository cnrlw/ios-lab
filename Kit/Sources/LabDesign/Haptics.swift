#if canImport(SwiftUI) && os(iOS)
import SwiftUI

/// Named haptics. Use with SwiftUI's `.sensoryFeedback(_:trigger:)`.
///
///     .sensoryFeedback(Haptic.commit, trigger: state)
///
/// Haptics only work on a real iPhone, never in the Simulator.
public enum Haptic {
    /// Finger touches something pressable. Barely there.
    public static var touchDown: SensoryFeedback { .impact(weight: .light, intensity: 0.6) }
    /// A tap did something (state changed). Clear and short.
    public static var commit: SensoryFeedback { .impact(weight: .medium, intensity: 0.9) }
    /// Something finished well.
    public static var success: SensoryFeedback { .success }
    /// Something was refused.
    public static var refuse: SensoryFeedback { .error }
}
#endif
