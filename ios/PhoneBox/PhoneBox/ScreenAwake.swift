import SwiftUI
import UIKit

/// Keeps the screen on while the iPhone is charging, like the Android app's "keep awake" on the charger.
/// On battery the normal Auto-Lock applies again, so the panel never drains an unplugged phone.
final class ScreenAwake: ObservableObject {
    private var observer: NSObjectProtocol?

    /// Called on the main thread (onAppear); the notification is delivered on the main queue too.
    func start() {
        UIDevice.current.isBatteryMonitoringEnabled = true
        if observer == nil {
            observer = NotificationCenter.default.addObserver(
                forName: UIDevice.batteryStateDidChangeNotification,
                object: nil,
                queue: .main
            ) { [weak self] _ in
                self?.update()
            }
        }
        update()
    }

    func update() {
        let state = UIDevice.current.batteryState
        UIApplication.shared.isIdleTimerDisabled = (state == .charging || state == .full)
    }

    deinit {
        if let observer { NotificationCenter.default.removeObserver(observer) }
    }
}
