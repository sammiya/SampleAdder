# SampleAdder プロジェクト - Claude Code 用指示書

## プロジェクト概要
これはSwift学習用のiOSアプリケーションプロジェクトです。Xcode 16で作成された標準的なSwiftUIベースのアプリです。

## 技術スタック
- **言語**: Swift 5.9+
- **フレームワーク**: SwiftUI
- **IDE**: Xcode 16
- **最小対応OS**: iOS 17.0+（推定）

## プロジェクト構造
```
SampleAdder/
├── SampleAdder.xcodeproj/     # Xcodeプロジェクトファイル
├── SampleAdder/               # メインアプリケーションコード
│   ├── SampleAdderApp.swift   # アプリのエントリーポイント
│   ├── ContentView.swift      # メインビュー
│   └── Assets.xcassets/       # アセットカタログ
├── SampleAdderTests/          # ユニットテスト
└── SampleAdderUITests/        # UIテスト
```

## 開発時の注意事項

### Swiftコーディング規約
- Swift標準の命名規則に従う（型名はPascalCase、変数・関数名はcamelCase）
- SwiftUIのView構造体では`body`プロパティを適切に実装する
- `@State`、`@Binding`、`@ObservedObject`などのプロパティラッパーを適切に使用する

### ビルドとテスト
- ビルドコマンド: `xcodebuild -project SampleAdder.xcodeproj -scheme SampleAdder -destination 'platform=iOS Simulator,name=iPhone 15' build`
- テスト実行: `xcodebuild test -project SampleAdder.xcodeproj -scheme SampleAdder -destination 'platform=iOS Simulator,name=iPhone 15'`

### よく使うタスク
1. **新しいViewの追加**: `SampleAdder/`ディレクトリに新しい`.swift`ファイルを作成
2. **アセットの追加**: `Assets.xcassets`に画像やカラーセットを追加
3. **テストの追加**: 対応するテストディレクトリに新しいテストケースを追加

### プロジェクト固有の情報
- このプロジェクトは学習目的のため、複雑な依存関係は避ける
- 新機能を追加する際は、SwiftUIの基本的なコンセプトを説明しながら実装する
- コメントは日本語で記述してOK

### デバッグ時のヒント
- Xcodeのプレビュー機能を活用して、UIの変更をリアルタイムで確認
- `print()`文でデバッグ出力を確認
- SwiftUIのビュー階層は`Debug View Hierarchy`で確認可能