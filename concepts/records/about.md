# About

A *record* groups several values under one name, and gives each of them a name as well.

## Defining a record

```idris
record Book where
  constructor MkBook
  title : String
  author : String
  pages : Nat
```

[`record`][ref-docs-records] defines a new type, `Book`.
Its parts, called *fields*, each have a name and a type.
`constructor` gives a name to the function that makes a value.
Starting that name with `Mk`, for "make", is a common convention.

The constructor takes the fields in order:

```idris
dune : Book
dune = MkBook "Dune" "Frank Herbert" 412
```

The arguments can also be given by name, in any order, which is easier to read when there are many:

```idris
emma : Book
emma = MkBook { author = "Jane Austen", title = "Emma", pages = 474 }
```

If you leave out the `constructor` line, the record still has a constructor, but you cannot use it by name, so always write the line.

## Reading a field

A dot and the field's name give its value:

```idris
dune.title -- => "Dune"
dune.pages + 1 -- => 413
```

There is no space before the dot.

Each field is also a function, called a *projection*:

```idris
title dune -- => "Dune"
```

Two records in one file can have fields of the same name.
Idris decides by the type of the value.

A record can be matched like any other [data type][concept-data-types]:

```idris
summary : Book -> String
summary (MkBook title author _) = "\{title}, by \{author}"
```

```idris
summary dune -- => "Dune, by Frank Herbert"
```

## Updating

A record never changes.
An *update* makes a copy in which some fields are different:

```idris
{ pages := 500 } dune -- => MkBook "Dune" "Frank Herbert" 500
dune.pages -- => 412
```

The updates come first, in braces, and the record second.
Note the `:=`.
Several updates are separated by commas:

```idris
retitled : Book
retitled = { title := "Dune (illustrated)", pages := 600 } dune
```

To work out the new value from the old one, use `$=` with a function:

```idris
addPreface : Book -> Book
addPreface book = { pages $= addTen } book
  where
    addTen : Nat -> Nat
    addTen n = n + 10
```

```idris
(addPreface dune).pages -- => 422
```

With the [operator sections][concept-higher-order-functions] that are often used here, this is only `{ pages $= (+ 10) } book`.

## Records in records

A field can be a record itself:

```idris
record Shelf where
  constructor MkShelf
  room : String
  best : Book

shelf : Shelf
shelf = MkShelf "study" dune
```

Dots can follow each other, for reading and for updating:

```idris
shelf.best.title -- => "Dune"
{ best.pages := 1 } shelf -- => MkShelf "study" (MkBook "Dune" "Frank Herbert" 1)
```

## Comparing and showing

As for other types of your own, `==` and `show` do not work until you implement them:

```idris
sameBook : Book -> Book -> Bool
sameBook a b = a == b -- Error: Can't find an implementation for Eq Book.
```

Compare the fields that matter, or see the [Interfaces concept][concept-interfaces]:

```idris
sameBook : Book -> Book -> Bool
sameBook a b = a.title == b.title && a.author == b.author
```

## Records or tuples?

Both group a fixed number of values.
A [tuple][concept-tuples] is quick to write, and good for a result that is taken apart immediately.
A record has names for its parts, so the reader does not need to remember what the second `String` was, and two records with the same fields are still different types.

A record is really a data type with one constructor, plus the projections and updates.
So it can have [parameters][concept-generics], as in `record Box a where`, and even fields whose types depend on earlier fields.

[concept-data-types]: https://exercism.org/tracks/idris/concepts/data-types
[concept-generics]: https://exercism.org/tracks/idris/concepts/generics
[concept-higher-order-functions]: https://exercism.org/tracks/idris/concepts/higher-order-functions
[concept-interfaces]: https://exercism.org/tracks/idris/concepts/interfaces
[concept-tuples]: https://exercism.org/tracks/idris/concepts/tuples
[ref-docs-records]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#records
