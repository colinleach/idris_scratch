# Instructions

At the top of a long stair stands a guardian of brass and stone.
It does not fight: it asks its riddles aloud, listens, and counts the right answers.
You write the program that it follows.

A riddle is a pair of strings, the question and its answer.

The guardian has to speak and to listen, and most of your functions get an action for each of these as arguments:

- `say`, of type `String -> IO ()`, says one line;
- `listen`, of type `IO String`, hears one line.

At the REPL, `say` can be `putStrLn`, and `listen` can be `getLine`.
The tests use other actions, which collect what is said, and answer by themselves.
In the examples, `pure "Clock"` stands for a traveler who always answers `Clock`.

## 1. Welcome the travelers

Define the function `welcome`, of type `(String -> IO ()) -> List String -> IO ()`.
It takes `say` and the names of the travelers.
It says `Halt, <name>!` for each of them, in order, and at the end `Answer my riddles.`

```idris
:exec welcome putStrLn ["Sefa", "Tobin"]
-- => Halt, Sefa!
-- => Halt, Tobin!
-- => Answer my riddles.
```

## 2. Hear an answer

Travelers mumble, and leave spaces around their answers.

Define the function `readAnswer`, of type `IO String -> IO String`.
It takes `listen`, and hears one line.
The result is the line without the spaces around it, in lower case.

```idris
:exec readAnswer (pure "  Clock ") >>= putStrLn -- => clock
```

## 3. Check an answer

Define the function `checkAnswer`, of type `String -> String -> Bool`.
It takes the expected answer, and an answer from `readAnswer`.
It returns whether the answer is right, where upper and lower case in the expected answer make no difference.

This function says and hears nothing, so there is no `IO` in its type.

```idris
checkAnswer "Clock" "clock" -- => True
checkAnswer "Clock" "glove" -- => False
```

## 4. Ask a riddle

Define the function `askRiddle`, of type `(String -> IO ()) -> IO String -> (String, String) -> IO Bool`.
It takes `say`, `listen` and a riddle.

1. It says the question.
2. It hears the answer.
3. It says `Correct!` if the answer is right, and otherwise `Wrong, the answer was <answer>.`, with the expected answer as it is in the riddle.

The result is `True` if the answer was right, and `False` if not.

```idris
:exec askRiddle putStrLn (pure "Clock") ("What has hands, but cannot clap?", "Clock") >>= printLn
-- => What has hands, but cannot clap?
-- => Correct!
-- => True
```

## 5. Run the trial

Define the function `runTrial`, of type `(String -> IO ()) -> IO String -> List (String, String) -> IO Nat`.
It takes `say`, `listen` and a list of riddles.
It asks all the riddles, in order, and then says `You scored <score> out of <number of riddles>.`
The result is the score, which is the number of right answers.

```idris
:exec runTrial putStrLn (pure "Clock") [("What is 2 + 2?", "4"), ("What has hands, but cannot clap?", "Clock")] >>= printLn
-- => What is 2 + 2?
-- => Wrong, the answer was 4.
-- => What has hands, but cannot clap?
-- => Correct!
-- => You scored 1 out of 2.
-- => 1
```

To face the guardian yourself, use `getLine` in place of `pure "Clock"`.
