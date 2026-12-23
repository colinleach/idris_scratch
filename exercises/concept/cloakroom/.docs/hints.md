# Hints

## General

- The Idris documentation has a chapter about [multiplicities][ref-docs-multiplicities], which is another word for quantities.
- The [Quantities concept][concept-quantities] shows what counts as using a value.
- An error about "0 uses" means that you have lost a ticket, and one about a "non-linear context" that you may have used it more than once.

## 1. Collect a coat

- Matching on a ticket uses it.
- After that, the number of the hook is an ordinary number.

## 2. Move a coat

- Take the ticket apart, and make a new one.

## 3. Swap two tickets

- A pattern gives you both tickets, and each of them has to be in the result once.

## 4. Hand in two coats

- The last argument is a function, as in the [Higher-Order Functions concept][concept-higher-order-functions].
- Make the couple in the call, so that it is used only there.

## 5. Get through a rainy evening

- Use your function from task 4, with a function that moves both coats.
- That function can have a name and a type of its own, and its argument has to be linear.
- Moving a coat uses the old ticket, and gives a new one.

## 6. Put up a notice

- An argument that is not used can be written as `_`.

[concept-higher-order-functions]: https://exercism.org/tracks/idris/concepts/higher-order-functions
[concept-quantities]: https://exercism.org/tracks/idris/concepts/quantities
[ref-docs-multiplicities]: https://idris2.readthedocs.io/en/latest/tutorial/multiplicities.html
