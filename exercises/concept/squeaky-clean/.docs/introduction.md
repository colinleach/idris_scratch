# Introduction

## Chars

A `Char` is a single character, between single quotes, such as `'A'`, `'7'` or `' '`.
`'A'` and `"A"` have different types: the second is a string that happens to hold one character.

### Asking and converting

```idris
isAlpha 'x' -- => True
isDigit 'x' -- => False
isSpace ' ' -- => True
isUpper 'x' -- => False
isLower 'x' -- => True
toUpper 'x' -- => 'X'
toLower 'X' -- => 'x'
```

For strings, `toUpper` and `toLower` need `import Data.String`, but for characters they do not.

These functions know only the ASCII characters, so `isAlpha 'é'` is `False`.

`==`, `<=` and the other comparisons work on characters too, in the order of their codes:

```idris
isEarlyLetter : Char -> Bool
isEarlyLetter c = 'a' <= c && c <= 'm'
```

`ord` gives the code of a character, and `chr` the character for a code:

```idris
ord 'a' -- => 97
chr 98 -- => 'b'
```

### Strings and lists of characters

`unpack` turns a string into a list of characters, and `pack` turns such a list into a string:

```idris
unpack "abc" -- => ['a', 'b', 'c']
pack ['a', 'b', 'c'] -- => "abc"
```

In between, all the functions for lists are available:

```idris
onlyDigits : String -> String
onlyDigits s = pack (filter isDigit (unpack s))
```

```idris
onlyDigits "tel. 555-0123" -- => "5550123"
```

To replace a character with several, or with none, let a function return a string for each one.
`concat` joins a list of strings:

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
