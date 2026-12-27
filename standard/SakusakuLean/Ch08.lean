namespace Ch08

-- 第8章 サンプルコード（再帰とリスト・配列処理）
def fact : Nat → Nat
  | 0 => 1
  | n + 1 => (n + 1) * fact n

#eval fact 5

def myLen {α : Type} : List α → Nat
  | [] => 0
  | _ :: xs => 1 + myLen xs

def myMap {α β : Type} (f : α → β) : List α → List β
  | [] => []
  | x :: xs => f x :: myMap f xs

def myFilter {α : Type} (p : α → Bool) : List α → List α
  | [] => []
  | x :: xs => if p x then x :: myFilter p xs else myFilter p xs

def myFoldl {α β : Type} (f : β → α → β) (init : β) : List α → β
  | [] => init
  | x :: xs => myFoldl f (f init x) xs

#eval myLen [10, 20, 30]
#eval myMap (· * 2) [1, 2, 3, 4]
#eval myFilter (· % 2 == 0) [1, 2, 3, 4, 5, 6]
#eval myFoldl (· + ·) 0 [1, 2, 3, 4, 5]

-- Array
def scores : Array Nat := #[80, 95, 70]
#eval scores.size
#eval scores[1]?
#eval scores.push 100

-- termination_by
def gcdStep (a b : Nat) : Nat :=
  match b with
  | 0 => a
  | b + 1 => gcdStep (b + 1) (a % (b + 1))
termination_by b
decreasing_by exact Nat.mod_lt a (Nat.succ_pos b)

#eval gcdStep 48 18

-- ハンズオン：二分木とリスト操作
inductive BTree (α : Type) where
  | leaf
  | node (l : BTree α) (v : α) (r : BTree α)
  deriving Repr

def BTree.toList {α : Type} : BTree α → List α
  | .leaf => []
  | .node l v r => l.toList ++ [v] ++ r.toList

def BTree.height {α : Type} : BTree α → Nat
  | .leaf => 0
  | .node l _ r => 1 + max l.height r.height

def t : BTree Nat :=
  .node (.node .leaf 1 .leaf) 2 (.node .leaf 3 (.node .leaf 4 .leaf))

#eval t.toList
#eval t.height

end Ch08
