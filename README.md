# Lean Practice

Lean 4とMathlibを使って、基本的な計算や証明を練習するためのリポジトリです。

## 必要なもの

- [Elan](https://lean-lang.org/install/)
- Git

Lean本体のバージョンは `lean-toolchain`、Mathlibなどの依存関係は
`lake-manifest.json` に固定されています。

## セットアップ

```bash
git clone <repository-url>
cd lean_practice
lake update
lake exe cache get
```

## ビルド

プロジェクト内の全サンプルを確認します。

```bash
lake build
```

個別のファイルを確認する場合は、プロジェクトルートでLake環境を使って
Leanを実行します。

```bash
lake env lean LeanPractice/sample06.lean
```

`lean LeanPractice/sample06.lean` のようにLeanを直接実行すると、Mathlibの
検索パスが設定されないため `unknown module prefix 'Mathlib'` になります。
# lean
