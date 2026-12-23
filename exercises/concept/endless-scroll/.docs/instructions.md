# Instructions

In a niche of an old archive stands a brass drum with a crank, and a strip of paper hangs from its slot.
A number shows on the strip, and every turn of the crank prints the next number below it.
The scholar Sefa has turned the crank a hundred times, and the strip shows no sign of ending.
When you open the casing, there is no roll of paper inside, only a wheel with pegs and a spring.
The drum works out the next number only when somebody asks for it.

The type for such a strip is already defined for you, and so is a function for looking at one:

```idris
public export
data Scroll = Blank | Line Nat (Lazy Scroll)

export
firstNumbers : Nat -> Scroll -> List Nat
firstNumbers 0 _ = []
firstNumbers _ Blank = []
firstNumbers (S count) (Line number rest) = number :: firstNumbers count rest
```

Leave these definitions as they are.

- `Blank` is a scroll that has run out.
- `Line` holds the number that shows, and the rest of the scroll, which is worked out only when somebody needs it.
- `firstNumbers` returns the first numbers of a scroll as a list.
  If the scroll runs out before, it returns all of them.

The examples below use this scroll:

```idris
short : Scroll
short = Line 7 (Line 9 (Line 4 Blank))
```

## 1. Read what shows

Not every scroll in the niche still shows a number.
For a blank one, Sefa can work out the number from old tables.
That takes an hour, so it should be done only if it is needed.

Define the function `showing`, of type `Lazy Nat -> Scroll -> Nat`.
It takes the number from the tables, and a scroll.
It returns the number that shows on the scroll, or the one from the tables if the scroll is blank.

```idris
showing 60 short -- => 7
showing 60 Blank -- => 60
```

## 2. Turn the crank

Define the function `lineAfter`, of type `Nat -> Scroll -> Maybe Nat`.
It takes a number of turns of the crank, and a scroll.
It returns the number that shows after that many turns.
If the scroll runs out before, it returns `Nothing`.

```idris
lineAfter 0 short -- => Just 7
lineAfter 2 short -- => Just 4
lineAfter 3 short -- => Nothing
```

## 3. Set the pegs

Each peg of the wheel carries a number.
The drum prints the numbers of its pegs in order, and when the wheel has gone round, it prints them again, without end.

Define the function `pegged`, of type `List Nat -> Scroll`.
It takes the numbers of the pegs, and returns the scroll that repeats them forever.
A wheel without pegs prints nothing, so its scroll is blank.

```idris
firstNumbers 7 (pegged [3, 1, 2]) -- => [3, 1, 2, 3, 1, 2, 3]
firstNumbers 4 (pegged []) -- => []
```

## 4. Couple two drums

A second drum stands in the next niche.
A chain couples the two, so that one turn of the crank moves both, and a single strip shows the sum of their two numbers.

Define the function `summed`, of type `Scroll -> Scroll -> Scroll`.
It takes two scrolls.
It returns the scroll whose first number is the sum of their first numbers, whose second is the sum of their second numbers, and so on.
The new scroll runs out as soon as one of the two does.

```idris
firstNumbers 4 (summed (pegged [1, 2]) (pegged [10, 20, 30])) -- => [11, 22, 31, 12]
firstNumbers 4 (summed short (pegged [100])) -- => [107, 109, 104]
```

## 5. Wait for a large number

Sefa is sure that something is hidden behind the large numbers, and wants to know how long to turn for one.

Define the function `turnsUntil`, of type `Nat -> Scroll -> Maybe Nat`.
It takes a limit and a scroll.
It returns how many turns of the crank it takes until a number greater than the limit shows.
If the scroll runs out before that, it returns `Nothing`.

```idris
turnsUntil 8 short -- => Just 1
turnsUntil 5 short -- => Just 0
turnsUntil 99 short -- => Nothing
turnsUntil 2 (pegged [1, 2, 3]) -- => Just 2
```

On a scroll that never ends and never shows such a number, Sefa would turn forever, and so would your function.
The tests do not ask for that.
