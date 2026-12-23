# About

A function can ask for a *proof* that its arguments are acceptable.
Whoever calls it has to supply one, and the compiler checks it.
The function itself then needs no check, and no `Maybe`.

## Claims about values

[`2 + 2 = 4`][concept-equality-proofs] is a type whose values are proofs.
Other claims are types as well:

| Type | Claim | Module |
| ---- | ----- | ------ |
| `LTE m n` | `m` is less than or equal to `n` | [`Data.Nat`][ref-api-nat] |
| `NonEmpty xs` | the list `xs` is not empty | `Data.List` |
| `Elem x xs` | `x` is an element of the list `xs` | [`Data.List.Elem`][ref-api-elem] |
| `So b` | the `Bool` expression `b` is `True` | [`Data.So`][ref-api-so] |

Such a type is called a *predicate*.
It is an [indexed type][concept-indexed-types], whose constructors are the rules for proving it:

```text
data LTE : Nat -> Nat -> Type where
  LTEZero : LTE Z n
  LTESucc : LTE m n -> LTE (S m) (S n)
```

"Zero is at most any number", and "if `m` is at most `n`, then `m + 1` is at most `n + 1`".

```idris
import Data.Nat

twoAtMostFour : LTE 2 4
twoAtMostFour = LTESucc (LTESucc LTEZero)
```

No constructor could ever make an `LTE 5 4`.

## Asking for a proof

```idris
cross : (load : Nat) -> {auto 0 ok : LTE load 5} -> String
cross load = "crossed with a load of \{show load}"
```

```idris
cross 3 -- => "crossed with a load of 3"
```

The part in braces is an [implicit argument][concept-implicit-arguments], and `auto` tells Idris to search for its value.
For `cross 3`, it tries the constructors of `LTE`, and finds the proof.
The `0` says that the proof is needed only by the compiler, and disappears from the program.

If there is no proof, the call does not compile:

```idris
crossHeavy : String
crossHeavy = cross 7 -- Error: Can't find an implementation for LTE 7 5.
```

You have seen such messages before.
`head []` complains about `NonEmpty []`, since that is what `head` asks for.

There is a shorter way to write the argument, `LTE load 5 =>`, like the constraint of an interface.
It is not quite the same: without the `0`, the proof is kept when the program runs.
So a function that has only an erased proof cannot call one that asks for it in this way.

The search has a limit: it stops after 50 steps.
With a limit of 130 in place of 5, Idris would not find the proof for a load of 50, although there is one.
For larger numbers, use `So` or `isLTE`, which are explained below.

## When the value is not known in advance

For a value that comes from outside, Idris cannot find a proof by itself:

```idris
crossAny : Nat -> String
crossAny load = cross load -- Error: Can't find an implementation for LTE load 5.
```

The program has to check, with a function that gives the *proof* as its answer:

```idris
tryToCross : Nat -> String
tryToCross load =
  case isLTE load 5 of
    Yes ok => cross load
    No _ => "too heavy"
```

```idris
tryToCross 3 -- => "crossed with a load of 3"
tryToCross 7 -- => "too heavy"
```

`isLTE` returns `Yes` with a proof, or `No`.
In the branch for `Yes`, the proof `ok` is available, and `auto` finds it.
You could also pass it by name, as in `cross load {ok}`.

An ordinary `if load <= 5` would not do.
It gives `True` or `False`, and the compiler does not know what that has to do with `LTE`.

Often, matching is enough:

```idris
import Data.List

firstOr : a -> List a -> a
firstOr fallback [] = fallback
firstOr _ (x :: xs) = head (x :: xs)
```

In the second clause, Idris sees that the list is not empty.

## Any condition: `So`

`So` turns a `Bool` into a claim, so it works for every condition that can be calculated:

```idris
import Data.So

login : (password : String) -> {auto 0 ok : So (length password >= 3)} -> String
login password = "logged in"

tryLogin : String -> Maybe String
tryLogin password =
  case choose (length password >= 3) of
    Left ok => Just (login password)
    Right _ => Nothing
```

```idris
login "abc" -- => "logged in"
tryLogin "ab" -- => Nothing
```

`choose` is the check that gives a proof.

`So` is easy to use, but says little.
A proof of `LTE` can be taken apart and used in further proofs; one of `So` only says that something was `True`.

## `Elem`

```idris
import Data.List.Elem

serve : (dish : String) -> {auto 0 ok : Elem dish ["soup", "salad"]} -> String
serve dish = "one \{dish}, please"
```

```idris
serve "soup" -- => "one soup, please"
```

`Here` proves that the element is the first one, and `There` that it is further on.
So a proof of `Elem` is also the position of the element.

## A predicate of your own

Write one constructor for each rule:

```idris
data Even : Nat -> Type where
  EvenZero : Even 0
  EvenPlusTwo : Even n -> Even (S (S n))

half : (n : Nat) -> {auto ok : Even n} -> Nat
half Z = 0
half (S (S k)) {ok = EvenPlusTwo _} = S (half k)
```

```idris
half 8 -- => 4
```

There is no clause for `S Z`, as there is no proof of `Even 1`.

`half` matches on the proof, so that it can pass the smaller one on.

## Proving that something is false

`Void` is a type without any values.
`Not claim` means `claim -> Void`: from a proof of the claim, something impossible would follow.

```idris
oneIsNotEven : Not (Even 1)
oneIsNotEven EvenZero impossible
oneIsNotEven (EvenPlusTwo _) impossible
```

`impossible` marks a clause that can never happen, and Idris checks that this is so.

If you have a proof of something impossible, `absurd` gives a value of any type:

```idris
noLoad : LTE 1 0 -> String
noLoad proof' = absurd proof'
```

## Proof or `Maybe`?

Ask for a proof if the caller usually knows that the arguments are right.
If the check is needed in most calls anyway, returning a [`Maybe`][concept-maybe] is simpler.

Better still is a type that has no wrong values, such as [`Fin`][concept-fin] or a [vector][concept-vectors].

[concept-equality-proofs]: https://exercism.org/tracks/idris/concepts/equality-proofs
[concept-fin]: https://exercism.org/tracks/idris/concepts/fin
[concept-implicit-arguments]: https://exercism.org/tracks/idris/concepts/implicit-arguments
[concept-indexed-types]: https://exercism.org/tracks/idris/concepts/indexed-types
[concept-maybe]: https://exercism.org/tracks/idris/concepts/maybe
[concept-vectors]: https://exercism.org/tracks/idris/concepts/vectors
[ref-api-elem]: https://idris-lang.github.io/Idris2/base/docs/Data.List.Elem.html
[ref-api-nat]: https://idris-lang.github.io/Idris2/base/docs/Data.Nat.html
[ref-api-so]: https://idris-lang.github.io/Idris2/base/docs/Data.So.html
