# Introduction

## Interfaces

`==` works on numbers, strings and many other types, but does something different for each.
An *interface* is a set of functions that many types can provide, each in its own way.

### Defining and implementing

```idris
interface Describable a where
  describe : a -> String
  size : a -> Nat
```

`a` stands for the type that provides the functions, which are called *methods*.

An *implementation* says how one type does it:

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

Idris chooses the implementation by the type of the argument.

### Constraints

A generic function knows nothing about its type variables.
A *constraint*, before `=>`, demands an implementation, and makes its methods available:

```idris
introduce : Describable a => a -> String
introduce x = "This is \{describe x}."
```

```idris
introduce (MkDog "Rex") -- => "This is a dog called Rex."
```

### Default methods

An interface can contain a definition for a method, which is used when an implementation does not give its own:

```idris
interface Animal a where
  sound : a -> String
  speakTwice : a -> String
  speakTwice animal = "\{sound animal}, \{sound animal}!"

data Cat = MkCat

Animal Cat where
  sound _ = "meow"
```

```idris
speakTwice MkCat -- => "meow, meow!"
```

### `Show` and `Eq`

`show` and `==` are methods of the interfaces `Show` and `Eq`.
Implement these for your own types:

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
Hearts == Spades -- => False
```

`/=` has a default definition, so it works now as well.
