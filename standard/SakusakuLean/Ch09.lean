namespace Ch09

-- 第9章 サンプルコード（名前空間・モジュール・テスト）
namespace Geometry

structure Point where
  x : Int
  y : Int
  deriving Repr, BEq

private def square (n : Int) : Int := n * n

def distSq (p q : Point) : Int :=
  square (p.x - q.x) + square (p.y - q.y)

protected def origin : Point := { x := 0, y := 0 }

end Geometry

#eval Geometry.distSq Geometry.origin { x := 3, y := 4 }

open Geometry in
#eval distSq Geometry.origin { x := 3, y := 4 }

#guard Geometry.distSq Geometry.origin { x := 3, y := 4 } == 25
#guard Geometry.distSq { x := 1, y := 1 } { x := 1, y := 1 } == 0

end Ch09
