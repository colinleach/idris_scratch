module FactorySensors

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

export
idealReading : (sensor : Sensor) -> Reading sensor
idealReading Temperature = Just 350.0
idealReading Humidity = 45
idealReading Door = False

export
display : (sensor : Sensor) -> Reading sensor -> String
display Temperature Nothing = "temperature: sensor is broken"
display Temperature (Just degrees) = "temperature: \{show degrees} °C"
display Humidity percent = "humidity: \{show percent}%"
display Door isOpen = if isOpen then "door: open" else "door: closed"

export
isSafe : (sensor : Sensor) -> Reading sensor -> Bool
isSafe Temperature Nothing = False
isSafe Temperature (Just degrees) = degrees <= 500.0
isSafe Humidity percent = percent <= 70
isSafe Door isOpen = not isOpen

export
report : (sensor : Sensor) -> Reading sensor -> String
report sensor reading =
  if isSafe sensor reading
    then "OK, \{display sensor reading}"
    else "ALARM, \{display sensor reading}"

export
worse : (sensor : Sensor) -> Reading sensor -> Reading sensor -> Reading sensor
worse Temperature (Just degrees1) (Just degrees2) = Just (max degrees1 degrees2)
worse Temperature _ _ = Nothing
worse Humidity percent1 percent2 = max percent1 percent2
worse Door isOpen1 isOpen2 = isOpen1 || isOpen2

export
monitor : Machine -> List String
monitor (temperature, humidity, door) =
  [report Temperature temperature, report Humidity humidity, report Door door]
