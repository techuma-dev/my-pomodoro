import SwiftUI

struct MenuBarView: View {
    @Bindable var timerManager: TimerManager
    @State private var showSwitchConfirm = false

    var body: some View {
        VStack(spacing: 16) {
            phaseHeader
            timerDisplay

            if showSwitchConfirm {
                switchConfirmSection
            }

            controlButtons

            Divider()

            settingsSection

            Divider()

            quitButton
        }
        .padding(20)
        .frame(width: 280)
    }

    // MARK: - Phase Header

    private var phaseHeader: some View {
        HStack(spacing: 8) {
            Image(systemName: timerManager.currentPhase.systemImage)
                .font(.system(size: 16, weight: .semibold))
            Text(timerManager.currentPhase.displayName)
                .font(.system(size: 14, weight: .semibold))
        }
        .foregroundStyle(timerManager.currentPhase.color)
        .contentShape(Rectangle())
        .onTapGesture {
            withAnimation(.easeInOut(duration: 0.2)) {
                showSwitchConfirm.toggle()
            }
        }
    }

    // MARK: - Timer Display

    private var timerDisplay: some View {
        ZStack {
            // Background ring
            Circle()
                .stroke(Color.gray.opacity(0.15), lineWidth: 8)

            // Progress ring
            Circle()
                .trim(from: 0, to: timerManager.progress)
                .stroke(
                    timerManager.currentPhase.color.gradient,
                    style: StrokeStyle(lineWidth: 8, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .animation(.easeInOut(duration: 0.5), value: timerManager.progress)

            // Timer text
            VStack(spacing: 4) {
                Text(timerManager.displayTime)
                    .font(.system(size: 36, weight: .light, design: .rounded))
                    .monospacedDigit()
                    .contentTransition(.numericText())
                    .foregroundStyle(timerManager.isCompleted ? .red : .primary)

                Text(timerManager.currentPhase.displayName)
                    .font(.system(size: 11, weight: .medium))
                    .foregroundStyle(.secondary)
            }
        }
        .frame(width: 140, height: 140)
        .contentShape(Circle())
        .onTapGesture {
            withAnimation(.easeInOut(duration: 0.2)) {
                showSwitchConfirm.toggle()
            }
        }
    }

    // MARK: - Switch Confirm (Inline)

    private var switchConfirmSection: some View {
        VStack(spacing: 8) {
            Text(timerManager.currentPhase.switchConfirmMessage)
                .font(.system(size: 12))
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            HStack(spacing: 12) {
                Button {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        timerManager.switchPhase()
                        showSwitchConfirm = false
                    }
                } label: {
                    Text("切り替える")
                        .frame(maxWidth: .infinity)
                }
                .controlSize(.regular)
                .buttonStyle(.borderedProminent)
                .tint(timerManager.currentPhase.next.color)

                Button {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        showSwitchConfirm = false
                    }
                } label: {
                    Text("キャンセル")
                        .frame(maxWidth: .infinity)
                }
                .controlSize(.regular)
                .buttonStyle(.bordered)
            }
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(.ultraThinMaterial)
        )
        .transition(.opacity.combined(with: .scale(scale: 0.95)))
    }

    // MARK: - Controls

    private var controlButtons: some View {
        HStack(spacing: 12) {
            Button {
                withAnimation(.easeInOut(duration: 0.2)) {
                    if timerManager.isRunning {
                        timerManager.pause()
                    } else {
                        timerManager.start()
                    }
                }
            } label: {
                Label(
                    timerManager.isRunning ? "一時停止" : "スタート",
                    systemImage: timerManager.isRunning ? "pause.fill" : "play.fill"
                )
                .frame(maxWidth: .infinity)
            }
            .controlSize(.large)
            .buttonStyle(.borderedProminent)
            .tint(timerManager.currentPhase.color)

            Button {
                withAnimation(.easeInOut(duration: 0.2)) {
                    timerManager.reset()
                }
            } label: {
                Image(systemName: "arrow.counterclockwise")
            }
            .controlSize(.large)
            .buttonStyle(.bordered)
        }
    }

    // MARK: - Settings

    private var settingsSection: some View {
        VStack(spacing: 10) {
            HStack(spacing: 8) {
                Image(systemName: "brain.head.profile")
                    .foregroundStyle(.orange)
                    .frame(width: 16)
                Text("集中")
                    .font(.system(size: 12))
                    .frame(width: 28, alignment: .leading)
                Slider(value: $timerManager.focusDuration, in: 1...60, step: 1)
                    .controlSize(.small)
                    .onChange(of: timerManager.focusDuration) {
                        timerManager.updateDuration()
                    }
                Text("\(Int(timerManager.focusDuration))分")
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .monospacedDigit()
                    .frame(width: 36, alignment: .trailing)
            }

            HStack(spacing: 8) {
                Image(systemName: "cup.and.saucer")
                    .foregroundStyle(.mint)
                    .frame(width: 16)
                Text("休憩")
                    .font(.system(size: 12))
                    .frame(width: 28, alignment: .leading)
                Slider(value: $timerManager.breakDuration, in: 1...60, step: 1)
                    .controlSize(.small)
                    .onChange(of: timerManager.breakDuration) {
                        timerManager.updateDuration()
                    }
                Text("\(Int(timerManager.breakDuration))分")
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .monospacedDigit()
                    .frame(width: 36, alignment: .trailing)
            }
        }
    }

    // MARK: - Quit

    private var quitButton: some View {
        Button {
            NSApplication.shared.terminate(nil)
        } label: {
            Text("終了")
                .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
        .foregroundStyle(.secondary)
        .font(.system(size: 12))
    }
}
