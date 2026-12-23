# Instructions

Piper is an avid pie baker.

No one knows whether she took up pie baking because of her name, or changed her name to match her hobby.
The second seems unlikely, but you see, Piper is absolutely fascinated by pies.
She is always tinkering in the kitchen, tweaking her recipes and improving her craft, to the delight of her friends.

Her latest interest is to bake pies as circular as possible, to the point of mathematical perfection, with the help of her favorite number: π.

Piper found a delightful formula that calculates π one term at a time, the [Newton/Euler Convergence Transformation][web-mathworld-pi]:

```text
π / 2 = sum for k from 0 to infinity of k! / (2k + 1)!!
```

Help Piper bake her mathematically perfect pie by calculating π.

## 1. Factorial

The first task is a warm-up.
The factorial of `n`, usually written `n!`, is defined like this:

```text
0! = 1
n! = 1 × 2 × 3 × ... × n
```

Define the function `factorial`, of type `Nat -> Nat`.
It takes a number, and returns its factorial.

```idris
factorial 4 -- => 24
```

## 2. Double factorial

The double factorial of `n`, usually written `n!!`, multiplies only every second number:

```text
0!! = 1
n!! = 1 × 3 × 5 × ... × n, for odd n
n!! = 2 × 4 × 6 × ... × n, for even n
```

Define the function `doubleFactorial`, of type `Nat -> Nat`.
It takes a number, and returns its double factorial.

```idris
doubleFactorial 5 -- => 15
doubleFactorial 6 -- => 48
```

## 3. Calculate π

Define the function `pipersPi`, of type `Nat -> Double`.
It takes a limit, and approximates π.
To do this, it adds up the terms of the formula for `k` from 0 to the limit, in place of infinity, and doubles the total.

With a limit of 0, there is only the term for `k` = 0:

```text
π / 2 ≈ 0! / (2 × 0 + 1)!!
      = 0! / 1!!
      = 1 / 1
      = 1
π     ≈ 2
```

Each extra term improves the approximation.
With a limit of 1, the total is 1 + 1/3, and doubling it gives 8/3.

```idris
pipersPi 0 -- => 2.0
pipersPi 1 -- => 2.6666666666666665
```

## 4. Show how π gets better

Piper wants to see how the approximation improves with each term.

Define the function `approximations`, of type `Nat -> List Double`.
It takes a limit, and returns the approximation of π for each limit from 0 up to this one, in that order.

```idris
approximations 1 -- => [2.0, 2.6666666666666665]
```

[web-mathworld-pi]: https://mathworld.wolfram.com/PiFormulas.html
