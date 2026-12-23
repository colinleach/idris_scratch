module DeadReckoning

export infixl 9 *.
export infix 7 <->

public export
record Vector where
  constructor MkVector
  x : Integer
  y : Integer

export
Num Vector where
  a + b = MkVector (a.x + b.x) (a.y + b.y)
  a * b = MkVector (a.x * b.x) (a.y * b.y)
  fromInteger n = MkVector n n

export
Neg Vector where
  negate a = MkVector (negate a.x) (negate a.y)
  a - b = MkVector (a.x - b.x) (a.y - b.y)

export
(*.) : Integer -> Vector -> Vector
times *. stride = MkVector (times * stride.x) (times * stride.y)

export
course : Vector -> List Vector -> List Vector
course start [] = [start]
course start (stride :: rest) = start :: course (start + stride) rest

export
(<->) : Vector -> Vector -> Integer
a <-> b = abs (a.x - b.x) + abs (a.y - b.y)
