namespace Ch15

-- 第15章 サンプルコード（構造化された証明を書く）
theorem have_example (a b c : Nat) (h1 : a ≤ b) (h2 : b ≤ c) : a + 1 ≤ c + 1 := by
  have h_ac : a ≤ c := Nat.le_trans h1 h2
  omega

theorem let_show_example (n : Nat) : (n + 1) + (n + 1) = 2 * n + 2 := by
  let m := n + 1
  show m + m = 2 * n + 2
  omega

theorem suffices_example (a b : Nat) (h : a = b) : a * 2 + 1 = b * 2 + 1 := by
  suffices h2 : a * 2 = b * 2 by
    rw [h2]
  rw [h]

theorem refine_example (n : Nat) : ∃ k : Nat, k > n ∧ k % 2 = 1 := by
  refine ⟨2 * n + 1, ?_, ?_⟩
  · omega
  · omega

-- 補題分割ハンズオン
def sumList : List Nat → Nat
  | [] => 0
  | x :: xs => x + sumList xs

theorem sumList_append (xs ys : List Nat) :
    sumList (xs ++ ys) = sumList xs + sumList ys := by
  induction xs with
  | nil => simp [sumList]
  | cons x xs ih =>
    simp [sumList, ih]
    omega

theorem sumList_reverse (xs : List Nat) : sumList xs.reverse = sumList xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have h1 : (x :: xs).reverse = xs.reverse ++ [x] := by simp
    rw [h1, sumList_append, ih]
    simp [sumList]
    omega

end Ch15
