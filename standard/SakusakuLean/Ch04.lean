namespace Ch04

-- 第4章 サンプルコード（型システムと多相型）
#check (10 : Nat)
#check (-10 : Int)
#check (fun n : Nat => n + 1)

def addThree (a b c : Nat) : Nat := a + b + c
#check addThree
#eval addThree 1 2 3

-- 多相型と暗黙引数
def idExplicit (α : Type) (x : α) : α := x
#eval idExplicit Nat 42
#eval idExplicit String "hello"

def idImplicit {α : Type} (x : α) : α := x
#eval idImplicit 42
#eval idImplicit "hello"
#eval @idImplicit Nat 42

def swap {α β : Type} (p : α × β) : β × α := (p.2, p.1)
#eval swap (1, "one")
#check @swap

def pairWith {α β : Type} (x : α) (y : β) : α × β := (x, y)
def firstOf {α β : Type} (p : α × β) : α := p.1
def secondOf {α β : Type} (p : α × β) : β := p.2
def applyTwice {α : Type} (f : α → α) (x : α) : α := f (f x)

#eval pairWith "Lean" 4
#eval firstOf (pairWith "Lean" 4)
#eval applyTwice (fun n => n + 3) 10
#eval applyTwice (fun s => s ++ "!") "すごい"

end Ch04
