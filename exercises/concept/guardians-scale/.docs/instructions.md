# Instructions

A bridge of glass leads over a deep well, and bears no more than 20 kilograms.
At its near end stands a guardian with a scale.
Travelers may cross, but their packs go over the bridge in a basket on a rope, and only if they are light enough.

The guardian is strict: some of its functions ask for a *proof*, and nobody can even write a program that gets past them without one.

Two such functions are already defined for you:

```idris
export
cross : (load : Nat) -> {auto 0 ok : LTE load 20} -> String
cross load = "You may cross with \{show load} kg."

export
answer : (word : String) -> {auto 0 ok : So (length word >= 5)} -> String
answer word = "The guardian hears: \{word}"
```

Leave them as they are.

- `cross` lets a load over the bridge, and asks for a proof that it is at most 20 kilograms.
- `answer` is for the guardian's sister at the far end, who wants to hear a word, and asks for a proof that it has at least 5 letters.

If the load or the word is known, Idris finds the proof by itself:

```idris
cross 13 -- => "You may cross with 13 kg."
answer "lantern" -- => "The guardian hears: lantern"
```

If there is no proof, the program does not compile:

```idris
smuggle : String
smuggle = cross 21 -- Error: Can't find an implementation for LTE 21 20.
```

## 1. Cross together

Two travelers can put their packs into the same basket.

Define the function `crossTogether`, whose type is in the stub.
It takes two loads, and a proof that they are at most 20 kilograms together.
It returns the result of `cross` for the sum of the loads.

```idris
crossTogether 8 9 -- => "You may cross with 17 kg."
```

## 2. Step on the scale

Usually, the weight of a pack is not known before it is on the scale.

Define the function `tryTogether`, of type `Nat -> Nat -> String`.
It takes any two loads.
If they are at most 20 kilograms together, it returns the result of `crossTogether`, and otherwise a text with their sum in this form:

```idris
tryTogether 3 4 -- => "You may cross with 7 kg."
tryTogether 15 6 -- => "The bridge does not bear 21 kg."
```

## 3. Call the first traveler

Define the function `callFirst`, whose type is in the stub.
It takes the names of the travelers who are waiting, and a proof that the list is not empty.
It returns a text with the first name:

```idris
callFirst ["Sefa", "Tobin"] -- => "Step on the scale, Sefa."
```

## 4. Call anybody

Define the function `callNext`, of type `List String -> String`.
It takes any list of names.
If somebody is waiting, it returns the result of `callFirst`, and otherwise `"Nobody is waiting."`

```idris
callNext ["Tobin", "Ilva"] -- => "Step on the scale, Tobin."
callNext [] -- => "Nobody is waiting."
```

## 5. Try several words

A traveler who does not know the word for the guardian's sister may try several.

Define the function `tryWords`, of type `List String -> Maybe String`.
It takes a list of words.
It returns the result of `answer` for the first word with at least 5 letters, in a `Just`.
If there is no such word, it returns `Nothing`.

```idris
tryWords ["door", "key", "lantern", "stone"] -- => Just "The guardian hears: lantern"
tryWords ["door", "key"] -- => Nothing
```
