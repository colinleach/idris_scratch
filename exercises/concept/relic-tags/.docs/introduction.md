# Introduction

## State

Some calculations need a value that changes as they go along, such as a counter.
A pure function can take the old value as an extra argument and return the new one, but passing it along by hand is tedious.

The type `State s a`, from `Control.Monad.State`, does it for you.
It is a computation that can read and change a state of type `s`, and gives a result of type `a`:

```idris
import Control.Monad.State

countdown : State Nat String
countdown = do
  n <- get
  put (minus n 1)
  pure "\{show n} left"
```

- `get` gives the current state.
- `put x` replaces the state.
- `modify f` applies a function to the state.

`State s` is a monad, so `do` notation connects the steps.

### Running a computation

A `State` computation does nothing until it is given a first state:

```idris
runState 5 countdown -- => (4, "5 left")
evalState 5 countdown -- => "5 left"
execState 5 countdown -- => 4
```

- `runState` returns a pair of the last state and the result.
- `evalState` returns only the result.
- `execState` returns only the last state.

`modify` and `put` change the state, and their result is `()`:

```idris
runState 5 (modify (* 2)) -- => (10, ())
```

### Combining computations

The state is passed from one step to the next:

```idris
twice : State Nat (String, String)
twice = do
  first <- countdown
  second <- countdown
  pure (first, second)
```

```idris
runState 5 twice -- => (3, ("5 left", "4 left"))
```

`traverse` applies a function to each element of a list, and passes the state along:

```idris
serve : String -> State Nat String
serve guest = do
  message <- countdown
  pure "\{guest}: \{message}"
```

```idris
runState 5 (traverse serve ["Ada", "Bo"]) -- => (3, ["Ada: 5 left", "Bo: 4 left"])
```
