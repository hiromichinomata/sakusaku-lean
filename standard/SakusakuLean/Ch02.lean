namespace Ch02

-- 第2章 サンプルコード
#eval 1 + 2
#eval 10 * (3 + 4)
#eval "こんにちは、Lean 4！"

#check 42
#check "こんにちは"
#check true
#check Nat.add

theorem one_add_one : 1 + 1 = 2 := by
  rfl

theorem two_times_three : 2 * 3 = 6 := by
  rfl

example : "Lean " ++ "4" = "Lean 4" := by
  rfl

theorem add_zero_right (n : Nat) : n + 0 = n := by
  rfl

end Ch02
