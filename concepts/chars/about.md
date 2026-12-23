# About

A `Char` is a single character, between single quotes:

```idris
initial : Char
initial = 'A'
```

`'A'` and `"A"` have different types: the first is a character, and the second is a string that happens to hold one.
The escapes are the same as in strings, such as `'\n'`, and `'\''` for a single quote.

## Asking about a character

These functions need no import:

| Function | `True` for |
| -------- | ---------- |
| `isAlpha` | letters |
| `isUpper`, `isLower` | capital letters, small letters |
| `isDigit` | `0` to `9` |
| `isAlphaNum` | letters and digits |
| `isSpace` | spaces, tabs, new lines |

```idris
isAlpha 'x' -- => True
isDigit 'x' -- => False
isSpace ' ' -- => True
```

They know only the letters of [ASCII][wiki-ascii], and so `isAlpha 'é'` is `False`:

```idris
isAlpha 'é' -- => False
```

For anything else, compare characters.
They are ordered by their codes, so a range takes two comparisons:

```idris
isGreek : Char -> Bool
isGreek c = 'α' <= c && c <= 'ω'
```

```idris
isGreek 'λ' -- => True
```

## Converting

`toUpper` and `toLower` work on a character:

```idris
toUpper 'x' -- => 'X'
toLower 'X' -- => 'x'
```

There are functions of the same names for strings, in `Data.String`.
Idris chooses by the type.

`ord` gives the code of a character, and `chr` the character for a code:

```idris
ord 'a' -- => 97
chr 98 -- => 'b'
```

Codes are of type `Int`.
They make it possible to calculate with letters:

```idris
nextLetter : Char -> Char
nextLetter 'z' = 'a'
nextLetter c = chr (ord c + 1)

digitValue : Char -> Int
digitValue c = ord c - ord '0'
```

```idris
nextLetter 'c' -- => 'd'
digitValue '7' -- => 7
```

`singleton`, from `Data.String`, makes a string of one character.

## Strings and lists of characters

In Haskell, a string is a list of characters.
In Idris it is a type of its own, which takes less memory.

`unpack` turns a string into a list, and `pack` turns a list into a string:

```idris
unpack "abc" -- => ['a', 'b', 'c']
pack ['a', 'b', 'c'] -- => "abc"
```

In between, all the functions for [lists][concept-lists] are available, including [`map`, `filter`, `any` and `all`][concept-higher-order-functions]:

```idris
onlyDigits : String -> String
onlyDigits s = pack (filter isDigit (unpack s))

shout : String -> String
shout s = pack (map toUpper (unpack s)) ++ "!"

hasDigit : String -> Bool
hasDigit s = any isDigit (unpack s)
```

```idris
onlyDigits "tel. 555-0123" -- => "5550123"
shout "hello" -- => "HELLO!"
hasDigit "abc" -- => False
```

To replace one character with several, or with none, let the function return a string, and join the results with `concat`:

```idris
spellOut : Char -> String
spellOut '&' = " and "
spellOut c = if isDigit c then "" else pack [c]

expand : String -> String
expand s = concat (map spellOut (unpack s))
```

```idris
expand "salt&pepper1" -- => "salt and pepper"
```

`pack [c]` is a string of one character.

## One character at a time

A recursive function can work on the list from `unpack`:

```idris
capitalize : String -> String
capitalize s =
  case unpack s of
    [] => ""
    (c :: cs) => pack (toUpper c :: cs)
```

```idris
capitalize "hello" -- => "Hello"
```

`strUncons` splits a string into its first character and the rest, without a list.
The two parts are in a [tuple][concept-tuples]:

```idris
strUncons "abc" -- => Just ('a', "bc")
strUncons "" -- => Nothing
```

## Display

`show` and the REPL write characters outside ASCII as a backslash and a code.
The character itself is unchanged, and `putStrLn` prints it as you expect:

```idris
'é' -- => '\233'
ord 'é' -- => 233
```

[concept-higher-order-functions]: https://exercism.org/tracks/idris/concepts/higher-order-functions
[concept-lists]: https://exercism.org/tracks/idris/concepts/lists
[concept-tuples]: https://exercism.org/tracks/idris/concepts/tuples
[wiki-ascii]: https://en.wikipedia.org/wiki/ASCII
