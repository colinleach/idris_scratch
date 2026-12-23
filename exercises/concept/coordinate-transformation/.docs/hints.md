# Hints

## General

- Wikipedia has an article about [currying][wiki-currying].
- The [Currying concept][concept-currying] shows two ways to write a function that returns a function.
- If a message mentions a type with an arrow where you expected a pair, count the arguments.

## 1. Move a point

- You can return an anonymous function, or simply add one more parameter for the point.
- The [Tuples concept][concept-tuples] shows how a pattern for a pair can take the place of a parameter.

## 2. Scale a point

- This has the same form as the previous task.

## 3. Transform a shape

- One of the functions from the [Higher-Order Functions concept][concept-higher-order-functions] applies a function to every element of a list.
- That function can be called with only its first argument.

## 4. Combine two transformations

- The result of the first transformation is the argument of the second.
- In a call inside another call, the inner function works first.

## 5. Stay on the canvas

- Find the new point first, and give it a name, since you need it more than once.
- Four conditions have to be true for a point to be on the canvas.
  They can go into a function of their own, which takes the point apart.

[concept-currying]: https://exercism.org/tracks/idris/concepts/currying
[concept-higher-order-functions]: https://exercism.org/tracks/idris/concepts/higher-order-functions
[concept-tuples]: https://exercism.org/tracks/idris/concepts/tuples
[wiki-currying]: https://en.wikipedia.org/wiki/Currying
