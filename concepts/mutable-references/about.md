# About

Values in Idris never change, and most programs never need them to.
For the exceptions, there are *references*: boxes whose content can be replaced.

Changing something is an effect, so everything here happens in [`IO`][concept-io].

## `IORef`

The type is `IORef a`, from the module [`Data.IORef`][ref-api-ioref]:

```idris
import Data.IORef

demo : IO ()
demo = do
  visits <- newIORef 0
  writeIORef visits 5
  modifyIORef visits (+ 1)
  total' <- readIORef visits
  printLn total'
```

```idris
:exec demo -- => 6
```

| Function | What it does |
| -------- | ------------ |
| `newIORef x` | makes a new reference that holds `x` |
| `readIORef ref` | gives the current content |
| `writeIORef ref x` | replaces the content |
| `modifyIORef ref f` | applies a function to the content |

`visits` itself always stays the same reference.
Only what it holds changes.

A reference and its content have different types.
`visits + 1` is an error, because `visits` is an `IORef Integer`, and not an `Integer`:

```idris
wrong : IORef Integer -> IO Integer
wrong ref = pure (ref + 1) -- Error: Can't find an implementation for Num (IORef Integer).
```

## References as arguments

A function that gets a reference can change its content, and the caller sees the change:

```idris
addTo : IORef Integer -> Integer -> IO ()
addTo ref amount = modifyIORef ref (+ amount)

shared : IO ()
shared = do
  account <- newIORef 100
  let sameAccount = account
  addTo account 20
  addTo sameAccount 5
  readIORef account >>= printLn
```

```idris
:exec shared -- => 125
```

`account` and `sameAccount` are two names for one reference.
This is called [*aliasing*][wiki-aliasing].
It is what makes references useful, and also what makes them hard to follow in a large program: any function that knows the reference may change it.

To get an independent copy, read the content and make a new reference with it.

## A counter that keeps its state

An action can hold on to a reference that nobody else can reach:

```idris
makeCounter : IO (IO Integer)
makeCounter = do
  ref <- newIORef 0
  pure (do
    modifyIORef ref (+ 1)
    readIORef ref)

useCounter : IO ()
useCounter = do
  next <- makeCounter
  _ <- next
  _ <- next
  next >>= printLn
```

```idris
:exec useCounter -- => 3
```

`makeCounter` gives an action as its result.
Each call of `makeCounter` makes a separate counter.

`_ <- next` carries out an action and ignores its result.

For a whole row of changing values, see the [Arrays concept][concept-arrays].

## Do you need one?

In a language with loops, a changing variable is the usual way to add up a list.
In Idris it would work, but would be longer, slower to understand, and stuck in `IO`:

```idris
sumWithRef : List Integer -> IO Integer
sumWithRef numbers = do
  sum <- newIORef 0
  for_ numbers (\n => modifyIORef sum (+ n))
  readIORef sum
```

Try these first:

- a function argument, as in [recursion][concept-recursion] with an accumulator;
- a [fold][concept-folds];
- the [State monad][concept-state], which looks like changing a value, but is pure.

References are worth it when different parts of an interactive program share something that changes, or when an outside library calls back into your code.

[concept-arrays]: https://exercism.org/tracks/idris/concepts/arrays
[concept-folds]: https://exercism.org/tracks/idris/concepts/folds
[concept-io]: https://exercism.org/tracks/idris/concepts/io
[concept-recursion]: https://exercism.org/tracks/idris/concepts/recursion
[concept-state]: https://exercism.org/tracks/idris/concepts/state
[ref-api-ioref]: https://idris-lang.github.io/Idris2/base/docs/Data.IORef.html
[wiki-aliasing]: https://en.wikipedia.org/wiki/Aliasing_(computing)
