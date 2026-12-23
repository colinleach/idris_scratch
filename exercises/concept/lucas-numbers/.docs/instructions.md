# Instructions

You have just seen a video about the *Lucas numbers*, and now you want to have all of them.

They start with 2 and 1, and every other number is the sum of the two before it:

```text
2, 1, 3, 4, 7, 11, 18, 29, ...
```

There is no last one, so you use a stream, and work out only as many as you need.

The stub marks most of the functions with `total`, so Idris checks that each of them always gives an answer, or the next element of a stream.
Leave this word where it is.

## 1. Add up two numbers, again and again

The same rule works for other first numbers.

Define the function `sumsFrom`, of type `Integer -> Integer -> Stream Integer`.
It takes the first two numbers, and returns the stream that starts with them, and in which every other number is the sum of the two before it.

```idris
take 7 (sumsFrom 1 1) -- => [1, 1, 2, 3, 5, 8, 13]
take 5 (sumsFrom 0 10) -- => [0, 10, 10, 20, 30]
```

## 2. Define the Lucas numbers

Define `lucasNumbers`, of type `Stream Integer`.
It is the stream of all the Lucas numbers.

```idris
take 6 lucasNumbers -- => [2, 1, 3, 4, 7, 11]
```

## 3. Generate some of them

Define the function `generate`, of type `Nat -> List Integer`.
It takes a count, and returns that many Lucas numbers, from the first one on.

```idris
generate 4 -- => [2, 1, 3, 4]
generate 1 -- => [2]
```

## 4. Stop at a limit

Define the function `lucasUpTo`, of type `Integer -> List Integer`.
It takes a limit, which is at least 2, and returns all the Lucas numbers that are not greater than the limit.

```idris
lucasUpTo 20 -- => [2, 1, 3, 4, 7, 11, 18]
lucasUpTo 29 -- => [2, 1, 3, 4, 7, 11, 18, 29]
```

The library function that helps here is not total, so this function has no `total` either.

## 5. Look for a pattern

The video says that each Lucas number is about 1.618 times the one before it.

Define the function `ratios`, of type `Stream Integer -> Stream Double`.
It takes a stream of numbers, none of which is 0.
It returns the stream with the second number divided by the first, the third divided by the second, and so on.

```idris
take 4 (ratios lucasNumbers) -- => [0.5, 3.0, 1.3333333333333333, 1.75]
```
