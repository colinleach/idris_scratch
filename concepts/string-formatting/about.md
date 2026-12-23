# About

## `show`

`show` turns a value into a string:

```idris
show 42 -- => "42"
show True -- => "True"
show (the Double 2.5) -- => "2.5"
```

It works on all the types that you have met so far.
For your own types, you have to say how, as the [Interfaces concept][concept-interfaces] explains.

On a string, `show` adds quotes and escapes, which is rarely what you want in a message:

```idris
show "Hello" -- => "\"Hello\""
```

A function call binds more tightly than `++`, so no parentheses are needed here:

```idris
"Room " ++ show 101 -- => "Room 101"
```

## Interpolation

[String interpolation][ref-docs-interpolation] puts a value inside a string, between `\{` and `}`:

```idris
roomLabel : String -> Integer -> String
roomLabel guest room = "\{guest} is in room \{show room}."
```

```idris
roomLabel "Ada" 101 -- => "Ada is in room 101."
```

Any expression can go between the braces, as long as it gives a string.
A number does not become a string by itself:

```idris
badLabel : Integer -> String
badLabel room = "Room \{room}" -- Error: Can't find an implementation for Interpolation Integer.
```

Use `show`, as above.
The message mentions [`Interpolation`][ref-api-interpolation], an interface that you can implement for types of your own.
For numbers, `import Data.Primitives.Interpolation` provides it.

To write `\{` itself in a string, escape the backslash: `"\\{"`.

Interpolation also works in multiline strings:

```idris
badge : String -> String -> String
badge name company = """
  Name:    \{name}
  Company: \{company}
  """
```

```idris
badge "Ada" "Engines Ltd" -- => "Name:    Ada\nCompany: Engines Ltd"
```

## Padding

`padLeft` and `padRight`, from [`Data.String`][ref-api-data-string], add characters until a string has a given length.
The character goes in single quotes:

```idris
import Data.String

tableRow : String -> Integer -> String
tableRow item price = padRight 10 '.' item ++ padLeft 6 ' ' (show price)
```

```idris
tableRow "Tea" 3 -- => "Tea.......     3"
tableRow "Lemonade" 12 -- => "Lemonade..    12"
```

The name says where the characters are added, so `padLeft` puts the text on the right.
A string that is already long enough does not change, and is never cut off:

```idris
padLeft 3 '0' "7" -- => "007"
padLeft 3 '0' "12345" -- => "12345"
```

`replicate`, also from `Data.String`, repeats a character:

```idris
replicate 5 '=' -- => "====="
```

## Decimal places

`base` has no equivalent of `printf` or of format codes such as `%.2f`, which many other languages have.
To show a fixed number of decimal places, round to a whole number of the smallest unit, then put the point back:

```idris
showCents : Integer -> String
showCents cents = "\{show (div cents 100)}.\{padLeft 2 '0' (show (mod cents 100))}"

showPrice : Double -> String
showPrice price = showCents (cast (floor (price * 100 + 0.5)))
```

```idris
showPrice 3.14159 -- => "3.14"
showPrice 2 -- => "2.00"
```

This version is only for amounts that are not negative.

## `show` and `++`, or interpolation?

They give the same result, so choose the one that is easier to read.
Interpolation is usually clearer when fixed text and values alternate.

[concept-interfaces]: https://exercism.org/tracks/idris/concepts/interfaces
[ref-api-data-string]: https://idris-lang.github.io/Idris2/base/docs/Data.String.html
[ref-api-interpolation]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.Interpolation.html
[ref-docs-interpolation]: https://idris2.readthedocs.io/en/latest/reference/strings.html#interpolated-strings
