# About

An *array* is a row of numbered places in memory.
Reading or changing any one of them takes the same short time, however large the array is.

In Python, JavaScript or Java, arrays or array-like lists are the first choice for most tasks.
In Idris they are a special tool, because changing something in place does not fit well with values that never change.
Often a [list][concept-lists], a [vector][concept-vectors] or a [map][concept-maps] is simpler, and fast enough.
Arrays are worth it when a program changes single elements many times.

There are two kinds:

| Type | Module | Used in |
| ---- | ------ | ------- |
| `IOArray` | [`Data.IOArray`][ref-api-ioarray], in `base` | `IO` actions |
| `LinArray` | [`Data.Linear.Array`][ref-api-lineararray], in `contrib` | pure functions, with [quantities][concept-quantities] |

Both have these things in common:

- Positions start at `0`, and have the type `Int`.
- A new array is empty: every place holds `Nothing` until something is written to it.
- So reading gives a [`Maybe`][concept-maybe], which is `Nothing` for an empty place, and for a position outside the array.
- Writing outside the array changes nothing, and reports `False`.

## Arrays in `IO`

An `IOArray` is like a row of [mutable references][concept-mutable-references]:

```idris
import Data.IOArray

inIO : IO ()
inIO = do
  scores <- newArray 3
  _ <- writeArray scores 0 "ten"
  _ <- writeArray scores 1 "seven"
  inside <- writeArray scores 9 "lost"
  printLn inside
  readArray scores 0 >>= printLn
  toList scores >>= printLn
```

```idris
:exec inIO
-- => False
-- => Just "ten"
-- => [Just "ten", Just "seven", Nothing]
```

`writeArray` returns a `Bool`, so `_ <-` is needed to ignore it.
Without this, the error message is confusing, since it does not mention the `Bool`:

```idris
noResult : IO ()
noResult = do
  scores <- newArray 3
  writeArray scores 0 "ten" -- Error: Can't find an implementation for HasIO ?io.
  printLn "done"
```

`max scores` gives the size, and `fromList` makes an array from a list of `Maybe` values.

If the program is working in `IO` anyway, this is the easier kind, and you can stop here.

## Why linear arrays?

A pure function must not change anything that others can see.
Suppose that `write` changed an array in place, and returned it.
Then this would be a disaster:

```text
let new = write old 0 "x"
in (read old 0, read new 0)
```

`old` would have changed as well, although values never change.
Copying the whole array for each change would be safe, but slow.

There is a third way.
If nobody can use `old` again after the `write`, then nobody can notice that it was changed.
This is what the quantity `1` can promise: each array is used *exactly once*.

So with a *linear array*, every operation uses up the array, and gives back a "new" one.
In memory it is the same array all the time, but no other part of the program can tell.

## The first linear array

```idris
import Data.Linear.Array

fillIn : (1 arr : LinArray String) -> IArray String
fillIn arr =
  let (_ # arr1) = write arr 0 "ten"
      (_ # arr2) = write arr1 1 "seven"
  in toIArray arr2 id

firstTry : IArray String
firstTry = newArray 3 fillIn
```

Step by step:

1. `newArray 3` does not return an array.
   It takes a function, passes the new array to it, and returns what that function returns.
   In this way, the array can be handed over with the quantity `1`, which `fillIn` asks for.
2. `write arr 0 "ten"` returns two things, joined by `#`: a `Bool`, and the array.
   `arr` is now used up, so the array needs a new name, `arr1`.
3. The second `write` uses `arr1`, and gives `arr2`.
4. `toIArray arr2 id` turns the array into an `IArray`, which can only be read.
   Nobody can change it any more, so it is an ordinary value, and can be used as often as you like.

`toIArray` takes a function too, which receives the finished array.
With `id`, the finished array itself is the result.

`read` and `size` work on an `IArray`:

```idris
elements : IArray a -> List (Maybe a)
elements arr =
  if size arr == 0 then [] else map (read arr) [0 .. size arr - 1]
```

```idris
:exec printLn (read firstTry 0) -- => Just "ten"
:exec printLn (elements firstTry) -- => [Just "ten", Just "seven", Nothing]
```

**Always use `:exec` with arrays.**
Without it, the REPL does not carry out the operations on the array, and shows a long expression that looks like an error:

```text
Main> read firstTry 0
read (toIArray (let _ # arr' = write (let _ # arr' = unsafePerformIO (io_bind ...
```

## The operations

Import only one of the two modules, if you can.
Both have a function `newArray`, and with both imported, Idris sometimes reports an `Ambiguous elaboration`.
If you need both, write `Array.newArray` for the linear one, and `IOArray.newArray` for the other.

| Function | Takes | Gives |
| -------- | ----- | ----- |
| `newArray` | a size, and a function on the new array | the result of that function |
| `write` | an array, a position and an element | a `Bool` and the array |
| `mread` | an array and a position | a `Maybe` and the array |
| `msize` | an array | the size and the array |
| `toIArray` | an array, and a function on the finished one | the result of that function |

`mread` and `msize` are for an array that is still being changed.
Even reading uses up the array, so they have to give it back.

`read` and `size` do not.
They accept a linear array, but it is gone afterwards.
Use them for an `IArray`.

## Small helpers

The names `arr1`, `arr2`, `arr3` are tedious.
It helps to write functions that take an array *last*, and give back just the array:

```idris
set : Int -> a -> (1 arr : LinArray a) -> LinArray a
set position x arr =
  let (_ # arr') = write arr position x
  in arr'

change : Int -> (a -> a) -> (1 arr : LinArray a) -> LinArray a
change position f arr =
  let (value # arr') = mread arr position
  in case value of
       Nothing => arr'
       Just x => set position (f x) arr'

freeze : (1 arr : LinArray a) -> IArray a
freeze arr = toIArray arr id
```

Each says `(1 arr : LinArray a)`, and that is important.
A function without the `1` does not promise to use the array once, and cannot be called with a linear array.

The calls can now be nested, and are read from the inside out:

```idris
secondTry : IArray Integer
secondTry = newArray 3 (\arr => freeze (change 0 (+ 1) (set 1 7 (set 0 10 arr))))
```

```idris
:exec printLn (elements secondTry) -- => [Just 11, Just 7, Nothing]
```

## Loops

`foldl` cannot carry a linear array along, because it does not promise to use it once.
Write a loop that does promise it.
This one is enough for most tasks:

```idris
forEach : List b -> (b -> (1 arr : LinArray a) -> LinArray a) -> (1 arr : LinArray a) -> LinArray a
forEach [] step arr = arr
forEach (x :: xs) step arr = forEach xs step (step x arr)
```

It carries out a step for each element of a list, and passes the array from one step to the next:

```idris
squares : Int -> IArray Int
squares count =
  newArray count (\arr => freeze (forEach [0 .. count - 1] (\i => set i (i * i)) arr))
```

```idris
:exec printLn (elements (squares 5)) -- => [Just 0, Just 1, Just 4, Just 9, Just 16]
```

`set i (i * i)` still waits for its last argument, the array.
That is why the helpers take the array last.

### Counting

Fill the array with zeros first, and then add to the counters:

```idris
countRolls : List Int -> IArray Integer
countRolls rolls =
  newArray 7 (\arr =>
    freeze (forEach rolls (\roll => change roll (+ 1)) (forEach [0 .. 6] (\i => set i 0) arr)))
```

```idris
:exec printLn (read (countRolls [6, 2, 6, 1, 6]) 6) -- => Just 3
```

### A sieve

The [sieve of Eratosthenes][wiki-sieve] finds prime numbers, and is a good example of a task that suits an array.
At first, every number counts as prime.
Then the multiples of each prime are crossed out:

```idris
crossOut : (limit : Int) -> Int -> (1 arr : LinArray Bool) -> LinArray Bool
crossOut limit p arr =
  if p * p > limit
     then arr
     else let (isPrime # arr') = mread arr p
          in case isPrime of
               Just True => forEach [p * p, p * p + p .. limit] (\n => set n False) arr'
               _ => arr'

primesUpTo : Int -> List Int
primesUpTo limit = [n | n <- [2 .. limit], read sieve n == Just True]
  where
    sieve : IArray Bool
    sieve =
      newArray (limit + 1) (\arr =>
        freeze (forEach [2 .. limit] (crossOut limit) (forEach [0 .. limit] (\n => set n True) arr)))
```

```idris
:exec printLn (primesUpTo 30) -- => [2, 3, 5, 7, 11, 13, 17, 19, 23, 29]
```

From the outside, `primesUpTo` is a pure function like any other.

## Understanding the errors

These are the mistakes that almost everybody makes.

### Using an old name

```idris
oldName : (1 arr : LinArray Integer) -> LinArray Integer
oldName arr =
  let (_ # arr') = write arr 0 1
  in arr -- Error: arr is not accessible in this context.
```

`arr` was used up by `write`.
The array is now called `arr'`.

### Reading twice

```idris
readTwice : (1 arr : LinArray Integer) -> (Maybe Integer, Maybe Integer)
readTwice arr = (read arr 0, read arr 1) -- Error: Trying to use linear name arr in non-linear context.
```

Use `mread`, and pass the array on, or read from an `IArray`.

### Forgetting the pair

```idris
noPair : (1 arr : LinArray Integer) -> LinArray Integer
noPair arr = write arr 0 1 -- Error: Mismatch between: Res Bool (const (?arr ?t)) and LinArray Integer.
```

`Res Bool (const ...)` is the type of the result with `#`.
Take it apart first, or use a helper such as `set`.

### Losing the array in one branch

```idris
oneBranch : (1 arr : LinArray Integer) -> Integer
oneBranch arr =
  let (value # arr') = mread arr 0
  in case value of -- Error: Inconsistent usage of arr' in case branches
       Nothing => 0
       Just x => toIArray arr' (\_ => x)
```

Every branch has to use the array exactly once.
In the first one, `toIArray arr' (\_ => 0)` would do: it finishes the array, and ignores it.

### Passing the array to an ordinary function

```idris
viaId : (1 arr : LinArray Integer) -> LinArray Integer
viaId arr = id arr -- Error: Trying to use linear name arr in non-linear context.
```

The array is used only once here, but `id` does not promise anything about its argument.
The same happens with most functions and operators in the library, including `$`, `.`, `foldl` and `map`.
Use parentheses instead of `$`, and functions of your own instead of the others.

It even happens with `+`:

```idris
sumFrom : Int -> (1 arr : LinArray Integer) -> Integer
sumFrom position arr =
  let (value # arr') = mread arr position
  in case value of
       Nothing => toIArray arr' (\_ => 0)
       Just x => x + sumFrom (position + 1) arr' -- Error: Trying to use linear name arr' in non-linear context.
```

`arr'` is part of an argument of `+`, and `+` makes no promise.
Keep the sum in an extra argument, or calculate it from an `IArray`.

### Let a hole help

When you are lost, put a [hole][concept-interactive-editing] where you are stuck, and look at its type:

```text
Main> :t rest
 0 arr : LinArray Integer
   value : Maybe Integer
 1 arr' : LinArray Integer
------------------------------
rest : LinArray Integer
```

The number in front of each name is what is left of its quantity.
`arr` has a `0`: it has been used, and is gone.
`arr'` has a `1`, so it still has to be used, exactly once.

## One gap in the protection

The library cannot prevent everything.
The function that is passed to `newArray` could return the array itself:

```idris
leaked : LinArray Integer
leaked = newArray 3 (\arr => arr)

surprise : (Maybe Integer, Maybe Integer)
surprise =
  let (_ # a) = write leaked 0 1
      (_ # b) = write leaked 0 2
  in (read a 0, read b 0)
```

```idris
:exec printLn surprise -- => (Just 2, Just 2)
```

`leaked` is an ordinary value, without a quantity of `1`, so it can be used twice.
Both times it is the same array in memory, and the first result is wrong.

Never let a `LinArray` leave `newArray`.
Always finish with `toIArray`, or return something else that was calculated from the array.

## Which one to choose

- Few changes, or small data: a list, a [vector][concept-vectors] or a [map][concept-maps].
- The program is in `IO` anyway: `IOArray`.
- Many changes inside a function that should stay pure: `LinArray`.

[concept-interactive-editing]: https://exercism.org/tracks/idris/concepts/interactive-editing
[concept-lists]: https://exercism.org/tracks/idris/concepts/lists
[concept-maps]: https://exercism.org/tracks/idris/concepts/maps
[concept-maybe]: https://exercism.org/tracks/idris/concepts/maybe
[concept-mutable-references]: https://exercism.org/tracks/idris/concepts/mutable-references
[concept-quantities]: https://exercism.org/tracks/idris/concepts/quantities
[concept-vectors]: https://exercism.org/tracks/idris/concepts/vectors
[ref-api-ioarray]: https://idris-lang.github.io/Idris2/base/docs/Data.IOArray.html
[ref-api-lineararray]: https://idris-lang.github.io/Idris2/contrib/docs/Data.Linear.Array.html
[wiki-sieve]: https://en.wikipedia.org/wiki/Sieve_of_Eratosthenes
