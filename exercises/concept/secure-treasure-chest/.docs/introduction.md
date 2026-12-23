# Introduction

## Modules

A *module* is a file of definitions, with a name.
Modules split a program into parts, and decide what each part shows to the others.

### Importing

`import` makes the names of another module available:

```idris
import Data.String
import Data.List as L
```

With `as`, the module gets another name, which can stand in front of its functions:

```idris
L.take 2 [1, 2, 3] -- => [1, 2]
```

### What others can see

Each definition has one of three levels of visibility, which goes before its signature:

| Modifier | Other modules can |
| -------- | ----------------- |
| `private`, or nothing | not use it at all |
| `export` | use the name and the type |
| `public export` | use the name and the type, and see the definition |

For most functions, `export` is right.
`public export` is for a definition that is part of what you promise to others, such as a limit that they can rely on.

For a type, the choice matters more:

- `public export` shows the type and its constructors;
- `export` shows only the type.

A type whose constructors are hidden is an *abstract type*.
Other modules can hold and pass on its values, but only your functions can make them or look inside.

This example puts one into a `namespace`, which is like a module inside a file, with the same rules:

```idris
namespace Counter
  export
  data Counter = MkCounter Nat

  export
  start : Counter
  start = MkCounter 0

  export
  press : Counter -> Counter
  press (MkCounter n) = MkCounter (n + 1)

  export
  value : Counter -> Nat
  value (MkCounter n) = n
```

```idris
value (press (press start)) -- => 2
```

Outside, there is no way to make a counter that starts at 100:

```idris
cheat : Counter
cheat = MkCounter 100 -- Error: Name Main.Counter.MkCounter is private.
```
