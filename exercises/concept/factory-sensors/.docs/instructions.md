# Instructions

Elena is the new quality manager of a newspaper factory.
Until now, the technicians have checked the machines by hand, and Elena wants a program to do it.

Each machine has three sensors, and each of them gives another type of reading.
These definitions are already in the stub:

```idris
public export
data Sensor = Temperature | Humidity | Door

public export
Reading : Sensor -> Type
Reading Temperature = Maybe Double
Reading Humidity = Nat
Reading Door = Bool

public export
Machine : Type
Machine = (Reading Temperature, Reading Humidity, Reading Door)
```

`public export` lets the tests see that, for example, `Reading Humidity` is `Nat`.
Leave these definitions as they are.

- The temperature sensor gives degrees Celsius, or `Nothing` if it is broken.
- The humidity sensor gives a percentage.
- The door sensor gives `True` if the door of the machine is open.
  `open` is a keyword of Idris, so a parameter for this reading needs another name, such as `isOpen`.
- A `Machine` is a tuple with a reading from each sensor.

## 1. Know the ideal

Define the function `idealReading`, of type `(sensor : Sensor) -> Reading sensor`.
It takes a sensor, and returns its ideal reading: 350 degrees, 45 percent, and a closed door.

```idris
idealReading Temperature -- => Just 350.0
idealReading Humidity -- => 45
idealReading Door -- => False
```

## 2. Display a reading

Define the function `display`, of type `(sensor : Sensor) -> Reading sensor -> String`.
It takes a sensor and a reading from it, and returns a text:

| Reading                      | Text                              |
| ---------------------------- | --------------------------------- |
| a temperature, such as 420.5 | `"temperature: 420.5 °C"`         |
| no temperature               | `"temperature: sensor is broken"` |
| a humidity, such as 60       | `"humidity: 60%"`                 |
| an open door                 | `"door: open"`                    |
| a closed door                | `"door: closed"`                  |

```idris
display Humidity 60 -- => "humidity: 60%"
display Temperature Nothing -- => "temperature: sensor is broken"
display Door True -- => "door: open"
```

## 3. Check a reading

Define the function `isSafe`, of type `(sensor : Sensor) -> Reading sensor -> Bool`.
It takes a sensor and a reading from it, and returns whether everything is all right:

- the temperature is at most 500 degrees, and the sensor is not broken;
- the humidity is at most 70 percent;
- the door is closed.

```idris
isSafe Temperature (Just 800.0) -- => False
isSafe Humidity 70 -- => True
```

## 4. Report a reading

Define the function `report`, of type `(sensor : Sensor) -> Reading sensor -> String`.
It takes a sensor and a reading from it.
It returns the text from task 2, after `OK, ` if the reading is safe, and after `ALARM, ` if it is not.

```idris
report Humidity 60 -- => "OK, humidity: 60%"
report Humidity 82 -- => "ALARM, humidity: 82%"
```

## 5. Expect the worst

Some machines have two sensors of the same kind, and Elena trusts only the worse reading.

Define the function `worse`, of type `(sensor : Sensor) -> Reading sensor -> Reading sensor -> Reading sensor`.
It takes a sensor and two readings, and returns the worse one:

- the higher temperature, or `Nothing` if one of the sensors is broken;
- the higher humidity;
- an open door, if one of the two is open.

```idris
worse Temperature (Just 420.0) (Just 380.0) -- => Just 420.0
worse Humidity 40 65 -- => 65
worse Door False True -- => True
```

## 6. Monitor a machine

Define the function `monitor`, of type `Machine -> List String`.
It takes the readings of a machine, and returns the reports for the temperature, the humidity and the door, in this order.

For the machine `(Nothing, 82, False)`, the result is:

```text
["ALARM, temperature: sensor is broken", "ALARM, humidity: 82%", "OK, door: closed"]
```
