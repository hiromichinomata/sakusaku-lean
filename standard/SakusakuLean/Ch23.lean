namespace Ch23

-- 第23章 サンプルコード（不変条件を守った二分探索木）
inductive BSTree where
  | leaf
  | node (l : BSTree) (v : Nat) (r : BSTree)
  deriving Repr

def BSTree.insert (x : Nat) : BSTree → BSTree
  | .leaf => .node .leaf x .leaf
  | .node l v r =>
    if x < v then .node (l.insert x) v r
    else if v < x then .node l v (r.insert x)
    else .node l v r

def BSTree.contains (x : Nat) : BSTree → Bool
  | .leaf => false
  | .node l v r =>
    if x < v then l.contains x
    else if v < x then r.contains x
    else true

def AllTree (P : Nat → Prop) : BSTree → Prop
  | .leaf => True
  | .node l v r => AllTree P l ∧ P v ∧ AllTree P r

def IsBST : BSTree → Prop
  | .leaf => True
  | .node l v r => AllTree (· < v) l ∧ AllTree (v < ·) r ∧ IsBST l ∧ IsBST r

theorem allTree_insert {P : Nat → Prop} {x : Nat} {t : BSTree}
    (hx : P x) (ht : AllTree P t) : AllTree P (t.insert x) := by
  induction t with
  | leaf => exact ⟨trivial, hx, trivial⟩
  | node l v r ihl ihr =>
    obtain ⟨hl, hv, hr⟩ := ht
    unfold BSTree.insert
    split
    · exact ⟨ihl hl, hv, hr⟩
    · split
      · exact ⟨hl, hv, ihr hr⟩
      · exact ⟨hl, hv, hr⟩

theorem isBST_insert (x : Nat) (t : BSTree) (h : IsBST t) : IsBST (t.insert x) := by
  induction t with
  | leaf => exact ⟨trivial, trivial, trivial, trivial⟩
  | node l v r ihl ihr =>
    obtain ⟨hl_lt, hr_gt, hl_bst, hr_bst⟩ := h
    unfold BSTree.insert
    split
    · exact ⟨allTree_insert (by assumption) hl_lt, hr_gt, ihl hl_bst, hr_bst⟩
    · split
      · exact ⟨hl_lt, allTree_insert (by assumption) hr_gt, hl_bst, ihr hr_bst⟩
      · exact ⟨hl_lt, hr_gt, hl_bst, hr_bst⟩

theorem contains_insert_self (x : Nat) (t : BSTree) : (t.insert x).contains x = true := by
  induction t with
  | leaf => simp [BSTree.insert, BSTree.contains]
  | node l v r ihl ihr =>
    unfold BSTree.insert
    split
    · simp [BSTree.contains, *]
    · split
      · simp [BSTree.contains, *]
      · simp [BSTree.contains, *]

def sampleBST : BSTree :=
  BSTree.leaf |>.insert 5 |>.insert 2 |>.insert 8 |>.insert 4

#eval sampleBST.contains 4
#eval sampleBST.contains 7

end Ch23
