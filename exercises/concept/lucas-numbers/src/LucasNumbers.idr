module LucasNumbers

import Data.Stream

export
total
sumsFrom : Integer -> Integer -> Stream Integer
sumsFrom first second = ?sumsFrom_rhs

export
total
lucasNumbers : Stream Integer
lucasNumbers = ?lucasNumbers_rhs

export
total
generate : Nat -> List Integer
generate count = ?generate_rhs

export
lucasUpTo : Integer -> List Integer
lucasUpTo limit = ?lucasUpTo_rhs

export
total
ratios : Stream Integer -> Stream Double
ratios numbers = ?ratios_rhs
