# Status, decisions and deferred work

This document records where the concept syllabus stands, what was decided outside the roadmap, and what is left to do.
It is for maintainers, and is not shown on the Exercism website.
It was started on 2026-12-23.

## Where things stand

- The fork has its `CLAUDE.md`, skills and helper scripts in `bin/`, adapted from the J fork.
- `LEARNING_PATH_ROADMAP.md` plans the concepts, and `flowchart.md` is generated from it.
- The docs of all 56 concepts are written, and marked ✅ in the roadmap.
  No concept exercise is written yet.
- On 2026-12-23, every example in the docs passed `bin/check-concept-docs`, both locally and with `--docker`, and every link passed `bin/check-links`.
  The docs have not been read by a person yet.

## Decisions

- **Docs first** (2026-12-23, by the user): the syllabus and the docs of every concept come first, and the exercises wait until the user asks for them.
- **Commit and push at each stage** (2026-12-23, by the user), without waiting for a review.
- **Syllabus** (2026-12-23, by Claude, not yet reviewed by the user): the concepts, their order and the stories in the roadmap.
- **`string-formatting` and `local-definitions` before `pattern-matching`** (2026-12-23, by Claude): almost every later introduction uses `\{ }` in strings, `let` or `where`, so no student should be able to skip them.
- **`arrays` and `monad-transformers`** (2026-12-23, agreed with the user): added as docs-only concepts, with most of the space for linear arrays, which students have found hard to learn.
- **Checked code in docs** (2026-12-23, by Claude): results are written as `-- => 12`, and expected errors as `-- Error: ...`, so that `bin/check-concept-docs` can compile and run every example.

## The test runner

Checked on 2026-12-23 against the `exercism/idris-test-runner` image (Idris 0.8.0), with `bin/test-exercise`.

- `results.json` is version 1: one status and one message for the whole run.
- A solution with a hole compiles, but the program stops when it reaches the hole, and the message names only that hole.
- A function with a missing case is a compile error.

## Deferred work

- **The concept exercises**: 52 are planned.
  The first, `lasagna`, sets the pattern for the rest.
- **The test runner**: before the syllabus is published, students need a result for each test, and a `task_id`.
  This needs version 3 of the results, so a change to `exercism/idris-test-runner`, and perhaps to `tester`.
- **`review-syllabus`**, the skill in the J fork that starts several agents to play students, was not adapted: its reviewers solve the exercises, so it can wait until there are some.
- Introductions are written for the exercises as planned, and need another look when each is written.
- No practice exercise has `practices` or `prerequisites`.
- *Harvest Festival* and *Cloakroom* are new stories, so they need icons, as the Lean stories may too.
