# Introduction

Each monad adds one ability to ordinary functions.
A *monad transformer* adds an ability to another monad, so that a program can have both.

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
:exec runStateT 0 (traverse_ visit ["Ada", "Bo"]) >>= printLn
-- => Visitor 1: Ada
-- => Visitor 2: Bo
-- => (2, ())
```

## `lift`

For other monads, `lift` turns a step of the inner monad into a step of the whole:

```idris
withdraw : Integer -> StateT Integer (Either String) ()
withdraw amount = do
  balance <- get
  when (amount > balance) (lift (Left "only \{show balance} left"))
  put (balance - amount)
```

```idris
runStateT 10 (withdraw 3) -- => Right (7, ())
runStateT 10 (withdraw 30) -- => Left "only 10 left"
```

## Errors

`EitherT` adds errors to another monad.
`EitherT String IO a` is a computation in `IO` that may stop with a message, and `throwE` stops it:

```idris
import Control.Monad.Error.Either

enter : Nat -> EitherT String IO ()
enter age = do
  putStrLn "Checking the ticket"
  when (age < 18) (throwE "too young")
  putStrLn "Come in"
```

```idris
:exec runEitherT (enter 12) >>= printLn
-- => Checking the ticket
-- => Left "too young"
```
