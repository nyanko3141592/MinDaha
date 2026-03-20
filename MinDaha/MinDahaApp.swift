import SwiftUI

@main
struct MinDahaApp: App {
    @StateObject private var sleepManager = SleepManager()

    var body: some Scene {
        MenuBarExtra {
            MenuBarView(sleepManager: sleepManager)
        } label: {
            Image(systemName: sleepManager.isActive ? "bolt.fill" : "bolt")
        }
        .menuBarExtraStyle(.menu)
    }
}
