namespace Ch11

-- 第11章 サンプルコード（タクティク証明と等式の書き換え）
theorem eq_rfl_example (n : Nat) : n + 0 = n := by
  rfl

theorem rw_example (a b : Nat) (h : a = b) : a + 1 = b + 1 := by
  rw [h]

theorem rw_rev_example (a b : Nat) (h : a = b) : b + 1 = a + 1 := by
  rw [← h]

theorem intro_apply_example (P Q R : Prop) (hpq : P → Q) (hqr : Q → R) : P → R := by
  intro hp
  apply hqr
  apply hpq
  exact hp

theorem assumption_example (P Q : Prop) (hp : P) (_hq : Q) : P := by
  assumption

theorem calc_example (a b c : Nat) (h1 : a = b + 1) (h2 : b = c * 2) : a = c * 2 + 1 := by
  calc
    a = b + 1 := h1
    _ = c * 2 + 1 := by rw [h2]

theorem symm_trans_example (a b c : Nat) (h1 : b = a) (h2 : b = c) : a = c :=
  Eq.trans (Eq.symm h1) h2

end Ch11
