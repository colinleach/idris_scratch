# About

A door can be opened only if it is closed.
Usually a program checks this while it runs.
In Idris, the *type* of the door can say which state it is in, and the compiler does the checking.

## The long form of `data`

There is a second way to define a data type, which gives the full type of each constructor:

```idris
data Shape : Type where
  Circle : (radius : Double) -> Shape
  Rectangle : (width : Double) -> (height : Double) -> Shape
```

This means the same as `data Shape = Circle Double | Rectangle Double Double`.
It is needed as soon as the constructors do not all make the same type.

## A type with an index

```idris
data DoorState = Opened | Closed

data Door : DoorState -> Type where
  MkOpened : Door Opened
  MkClosed : (knocks : Nat) -> Door Closed
```

`Door` is not a type yet, but takes a `DoorState` and gives one.
`Door Opened` and `Door Closed` are two different types, and each has its own constructor.
The `DoorState` is called an *index*.

Functions can now ask for a door in the right state, and say which state it is in afterwards:

```idris
openDoor : Door Closed -> Door Opened
openDoor (MkClosed _) = MkOpened

closeDoor : Door Opened -> Door Closed
closeDoor MkOpened = MkClosed 0

knock : Door Closed -> Door Closed
knock (MkClosed knocks) = MkClosed (S knocks)
```

```idris
knock (knock (closeDoor MkOpened)) -- => MkClosed 2
```

`openDoor` has one clause, and is complete.
Idris knows that a `Door Closed` cannot be `MkOpened`.

Opening an open door is an error when the program is compiled:

```idris
wrong : Door Opened
wrong = openDoor MkOpened -- Error: Mismatch between: Opened and Closed.
```

A type variable stands for either state:

```idris
describe : Door state -> String
describe MkOpened = "open"
describe (MkClosed knocks) = "closed, \{show knocks} knocks"
```

"Make wrong states impossible to write down" is a good rule for designing types.

## You know this already

[Vectors][concept-vectors] are defined like this, and so is `Fin`, from the [Fin concept][concept-fin]:

```text
data Vect : Nat -> Type -> Type where
  Nil  : Vect 0 a
  (::) : a -> Vect n a -> Vect (S n) a
```

Here the index is a number.

The element type, on the other hand, is the same `a` in the result of every constructor.
Such an argument, which the constructors pass along without fixing it, is called a *parameter*.

## An index that holds information

An index can be more than a label.
This parcel has its weight in its type:

```idris
data Parcel : (weight : Nat) -> Type where
  Item : String -> (weight : Nat) -> Parcel weight
  Together : Parcel v -> Parcel w -> Parcel (v + w)

tea : Parcel 2
tea = Item "tea" 2

box : Parcel 7
box = Together tea (Item "books" 5)
```

If `box` had the type `Parcel 8`, it would not compile.

## Well-typed expressions

A classic example is a small language, in which only sensible expressions can be written.
The index is the type of the result:

```idris
data Expr : Type -> Type where
  Number : Integer -> Expr Integer
  Truth : Bool -> Expr Bool
  Add : Expr Integer -> Expr Integer -> Expr Integer
  Less : Expr Integer -> Expr Integer -> Expr Bool
  If : Expr Bool -> Expr a -> Expr a -> Expr a

eval : Expr a -> a
eval (Number n) = n
eval (Truth b) = b
eval (Add x y) = eval x + eval y
eval (Less x y) = eval x < eval y
eval (If condition x y) = if eval condition then eval x else eval y
```

```idris
eval (If (Less (Number 1) (Number 2)) (Number 10) (Number 20)) -- => 10
```

`eval` returns an `Integer` for some expressions and a `Bool` for others, and needs no checks and no `Maybe`.
Adding a number to a truth value is impossible:

```idris
nonsense : Expr Integer
nonsense = Add (Number 1) (Truth True) -- Error: Mismatch between: Bool and Integer.
```

The documentation has a [longer version][ref-docs-interp], with variables and functions.

## When the index is not known in advance

If the state depends on input, the program has to look before it can call `openDoor`.
Match on the value: in the clause for `MkClosed`, Idris knows that the state is `Closed`.

```idris
makeOpened : Door state -> Door Opened
makeOpened MkOpened = MkOpened
makeOpened (MkClosed knocks) = openDoor (MkClosed knocks)
```

To return a door in a state that is not known in advance, use a [dependent pair][concept-dependent-pairs].

[concept-dependent-pairs]: https://exercism.org/tracks/idris/concepts/dependent-pairs
[concept-fin]: https://exercism.org/tracks/idris/concepts/fin
[concept-vectors]: https://exercism.org/tracks/idris/concepts/vectors
[ref-docs-interp]: https://idris2.readthedocs.io/en/latest/tutorial/interp.html
