---
name: add-concept-exercise
description: Write a complete concept exercise for the Exercism Idris track, given a concept slug. Creates exercises/concept/<slug>/ with the stub, tests, exemplar, build files and all docs, adds the entry to config.json, then verifies it. Use when asked to add, write, scaffold or port a concept exercise for a concept.
---

# Add Concept Exercise

Full documentation is at <https://exercism.org/docs/building/tracks/concept-exercises>.
Follow the Markdown, wording and link style in `CLAUDE.md`: in particular, no contractions.

`exercises/concept/lasagna/` (concept `basics`) is the model for every concept exercise: read it before starting, and copy its structure.
If an exercise teaches you something that this skill or `CLAUDE.md` has wrong or leaves out, correct them.

## Before starting

- The concept must already exist in `concepts/<concept>/` and in `concepts[]` of `config.json`.
  If it does not, follow the `add-concept` skill first.
- Each concept is taught by exactly one exercise, so check that no entry in `exercises.concept[]` already lists this concept.
- Read the concept's entry in the roadmap, `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`: its **Prerequisites**, **Teaches** list and **Concept Exercise** idea.
  The exercise may use only its own concept plus those up its prerequisite chain.
- Read the source exercise that the roadmap names, or find one with the `find-concept-exercises` skill.
- Read **Idris**, **Exercise layout** and **The test runner** in `CLAUDE.md`, and `docs/learning-path-development/STATUS.md`.
- Decide which items of the concept's **Teaches** list the tasks will practise.
  An exercise need not practise everything in `about.md`.
- Plan the tasks so that each adds new functions, rather than changing a function from an earlier task.
- The author is `colinleach`, unless the user says otherwise.

## Files to create

`bin/new-concept-exercise` creates the build files, `.docs/introduction.md.tpl` and `.meta/config.json`, and adds the entry to `config.json`.
The rest is written by hand.

In `exercises/concept/<slug>/`, where `<Pascal>` is the slug in `PascalCase`:

- `src/<Pascal>.idr`: the stub.
  Every name that the tests use is defined, with its type signature and `export`, and its body is a hole:

  ```idris
  module Lasagna

  export
  preparationTime : Integer -> Integer
  preparationTime layers = ?preparationTime_rhs
  ```

  The stub declares the types that the tests use, with `public export` when the tests need the constructors.
  A type that the tests use must exist before anything compiles, so a task cannot be to declare it.
- `.meta/Exemplar.idr`: the reference solution, with the same `module` line as the stub, using only the concept and its prerequisites.
- `test/src/Main.idr`, written by hand, in task order.
  Copy the helper `testEq` from `lasagna`, which delays each test's evaluation: with a plain `test "..." (assertEq ...)`, one hole anywhere hides every result.
  Any other helper, such as one for `Bool` or `Double` results, needs a `Lazy` argument and the `pure ()` line too.
  Start each test's name with its task, as in `testEq "1. expected minutes in the oven" expectedMinutesInOven 40`, since the runner reports no tasks.
  Aim for 3 or more tests per task, including the edge cases from the instructions.
- `<slug>.ipkg`, `pack.toml` and `test/test.ipkg`, copied from `lasagna` and renamed.
- `.docs/introduction.md.tpl`: `# Introduction`, a blank line, and `%{concept:<concept>}`.
  Generate `.docs/introduction.md` with `bin/configlet generate -e <slug> -u -y`; never edit it by hand.
- `.docs/instructions.md`: a short story, then a `## N. Title` section per task.
  Each section names the function, says what each argument means and what it returns, and shows an example with its result.
- `.docs/hints.md`: a `## General` section, then a section per task with the same headings as the instructions.
  Hints point towards the right idea and link to documentation, and never give a line that can be copied into the solution.
- `.meta/design.md`: the sections Goal, Learning objectives, Out of scope, Concepts, Prerequisites.
- `.meta/config.json`: `authors`, `files` (`solution`, `test` and `exemplar`), `blurb`, and `forked_from` if adapted from another track.

Then add an entry to `exercises.concept[]` in `config.json`, in syllabus order, with `slug`, `name`, `uuid` (from `bin/configlet uuid`), `concepts`, `prerequisites` and `"status": "wip"`.

## Verify

Run each of these from the repository root, and fix anything that fails.
`bin/check-concept-exercise --trials DIR <slug>` does steps 1 to 4 in one run, and `bin/check-links <slug>` checks the links in the hints.
Put trial solutions in the scratchpad, never in the exercise directory.

1. The exemplar passes: `bin/test-exercise exercises/concept/<slug>`.
2. The stub compiles: with `--stub`, the status is `fail`, with a message about an unimplemented hole, and not `error`.
   With only the last task unfinished, the results of the others are shown too.
3. Wrong solutions fail: try a few plausible mistakes, and one correct solution written differently from the exemplar, which should pass.
   For a concept that the compiler checks, such as proofs, check that the mistake gives `error`.
4. Each example in the instructions gives the result shown.
5. Each learning objective in `.meta/design.md` is taught in the introduction, and practised in a task.
6. `bin/configlet fmt -e <slug> -u -y`, then `bin/configlet lint`, `bin/configlet generate` and `bin/check-prerequisites`.
   Add a pattern for the concept to `FEATURES` in `bin/check-prerequisites`, if one can be written.
7. `git status` shows no `build/` directory, and changes only where you expect them.

## Finish

Correct the concept's entry in the roadmap if the exercise turned out different from the plan, and run the `flowchart` skill.
Summarize the exercise for the user: the tasks, the source it was adapted from, what changed, and the checks that ran.
If the story is new, mention that it needs an icon (`request-exercise-icon`), but request one only if asked.
