# Instructions

Deep under an old castle, the trail of a lost expedition ends at a door of black stone.
Above it sits the eye of the Arbiter, a machine that accepts no claim without a proof.
A guess will not open this door.

The stub states every claim as the type of a function or a value.
Your task is to write the proofs.
Like the Arbiter, the compiler accepts the file only when every proof is right.

These definitions are already in the stub, and some of the claims are about them:

```idris
public export
numeral : Nat -> Nat -> Nat -> Nat
numeral coils heels strokes = 100 * coils + 10 * heels + strokes

public export
data Tile = Sun | Moon

public export
turn : Tile -> Tile
turn Sun = Moon
turn Moon = Sun

public export
marks : Nat -> a -> List a
marks 0 _ = []
marks (S count) mark = mark :: marks count mark
```

`public export` lets the tests use the definitions, as well as the types.
Leave them, and the types of the claims, as they are.

If you load your module in the REPL and type the name of a proof, you see `Refl`, which is the only constructor of a proof of this kind.

## 1. Read the first numeral

The people who built the door wrote a number with three kinds of symbols: a coil for each hundred, a heel for each ten, and a stroke for each one.
The first numeral on the door has one coil, four heels and four strokes.

Prove with `firstNumeral` that its value is 144:

```text
firstNumeral : numeral 1 4 4 = 144
```

```idris
firstNumeral -- => Refl
```

## 2. Turn a tile twice

Around the numeral are tiles that show a sun on one side, and a moon on the other.

Prove with `turnTwice` that a tile looks the same after it has been turned twice:

```text
turnTwice : (tile : Tile) -> turn (turn tile) = tile
```

```idris
turnTwice Sun -- => Refl
```

## 3. Weigh two things

The Arbiter has a scale.

Prove with `sameWeight` that if two things are the same, they have the same weight:

```text
sameWeight : (weight : a -> Nat) -> x = y -> weight x = weight y
```

The first argument is the function that gives the weight of a thing.
The second argument is a proof that the two things are the same.

## 4. Follow the trail

You have a rubbing of a sign, and the plate that it was made from.
The Arbiter asks what the rubbing has to do with a second plate.

Prove with `followTrail` that two things are the same if both are the same as a third:

```text
followTrail : x = y -> z = y -> x = z
```

The arguments are the proofs for the two equations.

## 5. Count the marks

`marks count mark` is a list in which the same mark is repeated.
The door can show any number of them.

Prove with `countMarks` that the list always has the right length:

```text
countMarks : (count : Nat) -> (mark : a) -> length (marks count mark) = count
```

```idris
countMarks 5 "x" -- => Refl
```

## 6. Change a label

The door opens, and behind it are shelves, each with a label that says how many things are on it.
The label is the length in the type of a vector.

Define `relabel`, which uses a proof to change the label:

```text
relabel : m = n -> Vect m a -> Vect n a
```

It takes a proof that two numbers are the same, and a shelf with the first number as its label.
It returns the same shelf with the second number as its label.

```idris
relabel firstNumeral (replicate (numeral 1 4 4) 'x') == replicate 144 'x' -- => True
```
