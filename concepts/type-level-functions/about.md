# About

In Idris, types are values.
They can be passed to functions, returned from functions, and stored in data, and they have a type of their own, which is called `Type`:

```idris
:t Integer -- => Integer : Type
:t List -- => Prelude.List : Type -> Type
```

`List` is a function from types to types.
You can write such functions, too.

## Type synonyms

The simplest case is a new name for a type:

```idris
Position : Type
Position = (Integer, Integer)

Grid : Type -> Type
Grid a = List (List a)

move : Position -> Position
move (x, y) = (x + 1, y)

board : Grid Char
board = [['x', 'o'], ['o', 'x']]
```

`Position` and `(Integer, Integer)` are the same type, so the compiler does not distinguish them.
There is no special syntax for this, since a synonym is just a definition of type `Type`.

Start such names with a capital letter.
In a type, a lower-case name is taken for a new [type variable][concept-generics].

## Types that are worked out

A function can choose a type by looking at its argument:

```idris
public export
data Sensor = Thermometer | Lamp | Label

public export
Reading : Sensor -> Type
Reading Thermometer = Double
Reading Lamp = Bool
Reading Label = String
```

```idris
Reading Lamp -- => Bool
```

This makes it possible to write a function whose *result type* depends on the *value* of its argument:

```idris
export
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

In each clause, Idris works out the type that is expected.
In the first one, `Reading sensor` is `Reading Thermometer`, which is `Double`.
A wrong type is an error:

```idris
faulty : (sensor : Sensor) -> Reading sensor
faulty Thermometer = "hot" -- Error: Can't find an implementation for FromString Double.
faulty Lamp = True
faulty Label = "kitchen"
```

A type that depends on an argument can also be used for a later argument:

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
So this does not work:

```idris
display' : (sensor : Sensor) -> Reading sensor -> String
display' sensor reading = show reading -- Error: Can't find an implementation for Show (Reading sensor).
```

## `public export`

If another module uses `measure`, its type checker has to work out `Reading Lamp`.
It can do so only if it sees the definition of `Reading`, so such functions need [`public export`][concept-modules].
With `export`, the other module would know only that `Reading Lamp` is some type.
The type `Sensor` needs `public export` too, since `Lamp` is private otherwise.
For `measure` itself, `export` is enough.

## A varying number of arguments

A type can also be worked out by recursion:

```idris
Adder : Nat -> Type
Adder Z = Integer
Adder (S k) = Integer -> Adder k

addAll : (count : Nat) -> (total' : Integer) -> Adder count
addAll Z total' = total'
addAll (S k) total' = \n => addAll k (total' + n)
```

```idris
addAll 2 0 10 20 -- => 30
addAll 3 0 1 2 3 -- => 6
```

`Adder 2` is `Integer -> Integer -> Integer`, so `addAll 2 0` takes two more numbers.

The standard example is `printf`, whose format string decides how many arguments follow, and of which types.

## Function or indexed type?

An [indexed type][concept-indexed-types] has constructors of its own, which carry the index.
A function such as `Reading` chooses among types that exist already.
Often either will do.

## At run time

Types are there for the compiler.
Most of them are erased before the program runs, so they cost nothing, but it also means that a generic function cannot ask "what is `a`?".
The [Quantities concept][concept-quantities] explains what is kept.

[concept-generics]: https://exercism.org/tracks/idris/concepts/generics
[concept-indexed-types]: https://exercism.org/tracks/idris/concepts/indexed-types
[concept-modules]: https://exercism.org/tracks/idris/concepts/modules
[concept-quantities]: https://exercism.org/tracks/idris/concepts/quantities
