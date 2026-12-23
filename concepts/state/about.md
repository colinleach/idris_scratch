# About

Some calculations need a value that changes as they go along, such as a counter, or the contents of a stack.
A pure function can take the old value as an extra argument, and return the new one along with its result:

```idris
nextId : Nat -> (Nat, String)
nextId n = (n + 1, "id-\{show n}")

twoIds : Nat -> (Nat, (String, String))
twoIds n =
  let (n1, first) = nextId n
      (n2, second) = nextId n1
  in (n2, (first, second))
```

This works, but passing `n`, `n1` and `n2` along by hand is tedious, and easy to get wrong.
The type `State`, from [`Control.Monad.State`][ref-api-state], does it for you:

```idris
import Control.Monad.State

freshId : State Nat String
freshId = do
  n <- get
  put (n + 1)
  pure "id-\{show n}"

twoFresh : State Nat (String, String)
twoFresh = do
  first <- freshId
  second <- freshId
  pure (first, second)
```

`State s a` is a computation that can read and change a state of type `s`, and gives a result of type `a`.

## Reading and changing

| Computation | What it does |
| ----------- | ------------ |
| `get` | gives the current state |
| `put x` | replaces the state |
| `modify f` | applies a function to the state |
| `gets f` | gives the result of a function on the state |

`State s` is a [monad][concept-monads], so `do` notation connects the steps, and `pure`, `map`, `when` and the others work.

## Running a computation

A value of type `State s a` does nothing until it is given a first state:

```idris
runState 5 twoFresh -- => (7, ("id-5", "id-6"))
evalState 5 twoFresh -- => ("id-5", "id-6")
execState 5 twoFresh -- => 7
```

- `runState` returns a pair of the last state and the result.
- `evalState` returns only the result.
- `execState` returns only the last state.

In Haskell, these functions take the computation first, and `runState` returns the pair the other way round.

The whole thing is pure.
Nothing is changed in memory, the same first state always gives the same answer, and there is no `IO` in the types.

## Going through a list

`traverse` applies a function to each element of a list, and passes the state from one to the next:

```idris
label : String -> State Nat String
label name = do
  tag <- freshId
  pure "\{tag}: \{name}"
```

```idris
evalState 1 (traverse label ["lamp", "coil"]) -- => ["id-1: lamp", "id-2: coil"]
```

`traverse_` does the same when only the state matters:

```idris
addAll : List Integer -> Integer
addAll numbers = execState 0 (traverse_ (\n => modify (+ n)) numbers)
```

```idris
addAll [3, 4, 5] -- => 12
```

This example would be simpler with a [fold][concept-folds].
`State` pays off when each step has both a result and an effect on the state.

## A larger state

The state can be any type.
Here it is a stack, as a list:

```idris
push : a -> State (List a) ()
push x = modify (x ::)

pop : State (List a) (Maybe a)
pop = do
  (x :: rest) <- get
    | [] => pure Nothing
  put rest
  pure (Just x)

swapTop : State (List a) ()
swapTop = do
  Just x <- pop
    | Nothing => pure ()
  Just y <- pop
    | Nothing => push x
  push x
  push y
```

```idris
execState [1, 2, 3] swapTop -- => [2, 1, 3]
```

`| [] => ...` is what to do when the pattern on the left of `<-` does not fit.

If the state has several parts, use a [record][concept-records], and change one field with `modify { field := value }`.

To use a state together with `IO` or with errors, see the [Monad Transformers concept][concept-monad-transformers].

## State or a reference?

An [`IORef`][concept-mutable-references] changes a place in memory, and needs `IO`.
`State` only looks like it, and can be used and tested like any other pure code.

[concept-folds]: https://exercism.org/tracks/idris/concepts/folds
[concept-monad-transformers]: https://exercism.org/tracks/idris/concepts/monad-transformers
[concept-monads]: https://exercism.org/tracks/idris/concepts/monads
[concept-mutable-references]: https://exercism.org/tracks/idris/concepts/mutable-references
[concept-records]: https://exercism.org/tracks/idris/concepts/records
[ref-api-state]: https://idris-lang.github.io/Idris2/base/docs/Control.Monad.State.html
