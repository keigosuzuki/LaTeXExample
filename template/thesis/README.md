# Thesis Templates（卒業論文・修士論文・博士論文テンプレート）

用途に合ったテンプレートディレクトリを丸ごとコピーして使用してください。

## ディレクトリ構成

| ディレクトリ | 用途 | クラス / 形式 |
| :--- | :--- | :--- |
| `thesis_ja/` | 標準 卒論・修論 | `ujreport` + `thesis_ja.sty`（片面・1段組み・分割コンパイル対応） |
| `thesis_book/` | 博論・冊子形式 | `jsbook`（両面・1段組み・分割コンパイル対応） |
| `thesis_short/` | 中間報告・枚数制限あり | `jsarticle`（片面・単一ファイル） |
| `abstract/midterm_boxed/` | 中間報告 要約（枠付きヘッダ） | `jsarticle`（A4・2段組み） |
| `abstract/midterm_simple/` | 中間報告 要約（シンプルヘッダ） | `jsarticle`（A4・2段組み） |
| `abstract/final_defense/` | 修士論文要旨（本審査用・Key Words 付き） | `jsarticle`（A4・2段組み） |
| `extras/` | 補助資料 | 表紙 `.docx`（`front_page/`）・発表文献作例（`publication_example.tex`） |

## 分割コンパイル構成（`thesis_ja/`・`thesis_book/`）

```text
thesis_ja/ (or thesis_book/)
├── main/
│   ├── .latexmkrc       # BIBINPUTS に親ディレクトリを設定
│   ├── thesis.tex       # 親ファイル（\def\isparent{} を定義）
│   ├── preamble.sty     # 共通プリアンブル（thesis_ja / geometry / \subbib）
│   └── thesis_ja.sty    # （thesis_ja のみ）スタイルファイル
├── chapter/
│   ├── .latexmkrc       # $out_dir = 'build', BIBINPUTS / TEXINPUTS 設定
│   ├── 00-abstract.tex
│   ├── 01-introduction.tex
│   └── ...              # 本文・付録の末尾に \subbib を配置
├── fig/                 # 図版（\graphicspath{{../fig/}} で親・子共通参照）
└── ref.bib              # 参考文献（\bibliography{ref} で親・子共通参照）
```

### ビルド方法
- **全体ビルド**: `main/` で `latexmk thesis.tex`
- **章単体ビルド**: `chapter/` で `latexmk 01-introduction.tex`（出力は `chapter/build/`）
  - 各章ファイル単体でも `fig/` の図および `ref.bib` の引用が解決され、親ファイルと同一レイアウトでプレビューできます。
  - 親ファイルから `\input` される際は `\isparent` により各章末の `\subbib` が自動で無効化され、論文末尾にのみ参考文献が出力されます。

## 注意
- `dvipdfmx` は `\documentclass` のオプションで指定してください。
- `preamble.sty` 内では `hyperref` -> `color` -> `graphicx` の順で読み込んでください。
- 余白調整は `preamble.sty` 内の `\geometry{...}` で変更してください。
