# About

A test shows that a function is right for some arguments.
A *proof* shows it for all of them, and in Idris the compiler checks proofs.

## A claim is a type

```idris
%default total

sumIsFour : 2 + 2 = 4
sumIsFour = Refl
```

`2 + 2 = 4` is a type.
Its values are the proofs that both sides are equal.

There is only one constructor, `Refl`, for "reflexive": everything is equal to itself.
Idris works out both sides, finds `4` twice, and accepts it.

A false claim is a type too, but it has no value:

```idris
sumIsFive : 2 + 2 = 5
sumIsFive = Refl -- Error: Mismatch between:
```

The connection between types and claims, and between programs and proofs, is known as the [Curry–Howard correspondence][wiki-curry-howard].

`==` is something else.
It gives a `Bool` when the program runs, whereas `=` makes a claim that is settled when it is compiled.

`%default total` makes every function total unless it says otherwise.
For proofs this is important: a "proof" that never ends, or that leaves out a case, proves nothing.

## Claims about all values

A function that returns a proof is a claim about all its arguments:

```idris
zeroPlus : (n : Nat) -> 0 + n = n
zeroPlus n = Refl
```

"For every `n`, `0 + n` equals `n`."
This works at once, since [`+` is defined][concept-natural-numbers] by matching on its *first* argument, and one of its clauses is `0 + n = n`.

If it is not clear without looking at the value, match on it:

```idris
notNot : (b : Bool) -> not (not b) = b
notNot True = Refl
notNot False = Refl
```

In each clause, both sides can be worked out.

## Induction

The other way round, `n + 0 = n`, is not so easy:

```idris
plusZeroWrong : (n : Nat) -> n + 0 = n
plusZeroWrong n = Refl -- Error: Can't solve constraint between: n and plus n 0.
```

`n` is unknown, so no clause of `+` fits, and `n + 0` cannot be worked out.
There are too many numbers to list, but recursion covers them all:

```idris
plusZero : (n : Nat) -> n + 0 = n
plusZero Z = Refl
plusZero (S k) = cong S (plusZero k)
```

- For `Z`, both sides are `0`.
- For `S k`, the claim is `S (k + 0) = S k`.
  The recursive call proves that `k + 0 = k`, and `cong S` puts an `S` in front of both sides.

This is a [proof by induction][wiki-induction], written as a recursive function.
The recursive call is what mathematicians call the *induction hypothesis*.

## Tools

| Function | Turns | Into |
| -------- | ----- | ---- |
| `cong f` | `a = b` | `f a = f b` |
| `sym` | `a = b` | `b = a` |
| `trans` | `a = b` and `b = c` | `a = c` |

With a second fact about `S`, they prove that the order does not matter in an addition:

```idris
plusSucc : (n, m : Nat) -> S (n + m) = n + S m
plusSucc Z m = Refl
plusSucc (S k) m = cong S (plusSucc k m)

plusSwap : (n, m : Nat) -> n + m = m + n
plusSwap Z m = sym (plusZero m)
plusSwap (S k) m = trans (cong S (plusSwap k m)) (plusSucc m k)
```

In the last clause, the first step gives `S (k + m) = S (m + k)`, and the second one `S (m + k) = m + S k`.

A [hole][concept-basics] helps to find such steps.
Write `?rest` for a part of the proof, and ask for its type.

## `rewrite`

`rewrite same in expression` uses an equation to change the type that is wanted.
It replaces the left side of the equation by the right side:

```idris
plusZero' : (n : Nat) -> n + 0 = n
plusZero' Z = Refl
plusZero' (S k) = rewrite plusZero' k in Refl
```

The wanted type is `S (k + 0) = S k`.
After the rewrite it is `S k = S k`, for which `Refl` will do.

If the equation is the wrong way round, use `rewrite sym same in ...`.

## Matching on a proof

A proof that is an argument can also be matched with `Refl`.
From then on, Idris knows that both sides are the same:

```idris
import Data.Vect

relabel : m = n -> Vect m a -> Vect n a
relabel Refl xs = xs
```

This works where at least one side is a variable, and it is often shorter than `rewrite`.

## Proofs that make programs compile

The [Vectors concept][concept-vectors] showed a function that Idris does not accept, because it does not know that `n + m` equals `m + n`.
Now it can be told:

```idris
import Data.Nat
import Data.Vect

flipped : {n, m : Nat} -> Vect n a -> Vect m a -> Vect (m + n) a
flipped xs ys = rewrite plusCommutative m n in xs ++ ys
```

```idris
flipped [1] [2, 3] -- => [1, 2, 3]
```

`plusCommutative` is `plusSwap` from the library.
[`Data.Nat`][ref-api-nat] has many facts about numbers, so look there first:

| Name | Claim |
| ---- | ----- |
| `plusZeroRightNeutral n` | `n + 0 = n` |
| `plusSuccRightSucc n m` | `S (n + m) = n + S m` |
| `plusCommutative n m` | `n + m = m + n` |
| `plusAssociative a b c` | `a + (b + c) = (a + b) + c` |

## Proofs about your own functions

```idris
size : List a -> Nat
size [] = 0
size (_ :: xs) = S (size xs)

twice : List a -> List a
twice [] = []
twice (x :: xs) = x :: x :: twice xs

mapKeepsSize : (f : a -> b) -> (xs : List a) -> size (map f xs) = size xs
mapKeepsSize f [] = Refl
mapKeepsSize f (x :: xs) = cong S (mapKeepsSize f xs)
```

The proof has the same shape as the function: one clause for each, and the recursion in the same place.

Mark each proof [`total`][concept-totality], since Idris otherwise accepts one that never finishes, and such a proof shows nothing.
Other modules can only prove something about a function if it is marked [`public export`][concept-modules].

## Facts without a proof

Some facts about built-in types, such as `Integer` and `String`, cannot be proved, since these are not defined in Idris.
`believe_me` makes the compiler accept anything:

```text
stringFact : (s : String) -> s ++ "" = s
stringFact s = believe_me (Refl {x = s})
```

Nothing checks this, and if the claim is false, the program may crash.
Use it only as a last resort.

[concept-basics]: https://exercism.org/tracks/idris/concepts/basics
[concept-modules]: https://exercism.org/tracks/idris/concepts/modules
[concept-natural-numbers]: https://exercism.org/tracks/idris/concepts/natural-numbers
[concept-totality]: https://exercism.org/tracks/idris/concepts/totality
[concept-vectors]: https://exercism.org/tracks/idris/concepts/vectors
[ref-api-nat]: https://idris-lang.github.io/Idris2/base/docs/Data.Nat.html
[wiki-curry-howard]: https://en.wikipedia.org/wiki/Curry%E2%80%93Howard_correspondence
[wiki-induction]: https://en.wikipedia.org/wiki/Mathematical_induction
