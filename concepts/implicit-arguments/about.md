# About

An *implicit argument* is an argument that you do not have to write, because Idris can work it out.
You have used them since your first [generic function][concept-generics].

## What a type variable really is

```idris
pair : a -> a -> (a, a)
pair x y = (x, y)
```

`a` is not defined anywhere, so Idris adds it as an extra argument.
Written out in full, the type is this:

```idris
pair' : {a : Type} -> a -> a -> (a, a)
pair' x y = (x, y)
```

Read `{a : Type} ->` as "for some type `a`, which Idris finds for itself".
In `pair 1 2`, the arguments are integers, so `a` must be `Integer`.

Lower-case names that Idris adds are called *unbound implicits*.
Only names that start with a lower-case letter are treated like this, which is why a misspelled type such as `integer` gives no "undefined name" error.

At the REPL, `:ti` shows a type with its implicit arguments:

```text
Main> :ti pair
Main.pair : {0 a : Type} -> a -> a -> (a, a)
```

## Passing an implicit argument

If Idris cannot work out an implicit argument, or you want to choose it, pass it by name in braces:

```idris
pair {a = Double} 1 2 -- => (1.0, 2.0)
the (List Nat) [] -- => []
Nil {a = Nat} -- => []
```

`parseInteger {a = Integer} "12"` is a typical use, since nothing else says which type of number is wanted.

The opposite is `_`, in place of an ordinary argument.
It asks Idris to work it out:

```idris
the _ 'x' -- => 'x'
```

## Using an implicit argument

An implicit argument has a value like any other, and can be used in the definition.
For that, it has to be written in the signature:

```idris
import Data.Vect

size : {n : Nat} -> Vect n a -> Nat
size _ = n
```

```idris
size ['a', 'b', 'c'] -- => 3
```

`Vect n a` is a list whose length `n` is part of its type, from the [Vectors concept][concept-vectors].

Without the `{n : Nat} ->`, this does not work:

```idris
size' : Vect n a -> Nat
size' _ = n -- Error: n is not accessible in this context.
```

An argument that Idris adds by itself exists only while the program is compiled.
This is the meaning of the `0` in `{0 a : Type}`, and the [Quantities concept][concept-quantities] explains it.

To give a name to an implicit argument in a clause, or to match on it, write it in braces on the left:

```idris
describe : {n : Nat} -> Vect n a -> String
describe {n = 0} _ = "empty"
describe {n = S k} _ = "one, and \{show k} more"
```

`S k` matches every number above `0`, and `k` is the number before it, as in the [Natural Numbers concept][concept-natural-numbers].

## Names for ordinary arguments

An ordinary, *explicit* argument can have a name in the type too, in parentheses:

```idris
boxVolume : (width : Integer) -> (height : Integer) -> (depth : Integer) -> Integer
boxVolume width height depth = width * height * depth
```

Such a name documents the type.
It also lets the caller pass arguments by name, in braces and in any order:

```idris
boxVolume 2 3 4 -- => 24
boxVolume {depth = 4, width = 2, height = 3} -- => 24
boxVolume {depth = 4} 2 3 -- => 24
```

In the last line, the arguments without names fill the remaining places in order.

Several arguments of the same type can share their parentheses, as in `(width, height, depth : Integer) -> Integer`.

Names in types have another use.
A later part of the type can mention them, which is what the [Vectors][concept-vectors] and [Type-Level Functions][concept-type-level-functions] concepts are about.

## Default arguments

An implicit argument can have a [default value][ref-docs-default], which is used when the caller does not give one:

```idris
greet : {default "Hello" greeting : String} -> String -> String
greet name = "\{greeting}, \{name}!"
```

```idris
greet "Ada" -- => "Hello, Ada!"
greet {greeting = "Welcome"} "Ada" -- => "Welcome, Ada!"
```

The default can be any expression, and there can be several such arguments.

A default argument is not passed on by itself.
If `greet` is called from another function that has an argument `greeting` too, it uses `"Hello"`, unless the call says `greet {greeting = greeting}`.

This gives Idris what optional parameters are in Python, but it is used less often.
Often a second function, or a [record][concept-records] with the settings, is clearer.

## Finding a value by its type

With `auto` in place of `default`, Idris searches for a value of the right type:

```text
head : (xs : List a) -> {auto 0 ok : NonEmpty xs} -> a
```

This is how functions ask for a proof, as the [Proof Arguments concept][concept-proof-arguments] shows, and how [interfaces][concept-interfaces] work behind the scenes.

[concept-generics]: https://exercism.org/tracks/idris/concepts/generics
[concept-interfaces]: https://exercism.org/tracks/idris/concepts/interfaces
[concept-natural-numbers]: https://exercism.org/tracks/idris/concepts/natural-numbers
[concept-proof-arguments]: https://exercism.org/tracks/idris/concepts/proof-arguments
[concept-quantities]: https://exercism.org/tracks/idris/concepts/quantities
[concept-records]: https://exercism.org/tracks/idris/concepts/records
[concept-type-level-functions]: https://exercism.org/tracks/idris/concepts/type-level-functions
[concept-vectors]: https://exercism.org/tracks/idris/concepts/vectors
[ref-docs-default]: https://idris2.readthedocs.io/en/latest/tutorial/miscellany.html#default-implicit-arguments
