# About

A [data type][concept-data-types] can refer to itself.
You know one type like this already: a list is `[]`, or an element in front of another list.
`Nat` is defined in this way too, as the [Natural Numbers concept][concept-natural-numbers] shows.

## A type of your own

This type describes a train:

```idris
data Train
  = Engine
  | Wagon String Train
```

A train is an engine, or a wagon with some cargo behind another train.
So a train can have any number of wagons:

```idris
freight : Train
freight = Wagon "coal" (Wagon "timber" (Wagon "coal" Engine))
```

At least one constructor must not contain the type itself, or it would be impossible ever to finish a value.

## Functions follow the type

A function on a recursive type is usually [recursive][concept-recursion] in the same places as the type:

```idris
wagons : Train -> Nat
wagons Engine = 0
wagons (Wagon _ rest) = 1 + wagons rest

carries : String -> Train -> Bool
carries _ Engine = False
carries wanted (Wagon cargo rest) = cargo == wanted || carries wanted rest
```

```idris
wagons freight -- => 3
carries "timber" freight -- => True
```

Write one clause for each constructor, and one recursive call for each place where the type contains itself.
Then you only have to decide how to combine the results.

Functions that return the type work in the same way:

```idris
replace : String -> String -> Train -> Train
replace _ _ Engine = Engine
replace old new (Wagon cargo rest) =
  Wagon (if cargo == old then new else cargo) (replace old new rest)
```

```idris
replace "coal" "sand" freight -- => Wagon "sand" (Wagon "timber" (Wagon "sand" Engine))
```

## Trees

If a constructor contains the type twice, the values are [*trees*][wiki-tree]:

```idris
data Tree
  = Leaf
  | Node Tree Integer Tree
```

A `Node` holds a number, and has a tree on each side.
Functions make two recursive calls, one for each side:

```idris
size : Tree -> Nat
size Leaf = 0
size (Node left _ right) = size left + 1 + size right

depth : Tree -> Nat
depth Leaf = 0
depth (Node left _ right) = 1 + max (depth left) (depth right)

toSortedList : Tree -> List Integer
toSortedList Leaf = []
toSortedList (Node left n right) = toSortedList left ++ [n] ++ toSortedList right
```

In a [*search tree*][wiki-search-tree], smaller numbers are on the left of each node, and larger ones on the right.
Adding a number means looking for its place:

```idris
insert : Integer -> Tree -> Tree
insert new Leaf = Node Leaf new Leaf
insert new tree@(Node left n right) =
  if new < n then Node (insert new left) n right
  else if new > n then Node left n (insert new right)
  else tree

fromList : List Integer -> Tree
fromList [] = Leaf
fromList (n :: ns) = insert n (fromList ns)
```

```idris
toSortedList (fromList [5, 2, 8, 1]) -- => [1, 2, 5, 8]
depth (fromList [5, 2, 8, 1]) -- => 4
```

`tree@(...)` gives a name to the whole value, as well as to its parts.
Nothing is changed in place: `insert` returns a new tree, which shares most of its parts with the old one.

## Expressions

Recursive types can also describe formulas and programs:

```idris
data Expr
  = Number Integer
  | Add Expr Expr
  | Multiply Expr Expr

evaluate : Expr -> Integer
evaluate (Number n) = n
evaluate (Add a b) = evaluate a + evaluate b
evaluate (Multiply a b) = evaluate a * evaluate b

display : Expr -> String
display (Number n) = show n
display (Add a b) = "(\{display a} + \{display b})"
display (Multiply a b) = "\{display a} * \{display b}"
```

```idris
evaluate (Multiply (Number 2) (Add (Number 3) (Number 4))) -- => 14
display (Multiply (Number 2) (Add (Number 3) (Number 4))) -- => "2 * (3 + 4)"
```

This is how compilers, including that of Idris, represent the programs they work on.

## Types that refer to each other

A type can use only what is defined above it, like a function.
If two types need each other, put them in a [`mutual` block][ref-docs-mutual]:

```idris
mutual
  data Folder = MkFolder String (List Entry)
  data Entry = File String | Sub Folder
```

## Finishing

A value of these types is always finite, and each recursive call works on a part of it, so such functions are [total][concept-totality].

There is one limit.
Under `%default total`, a constructor cannot contain a *function* that takes the type itself as its argument.
Idris reports that the type is `not strictly positive`, because such a type could be used to write a function that never finishes.

[concept-data-types]: https://exercism.org/tracks/idris/concepts/data-types
[concept-natural-numbers]: https://exercism.org/tracks/idris/concepts/natural-numbers
[concept-recursion]: https://exercism.org/tracks/idris/concepts/recursion
[concept-totality]: https://exercism.org/tracks/idris/concepts/totality
[ref-docs-mutual]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#note-declaration-order-and-mutual-blocks
[wiki-search-tree]: https://en.wikipedia.org/wiki/Binary_search_tree
[wiki-tree]: https://en.wikipedia.org/wiki/Tree_(abstract_data_type)
