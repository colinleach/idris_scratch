# About

A function is [*total*][wiki-total] if it gives an answer for every possible argument.
That takes two things:

1. it is *covering*: for every argument, some equation fits;
2. it is *terminating*: it always finishes.

Idris checks the first for every function, as you know from [pattern matching][concept-pattern-matching].
It checks the second if you ask.

## `total`

Write [`total`][ref-docs-totality] before the signature:

```idris
total
sumTo : Nat -> Nat
sumTo Z = 0
sumTo (S k) = S k + sumTo k
```

Now the program compiles only if Idris can see that `sumTo` always finishes.

This version for `Integer` does not:

```idris
total
countDown : Integer -> List Integer
countDown 0 = [0] -- Error: countDown is not total
countDown n = n :: countDown (n - 1)
```

The rest of the message is `possibly not terminating due to recursive path Main.countDown`.
And it is right: `countDown (-1)` never reaches `0`.

## How Idris decides

No program can tell for *every* function whether it finishes, which is the famous [halting problem][wiki-halting].
So Idris follows a rule, which is roughly this: in every recursive call, some argument must be a *smaller part* of what was matched.

- In `sumTo (S k)`, `k` is a part of `S k`.
- For a list `x :: xs`, `xs` is a part of it.

The number `n - 1` is not a part of `n`.
It is the result of a calculation, and Idris does not work out that it is smaller.

The rule is safe but strict: some functions that always finish are rejected.

```idris
import Data.Nat

total
halvings : Nat -> Nat
halvings 0 = 0 -- Error: halvings is not total
halvings n = 1 + halvings (div n 2)
```

`div n 2` is smaller than `n`, but it is not a part of the pattern.

## Making a function total

### Recurse on the structure

Often a different pattern is enough.
Count with a `Nat` rather than an `Integer`, and use `S k` rather than `minus n 1`.

### Add fuel

Another way is to pass a number that says how many steps are allowed.
It is known as *fuel*: each step burns one, so the function has to stop when none is left.

```idris
import Data.Nat

total
halvingsWith : (fuel : Nat) -> Nat -> Maybe Nat
halvingsWith _ 0 = Just 0
halvingsWith Z _ = Nothing
halvingsWith (S fuel) n =
  case halvingsWith fuel (div n 2) of
    Just steps => Just (1 + steps)
    Nothing => Nothing
```

```idris
halvingsWith 100 20 -- => Just 5
halvingsWith 3 20 -- => Nothing
```

`(fuel : Nat)` gives a name to the parameter in the type.
The name has no effect here, and is there for the reader.

`Nothing` says that the fuel ran out.
If you know how many steps are enough, start with that many:

```idris
total
halvings : Nat -> Maybe Nat
halvings n = halvingsWith n n
```

## The three levels

| Keyword | Covers every case | Always finishes |
| ------- | ----------------- | --------------- |
| `total` | checked | checked |
| `covering` | checked | not checked |
| `partial` | not checked | not checked |

A function with none of these words is treated as `covering`.

[`partial`][ref-docs-covering] is a warning to other programmers, but Idris looks at what a function does, and not at the keyword.
A function that calls one with missing cases has to be `partial` itself.
A `total` function can call only functions that cover every case and always finish.

At the REPL, `:total` tells what Idris thinks of a function:

```idris
:total sumTo -- => Main.sumTo is total
```

To make `total` the rule for a whole file, put this line near the top:

```text
%default total
```

A function that cannot be total then needs `covering` or `partial` in front.
Many Idris programmers start every file this way.

## `assert_total`

`assert_total` tells Idris to trust you.
It takes an expression, and treats it as total:

```idris
total
halvings' : Nat -> Nat
halvings' 0 = 0
halvings' n = 1 + assert_total (halvings' (div n 2))
```

If you are wrong, nothing warns you, so this is a last resort.

## Why it matters

In most languages, a function's type is a promise with small print: it returns an `Integer`, unless it fails or runs forever.
For a total function, the promise is complete.

For Idris there is a second reason.
Types can contain function calls, and [proofs][concept-equality-proofs] are functions.
A proof that never finishes proves nothing, but Idris accepts one unless you ask for more: `bad : 1 = 2` can be defined as `bad = bad`.
So mark every proof `total`.
A function inside a type should be total as well, since one that never finishes can make the compiler run forever.

Some useful programs are meant to run forever, such as a server.
The [Streams concept][concept-streams] shows how these can be total as well, because they keep producing something.

[concept-equality-proofs]: https://exercism.org/tracks/idris/concepts/equality-proofs
[concept-pattern-matching]: https://exercism.org/tracks/idris/concepts/pattern-matching
[concept-streams]: https://exercism.org/tracks/idris/concepts/streams
[ref-docs-covering]: https://idris2.readthedocs.io/en/latest/tutorial/typesfuns.html#totality-and-covering
[ref-docs-totality]: https://idris2.readthedocs.io/en/latest/tutorial/theorems.html#totality-checking
[wiki-halting]: https://en.wikipedia.org/wiki/Halting_problem
[wiki-total]: https://en.wikipedia.org/wiki/Total_functional_programming
