# About

A [*module*][ref-docs-modules] is a file of definitions, with a name.
Modules split a program into parts, and decide what each part shows to the others.

## Files and names

The first line of a file names the module:

```text
module Shop.Prices
```

The name must match the path of the file, here `Shop/Prices.idr`.
Each part starts with a capital letter.

A file without this line is the module `Main`.

## Importing

`import` makes the names of another module available.
Imports come after the `module` line and before all definitions:

```idris
import Data.String
import Data.List as L
```

`Prelude` is imported automatically.

With `as`, the module gets another name, which can stand in front of its functions:

```idris
toUpper "tea" -- => "TEA"
L.take 2 [1, 2, 3] -- => [1, 2]
```

A name can always be written in full, as in `Data.List.take`, or with only the last part of the module's name, as in `List.take`.

An import works only in the file that has it.
`import public` passes the names on to every module that imports yours.

## What others can see

Each definition has one of three levels of visibility, which goes before its signature:

| Modifier | Other modules can |
| -------- | ----------------- |
| `private`, or nothing | not use it at all |
| `export` | use the name and the type |
| `public export` | use the name and the type, and see the definition |

### Functions

For most functions, `export` is right.
Others can call the function, but not rely on how it is written.

`public export` matters when the function is used in a *type*, as in the [Type-Level Functions concept][concept-type-level-functions], or in a [proof][concept-equality-proofs].
The type checker then has to look inside:

```idris
namespace Config
  export
  small : Nat
  small = 3

  public export
  large : Nat
  large = 5

largeIsFive : Config.large = 5
largeIsFive = Refl
```

`Config.large = 5` is the claim that the two are equal, and `Refl` its proof.
The same claim about `small` fails, although it is true, since outside its namespace nothing is known about `small` but its type:

```idris
smallIsThree : Config.small = 3
smallIsThree = Refl -- Error: Can't solve constraint between:
```

### Types

For a data type or a record, the difference is important even in everyday code:

- `public export` shows the type and its constructors;
- `export` shows only the type.

A type whose constructors are hidden is an [*abstract type*][wiki-adt].
Other modules can hold and pass on its values, but only your functions can make them or look inside:

```idris
namespace Clicker
  export
  data Counter = MkCounter Nat

  export
  start : Counter
  start = MkCounter 0

  export
  press : Counter -> Counter
  press (MkCounter n) = MkCounter (n + 1)

  export
  value : Counter -> Nat
  value (MkCounter n) = n
```

```idris
value (press (press start)) -- => 2
```

Outside, there is no way to set the counter back, or to make one that starts at 100:

```idris
cheat : Counter
cheat = MkCounter 100 -- Error: Name Main.Clicker.MkCounter is private.
```

You can also change how a counter is stored later, without breaking any code that uses it.

## Namespaces

A `namespace` is like a module inside a file, with the same rules of visibility.
The examples above use it for that reason.

It is most useful for defining several functions with the same name:

```idris
namespace Square
  export
  area : Double -> Double
  area side = side * side

namespace Circle
  export
  area : Double -> Double
  area radius = 3 * radius * radius
```

```idris
Square.area 2 -- => 4.0
Circle.area 2 -- => 12.0
```

If the types differ, Idris chooses the right function by itself.
Here they do not, so the namespace has to be given.

Each record has a namespace of its own for its fields, which is why two records can have fields with the same name.
The constructors of a data type do not, so two types in one namespace cannot share a constructor name.

## Clashing names

If two imported modules define the same name, and the types do not decide, Idris reports an `Ambiguous elaboration`, and lists the candidates.
Either write the name with its module, or hide one of them for the whole file:

```text
%hide Data.List.take
```

## Packages

A *package* is a collection of modules, described by a file that ends in `.ipkg`:

```text
package lasagna
depends = contrib
modules = Lasagna
sourcedir = "src"
```

`depends` lists the packages whose modules can be imported.
`prelude` and `base` are always there.
Every exercise on this track has such a file, and you do not need to change it.

[concept-equality-proofs]: https://exercism.org/tracks/idris/concepts/equality-proofs
[concept-type-level-functions]: https://exercism.org/tracks/idris/concepts/type-level-functions
[ref-docs-modules]: https://idris2.readthedocs.io/en/latest/tutorial/modules.html
[wiki-adt]: https://en.wikipedia.org/wiki/Abstract_data_type
