# Introduction

## Type-Level Functions

In Idris, types are values.
They have a type of their own, which is called `Type`, and functions can return them.

### Type synonyms

The simplest case is a new name for a type:

```idris
Position : Type
Position = (Integer, Integer)

move : Position -> Position
move (x, y) = (x + 1, y)
```

Start such names with a capital letter.
In a type, a lower-case name is taken for a new type variable.

### Types that are worked out

A function can choose a type by looking at its argument:

```idris
data Sensor = Thermometer | Lamp | Label

public export
Reading : Sensor -> Type
Reading Thermometer = Double
Reading Lamp = Bool
Reading Label = String
```

This makes it possible to write a function whose *result type* depends on the *value* of its argument:

```idris
measure : (sensor : Sensor) -> Reading sensor
measure Thermometer = 20.5
measure Lamp = True
measure Label = "kitchen"
```

```idris
measure Thermometer -- => 20.5
measure Label -- => "kitchen"
```

The argument needs a name, `sensor`, so that the rest of the type can mention it.
In each clause, Idris works out which type is expected.

The type of a later argument can depend on an earlier one in the same way:

```idris
display : (sensor : Sensor) -> Reading sensor -> String
display Thermometer degrees = "\{show degrees} degrees"
display Lamp isOn = if isOn then "on" else "off"
display Label text = text
```

```idris
display Lamp False -- => "off"
```

Matching on the sensor tells Idris the type of the second argument.
Before that, nothing can be done with it.

### `public export`

Another module that uses `measure` has to work out `Reading Lamp`, so it must see the definition of `Reading`.
Functions that return types therefore need `public export`, and `export` is not enough.
