# Instructions

Mary is a big fan of the TV series *Star Trek: The Next Generation*.
She often plays role-playing games with her friends, in which they are the crew of the *Starship Enterprise*.
Mary is Captain Picard, so she has to keep the captain's log.
She loves the creative part of the game, but does not like to make up random data on the spot.

Help Mary by writing actions that generate random data for the log.

The results are random, so most of the examples below show only what might come out.

## 1. Generate a random planet

The *Enterprise* meets many planets on its travels.
They belong to different classes: Earth, for example, is a class M planet.
The possible planetary classes are D, H, J, K, L, M, N, R, T and Y.

Define `randomPlanetClass`, of type `IO Char`.
It gives one of the planetary classes at random.

```text
CaptainsLog> :exec randomPlanetClass >>= printLn
'K'
```

## 2. Generate a random registry number

The *Enterprise*, with the registry number NCC-1701, is not the only starship out there.
When it meets another one, Mary needs to log its registry number.

Registry numbers start with `NCC-`, followed by a number from 1000 to 9999.

Define `randomRegistryNumber`, of type `IO String`.
It gives a random registry number.

```text
CaptainsLog> :exec randomRegistryNumber >>= printLn
"NCC-1947"
```

## 3. Generate a random stardate

What is the use of a log without dates?

A stardate is a number with a decimal point.
The first season of the series takes place between the stardates 41000.0 and 42000.0.

Define `randomStardate`, of type `IO Double`.
It gives a random stardate between these two.

```text
CaptainsLog> :exec randomStardate >>= printLn
41458.15721310934
```

## 4. Generate a rounded stardate

Mary's friends complain that there are too many decimal places in the stardates.

Define `randomRoundedStardate`, of type `IO Double`.
It gives a random stardate from 41000.0 to 42000.0 with only one decimal place.

```text
CaptainsLog> :exec randomRoundedStardate >>= printLn
41732.6
```

## 5. Write a log entry

Define `randomLogEntry`, of type `IO String`.
It gives an entry with a random rounded stardate, a random registry number and a random planetary class, exactly in this form:

```text
CaptainsLog> :exec randomLogEntry >>= putStrLn
Stardate 41732.6: met NCC-1947 at a class K planet.
```

## 6. Pick a starship

For one version of the game, Mary has a list of starships, and needs one of them.

Define the function `pickStarship`, of type `List String -> IO (Maybe String)`.
It takes a list of registry numbers, and gives one of them at random, in a `Just`.
If the list is empty, it gives `Nothing`.

The list is an argument, so Idris cannot know that it is not empty, and `rndSelect starships` does not compile.

```idris
:exec pickStarship ["NCC-1701"] >>= printLn -- => Just "NCC-1701"
:exec pickStarship [] >>= printLn -- => Nothing
```
