# Introduction

## String Formatting

### `show`

`show` turns a value, such as a number, into a string:

```idris
show 42 -- => "42"
"Room " ++ show 101 -- => "Room 101"
```

### Interpolation

A value can also go inside a string, between `\{` and `}`:

```idris
roomLabel : String -> Integer -> String
roomLabel guest room = "\{guest} is in room \{show room}."
```

```idris
roomLabel "Ada" 101 -- => "Ada is in room 101."
```

Any expression can go between the braces, but it has to give a string.
A number does not become a string by itself, so it needs `show`.
If you forget it, the message is `Can't find an implementation for Interpolation Integer.`

### Padding

`padLeft` and `padRight`, from `Data.String`, add characters until a string has a given length.
They take the length, the character and the string.
The character to add goes in single quotes:

```idris
import Data.String

ticketNumber : Integer -> String
ticketNumber n = padLeft 5 '0' (show n)
```

```idris
ticketNumber 42 -- => "00042"
padRight 8 '.' "Tea" -- => "Tea....."
```

The name says where the characters are added.
A string that is already long enough does not change.

`replicate`, from the same module, repeats a character:

```idris
replicate 5 '=' -- => "====="
```
