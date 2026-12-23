module Main

import System
import Tester
import Tester.Runner

import LogLevels

-- The Lazy argument is evaluated only when its test runs, so that a hole
-- does not hide the results of the tests before it.
testEq : (Eq a, Show a) => String -> Lazy a -> a -> Test
testEq description actual expected = test description $ do
  pure ()
  assertEq actual expected

tests : List Test
tests =
  [ testEq "1. level of an error"                           (logLevel "[ERROR]: Disk full") "ERROR"
  , testEq "1. level of a warning"                          (logLevel "[WARNING]: Unsafe password") "WARNING"
  , testEq "1. level of an info line"                       (logLevel "[INFO]: Timezone changed") "INFO"
  , testEq "1. level of another error"                      (logLevel "[ERROR]: Invalid operation") "ERROR"
  , testEq "1. level when the message names another level"   (logLevel "[WARNING]: Last ERROR not fixed") "WARNING"
  , testEq "2. message of an error"                         (message "[ERROR]: Stack overflow") "Stack overflow"
  , testEq "2. message of another error"                    (message "[ERROR]: Invalid operation") "Invalid operation"
  , testEq "2. message of a warning"                        (message "[WARNING]: Unsafe password") "Unsafe password"
  , testEq "2. message of an info line"                     (message "[INFO]: Timezone changed") "Timezone changed"
  , testEq "2. message with more colons and brackets"       (message "[INFO]: Moved [ERROR]: to line 4") "Moved [ERROR]: to line 4"
  , testEq "2. message with spaces, tabs and new lines"     (message "[WARNING]:   \tTimezone not set  \r\n") "Timezone not set"
  , testEq "2. message with spaces and one new line"        (message "[INFO]:   File moved \n") "File moved"
  , testEq "3. reformat an error"                           (reformat "[ERROR]: Segmentation fault") "Segmentation fault (error)"
  , testEq "3. reformat a warning"                          (reformat "[WARNING]: Decreased performance") "Decreased performance (warning)"
  , testEq "3. reformat an info line"                       (reformat "[INFO]: Operation completed") "Operation completed (info)"
  , testEq "3. reformat an info line with extra spaces"     (reformat "[INFO]:  Disk defragmented ") "Disk defragmented (info)"
  , testEq "4. short format of an error"                    (shortFormat "[ERROR]: Invalid operation") "3:Invalid operation"
  , testEq "4. short format of a warning"                   (shortFormat "[WARNING]: Disk almost full") "2:Disk almost full"
  , testEq "4. short format of an info line"                (shortFormat "[INFO]: Operation completed") "1:Operation completed"
  , testEq "5. long format of an error"                     (longFormat "3:Invalid operation") "[ERROR]: Invalid operation"
  , testEq "5. long format of a warning"                    (longFormat "2:Disk almost full") "[WARNING]: Disk almost full"
  , testEq "5. long format of an info line"                 (longFormat "1:Operation completed") "[INFO]: Operation completed"
  , testEq "5. long format of a message with a colon"       (longFormat "1:Backup: done at 3:15") "[INFO]: Backup: done at 3:15"
  ]

export
main : IO ()
main = do
  success <- runTests tests
  if success
     then putStrLn "All tests passed"
     else exitFailure
