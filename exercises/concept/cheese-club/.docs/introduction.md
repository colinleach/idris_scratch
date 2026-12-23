# Introduction

## Higher-Order Functions

A function is a value, like a number or a string, and can be passed to another function.

```idris
applyTwice : (Integer -> Integer) -> Integer -> Integer
applyTwice f n = f (f n)

triple : Integer -> Integer
triple n = 3 * n
```

```idris
applyTwice triple 5 -- => 45
```

In the type, the parentheses say that the first parameter is a function.

### Anonymous functions

A small function that is used once does not need a name.
A *lambda* starts with a backslash, and has an arrow `=>` before the result:

```idris
applyTwice (\n => n * n) 3 -- => 81
```

It can use the names around it:

```idris
addTwice : Integer -> Integer -> Integer
addTwice step n = applyTwice (\m => m + step) n
```

Two parameters are separated by a comma:

```idris
(\x, y => x * x + y) 3 4 -- => 13
```

There is a shorter form when a lambda only applies an operator: `(* 2)` means `\n => n * 2`, and `(> 5)` means `\n => n > 5`.
This does not work for subtraction, since `(- 1)` is a negative number.

An operator alone in parentheses is an ordinary function of two arguments, which can be passed on like any other:

```idris
(+) 3 4 -- => 7
```

### Working on lists

`map` applies a function to each element, and `filter` keeps the elements for which a function returns `True`:

```idris
map triple [1, 2, 3] -- => [3, 6, 9]
filter (> 5) [3, 8, 5, 9] -- => [8, 9]
```

`any` tells whether the function returns `True` for at least one element, and `all` whether it does for every one:

```idris
any (> 5) [3, 8] -- => True
all (> 5) [3, 8] -- => False
```

For an empty list, `any` gives `False`, and `all` gives `True`.

`find`, from `Data.List`, returns the first element that fits, in a `Maybe`:

```idris
import Data.List
```

```idris
find (> 5) [3, 8, 9] -- => Just 8
find (> 10) [3, 8, 9] -- => Nothing
```

`mapMaybe` transforms and selects at once.
Its function returns a `Maybe`, and each `Nothing` is left out:

```idris
halves : List Integer -> List Integer
halves numbers = mapMaybe (\n => if mod n 2 == 0 then Just (div n 2) else Nothing) numbers
```

```idris
halves [1, 2, 3, 4] -- => [1, 2]
```
