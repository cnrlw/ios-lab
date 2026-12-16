#if canImport(SwiftUI)
import SwiftUI

// Design tokens. Prototypes use these instead of raw numbers and colours, so a change here
// changes every prototype, and agents and people share one vocabulary.
//
// Tokens are computed properties (not stored lets) so they stay safe under Swift 6 concurrency.
// To try a different value inside one prototype, override it locally in that prototype's folder.
// Change a value here only when every prototype should get it.

/// Colours. Tuned versions of Apple's dark-mode system colours: bright on black, not neon.
public enum Palette {
    public static var background: Color { .black }
    public static var surface: Color { Color(white: 0.11) }
    public static var textPrimary: Color { .white }
    public static var textSecondary: Color { Color(white: 0.62) }

    public static var green: Color { Color(red: 0.19, green: 0.82, blue: 0.35) }  // #30D158
    public static var yellow: Color { Color(red: 1.00, green: 0.84, blue: 0.04) } // #FFD60A
    public static var red: Color { Color(red: 1.00, green: 0.27, blue: 0.23) }    // #FF453A
}

/// Spacing scale in points.
public enum Space {
    public static var xs: CGFloat { 4 }
    public static var s: CGFloat { 8 }
    public static var m: CGFloat { 16 }
    public static var l: CGFloat { 24 }
    public static var xl: CGFloat { 40 }
}

/// Springs, not durations. Name the one you use in your completion report.
public enum Motion {
    /// Finger down / finger up. Fast, no overshoot.
    public static var press: Animation { .snappy(duration: 0.18) }
    /// A value changing (colour, position). Calm.
    public static var change: Animation { .smooth(duration: 0.35) }
    /// Something arriving or celebrating. A little overshoot.
    public static var bounce: Animation { .bouncy(duration: 0.45, extraBounce: 0.1) }
}
#endif
