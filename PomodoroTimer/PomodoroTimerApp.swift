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
            Image(systemName: timerManager.currentPhase.systemImage)
            Text(timerManager.menuBarTitle)
        }
        .menuBarExtraStyle(.window)
    }
}
