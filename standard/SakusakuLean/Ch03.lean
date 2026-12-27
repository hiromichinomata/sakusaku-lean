namespace Ch03

-- 第3章 サンプルコード
#check (42 : Nat)
#check (-5 : Int)
#check (true : Bool)
#check ("Lean 4" : String)

#eval 1 + 2 * 3
#eval (3 : Nat) - 5
#eval (3 : Int) - 5
#eval 7 / 2
#eval 7 % 2
#eval "Hello, " ++ "Lean!"
#eval (5 == 5)
#eval (3 < 5)

def double (n : Nat) : Nat :=
  n * 2

#eval double 21
#check double
#print double

def areaWithMargin (w h : Nat) : Nat :=
  let base := w * h
  let margin := 10
  base + margin

#eval areaWithMargin 4 5

def taxIncluded (price : Nat) : Nat :=
  let tax := price / 10
  price + tax

#eval taxIncluded 1000
#eval taxIncluded 250

end Ch03
