import Mathlib.Data.Set.Basic
import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Basic.Real.Basic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic

namespace Ch21

-- 第21章 集合・写像・代数構造と実数列の入口 サンプルコード

-- 集合の等式
theorem set_inter_comm {α : Type} (s t : Set α) : s ∩ t = t ∩ s := by
  ext x
  simp [and_comm]

-- 単射の合成
theorem comp_injective {α β γ : Type} {f : α → β} {g : β → γ}
    (hf : Function.Injective f) (hg : Function.Injective g) :
    Function.Injective (g ∘ f) := by
  intro a b h
  exact hf (hg h)

-- 群の逆元の一意性
theorem group_inv_unique {G : Type} [Group G] (a b : G) (h : a * b = 1) : b = a⁻¹ := by
  calc
    b = 1 * b := by rw [one_mul]
    _ = (a⁻¹ * a) * b := by rw [inv_mul_cancel]
    _ = a⁻¹ * (a * b) := by rw [mul_assoc]
    _ = a⁻¹ * 1 := by rw [h]
    _ = a⁻¹ := by rw [mul_one]

-- 準同型写像が単位元を単位元へ送ること
theorem monoidHom_map_one {G H : Type} [Group G] [Group H] (f : G →* H) : f 1 = 1 :=
  map_one f

-- ε-N 論法で定数列の極限を証明
def ConvergesTo (u : ℕ → ℝ) (L : ℝ) : Prop :=
  ∀ ε > 0, ∃ N : ℕ, ∀ n ≥ N, |u n - L| < ε

theorem convergesTo_const (c : ℝ) : ConvergesTo (fun _ => c) c := by
  intro ε hε
  use 0
  intro n _
  simpa using hε

-- Filter.Tendsto の入口
theorem tendsto_const_example (c : ℝ) :
    Filter.Tendsto (fun _ : ℕ => c) Filter.atTop (nhds c) :=
  tendsto_const_nhds

end Ch21
