# Instructions

You, the Master of Evil, take great pride in the quality of the treasure chests in your dungeons all over the world.
But your dungeon managers keep making mistakes: they sell chests that nobody has locked, or whose password every adventurer can guess.

From now on, the types will bend them to your will.
A chest goes through three stages, and only a checked chest can be sold.

These types are already defined for you, at the top of the file:

```idris
public export
data Stage = Open | Locked | Checked

public export
data Chest : Stage -> Type where
  OpenChest : (treasure : String) -> Chest Open
  LockedChest : (password : String) -> (treasure : String) -> Chest Locked
  CheckedChest : (inspector : String) -> (treasure : String) -> Chest Checked
```

`public export` lets the tests use the constructors, as well as the types.
Leave these definitions as they are.

- An open chest has a treasure.
- A locked chest has a password as well.
- A checked chest is locked too, but no longer shows its password.
  It has the name of the inspector instead.

## 1. Lock a chest

Define the function `lock`, of type `String -> Chest Open -> Chest Locked`.
It takes a password and an open chest, and returns the chest locked with this password.

```idris
lock "open sesame" (OpenChest "a ruby") -- => LockedChest "open sesame" "a ruby"
```

## 2. Unlock a chest

Define the function `unlock`, of type `String -> Chest Locked -> Maybe (Chest Open)`.
It takes a string that somebody tries as the password, and a locked chest.
If the password is right, it returns the open chest, and otherwise `Nothing`.

```idris
unlock "open sesame" (LockedChest "open sesame" "a ruby") -- => Just (OpenChest "a ruby")
unlock "please" (LockedChest "open sesame" "a ruby") -- => Nothing
```

## 3. Check a chest

Define the function `check`, of type `String -> Chest Locked -> Maybe (Chest Checked)`.
It takes the name of the inspector, and a locked chest.
If the password has at least 8 characters, it returns the checked chest, and otherwise `Nothing`.

```idris
check "Grim" (LockedChest "open sesame" "a ruby") -- => Just (CheckedChest "Grim" "a ruby")
check "Grim" (LockedChest "abc" "a ruby") -- => Nothing
```

## 4. Sell a chest

Define the function `sell`, of type `Chest Checked -> String`.
It takes a checked chest, and returns the line for the account book:

```idris
sell (CheckedChest "Grim" "a ruby") -- => "Sold: a ruby, checked by Grim"
```

If a dungeon manager tries to sell a chest of another stage, the program does not even compile.

## 5. Describe any chest

Define the function `describe`, of type `Chest stage -> String`.
It takes a chest of any stage, and returns a description in one of these forms:

```idris
describe (OpenChest "a ruby") -- => "an open chest with a ruby"
describe (LockedChest "open sesame" "a ruby") -- => "a locked chest"
describe (CheckedChest "Grim" "a ruby") -- => "a chest checked by Grim"
```

## 6. Do everything at once

Your dungeon managers are lazy, too.

Define the function `makeAndSell`, of type `String -> String -> String -> Maybe String`.
It takes the name of the inspector, a password and a treasure.
It takes a chest with the treasure through all the stages, and returns the line for the account book.
If the chest does not pass the check, it returns `Nothing`.

```idris
makeAndSell "Grim" "open sesame" "a ruby" -- => Just "Sold: a ruby, checked by Grim"
makeAndSell "Grim" "abc" "a ruby" -- => Nothing
```
