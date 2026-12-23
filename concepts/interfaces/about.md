# About

`==` works on numbers, strings and many other types, but does something different for each.
An [*interface*][ref-docs-interfaces] is a set of functions that many types can provide, each in its own way.

If you know Java, note one difference: a type does not have to name its interfaces when it is defined.
Haskell calls the same thing a *type class*.

## Defining an interface

```idris
interface Describable a where
  describe : a -> String
  size : a -> Nat
```

`a` stands for the type that provides the functions.
The functions, called *methods*, usually mention `a` in their types.

## Implementing it

An [*implementation*][ref-docs-interfaces] says how one type does it:

```idris
record Dog where
  constructor MkDog
  name : String

data Crowd = MkCrowd Nat

Describable Dog where
  describe dog = "a dog called \{dog.name}"
  size _ = 1

Describable Crowd where
  describe (MkCrowd n) = "a crowd of \{show n}"
  size (MkCrowd n) = n
```

```idris
describe (MkDog "Rex") -- => "a dog called Rex"
describe (MkCrowd 50) -- => "a crowd of 50"
```

Idris chooses the implementation by the type of the argument, when the program is compiled.
You can implement an interface for any type, including those from a library:

```idris
Describable Bool where
  describe b = if b then "yes" else "no"
  size _ = 1
```

Leaving out a method is an error, unless it has a default definition, as shown below.

## Constraints

A generic function knows nothing about its type variables.
A *constraint*, before `=>`, demands an implementation:

```idris
introduce : Describable a => a -> String
introduce x = "This is \{describe x}."
```

```idris
introduce (MkDog "Rex") -- => "This is a dog called Rex."
```

Several constraints go in parentheses, as in `(Describable a, Eq a) =>`.

Now the common error messages make sense.
`Can't find an implementation for Num String` means that something demands `Num`, such as `+`, and that strings do not provide it.

## Default methods

An interface can contain a definition for a method, which is used when an implementation does not give its own:

```idris
interface Animal a where
  name : a -> String
  sound : a -> String
  speak : a -> String
  speak animal = "\{name animal} says \{sound animal}"

data Cat = MkCat

Animal Cat where
  name _ = "The cat"
  sound _ = "meow"
```

```idris
speak MkCat -- => "The cat says meow"
```

## `Show` and `Eq`

Many functions in the library are methods.
With `Show` and `Eq`, your own types gain `show`, `==` and `/=`:

```idris
data Suit = Hearts | Spades

Show Suit where
  show Hearts = "Hearts"
  show Spades = "Spades"

Eq Suit where
  Hearts == Hearts = True
  Spades == Spades = True
  _ == _ = False
```

```idris
show Hearts -- => "Hearts"
Hearts /= Spades -- => True
elem Spades [Hearts, Spades] -- => True
```

`/=` has a default definition, which uses `==`.
`elem` works now as well, because it demands only `Eq`.

| Interface | Methods | For |
| --------- | ------- | --- |
| [`Show`][ref-api-show] | `show` | converting to a string |
| [`Eq`][ref-api-eqord] | `==`, `/=` | testing for equality |
| `Ord` | `compare`, `<`, `max`, ... | ordering, in the [Ordering concept][concept-ordering] |
| `Num` | `+`, `*`, `fromInteger` | arithmetic, in the [Operators concept][concept-operators] |
| `Cast` | `cast` | converting between types |

### `showPrec`

If a constructor has arguments, `show` should add parentheses where they are needed, as in `Just (MkBox 3)`.
Implement `showPrec` for this, with the helpers `showCon` and `showArg`:

```idris
data Box = MkBox Integer

Show Box where
  showPrec d (MkBox n) = showCon d "MkBox" (showArg n)
```

```idris
show (Just (MkBox 3)) -- => "Just (MkBox 3)"
```

## Implementations with constraints

An implementation can demand others.
A list can be described if its elements can:

```idris
Describable a => Describable (List a) where
  describe [] = "nothing"
  describe (x :: xs) = "\{describe x}, then \{describe xs}"
  size xs = sum (map size xs)
```

```idris
describe [MkDog "Rex", MkDog "Fido"] -- => "a dog called Rex, then a dog called Fido, then nothing"
```

`sum`, from the [Folds concept][concept-folds], adds up the numbers in a list.

## Interfaces that build on others

An interface can demand another one:

```idris
interface Show a => Printable a where
  label : a -> String
  label x = "[\{show x}]"
```

A type needs `Show` before it can implement `Printable`.
In the same way, `Ord` demands `Eq`.

## Two implementations for one type

A type can have only one ordinary implementation of an interface, but any number of [*named* ones][ref-docs-named].
A name goes in square brackets, and `@{ }` passes it to a function:

```idris
[loudly] Show Suit where
  show Hearts = "HEARTS!"
  show Spades = "SPADES!"
```

```idris
show Hearts -- => "Hearts"
show @{loudly} Hearts -- => "HEARTS!"
```

## Deriving

Writing `Show` for every type is dull.
[`Deriving.Show`][ref-api-deriving] writes it for you, by running a program at compile time:

```idris
import Deriving.Show

%language ElabReflection

data Move = Forward Integer | Turn

%hint
showMove : Show Move
showMove = %runElab derive
```

```idris
show (Forward 3) -- => "Forward 3"
```

`base` can derive `Show`, `Functor`, `Foldable` and `Traversable`, but not `Eq` or `Ord`.

[concept-folds]: https://exercism.org/tracks/idris/concepts/folds
[concept-operators]: https://exercism.org/tracks/idris/concepts/operators
[concept-ordering]: https://exercism.org/tracks/idris/concepts/ordering
[ref-api-deriving]: https://idris-lang.github.io/Idris2/base/docs/Deriving.Show.html
[ref-api-eqord]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.EqOrd.html
[ref-api-show]: https://idris-lang.github.io/Idris2/prelude/docs/Prelude.Show.html
[ref-docs-interfaces]: https://idris2.readthedocs.io/en/latest/tutorial/interfaces.html
[ref-docs-named]: https://idris2.readthedocs.io/en/latest/tutorial/interfaces.html#named-implementations
