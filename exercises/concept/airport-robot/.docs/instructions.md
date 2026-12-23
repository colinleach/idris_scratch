# Instructions

The new airport in Berlin has hired developers for its robots lab, and you are starting your job there.
The lab has clunky, somewhat humanoid-looking robots, which should improve customer service.

You write the program with which a robot greets visitors in their own language, after they have scanned their passports.
The robot is proud of its abilities, so it always says first which language it can speak.

Other developers will add more languages later.
So there is an interface that says what the robot must know about a language.
It is already defined for you, together with a type for each of three languages, and one for passports:

```idris
public export
interface Greeter a where
  languageName : a -> String
  greet : a -> String -> String
  sayGoodbye : a -> String -> String
  sayGoodbye _ visitor = "Goodbye \{visitor}!"

public export
data Italian = MkItalian

public export
data Portuguese = MkPortuguese

public export
data German = MkGerman

public export
record Passport where
  constructor MkPassport
  holder : String
  number : Integer
```

`public export` lets the tests use the methods and the constructors, too.
Leave these definitions as they are.

- `languageName` is the name of the language, in English.
- `greet` takes the name of a visitor, and returns a greeting in the language.
- `sayGoodbye` takes the name of a visitor, and returns a farewell.
  It has a default definition, in English, for languages in which the robot has not learned one yet.

The types of the languages have only one value each, such as `MkItalian`.
It holds no information: its type is what tells Idris which implementation to use.

## 1. Say hello

Define the function `sayHello`, of type `Greeter a => a -> String -> String`.
It takes a value for a language and the name of a visitor, and returns what the robot says.

It must work for every language, as for this one, which somebody else has written:

```idris
data Swedish = MkSwedish

Greeter Swedish where
  languageName _ = "Swedish"
  greet _ visitor = "Hej \{visitor}!"
```

```idris
sayHello MkSwedish "Astrid" -- => "I can speak Swedish: Hej Astrid!"
```

## 2. Speak Italian

Now make the robot work for people with Italian passports.

Complete the implementation of `Greeter` for `Italian`.
The name of the language is `"Italian"`, and the greeting is `Ciao`, the name of the visitor, and an exclamation mark.
The robot does not know an Italian farewell yet.

```idris
greet MkItalian "Flora" -- => "Ciao Flora!"
sayHello MkItalian "Flora" -- => "I can speak Italian: Ciao Flora!"
sayGoodbye MkItalian "Flora" -- => "Goodbye Flora!"
```

## 3. Speak Portuguese

Complete the implementation for `Portuguese` in the same way.
The name of the language is `"Portuguese"`, and the greeting starts with `Olá`.

```idris
greet MkPortuguese "Ana" -- => "Ol\225 Ana!"
```

At the REPL, Idris writes `á` as `\225`, which is the number of this character.

## 4. Speak polite German

In German, the robot can also say goodbye.

Complete the implementation for `German`.
The name of the language is `"German"`, the greeting starts with `Hallo`, and the farewell with `Tschüss`.

```idris
sayHello MkGerman "Dietrich" -- => "I can speak German: Hallo Dietrich!"
sayGoodbye MkGerman "Dietrich" -- => "Tsch\252ss Dietrich!"
```

## 5. Show a passport

The robot keeps a list of the passports that it has seen, and you want to read it.

Complete the implementation of `Show` for `Passport`.
The result has the name of the holder, and the number of the passport in parentheses:

```idris
show (MkPassport "Flora" 1207) -- => "Flora (passport 1207)"
```

## 6. Recognize a passport

The robot should not greet the same visitor twice.
The scanner sometimes misreads a name, but the number is always right, and every passport has its own.

Complete the implementation of `Eq` for `Passport`.
Two passports are equal if they have the same number, whatever the names are.

```idris
MkPassport "Flora" 1207 == MkPassport "F1ora" 1207 -- => True
MkPassport "Flora" 1207 == MkPassport "Flora" 5542 -- => False
```
