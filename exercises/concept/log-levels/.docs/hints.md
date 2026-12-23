# Hints

## General

- The stub already imports the module [`Data.String`][ref-api-data-string], whose documentation lists its functions.
- The [Strings concept][concept-strings] shows how to look for one string in another, and how to take a part of a string.
- A function that you wrote for an earlier task can be called in a later one.

## 1. Get the log level from a log line

- There are only three levels, so you can find out which of them the line starts with.
- To choose between three results, use `else if`, from the [Conditionals concept][concept-conditionals].

## 2. Get the message from a log line

- The message starts at a different position for each level, but always just as far after the end of the level.
- You know the length of the level, so you can work out where the message starts.
  Count the brackets and the colon too.
- `substr` also needs to know how many characters to take, and it does not mind a number that is too large.
- One function removes spaces, tabs and new lines from both ends of a string.

## 3. Reformat a log line

- You already have functions that find the two parts.
- There is a function that changes a string to lower case.

## 4. Convert to the short format

- `==` compares two strings, so you can choose the number by the level.
- The number is a part of a string, so write it in double quotes.

## 5. Convert back to the long format

- The number is always the first character of the line, so look at what the line starts with.
- The message starts after the digit and the colon.

[concept-conditionals]: https://exercism.org/tracks/idris/concepts/conditionals
[concept-strings]: https://exercism.org/tracks/idris/concepts/strings
[ref-api-data-string]: https://idris-lang.github.io/Idris2/base/docs/Data.String.html
