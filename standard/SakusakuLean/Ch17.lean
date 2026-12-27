namespace Ch17

-- 第17章 サンプルコード（Functor・Monad・do 記法）
#eval (· + 10) <$> some 5
#eval (· + 10) <$> (none : Option Nat)

def safeDiv (a b : Int) : Except String Int :=
  if b == 0 then .error "0で割れません" else .ok (a / b)

-- do 記法で Except をつなぐ
def calcChain (a b c : Int) : Except String Int := do
  let x ← safeDiv a b
  let y ← safeDiv x c
  pure (y + 1)

#eval calcChain 100 5 2
#eval calcChain 100 0 2

-- StateM で状態を純粋に扱う
def tick : StateM Nat Nat := do
  let n ← get
  set (n + 1)
  pure n

def threeTicks : StateM Nat (List Nat) := do
  let a ← tick
  let b ← tick
  let c ← tick
  pure [a, b, c]

#eval threeTicks.run 10

-- ハンズオン：StateM + Except（ExceptT）または簡潔な数式評価器
inductive Expr where
  | lit (n : Int)
  | add (e1 e2 : Expr)
  | div (e1 e2 : Expr)

def evalM : Expr → Except String Int
  | .lit n => pure n
  | .add e1 e2 => do
    let v1 ← evalM e1
    let v2 ← evalM e2
    pure (v1 + v2)
  | .div e1 e2 => do
    let v1 ← evalM e1
    let v2 ← evalM e2
    safeDiv v1 v2

#eval evalM (.add (.lit 3) (.div (.lit 20) (.lit 4)))
#eval evalM (.div (.lit 10) (.lit 0))

end Ch17
