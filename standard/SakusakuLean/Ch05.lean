namespace Ch05

-- 第5章 サンプルコード（関数型プログラミングの基礎）
def inc (n : Nat) : Nat := n + 1
#eval (fun n => n * 2) 7

-- カリー化と部分適用
def add (a b : Nat) : Nat := a + b
def add10 : Nat → Nat := add 10
#check add
#check add 10
#eval add10 5

-- 高階関数
def applyN (n : Nat) (f : Nat → Nat) (x : Nat) : Nat :=
  match n with
  | 0 => x
  | k + 1 => applyN k f (f x)

#eval applyN 4 (fun x => x * 2) 1

-- 関数合成とパイプライン
def double (n : Nat) : Nat := n * 2
def doubleThenInc : Nat → Nat := inc ∘ double
#eval doubleThenInc 5

#eval 5 |> double |> inc |> (fun n => n * 10)

-- ハンズオン：データ変換パイプライン
def normalize (s : String) : String := s.trimAscii.toString
def parsePrices (xs : List String) : List Nat :=
  xs.filterMap (fun s => (normalize s).toNat?)

def pipeline (raw : List String) : Nat :=
  raw
  |> parsePrices
  |> List.filter (fun p => p >= 500)
  |> List.map (fun p => p + p / 10)
  |> List.foldl (· + ·) 0

#eval pipeline [" 300 ", "1000", "abc", " 500", "2000 "]

end Ch05
