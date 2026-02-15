import SwiftUI

enum TimerPhase: String, CaseIterable {
    case focus
    case `break`

    var displayName: String {
        switch self {
        case .focus: return "集中"
        case .break: return "休憩"
        }
    }

    var switchConfirmMessage: String {
        switch self {
        case .focus: return "休憩モードに切り替えますか？\nタイマーはリセットされます。"
        case .break: return "集中モードに切り替えますか？\nタイマーはリセットされます。"
        }
    }

    var systemImage: String {
        switch self {
        case .focus: return "brain.head.profile"
        case .break: return "cup.and.saucer"
        }
    }

    var color: Color {
        switch self {
        case .focus: return .orange
        case .break: return .mint
        }
    }

    var next: TimerPhase {
        switch self {
        case .focus: return .break
        case .break: return .focus
        }
    }
}
