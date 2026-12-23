# Instructions

In a round hall under a dome of glass stands a ring of exactly seven lanterns.
At the foot of each lie the offerings of everybody who came here before you.
You are the new keeper of the ring.

A lantern is a `Fin 7`: `0` is the lantern of Dawn, and `6` is the lantern of the Star.
The offerings are a vector with seven lists of strings, one for each lantern.

The examples below use this ring:

```idris
ring : Vect 7 (List String)
ring = [[], ["coin"], [], ["oil", "bread"], [], [], []]
```

## 1. Name a lantern

The names of the seven lanterns, in order, are Dawn, Tide, Ember, Stone, Wind, Dusk and Star.

Define the function `lanternName`, of type `Fin 7 -> String`.
It takes a lantern, and returns its name.

```idris
lanternName 0 -- => "Dawn"
lanternName 6 -- => "Star"
```

## 2. Walk to the next lantern

Define the function `nextLantern`, of type `Fin 7 -> Fin 7`.
It takes a lantern, and returns the one after it in the ring.
The lantern after Star is Dawn.

```idris
nextLantern 2 -- => FS (FS (FS FZ))
nextLantern 6 -- => FZ
```

This is how Idris shows the numbers 3 and 0 of type `Fin 7`.

## 3. Leave an offering

Define the function `addOffering`, of type `Fin 7 -> String -> Vect 7 (List String) -> Vect 7 (List String)`.
It takes a lantern, an offering and the ring.
It returns the ring with the new offering at the end of that lantern's list.

```idris
addOffering 1 "salt" ring -- => [[], ["coin", "salt"], [], ["oil", "bread"], [], [], []]
```

## 4. Correct a mistake

Sometimes a visitor confuses two lanterns.

Define the function `swapOfferings`, of type `Fin 7 -> Fin 7 -> Vect 7 (List String) -> Vect 7 (List String)`.
It takes two lanterns and the ring.
It returns the ring after the offerings of the two lanterns have changed places.

```idris
swapOfferings 1 3 ring -- => [[], ["oil", "bread"], [], ["coin"], [], [], []]
```

## 5. Read a lantern number

The journal of the last keeper refers to the lanterns by plain numbers, and not every number in it is a lantern.

Define the function `toLantern`, of type `Nat -> Maybe (Fin 7)`.
It takes a number, and returns the lantern with that number, or `Nothing` if there is no such lantern.

```idris
toLantern 1 -- => Just (FS FZ)
toLantern 9 -- => Nothing
```

## 6. Look up the offerings

Define the function `offeringsAt`, of type `Nat -> Vect 7 (List String) -> List String`.
It takes a number from the journal and the ring, and returns the offerings of the lantern with that number.
If there is no such lantern, it returns an empty list.

```idris
offeringsAt 3 ring -- => ["oil", "bread"]
offeringsAt 9 ring -- => []
```
