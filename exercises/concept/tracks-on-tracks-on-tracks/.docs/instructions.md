# Instructions

In this exercise you will write code to keep track of the programming languages that you want to learn on Exercism.

You have seven tasks, which all work with lists of strings.

## 1. Create a new list

Define `newList`, of type `List String`.
It is an empty list, ready for the languages that you want to learn.

```idris
newList -- => []
```

## 2. Define an existing list

You have a piece of paper with the languages that you want to learn: Idris, Clojure and Haskell.

Define `existingList`, of type `List String`, with these three languages in this order.

```idris
existingList -- => ["Idris", "Clojure", "Haskell"]
```

## 3. Add a new language to a list

As you explore Exercism, you find more languages that look interesting.

Define the function `addLanguage`, of type `String -> List String -> List String`.
It takes a language and a list, and returns the list with the language added at the front.

```idris
addLanguage "TypeScript" ["JavaScript", "CoffeeScript"] -- => ["TypeScript", "JavaScript", "CoffeeScript"]
```

## 4. Count the languages on a list

Define the function `countLanguages`, of type `List String -> Nat`.
It takes a list, and returns the number of languages on it.

```idris
countLanguages ["C#", "Racket", "Rust", "Ruby"] -- => 4
```

## 5. Reverse a list

You notice that one of your lists has the languages in the wrong order: the last one should be the first.

Define the function `reverseList`, of type `List String -> List String`.
It takes a list, and returns it in the opposite order.

```idris
reverseList ["Prolog", "C", "Idris", "Assembly"] -- => ["Assembly", "Idris", "C", "Prolog"]
```

## 6. Find the next language to learn

You learn the languages in the order of the list.

Define the function `nextLanguage`, of type `List String -> Maybe String`.
It takes a list, and returns the first language on it, or `Nothing` if the list is empty.

```idris
nextLanguage ["Gleam", "Elm"] -- => Just "Gleam"
nextLanguage [] -- => Nothing
```

## 7. Check if a list is exciting

You like all languages, but Idris has a special place in your heart.
So a list is exciting if at least one of these is true:

- the first language on the list is Idris;
- the second language on the list is Idris, and the list has exactly two or three languages.

Define the function `excitingList`, of type `List String -> Bool`.
It takes a list, and returns whether it is exciting.

```idris
excitingList ["Nim", "Idris"] -- => True
excitingList ["Nim", "Idris", "C", "Ada"] -- => False
```
