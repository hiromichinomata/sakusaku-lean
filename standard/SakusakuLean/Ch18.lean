namespace Ch18

-- 第18章 サンプルコード（依存型と証明付きデータ）
-- 依存関数（Π型）
def makeZeros (n : Nat) : List Nat := List.replicate n 0

-- 依存ペア（Σ型）
def someSizedList : (n : Nat) × Vector Nat n :=
  ⟨3, #v[10, 20, 30]⟩

#eval someSizedList.1

-- 部分型（Subtype）
def PosNat := { n : Nat // n > 0 }

def divByPos (a : Nat) (b : PosNat) : Nat :=
  a / b.val

def twoPos : PosNat := ⟨2, by omega⟩
#eval divByPos 10 twoPos

-- Fin n
def getAt {α : Type} {n : Nat} (v : Vector α n) (i : Fin n) : α :=
  v[i]

#eval getAt #v["a", "b", "c"] ⟨1, by omega⟩

-- 帰納的定義の長さ付きリスト Vec
inductive Vec (α : Type) : Nat → Type where
  | nil : Vec α 0
  | cons {n : Nat} (head : α) (tail : Vec α n) : Vec α (n + 1)
  deriving Repr

def Vec.head {α : Type} {n : Nat} : Vec α (n + 1) → α
  | .cons h _ => h

def Vec.append {α : Type} {m n : Nat} : Vec α m → Vec α n → Vec α (n + m)
  | .nil, ys => ys
  | .cons x xs, ys => .cons x (xs.append ys)

def Vec.zipWith {α β γ : Type} {n : Nat} (f : α → β → γ) :
    Vec α n → Vec β n → Vec γ n
  | .nil, .nil => .nil
  | .cons a as, .cons b bs => .cons (f a b) (Vec.zipWith f as bs)

def Vec.get {α : Type} {n : Nat} : Vec α n → Fin n → α
  | .cons a _, ⟨0, _⟩ => a
  | .cons _ as, ⟨k + 1, h⟩ => as.get ⟨k, by omega⟩

def v1 : Vec Nat 3 := .cons 1 (.cons 2 (.cons 3 .nil))
def v2 : Vec Nat 3 := .cons 10 (.cons 20 (.cons 30 .nil))

#eval v1.head
#eval Vec.zipWith (· + ·) v1 v2
#eval v1.get ⟨2, by omega⟩

end Ch18
