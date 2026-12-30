# No Direct Share

Androidの共有シートに出る宛先候補（XのDM相手、LINEの友だちなど）を非表示にするKernelSU / Magiskモジュールです。
誤って人に送ってしまうのを防ぎます。

A KernelSU / Magisk module that hides people suggestions (Direct Share) from the Android share sheet.

## 動作

- システムの共有シート（`com.android.intentresolver`）の `config_maxShortcutTargetsPerApp` を、fabricated overlayで `0` にします。
- Quick ShareやLINEなど、アプリのアイコンはそのまま残ります。
- システムファイルは書き換えません。

## 対応環境

- `com.android.intentresolver` を使うAndroid 14以降のROM
- overlay適用の動作確認: OPPO Find N6（CPH2765、ColorOS 16 / Android 16、KernelSU）のみ

## インストール

1. [Releases](https://github.com/AndroPlus-org/magisk-module-no-direct-share/releases/latest) からzipをダウンロード
2. KernelSU / Magiskアプリの「モジュール」からインストールして再起動

元に戻すときは、モジュールを削除して再起動します。

## 制限

- すべてのアプリの宛先候補が消えます。アプリごとの指定はできません。
- 候補があった行には「おすすめの共有相手はいません」と表示され、余白が残ります。
- 起動直後は、適用されるまで候補が出ることがあります。
- 独自の共有画面を持つアプリには効きません。
- メインユーザー（user 0）のみ対象です。

## ビルド

```sh
git archive --format=zip -o no-direct-share.zip HEAD
```
