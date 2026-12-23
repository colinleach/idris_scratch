# About

A function in Idris only works out a result from its arguments.
It cannot print anything, read a file or ask for the time.

So how does an Idris program do anything?
It *describes* what should be done, with a value of type [`IO`][ref-docs-io].

## Actions

```idris
greet : String -> IO ()
greet name = putStrLn "Hello, \{name}!"
```

`greet "Ada"` is an *action*: a value that says "print this line".
Working it out does not print anything.
An action is carried out only when it is part of the program's `main`:

```text
main : IO ()
main = greet "Ada"
```

At the REPL, `:exec` carries out an action:

```idris
:exec greet "Ada" -- => Hello, Ada!
```

`IO a` is the type of an action that gives a result of type `a` when it is carried out.
`()` is the type with just one value, so an `IO ()` has no interesting result.

## Basic actions

| Action | Type | What it does |
| ------ | ---- | ------------ |
| `putStrLn s` | `IO ()` | prints a string and a new line |
| `putStr s` | `IO ()` | prints a string |
| `printLn x` | `IO ()` | prints any value that has `show` |
| `getLine` | `IO String` | reads a line that the user types |

The REPL shows more general types, such as `HasIO io => String -> io ()`.
Read `io` as `IO`.

## Putting actions together

`IO` is a [monad][concept-monads], so `do` notation puts actions in order:

```idris
interview : IO ()
interview = do
  putStrLn "What is your name?"
  name <- getLine
  putStrLn "How old are you?"
  age <- getLine
  putStrLn "\{name} is \{age} years old."
```

`name <- getLine` carries out the action, and names its result.
`name` is an ordinary `String`.
Note the difference from `let`, which gives a name to an ordinary value:

```idris
shout : IO ()
shout = do
  line <- getLine
  let loud = line ++ "!"
  putStrLn loud
```

`let line = getLine` would give another name to the action, without reading anything.

`pure` makes an action that does nothing, and has the given result:

```idris
countAndPrint : List String -> IO Nat
countAndPrint words = do
  printLn words
  pure (length words)
```

```idris
:exec countAndPrint ["a", "b"] >>= printLn
-- => ["a", "b"]
-- => 2
```

## Choosing

`if` and `case` work as always, and both branches must be actions of the same type.
`when` is for an action that is carried out only if a condition is `True`:

```idris
warn : Integer -> IO ()
warn degrees = do
  when (degrees > 30) (putStrLn "It is hot!")
  if degrees < 0 then putStrLn "It is freezing!" else pure ()
```

## Repeating

`traverse_` applies a function to each element of a list, and carries out the actions in order.
`for_` is the same with the arguments exchanged, which looks like a loop:

```idris
countTo : Integer -> IO ()
countTo n = for_ [1..n] $ \i => putStrLn "Number \{show i}"
```

```idris
:exec countTo 2
-- => Number 1
-- => Number 2
```

`traverse`, without the underscore, also collects the results in a list.

To repeat until something happens, use recursion:

```idris
covering
askUntil : String -> IO ()
askUntil password = do
  putStrLn "Password?"
  attempt <- getLine
  if attempt == password
     then putStrLn "Welcome!"
     else askUntil password
```

`covering` says that this may never finish, as the [Totality concept][concept-totality] explains.

## Keep actions at the edge

There is no safe function that turns an `IO String` into a `String`.
Everything that uses the result of an action is an action itself.

This has an advantage: the type of a function shows whether it can have effects.
A function without `IO` in its type gives the same result for the same arguments, every time.
Such functions are called [*pure*][wiki-pure], and they are easy to test and to understand.

So put the thinking into pure functions, and keep the actions around them small:

```idris
report : List Integer -> String
report scores = "\{show (length scores)} scores, best: \{show (foldl max 0 scores)}"

printReport : List Integer -> IO ()
printReport scores = putStrLn (report scores)
```

```idris
report [7, 9, 4] -- => "3 scores, best: 9"
```

## Actions are values

An action can be passed to a function, kept in a list, or carried out several times:

```idris
repeat' : Nat -> IO () -> IO ()
repeat' Z _ = pure ()
repeat' (S k) action = do
  action
  repeat' k action
```

```idris
:exec repeat' 2 (putStrLn "Hip hip hooray!")
-- => Hip hip hooray!
-- => Hip hip hooray!
```

`Z` is zero, and `S k` is the number after `k`, as in the [Natural Numbers concept][concept-natural-numbers].

Idris has no special syntax for this function, because it needs none.

## Files

[`System.File`][ref-api-file] reads and writes files.
A file may be missing, or may not be yours to read, so the result is an [`Either`][concept-either] with a `FileError`:

```idris
import System.File

showFile : String -> IO ()
showFile path = do
  Right text <- readFile path
    | Left error => putStrLn "Cannot read \{path}: \{show error}"
  putStr text
```

```idris
:exec showFile "missing.txt" -- => Cannot read missing.txt: File Not Found
```

The line that starts with `|` says what to do when the pattern before it does not fit.

`writeFile path text` replaces the content of a file, and `appendFile path text` adds to its end.
Their result is an `Either FileError ()`, which has to be handled too:

```idris
save : String -> IO ()
save text = do
  Right () <- writeFile "notes.txt" text
    | Left error => printLn error
  putStrLn "saved"
```

## The rest of the system

[`System`][ref-api-system] has actions for the program's arguments, for waiting, and for ending the program.

Random numbers come from `IO` as well, as in the [Randomness concept][concept-randomness].
To combine `IO` with another ability, such as state, see the [Monad Transformers concept][concept-monad-transformers].

[concept-either]: https://exercism.org/tracks/idris/concepts/either
[concept-monad-transformers]: https://exercism.org/tracks/idris/concepts/monad-transformers
[concept-monads]: https://exercism.org/tracks/idris/concepts/monads
[concept-natural-numbers]: https://exercism.org/tracks/idris/concepts/natural-numbers
[concept-randomness]: https://exercism.org/tracks/idris/concepts/randomness
[concept-totality]: https://exercism.org/tracks/idris/concepts/totality
[ref-api-file]: https://idris-lang.github.io/Idris2/base/docs/System.File.ReadWrite.html
[ref-api-system]: https://idris-lang.github.io/Idris2/base/docs/System.html
[ref-docs-io]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#i-o
[wiki-pure]: https://en.wikipedia.org/wiki/Pure_function
