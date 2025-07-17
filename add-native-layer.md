# C++ ネイティブレイヤー追加ガイド

**目的：**  
Swift 側からネイティブ（C++）の整数加算関数を呼び出せることを確認しつつ、  
“ネイティブレイヤーを追加して動作確認する” という土台を作るための手順です。

---

## 📁 フォルダ構成

```

SampleAdder/
├── Native/                     ← ネイティブ層をまとめる
│   ├── include/
│   │   └── NativeAdd.hpp
│   ├── src/
│   │   ├── NativeAdd.cpp
│   │   └── NativeAddWrapper.mm
│   └── Makefile                ← シンプルにビルドできるように
├── Bridges/
│   └── SampleAdder-Bridging-Header.h
├── SampleAdder/                ← SwiftUI アプリ本体
│   ├── ContentView\.swift
│   ├── SampleAdderApp.swift
│   └── Assets.xcassets/
├── SampleAdderTests/
└── SampleAdderUITests/

````

---

## 1. ヘッダ・実装ファイル作成

1. **`Native/include/NativeAdd.hpp`**  
   ```cpp
   #pragma once
   #ifdef __cplusplus
   extern "C" {
   #endif

   /// 2 つの整数を足して返す
   int addIntNative(int a, int b);

   #ifdef __cplusplus
   }
   #endif
````

2. **`Native/src/NativeAdd.cpp`**

   ```cpp
   #include "NativeAdd.hpp"

   int addIntNative(int a, int b) {
       return a + b;
   }
   ```

3. **`Native/src/NativeAddWrapper.mm`**

   ```objective-c++
   #import "NativeAdd.hpp"

   // Swift用のブリッジ関数（別名で定義）
   extern "C" {
       int swiftAddIntNative(int a, int b) {
           return addIntNative(a, b);
       }
   }
   ```

---

## 2. Makefile 作成

`Native/Makefile` を以下の内容で作成してください：

```makefile
CXX := clang++
CXXFLAGS := -std=c++17 -fobjc-arc -ObjC++
INCLUDE := -Iinclude
SRC_DIR := src
CPP_SOURCES := $(wildcard $(SRC_DIR)/*.cpp)
MM_SOURCES := $(wildcard $(SRC_DIR)/*.mm)
CPP_OBJECTS := $(CPP_SOURCES:.cpp=.o)
MM_OBJECTS := $(MM_SOURCES:.mm=.o)
OBJECTS := $(CPP_OBJECTS) $(MM_OBJECTS)

all: libNativeAdd.a

$(SRC_DIR)/%.o: $(SRC_DIR)/%.cpp
	$(CXX) $(CXXFLAGS) $(INCLUDE) -c $< -o $@

$(SRC_DIR)/%.o: $(SRC_DIR)/%.mm
	$(CXX) $(CXXFLAGS) $(INCLUDE) -c $< -o $@

libNativeAdd.a: $(OBJECTS)
	ar rcs $@ $^

clean:
	rm -f $(SRC_DIR)/*.o libNativeAdd.a

.PHONY: all clean
```

> **ポイント**
>
> * Objective-C++ (`.mm`) と C++ (`.cpp`) を同じ Makefile でビルド。
> * 生成された `libNativeAdd.a` を Xcode プロジェクトにリンクします。

---

## 3. Bridging Header 設定

1. **`Bridges/SampleAdder-Bridging-Header.h`** を作成し、以下を記述：

   ```objective-c
   #import "../Native/include/NativeAdd.hpp"
   
   // Swift用のブリッジ関数を宣言
   extern int swiftAddIntNative(int a, int b);
   ```

2. Xcode プロジェクトの **Build Settings > Swift Compiler – General > Objective-C Bridging Header** に

   ```
   $(SRCROOT)/Bridges/SampleAdder-Bridging-Header.h
   ```

   を設定してください。
   *（初回のみ Xcode GUI で設定。以降はこのファイルを編集しないでください）*

---

## 4. Swift からの呼び出し例

既存の `ContentView.swift`（または任意の Swift ファイル）に、以下のようにテスト表示を追加します。

```swift
import SwiftUI

struct ContentView: View {
    var body: some View {
        Text("3 + 5 = \(swiftAddIntNative(3, 5))")
            .padding()
    }
}
```

* 正しくビルド＆実行できれば、画面に “3 + 5 = 8” と表示されます。

---

## 5. ビルド & 実行

1. **VSCode** でファイル編集・保存
2. ターミナルでネイティブ層をビルド

   ```bash
   cd Native
   make
   ```
3. Xcode でプロジェクトを開き、`libNativeAdd.a` を **Link Binary With Libraries** に追加
4. シミュレータ／実機で実行し、表示を確認

> *Tip: SwiftUI プレビューを使う場合は Xcode の “Resume” を押してビューを更新してください。*

---

## 進め方のポイント

* **動機**: ネイティブレイヤーを追加して、C++ → Swift の橋渡しが正しく動くことをまず確認
* **ファイル配置**: `Native/` に集中させ、Makefile でビルドできる状態を作る
* **Xcode 設定**: Bridging Header のパスと静的ライブラリのリンク設定は初回だけGUIで行う
* **テスト**: SwiftUI 側で整数足し算の結果を即確認し、ブリッジの動作を確実にキャッチ

---

## 🔧 OSS統合に向けた追加のヒント

### 外部ライブラリ統合の準備
- **CMakeプロジェクト**: `CMakeLists.txt`がある場合は、`cmake`でMakefileを生成してから使用
- **pkg-config**: システムライブラリの場合は`pkg-config --cflags --libs`でフラグを取得
- **ヘッダーパス**: OSS の include パスを `INCLUDE` 変数に追加
- **リンクライブラリ**: 依存ライブラリがある場合は `LDFLAGS` に追加

### 例：外部ライブラリを使う場合のMakefile拡張
```makefile
# 外部ライブラリのパスを追加
EXTERNAL_INCLUDE := -I/path/to/external/lib/include
EXTERNAL_LIBS := -L/path/to/external/lib -lsomelib

CXXFLAGS := -std=c++17 -fobjc-arc -ObjC++ $(EXTERNAL_INCLUDE)
LDFLAGS := $(EXTERNAL_LIBS)

# 静的ライブラリ作成時にも依存関係を考慮
libNativeAdd.a: $(OBJECTS)
	ar rcs $@ $^
```

### デバッグ時のポイント
- **ビルドログ**: `make VERBOSE=1` でコンパイル詳細を確認
- **シンボル確認**: `nm libNativeAdd.a | grep function_name` で関数が含まれているか確認
- **アーキテクチャ**: `file libNativeAdd.a` でiOS/シミュレータ用にビルドされているか確認

---

以上の手順に沿って作業をお願いします！
