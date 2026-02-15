import SwiftUI

@main
struct PomodoroTimerApp: App {
    @State private var timerManager = TimerManager()

    init() {
        NotificationManager.shared.requestAuthorization()
    }

    var body: some Scene {
        MenuBarExtra {
            MenuBarView(timerManager: timerManager)
                .onAppear {
                    NotificationManager.shared.onStartNextPhase = {
                        timerManager.startNextPhase()
                    }
                }
        } label: {
            let image = timerManager.currentPhase == .focus
                ? "brain.head.profile" : "cup.and.saucer"
            if timerManager.isRunning || timerManager.remainingSeconds != timerManager.totalSeconds {
                Label(timerManager.displayTime, systemImage: image)
            } else {
                Image(systemName: "timer")
            }
        }
        .menuBarExtraStyle(.window)
    }
}
