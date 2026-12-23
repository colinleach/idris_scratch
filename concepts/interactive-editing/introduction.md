# Introduction

Idris can help to write a function, not only check it.
You give the type, and leave the rest open with a hole:

```idris
label : (name : String) -> (count : Nat) -> String
label name count = name ++ ": " ++ ?rest
```

At the REPL, `:t` shows what the hole needs, below the line, and what there is to build it from, above:

```text
Main> :t rest
   count : Nat
   name : String
------------------------------
rest : String
```

## Type, define, refine

A good way to work is to repeat three steps:

1. **Type**: write the type of the function.
2. **Define**: write a first clause, with a hole on the right.
3. **Refine**: split the clause into cases, and fill the holes.

Editors with a plugin for Idris can do much of this for you:

- *add a clause* writes a first clause for a type;
- *split a case* replaces a variable by all its possible patterns;
- *proof search* tries to fill a hole;
- *generate a definition* tries to write the whole function.

Idris looks for anything that has the right type, so always read the result.
