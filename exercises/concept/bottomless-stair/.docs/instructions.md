# Instructions

Deep in an old mine, explorers have found a round shaft, with a gate of brass dials at its edge.
The people who dug the mine loved riddles, so the gate asks three questions about numbers before it opens.
Behind it is a stair, and nobody has ever proved that it has a bottom.

The explorers have heard that a careless answer keeps the gate turning forever.
So every function in this exercise has to be *total*: the stub marks each of them with `total`, and you should leave that word in place.
If you write functions of your own, mark them too.

## 1. Add the digits

The first dial shows a number, and wants the sum of its digits.

Define the function `digitSum`, of type `Nat -> Nat`.
It takes a number, and returns the sum of its decimal digits.

```idris
digitSum 47 -- => 11
digitSum 7 -- => 7
```

## 2. Write a number in binary

The second dial wants its number in binary, where each digit is `0` or `1`.
The last binary digit of a number is what remains after a division by `2`.
The digits before it are those of the number divided by `2`, rounded down.

Define the function `toBinary`, of type `Nat -> List Nat`.
It takes a number, and returns its binary digits, starting with the leftmost one.
There are no zeros in front, but the binary digits of `0` are `[0]`.

```idris
toBinary 6 -- => [1, 1, 0]
toBinary 0 -- => [0]
```

## 3. Find the greatest common divisor

The third dial shows two numbers, and wants the largest number that divides both: their greatest common divisor.
The rule for finding it is carved under the dial:

- the greatest common divisor of `a` and `0` is `a`;
- otherwise, the greatest common divisor of `a` and `b` is that of `b` and the remainder of `a` divided by `b`.

Define the function `commonDivisor`, of type `Nat -> Nat -> Nat`.
It takes two numbers, and returns their greatest common divisor, found with this rule.

```idris
commonDivisor 48 18 -- => 6
commonDivisor 7 0 -- => 7
```

## 4. Find the highest landing

Behind the gate, a stair runs along the wall of the shaft, from one numbered landing to the next.
It does not simply go down:

- from a landing with an even number, it leads to the landing with half that number;
- from a landing with an odd number, it leads to the landing with three times that number, plus `1`.

Landing `1` is the floor of the shaft.
From landing `6`, for example, the stair passes the landings `3`, `10`, `5`, `16`, `8`, `4` and `2`, and reaches the floor after 8 steps.
From every landing that anyone has tried, the stair reaches the floor in the end.
But nobody has been able to prove that it does so [from all of them][wiki-collatz], so the explorers decide in advance how many steps they will take.

Define the function `highestLanding`, of type `(steps : Nat) -> Nat -> Maybe Nat`.
It takes two arguments:

- the largest number of steps that the explorers will take;
- the number of the landing where they start, which is at least `1`.

If they reach the floor, it returns the highest number among the landings on the way, counting the one where they start.
If they do not get there with that many steps, it returns `Nothing`.

```idris
highestLanding 0 1 -- => Just 1
highestLanding 8 6 -- => Just 16
highestLanding 7 6 -- => Nothing
```

[wiki-collatz]: https://en.wikipedia.org/wiki/Collatz_conjecture
