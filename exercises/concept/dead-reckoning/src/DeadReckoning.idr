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
  a + b = ?plusVector_rhs
  a * b = MkVector (a.x * b.x) (a.y * b.y)
  fromInteger n = ?fromIntegerVector_rhs

export
Neg Vector where
  negate a = ?negateVector_rhs
  a - b = ?minusVector_rhs

export
(*.) : Integer -> Vector -> Vector
times *. stride = ?repeatStride_rhs

export
course : Vector -> List Vector -> List Vector
course start strides = ?course_rhs

export
(<->) : Vector -> Vector -> Integer
a <-> b = ?distance_rhs
