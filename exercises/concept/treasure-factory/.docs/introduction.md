# Introduction

## Indexed Types

A door can be opened only if it is closed.
In Idris, the *type* of the door can say which state it is in, and the compiler checks that it is the right one.

### The long form of `data`

There is a second way to define a data type, which gives the full type of each constructor:

```idris
data Shape : Type where
  Circle : (radius : Double) -> Shape
  Rectangle : (width : Double) -> (height : Double) -> Shape
```

This means the same as `data Shape = Circle Double | Rectangle Double Double`.

### A type with an index

In the long form, each constructor can make a different type:

```idris
data DoorState = Opened | Closed

data Door : DoorState -> Type where
  MkOpened : Door Opened
  MkClosed : (knocks : Nat) -> Door Closed
```

`DoorState -> Type` says that `Door` is not a type yet, but takes a `DoorState` and gives a type.
`Door Opened` and `Door Closed` are two different types, and each has its own constructor.
The `DoorState` is called an *index*.
A vector is such a type too: its index is the length.

Functions can now ask for a door in the right state, and say which state it is in afterwards:

```idris
openDoor : Door Closed -> Door Opened
openDoor (MkClosed _) = MkOpened

closeDoor : Door Opened -> Door Closed
closeDoor MkOpened = MkClosed 0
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

```idris
describe (closeDoor MkOpened) -- => "closed, 0 knocks"
```
