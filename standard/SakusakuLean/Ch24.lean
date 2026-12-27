namespace Ch24

-- 第24章 サンプルコード（状態機械とゲームロジック：三目並べ）
inductive Player where
  | X | O
  deriving BEq, DecidableEq, Repr

def Player.other : Player → Player
  | .X => .O
  | .O => .X

abbrev Cell := Option Player
abbrev Board := Fin 9 → Cell

def emptyBoard : Board := fun _ => none

def countMark (p : Player) (b : Board) : Nat :=
  (List.finRange 9).countP (fun i => b i == some p)

structure GameState where
  board : Board
  turn : Player

def initialState : GameState :=
  { board := emptyBoard, turn := .X }

def winLines : List (Fin 9 × Fin 9 × Fin 9) :=
  [ (0, 1, 2), (3, 4, 5), (6, 7, 8),
    (0, 3, 6), (1, 4, 7), (2, 5, 8),
    (0, 4, 8), (2, 4, 6) ]

def hasWon (p : Player) (b : Board) : Bool :=
  winLines.any (fun (a, c, d) => b a == some p && b c == some p && b d == some p)

def isOver (b : Board) : Bool :=
  hasWon .X b || hasWon .O b || (List.finRange 9).all (fun i => (b i).isSome)

def updateBoard (b : Board) (pos : Fin 9) (p : Player) : Board :=
  fun i => if i = pos then some p else b i

def playMove (s : GameState) (pos : Fin 9) : Except String GameState :=
  if isOver s.board then
    .error "すでに終局しています"
  else if (s.board pos).isSome then
    .error "すでに石が置かれています"
  else
    .ok { board := updateBoard s.board pos s.turn, turn := s.turn.other }

-- 性質1: 初期盤面では誰も勝っていない
theorem initial_no_winner : hasWon .X emptyBoard = false ∧ hasWon .O emptyBoard = false := by
  decide

-- 性質2: 空きマスに X が置いたあと、そのマスは some .X になる
theorem updateBoard_self (b : Board) (pos : Fin 9) (p : Player) :
    updateBoard b pos p pos = some p := by
  simp [updateBoard]

-- 性質3: 他のマスは変わらない
theorem updateBoard_other (b : Board) (pos i : Fin 9) (p : Player) (h : i ≠ pos) :
    updateBoard b pos p i = b i := by
  simp [updateBoard, h]

-- 性質4: 合法な1手を進めると手番が必ず入れ替わる
theorem playMove_switches_turn (s s' : GameState) (pos : Fin 9)
    (h : playMove s pos = .ok s') : s'.turn = s.turn.other := by
  unfold playMove at h
  split at h
  · contradiction
  · split at h
    · contradiction
    · injection h with hEq
      rw [← hEq]

-- 性質5: X と O が同時に勝っている盤面では次の手が打てない
theorem no_move_after_win (s : GameState) (pos : Fin 9) (p : Player)
    (hw : hasWon p s.board = true) :
    ∃ msg, playMove s pos = .error msg := by
  unfold playMove isOver
  cases p
  · simp [hw]
  · simp [hw]

end Ch24
