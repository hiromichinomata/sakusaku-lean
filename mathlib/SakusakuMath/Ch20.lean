import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.Nat.ModEq
import Mathlib.Tactic

namespace Ch20

-- 第20章 数論と離散数学 サンプルコード

theorem even_add_even (a b : ℕ) (ha : Even a) (hb : Even b) : Even (a + b) := by
  rcases ha with ⟨k, rfl⟩
  rcases hb with ⟨m, rfl⟩
  use k + m
  ring

theorem dvd_add_example (d a b : ℕ) (ha : d ∣ a) (hb : d ∣ b) : d ∣ a + b := by
  rcases ha with ⟨k, rfl⟩
  rcases hb with ⟨m, rfl⟩
  use k + m
  ring

theorem modeq_example : 17 ≡ 2 [MOD 5] := by
  decide

theorem prime_seven : Nat.Prime 7 := by
  norm_num

theorem gcd_example : Nat.gcd 48 18 = 6 := by
  decide

-- ハンズオン：素数の無限性（ユークリッドの定理）
theorem euclid_infinitely_many_primes (n : ℕ) : ∃ p, n < p ∧ Nat.Prime p := by
  let m := n.factorial + 1
  have hm : m ≠ 1 := by
    have hpos : 0 < n.factorial := Nat.factorial_pos n
    omega
  obtain ⟨p, hp_prime, hp_dvd⟩ := Nat.exists_prime_and_dvd hm
  use p
  refine ⟨?_, hp_prime⟩
  by_contra hle
  push Not at hle
  have h_dvd_fact : p ∣ n.factorial := Nat.dvd_factorial hp_prime.pos hle
  have h_dvd_one : p ∣ 1 := (Nat.dvd_add_right h_dvd_fact).mp hp_dvd
  exact hp_prime.not_dvd_one h_dvd_one

end Ch20
