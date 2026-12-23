# Introduction

## Mutable References

Values in Idris never change.
For the rare cases where something has to, there are *references*: boxes whose content can be replaced.

The type is `IORef a`, from the module `Data.IORef`, and everything about it happens in `IO`:

```idris
import Data.IORef

demo : IO ()
demo = do
  visits <- newIORef 0
  writeIORef visits 5
  modifyIORef visits (+ 1)
  count <- readIORef visits
  printLn count
```

```idris
:exec demo -- => 6
```

- `newIORef x` makes a new reference that holds `x`.
- `readIORef ref` gives the current content.
- `writeIORef ref x` replaces the content.
- `modifyIORef ref f` applies a function to the content.

A reference and its content have different types.
`visits` is an `IORef Integer`, so it has to be read before you can calculate with the number.

### References as arguments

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

`account` and `sameAccount` are two names for one reference, so a change through either is visible through both.
