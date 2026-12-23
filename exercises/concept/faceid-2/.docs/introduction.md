# Introduction

## Decidable Equality

`==` tells whether two values are equal, but the compiler learns nothing from the answer.
`decEq`, from `Decidable.Equality`, gives an answer that comes with a proof.

### `Dec`

The result of `decEq x y` has the type `Dec (x = y)`, with two constructors:

- `Yes same`, where `same` is a proof that `x = y`;
- `No different`, where `different` is a proof that this is impossible.

```idris
import Data.Vect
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

Matching the proof with `Refl` tells Idris that `m` and `n` are the same, so a `Vect m a` is now a `Vect n a`.
With `if m == n`, this function would not compile.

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
tryToEnter 7 8 -- => "wrong key"
```

### `DecEq` for your own types

`decEq` is the method of the interface `DecEq`:

```idris
data Face = Round | Square

DecEq Face where
  decEq Round Round = Yes Refl
  decEq Square Square = Yes Refl
  decEq Round Square = No (\case Refl impossible)
  decEq Square Round = No (\case Refl impossible)
```

`Yes Refl` is accepted only where both sides are the same.

`\case` is a lambda that matches on its argument at once: `\case Refl impossible` is short for `\x => case x of Refl impossible`.

`No` needs a function that takes a proof of `Round = Square`.
There is no such proof, so the function has no case to deal with, and `\case Refl impossible` says just that.

A wrong `==` compiles, but a `decEq` with a wrong `Yes` or `No` does not.
