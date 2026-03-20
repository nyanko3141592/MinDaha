import Foundation
import IOKit.pwr_mgt

@MainActor
final class SleepManager: ObservableObject {
    @Published private(set) var isActive = false
    @Published var selectedTimer: TimerOption = .indefinite
    @Published var preventDisplaySleep = true
    @Published private(set) var endDate: Date?

    private var assertionID: IOPMAssertionID = 0
    private var timer: Timer?

    var remainingSeconds: TimeInterval? {
        guard let endDate else { return nil }
        let remaining = endDate.timeIntervalSinceNow
        return remaining > 0 ? remaining : 0
    }

    func activate(duration: TimerOption) {
        deactivate()

        selectedTimer = duration
        let success = createAssertion()
        guard success else { return }

        isActive = true

        if let seconds = duration.seconds {
            endDate = Date().addingTimeInterval(seconds)
            timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
                Task { @MainActor [weak self] in
                    guard let self else { return }
                    if let remaining = self.remainingSeconds, remaining <= 0 {
                        self.deactivate()
                    }
                    self.objectWillChange.send()
                }
            }
        } else {
            endDate = nil
        }
    }

    func deactivate() {
        if isActive {
            releaseAssertion()
        }
        isActive = false
        endDate = nil
        timer?.invalidate()
        timer = nil
    }

    func toggle() {
        if isActive {
            deactivate()
        } else {
            activate(duration: selectedTimer)
        }
    }

    private func createAssertion() -> Bool {
        let type: CFString = preventDisplaySleep
            ? kIOPMAssertPreventUserIdleDisplaySleep as CFString
            : kIOPMAssertPreventUserIdleSystemSleep as CFString

        let result = IOPMAssertionCreateWithName(
            type,
            IOPMAssertionLevel(kIOPMAssertionLevelOn),
            "MinDaha is keeping your Mac awake" as CFString,
            &assertionID
        )
        return result == kIOReturnSuccess
    }

    private func releaseAssertion() {
        guard assertionID != 0 else { return }
        IOPMAssertionRelease(assertionID)
        assertionID = 0
    }

    deinit {
        if assertionID != 0 {
            IOPMAssertionRelease(assertionID)
        }
    }
}
