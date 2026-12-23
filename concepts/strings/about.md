# About

A `String` is a piece of text, between double quotes:

```idris
greeting : String
greeting = "Hello"
```

Single quotes are for a single character, which has a type of its own, in the [Chars concept][concept-chars].

Strings never change.
Every function here returns a new string, and leaves the old one as it was.

## Special characters

| Escape | Meaning |
| ------ | ------- |
| `\n` | new line |
| `\t` | tab |
| `\"` | double quote |
| `\\` | backslash |

The REPL shows strings with their quotes and escapes, as you would type them.

## Joining and measuring

`++` joins two strings:

```idris
greeting ++ ", world!" -- => "Hello, world!"
```

`+` does not work on strings, and `++` does not convert numbers to strings.
The [String Formatting concept][concept-string-formatting] covers that.

`length` counts the characters.
The result is a `Nat`, a [number][concept-numbers] that is never negative:

```idris
length greeting -- => 5
length "" -- => 0
```

To subtract from a length, use `minus`, or `cast` it to an `Integer` first.

## Comparing

`==`, `<` and the other comparisons work on strings.
The order is that of the character codes, in which all of `A` to `Z` come before `a`:

```idris
"apple" == "Apple" -- => False
"apple" < "banana" -- => True
"apple" < "Banana" -- => False
```

## `Data.String`

More functions are in the module [`Data.String`][ref-api-data-string].
To use them, import the module, below the `module` line and above the first definition:

```idris
import Data.String
```

```idris
toUpper "Hello" -- => "HELLO"
toLower "Hello" -- => "hello"
trim "  spaces around  " -- => "spaces around"
```

`trim` removes spaces, tabs and new lines from both ends, `ltrim` only from the start, and `rtrim` only from the end.

Without the import, the message about `toUpper` is confusing.
There is a function of the same name for single characters, which needs no import, so Idris complains that a `String` is not a `Char`.

### Searching

```idris
isPrefixOf "He" greeting -- => True
isSuffixOf "lo" greeting -- => True
isInfixOf "ell" greeting -- => True
```

The part to look for comes first, and the string to search second.
In backticks, this reads like a sentence:

```idris
"He" `isPrefixOf` greeting -- => True
```

## Taking a part

`substr` takes a starting position, counted from `0`, a length, and the string:

```idris
substr 1 3 "Hello" -- => "ell"
```

If there are not enough characters, the result is shorter, and it is never an error:

```idris
substr 3 100 "Hello" -- => "lo"
substr 50 3 "Hello" -- => ""
```

So this removes the first two characters of any string:

```idris
dropTwo : String -> String
dropTwo s = substr 2 (length s) s
```

```idris
dropTwo "Hello" -- => "llo"
dropTwo "H" -- => ""
```

For more complicated work, convert the string to a list of characters, as the [Chars concept][concept-chars] shows.

## Several lines

A [multiline string][ref-docs-multiline] goes between triple quotes, each on a line apart from the text:

```idris
verse : String
verse = """
  Roses are red,
    violets are blue.
  """
```

```idris
verse -- => "Roses are red,\n  violets are blue."
```

The indentation of the closing quotes is removed from every line.

## Raw strings

With [`#` outside the quotes][ref-docs-raw], a backslash and a quote are ordinary characters:

```idris
path : String
path = #"C:\new\"table""#
```

```idris
path -- => "C:\\new\\\"table\""
```

## Unicode

A string can hold any [Unicode][wiki-unicode] text, and `length` counts code points, not bytes:

```idris
length "žlutý" -- => 5
```

Some symbols that look like one character, such as many emoji, are made of several code points.

[concept-chars]: https://exercism.org/tracks/idris/concepts/chars
[concept-numbers]: https://exercism.org/tracks/idris/concepts/numbers
[concept-string-formatting]: https://exercism.org/tracks/idris/concepts/string-formatting
[ref-api-data-string]: https://idris-lang.github.io/Idris2/base/docs/Data.String.html
[ref-docs-multiline]: https://idris2.readthedocs.io/en/latest/reference/strings.html#multiline-string-literals
[ref-docs-raw]: https://idris2.readthedocs.io/en/latest/reference/strings.html#raw-string-literals
[wiki-unicode]: https://en.wikipedia.org/wiki/Unicode
