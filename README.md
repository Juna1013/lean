# Lean Practice 📐

Lean Practice は、Lean 4 と Mathlib を使って基本的な計算や証明を練習するためのリポジトリです。

## Article 📝

解説記事は Zenn で公開しています。

- <https://zenn.dev/jun1013/articles/a491b2f42afe0a>

## Setup locally 🖥️

Lean Practice の環境をローカルで構築する場合は以下の手順に従ってください。

### Attention

- 事前に [Elan](https://lean-lang.org/install/) と Git をインストールしておく必要があります。
- Lean 本体のバージョンは `lean-toolchain` (`v4.32.0`)、Mathlib などの依存関係は `lake-manifest.json` に固定されています。

### 1. clone git repository

```bash
git clone "https://github.com/Juna1013/lean" && cd "./lean"
```

### 2. install dependencies

```bash
lake update
lake exe cache get
```

## Build 📦

プロジェクト内の全サンプルをビルドして確認します。

```bash
lake build
```

個別のファイルを確認する場合は、プロジェクトルートで Lake 環境を使って Lean を実行します。

```bash
lake env lean LeanPractice/sample06.lean
```

`lean LeanPractice/sample06.lean` のように Lean を直接実行すると、Mathlib の検索パスが設定されないため `unknown module prefix 'Mathlib'` になります。
