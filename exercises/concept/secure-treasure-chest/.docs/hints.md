# Hints

## General

- The Idris documentation has a chapter about [modules][ref-docs-modules].
- The [Modules concept][concept-modules] has a table of the modifiers.
- A modifier stands on a line of its own, before the type signature or the `data`.

## 1. Decide what others can see

- For a type, one modifier shows the constructors, and another shows only the type.
- For a function or a constant, one modifier shows the definition, and another shows only the name and the type.
- A definition without a modifier is private.

## 2. Create a chest

- One of the definitions in the stub already checks the password.

## 3. Get the treasure

- In your own module, you can use the constructor in a pattern, as in the [Generics concept][concept-generics].

## 4. Replace the treasure

- The old treasure is not needed, so the pattern can ignore it.

## 5. Change the password

- Two things can go wrong, and you already have a function that checks each of them.
- The [Maybe concept][concept-maybe] shows how to match on a result that may be missing.

[concept-generics]: https://exercism.org/tracks/idris/concepts/generics
[concept-maybe]: https://exercism.org/tracks/idris/concepts/maybe
[concept-modules]: https://exercism.org/tracks/idris/concepts/modules
[ref-docs-modules]: https://idris2.readthedocs.io/en/latest/tutorial/modules.html
