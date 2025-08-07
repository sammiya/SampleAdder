# SampleAdder プロジェクトビルドシステム
# このMakefileは、ネイティブレイヤーのビルドからiPhone実機へのデプロイまでを統合しています。

# 環境変数ファイルの読み込み
ifneq (,$(wildcard .env))
    include .env
    export
endif

# プロジェクト設定
PROJECT_NAME := SampleAdder
XCODE_PROJECT := $(PROJECT_NAME).xcodeproj
SCHEME := $(PROJECT_NAME)
CONFIGURATION := Debug
DERIVED_DATA_PATH := ./build
NATIVE_DIR := Native

# ビルド成果物のパス
APP_PATH := $(DERIVED_DATA_PATH)/Build/Products/$(CONFIGURATION)-iphoneos/$(PROJECT_NAME).app

# デフォルトターゲット: フルビルドとデプロイ
.PHONY: all
all: run

# 全体のビルド（ネイティブレイヤー + Xcodeプロジェクト）
.PHONY: build
build: build-native build-xcode

# ネイティブレイヤーのビルド
.PHONY: build-native
build-native:
	@echo "🔧 ネイティブレイヤーをビルド中..."
	cd $(NATIVE_DIR) && $(MAKE)
	@echo "✅ ネイティブレイヤービルド完了"

# Xcodeプロジェクトのビルド
.PHONY: build-xcode
build-xcode:
	@echo "📱 iPhoneアプリをビルド中..."
	xcodebuild -project $(XCODE_PROJECT) \
		-scheme $(SCHEME) \
		-configuration $(CONFIGURATION) \
		-destination 'platform=iOS,name=iPhone' \
		-derivedDataPath $(DERIVED_DATA_PATH) \
		-allowProvisioningUpdates
	@echo "✅ iPhoneアプリビルド完了"

# iPhone実機へのデプロイ
.PHONY: deploy
deploy: build
	@echo "🚀 iPhone実機にデプロイ中..."
	@if [ -z "$(DEVICE_ID)" ]; then \
		echo "❌ エラー: DEVICE_ID が設定されていません"; \
		echo "   .envファイルにDEVICE_ID=your-device-idを設定してください"; \
		exit 1; \
	fi
	xcrun devicectl device install app --device $(DEVICE_ID) $(APP_PATH)
	@echo "✅ デプロイ完了"

# ビルド + デプロイ
.PHONY: run
run: deploy
	@echo "🎉 ビルドとデプロイが完了しました"

# クリーンアップ
.PHONY: clean
clean: clean-native clean-xcode

# ネイティブレイヤーのクリーンアップ
.PHONY: clean-native
clean-native:
	@echo "🧹 ネイティブレイヤーをクリーンアップ中..."
	cd $(NATIVE_DIR) && $(MAKE) clean

# Xcodeビルド成果物のクリーンアップ
.PHONY: clean-xcode
clean-xcode:
	@echo "🧹 Xcodeビルド成果物をクリーンアップ中..."
	rm -rf $(DERIVED_DATA_PATH)
	@echo "✅ クリーンアップ完了"

# デバイス一覧を表示（デバイスID確認用）
.PHONY: list-devices
list-devices:
	@echo "📱 接続されているデバイス一覧:"
	xcrun devicectl list devices

# .envファイルのサンプル作成
.PHONY: init-env
init-env:
	@if [ ! -f .env ]; then \
		echo "📝 .envファイルを作成中..."; \
		echo "# iPhone実機のデバイスID" > .env; \
		echo "# 'make list-devices'で確認できます" >> .env; \
		echo "DEVICE_ID=your-device-id-here" >> .env; \
		echo "✅ .envファイルが作成されました"; \
		echo "   デバイスIDを設定してください"; \
	else \
		echo "⚠️  .envファイルは既に存在します"; \
	fi

# ヘルプ
.PHONY: help
help:
	@echo "SampleAdder ビルドシステム"
	@echo ""
	@echo "使用可能なコマンド:"
	@echo "  make build         - ネイティブレイヤーとXcodeプロジェクトをビルド"
	@echo "  make build-native  - ネイティブレイヤーのみビルド"
	@echo "  make build-xcode   - Xcodeプロジェクトのみビルド"
	@echo "  make deploy        - ビルド後にiPhone実機にデプロイ"
	@echo "  make run           - ビルド + デプロイ"
	@echo "  make clean         - 全てのビルド成果物をクリーンアップ"
	@echo "  make clean-native  - ネイティブレイヤーのみクリーンアップ"
	@echo "  make clean-xcode   - Xcodeビルド成果物のみクリーンアップ"
	@echo "  make list-devices  - 接続されているデバイス一覧を表示"
	@echo "  make init-env      - .envファイルのサンプルを作成"
	@echo "  make help          - このヘルプを表示"
	@echo ""
	@echo "環境設定:"
	@echo "  .envファイルにDEVICE_IDを設定してください"
