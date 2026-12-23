# Introduction

## Proof Arguments

A function can ask for a *proof* that its arguments are acceptable.
Whoever calls it has to supply one, and the compiler checks it.

### Claims about values

`2 + 2 = 4` is a type whose values are proofs.
Other claims are types as well:

- `LTE m n`, from `Data.Nat`: `m` is less than or equal to `n`;
- `NonEmpty xs`, from `Data.List`: the list `xs` is not empty;
- `Elem x xs`, from `Data.List.Elem`: `x` is an element of the list `xs`;
- `So b`, from `Data.So`: the `Bool` expression `b` is `True`.

### Asking for a proof

```idris
import Data.Nat

cross : (load : Nat) -> {auto 0 ok : LTE load 5} -> String
cross load = "crossed with a load of \{show load}"
```

```idris
cross 3 -- => "crossed with a load of 3"
```

The part in braces is an implicit argument, and `auto` tells Idris to search for its value.
The `0` says that only the compiler needs it.

If there is no proof, the call does not compile:

```idris
crossHeavy : String
crossHeavy = cross 7 -- Error: Can't find an implementation for LTE 7 5.
```

### When the value is not known in advance

For a value that comes from outside, the program has to check, with a function that gives a proof as its answer:

```idris
tryToCross : Nat -> String
tryToCross load =
  case isLTE load 5 of
    Yes ok => cross load
    No _ => "too heavy"
```

```idris
tryToCross 7 -- => "too heavy"
```

In the branch for `Yes`, the proof `ok` is available, and `auto` finds it.

An ordinary `if load <= 5` would not do, since it does not give a proof.

A pattern can supply a proof too.
Here, `x :: xs` shows that the list is not empty:

```idris
import Data.List

leader : (names : List String) -> {auto 0 ok : NonEmpty names} -> String
leader (name :: _) = "led by \{name}"

team : List String -> String
team [] = "no team"
team (x :: xs) = leader (x :: xs)
```

```idris
team ["Ada", "Bo"] -- => "led by Ada"
```

With `team names = leader names` as the last clause, Idris would not find the proof.

### Any condition

`So` works for every condition that can be calculated, and `choose` is the check that gives its proof:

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
