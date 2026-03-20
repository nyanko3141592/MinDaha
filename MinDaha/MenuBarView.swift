import SwiftUI

struct MenuBarView: View {
    @ObservedObject var sleepManager: SleepManager
    @StateObject private var launchAtLogin = LaunchAtLoginManager()

    var body: some View {
        Button(sleepManager.isActive ? "Deactivate" : "Activate") {
            sleepManager.toggle()
        }
        .keyboardShortcut("a")

        if sleepManager.isActive, let remaining = sleepManager.remainingSeconds {
            Text(formattedTime(remaining))
                .foregroundStyle(.secondary)
        }

        Divider()

        ForEach(TimerOption.allCases) { option in
            Button {
                sleepManager.activate(duration: option)
            } label: {
                HStack {
                    Text(option.displayName)
                    Spacer()
                    if sleepManager.isActive && sleepManager.selectedTimer == option {
                        Text("✓")
                    }
                }
            }
        }

        Divider()

        Toggle("Prevent Display Sleep", isOn: Binding(
            get: { sleepManager.preventDisplaySleep },
            set: { newValue in
                sleepManager.preventDisplaySleep = newValue
                if sleepManager.isActive {
                    sleepManager.activate(duration: sleepManager.selectedTimer)
                }
            }
        ))

        Toggle("Launch at Login", isOn: Binding(
            get: { launchAtLogin.isEnabled },
            set: { _ in launchAtLogin.toggle() }
        ))

        Divider()

        Button("Quit MinDaha") {
            sleepManager.deactivate()
            NSApplication.shared.terminate(nil)
        }
        .keyboardShortcut("q")
    }

    private func formattedTime(_ seconds: TimeInterval) -> String {
        let hours = Int(seconds) / 3600
        let minutes = (Int(seconds) % 3600) / 60
        let secs = Int(seconds) % 60
        if hours > 0 {
            return String(format: "%d:%02d:%02d remaining", hours, minutes, secs)
        }
        return String(format: "%d:%02d remaining", minutes, secs)
    }
}
