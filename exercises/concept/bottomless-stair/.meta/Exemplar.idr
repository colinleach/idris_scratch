module BottomlessStair

import Data.Nat

-- Every number is enough fuel for itself, since each step makes it smaller.
total
digitSumWith : (fuel : Nat) -> Nat -> Nat
digitSumWith Z _ = 0
digitSumWith (S fuel) n = mod n 10 + digitSumWith fuel (div n 10)

export
total
digitSum : Nat -> Nat
digitSum n = digitSumWith n n

total
toBinaryWith : (fuel : Nat) -> Nat -> List Nat
toBinaryWith Z n = [n]
toBinaryWith (S fuel) n =
  if n < 2 then [n] else toBinaryWith fuel (div n 2) ++ [mod n 2]

export
total
toBinary : Nat -> List Nat
toBinary n = toBinaryWith n n

-- The second number is the one that gets smaller, so it is the fuel.
total
commonDivisorWith : (fuel : Nat) -> Nat -> Nat -> Nat
commonDivisorWith (S fuel) a (S b) = commonDivisorWith fuel (S b) (mod a (S b))
commonDivisorWith _ a _ = a

export
total
commonDivisor : Nat -> Nat -> Nat
commonDivisor a b = commonDivisorWith b a b

total
nextLanding : Nat -> Nat
nextLanding landing = if mod landing 2 == 0 then div landing 2 else 3 * landing + 1

export
total
highestLanding : (steps : Nat) -> Nat -> Maybe Nat
highestLanding _ 1 = Just 1
highestLanding Z _ = Nothing
highestLanding (S steps) landing =
  case highestLanding steps (nextLanding landing) of
    Just highest => Just (max landing highest)
    Nothing => Nothing
