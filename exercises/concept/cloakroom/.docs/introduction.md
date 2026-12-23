# Introduction

## Quantities

The type of an argument says *what* it is.
In Idris 2, it can also say *how often* it is used when the program runs.
This is its *quantity*, written in front of the name:

- `(1 x : a)`: exactly once, which is called *linear*;
- `(0 x : a)`: never, which is called *erased*;
- `(x : a)`: any number of times.

### Linear arguments

```idris
swap' : (1 pair : (a, b)) -> (b, a)
swap' (x, y) = (y, x)
```

The function promises to use its argument exactly once, and the compiler checks the promise:

```idris
duplicate : (1 x : a) -> (a, a)
duplicate x = (x, x) -- Error: Trying to use linear name x in non-linear context.
```

```idris
forget : (1 x : a) -> String
forget x = "gone" -- Error: There are 0 uses of linear name x.
```

"Using" a value means returning it, matching on it, or passing it to a function whose argument is linear too.
After matching, the compiler no longer counts how often the parts are used, unless the constructor asks for it, as you will see below.
So in `swap'`, nothing checks that `x` and `y` are both used.
Most functions make no promise about their arguments, and do not accept a linear value.

### Values that must not be lost or copied

```idris
data Ticket : Type where
  MkTicket : (number : Nat) -> Ticket

collect : (1 ticket : Ticket) -> String
collect (MkTicket number) = "coat \{show number}"

handIn : (number : Nat) -> ((1 ticket : Ticket) -> a) -> a
handIn number visit = visit (MkTicket number)
```

```idris
handIn 7 collect -- => "coat 7"
```

`Ticket` is a data type in its long form, with the full type of its constructor.
Written like this, `number` may be used any number of times after matching on a linear ticket.

A constructor can also mark a part with `1`.
Then that part has to be used exactly once after matching:

```idris
data Pocket : Type where
  MkPocket : (1 ticket : Ticket) -> Pocket

empty : (1 pocket : Pocket) -> String
empty (MkPocket ticket) = collect ticket
```

```idris
tear : (1 pocket : Pocket) -> String
tear (MkPocket ticket) = "a hole" -- Error: There are 0 uses of linear name ticket.
```

`handIn` takes a function that must use its ticket exactly once.
So nobody can lose a ticket, or use it twice:

```idris
noCoat : String
noCoat = handIn 7 (\ticket => "bye") -- Error: There are 0 uses of linear name ticket.
```

### Erased arguments

An argument with the quantity `0` exists for the compiler only.
It can be used in types, but not in a result:

```idris
count : (0 n : Nat) -> Nat
count n = n -- Error: n is not accessible in this context.
```

The type variables that Idris adds by itself have this quantity.
