module PipersPie

export
factorial : Nat -> Nat
factorial Z = 1
factorial (S k) = S k * factorial k

export
doubleFactorial : Nat -> Nat
doubleFactorial (S (S k)) = S (S k) * doubleFactorial k
doubleFactorial _ = 1

term : Nat -> Double
term k = cast (factorial k) / cast (doubleFactorial (2 * k + 1))

sumOfTerms : Nat -> Double
sumOfTerms Z = term Z
sumOfTerms (S k) = sumOfTerms k + term (S k)

export
pipersPi : Nat -> Double
pipersPi limit = 2 * sumOfTerms limit

export
approximations : Nat -> List Double
approximations Z = [pipersPi Z]
approximations (S k) = approximations k ++ [pipersPi (S k)]
