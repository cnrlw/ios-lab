import UIKit

extension Notification.Name {
    /// Posted when the user shakes the device. `RootView` opens the dev menu on it.
    static let deviceDidShake = Notification.Name("Lab.deviceDidShake")
}

extension UIWindow {
    override open func motionEnded(_ motion: UIEvent.EventSubtype, with event: UIEvent?) {
        if motion == .motionShake {
            NotificationCenter.default.post(name: .deviceDidShake, object: nil)
        }
        super.motionEnded(motion, with: event)
    }
}
