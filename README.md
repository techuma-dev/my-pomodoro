# 🍅 Pomodoro Timer

A minimalist macOS menu bar app for the Pomodoro Technique, built with SwiftUI.

## Features

- **Menu Bar Integration** — Lives in the menu bar, displays remaining time while running
- **Circular Progress Ring** — Beautiful animated progress indicator
- **Adjustable Durations** — Focus (1–60 min) & Break (1–60 min) via sliders
- **Smart Notifications** — macOS notifications on timer completion; click to auto-start next phase
- **Minimalist Design** — Apple-like aesthetic with SF Symbols, Light & Dark mode support

## Requirements

- **macOS** 14.0+ (Sonoma or later)
- **Xcode** 16.0+ (or compatible version with Swift 5.9+)

## Build & Run

### Option 1: Xcode (Recommended)

```bash
git clone https://github.com/<your-username>/pomodoro.git
cd pomodoro
open PomodoroTimer.xcodeproj
```

1. Xcode でプロジェクトが開きます
2. ターゲットを **PomodoroTimer** に設定
3. **⌘R** でビルド＆実行
4. メニューバーにタイマーアイコン（🕐）が表示されます

### Option 2: Command Line

```bash
git clone https://github.com/<your-username>/pomodoro.git
cd pomodoro

# ビルド
xcodebuild -project PomodoroTimer.xcodeproj \
  -scheme PomodoroTimer \
  -configuration Debug \
  build

# アプリの場所を確認して実行
open $(xcodebuild -project PomodoroTimer.xcodeproj \
  -scheme PomodoroTimer \
  -configuration Debug \
  -showBuildSettings 2>/dev/null | grep -m1 'BUILT_PRODUCTS_DIR' | awk '{print $3}')/PomodoroTimer.app
```

## Usage

1. メニューバーのタイマーアイコンをクリック
2. **Start** ボタンでフォーカスタイマーを開始
3. スライダーで Focus / Break の時間を調整（1〜60分）
4. タイマー完了時に macOS 通知が届きます
5. 通知をクリックすると次のフェーズが自動開始

> **Note**: 初回起動時に通知の許可を求められます。「許可」を選択してください。

## Tech Stack

- **Swift** / **SwiftUI**
- `MenuBarExtra` (macOS 13+)
- `@Observable` macro (macOS 14+)
- `UNUserNotificationCenter` for local notifications
- SF Symbols for icons

## License

MIT
