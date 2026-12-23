# About

The type of an argument says *what* it is.
In Idris 2, it can also say *how often* it is used when the program runs.
This is its [*quantity*][ref-docs-multiplicities]:

| Quantity | The argument is used |
| -------- | -------------------- |
| `0` | never: it is *erased* |
| `1` | exactly once: it is *linear* |
| none written | any number of times |

It is written in front of the name, as in `(1 x : a)` or `{0 n : Nat}`.

## Linear arguments

```idris
swap' : (1 pair : (a, b)) -> (b, a)
swap' (x, y) = (y, x)
```

The function promises to use its argument exactly once, and the compiler checks the promise.
Using it twice is an error, and so is not using it:

```idris
duplicate : (1 x : a) -> (a, a)
duplicate x = (x, x) -- Error: Trying to use linear name x in non-linear context.
```

```idris
forget : (1 x : a) -> String
forget x = "gone" -- Error: There are 0 uses of linear name x.
```

"Using" a value means:

- returning it,
- matching on it, after which each part that its constructor marks with `1` has to be used exactly once, or
- passing it to a function whose argument is linear too.

The last point is a common surprise.
An ordinary function makes no promise, so it does not accept a linear value:

```idris
increment : (1 x : Integer) -> Integer
increment x = x + 1 -- Error: Trying to use linear name x in non-linear context.
```

The promise is made by the function, not by the caller.
You can call `swap'` with any pair, and use that pair again.

## Values that must not be lost or copied

Quantities are useful for things that exist once, such as an open file, or a ticket:

```idris
namespace Cloakroom
  export
  data Ticket : Type where
    MkTicket : (number : Nat) -> Ticket

  ||| Hand in a coat, and do something with the ticket.
  export
  handIn : (number : Nat) -> ((1 ticket : Ticket) -> a) -> a
  handIn number visit = visit (MkTicket number)

  ||| Give back the ticket, and get the coat.
  export
  collect : (1 ticket : Ticket) -> String
  collect (MkTicket number) = "coat \{show number}"
```

```idris
handIn 7 collect -- => "coat 7"
```

A `namespace` is like a module inside a file, with the same rules about what others can see.
The constructor is [private][concept-modules], so the only way to a ticket is `handIn`.
It passes the ticket to a function that must use it exactly once.
So nobody can go home without the coat, or collect it twice:

```idris
noCoat : String
noCoat = handIn 7 (\ticket => "bye") -- Error: There are 0 uses of linear name ticket.
```

```idris
twoCoats : (String, String)
twoCoats = handIn 7 (\ticket => (collect ticket, collect ticket)) -- Error: Trying to use linear name ticket in non-linear context.
```

The functions of a real library that open and close files can be written in the same way.
This is called a [*resource protocol*][ref-docs-protocols].

To return a linear value together with an ordinary one, use a type of your own, or `LPair`, whose two parts are both linear.

A linear function type is written like the one of `visit`, with the quantity in the argument: `(1 ticket : Ticket) -> a`.

Arrays that can be changed inside a pure function are another use, in the [Arrays concept][concept-arrays].

The module `Data.Linear`, in the package `linear`, has more tools.
The test runner of this track does not use that package.

## Erased arguments

With the quantity `0`, an argument exists for the compiler only.
It can be used in types, but not in a result:

```idris
count : (0 n : Nat) -> Nat
count n = n -- Error: n is not accessible in this context.
```

You have used this quantity all along.
A name that Idris adds by itself, such as `n` or `a` in `Vect n a`, has the quantity `0`.
That is why it has to be written in the signature before it can be used, as in the [Implicit Arguments concept][concept-implicit-arguments]:

```idris
import Data.Vect

size : {n : Nat} -> Vect n a -> Nat
size _ = n
```

Without a quantity, `{n : Nat}` is an argument that is really passed when the program runs.

Erased values cost nothing at run time, so [proofs][concept-proof-arguments] are usually marked with `0`:

```idris
import Data.Nat

subtractSafely : (a, b : Nat) -> {auto 0 ok : LTE b a} -> Nat
subtractSafely a b = minus a b
```

An erased value may be passed on where a `0` is wanted, but nowhere else.
Matching on it is not possible either, except where only one constructor could fit.

## Which one to choose

- No quantity is right for almost everything.
- `0` suits proofs, and other values that matter only to the types.
- `1` suits protocols, where using something twice, or not at all, would be a mistake.

Rust has a related idea, in which a value has one owner, and cannot be used after it has been moved.
There, a value may be dropped without being used; a linear value in Idris may not.

[concept-arrays]: https://exercism.org/tracks/idris/concepts/arrays
[concept-implicit-arguments]: https://exercism.org/tracks/idris/concepts/implicit-arguments
[concept-modules]: https://exercism.org/tracks/idris/concepts/modules
[concept-proof-arguments]: https://exercism.org/tracks/idris/concepts/proof-arguments
[ref-docs-multiplicities]: https://idris2.readthedocs.io/en/latest/tutorial/multiplicities.html
[ref-docs-protocols]: https://idris2.readthedocs.io/en/latest/tutorial/multiplicities.html#resource-protocols
