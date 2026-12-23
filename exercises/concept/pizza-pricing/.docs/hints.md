# Hints

## General

- The [Recursive Types concept][concept-recursive-types] shows how the form of a function follows from the form of its type.
- The Idris documentation has a section about [data types][ref-docs-data].
- The pattern for a constructor with an argument needs parentheses.

## 1. Calculate the price of a pizza

- Write one equation for each constructor.
- The price of a pizza with an extra is the price of the extra, and that of the pizza inside.

## 2. Calculate the price of an order

- A recursive function of its own can add up the prices of the pizzas, as in the [Recursion concept][concept-recursion].
- The fee must be added only once, so keep it out of the recursive function.
- The [Lists concept][concept-lists] shows patterns for lists with exactly one or two elements.

## 3. Count the extra toppings

- This has the same form as the first task, with other numbers.
- Extra sauce adds nothing, but there may be toppings under it.

## 4. Leave out the extra sauce

- The result is a pizza, so the extra toppings have to be put back.
- There may be more sauce under an extra that you have dealt with.

[concept-lists]: https://exercism.org/tracks/idris/concepts/lists
[concept-recursion]: https://exercism.org/tracks/idris/concepts/recursion
[concept-recursive-types]: https://exercism.org/tracks/idris/concepts/recursive-types
[ref-docs-data]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#data-types
