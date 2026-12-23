# Review of the syllabus by student reviewers

This is a review from a student's point of view, made with the `review-syllabus` skill.
It is for maintainers.
The findings describe the syllabus as it was at the commit below; *Decisions*, at the end, says what has been applied since.

## Method

- **Date and commit**: 2026-12-23, commit `3aa8b3e`, with a clean working tree.
- **Scope**: all 56 concepts, and all 52 concept exercises. Practice exercises were left out.
- **Reviewers**: eight student reviewers and one structure reviewer, each a new agent with no knowledge of how the syllabus was written.
  The students knew only each concept's prerequisites, and attempted each exercise before they could see its exemplar.
- **Batches**: as the tool proposed, except that `equality-proofs` moved from batch 7 to batch 8, next to the proof concepts that build on it.

| Batch | Concepts |
| --- | --- |
| 1 | `basics` to `string-formatting` |
| 2 | `pattern-matching` to `natural-numbers` |
| 3 | `totality` to `function-composition` |
| 4 | `folds` to `ordering` |
| 5 | `operators` to `functors` |
| 6 | `applicatives` to `laziness` |
| 7 | `streams` to `dependent-pairs` |
| 8 | `equality-proofs`, `proof-arguments`, `decidable-equality`, `quantities`, and the four concepts with docs only |
| structure | the syllabus as a whole, the track files, and readiness |

Every finding under *Must Fix* was reproduced independently of the reviewer, as the table says.
Of the Suggestions and Nits, only a few that make claims about Idris were checked again.
No finding was dropped as false.
Two were changed: a gap in the tests of `password-checker` was raised from Suggestion to Must Fix, and the points about launching moved to *Structure and readiness*.

## Summary

The syllabus is in good shape: the order, prerequisites and stories work, and the reviewers solved all 52 exercises from the docs alone.

- **First runs**: 36 of 52 exercises passed on the first run.
  Of the other 16, five were meant to fail (`lasagna`, `party-robot`, `lillys-lasagna-leftovers`, `election-day`, and `secure-treasure-chest`, whose stub does not compile by design).
  The other 11 were real mistakes, put right within one or two more runs.
- **Content to correct**: 15 items, nearly all of them one or two sentences.
  The most serious are false statements about Idris in prose, which no script can check.
- **What blocks a launch**: the test runner's results have no status for each test and no `task_id`, which needs work in another repository.
  The test command shown to students is also wrong, but that is a small fix.

## Must Fix

| # | File | Problem | Fix | How confirmed |
| --- | --- | --- | --- | --- |
| 1 | `exercises/shared/.docs/tests.md`, `docs/TESTS.md` | `pack test hello-world` is shown for every exercise. | `pack run test/test.ipkg`, which needs no name. | In a copy of `lasagna`: the first gives `Unknown package: hello-world`, the second passes. |
| 2 | `concepts/basics/introduction.md:20`, `about.md:26`; `concepts/local-definitions/about.md:60`; `expedition-rations/.docs/hints.md:24` | A type signature is said to be compulsory, but simple definitions work without one. | "Always write the signature: Idris can work out only some types by itself." It is required after `export`, and for a function that matches on patterns. | `foo = 3` and `bar x = x * 2` compile, also in the test runner; `neg True = False` gives `No type declaration`. |
| 3 | `factory-sensors/.docs/instructions.md:29`, `.docs/hints.md` | `open` is a keyword, and the obvious name for the reading of the door. The only message is `Couldn't parse declaration.` | Say so, and suggest `isOpen`. Do the same in the hints of `treasure-factory`. | The exemplar with `open` in place of `isOpen` gives this error; no doc mentions it. |
| 4 | `concepts/equality-proofs/introduction.md:58`, `about.md:110,122` | `rewrite proof in expression` cannot be typed as shown, since `proof` is a keyword. | `rewrite same in expression` | `Couldn't parse declaration.` |
| 5 | `concepts/decidable-equality/introduction.md:10-11` | `Yes proof` and `No proof`: the same keyword. | `Yes same` and `No different`, as in `about.md`. | `Expected '=>' or 'impossible'.` |
| 6 | `concepts/quantities/introduction.md:30`, `about.md:38` | After matching on a linear value, its parts are said to need using. That is true only of parts that the constructor marks with `1`. | Correct both sentences, and show a constructor with `1` fields in the introduction, since tasks 3 to 5 depend on it. | `dup (x, y) = (x, x)` compiles with a linear pair; a constructor with `1` fields rejects the same kind of mistake. |
| 7 | `concepts/views/about.md:134` | "This needs `:exec`" is false: the REPL works out `mergeSort`. | Delete the sentence, and show an ordinary expression. | `mergeSort [3, 1, 2]` gives `[1, 2, 3]`. |
| 8 | `concepts/laziness/about.md:50` | `if` is said to be an ordinary function. It is built-in syntax. | Speak only of `&&`, and mention `ifThenElse` as a function that also exists. | With `ifThenElse` replaced by one with its branches exchanged, `if` does not change. |
| 9 | `captains-log/.docs/instructions.md:86` | "`rndSelect` does not accept it" is true only before matching on the list. | "so `rndSelect starships` does not compile", and hints for both ways. | `rndSelect (x :: xs)` after a clause for `[]` passes every test, and `about.md` teaches it. |
| 10 | `secure-treasure-chest/.docs/instructions.md:21` | The tests are said to check every modifier, but `public export` on all four functions passes. | Add a `failing` block for `createChest`, and soften the sentence for the other three. | The runner gives `pass`. With the new block, the exemplar passes and the wrong solution gives `error`. |
| 11 | `concepts/io/introduction.md:54` | `for_ [1..n] $ \i => ...` uses ranges and `$`, which are not up the chain of `io`. | A list and parentheses, as in the exemplar. | No earlier introduction in the chain has either; found by two reviewers. |
| 12 | `concepts/totality/about.md:152`, `concepts/equality-proofs/about.md:169` | Idris is said to run only total functions inside a type. | A proof has to be marked `total`, since `bad : 1 = 2` with `bad = bad` is accepted otherwise. A function in a type that never ends can hang the compiler. | A `covering` function worked in a proof, `bad` compiled, and a function that loops hung the compiler for 20 seconds. |
| 13 | `concepts/functors/introduction.md:9`, `fin/introduction.md:40`, `randomness/introduction.md:34` | `the` is taught in no introduction, only in `numbers/about.md`. | One sentence and an example in the introduction of `numbers`. | A search of all introductions. |
| 14 | `concepts/ordering/introduction.md:52`, `folds/introduction.md:31` | Lambdas with two parameters are explained only in `higher-order-functions/about.md`. | One sentence and an example in the introduction of `higher-order-functions`. | A search of all introductions. |
| 15 | `password-checker/test/src/Main.idr:48` | A solution that checks the last three rules in the wrong order passes. | Test `"ABCDEFGHIJKL"` (no lowercase letter) and `"Abcdefghijkl"` (no digit). | The wrong order passes now, and fails with the two tests; the exemplar passes them. |

The first trap in the repository's `CLAUDE.md`, "Every top-level function needs a type signature", has the same mistake as item 2.

## Themes

1. **Prose is where the mistakes are.**
   Every code block compiles, and all scripts pass, but items 2, 4 to 8 and 12 are false or unusable statements in sentences.
   Code in backticks inside a sentence deserves the same trial as a block.
2. **The sentence that a student needs is only in `about.md`.**
   This was the most frequent finding, in about 20 concepts.
   Usually, one sentence or example has to move into the introduction.
3. **A few additions to early introductions help many later concepts:**
   - `numbers`: `the`, and the message `Can't find an implementation for Fractional Integer.`, which two exercises produced;
   - `higher-order-functions`: lambdas with several parameters, and `(+)` as a function, used in `folds`, `applicatives` and `vectors`;
   - `basics`: what the REPL is and how to start it, the notation `-- Error:`, `'` in names, and a list of keywords that make tempting names (`open`, `proof`, `total`), as the message is usually `Couldn't parse declaration.`
4. **Some examples are close to the solutions**: in the introductions of `recursion`, `currying`, `type-level-functions` and `dependent-pairs`, and in `about.md` of `natural-numbers`, `folds`, `streams` and `recursion`.
5. **Compiler messages in the hints work well.**
   Where a hint quotes the message, the reviewers recovered at once; where none did, they lost runs.
6. **"Equation" and "clause"** are both used for the same thing.
   The early concepts teach "equation", and later ones say "clause" without introducing it.
7. **`Z` and `S`** appear in the `about.md` of five concepts whose chain does not have `natural-numbers`: `recursive-types`, `implicit-arguments`, `bitwise-operations`, `io` and `state`.

## Findings by concept

Numbers such as "Must Fix 2" refer to the table above.
Here, *introduction* and *about* are files of the concept, and *instructions*, *hints*, *stub* and *tests* belong to its exercise.

### basics (lasagna)

**Minor fixes.** Must Fix 2.
The docs cover everything, and the output with a hole was just as described.

- **Suggestion**, introduction, line 71 and about, line 200: a lower-case first letter is a convention for functions, but a rule for parameters. Separate the two.
- **Suggestion**, introduction, line 87: say that students may add definitions of their own.
- **Suggestion**, introduction: explain the REPL, with `pack repl src/Lasagna.idr`, and the notation `-- Error:`.
- **Suggestion**, about: show briefly how a program prints, with `main` and `putStrLn`, since `io` comes very late.
- **Nit**, tests: three examples from the instructions are not tested.

### booleans (annalyns-infiltration)

**Ready.** Passed on the first run.

- **Nit**, about, line 89: in JavaScript every array counts as true, so the comparison fits lists only in Python.

### numbers (currency-exchange)

**Minor fixes.** See Must Fix 13.
Task 6 took three runs, because of `/` on an `Integer`.

- **Suggestion**, introduction, lines 27-38, and hints, line 7: show and explain `Can't find an implementation for Fractional Integer.`
- **Suggestion**, exercise: task 6 is hard for the third exercise. Give the helper for the rate in the stub, or suggest it in the hints.
- **Nit**, introduction, line 76: `minus 7 3` does not show that `minus` stops at `0`; use `minus 3 7`.
- **Nit**, about, line 106: at the REPL, dividing by zero prints an unfinished expression, not an error.
- **Nit**, tests: line 177 is out of line, and the example of task 1 is not tested.

### conditionals (cars-assemble)

**Ready.** The second run passed; parentheses were missing after `cast`.

- **Suggestion**, introduction, line 46: `else` must be indented further than the definition. In the first column it gives `Expected 'else'.`, pointing at the `else` itself (confirmed).
- **Suggestion**, hints, lines 22-23: a calculation to be converted by `cast` needs parentheses.

### local-definitions (expedition-rations)

**Minor fixes.** Must Fix 2.

- **Suggestion**, introduction, line 23: say that names in a `let` need no signature.
- **Nit**, introduction, line 33: explain the numbers in `cost 5 + cost 12`.

### strings (log-levels)

**Ready.** The second run passed; numbers had been joined with `++`, which hint 4 covers.

- **Suggestion**, introduction, line 56: the position and length for `substr` are of type `Nat`.
- **Nit**, tests: the examples of tasks 1 to 3 are not tested.

### string-formatting (party-robot)

**Ready.**

- **Nit**, introduction, line 49: `replicate` needs `Data.String`, and the exercise does not use it.
- **Nit**, introduction, line 31: give the order of the arguments in words.
- **Nit**, tests, line 22: out of line.

### pattern-matching (blackjack)

**Ready.** Passed on the first run.

- **Suggestion**, introduction, line 67: the cases of a `case` must start in the same column.
- **Suggestion**, introduction: mention `:t` on a hole here at the latest, and link `interactive-editing` from about.

### data-types (valentines-day)

**Ready.** Passed on the first run.

- **Suggestion**, introduction, line 74: values cannot be shown by a program, yet the REPL prints them. Say so, since the instructions show such results.

### tuples (tisbury-treasure-hunt)

**Ready.** Passed on the first run.

- **Suggestion**, introduction, line 81: show `==` on tuples in code, as task 3 needs it.
- **Nit**, hints, line 16: say that `substr` needs no import.
- **Nit**: `fizzBuzz` in the introduction has the shape of `followClue`, and the nested tuple types of task 4 are a lot to read.

### maybe (pizza-slices)

**Ready.** Passed on the first run.

- **Nit**, about, line 118: `<` and `>` work on `Maybe` too.

### lists (tracks-on-tracks-on-tracks)

**Ready.** Passed on the first run.

- **Suggestion**, introduction, line 65: explain the pattern `[name]`, which task 7 needs.
- **Nit**, introduction, line 37: say that `'` is part of the name `head'`.
- **Nit**: six of the seven tasks are one call, and task 7 is a jump.

### recursion (bird-count)

**Minor fixes.** The second run passed; `head'` had no import.

- **Suggestion**, introduction, lines 41-57: `doubleAll` and `hasNegative` are nearly the solutions of two tasks. Change at least one.
- **Suggestion**, hints, line 6: a recursion that does not end gives only the message `Killed`. Quote it.
- **Suggestion**, introduction, line 73: explain `max`.
- **Suggestion**, introduction, lines 66-81: say that the exercise needs no accumulator. Keep the section, as `folds` relies on it.
- **Nit**, hints: `head'` needs `import Data.List`; a pattern with `::` needs parentheses.
- **Nit**, introduction, line 43: explain why `2 * x :: doubleAll xs` needs no parentheses.
- **Nit**, about, lines 14 and 88: `total'` and `addToFirst` are close to two solutions.

### natural-numbers (pipers-pie)

**Ready.** Passed on the first run, and the hardest exercise so far.

- **Suggestion**, about, lines 43-45: `factorial` is the full solution of task 1. Use another function, such as `sumTo`.

### totality (bottomless-stair)

**Minor fixes.** Must Fix 12.
Passed on the first run, and the introduction shows just the pattern that is needed.

- **Suggestion**, about, line 113, and introduction, line 70: a total function may call one marked `partial` that is really total (confirmed). What matters is what the function does.
- **Suggestion**, exercise: the structure reviewer finds it the hardest of the first half, and would drop `toBinary` or `commonDivisor`. The student reviewer had no difficulty.
- **Nit**, about, line 6: "some clause fits every argument" can be misread.
- **Nit**, about, line 40: "some argument must be smaller" is a simplification.

### records (bandwagoner)

**Ready.** Passed on the first run.

- **Suggestion**, instructions, line 35: say that two records with a field `name` are no problem.
- **Nit**, introduction, lines 44-53: show an update that uses the old value.

### higher-order-functions (cheese-club)

**Ready.** See Must Fix 14.
Passed on the first run.

- **Suggestion**, introduction: explain `(+)` as a function.
- **Suggestion**, about, line 99: `partition` returns a tuple, which is not in the chain. Link the concept.
- **Nit**, introduction, line 47: give the results of `any` and `all` for an empty list.

### chars (squeaky-clean)

**Minor fixes.** Passed on the first run, by guessing that `toLower` works on a `Char`.

- **Suggestion**, introduction, line 14: show `toLower` on a character, without an import (confirmed).
- **Nit**, introduction, line 17: "only the ASCII characters" is not exact for `isSpace` (confirmed).
- **Nit**, about, line 151: link the Tuples concept for `strUncons`.

### list-comprehensions (boutique-suggestions)

**Minor fixes.** Passed on the first run.

- **Suggestion**, introduction, line 35, and about: `seats` uses `Char`, which is on another branch. Use strings.
- **Suggestion**, introduction, line 61: show `let` in a block with its result.
- **Nit**, introduction, lines 5-11: `[1..0]` counts down, and is `[1, 0]` (confirmed).

### currying (coordinate-transformation)

**Ready.** Passed on the first run.

- **Suggestion**, introduction, lines 45-51: `stretch` and `twice` are close to tasks 2 and 4. Use something other than points.

### function-composition (high-school-sweetheart)

**Minor fixes.** Passed on the first run.

- **Suggestion**, tests, lines 60-61: a wrong line in the heart shows two strings of 14 lines each. Add a test of the line with the initials alone.
- **Suggestion**, instructions, line 23: with `.`, the parameter in the stub has to go.
- **Nit**, about, line 48: other operators bind as weakly as `$`.
- **Nit**, about, lines 40-44: Elixir's `|>` fills the first argument, not the last; and data as the last argument is a convention.

### folds (librarians-ledger)

**Minor fixes.** Must Fix 14.
Passed on the first run.

- **Nit**, about, line 133: `largest` is the solution of task 3.
- **Nit**, about, line 150: link "vectors".
- **Nit**, introduction: the sentence about `where` repeats `local-definitions`.

### recursive-types (pizza-pricing)

**Ready.** Passed on the first run.

- **Suggestion**, about, line 4: the learner does not know `Nat` as `Z` and `S` yet.
- **Nit**, introduction, line 40: "clause" is not introduced.

### generics (treasure-chest)

**Ready.** Passed on the first run.

- **Nit**, introduction, lines 64-65: `convert` is nearly the solution of task 2.

### implicit-arguments (lillys-lasagna-leftovers)

**Minor fixes.**

- **Suggestion**, and the most useful one here, introduction, line 53, and about, line 126: show a function with a default calling another. The caller's value is not passed on by itself (confirmed), and only a hint says so, although tasks 3 and 5 test it.
- **Suggestion**, instructions, lines 20-83: state the default values. That the types are in the stub is a decision in `design.md`, since the tests need them to compile.
- **Suggestion**, about, lines 83-87: explain `S k`, or match on `0`.
- **Nit**: the exercise practises only default arguments, not implicit type variables.

### either (password-checker)

**Minor fixes.** Must Fix 15.
The second run passed; `replicate` had no import.

- **Suggestion**, stub, line 1: add `import Data.String`, or mention it in the hint for task 3.
- **Suggestion**, exemplar: `replicate (length password) '*'` is simpler.
- **Suggestion**, about, lines 47-56: `report'` does not give the same text as `report`.

### interfaces (airport-robot)

**Ready.** Passed on the first run.

- **Nit**, about, line 54: a missing method is an error only if it has no default.
- **Nit**, about, line 157: link `folds` for `sum`.

### ordering (blorkemon-cards)

**Ready**, after Must Fix 14.
Passed on the first run.

- **Suggestion**, hints, line 11: a helper has to stand above the implementation that uses it.

### operators (dead-reckoning)

**Minor fixes.** Passed on the first run.

- **Suggestion**, introduction, line 22: explain plain `infix`, which the stub uses.
- **Suggestion**, introduction, line 29: a type needs `Num` before `Neg`.
- **Nit**, introduction, line 24: the function needs an `export` of its own, beside the one of the fixity.
- **Nit**, about, line 61: show an example of `abs`.

### monoids (harvest-festival)

**Ready.** Passed on the first run.

- **Suggestion**, introduction, lines 8-16: say why numbers have no `<+>`.
- **Nit**, introduction, line 27: patterns beside an operator need no parentheses, although `data-types` says that they do.

### maps (high-score-board)

**Ready.** Passed on the first run.

- **Suggestion**, introduction, lines 19-25: the REPL shows how a map is built inside, so use `kvList`.
- **Nit**, introduction, line 27: the keys need a type that can be compared.
- **Nit**, about: link `sets`, which no `about.md` links to.

### sets (gotta-snatch-em-all)

**Ready.** Passed on the first run.

- **Suggestion**, introduction, line 52: show how to count the values, which two tasks need.
- **Nit**, instructions, task 3: no example.

### bitwise-operations (secrets)

**Minor fixes.** Passed on the first run.

- **Suggestion**, introduction, lines 33-38 and 58-59: show the results in binary.
- **Suggestion**, introduction and about: `.|.` binds less tightly than `==`, so it needs parentheses in a comparison (confirmed).
- **Suggestion**, introduction, line 62: the amount of a shift has the type `Fin 8`.
- **Suggestion**, exercise: four tasks are bullets of the introduction, and nothing is decrypted. Add a task that combines them. Two reviewers said so.
- **Nit**, about, lines 127-129: link the concepts for `Z`, `S` and recursion.

### modules (secure-treasure-chest)

**Minor fixes.** Must Fix 10.
Eight runs, most of them deliberate trials of modifiers.

- **Suggestion**, introduction, line 31: say when `public export` is right for a definition.
- **Nit**, introduction, lines 44-46: a namespace and a type with the same name make the error hard to read.

### functors (faded-inscriptions)

**Minor fixes.** Must Fix 13.
Passed on the first run.

- **Suggestion**, introduction: show a function for any functor, as task 3 is one.
- **Suggestion**, about, line 72: sets are an exception to "any type with a parameter".
- **Nit**, exemplar: `lists` says that a pattern with `::` needs parentheses, but the one in the `case` has none.

### applicatives (hoist-manifest)

**Ready.** Passed on the first run.

- **Suggestion**, introduction: explain why `<*>` takes a function that is already inside. Only about does, and task 2 asks for it.
- **Nit**, introduction: the example has three clauses for four combinations.

### monads (go)

**Ready.** Passed on the first run.

- **Suggestion**, introduction: a step without `<-` must give `()`.
- **Suggestion**, about: link `monad-transformers`, here and in `io`.
- **Nit**, instructions, tasks 2 and 3: the types are missing.

### io (riddle-guardian)

**Minor fixes.** Must Fix 11.
Passed on the first run.

- **Suggestion**, introduction: `trim'` removes every space, and fails a test if it is copied into task 2. Rename it.
- **Suggestion**, introduction: show `if` between two actions, which task 4 needs.
- **Suggestion**, about: link `natural-numbers` for `repeat'`.
- **Nit**, about: `unsafePerformIO` exists, so write "no safe function".
- **Nit**, exemplar: `filter (== True)` is better as `filter id`.

### mutable-references (election-day)

**Ready.**

- **Nit**, about: `$` is not in the chain.

### randomness (captains-log)

**Minor fixes.** Must Fix 9 and 13.

- **Suggestion**, hints, task 6, and introduction: quote `Can't find an implementation for Random Integer.`, which cost the reviewer a run.
- **Nit**, instructions, line 22: the prompt would be `CaptainsLog>`, not `Main>`. That these blocks are marked `text` is a decision in `design.md`.
- **Nit**, introduction: "which holds whole numbers" is ambiguous.
- **Nit**, introduction, line 44: `randomColour` has a British spelling; so has `colour` in the about of `bitwise-operations`.
- **Nit**, tests, task 2: a range that is too long by one is found in only about 20% of runs.

### state (relic-tags)

**Ready.** Passed on the first run, and the best progression of its batch.

- **Suggestion**, introduction: show `modify` in code.
- **Nit**, about: `S n` is not in the chain; write `n + 1`.

### laziness (endless-scroll)

**Minor fixes.** Must Fix 8.
Passed on the first run.

- **Suggestion**, about: explain `:exec printLn (...)`, since `io` is on another branch.
- **Nit**, blurb: the scroll in it is a drum in the story.

### streams (lucas-numbers)

**Ready.** Passed on the first run.

- **Suggestion**, introduction, line 47: show matching on a stream with `x :: xs`.
- **Suggestion**, introduction, line 62: show a recursive call that is rejected.
- **Suggestion**, introduction, line 56: `takeBefore` never ends if no element fits.
- **Nit**, about, line 45: `fibonacci` is the solution of task 1.
- **Nit**, hints, line 5: `take` and `head` are on the page of the prelude.

### vectors (elyses-enchantments)

**Minor fixes.** The third run passed, after two errors about lengths.

- **Suggestion**, hints, line 7: a mismatch of lengths does not always mean that a card was lost.
- **Suggestion**, hints, line 28: quote `plus n 1 and S n`.
- **Suggestion**, introduction, lines 28-33: say that `n` stands for a number, not a type.
- **Suggestion**, introduction, line 61: explain `zipWith` and `(+)`.
- **Suggestion**, about, lines 106-111: `swapEnds` swaps the first two elements.
- **Nit**, about, line 131: mention `snoc` and `init`.

### fin (seven-lanterns)

**Minor fixes.** Must Fix 13.
Passed on the first run.

- **Suggestion**, introduction, line 43: show literals in patterns, with no `_` needed. `pattern-matching` says that one always is.
- **Suggestion**, introduction, lines 36 and 59: say how `finS` differs from `FS`.
- **Nit**, introduction, line 37: "the REPL" is not introduced.

### indexed-types (treasure-factory)

**Ready.** Passed on the first run, and the best match of concept and exercise in its batch.

- **Suggestion**, introduction, line 25: explain the arrow in `DoorState -> Type`.
- **Suggestion**, about, lines 71-73: `Fin` is on another branch.
- **Suggestion**, hints, line 5: `open` is a keyword here too.
- **Nit**, hints, line 24: "belong into" should be "go into".

### type-level-functions (factory-sensors)

**Needs work**, for Must Fix 3 and the next point.

- **Suggestion**, introduction, lines 26-71, and about, lines 43-50: only `Reading` is marked `public export`, so another module gets `Name Sens.Lamp is private.` (confirmed). Mark all three definitions.
- **Suggestion**, introduction: the example uses the names of the exercise, so tasks 1 and 2 are close to copying.
- **Suggestion**, introduction, line 65: show the example that fails, from about.
- **Nit**, about, line 120: avoid the name `total'`.

### dependent-pairs (elyses-transformative-enchantments)

**Minor fixes.** Passed on the first run.

- **Suggestion**, introduction, lines 40-43: `report` is task 5 with other words.
- **Suggestion**, introduction, line 24: a pattern in a `let` has not been taught.
- **Suggestion**, hints, line 25: `fromList` makes task 4 one line.
- **Nit**, about, line 99: "use `toVect` on the list" is unclear.
- **Nit**: neither the docs nor the exercise use `Fin`, so `vectors` would do as the prerequisite.

### equality-proofs (arbiters-door)

**Minor fixes.** Must Fix 4 and 12.
The second run passed; `rewrite` went the wrong way.

- **Suggestion**, introduction, line 58: mention `sym` for an equation that is the wrong way round, as task 6 needs.
- **Suggestion**, about: show matching with `Refl`, which `decidable-equality` relies on.
- **Nit**, introduction, line 71: `{n : Nat} ->` is not needed or explained.
- **Nit**, instructions, line 14: explain `public export`, as `cloakroom` does.

### proof-arguments (guardians-scale)

**Minor fixes.** The second run passed; a clause had a name where the proof needs `x :: xs`.

- **Suggestion**, introduction, line 12: show `NonEmpty` in code, and how a pattern gives the proof. Tasks 3 and 4 depend on it.
- **Suggestion**, about, line 64: with the short form `LTE load 5 =>`, the proof is not erased.
- **Suggestion**, about, line 51: mention that the search for a proof stops at a depth of 50.

### decidable-equality (faceid-2)

**Minor fixes.** Must Fix 5.
The second run passed; a `_` clause cannot be impossible, and the hint covers that.

- **Suggestion**, introduction, line 59: explain `\case`.
- **Nit**, hints, line 22: taking the faces apart first is not necessary.
- **Nit**, introduction, line 68: a wrong `decEq` that never ends does compile.
- **Nit**, exercise: task 1 has nine nearly identical equations.

### quantities (cloakroom)

**Docs need work**, for Must Fix 6; the exercise is ready.
Passed on the first run.

- **Suggestion**, about, lines 57-71: explain `namespace`.
- **Nit**, instructions: `rainyEvening` can be written without `handInBoth`.

### views (docs only)

**Minor fixes.** Must Fix 7.

- **Suggestion**, introduction, lines 10-16: `compare`, `LT`, `EQ` and `GT` come from `ordering`, which is not a prerequisite. Explain them, or change the example. Two reviewers said so.
- **Suggestion**, introduction, line 26: the prelude has another type named `SnocList`.

### monad-transformers (docs only)

**Ready.**

- **Suggestion**, introduction, line 46: show `EitherT` in code with its import, or leave it to about.

### arrays (docs only)

**Minor fixes.**

- **Suggestion**, introduction, line 38: explain `Int`.
- **Suggestion**, introduction, lines 43-44: explain `IArray` and the argument `id`.
- **Suggestion**, about: it has about 400 lines, so consider moving the sieve elsewhere. The space for linear arrays is a decision in `STATUS.md`.

### interactive-editing (docs only)

**Minor fixes.** Every command in the table exists.

- **Suggestion**, about, lines 119-126: show the file that the line numbers refer to. `:gd` works only on a type with no definition.
- **Suggestion**, about, lines 94-95: `:gd` may also write a function that never ends.
- **Nit**, introduction, line 14, and about, line 21: Idris lists `count` before `name`.
- **Nit**, about, line 83: link `vectors`.

## Structure and readiness

### Order and difficulty

The order is sensible for a newcomer, and difficulty rises steadily.
Possible exceptions are `currency-exchange` and `bottomless-stair`, which are hard for their place, and `secrets`, which is easy.

### Concepts with no exercise

All four can be reached only through the `about.md` of other concepts, and `monad-transformers` only from `state`.
The reviewer expects them not to appear on the website's concept map, but could not check this.
Link them from more places, and list them in `docs/LEARNING.md`.

### Track files

- **Suggestion**, `docs/LEARNING.md`: its one link is for readers who know Haskell or OCaml. Start with the syllabus.
- **Suggestion**, `docs/RESOURCES.md`: *Functional Programming in Idris 2* is missing, and the IRC channel on freenode is probably out of date.
- **Suggestion**, `config.json`: `indent_size` is `4`, but all code uses 2 spaces.
- **Suggestion**, `config.json`: the key feature "Type classes" should speak of interfaces, and "Multithreaded" has no concept.
- **Suggestion**, `README.md`: `bin/test` covers only practice exercises.
- **Suggestion**, instructions of `go`, `coordinate-transformation` and `guardians-scale`: some tasks do not give a type or say that the stub has it.
- **Nit**, `docs/ABOUT.md`: "Hugs style" means nothing to newcomers.
- **Nit**, `docs/INSTALLATION.md`: it says nothing about a permanent `PATH`, editors or Windows.

### Before a launch

1. Correct the Must Fix items.
2. Change the test runner to version 3 of the results, with a status for each test and a `task_id`.
   This is known, and listed in `STATUS.md`.
   The number at the start of each test's name could supply the `task_id`.
3. Have a person read at least the first 12 concepts and exercises, since only `lasagna` has been reviewed by one.
4. Move the files upstream, if the maintainers agree.
5. Last of all, change the status of the 52 exercises from `wip`, and set `status.concept_exercises` to `true`.

Useful at the same time:

- **Icons**: the reviewer found no image for 26 of the 52 slugs.
  Eleven of these could borrow the icon that another track uses for the same story.
  The other 15 need a request: `arbiters-door`, `bottomless-stair`, `cloakroom`, `dead-reckoning`, `endless-scroll`, `expedition-rations`, `faded-inscriptions`, `guardians-scale`, `harvest-festival`, `hoist-manifest`, `lucas-numbers`, `password-checker`, `relic-tags`, `riddle-guardian` and `seven-lanterns`.
- **Practice exercises**: none of the 58 has `practices` or `prerequisites`.

## Checks

| Check | Run by | Result |
| --- | --- | --- |
| `review_tool.py verify` | the main session | 52 exercises, 0 with problems |
| `bin/check-concept-docs` | student reviewers | 56 concepts, 0 problems |
| `bin/check-concept-exercise` | student reviewers | 52 exercises, 0 problems |
| `bin/check-links` | structure reviewer | 163 links on 117 pages, 0 problems |
| `bin/configlet lint` | structure reviewer | passed |
| `bin/configlet generate` | structure reviewer | every introduction is up to date |
| `bin/check-prerequisites` | structure reviewer | 0 errors, 0 warnings, 5 notes on redundant prerequisites |

Every planned check ran.
The results in the rows for reviewers are as they reported them.

## Decisions

On 2026-12-23, the user decided to apply the Must Fix items and all Suggestions, and later the Nits too.

Applied on the same day:

- all 15 Must Fix items, and the same mistake in `CLAUDE.md`;
- the Suggestions, except those below.
  Where a Suggestion offered a choice, the smaller change was made.

Four Suggestions needed no change, as the material had it already:

- `currency-exchange`: the hints for task 6 already suggest a function for the rate;
- `coordinate-transformation` and `guardians-scale`: the instructions already say which types are in the stub;
- the point about the REPL in `fin`: the introduction of `basics` explains it now.

The user decided on the larger changes separately, on the same day:

- `secrets` has a new sixth task, which combines the operations, and decrypts a message;
- `bottomless-stair` keeps `toBinary` and `commonDivisor`;
- `arrays` keeps the sieve in `about.md`.

In `config.json`, the key feature "Multithreaded" became "Total functions", since six features are needed, and "Type classes" became "Interfaces".

The 11 icons that can be borrowed are set up, and the other 15 are not requested yet.

The Nits are applied, except for these:

- `dependent-pairs` keeps `fin` as its prerequisite, although it does not use it.
  This is a decision in the exercise's `design.md`: `fin` is the easier way to use a length, so it comes first.
- Nits that only describe an exercise, and ask for no change, or for a new design: the one-line tasks of `tracks-on-tracks-on-tracks`, the nested tuples and the likeness to `fizzBuzz` in `tisbury-treasure-hunt`, the nine equations in `faceid-2`, and the lack of implicit type variables in `lillys-lasagna-leftovers`.

The test of `captains-log` for a range that is too long by one now finds it in more than 99% of runs, with 45000 numbers instead of 2000.
