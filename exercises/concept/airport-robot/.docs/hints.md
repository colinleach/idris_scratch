# Hints

## General

- The Idris documentation has a chapter about [interfaces][ref-docs-interfaces].
- The [Interfaces concept][concept-interfaces] shows how to write an implementation, and how to use one through a constraint.

## 1. Say hello

- The constraint `Greeter a` makes the methods available for any value of type `a`.
- The value for the language is the first argument of each method.

## 2. Speak Italian

- The two holes stand for the two methods without a default definition.
- A method that you leave out gets its default definition, if there is one.

## 3. Speak Portuguese

- This works like the previous task.
- A string can contain any letter, so you can type the `á` as it is.

## 4. Speak polite German

- An implementation can have its own definition of a method that has a default.
- The stub does not contain a line for it, so add one, indented like the others.

## 5. Show a passport

- The [Records concept][concept-records] shows how to get a field.
- The number has to be turned into a string, too.

## 6. Recognize a passport

- `==` already works for numbers.
- You do not need to define `/=`, since it has a default definition.

[concept-interfaces]: https://exercism.org/tracks/idris/concepts/interfaces
[concept-records]: https://exercism.org/tracks/idris/concepts/records
[ref-docs-interfaces]: https://idris2.readthedocs.io/en/latest/tutorial/interfaces.html
