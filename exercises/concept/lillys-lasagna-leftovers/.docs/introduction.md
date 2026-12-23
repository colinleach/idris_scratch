# Introduction

## Implicit Arguments

### Naming arguments

An argument can have a name in the type, in parentheses:

```idris
boxVolume : (width : Integer) -> (height : Integer) -> (depth : Integer) -> Integer
boxVolume width height depth = width * height * depth
```

The caller can then pass arguments by name, in braces and in any order:

```idris
boxVolume 2 3 4 -- => 24
boxVolume {depth = 4, width = 2, height = 3} -- => 24
```

### Implicit arguments

An *implicit argument* is one that you do not have to write, because Idris can work it out.
It goes in braces in the type:

```idris
pair : {a : Type} -> a -> a -> (a, a)
pair x y = (x, y)
```

In `pair 1 2`, the arguments are integers, so `a` must be `Integer`.
A type variable is just this kind of argument: if you leave out `{a : Type} ->`, Idris adds it for you.

You can still pass it, by name:

```idris
pair 1 2 -- => (1, 2)
pair {a = Double} 1 2 -- => (1.0, 2.0)
```

### Default arguments

An implicit argument can have a default value, which is used when the caller does not give one:

```idris
greet : {default "Hello" greeting : String} -> String -> String
greet name = "\{greeting}, \{name}!"
```

```idris
greet "Ada" -- => "Hello, Ada!"
greet {greeting = "Welcome"} "Ada" -- => "Welcome, Ada!"
```

Inside the function, `greeting` can be used like any other argument, even though it does not appear on the left of the `=`.

When it calls another function with a default argument, its own value is not passed on by itself.
The other function uses its default, unless you write the argument:

```idris
greetBoth : {default "Hello" greeting : String} -> String -> String -> String
greetBoth a b = greet {greeting = greeting} a ++ " " ++ greet {greeting = greeting} b
```

```idris
greetBoth {greeting = "Welcome"} "Ada" "Bo" -- => "Welcome, Ada! Welcome, Bo!"
```

In `{greeting = greeting}`, the first name is the argument of `greet`, and the second is the value in `greetBoth`.

There can be several default arguments:

```idris
price : {default 1 count : Integer} -> {default 0 discount : Integer} -> Integer -> Integer
price amount = count * amount - discount
```

```idris
price 20 -- => 20
price {count = 3} 20 -- => 60
price {discount = 5, count = 3} 20 -- => 55
```
