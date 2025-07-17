# ネイティブレイヤー ビルド・セットアップ手順

このドキュメントは、作成したC++ネイティブレイヤーをXcodeプロジェクトで使用するための詳細な手順を説明します。

## 🔧 Step 1: ネイティブライブラリのビルド

### 1.1 ビルドディレクトリに移動
```bash
cd Native
```

### 1.2 ビルド実行
```bash
make
```

### 1.3 ビルド成功の確認
以下のファイルが生成されていることを確認：
```bash
ls -la
# libNativeAdd.a が存在することを確認
```

### 1.4 ビルドオブジェクトの確認（任意）
```bash
# 生成されたライブラリに含まれるシンボルを確認
nm libNativeAdd.a
# addIntNative と swiftAddIntNative が含まれていることを確認
```

---

## 📱 Step 2: Xcodeプロジェクトの設定

### 2.1 Xcodeでプロジェクトを開く
```bash
open SampleAdder.xcodeproj
```

### 2.2 Bridging Header のパス設定（最重要）

#### 2.2.1 Build Settings を開く
1. Xcodeの左ペインでプロジェクト名（SampleAdder）をクリック
2. 中央ペインで「SampleAdder」ターゲットを選択
3. 上部タブで「Build Settings」をクリック
4. 検索欄に「bridging」と入力

#### 2.2.2 Bridging Header パスを設定
1. **「Swift-Compiler - General」**項目を見つける
2. 値の欄をダブルクリック
3. 以下のパスを入力：
   ```
   $(SRCROOT)/Bridges/SampleAdder-Bridging-Header.h
   ```

#### 2.2.3 設定確認
- パスが正しく設定されていることを確認
- `$(SRCROOT)` はプロジェクトのルートディレクトリを表す

### 2.3 静的ライブラリ（libNativeAdd.a）の追加

#### 2.3.1 ファイルをプロジェクトに追加
1. Xcodeの左ペインでプロジェクト名を右クリック
2. 「Add Files to "SampleAdder"...」を選択
3. `Native/libNativeAdd.a` ファイルを選択
4. 「Add」をクリック

#### 2.3.2 Link Binary With Libraries に追加
1. プロジェクトを選択 → ターゲットを選択
2. 「Build Phases」タブをクリック
3. 「Link Binary With Libraries」セクションを展開
4. 「+」ボタンをクリック
5. 「Add Other...」→「Add Files...」を選択
6. `Native/libNativeAdd.a` を選択して「Open」

#### 2.3.3 Library Search Path の設定
1. 「Build Settings」タブに戻る
2. 検索欄に「library search」と入力
3. 「Library Search Paths」を見つける
4. 「+」ボタンをクリックして以下を追加：
   ```
   $(SRCROOT)/Native
   ```

### 2.4 Header Search Path の設定

#### 2.4.1 Header Search Path を追加
1. 「Build Settings」で「header search」と検索
2. 「Header Search Paths」を見つける
3. 「+」ボタンをクリックして以下を追加：
   ```
   $(SRCROOT)/Native/include
   ```

#### 2.4.2 設定を再帰的に適用
- 追加したパスの右側で「recursive」を選択

---

## 🚀 Step 3: ビルドと動作確認

### 3.1 クリーンビルドの実行
```
Product → Clean Build Folder (Shift+Cmd+K)
```

### 3.2 プロジェクトのビルド
```
Product → Build (Cmd+B)
```

### 3.3 エラーがある場合の対処
- ビルドエラーが発生した場合は、以下を確認：
  - Bridging Header のパスが正しいか
  - libNativeAdd.a が正しくリンクされているか
  - Header Search Paths が正しいか

### 3.4 アプリの実行
1. シミュレータまたは実機を選択
2. 「Run」ボタンをクリック（Cmd+R）
3. アプリが起動し、数値入力欄に数値を入力
4. 「(C++ネイティブ関数を使用)」というテキストと共に正しい合計が表示されることを確認

---

## 🔍 Step 4: 動作確認のテスト

### 4.1 基本動作テスト
1. アプリを起動
2. 1つ目の欄に「5」、2つ目の欄に「3」を入力
3. 合計として「8」が表示されることを確認

### 4.2 SwiftUIプレビューでの確認
1. `ContentView.swift` を開く
2. 右側のCanvasで「Resume」をクリック
3. プレビューが正しく表示されることを確認

### 4.3 デバッグ出力での確認（任意）
`ContentView.swift` に以下を追加してデバッグ：
```swift
var sum: Int {
    let first = Int(firstNumber) ?? 0
    let second = Int(secondNumber) ?? 0
    let result = swiftAddIntNative(first, second)
    print("C++ function called: \(first) + \(second) = \(result)")
    return result
}
```

---

## 🛠️ トラブルシューティング

### よくあるエラーと解決方法

#### 1. `Use of unresolved identifier 'swiftAddIntNative'`
**原因**: Bridging Header の設定が正しくない
**解決方法**:
- Bridging Header のパスを再確認
- パスは `$(SRCROOT)/Bridges/SampleAdder-Bridging-Header.h` であることを確認

#### 2. `Undefined symbols for architecture arm64`
**原因**: 静的ライブラリがリンクされていない
**解決方法**:
- `libNativeAdd.a` が「Link Binary With Libraries」に追加されているか確認
- Library Search Paths に `$(SRCROOT)/Native` が追加されているか確認

#### 3. `'NativeAdd.hpp' file not found`
**原因**: Header Search Paths が正しくない
**解決方法**:
- Header Search Paths に `$(SRCROOT)/Native/include` を追加
- パスが recursive に設定されているか確認

#### 4. ビルドは成功するがアプリがクラッシュ
**原因**: ライブラリのアーキテクチャが合わない
**解決方法**:
```bash
# 現在のライブラリのアーキテクチャを確認
file Native/libNativeAdd.a

# 必要に応じて再ビルド
cd Native
make clean
make
```

#### 5. Makefileでビルドエラー
**原因**: clang++ が見つからない、または設定が間違っている
**解決方法**:
```bash
# Xcodeコマンドラインツールがインストールされているか確認
xcode-select --install

# clang++ のパスを確認
which clang++
```

---

## 📋 設定確認チェックリスト

設定完了後、以下をチェックしてください：

- [ ] `Native/libNativeAdd.a` が存在する
- [ ] Bridging Header パスが `$(SRCROOT)/Bridges/SampleAdder-Bridging-Header.h` に設定されている
- [ ] `libNativeAdd.a` が「Link Binary With Libraries」に追加されている
- [ ] Library Search Paths に `$(SRCROOT)/Native` が追加されている
- [ ] Header Search Paths に `$(SRCROOT)/Native/include` が追加されている（recursive）
- [ ] プロジェクトが正常にビルドできる
- [ ] アプリが正常に起動し、C++関数が呼び出される

---

## 🎯 次のステップ

この基本的な設定が完了したら、より複雑なC++ OSSライブラリの統合に進むことができます：

1. **外部ライブラリの追加**: CMake、autotools等で管理されているライブラリの統合
2. **複数のアーキテクチャ対応**: iOS実機とシミュレータ両方に対応したユニバーサルバイナリの作成
3. **依存関係の管理**: 複数のライブラリ間の依存関係を適切に処理

この基盤があれば、どんなC++ライブラリでも統合可能です！
