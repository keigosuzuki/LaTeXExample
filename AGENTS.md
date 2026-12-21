# LaTeXExample

学会、論文誌、学位論文、ミーティング等の各種 LaTeX (upLaTeX / pLaTeX / LuaLaTeX) テンプレート、スタイルファイル、TeXstudio 設定を管理する。

---

## 1. 構成

- `sty/`: 非標準スタイルファイル（`mcode/`）
- `template/`: 学会・研究会・学位論文ごとの文書テンプレート
  - `eeis/`: 電気系輪講・学内ゼミ発表資料
  - `faq/`: LaTeX 基礎・FAQ 解説ドキュメント
  - `preamble/`: 用途別プリアンブルスタイル集 (`preamble_common.sty`, `preamble_mae.sty`, `preamble_ri.sty`)
  - `thesis/`: 学位論文・要約テンプレート
    - `thesis_ja/`: 標準 卒論・修論テンプレート（`ujreport` + `thesis_ja.sty`, 分割コンパイル・章単体ビルド対応）
    - `thesis_book/`: 博論・冊子両面テンプレート（`jsbook`, 分割コンパイル・章単体ビルド対応）
    - `thesis_short/`: 中間報告・枚数制限ありテンプレート（`jsarticle`, 単一ファイル）
    - `abstract/`: A4・2段組み要約テンプレート（`midterm_boxed/`, `midterm_simple/`, `final_defense/`）
    - `extras/`: 表紙 `.docx`（`front_page/`）・発表文献リスト作例（`publication_example.tex`）
- `texstudio/`: TeXstudio 設定プロファイル (`.txsprofile`)
- `utils/`: 文書処理用ユーティリティスクリプト (`zen2han.sh` 等)

---

## 2. 運用ガイドライン

- **ResearchPub との連携**:
  学会発表（RSJ, SSS, ISS等）や学位論文・輪講原稿を作成する際は、本リポジトリのテンプレートをひな形としてコピーして活用する。
- **分割コンパイル運用（`thesis_ja/`, `thesis_book/`）**:
  - `main/` と `chapter/` を並列配置し、図（`fig/`）と参考文献（`ref.bib`）を直下に置くことで、親・子どちらからも同一の参照構成とする。
  - `main/.latexmkrc` および `chapter/.latexmkrc` で `BIBINPUTS` / `TEXINPUTS`（および章単体ビルド時の `$out_dir = 'build'`）を設定する。
  - 親ファイルで `\def\isparent{}` を定義し、各章末の `\subbib` を単体ビルド時のみ展開することで、参考文献の重複出力を防ぐ。
  - `thesis_ja.sty` および `geometry` は `main/preamble.sty` 側で読み込むことで、親・子のレイアウト（フォントサイズ・行間・余白）を完全一致させる。
- **文字コード・コンパイル環境**:
  - 全ての `.tex` ソースは **UTF-8** で管理する。
  - コンパイル環境は **TeX Live / MacTeX** を標準とし、`latexmk` 経由での自動ビルド（`~/.latexmkrc` 参照）を推奨する。
- **プリアンブルのモダン化**:
  新規スタイル・文書作成時は非推奨パッケージ（`epsf`, `subfigure`, `times` 等）を避け、標準的なモダンパッケージ（`graphicx`, `subcaption`, `newtxtext`, `bm` 等）を使用する。
