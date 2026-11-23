-- 第3章 ハンズオン CLI 計算プログラム
def taxIncluded (price : Nat) : Nat :=
  let tax := price / 10
  price + tax

def splitBill (total people : Nat) : String :=
  if people == 0 then
    "人数は1以上を指定してください"
  else
    let perPerson := total / people
    let rem := total % people
    s!"1人あたり {perPerson} 円（あまり {rem} 円）"

def main (args : List String) : IO Unit := do
  match args with
  | ["tax", priceStr] =>
    match priceStr.toNat? with
    | some price =>
      IO.println s!"税抜 {price} 円 → 税込 {taxIncluded price} 円"
    | none =>
      IO.println s!"数値として読めませんでした: {priceStr}"
  | ["split", totalStr, peopleStr] =>
    match totalStr.toNat?, peopleStr.toNat? with
    | some total, some people =>
      IO.println (splitBill total people)
    | _, _ =>
      IO.println "合計金額と人数には0以上の整数を指定してください"
  | _ =>
    IO.println "使い方:"
    IO.println "  lake exe hello_lean tax <価格>"
    IO.println "  lake exe hello_lean split <合計> <人数>"
