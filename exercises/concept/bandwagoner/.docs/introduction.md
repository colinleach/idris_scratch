# Introduction

## Records

A *record* groups several values under one name, and gives each of them a name as well:

```idris
record Book where
  constructor MkBook
  title : String
  author : String
  pages : Nat
```

This defines a new type, `Book`, with three *fields*.
`constructor` gives a name to the function that makes a value.
It takes the fields in order:

```idris
dune : Book
dune = MkBook "Dune" "Frank Herbert" 412
```

### Reading a field

A dot and the field's name give its value:

```idris
dune.title -- => "Dune"
dune.pages + 1 -- => 413
```

A record can also be matched, like any other data type:

```idris
summary : Book -> String
summary (MkBook title author _) = "\{title}, by \{author}"
```

```idris
summary dune -- => "Dune, by Frank Herbert"
```

### Updating

A record never changes.
An *update* makes a copy in which some fields are different:

```idris
{ pages := 500 } dune -- => MkBook "Dune" "Frank Herbert" 500
dune.pages -- => 412
```

The updates come first, in braces, with `:=`, and the record second.
Several updates are separated by commas.

The new value can be calculated from the old one:

```idris
{ pages := dune.pages + 10 } dune -- => MkBook "Dune" "Frank Herbert" 422
```

### Records in records

A field can be a record itself, and dots can follow each other:

```idris
record Shelf where
  constructor MkShelf
  room : String
  best : Book

shelf : Shelf
shelf = MkShelf "study" dune
```

```idris
shelf.best.title -- => "Dune"
```

### Comparing

`==` does not work on a new type.
Compare the fields that matter:

```idris
sameBook : Book -> Book -> Bool
sameBook a b = a.title == b.title && a.author == b.author
```

```idris
sameBook dune ({ pages := 500 } dune) -- => True
```
