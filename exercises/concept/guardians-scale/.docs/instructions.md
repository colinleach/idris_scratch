# Instructions

A bridge of glass leads over a deep well, and bears no more than 20 kilograms.
At its near end stands a guardian with a scale.
Travelers may cross, but their packs go over the bridge in a basket on a rope, and only if they are light enough.

The guardian is strict: some of its functions ask for a *proof*, and nobody can even write a program that gets past them without one.
The types with these proofs are already written, in the stub.

## 1. Cross the bridge

Define the function `cross`.
It takes a load in kilograms, and a proof that the load is at most 20.
Idris finds the proof by itself if the number is known.
The function returns a text in this form:

```idris
cross 13 -- => "You may cross with 13 kg."
```

With a load that is too heavy, the program does not compile:

```idris
smuggle : String
smuggle = cross 21 -- Error: Can't find an implementation for LTE 21 20.
```

## 2. Step on the scale

Usually, the weight of a pack is not known before it is on the scale.

Define the function `tryToCross`, of type `Nat -> String`.
It takes any load.
If the load is at most 20, it returns the result of `cross`, and otherwise a text in this form:

```idris
tryToCross 7 -- => "You may cross with 7 kg."
tryToCross 21 -- => "The bridge does not bear 21 kg."
```

## 3. Cross together

Define the function `crossTogether`.
It takes two loads, and a proof that they are at most 20 together.
It returns the same text as `cross`, for the sum of the loads.

```idris
crossTogether 8 9 -- => "You may cross with 17 kg."
```

## 4. Call the first traveler

Define the function `callFirst`.
It takes the names of the travelers who are waiting, and a proof that the list is not empty.
It returns a text with the first name:

```idris
callFirst ["Sefa", "Tobin"] -- => "Step on the scale, Sefa."
```

## 5. Call anybody

Define the function `callNext`, of type `List String -> String`.
It takes any list of names.
If somebody is waiting, it returns the result of `callFirst`, and otherwise `"Nobody is waiting."`

```idris
callNext ["Tobin", "Ilva"] -- => "Step on the scale, Tobin."
callNext [] -- => "Nobody is waiting."
```

## 6. Say the word

At the far end, the guardian's sister wants to hear a word with at least 5 letters.

Define the function `answer`.
It takes a word, and a proof that it is long enough.
It returns a text in this form:

```idris
answer "lantern" -- => "The guardian hears: lantern"
```

## 7. Try several words

A traveler who does not know the word may try several.

Define the function `tryWords`, of type `List String -> Maybe String`.
It takes a list of words.
It returns the result of `answer` for the first word with at least 5 letters, in a `Just`.
If there is no such word, it returns `Nothing`.

```idris
tryWords ["door", "key", "lantern", "stone"] -- => Just "The guardian hears: lantern"
tryWords ["door", "key"] -- => Nothing
```
