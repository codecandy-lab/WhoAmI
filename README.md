# WhoAmI

CodeCandyTutor 実践「Firebase」コース（3 Authentication）の最小アプリ。
Authentication の匿名ログインで、端末ごとのユーザー ID をもらう。

## 動かすには
1. Firebase コンソールで iOS アプリを登録する（Bundle ID: `com.ticklecode.WhoAmI`）
2. ダウンロードした `GoogleService-Info.plist` を `WhoAmI/` フォルダに入れる（Xcode にドラッグ）
3. Xcode で ▶ 実行

plist が無いと起動時に止まります（`FirebaseApp.configure()`）。

このリポジトリに入っている `GoogleService-Info.plist` は、教材の撮影用の Firebase プロジェクトのものです。
自分のアプリを作るときは、自分の Firebase プロジェクトで登録してダウンロードした plist に差し替えてください。
教材で見せるコードは `WhoAmI/ContentView.swift` の 1 ファイルです。
