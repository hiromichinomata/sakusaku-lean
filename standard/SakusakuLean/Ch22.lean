namespace Ch22

-- 第22章 サンプルコード（挿入ソートの正当性証明：Mathlib なしで完結！）
def insertSorted (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≤ y then x :: y :: ys else y :: insertSorted x ys

def insertionSort : List Nat → List Nat
  | [] => []
  | x :: xs => insertSorted x (insertionSort xs)

#eval insertionSort [3, 1, 4, 1, 5, 9, 2]

-- 仕様1: ソート済み
inductive Sorted : List Nat → Prop where
  | nil : Sorted []
  | single (x : Nat) : Sorted [x]
  | cons {x y : Nat} {ys : List Nat} (hxy : x ≤ y) (h : Sorted (y :: ys)) :
      Sorted (x :: y :: ys)

-- 仕様2: 置換（各要素の出現回数が一致）
def count (a : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => (if x == a then 1 else 0) + count a xs

def SameElements (xs ys : List Nat) : Prop :=
  ∀ a : Nat, count a xs = count a ys

theorem sorted_insert (x : Nat) (xs : List Nat) (h : Sorted xs) :
    Sorted (insertSorted x xs) := by
  induction h with
  | nil =>
    exact Sorted.single x
  | single y =>
    unfold insertSorted
    split
    · exact Sorted.cons (by assumption) (Sorted.single y)
    · exact Sorted.cons (by omega) (Sorted.single x)
  | @cons y z zs hyz hzs ih =>
    unfold insertSorted
    split
    · exact Sorted.cons (by assumption) (Sorted.cons hyz hzs)
    · unfold insertSorted at ih ⊢
      by_cases hxz : x ≤ z
      · simp [hxz] at ih ⊢
        exact Sorted.cons (by omega) ih
      · simp [hxz] at ih ⊢
        exact Sorted.cons hyz ih

theorem insertionSort_sorted (xs : List Nat) : Sorted (insertionSort xs) := by
  induction xs with
  | nil => exact Sorted.nil
  | cons x xs ih => exact sorted_insert x (insertionSort xs) ih

theorem count_insert (a x : Nat) (xs : List Nat) :
    count a (insertSorted x xs) = (if x == a then 1 else 0) + count a xs := by
  induction xs with
  | nil => simp [insertSorted, count]
  | cons y ys ih =>
    unfold insertSorted
    split
    · simp [count]
    · simp [count, ih]
      omega

theorem insertionSort_sameElements (xs : List Nat) :
    SameElements (insertionSort xs) xs := by
  intro a
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp [insertionSort, count_insert, count, ih]

end Ch22
