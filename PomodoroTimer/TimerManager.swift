import Foundation
import Observation
import AppKit

@MainActor
@Observable
final class TimerManager {
    var focusDuration: Double = 25
    var breakDuration: Double = 5
    var remainingSeconds: Int = 25 * 60
    var isRunning: Bool = false
    var currentPhase: TimerPhase = .focus

    private var timer: Timer?
    private var endDate: Date?

    var totalSeconds: Int {
        switch currentPhase {
        case .focus: return Int(focusDuration) * 60
        case .break: return Int(breakDuration) * 60
        }
    }

    var progress: Double {
        guard totalSeconds > 0 else { return 0 }
        return 1.0 - Double(remainingSeconds) / Double(totalSeconds)
    }

    var displayTime: String {
        let minutes = remainingSeconds / 60
        let seconds = remainingSeconds % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }

    var menuBarTitle: String {
        if isRunning || remainingSeconds != totalSeconds {
            return displayTime
        }
        return ""
    }

    func start() {
        isRunning = true
        endDate = Date().addingTimeInterval(TimeInterval(remainingSeconds))
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { [weak self] _ in
            DispatchQueue.main.async {
                self?.tick()
            }
        }
    }

    func pause() {
        isRunning = false
        timer?.invalidate()
        timer = nil
        endDate = nil
    }

    func reset() {
        pause()
        remainingSeconds = totalSeconds
    }

    func switchPhase() {
        currentPhase = currentPhase.next
        remainingSeconds = totalSeconds
    }

    func startNextPhase() {
        switchPhase()
        start()
    }

    func updateDuration() {
        if !isRunning {
            remainingSeconds = totalSeconds
        }
    }

    private func tick() {
        guard let endDate = endDate else { return }
        let remaining = Int(ceil(endDate.timeIntervalSinceNow))
        if remaining <= 0 {
            remainingSeconds = 0
            pause()
            NotificationManager.shared.sendCompletionNotification(for: currentPhase)
        } else {
            remainingSeconds = remaining
        }
    }
}
