# Instructions

Your magical chests from the exercise *Treasure Chest* were not very secure.
They asked for a password, but everybody could see how a chest was made.
Any wizard could simply use the pattern `MkChest _ treasure`, and take the treasure without the password.

This time, you make chests that really keep their treasures safe.

## 1. Decide what others can see

The stub has the definitions of a type, a constant and a helper function, which are correct.
But the modifiers that decide what other modules can see are wrong or missing, there and on your own functions.

Give each of these the right modifier, or none:

- `Chest`: other modules can use the type, but not its constructor.
- `minimumLength`: other modules can see the definition, too, so that everybody knows the rule for passwords.
- `isLongEnough`: other modules cannot use it.
- `createChest`, `getTreasure`, `replaceTreasure` and `changePassword`: other modules can use them, but do not see their definitions.

The tests are in another module, and check nearly all of this.
They cannot tell whether you show the definitions of `getTreasure`, `replaceTreasure` and `changePassword`, so check these three yourself.
Until everything else is right, the tests do not compile, and the compiler's message says what is wrong:

- `Name SecureTreasureChest.createChest is private.` means that a function needs a modifier.
- `Failing block did not fail.` or `Failing block failed with the wrong error.` means that the tests can use or see something that should be hidden.
- An error about `minimumLength` means that they do not see its definition.

## 2. Create a chest

Define the function `createChest`, of type `String -> a -> Maybe (Chest a)`.
It takes a password and a treasure, and returns a chest with both.
If the password is not long enough, it returns `Nothing`.

There is no other way for other modules to make a chest, so every password is long enough.

```idris
createChest "open sesame" "ruby" -- => Just (MkChest "open sesame" "ruby")
createChest "sesame" "ruby" -- => Nothing
```

Your own module can still see the constructor, and so can the REPL when you load the module there.

## 3. Get the treasure

Define the function `getTreasure`, of type `String -> Chest a -> Maybe a`.
It takes a string that somebody tries as the password, and a chest.
If it is the password of the chest, the function returns the treasure, and otherwise `Nothing`.

```idris
getTreasure "open sesame" (MkChest "open sesame" "ruby") -- => Just "ruby"
getTreasure "open sesami" (MkChest "open sesame" "ruby") -- => Nothing
```

## 4. Replace the treasure

Define the function `replaceTreasure`, of type `String -> b -> Chest a -> Maybe (Chest b)`.
It takes a string that somebody tries as the password, another treasure, and a chest.
If the string is the password, it returns the chest with the new treasure, and otherwise `Nothing`.

```idris
replaceTreasure "open sesame" 100 (MkChest "open sesame" "ruby") -- => Just (MkChest "open sesame" 100)
```

## 5. Change the password

Define the function `changePassword`, of type `String -> String -> Chest a -> Maybe (Chest a)`.
It takes a string that somebody tries as the old password, the new password, and a chest.
It returns the chest with the new password.
If the old password is wrong, or the new one is not long enough, it returns `Nothing`.

```idris
changePassword "open sesame" "correct horse" (MkChest "open sesame" "ruby") -- => Just (MkChest "correct horse" "ruby")
changePassword "open sesame" "horse" (MkChest "open sesame" "ruby") -- => Nothing
```
