# Introduction

## IO

A function in Idris only works out a result from its arguments.
To print or read something, a program *describes* what should be done, with a value of type `IO`.

### Actions

```idris
greet : String -> IO ()
greet name = putStrLn "Hello, \{name}!"
```

`greet "Ada"` is an *action*: a value that says "print this line".
It is carried out only when it is part of the program's `main`, or, at the REPL, with `:exec`:

```idris
:exec greet "Ada" -- => Hello, Ada!
```

`IO a` is the type of an action that gives a result of type `a`.
`()` is the type with just one value, so an `IO ()` has no interesting result.

- `putStrLn s` prints a string.
- `printLn x` prints any value that has `show`.
- `getLine`, of type `IO String`, reads a line that the user types.

### Putting actions together

`IO` is a monad, so `do` notation puts actions in order:

```idris
interview : IO Nat
interview = do
  putStrLn "What is your name?"
  name <- getLine
  let letters = length name
  putStrLn "Your name has \{show letters} letters."
  pure letters
```

- `name <- getLine` carries out the action, and names its result, which is an ordinary `String`.
- `let` names an ordinary value.
- `pure` makes an action that does nothing, and has the given result.

There is no way to turn an `IO String` into a `String` outside a `do` block.
Everything that uses the result of an action is an action itself.

### Choosing

`if` and `case` can choose between two actions, also as a step in a `do` block:

```idris
welcome : String -> IO ()
welcome name = do
  if name == ""
    then putStrLn "Hello, whoever you are!"
    else greet name
  putStrLn "Come in."
```

```idris
:exec welcome ""
-- => Hello, whoever you are!
-- => Come in.
```

Both branches must be actions of the same type.

### Repeating

`for_` carries out an action for each element of a list:

```idris
greetAll : List String -> IO ()
greetAll names = for_ names (\name => putStrLn "Hello, \{name}!")
```

```idris
:exec greetAll ["Ada", "Bo"]
-- => Hello, Ada!
-- => Hello, Bo!
```

`traverse_` does the same, with the function first.
`traverse`, without the underscore, also collects the results in a list.

### Actions are values

An action can be passed to a function like any other value:

```idris
announce : IO String -> IO String
announce action = do
  putStrLn "Ready?"
  answer <- action
  pure (removeSpaces answer)
  where
    removeSpaces : String -> String
    removeSpaces s = pack (filter (/= ' ') (unpack s))
```

```idris
:exec announce (pure " yes ") >>= putStrLn
-- => Ready?
-- => yes
```

So a function that asks for input can be tested without a user, by passing `pure "some answer"` instead of `getLine`.
