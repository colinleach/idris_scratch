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
idealReading sensor = ?idealReading_rhs

export
display : (sensor : Sensor) -> Reading sensor -> String
display sensor reading = ?display_rhs

export
isSafe : (sensor : Sensor) -> Reading sensor -> Bool
isSafe sensor reading = ?isSafe_rhs

export
report : (sensor : Sensor) -> Reading sensor -> String
report sensor reading = ?report_rhs

export
worse : (sensor : Sensor) -> Reading sensor -> Reading sensor -> Reading sensor
worse sensor reading1 reading2 = ?worse_rhs

export
monitor : Machine -> List String
monitor machine = ?monitor_rhs
