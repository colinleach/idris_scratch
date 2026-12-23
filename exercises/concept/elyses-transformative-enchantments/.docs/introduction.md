# Introduction

## Dependent Pairs

A filter on a vector gives a vector of some length, but nobody can say which before the function has run.
So the result has to be the length *together with* the vector.

```idris
import Data.Vect

some : (n ** Vect n Integer)
some = (3 ** [10, 20, 30])
```

`(n ** Vect n Integer)` is the type of a *dependent pair*: a number `n`, and a vector of just that length.
The compiler checks that the two parts belong together.

### Making one

If Idris can work out the first part from the second, write `_` for it:

```idris
evensOf : Vect n Integer -> (m ** Vect m Integer)
evensOf [] = (_ ** [])
evensOf (x :: xs) =
  let (_ ** rest) = evensOf xs
  in if mod x 2 == 0 then (_ ** x :: rest) else (_ ** rest)
```

```idris
evensOf [1, 2, 3, 4] -- => (2 ** [2, 4])
```

The recursive call gives a pair too, so it has to be taken apart before its vector can be used.
A `let` can do that, with a pattern in place of a name.

`filter` from `Data.Vect` returns a dependent pair in the same way.

### Taking one apart

Match on it, as with a tuple:

```idris
firstOr : Integer -> (n ** Vect n Integer) -> Integer
firstOr fallback (_ ** []) = fallback
firstOr _ (_ ** x :: _) = x
```

```idris
firstOr 0 (evensOf [1, 2, 3, 4]) -- => 2
firstOr 0 (evensOf [1, 3]) -- => 0
```

If you need the length, write a name in place of the first `_`.

`fst` and `snd` give the two parts:

```idris
fst (evensOf [1, 2, 4]) -- => 2
snd (evensOf [1, 2, 4]) -- => [2, 4]
```
