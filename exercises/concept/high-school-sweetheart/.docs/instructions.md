# Instructions

In this exercise, you are going to help high school sweethearts to profess their love on social media.
You will write functions that make a heart with their initials:

```text
     ******       ******
   **      **   **      **
 **         ** **         **
**            *            **
**                         **
**     J. K.  +  M. B.     **
 **                       **
   **                   **
     **               **
       **           **
         **       **
           **   **
             ***
              *
```

Try to write each function as a chain of smaller ones, with `|>`, `.` or `$`.
The stub names a parameter for every function.
If you join functions with `.`, remove the parameter from the left of the `=`, as in the introduction.

## 1. Get the first letter of a name

Define the function `firstLetter`, of type `String -> String`.
It takes a name, and returns its first letter, as a string.
There may be spaces around the name, which do not count.
The name always has at least one letter.

```idris
firstLetter "Jane" -- => "J"
firstLetter "  Mary " -- => "M"
```

## 2. Turn the letter into an initial

Define the function `initial`, of type `String -> String`.
It takes a name, and returns its first letter as a capital letter, followed by a dot.
Use the function from task 1.

```idris
initial "Robert" -- => "R."
initial "jane" -- => "J."
```

## 3. Find the initials of a full name

Two functions from the module `Data.String` are useful here.
`words` splits a string at the spaces, and `unwords` joins a list of strings, with a space between them:

```idris
words "Lance Green" -- => ["Lance", "Green"]
unwords ["Lance", "Green"] -- => "Lance Green"
```

Define the function `initials`, of type `String -> String`.
It takes a full name, which is a first name and a last name with a space between them.
It returns both initials, with a space between them.
Use the function from task 2.

```idris
initials "Lance Green" -- => "L. G."
```

## 4. Put the initials into the heart

The stub already has a function `heart`, which draws a heart around a line of text.
The text has to be exactly 15 characters long, as in `"J. K.  +  M. B."`.
Leave this function as it is.

Define the function `pair`, of type `String -> String -> String`.
It takes two full names, and returns a heart with the initials of both people.
Between the initials there are two spaces, a plus sign, and two more spaces.
Use `heart`, and the function from task 3.

`pair "Blake Miller" "Riley Lewis"` returns the string that looks like this:

```text
     ******       ******
   **      **   **      **
 **         ** **         **
**            *            **
**                         **
**     B. M.  +  R. L.     **
 **                       **
   **                   **
     **               **
       **           **
         **       **
           **   **
             ***
              *
```
