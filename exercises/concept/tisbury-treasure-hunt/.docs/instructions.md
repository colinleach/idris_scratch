# Instructions

Azara and Rui are teammates competing in a pirate-themed treasure hunt.
Azara has a list of treasures with map coordinates.
Rui has a list of locations with map coordinates.

This is part of Azara's list:

| Treasure                | Coordinate |
| ----------------------- | ---------- |
| Amethyst Octopus        | 1F         |
| Brass Spyglass          | 4B         |
| Robot Parrot            | 1C         |
| Scrimshaw Whale's Tooth | 2A         |

This is part of Rui's list:

| Location                        | Coordinate | Quadrant |
| ------------------------------- | ---------- | -------- |
| Seaside Cottages                | 1, C       | Blue     |
| Aqua Lagoon (Island of Mystery) | 1, F       | Yellow   |
| Deserted Docks                  | 2, A       | Blue     |
| Abandoned Lighthouse            | 4, B       | Blue     |

But things are a bit disorganized.
Azara writes each coordinate as a string, such as `"2A"`, and Rui writes it as a tuple of two strings, such as `("2", "A")`.
They have come to you for some functions to bring their lists together.

An entry in Azara's list is a tuple of the treasure and its coordinate, of type `(String, String)`:

```idris
tooth : (String, String)
tooth = ("Scrimshaw Whale's Tooth", "2A")

spyglass : (String, String)
spyglass = ("Brass Spyglass", "4B")
```

An entry in Rui's list is a tuple of the location, its coordinate and its quadrant, of type `(String, (String, String), String)`:

```idris
docks : (String, (String, String), String)
docks = ("Deserted Docks", ("2", "A"), "Blue")

lighthouse : (String, (String, String), String)
lighthouse = ("Abandoned Lighthouse", ("4", "B"), "Blue")
```

The examples below use these four entries.

## 1. Extract a coordinate

Define the function `getCoordinate`, of type `(String, String) -> String`.
It takes an entry from Azara's list, and returns only its coordinate:

```idris
getCoordinate tooth -- => "2A"
```

## 2. Convert a coordinate

Define the function `convertCoordinate`, of type `String -> (String, String)`.
It takes a coordinate in Azara's format, which always has one digit and one letter.
It returns the coordinate in Rui's format:

```idris
convertCoordinate "2A" -- => ("2", "A")
```

## 3. Compare two entries

Define the function `compareEntries`, of type `(String, String) -> (String, (String, String), String) -> Bool`.
It takes an entry from Azara's list and an entry from Rui's list.
It returns `True` if they have the same coordinate, and `False` otherwise:

```idris
compareEntries tooth docks -- => True
compareEntries spyglass docks -- => False
```

## 4. Combine two entries

Define the function `combineEntries`, of type `(String, String) -> (String, (String, String), String) -> (String, String, String, String)`.
It takes an entry from Azara's list and an entry from Rui's list.
If they have the same coordinate, it returns a single tuple of four strings:

- the coordinate, in Azara's format;
- the location;
- the quadrant;
- the treasure.

If the coordinates are different, it returns a tuple of four empty strings.

```idris
combineEntries spyglass lighthouse -- => ("4B", ("Abandoned Lighthouse", ("Blue", "Brass Spyglass")))
combineEntries tooth lighthouse -- => ("", ("", ("", "")))
```

Idris prints a longer tuple as pairs inside pairs, but this is the same value as `("4B", "Abandoned Lighthouse", "Blue", "Brass Spyglass")`, and you can write it that way.

## 5. Follow a clue

At each location, a clue says how many steps to take from there: first to the east, then to the north.
A negative number means the opposite direction.

Define the function `followClue`, of type `(Integer, Integer) -> String`.
It takes the two numbers as a tuple, and returns what to do:

| Steps east | Steps north | Result               |
| ---------- | ----------- | -------------------- |
| zero       | zero        | `"Dig here"`         |
| not zero   | zero        | `"Follow the beach"` |
| zero       | not zero    | `"Follow the river"` |
| not zero   | not zero    | `"Cross the hills"`  |

```idris
followClue (12, 0) -- => "Follow the beach"
followClue (4, -2) -- => "Cross the hills"
```
