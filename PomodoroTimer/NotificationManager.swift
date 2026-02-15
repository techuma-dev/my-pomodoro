import Foundation
import UserNotifications

final class NotificationManager: NSObject, UNUserNotificationCenterDelegate {
    static let shared = NotificationManager()

    static let startNextPhaseAction = "START_NEXT_PHASE"
    static let categoryIdentifier = "TIMER_COMPLETE"

    var onStartNextPhase: (() -> Void)?

    private override init() {
        super.init()
    }

    func requestAuthorization() {
        let center = UNUserNotificationCenter.current()
        center.delegate = self
        center.requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if let error = error {
                print("Notification authorization error: \(error)")
            }
        }

        let startAction = UNNotificationAction(
            identifier: Self.startNextPhaseAction,
            title: "Start Next Phase",
            options: .foreground
        )
        let category = UNNotificationCategory(
            identifier: Self.categoryIdentifier,
            actions: [startAction],
            intentIdentifiers: [],
            options: []
        )
        center.setNotificationCategories([category])
    }

    func sendCompletionNotification(for phase: TimerPhase) {
        let content = UNMutableNotificationContent()
        switch phase {
        case .focus:
            content.title = "Focus Complete! 🎉"
            content.body = "Great work! Time for a break."
        case .break:
            content.title = "Break's Over! 💪"
            content.body = "Ready to focus again?"
        }
        content.sound = .default
        content.categoryIdentifier = Self.categoryIdentifier

        let request = UNNotificationRequest(
            identifier: UUID().uuidString,
            content: content,
            trigger: nil
        )
        UNUserNotificationCenter.current().add(request)
    }

    // MARK: - UNUserNotificationCenterDelegate

    func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        didReceive response: UNNotificationResponse,
        withCompletionHandler completionHandler: @escaping () -> Void
    ) {
        if response.actionIdentifier == Self.startNextPhaseAction
            || response.actionIdentifier == UNNotificationDefaultActionIdentifier
        {
            DispatchQueue.main.async {
                self.onStartNextPhase?()
            }
        }
        completionHandler()
    }

    func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        willPresent notification: UNNotification,
        withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void
    ) {
        completionHandler([.banner, .sound])
    }
}
