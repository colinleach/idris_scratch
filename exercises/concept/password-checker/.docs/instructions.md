# Instructions

You are writing a password checker for a website.
Every new password has to follow these rules:

- it has at least 12 characters;
- it has at least one uppercase letter;
- it has at least one lowercase letter;
- it has at least one digit;
- it has at least one of the symbols `!`, `@`, `#`, `$`, `%`, `^`, `&` and `*`.

This type is already defined for you, at the top of the file.
Its constructors stand for the rules that a password can break, in the same order:

```idris
public export
data Rule
  = TooShort
  | NoUppercaseLetter
  | NoLowercaseLetter
  | NoDigit
  | NoSymbol
```

`public export` lets the tests use the constructors, as well as the type.
Leave this definition as it is.

## 1. Check the length

Define the function `checkLength`, of type `String -> Either Rule String`.
It takes a password.
If the password is long enough, it returns `Right` with the password, and otherwise `Left TooShort`.

```idris
checkLength "abcdefghijkl" -- => Right "abcdefghijkl"
checkLength "secret" -- => Left TooShort
```

## 2. Check all the rules

Define the function `checkPassword`, of type `String -> Either Rule String`.
It takes a password.
If the password follows all the rules, it returns `Right` with the password.
Otherwise it returns `Left` with the broken rule.
If the password breaks several rules, it returns the one that comes first in the list above.

```idris
checkPassword "Abcdefghij5#" -- => Right "Abcdefghij5#"
checkPassword "abcdefghij5#" -- => Left NoUppercaseLetter
```

## 3. Hide the password

A password should not be visible on the screen.

Define the function `hidePassword`, of type `Either Rule String -> Either Rule String`.
It takes the result of a check, and returns it with an asterisk in place of each character of the password.
An error stays the same.

```idris
hidePassword (Right "Secret") -- => Right "******"
hidePassword (Left NoDigit) -- => Left NoDigit
```

## 4. Explain the broken rule

Define the function `explainRule`, of type `Either Rule String -> Either String String`.
It takes the result of a check, and returns it with a text in place of the broken rule.
A password stays the same.

| Rule                | Text                             |
| ------------------- | -------------------------------- |
| `TooShort`          | `"needs at least 12 characters"` |
| `NoUppercaseLetter` | `"needs an uppercase letter"`    |
| `NoLowercaseLetter` | `"needs a lowercase letter"`     |
| `NoDigit`           | `"needs a digit"`                |
| `NoSymbol`          | `"needs a symbol"`               |

```idris
explainRule (Left NoDigit) -- => Left "needs a digit"
explainRule (Right "******") -- => Right "******"
```

## 5. Tell the user

Define the function `statusMessage`, of type `String -> String`.
It takes a password, checks it, and returns a message:

- for a good password, `"Accepted: "` and the hidden password;
- for any other, `"Rejected: "` and the text for the broken rule.

```idris
statusMessage "Abcdefghij5#" -- => "Accepted: ************"
statusMessage "Abcdefghijk#" -- => "Rejected: needs a digit"
```
