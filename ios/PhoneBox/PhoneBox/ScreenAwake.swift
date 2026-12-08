import SwiftUI
import UIKit

/// Keeps the screen on for as long as the panel is open, on the charger or on battery. Auto-Lock never turns it off;
/// the side button still locks the iPhone at once, and the screen stays on again when the panel comes back.
final class ScreenAwake: ObservableObject {
    /// Called on the main thread (onAppear).
    func start() {
        update()
    }

    /// iOS resets the idle timer when the app leaves the foreground: PhoneBoxApp calls this again on return.
    func update() {
        UIApplication.shared.isIdleTimerDisabled = true
    }
}
