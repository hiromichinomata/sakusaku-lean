namespace Ch12

-- 第12章 サンプルコード（論理演算と量化子の証明）
theorem and_comm_tactic (P Q : Prop) : P ∧ Q → Q ∧ P := by
  intro h
  cases h with
  | intro hp hq =>
    constructor
    · exact hq
    · exact hp

theorem or_comm_tactic (P Q : Prop) : P ∨ Q → Q ∨ P := by
  intro h
  cases h with
  | inl hp =>
    right
    exact hp
  | inr hq =>
    left
    exact hq

theorem my_not_and_left (P Q : Prop) (hnp : ¬ P) : ¬ (P ∧ Q) := by
  intro hpq
  exact hnp hpq.left

theorem exfalso_example (P Q : Prop) (hp : P) (hnp : ¬ P) : Q := by
  exfalso
  exact hnp hp

theorem forall_and_distrib (α : Type) (P Q : α → Prop) :
    (∀ x, P x ∧ Q x) → (∀ x, P x) ∧ (∀ x, Q x) := by
  intro h
  constructor
  · intro x
    exact (h x).left
  · intro x
    exact (h x).right

theorem exists_even_gt (n : Nat) : ∃ k : Nat, k > n ∧ k % 2 = 0 := by
  refine ⟨2 * (n + 1), ?_, ?_⟩
  · omega
  · omega

-- 古典論理
theorem dne (P : Prop) : ¬ ¬ P → P := by
  intro hnnp
  by_cases hp : P
  · exact hp
  · exfalso
    exact hnnp hp

theorem de_morgan_1 (P Q : Prop) : ¬ (P ∨ Q) ↔ ¬ P ∧ ¬ Q := by
  constructor
  · intro h
    constructor
    · intro hp
      exact h (Or.inl hp)
    · intro hq
      exact h (Or.inr hq)
  · intro h hpq
    cases hpq with
    | inl hp => exact h.left hp
    | inr hq => exact h.right hq

theorem de_morgan_2 (P Q : Prop) : ¬ (P ∧ Q) ↔ ¬ P ∨ ¬ Q := by
  constructor
  · intro h
    by_cases hp : P
    · right
      intro hq
      exact h ⟨hp, hq⟩
    · left
      exact hp
  · intro h hpq
    cases h with
    | inl hnp => exact hnp hpq.left
    | inr hnq => exact hnq hpq.right

end Ch12
