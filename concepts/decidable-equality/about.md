# About

`==` tells whether two values are equal, but the compiler learns nothing from the answer:

```idris
import Data.Vect

ifSameLength : {m : Nat} -> (n : Nat) -> Vect m a -> Maybe (Vect n a)
ifSameLength n xs = if m == n then Just xs else Nothing -- Error: Mismatch between: m and n.
```

In the branch after `then`, a person knows that `m` and `n` are the same.
For Idris, `==` is just a function that returned `True`.
It might be wrong, since anybody can write any `==` for a type.

What is needed is an answer that comes with a [proof][concept-equality-proofs].

## `Dec`

```text
data Dec : Type -> Type where
  Yes : claim -> Dec claim
  No  : Not claim -> Dec claim
```

A `Dec claim` is a decision about a claim: `Yes` with a proof that it is true, or `No` with a proof that it is false.
The [Proof Arguments concept][concept-proof-arguments] used one already, as the result of `isLTE`.

## `decEq`

`decEq`, from [`Decidable.Equality`][ref-api-deceq], decides whether two values are equal:

```idris
import Decidable.Equality

toLength : {m : Nat} -> (n : Nat) -> Vect m a -> Maybe (Vect n a)
toLength n xs =
  case decEq m n of
    Yes Refl => Just xs
    No _ => Nothing
```

```idris
toLength 2 ['a', 'b'] -- => Just ['a', 'b']
toLength 3 ['a', 'b'] -- => Nothing
```

The proof in the `Yes` has the type `m = n`.
Matching it with `Refl` tells Idris that `m` and `n` are the same, so a `Vect m a` is now a `Vect n a`.

A proof can also be passed on to a function that asks for one:

```idris
enter : (key : Nat) -> (lock : Nat) -> {auto 0 ok : key = lock} -> String
enter key lock = "welcome"

tryToEnter : Nat -> Nat -> String
tryToEnter key lock =
  case decEq key lock of
    Yes ok => enter key lock
    No _ => "wrong key"
```

```idris
tryToEnter 7 7 -- => "welcome"
tryToEnter 7 8 -- => "wrong key"
```

## `DecEq` for your own types

`decEq` is the method of the [interface][concept-interfaces] `DecEq`:

```idris
data Face = Round | Square

DecEq Face where
  decEq Round Round = Yes Refl
  decEq Square Square = Yes Refl
  decEq Round Square = No (\case Refl impossible)
  decEq Square Round = No (\case Refl impossible)
```

`Yes Refl` is accepted only where both sides are the same.
You cannot claim by mistake that `Round` equals `Square`:

```idris
mistake : Dec (Round = Square)
mistake = Yes Refl -- Error: Mismatch between:
```

`No` needs a function from `Round = Square` to `Void`, the type without values.
There is no proof of `Round = Square`, so the function has no case to deal with.
`\case Refl impossible` says just that.

A wrong `==` compiles, but a `decEq` with a wrong `Yes` or `No` does not.

### Types with fields

If the constructor has a field, decide about the field first:

```idris
record Badge where
  constructor MkBadge
  number : Nat

DecEq Badge where
  decEq (MkBadge a) (MkBadge b) =
    case decEq a b of
      Yes same => Yes (cong MkBadge same)
      No different => No (\badges => different (cong number badges))
```

- If the numbers are equal, so are the badges.
- If the badges were equal, the numbers would be too, and they are not.

`cong` applies a function to both sides of an equation, here the constructor, and then the field.

## Which one to use

| | `==` | `decEq` |
| - | ---- | ------- |
| Interface | `Eq` | `DecEq` |
| Result | `Bool` | `Dec (x = y)` |
| Checked by the compiler | no | yes |
| Cost | cheap, short to write | a proof for each case |

Use `==` when only the answer matters, as in a filter.
Use `decEq` when the types that follow depend on it.

`isYes`, from `Decidable.Decidable`, turns a decision into a `Bool`:

```idris
import Decidable.Decidable
```

```idris
isYes (decEq (MkBadge 3) (MkBadge 3)) -- => True
```

## `with`

There is another way to match on a decision, the *with rule*:

```idris
toLength' : {m : Nat} -> (n : Nat) -> Vect m a -> Maybe (Vect n a)
toLength' n xs with (decEq m n)
  _ | Yes same = Just (rewrite sym same in xs)
  _ | No _ = Nothing
```

The [Views concept][concept-views] explains it, and when it can do more than `case`.

[concept-equality-proofs]: https://exercism.org/tracks/idris/concepts/equality-proofs
[concept-interfaces]: https://exercism.org/tracks/idris/concepts/interfaces
[concept-proof-arguments]: https://exercism.org/tracks/idris/concepts/proof-arguments
[concept-views]: https://exercism.org/tracks/idris/concepts/views
[ref-api-deceq]: https://idris-lang.github.io/Idris2/base/docs/Decidable.Equality.html
