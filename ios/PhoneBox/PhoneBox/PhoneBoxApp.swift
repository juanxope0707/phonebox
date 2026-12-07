import SwiftUI

@main
struct PhoneBoxApp: App {
    @StateObject private var pairing = PairingStore()
    @StateObject private var screenAwake = ScreenAwake()
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(pairing)
                .preferredColorScheme(.dark)
                .tint(Color(red: 1.0, green: 0.62, blue: 0.24))
                .onOpenURL { url in
                    pairing.open(url)
                }
                .onAppear { screenAwake.start() }
        }
        .onChange(of: scenePhase) { phase in
            // iOS resets the idle timer when the app leaves the foreground: set it again on return.
            if phase == .active { screenAwake.update() }
        }
    }
}
