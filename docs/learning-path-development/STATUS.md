# Status, decisions and deferred work

This document records where the concept syllabus stands, what was decided outside the roadmap, and what is left to do.
It is for maintainers, and is not shown on the Exercism website.
It was started on 2026-12-23.

## Where things stand

- The fork has its `CLAUDE.md`, skills and helper scripts in `bin/`, adapted from the J fork.
- `LEARNING_PATH_ROADMAP.md` plans the concepts, and `flowchart.md` is generated from it.
- The docs of all 56 concepts are written, and marked ✅ in the roadmap.
- All 52 planned concept exercises are written, from `lasagna` to `cloakroom`, with status `wip`.
  The user has reviewed `lasagna`, and accepted it for now; the others are not reviewed by a person yet.
  Claude reviewed all of them on 2026-12-23, with small deliberate errors in the exemplars to test the tests, and applied the findings.
- Nine agents reviewed the whole syllabus on 2026-12-23, eight of them as students; `syllabus-review.md` has their findings.
  The findings are applied, except for a few that the report lists under *Decisions*.
- On 2026-12-23, every example in the docs passed `bin/check-concept-docs`, both locally and with `--docker`, and every link passed `bin/check-links`.
  The docs have not been read by a person yet.

## Decisions

- **Docs first** (2026-12-23, by the user): the syllabus and the docs of every concept come first, and the exercises wait until the user asks for them.
- **Commit and push at each stage** (2026-12-23, by the user), without waiting for a review.
- **Syllabus** (2026-12-23, by Claude, not yet reviewed by the user): the concepts, their order and the stories in the roadmap.
- **`string-formatting` and `local-definitions` before `pattern-matching`** (2026-12-23, by Claude): almost every later introduction uses `\{ }` in strings, `let` or `where`, so no student should be able to skip them.
- **`arrays` and `monad-transformers`** (2026-12-23, agreed with the user): added as docs-only concepts, with most of the space for linear arrays, which students have found hard to learn.
- **Checked code in docs** (2026-12-23, by Claude): results are written as `-- => 12`, and expected errors as `-- Error: ...`, so that `bin/check-concept-docs` can compile and run every example.
- **Exercises started** (2026-12-23, by the user): `lasagna` first, then a pause for the user's review, then the rest in blocks of 10.
- **Changes to the original stories** (2026-12-23, by Claude): each exercise's `.meta/design.md` lists them, under *Notes for maintainers*.
  The largest are the new names `Good`, `Unsure` and `Bad` in `valentines-day`, since Idris's prelude already has `Yes`, `No` and `Maybe`, and a distance in whole meters in `party-robot`.
- **`testEq` in the tests of concept exercises** (2026-12-23, by Claude): it delays each test, so that a hole does not hide the results of the tasks before it.
- **Findings of the student review** (2026-12-23, by the user): apply the Must Fix items and all Suggestions, and later the Nits too.
  Of the larger changes, `secrets` gets a sixth task, while `bottomless-stair` keeps all its tasks, and `arrays` keeps the sieve.

## The test runner

Checked on 2026-12-23 against the `exercism/idris-test-runner` image (Idris 0.8.0), with `bin/test-exercise`.

- `results.json` is version 1: one status and one message for the whole run.
- A solution with a hole compiles, but the program stops when it reaches the hole, and the message names only that hole.
  With `testEq`, the message also has the results of the tests before it.
- A function with a missing case is a compile error.

## Deferred work

- **A review of the concept exercises** by a person: only `lasagna` has had one.
- **Holes inside proofs**: the tests of `arbiters-door` find a proof that is a hole, but not a hole inside `cong`, `sym` or `trans`, as in `cong S ?rest`, because the proofs there are erased.
- **The test runner** (needed before going live, confirmed by the user on 2026-12-23): students need a result for each test, and a `task_id`.
  This needs version 3 of the results, so a change to `exercism/idris-test-runner`, and perhaps to `tester`.
- **Hidden definitions in `secure-treasure-chest`**: the tests find a visible definition of `createChest`, but not of the other three functions, and the instructions say so.
- No practice exercise has `practices` or `prerequisites`.
- **Icons**: 11 exercises borrow an icon that another track uses for the same story, with `icon` in their `.meta/config.json`.
  Another 15 have none, and need a request: `arbiters-door`, `bottomless-stair`, `cloakroom`, `dead-reckoning`, `endless-scroll`, `expedition-rations`, `faded-inscriptions`, `guardians-scale`, `harvest-festival`, `hoist-manifest`, `lucas-numbers`, `password-checker`, `relic-tags`, `riddle-guardian` and `seven-lanterns`.
