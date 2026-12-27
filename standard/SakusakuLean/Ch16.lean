namespace Ch16

-- 第16章 サンプルコード（型クラスとインスタンス）
class Describable (α : Type) where
  describe : α → String

instance : Describable Nat where
  describe n := s!"自然数 {n}"

instance : Describable Bool where
  describe b := if b then "真" else "偽"

def printDesc {α : Type} [Describable α] (x : α) : String :=
  s!"[{Describable.describe x}]"

#eval printDesc (42 : Nat)
#eval printDesc true

-- 独自の複素数型（整数成分のガウス整数）
structure GaussInt where
  re : Int
  im : Int
  deriving BEq, Repr

instance : ToString GaussInt where
  toString z :=
    if z.im >= 0 then s!"{z.re} + {z.im}i"
    else s!"{z.re} - {-z.im}i"

instance : Add GaussInt where
  add a b := { re := a.re + b.re, im := a.im + b.im }

instance : Mul GaussInt where
  mul a b := { re := a.re * b.re - a.im * b.im, im := a.re * b.im + a.im * b.re }

instance (n : Nat) : OfNat GaussInt n where
  ofNat := { re := n, im := 0 }

def z1 : GaussInt := { re := 1, im := 2 }
def z2 : GaussInt := { re := 3, im := -1 }
#eval toString (z1 + z2)
#eval toString (z1 * z2)
#eval toString (z1 + 5)

-- Decidable の例
def isEven (n : Nat) : Prop := n % 2 = 0

instance (n : Nat) : Decidable (isEven n) :=
  inferInstanceAs (Decidable (n % 2 = 0))

theorem even_10 : isEven 10 := by decide
#eval if isEven 10 then "偶数" else "奇数"

end Ch16
