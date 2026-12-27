namespace Ch10

-- 第10章 サンプルコード（命題と型の関係 Curry-Howard 対応）
#check (1 + 1 = 2)
#check Prop
#check Type
#check True
#check False

theorem true_proof : True := True.intro

theorem false_elim_example (P : Prop) (h : False) : P :=
  False.elim h

-- 関数としての証明（項証明）
theorem my_imp_self (P : Prop) : P → P :=
  fun hp => hp

theorem imp_trans (P Q R : Prop) : (P → Q) → (Q → R) → (P → R) :=
  fun hpq hqr hp => hqr (hpq hp)

theorem and_comm_term (P Q : Prop) : P ∧ Q → Q ∧ P :=
  fun h => And.intro h.right h.left

theorem curry_prop (P Q R : Prop) : (P ∧ Q → R) → (P → Q → R) :=
  fun f hp hq => f (And.intro hp hq)

#check imp_trans
#check and_comm_term

end Ch10
