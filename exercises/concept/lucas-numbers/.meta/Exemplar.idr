module LucasNumbers

import Data.Stream

export
total
sumsFrom : Integer -> Integer -> Stream Integer
sumsFrom first second = first :: sumsFrom second (first + second)

export
total
lucasNumbers : Stream Integer
lucasNumbers = sumsFrom 2 1

export
total
generate : Nat -> List Integer
generate count = take count lucasNumbers

export
lucasUpTo : Integer -> List Integer
lucasUpTo limit = takeBefore (> limit) lucasNumbers

export
total
ratios : Stream Integer -> Stream Double
ratios numbers =
  cast (head (tail numbers)) / cast (head numbers) :: ratios (tail numbers)
