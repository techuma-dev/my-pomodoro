# 🍅 ポモドーロタイマー

macOS メニューバーに常駐するシンプルなポモドーロタイマーアプリです。  
SwiftUI で構築され、Apple らしいミニマルなデザインで集中と休憩のリズムをサポートします。

## ✨ 機能

- **メニューバー常駐** — 残り時間とフェーズアイコンが常にメニューバーに表示されます
- **円形プログレスリング** — 美しいアニメーション付きのタイマー表示
- **時間の調整** — 集中（1〜60分）・休憩（1〜60分）をスライダーで自由に設定
- **通知機能** — タイマー完了時に macOS 通知でお知らせ。クリックで次のフェーズを自動開始
- **モード切替** — タイマー表示をクリックして、集中 ↔ 休憩をいつでも切り替え可能
- **ライト／ダークモード対応** — システム設定に自動追従

---

## 🛠️ 必要な環境

| 項目 | 要件 |
|------|------|
| Mac | Apple Silicon（M1 以降）推奨 |
| macOS | 14.0（Sonoma）以降 |
| Xcode | 16.0 以降 |

---

## 📦 セットアップ手順

### 1. Xcode のインストール

Xcode がまだインストールされていない場合は、以下の手順でインストールしてください。

1. Mac で **App Store** を開く
2. 検索バーに **「Xcode」** と入力して検索
3. **「入手」** をクリックしてインストール（容量が大きいので時間がかかります）
4. インストール完了後、一度 Xcode を起動してライセンスに同意する

> **💡 ヒント**: インストール後、ターミナルで以下のコマンドを実行しておくとスムーズです。
> ```bash
> sudo xcode-select --switch /Applications/Xcode.app
> ```

### 2. ソースコードの取得

ターミナルを開いて以下を実行します。

```bash
git clone https://github.com/techuma-dev/my-pomodoro.git
cd my-pomodoro
```

### 3. ビルド（アプリの作成）

#### 方法 A：Xcode からビルド（おすすめ）

```bash
open PomodoroTimer.xcodeproj
```

1. Xcode でプロジェクトが開きます
2. 画面上部の ▶️ ボタンを押す（またはキーボードで **⌘R**）
3. ビルドが完了すると、メニューバーにタイマーアイコンが表示されます

#### 方法 B：コマンドラインからビルド

```bash
xcodebuild -project PomodoroTimer.xcodeproj \
  -scheme PomodoroTimer \
  -configuration Release \
  build
```

### 4. アプリケーションフォルダに配置（常用する場合）

ビルドしたアプリを「アプリケーション」フォルダに入れると、Launchpad や Spotlight からいつでも起動できるようになります。

#### Xcode でビルドした場合

1. Xcode のメニューから **Product → Show Build Folder in Finder** を選択
2. `Products` → `Release`（または `Debug`）フォルダ内に `PomodoroTimer.app` があります

#### コマンドラインでビルドした場合

以下を実行すると、ビルド済みアプリがあるフォルダが Finder で開きます。

```bash
open ~/Library/Developer/Xcode/DerivedData/PomodoroTimer-*/Build/Products/Release/
```

#### アプリの配置

Finder で **「PomodoroTimer.app」** を **「アプリケーション」フォルダにドラッグ＆ドロップ** してください。

以降は **Launchpad** や **Spotlight（⌘ + Space →「Pomodoro」と入力）** から起動できます。

---

## 🚀 使い方

1. アプリを起動すると、メニューバーに 🧠 アイコンと残り時間が表示されます
2. アイコンをクリックすると操作画面が開きます
3. **「スタート」** ボタンで集中タイマーを開始
4. スライダーで集中・休憩の時間を自由に調整できます（1〜60分）
5. タイマーが 0 になると macOS 通知が届きます
6. 通知をクリックすると、次のフェーズ（集中 → 休憩、休憩 → 集中）が自動で始まります
7. タイマー表示やフェーズ名をクリックすると、途中でもモードを切り替えられます

> **⚠️ 初回起動時**: 「通知を許可しますか？」というダイアログが表示されます。  
> **「許可」を選択** してください。通知をオフにしている場合でも、メニューバーに `00:00` と表示されるので視覚的に完了を確認できます。

---

## 📁 プロジェクト構成

```
pomodoro/
├── PomodoroTimer.xcodeproj/     # Xcode プロジェクト
├── PomodoroTimer/
│   ├── PomodoroTimerApp.swift   # アプリのエントリーポイント
│   ├── MenuBarView.swift        # メニューバーの操作画面 UI
│   ├── TimerManager.swift       # タイマーのロジック
│   ├── NotificationManager.swift # 通知の管理（※通知メッセージはここで編集）
│   ├── TimerPhase.swift         # 集中・休憩フェーズの定義
│   ├── Info.plist               # アプリ設定
│   ├── Assets.xcassets/         # アイコン等のアセット
│   └── PomodoroTimer.entitlements
├── .gitignore
└── README.md
```

---

## ⚙️ 技術スタック

- **Swift** / **SwiftUI**
- `MenuBarExtra`（macOS 13+）
- `@Observable` マクロ（macOS 14+）
- `UNUserNotificationCenter`（ローカル通知）
- SF Symbols（システムアイコン）

## 📄 ライセンス
Techuma
