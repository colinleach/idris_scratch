# About

Each [monad][concept-monads] adds one ability to ordinary functions.
[`State`][concept-state] adds a value that changes, [`Either`][concept-either] adds errors, and [`IO`][concept-io] adds effects.

What if a program needs two of them, such as a game that keeps a score *and* prints messages?
A *monad transformer* adds an ability to another monad.

## State and `IO` together

`StateT s m a` is a computation with a state of type `s`, inside the monad `m`:

```idris
import Control.Monad.State

visit : String -> StateT Nat IO ()
visit name = do
  modify (+ 1)
  count <- get
  putStrLn "Visitor \{show count}: \{name}"
```

`get`, `put` and `modify` work as in `State`, and the actions of `IO` can be used as well.

`runStateT` takes the first state, and gives an action in the monad inside:

```idris
openDoors : IO ()
openDoors = do
  (count, _) <- runStateT 0 (traverse_ visit ["Ada", "Bo"])
  putStrLn "\{show count} visitors"
```

```idris
:exec openDoors
-- => Visitor 1: Ada
-- => Visitor 2: Bo
-- => 2 visitors
```

As for `State`, there are also `evalStateT`, which gives only the result, and `execStateT`, which gives only the last state.

In fact, `State s` is `StateT s` around a monad called `Identity`, which adds nothing.

## `lift`

A step of the inner monad has a different type from the steps around it:

```idris
noLift : StateT Integer (Either String) ()
noLift = Left "no money" -- Error: Mismatch between: Either ?a ?b and StateT Integer (Either String) ().
```

`lift` turns it into a step of the whole:

```idris
withdraw : Integer -> StateT Integer (Either String) ()
withdraw amount = do
  balance <- get
  when (amount > balance) (lift (Left "only \{show balance} left"))
  put (balance - amount)
```

```idris
runStateT 10 (withdraw 3) -- => Right (7, ())
execStateT 10 (do withdraw 3; withdraw 4) -- => Right 3
execStateT 10 (do withdraw 3; withdraw 40) -- => Left "only 7 left"
```

The actions of `IO`, such as `putStrLn`, do not need `lift`.
They work in every monad that implements `HasIO`, and `StateT s IO` does.

## Errors and `IO` together

`EitherT e m a`, from [`Control.Monad.Error.Either`][ref-api-eithert], adds errors of type `e` to the monad `m`:

```idris
import Control.Monad.Error.Either
import Data.String

readAge : String -> EitherT String IO Integer
readAge text = do
  putStrLn "checking \{text}"
  case parseInteger text of
    Just age => pure age
    Nothing => throwE "\{text} is not a number"

totalAge : EitherT String IO Integer
totalAge = do
  first <- readAge "36"
  second <- readAge "old"
  third <- readAge "41"
  pure (first + second + third)
```

`throwE` stops with an error, and the rest is skipped.
`runEitherT` gives an action whose result is an ordinary `Either`:

```idris
:exec runEitherT totalAge >>= printLn
-- => checking 36
-- => checking old
-- => Left "old is not a number"
```

This is the nearest thing to exceptions in most Idris programs.
`catchE` handles an error, and carries on:

```idris
ageOrZero : String -> EitherT String IO Integer
ageOrZero text = catchE (readAge text) (\error => pure 0)
```

```idris
:exec runEitherT (ageOrZero "old") >>= printLn
-- => checking old
-- => Right 0
```

An action that returns an `Either` already, such as `readFile`, becomes an `EitherT` with its constructor, `MkEitherT`.

## The order matters

State and errors can be combined in two ways, which behave differently when something fails:

```idris
withdraw' : Integer -> EitherT String (State Integer) ()
withdraw' amount = do
  balance <- lift get
  when (amount > balance) (throwE "only \{show balance} left")
  lift (put (balance - amount))
```

```idris
runStateT 10 (do withdraw 3; withdraw 40) -- => Left "only 7 left"
runState 10 (runEitherT (do withdraw' 3; withdraw' 40)) -- => (7, Left "only 7 left")
```

| Type | After an error |
| ---- | -------------- |
| `StateT s (Either e) a` | only the error remains |
| `EitherT e (State s) a` | the state up to the error is kept |

The types of the results show this too: `Either e (s, a)` and `(s, Either e a)`.
Unwrapping starts from the outside: `runEitherT` first in the second case, and then `runState`.

## Asking only for the abilities

A function can say what it needs, and leave open how the monads are stacked.
The [interfaces][concept-interfaces] are `MonadState` and `MonadError`:

```idris
import Control.Monad.Error.Interface

withdrawAny : MonadState Integer m => MonadError String m => Integer -> m ()
withdrawAny amount = do
  balance <- get
  when (amount > balance) (throwError "only \{show balance} left")
  put (balance - amount)

stateOutside : StateT Integer (Either String) ()
stateOutside = withdrawAny 30

errorOutside : EitherT String (State Integer) ()
errorOutside = withdrawAny 30
```

```idris
runStateT 10 stateOutside -- => Left "only 10 left"
runState 10 (runEitherT errorOutside) -- => (10, Left "only 10 left")
```

No `lift` is needed, since each interface finds the right layer.

## Others in the library

| Transformer | Adds | Module |
| ----------- | ---- | ------ |
| `StateT s` | a state | `Control.Monad.State` |
| `EitherT e` | errors | `Control.Monad.Error.Either` |
| `MaybeT` | failing without a reason | `Control.Monad.Maybe` |
| `ReaderT r` | settings that can only be read | `Control.Monad.Reader` |
| `WriterT w` | output that is collected | `Control.Monad.Writer` |

## Do you need one?

Two layers are often useful, but three or more become hard to read.
Consider these first:

- Keep most functions pure, and do the printing in one place.
- In `IO`, a [mutable reference][concept-mutable-references] can hold the state.

[`Control.App`][ref-docs-app] is another approach, with states, errors and effects in a single type.
It is not covered in this syllabus.

[concept-either]: https://exercism.org/tracks/idris/concepts/either
[concept-interfaces]: https://exercism.org/tracks/idris/concepts/interfaces
[concept-io]: https://exercism.org/tracks/idris/concepts/io
[concept-monads]: https://exercism.org/tracks/idris/concepts/monads
[concept-mutable-references]: https://exercism.org/tracks/idris/concepts/mutable-references
[concept-state]: https://exercism.org/tracks/idris/concepts/state
[ref-api-eithert]: https://idris-lang.github.io/Idris2/base/docs/Control.Monad.Error.Either.html
[ref-docs-app]: https://idris2.readthedocs.io/en/latest/app/exceptionsstate.html
