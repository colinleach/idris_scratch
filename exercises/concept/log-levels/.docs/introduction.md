# Introduction

## Strings

A `String` is a piece of text, between double quotes.
`\n` stands for a new line, and `\"` for a double quote.

```idris
greeting : String
greeting = "Hello"
```

`++` joins two strings, and `length` counts the characters:

```idris
greeting ++ ", world!" -- => "Hello, world!"
length greeting -- => 5
```

The result of `length` is a `Nat`, a number that is never negative.
To subtract from it, use `minus` and not `-`.

`==` and `/=` compare strings.
Capital letters matter:

```idris
"apple" == "Apple" -- => False
```

### `Data.String`

More functions are in the module `Data.String`.
To use them, a file needs this line near the top, above the first definition:

```idris
import Data.String
```

```idris
toUpper "Hello" -- => "HELLO"
toLower "Hello" -- => "hello"
trim "  spaces around  " -- => "spaces around"
```

`trim` also removes tabs and new lines.

Three functions look for one string in another.
The part to look for comes first:

```idris
isPrefixOf "He" greeting -- => True
isSuffixOf "lo" greeting -- => True
isInfixOf "xyz" greeting -- => False
```

### Taking a part

`substr` takes a starting position, counted from `0`, a length, and the string:

```idris
substr 1 3 "Hello" -- => "ell"
substr 3 100 "Hello" -- => "lo"
```

If there are not enough characters, the result is shorter, and it is never an error.
The position and the length are both of type `Nat`, like the result of `length`.
