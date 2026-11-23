# サクサクLean 4 — サンプルコード

『サクサクLean 4』の章ごとのサンプルコード・証明集です。  
本書で扱うすべてのコードと証明を **Lean 4 `v4.36.0`** で検証済みです。

## 構成

| ディレクトリ | 対象章 | 依存関係 | ビルドの目安 |
|-------------|--------|---------|-------------|
| [`standard/`](standard/) | 第1〜4部（第2〜18章）・第6部（第22〜24章） | Lean 4 本体のみ | 数秒 |
| [`mathlib/`](mathlib/) | 第5部（第19〜21章） | Lean 4 ＋ Mathlib `v4.36.0` | キャッシュ取得後に数秒 |

## 必要な環境

- [Elan](https://lean-lang.org/)（Lean 4 バージョン管理）
- Lean 4 `v4.36.0`（各ディレクトリの `lean-toolchain` で自動指定されます）

## 動かし方

### 1. 標準パート（第2〜18章・第22〜24章）

```bash
cd standard
lake build
```

第3章のコマンドライン計算プログラムを実行する例：

```bash
lake exe hello_lean tax 1000
lake exe hello_lean split 10000 3
```

### 2. Mathlib パート（第19〜21章）

```bash
cd mathlib
lake exe cache get
lake build
```

## 章とファイルの対応

### `standard/`（`SakusakuLean`）

| 章 | ファイル | 内容 |
|----|---------|------|
| 第2章 | `SakusakuLean/Ch02.lean` | `#eval`・`#check`・最初の証明（`rfl`） |
| 第3章 | `SakusakuLean/Ch03.lean`・`Main.lean` | 基本型・飽和減算・`def`・`let`・CLI 計算プログラム |
| 第4章 | `SakusakuLean/Ch04.lean` | 型推論・多相型・暗黙引数 `{α : Type}` |
| 第5章 | `SakusakuLean/Ch05.lean` | ラムダ式・部分適用・高階関数・パイプライン `\|>` |
| 第6章 | `SakusakuLean/Ch06.lean` | `if`・`match`・`Option`・`Except`・`Sum`・入力パーサ |
| 第7章 | `SakusakuLean/Ch07.lean` | `structure`・`inductive`・二分木・数式 AST 評価器 |
| 第8章 | `SakusakuLean/Ch08.lean` | 再帰・`List`・`Array`・`termination_by`・`BTree` 操作 |
| 第9章 | `SakusakuLean/Ch09.lean` | `namespace`・`open`・`private`・`protected`・`#guard` |
| 第10章 | `SakusakuLean/Ch10.lean` | `Prop`・Curry–Howard 対応・項証明 |
| 第11章 | `SakusakuLean/Ch11.lean` | タクティク基礎・`rfl`・`rw`・`intro`・`apply`・`calc` |
| 第12章 | `SakusakuLean/Ch12.lean` | 論理演算・量化子・古典論理・ド・モルガンの法則 |
| 第13章 | `SakusakuLean/Ch13.lean` | 数学的帰納法・和の公式・`myRev_myRev`・二分木の反転 |
| 第14章 | `SakusakuLean/Ch14.lean` | 標準タクティク（`simp`・`omega`・`decide`・`split`・`contradiction`） |
| 第15章 | `SakusakuLean/Ch15.lean` | 構造化証明（`have`・`let`・`show`・`suffices`・`refine`）・`sumList_reverse` |
| 第16章 | `SakusakuLean/Ch16.lean` | 型クラスとインスタンス・`GaussInt`・`Decidable` |
| 第17章 | `SakusakuLean/Ch17.lean` | `Functor`・`Monad`・`do` 記法・`StateM`・`evalM` |
| 第18章 | `SakusakuLean/Ch18.lean` | 依存型・部分型 `PosNat`・`Fin n`・長さ付きリスト `Vec` |
| 第22章 | `SakusakuLean/Ch22.lean` | 挿入ソートの完全正当性証明（`Sorted`・`SameElements`） |
| 第23章 | `SakusakuLean/Ch23.lean` | 順序不変条件付き二分探索木（`IsBST`・`isBST_insert`・`contains_insert_self`） |
| 第24章 | `SakusakuLean/Ch24.lean` | 三目並べの状態機械と安全性証明 |

### `mathlib/`（`SakusakuMath`）

| 章 | ファイル | 内容 |
|----|---------|------|
| 第19章 | `SakusakuMath/Ch19.lean` | `ring`・`linarith`・`norm_num`・`push Not`・`use`・相加相乗平均の基本形 |
| 第20章 | `SakusakuMath/Ch20.lean` | 数論（偶数・整除・合同式・素数）・ユークリッドの定理（素数の無限性） |
| 第21章 | `SakusakuMath/Ch21.lean` | 集合 `Set α`・単射の合成・群の逆元の一意性・準同型・実数列の極限 |
