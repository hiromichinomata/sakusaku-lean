namespace Ch07

-- 第7章 サンプルコード（構造体と代数的データ型）
structure User where
  name : String
  age : Nat
  deriving Repr

def hatsuka : User := { name := "初花", age := 20 }
#eval hatsuka
#eval hatsuka.name
#eval { hatsuka with age := 21 }

inductive TrafficLight where
  | red
  | yellow
  | green
  deriving Repr

def action (light : TrafficLight) : String :=
  match light with
  | .red => "止まれ"
  | .yellow => "注意"
  | .green => "進め"

#eval action .green
#eval action .red

-- 二分木
inductive Tree (α : Type) where
  | leaf
  | node (left : Tree α) (val : α) (right : Tree α)
  deriving Repr

def sampleTree : Tree Nat :=
  .node (.node .leaf 1 .leaf) 2 (.node .leaf 3 .leaf)

def treeSize {α : Type} : Tree α → Nat
  | .leaf => 0
  | .node l _ r => 1 + treeSize l + treeSize r

#eval treeSize sampleTree

-- ハンズオン：数式 AST と評価器
inductive Expr where
  | lit (n : Int)
  | add (e1 e2 : Expr)
  | sub (e1 e2 : Expr)
  | mul (e1 e2 : Expr)
  | div (e1 e2 : Expr)
  deriving Repr

def evalExpr : Expr → Except String Int
  | .lit n => .ok n
  | .add e1 e2 =>
    match evalExpr e1, evalExpr e2 with
    | .ok v1, .ok v2 => .ok (v1 + v2)
    | .error e, _ | _, .error e => .error e
  | .sub e1 e2 =>
    match evalExpr e1, evalExpr e2 with
    | .ok v1, .ok v2 => .ok (v1 - v2)
    | .error e, _ | _, .error e => .error e
  | .mul e1 e2 =>
    match evalExpr e1, evalExpr e2 with
    | .ok v1, .ok v2 => .ok (v1 * v2)
    | .error e, _ | _, .error e => .error e
  | .div e1 e2 =>
    match evalExpr e1, evalExpr e2 with
    | .ok v1, .ok v2 =>
      if v2 == 0 then .error "0で割れません"
      else .ok (v1 / v2)
    | .error e, _ | _, .error e => .error e

def e1 : Expr := .mul (.add (.lit 2) (.lit 3)) (.sub (.lit 10) (.lit 4))
def e2 : Expr := .div (.lit 10) (.sub (.lit 5) (.lit 5))
#eval evalExpr e1
#eval evalExpr e2

end Ch07
