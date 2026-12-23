# Instructions

In a vault under an old castle, you and the scholar Sefa have found shelf upon shelf of strange instruments.
Nothing may be moved before it has a tag with a number.
Sefa has a brass stamp for the tags, which moves on by one each time it is pressed.

The state of the stamp is the number of the next tag, a `Nat`.

## 1. Stamp a tag

Define `nextTag`, of type `State Nat Nat`.
Its result is the number of the next tag, and it moves the stamp on to the following number.

```idris
runState 5 nextTag -- => (6, 5)
```

The first part of the pair is the new state of the stamp, and the second the number on the tag.

## 2. Skip some tags

Sometimes the stamp slips, and spoils a few tags.

Define the function `skipTags`, of type `Nat -> State Nat ()`.
It takes the number of spoiled tags, and moves the stamp on by that many.

```idris
runState 5 (skipTags 3) -- => (8, ())
```

## 3. Label a find

Define the function `labelFind`, of type `String -> State Nat String`.
It takes the name of a find, and stamps a tag for it.
The result is a label with the name, a colon, a space and the number of the tag.

```idris
runState 1 (labelFind "dial") -- => (2, "dial: 1")
```

## 4. Label all the finds

Define the function `labelFinds`, of type `List String -> State Nat (List String)`.
It takes a list with the names of finds, and stamps a tag for each of them, in order.
The result is the list of their labels.

```idris
runState 1 (labelFinds ["dial", "prism"]) -- => (3, ["dial: 1", "prism: 2"])
```

## 5. Run a day

Your colleagues do not know what a `State` is, and want an ordinary function.

Define the function `runDay`, of type `Nat -> List String -> (Nat, List String)`.
It takes the number of the first tag of the day, and the names of the day's finds.
It returns a pair of the number of the next tag, for the following day, and the labels of the finds.

```idris
runDay 1 ["dial", "prism", "gear"] -- => (4, ["dial: 1", "prism: 2", "gear: 3"])
```

## 6. Run a week

Define the function `runWeek`, of type `Nat -> List (List String) -> List (List String)`.
It takes the number of the first tag of the week, and a list with the names of the finds for each day.
It returns the labels for each day.
The numbers go on from one day to the next.

```idris
runWeek 1 [["dial", "prism"], [], ["gear"]] -- => [["dial: 1", "prism: 2"], [], ["gear: 3"]]
```
