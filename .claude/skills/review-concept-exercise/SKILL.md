---
name: review-concept-exercise
description: Review an Idris track concept exercise (exercises/concept/<slug>/) in four areas - instructions, hints and metadata; the stub; the tests; and the exemplar. Read-only; runs the exercise's tests and configlet lint, and reports findings tagged Must Fix, Suggestion or Nit, each with a suggested edit. Use when asked to review, audit or critique a concept exercise, given an exercise or concept slug, or after add-concept-exercise has written one.
---

# Review Concept Exercise

**This skill is read-only.**
Do not create, edit or delete repository files; put trial solutions in the scratchpad.
Report findings; apply them only if the user, or the `concept-cycle` skill, asks.

## Workflow

### 1. Find the exercise and its context

1. Take the exercise slug from the user.
   If they give a concept slug instead, find the exercise in `exercises.concept[]` of `config.json`.
2. Read its entry in `config.json`, and the concept's entry in `docs/learning-path-development/LEARNING_PATH_ROADMAP.md`.
3. Read the introductions of the concept and of its prerequisites, to establish what the learner knows.
4. Read `CLAUDE.md`, and **The learner** in the `review-concept-docs` skill: review the docs as that learner.

Then read every file of the exercise.

### 2. Run the checks

Follow **Verify** in the `add-concept-exercise` skill, and record the exact result of each step.
If a check cannot run, say so; never report it as passed.

### 3. Review four areas

#### A. Instructions, hints and metadata

- A short story, then numbered `## N. Title` tasks, each with the function's name, its arguments, its result, any edge cases and an example.
- Nothing needs Idris that the learner has not been taught.
- Hints have the same headings as the instructions, link to documentation, and give no line that can be copied into the solution.
- The Markdown, wording and links follow `CLAUDE.md`, and the **Common slips** of the `review-concept-docs` skill are avoided.
- `.meta/config.json` agrees with `config.json`, and each learning objective in `.meta/design.md` is taught and practised.

#### B. Stub

- It compiles, exports every name that the tests use, and has a hole for each task.
- It declares the types that the tests use, and contains no part of the solution.

#### C. Tests

- They are in task order, and each name is unique and says what is checked.
- Every task, and every example in the instructions, is covered, as are edge cases (zero, negative numbers, empty strings and lists).
- No test of an early task uses a function of a later task.
- A correct solution written differently from the exemplar passes.

#### D. Exemplar

- Idiomatic Idris, using only the concept and its prerequisites, that compiles without warnings.
- Readable by a learner, and a model of the style to copy.

### 4. Report

A summary, the checks with their results, then the findings for each area.
Tag each finding with a severity, its file and line, what is wrong, and a suggested edit:

- **Must Fix**: a failing check, a wrong or missing test, a mismatch between instructions, stub and tests, or something not taught that blocks the learner.
- **Suggestion**: clearer wording, better hints, more idiomatic code, or stronger tests.
- **Nit**: minor style or Markdown issues.

If an area has no findings, write `No issues found.`
