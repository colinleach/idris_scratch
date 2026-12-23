---
name: find-concept-exercises
description: Search the other Exercism tracks for concept exercises and concept docs that teach a given concept, and recommend which to adapt for the Idris track. Use when asked which tracks have an exercise for a concept, what another track did for it, or where to start on a new Idris concept.
---

# Find Existing Concept Exercises

`../../exclones/` (that is, `/home/colin/Dropbox/code/exclones/`) holds read-only clones of every Exercism track.
Its `CLAUDE.md` describes the layout.

## Search the index

Two index files sit at the top of `../../exclones/`:

- `concept_exercises.md`: one line per concept, `concept [N]: track/exercise, ...`.
  Search it with `grep -i '^<slug>' concept_exercises.md`.
- `concept_exercises.tsv`: one row per exercise, with columns `track`, `exercise`, `status`, `concepts`.

Concept slugs are kept as each track spells them (`string` and `strings` are separate entries).
Keep searches loose: try singular and plural, synonyms (`maybe` / `options` / `nil`, `data-types` / `custom-types` / `variants` / `discriminated-unions`, `interfaces` / `type-classes` / `traits`), and a partial match.

If the index looks stale, it can be refreshed with `./update-all.sh && python3 concept_exercises.py` in `../../exclones/`; ask before running it, since it pulls every clone.

## Read the content, not only the slug

For each promising candidate, read `exercises/concept/<exercise>/.docs/instructions.md` and `.meta/design.md` in that track.
The syllabi in `../ocaml_scratch/`, `../j_scratch/`, `../d_scratch/`, `../ballerina_scratch/`, `../scheme_scratch/`, `../free-pascal_scratch/` and `../fortran_scratch/` (`concepts/` and `exercises/concept/` in each) are other sources, and newer than their clones.
Many tracks reuse the same story (`lasagna`, `log-levels`, `mixed-juices`, `cars-assemble`).
A story that fits Idris matters more than an exact slug match.

Also note whether the candidate teaches one concept or several: the Idris syllabus keeps one concept per exercise.

## What to return

1. A short table of candidates: track, exercise, concepts taught, status (`wip`, `beta`, ...).
2. A recommendation of which to adapt, and why.
   Prefer Julia and R for stories, in the user's own style, and OCaml, Lean, Elm and Gleam for content.
   Flag exercises that teach several concepts at once, since they would need splitting, and stories that depend on something Idris makes awkward: mutation, loops, exceptions, class hierarchies, or values of mixed types in one list.
   Flag, too, any task whose point is a runtime error that Idris rules out when it compiles, such as an index out of range: it may fit a dependent type better.
   A story that already has a website icon saves requesting one.
