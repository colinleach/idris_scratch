# Introduction

## Type-Level Functions

In Idris, types are values.
They have a type of their own, which is called `Type`, and functions can return them.

### Type synonyms

The simplest case is a new name for a type:

```idris
Position : Type
Position = (Integer, Integer)

move : Position -> Position
move (x, y) = (x + 1, y)
```

Start such names with a capital letter.
In a type, a lower-case name is taken for a new type variable.

### Types that are worked out

A function can choose a type by looking at its argument:

```idris
public export
data Question = Name | Age | Newsletter

public export
Answer : Question -> Type
Answer Name = String
Answer Age = Nat
Answer Newsletter = Bool
```

This makes it possible to write a function whose *result type* depends on the *value* of its argument:

```idris
export
example : (question : Question) -> Answer question
example Name = "Ada"
example Age = 36
example Newsletter = False
```

```idris
example Name -- => "Ada"
example Age -- => 36
```

The argument needs a name, `question`, so that the rest of the type can mention it.
In each clause, Idris works out which type is expected.

The type of a later argument can depend on an earlier one in the same way:

```idris
isComplete : (question : Question) -> Answer question -> Bool
isComplete Name name = name /= ""
isComplete Age years = years > 0
isComplete Newsletter _ = True
```

```idris
isComplete Age 0 -- => False
```

Matching on the question tells Idris the type of the second argument.
Before that, nothing can be done with it:

```idris
printed : (question : Question) -> Answer question -> String
printed question answer = show answer -- Error: Can't find an implementation for Show (Answer question).
```

### `public export`

Another module that uses `example` has to work out `Answer Age`, so it must see the definition of `Answer`, and the constructor `Age`.
Functions that return types, and the types that they match on, therefore need `public export`.
For `example` itself, `export` is enough.
