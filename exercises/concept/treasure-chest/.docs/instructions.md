# Instructions

You are a wizard, and keep your treasures in magical chests.
A treasure can be anything: a gem, a pile of coins, or a list of secret numbers.
Every chest has a password.

This type is already defined for you, at the top of the file:

```idris
public export
data Chest a = MkChest String a
```

`public export` lets the tests use the constructor, as well as the type.
Leave this definition as it is.

The `String` is the password, and the `a` is the treasure.
All your functions must work for chests with any kind of treasure.
The examples below use these:

```idris
ruby : Chest String
ruby = MkChest "abc" "ruby"

coins : Chest Integer
coins = MkChest "abc" 100

numbers : Chest (List Integer)
numbers = MkChest "123" [1, 2, 3]
```

## 1. Get the treasure

Define the function `getTreasure`, of type `String -> Chest a -> Maybe a`.
It takes a password and a chest.
If the password is right, it returns the treasure, and otherwise `Nothing`.

```idris
getTreasure "abc" ruby -- => Just "ruby"
getTreasure "123" coins -- => Nothing
```

## 2. Change the treasure

You know spells that work through a closed lid.

Define the function `changeTreasure`, of type `(a -> b) -> Chest a -> Chest b`.
It takes a spell, which is a function, and a chest.
It returns a chest with the same password, in which the treasure is the result of the spell.
The new treasure can have another type.

```idris
changeTreasure (* 2) coins -- => MkChest "abc" 200
changeTreasure length numbers -- => MkChest "123" 3
```

## 3. Swap two treasures

Define the function `swapTreasures`, of type `(Chest a, Chest b) -> (Chest b, Chest a)`.
It takes a pair of chests, and returns them after their treasures have changed places.
Each chest keeps its own password.

```idris
swapTreasures (ruby, numbers) -- => (MkChest "abc" [1, 2, 3], MkChest "123" "ruby")
```

## 4. Combine two chests

You are running out of space.

Define the function `combineChests`, of type `Chest a -> Chest b -> Maybe (Chest (a, b))`.
It takes two chests.
If they have the same password, it returns one chest with this password, in which the treasure is a pair of both treasures.
Otherwise, it returns `Nothing`.

```idris
combineChests ruby coins -- => Just (MkChest "abc" ("ruby", 100))
combineChests ruby numbers -- => Nothing
```

## 5. Open many chests

You have found a password on an old piece of paper, but do not remember which chests it opens.

Define the function `openAll`, of type `String -> List (Chest a) -> List a`.
It takes a password and a list of chests, and returns the treasures of all the chests that this password opens, in the same order.

```idris
openAll "abc" [ruby, MkChest "xyz" "opal", MkChest "abc" "pearl"] -- => ["ruby", "pearl"]
```
