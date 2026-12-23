module Main

import System
import Tester
import Tester.Runner

import FactorySensors

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

tests : List Test
tests =
  [ testEq "1. ideal temperature"          (idealReading Temperature) (Just 350.0)
  , testEq "1. ideal humidity"             (idealReading Humidity) 45
  , testEq "1. ideal door"                 (idealReading Door) False
  , testEq "2. display a temperature"      (display Temperature (Just 420.5)) "temperature: 420.5 °C"
  , testEq "2. display a broken sensor"    (display Temperature Nothing) "temperature: sensor is broken"
  , testEq "2. display a humidity"         (display Humidity 60) "humidity: 60%"
  , testEq "2. display an open door"       (display Door True) "door: open"
  , testEq "2. display a closed door"      (display Door False) "door: closed"
  , testEq "3. the highest safe temperature" (isSafe Temperature (Just 500.0)) True
  , testEq "3. overheating"                (isSafe Temperature (Just 500.5)) False
  , testEq "3. a broken sensor is not safe" (isSafe Temperature Nothing) False
  , testEq "3. the highest safe humidity"  (isSafe Humidity 70) True
  , testEq "3. too much humidity"          (isSafe Humidity 71) False
  , testEq "3. a closed door is safe"      (isSafe Door False) True
  , testEq "3. an open door is not safe"   (isSafe Door True) False
  , testEq "4. report a safe humidity"     (report Humidity 60) "OK, humidity: 60%"
  , testEq "4. report overheating"         (report Temperature (Just 800.0)) "ALARM, temperature: 800.0 °C"
  , testEq "4. report an open door"        (report Door True) "ALARM, door: open"
  , testEq "5. the higher temperature"     (worse Temperature (Just 420.0) (Just 380.0)) (Just 420.0)
  , testEq "5. the first sensor is broken" (worse Temperature Nothing (Just 380.0)) Nothing
  , testEq "5. the second sensor is broken" (worse Temperature (Just 420.0) Nothing) Nothing
  , testEq "5. the higher humidity"        (worse Humidity 40 65) 65
  , testEq "5. one of two doors is open"   (worse Door False True) True
  , testEq "5. both doors are closed"      (worse Door False False) False
  , testEq "6. a machine that is safe"     (monitor (Just 450.0, 42, False)) ["OK, temperature: 450.0 °C", "OK, humidity: 42%", "OK, door: closed"]
  , testEq "6. a machine with two problems" (monitor (Nothing, 82, False)) ["ALARM, temperature: sensor is broken", "ALARM, humidity: 82%", "OK, door: closed"]
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
