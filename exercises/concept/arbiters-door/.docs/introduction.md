# Introduction

## Equality Proofs

A test shows that a function is right for some arguments.
A *proof* shows it for all of them, and in Idris the compiler checks proofs.

### A claim is a type

```idris
%default total

sumIsFour : 2 + 2 = 4
sumIsFour = Refl
```

`2 + 2 = 4` is a type, and its values are the proofs that both sides are equal.
The only constructor is `Refl`: everything is equal to itself.
Idris works out both sides, finds the same value, and accepts it.

A false claim has no proof:

```idris
sumIsFive : 2 + 2 = 5
sumIsFive = Refl -- Error: Mismatch between:
```

`%default total` makes sure that every proof covers all cases, and comes to an end.

### Claims about all values

A function that returns a proof is a claim about all its arguments.
Match on them, until both sides can be worked out:

```idris
notNot : (b : Bool) -> not (not b) = b
notNot True = Refl
notNot False = Refl
```

For numbers, use recursion:

```idris
plusZero : (n : Nat) -> n + 0 = n
plusZero Z = Refl
plusZero (S k) = cong S (plusZero k)
```

- For `Z`, both sides are `0`.
- For `S k`, the claim is `S (k + 0) = S k`.
  The recursive call proves that `k + 0 = k`, and `cong S` puts an `S` in front of both sides.

This is a proof by induction.

### Tools

- `cong f` turns a proof of `a = b` into one of `f a = f b`.
- `sym` turns `a = b` into `b = a`.
- `trans` joins `a = b` and `b = c` into `a = c`.
- `rewrite same in expression`, where `same` is a proof of an equation, replaces the left side of the equation by the right side, in the type that is wanted.
  If the equation is the wrong way round, turn it with `sym` first.

```idris
plusZero' : (n : Nat) -> n + 0 = n
plusZero' Z = Refl
plusZero' (S k) = rewrite plusZero' k in Refl
```

`rewrite` can also change the length in the type of a vector:

```idris
import Data.Vect

addNothing : {n : Nat} -> Vect n a -> Vect (n + 0) a
addNothing xs = rewrite plusZero n in xs
```
