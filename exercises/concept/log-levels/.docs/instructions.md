# Instructions

In this exercise you will be processing lines from a log file.

Each log line is a string with the format `"[<LEVEL>]: <MESSAGE>"`, such as `"[ERROR]: Disk full"`.
The message runs to the end of the line.

There are three log levels:

- `INFO`
- `WARNING`
- `ERROR`

All strings in this exercise use only English letters, digits and punctuation.

## 1. Get the log level from a log line

Define the function `logLevel`, of type `String -> String`.
It takes a log line, and returns its log level, in upper case as in the line:

```idris
logLevel "[ERROR]: Invalid operation" -- => "ERROR"
```

## 2. Get the message from a log line

Define the function `message`, of type `String -> String`.
It takes a log line, and returns its message:

```idris
message "[ERROR]: Invalid operation" -- => "Invalid operation"
```

The message can contain any characters, including more colons.
Some lines have extra spaces, tabs or new lines before or after the message, which do not belong in the result:

```idris
message "[INFO]:   File moved \n" -- => "File moved"
```

## 3. Reformat a log line

Define the function `reformat`, of type `String -> String`.
It takes a log line, and returns it with the message first, then the log level in lower case and in parentheses:

```idris
reformat "[INFO]: Operation completed" -- => "Operation completed (info)"
```

## 4. Convert to the short format

Another program reads logs in a shorter format, with a number in place of the log level, then a colon, then the message.
There is no space after the colon.

| Level     | Number |
| --------- | ------ |
| `INFO`    | 1      |
| `WARNING` | 2      |
| `ERROR`   | 3      |

Define the function `shortFormat`, of type `String -> String`.
It takes a log line, and returns it in the short format:

```idris
shortFormat "[ERROR]: Invalid operation" -- => "3:Invalid operation"
```

## 5. Convert back to the long format

Define the function `longFormat`, of type `String -> String`.
It takes a log line in the short format, and returns it in the original format, with one space after the colon:

```idris
longFormat "2:Disk almost full" -- => "[WARNING]: Disk almost full"
```
