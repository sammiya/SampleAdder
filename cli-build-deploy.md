# Claude Code への依頼書

## 依頼事項

このプロジェクトは私のiPhone実機でデバッグするためにビルドします。

ビルド手順ですが、以下のようになっています。

### 1. ネイティブレイヤーをビルド

```
cd Native
make
```

### 2. CLI による全体ビルド

```
xcodebuild -project SampleAdder.xcodeproj -scheme SampleAdder -configuration Debug -destination 'platform=iOS,name=iPhone' -derivedDataPath ./build -allowProvisioningUpdates
```

### 3. CLI によるデプロイ

```
xcrun devicectl device install app --device 4E215DDB-8C56-5F28-9FA5-060D66C20E05 ./build/Build/Products/Debug-iphoneos/SampleAdder.app
```

---

これらの手順を、1つの Makefile にまとめて、実行しやすくしてください。

また、ビルド手順をCLAUDE.mdやREADME.mdに明記してください。

なお、デバイスのIDなど、Gitにコミットすべきでない情報については環境変数として、.envファイルに書き込み、それを適切に読み込むようにしてください。
