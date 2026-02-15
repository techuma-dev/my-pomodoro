import SwiftUI

enum TimerPhase: String, CaseIterable {
    case focus
    case `break`

    var displayName: String {
        switch self {
        case .focus: return "Focus Time"
        case .break: return "Break Time"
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
