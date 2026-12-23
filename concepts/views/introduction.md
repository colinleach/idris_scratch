# Introduction

Pattern matching takes a value apart by its constructors.
A *view* is another way to take it apart, for example a list from its end.

## The `with` rule

`with` adds the result of an expression to the arguments of a function, so that it can be matched too:

```idris
fizz : Integer -> String
fizz n with (mod n 3)
  fizz n | 0 = "fizz"
  fizz n | _ = show n
```

```idris
fizz 9 -- => "fizz"
```

Each clause repeats the left side, followed by `|` and a pattern for the new value.

## A list from the end

The view `SnocList`, from `Data.List.Views`, says that every list is either `[]`, or `xs ++ [x]`.
The function `snocList` finds out which:

```idris
import Data.List.Views

backwards : List a -> List a
backwards list with (snocList list)
  backwards [] | Empty = []
  backwards (xs ++ [x]) | Snoc x xs rec = x :: backwards xs | rec
```

```idris
backwards [1, 2, 3] -- => [3, 2, 1]
```

The prelude has another type with the name `SnocList`, which is a list of its own, built from the other end.

`xs ++ [x]` can be used as a pattern here, because the view shows that the list has this form.

`rec` is the view of the shorter list.
The recursive call passes it on after a `|`, so that it does not have to be worked out again.
