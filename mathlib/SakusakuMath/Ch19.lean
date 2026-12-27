import Mathlib.Tactic

namespace Ch19

-- 第19章 Mathlib サンプルコード

theorem poly_example (a b : ℤ) : (a + b) ^ 2 = a ^ 2 + 2 * a * b + b ^ 2 := by
  ring

theorem linarith_example (x y : ℚ) (h1 : x + 2 * y ≤ 10) (h2 : 3 * x - 2 * y ≤ 6) :
    x ≤ 4 := by
  linarith

theorem norm_num_example : (123 : ℚ) / 3 + 59 = 100 := by
  norm_num

theorem push_not_example (P : ℕ → Prop) (h : ¬ ∀ n, P n) : ∃ n, ¬ P n := by
  push Not at h
  exact h

theorem use_example : ∃ n : ℕ, n ^ 2 = 49 := by
  use 7
  norm_num

-- ハンズオン：代数と不等式
theorem am_gm_two (a b : ℚ) : 2 * a * b ≤ a ^ 2 + b ^ 2 := by
  have h : 0 ≤ (a - b) ^ 2 := sq_nonneg (a - b)
  linarith

end Ch19
