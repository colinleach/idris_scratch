# About

Idris can help to write a function, not only check it.
You give the type, and leave the rest open.
Then Idris tells you what is missing, and writes some of it for you.

You can do this in an editor, or with commands at the REPL.

## Holes

A name with a question mark is a [*hole*][ref-docs-holes], a part that is not written yet:

```idris
label : (name : String) -> (count : Nat) -> String
label name count = name ++ ": " ++ ?rest
```

The file compiles.
At the REPL, `:t` shows what the hole needs, below the line, and what there is to build it from, above:

```text
Main> :t rest
   name : String
   count : Nat
------------------------------
rest : String
```

`show count` would fit.

`:m` lists all the holes that remain.

Holes help most where the types are complicated.
Put one in place of the part you are unsure about, and see what Idris expects there.

If a program reaches a hole while it runs, it stops with an error.
So all the holes must be gone before you submit a solution.

## Type, define, refine

The book *Type-Driven Development with Idris* recommends three steps, which are repeated:

1. **Type**: write the type of the function.
2. **Define**: write a first clause, with a hole on the right.
3. **Refine**: split the clause into cases, and fill the holes.

Here they are for a function that finds the first element of a list.
Start with the type:

```text
first : List a -> Maybe a
```

*Add a clause* gives a definition with a hole:

```text
first xs = ?first_rhs
```

*Split a case*, on `xs`, gives one clause for each constructor of its type:

```text
first [] = ?first_rhs_0
first (x :: xs) = ?first_rhs_1
```

Now each hole is easy to fill:

```idris
first : List a -> Maybe a
first [] = Nothing
first (x :: xs) = Just x
```

Idris can even fill some holes by itself, with a *proof search*, which looks for any expression that has the right type.

## Generating a definition

When the type leaves little choice, Idris can write the whole function.
From this type alone, for two [vectors][concept-vectors], which are lists with their length in the type:

```text
append : Vect n a -> Vect m a -> Vect (n + m) a
```

it generates this:

```text
append [] ys = ys
append (x :: xs) ys = x :: append xs ys
```

Always read the result.
Idris only looks for something with the right type.
For `first` it could just as well choose `Nothing` in both clauses.
It may even write a function that calls itself with a longer list each time, and never finishes.
The more a type says, the better the result: with the lengths in the type, no element can get lost.

## In an editor

There are [plugins][ref-docs-editing] for Vim, Neovim, Emacs and VS Code, among others.
Each has its own keys for these actions:

| Action | What it does |
| ------ | ------------ |
| Show type | shows the type of a name, or of a hole with its context |
| Add clause | writes a first clause for a type |
| Case split | replaces a variable by all its possible patterns |
| Proof search | tries to fill a hole |
| Generate definition | tries to write all the clauses for a type |
| Make lemma | turns a hole into a new function, with its type |
| Make case | adds a `case` in place of a hole |
| Make with | adds a `with`, from the [Views concept][concept-views] |

## At the REPL

The plugins use commands that you can also type yourself.
They print their result, and leave your file as it is.
The numbers in this table are for a file with these lines:

```text
1 | module First
2 |
3 | first : List a -> Maybe a
4 | first xs = ?first_rhs
```

| Command | Action |
| ------- | ------ |
| `:t name` | show type |
| `:ac 3 first` | add a clause for `first`, whose type is on line 3 |
| `:cs 4 7 xs` | split on `xs`, which is on line 4, column 7 |
| `:ps 4 first_rhs` | search for the hole `first_rhs` on line 4 |
| `:gd 3 first` | generate a definition for `first` |
| `:ml 4 first_rhs` | make a lemma |

`:ac` and `:gd` need a type that has no definition yet, so try them without line 4.
After a search, `:psnext` and `:gdnext` show other solutions.

Other useful commands are `:r`, which loads the file again after you have changed it, `:doc name` for the documentation of a name, and `:total name`, from the [Totality concept][concept-totality].

[concept-totality]: https://exercism.org/tracks/idris/concepts/totality
[concept-vectors]: https://exercism.org/tracks/idris/concepts/vectors
[concept-views]: https://exercism.org/tracks/idris/concepts/views
[ref-docs-editing]: https://idris2.readthedocs.io/en/latest/tutorial/interactive.html
[ref-docs-holes]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#holes
