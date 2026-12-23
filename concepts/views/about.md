# About

[Pattern matching][concept-pattern-matching] takes a value apart in one way: by its constructors.
For a list, that is a first element and the rest.
But sometimes another way would suit better: from the end, or in two halves.

A *view* describes such a way.
To use one, you need the *with rule*.

## The `with` rule

`with` adds the result of an expression to the arguments of a function, so that it can be matched too:

```idris
grade : Integer -> String
grade points with (compare points 50)
  grade points | LT = "failed"
  grade points | EQ = "just passed"
  grade points | GT = "passed"
```

```idris
grade 50 -- => "just passed"
```

The clauses below are indented.
Each repeats the left side, followed by `|` and a pattern for the new value.
If nothing changes on the left, `_` can stand for it:

```idris
splitBy : (a -> Bool) -> List a -> (List a, List a)
splitBy test [] = ([], [])
splitBy test (x :: xs) with (splitBy test xs)
  _ | (yes, no) = if test x then (x :: yes, no) else (yes, x :: no)
```

```idris
splitBy (> 2) [1, 2, 3, 4] -- => ([3, 4], [1, 2])
```

So far, `case` would do as well.
The difference is that a match after `|` can tell something about the arguments *on the left*, and [the patterns there][ref-docs-with] may change:

```idris
import Data.Vect
import Decidable.Equality

toLength : {m : Nat} -> (n : Nat) -> Vect m a -> Maybe (Vect n a)
toLength n xs with (decEq m n)
  toLength {m = n} n xs | Yes Refl = Just xs
  toLength n xs | No _ = Nothing
```

After `Yes Refl`, from the [Decidable Equality concept][concept-decidable-equality], `m` and `n` are the same, and the left side says so.

## A list from the end

[`Data.List.Views`][ref-api-views] has a view called `SnocList`.
"Snoc" is "cons" backwards: an element added at the end.

```text
data SnocList : List a -> Type where
  Empty : SnocList []
  Snoc : (x : a) -> (xs : List a) -> (rec : SnocList xs) -> SnocList (xs ++ [x])

snocList : (xs : List a) -> SnocList xs
```

This is an [indexed type][concept-indexed-types], whose index is the list itself.
It says that every list is either `[]`, or `xs ++ [x]`.
`snocList` finds out which, for any list:

```idris
import Data.List.Views

lastOf : List a -> Maybe a
lastOf list with (snocList list)
  lastOf [] | Empty = Nothing
  lastOf (xs ++ [x]) | Snoc x xs rec = Just x
```

```idris
lastOf [1, 2, 3] -- => Just 3
```

`xs ++ [x]` could not be used as a pattern anywhere else.
Here it can, because the view shows that the list has this form.

This `SnocList` is not the same as the type of that name in the prelude, which is a list of its own, built from the other end.

## Recursion on a view

The third field of `Snoc`, `rec`, is the view of the shorter list.
Pass it on after a `|`, and the next step does not have to work it out again:

```idris
total
backwards : List a -> List a
backwards list with (snocList list)
  backwards [] | Empty = []
  backwards (xs ++ [x]) | Snoc x xs rec = x :: backwards xs | rec
```

```idris
backwards [1, 2, 3] -- => [3, 2, 1]
```

There is another advantage.
Idris does not see that `xs` is smaller than `xs ++ [x]`, but it does see that `rec` is a part of the view.
So it accepts the function as [total][concept-totality].

## Halves

Merge sort cuts a list into halves, sorts both, and merges the results.
With recursion on the list itself, Idris would not see that this comes to an end.
The view `SplitRec` contains the views of both halves:

```idris
import Data.List

total
mergeSort : Ord a => List a -> List a
mergeSort list with (splitRec list)
  mergeSort [] | SplitRecNil = []
  mergeSort [x] | SplitRecOne x = [x]
  mergeSort (left ++ right) | SplitRecPair left right leftRec rightRec =
    merge (mergeSort left | leftRec) (mergeSort right | rightRec)
```

```idris
:exec printLn (mergeSort [3, 1, 2]) -- => [1, 2, 3]
```

This needs `:exec`, since the REPL does not work out `splitRec` completely by itself.

## Writing a view

A view needs two parts: a type with one constructor for each form, and a function that finds the form of any value.
This one tells whether a number is even or odd, and gives its half:

```idris
data Parity : Nat -> Type where
  Even : (half : Nat) -> Parity (half + half)
  Odd : (half : Nat) -> Parity (S (half + half))

plusSucc : (n, m : Nat) -> n + S m = S (n + m)
plusSucc Z m = Refl
plusSucc (S k) m = cong S (plusSucc k m)

parity : (n : Nat) -> Parity n
parity Z = Even 0
parity (S n) with (parity n)
  parity (S (half + half)) | Even half = Odd half
  parity (S (S (half + half))) | Odd half =
    rewrite sym (plusSucc half half) in Even (S half)
```

The last clause has to show that `S (S (half + half))` is the same as `S half + S half`, which needs a small [proof][concept-equality-proofs].

Using the view is easy:

```idris
describe : Nat -> String
describe n with (parity n)
  describe (half + half) | Even half = "twice \{show half}"
  describe (S (half + half)) | Odd half = "twice \{show half}, and one"
```

```idris
describe 7 -- => "twice 3, and one"
```

A function `isEven : Nat -> Bool` would only say `True` or `False`.
The view also gives the half, and the compiler knows that it is the right one.

## Views in the library

| Module | View | Shows |
| ------ | ---- | ----- |
| `Data.List.Views` | `SnocList` | a list from its end |
| `Data.List.Views` | `Split`, `SplitRec` | a list as two halves |
| [`Data.String`][ref-api-string] | `StrM`, `AsList` | a string as its first character and the rest |

[concept-decidable-equality]: https://exercism.org/tracks/idris/concepts/decidable-equality
[concept-equality-proofs]: https://exercism.org/tracks/idris/concepts/equality-proofs
[concept-indexed-types]: https://exercism.org/tracks/idris/concepts/indexed-types
[concept-pattern-matching]: https://exercism.org/tracks/idris/concepts/pattern-matching
[concept-totality]: https://exercism.org/tracks/idris/concepts/totality
[ref-api-string]: https://idris-lang.github.io/Idris2/base/docs/Data.String.html
[ref-api-views]: https://idris-lang.github.io/Idris2/base/docs/Data.List.Views.html
[ref-docs-with]: https://idris2.readthedocs.io/en/latest/tutorial/views.html#the-with-rule-matching-intermediate-values
