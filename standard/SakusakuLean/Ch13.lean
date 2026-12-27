namespace Ch13

-- 第13章 サンプルコード（数学的帰納法）
theorem zero_add_nat (n : Nat) : 0 + n = n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    rw [Nat.add_succ, ih]

def sumTo : Nat → Nat
  | 0 => 0
  | n + 1 => sumTo n + (n + 1)

theorem two_mul_sumTo (n : Nat) : 2 * sumTo n = n * (n + 1) := by
  induction n with
  | zero => rfl
  | succ k ih =>
    calc
      2 * sumTo (k + 1) = 2 * (sumTo k + (k + 1)) := rfl
      _ = 2 * sumTo k + 2 * (k + 1) := by rw [Nat.mul_add]
      _ = k * (k + 1) + 2 * (k + 1) := by rw [ih]
      _ = (k + 2) * (k + 1) := by rw [← Nat.add_mul]
      _ = (k + 1) * (k + 2) := by rw [Nat.mul_comm]

-- リストの帰納法
def myAppend {α : Type} : List α → List α → List α
  | [], ys => ys
  | x :: xs, ys => x :: myAppend xs ys

def myRev {α : Type} : List α → List α
  | [] => []
  | x :: xs => myAppend (myRev xs) [x]

theorem myAppend_nil {α : Type} (xs : List α) : myAppend xs [] = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp [myAppend, ih]

theorem myAppend_assoc {α : Type} (xs ys zs : List α) :
    myAppend (myAppend xs ys) zs = myAppend xs (myAppend ys zs) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp [myAppend, ih]

theorem myRev_append {α : Type} (xs ys : List α) :
    myRev (myAppend xs ys) = myAppend (myRev ys) (myRev xs) := by
  induction xs with
  | nil =>
    simp [myAppend, myRev, myAppend_nil]
  | cons x xs ih =>
    simp [myAppend, myRev, ih, myAppend_assoc]

theorem myRev_myRev {α : Type} (xs : List α) : myRev (myRev xs) = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp [myRev, myRev_append, myAppend, ih]

-- 二分木の帰納法
inductive Tree (α : Type) where
  | leaf
  | node (l : Tree α) (v : α) (r : Tree α)

def Tree.mirror {α : Type} : Tree α → Tree α
  | .leaf => .leaf
  | .node l v r => .node r.mirror v l.mirror

theorem Tree.mirror_mirror {α : Type} (t : Tree α) : t.mirror.mirror = t := by
  induction t with
  | leaf => rfl
  | node l v r ihl ihr =>
    simp [Tree.mirror, ihl, ihr]

end Ch13
