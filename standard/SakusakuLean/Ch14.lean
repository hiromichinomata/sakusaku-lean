namespace Ch14

-- 第14章 サンプルコード（標準タクティクで証明を自動化する）
def doubleNat (n : Nat) : Nat := n + n

@[simp] theorem doubleNat_def (n : Nat) : doubleNat n = n + n := rfl

theorem simp_example (xs : List Nat) : (xs ++ []).length = xs.length := by
  simp

theorem omega_example (a b : Nat) (h1 : a + b = 10) (h2 : a ≤ 3) : b ≥ 7 := by
  omega

theorem omega_int_example (x y : Int) (h : 2 * x + y = 5) (h2 : y = 1) : x = 2 := by
  omega

theorem decide_example : 17 * 23 = 391 ∧ 10 < 20 := by
  decide

def absDiff (a b : Nat) : Nat :=
  if a ≥ b then a - b else b - a

theorem absDiff_comm (a b : Nat) : absDiff a b = absDiff b a := by
  unfold absDiff
  split <;> split <;> omega

theorem contradiction_example (P : Prop) (h1 : P) (h2 : ¬ P) : 1 = 2 := by
  contradiction

end Ch14
