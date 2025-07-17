# SampleAdder

Swift学習用のシンプルなiOSアプリケーションプロジェクトです。

## 必要な環境

### 開発環境
- **macOS**: Ventura (13.0) 以降
- **Xcode**: 16.0 以降
- **Swift**: 5.9 以降

### 動作環境
- **iOS**: 17.0 以降（iPhone/iPad）

## セットアップ手順

### 1. Xcodeのインストール
1. Mac App Storeを開く
2. 「Xcode」を検索
3. インストール（約8GB必要）

### 2. プロジェクトを開く
```bash
# リポジトリをクローン（既にある場合はスキップ）
git clone https://github.com/sammiya/SampleAdder.git
cd SampleAdder

# Xcodeでプロジェクトを開く
open SampleAdder.xcodeproj
```

## 動作確認手順（初心者向け詳細版）

### 方法1: Xcodeのプレビュー機能を使う（最も簡単）

1. Xcodeでプロジェクトを開いた後、左側のナビゲーターで `ContentView.swift` をクリック
2. エディタの右側に「Preview」パネルが表示される（表示されない場合は、右上の「Canvas」ボタンをクリック）
3. プレビュー上部の「▶️」ボタンをクリックしてプレビューを開始
4. アプリの画面がプレビューに表示される

### 方法2: iOSシミュレーターで実行

1. Xcodeの上部ツールバーで、デバイスを選択（例：「iPhone 15」）
   - ツールバー中央付近の「SampleAdder > iPhone 15」のような表示をクリック
   - ドロップダウンからシミュレーターを選択

2. 実行ボタン（▶️）をクリック、またはキーボードで `Cmd + R`
   - 初回実行時はシミュレーターのダウンロードが必要な場合があります

3. シミュレーターが起動し、アプリが表示される
   - 初回起動は時間がかかることがあります（1-3分程度）

### 方法3: 実機で実行（要Apple ID）

1. iPhoneをUSBケーブルでMacに接続
2. iPhoneで「このコンピュータを信頼しますか？」と表示されたら「信頼」をタップ
3. Xcodeの上部ツールバーで、接続したiPhoneを選択
4. 実行ボタン（▶️）をクリック
   - 初回は開発者証明書の設定が必要です

## プロジェクト構造の説明

```
SampleAdder/
├── SampleAdder.xcodeproj/     # Xcodeプロジェクト設定ファイル
│
├── SampleAdder/               # アプリのメインコード
│   ├── SampleAdderApp.swift   # アプリの起動ポイント（@mainマーク付き）
│   ├── ContentView.swift      # メイン画面のUI定義
│   └── Assets.xcassets/       # 画像、色、アイコンなどのリソース
│
├── SampleAdderTests/          # ユニットテスト用フォルダ
│   └── SampleAdderTests.swift # テストコード
│
└── SampleAdderUITests/        # UI自動テスト用フォルダ
    └── SampleAdderUITests.swift
```

## 基本的なSwiftUIの概念

### SampleAdderApp.swift
```swift
@main  // このアプリのエントリーポイントを示す
struct SampleAdderApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()  // 最初に表示する画面
        }
    }
}
```

### ContentView.swift
```swift
struct ContentView: View {  // Viewプロトコルに準拠した構造体
    var body: some View {   // UIの内容を定義
        VStack {            // 縦方向に要素を並べる
            Image(systemName: "globe")  // システムアイコンを表示
            Text("Hello, world!")       // テキストを表示
        }
    }
}
```

## よくあるトラブルシューティング

### Q: プレビューが表示されない
A: 右上の「Canvas」ボタンをクリックして、プレビューパネルを表示してください。

### Q: ビルドエラーが発生する
A: 以下を確認してください：
- Xcodeのバージョンが16.0以降か
- プロジェクトの設定でiOSバージョンが適切か
- `Product > Clean Build Folder`（Shift+Cmd+K）を実行してから再ビルド

### Q: シミュレーターが起動しない
A: `Device > Erase All Content and Settings...`でシミュレーターをリセットしてみてください。

## 次のステップ

1. `ContentView.swift`を編集して、表示されるテキストを変更してみる
2. ボタンを追加して、タップ時の動作を実装してみる
3. 新しいViewファイルを作成して、画面遷移を実装してみる

## 参考リンク

- [Swift公式ドキュメント](https://www.swift.org/documentation/)
- [SwiftUI チュートリアル（Apple公式）](https://developer.apple.com/tutorials/swiftui)
- [Swift Playgrounds（iPadでも学習可能）](https://www.apple.com/swift/playgrounds/)

## ライセンス

このプロジェクトは学習目的で作成されています。