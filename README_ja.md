<div align="center">

<img src="icon_1024.png" width="128" alt="MinDaha アプリアイコン">

# MinDaha

**Mac のスリープを防ぐ、軽量なメニューバーアプリ。**

[![macOS 13+](https://img.shields.io/badge/macOS-13.0%2B-000000?logo=apple&logoColor=white)](https://www.apple.com/jp/macos/)
[![Swift 5.9](https://img.shields.io/badge/Swift-5.9-F05138?logo=swift&logoColor=white)](https://swift.org)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

[English](README.md) | [日本語](README_ja.md)

</div>

---

## MinDaha とは？

MinDaha はメニューバーに常駐し、Mac のスリープを防止するアプリです。Dock アイコンもウィンドウも表示しません。メニューバーアイコンをクリックして時間を選ぶだけで、Mac が起きたままになります。

「MinDaha」はアラビア語で「彼はそれを広げた/延ばした」を意味する言葉に由来し、Mac の稼働時間を延ばすというアプリの機能を表しています。

## 機能

- **メニューバー専用** -- Dock アイコンやウィンドウなしで静かに動作
- **柔軟なタイマー** -- 15分 / 30分 / 1時間 / 2時間 / 4時間 / 無制限
- **ディスプレイスリープ制御** -- ディスプレイを点灯し続けるか、システムスリープのみ防止するかを選択可能
- **ログイン時に起動** -- ログイン時に自動的に起動
- **残り時間表示** -- 残り時間をひと目で確認

## 仕組み

MinDaha は Apple の [`IOPMAssertionCreateWithName`](https://developer.apple.com/documentation/iokit/1557134-iopmassertioncreatewithname) API を使用して電源管理アサーションを作成します。これは macOS 組み込みの `caffeinate` コマンドと同じ仕組みです。

| モード | アサーション | 動作 |
|--------|-------------|------|
| ディスプレイスリープ防止 | `PreventUserIdleDisplaySleep` | ディスプレイとシステムの両方が起きたまま |
| システムスリープのみ | `PreventUserIdleSystemSleep` | ディスプレイはオフになる場合があるが、システムは起きたまま |

## インストール

### ソースからビルド

```bash
# リポジトリをクローン
git clone https://github.com/your-username/MinDaha.git
cd MinDaha

# ビルドして .app バンドルを作成
bash scripts/bundle.sh

# /Applications にインストール
cp -r .build/release/MinDaha.app /Applications/
```

### Xcode を使う場合

```bash
# Xcode プロジェクトを生成（xcodegen が必要）
xcodegen generate
open MinDaha.xcodeproj
```

Xcode からビルド・実行（`Cmd + R`）できます。

## 動作要件

| 要件 | バージョン |
|------|-----------|
| macOS | 13.0（Ventura）以降 |
| Swift | 5.9 以上 |
| Xcode | 15.0 以上 *（Xcode ワークフローの場合のみ）* |

## ライセンス

[MIT](LICENSE) -- 自由に使用・改変・再配布できます。
