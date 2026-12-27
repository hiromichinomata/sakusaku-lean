namespace Ch06

-- 第6章 サンプルコード（条件分岐とパターンマッチ）
def classify (n : Int) : String :=
  if n > 0 then "正"
  else if n < 0 then "負"
  else "ゼロ"

#eval classify 5
#eval classify (-3)
#eval classify 0

def dayType (d : String) : String :=
  match d with
  | "Sat" | "Sun" => "休日"
  | _ => "平日"

#eval dayType "Sat"
#eval dayType "Wed"

-- Option
def safeDiv (a b : Nat) : Option Nat :=
  if b == 0 then none else some (a / b)

#eval safeDiv 10 2
#eval safeDiv 10 0

def showDiv (a b : Nat) : String :=
  match safeDiv a b with
  | some q => s!"答えは {q}"
  | none => "0では割れません"

#eval showDiv 10 2
#eval showDiv 10 0

-- Except と Sum
def parseAge (s : String) : Except String Nat :=
  match s.toNat? with
  | none => Except.error s!"数値ではありません: {s}"
  | some n =>
    if n > 150 then Except.error s!"年齢が大きすぎます: {n}"
    else Except.ok n

#eval parseAge "20"
#eval parseAge "abc"
#eval parseAge "200"

def labelResult (r : Sum String Nat) : String :=
  match r with
  | Sum.inl msg => s!"メッセージ: {msg}"
  | Sum.inr n => s!"数値: {n}"

#eval labelResult (Sum.inl "OK")
#eval labelResult (Sum.inr 42)

-- ハンズオン：入力パーサ
def parseUser (name ageStr : String) : Except String (String × Nat) :=
  let trimmed := name.trimAscii.toString
  if trimmed.isEmpty then
    Except.error "名前が空です"
  else
    match parseAge ageStr with
    | Except.ok age => Except.ok (trimmed, age)
    | Except.error err => Except.error err

#eval parseUser " 初花 " "20"
#eval parseUser "  " "20"
#eval parseUser "初花" "xyz"

end Ch06
