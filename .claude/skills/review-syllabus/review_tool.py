#!/usr/bin/env python3
"""Helper for the review-syllabus skill.

Run from the root of the Idris track repository:

    review_tool.py prepare OUT [--batch-size N] [--only CONCEPT ...]
    review_tool.py run OUT REVIEWER EXERCISE SOLUTION.idr
    review_tool.py exemplar OUT REVIEWER EXERCISE
    review_tool.py runs OUT
    review_tool.py verify OUT [-j N]

prepare   fills OUT, a new or empty directory outside the repository, with:
          - snapshot/   the concepts and concept exercises, without design.md and exemplars;
          - exemplars/  the exemplars, which only this tool should read;
          - brief.md    the reviewers' brief, with each concept's prerequisite chain;
          - batches.md  the concepts split into batches, in prerequisite order;
          - reports/    an empty directory for the reviewers' reports.
          With --only, the batches have just these concepts.
run       runs an exercise's tests in the test runner's Docker image, on a
          reviewer's solution, prints the result, and logs it in OUT/runs/.
exemplar  prints an exercise's exemplar, once this reviewer has run an attempt.
runs      prints a table of the runs of all the reviewers.
verify    runs every exemplar, which must pass, and every stub, which must
          compile and stop at a hole, or fail because names are private.

All but prepare read only OUT, so they work from any directory.
"""

import argparse
import json
import re
import shutil
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

HERE = Path(__file__).resolve().parent
IMAGE = "exercism/idris-test-runner"
TIMEOUT = 60  # seconds, inside the container
ROADMAP = Path("docs/learning-path-development/LEARNING_PATH_ROADMAP.md")


def planned_prerequisites():
    """The prerequisites in the roadmap, for concepts that have no exercise."""
    found = re.findall(
        r"^### `([\w-]+)`.*?^- \*\*Prerequisites\*\*: (.*?)$",
        ROADMAP.read_text(),
        re.M | re.S,
    )
    return {slug: re.findall(r"`([\w-]+)`", text) for slug, text in found}


def load_syllabus(config):
    """Return (order, exercises, ancestors); order lists prerequisites first."""
    exercises = {}
    for ex in config["exercises"].get("concept", []):
        if ex.get("status") == "deprecated":
            continue
        for concept in ex["concepts"]:
            exercises[concept] = ex
    listed = [c["slug"] for c in config["concepts"]]
    planned = planned_prerequisites()
    prereqs = {
        c: exercises[c]["prerequisites"] if c in exercises else planned.get(c, [])
        for c in listed
    }

    ancestors = {}

    def find(c, path=()):
        if c in path:
            sys.exit(
                "error: the prerequisites have a cycle: " + " -> ".join(path + (c,))
            )
        if c not in prereqs:
            sys.exit(f"error: `{path[-1]}` has an unknown prerequisite `{c}`")
        if c not in ancestors:
            ancestors[c] = set(prereqs[c]).union(
                *(find(p, path + (c,)) for p in prereqs[c])
            )
        return ancestors[c]

    for c in listed:
        find(c)

    # config.json's order, except that a concept never comes before a
    # prerequisite; concepts with no exercise go last.
    order, waiting = [], [c for c in listed if c in exercises]
    while waiting:
        c = next(c for c in waiting if ancestors[c] <= set(order))
        order.append(c)
        waiting.remove(c)
    order += [c for c in listed if c not in exercises]
    return order, exercises, ancestors


def split(items, size):
    """Split items into runs of at most size, as even as possible."""
    count = -(-len(items) // size)
    base, extra = divmod(len(items), count)
    result, start = [], 0
    for i in range(count):
        end = start + base + (i < extra)
        result.append(items[start:end])
        start = end
    return result


def prepare(out, size, only):
    if not Path("config.json").exists() or not Path("exercises/concept").is_dir():
        sys.exit("error: run this from the root of the track repository")
    repo = Path.cwd().resolve()
    out = out.resolve()
    if out == repo or repo in out.parents:
        sys.exit("error: OUT must be outside the repository")
    if out.exists() and any(out.iterdir()):
        sys.exit(f"error: {out} is not empty")

    order, exercises, ancestors = load_syllabus(
        json.loads(Path("config.json").read_text())
    )
    if unknown := set(only) - set(order):
        sys.exit(f"error: unknown concepts: {', '.join(sorted(unknown))}")
    snapshot = out / "snapshot"
    ignore = shutil.ignore_patterns("design.md", "Exemplar.idr", "build")
    shutil.copytree("concepts", snapshot / "concepts", ignore=ignore)
    shutil.copytree(
        "exercises/concept", snapshot / "exercises/concept", ignore=ignore
    )
    shutil.copy("config.json", snapshot)
    (out / "reports").mkdir()
    (out / "runs").mkdir()
    (out / "exemplars").mkdir()
    for ex in exercises.values():
        source = Path("exercises/concept") / ex["slug"]
        shutil.copy(
            source / ".meta/Exemplar.idr", out / "exemplars" / f"{ex['slug']}.idr"
        )

    table = [
        "| Concept | Exercise | Concepts the learner knows |",
        "| --- | --- | --- |",
    ]
    for c in order:
        known = ", ".join(a for a in order if a in ancestors[c]) or "(none)"
        name = exercises[c]["slug"] if c in exercises else "(docs only)"
        table.append(f"| {c} | {name} | {known} |")

    brief = (HERE / "brief.md").read_text()
    for key, value in {
        "{{OUT}}": str(out),
        "{{TOOL}}": str(Path(__file__).resolve()),
        "{{REPO}}": str(repo),
        "{{CHAINS}}": "\n".join(table),
    }.items():
        brief = brief.replace(key, value)
    (out / "brief.md").write_text(brief)

    lines = ["# Batches", ""]
    chosen = [c for c in order if not only or c in only]
    batches = split(chosen, size)
    for i, batch in enumerate(batches, 1):
        lines += [f"## batch-{i}", ""]
        first = set.intersection(
            *(ancestors[c] for c in batch)
        )
        before = [a for a in order if a in first and a not in batch]
        lines.append(
            "Known to the learner in every concept of this batch: "
            + (", ".join(before) or "nothing")
            + "."
        )
        lines.append("")
        for c in batch:
            lines.append(
                f"- {c} ({exercises[c]['slug'] if c in exercises else 'docs only'})"
            )
            unrelated = [
                d
                for d in batch
                if d != c
                and d not in ancestors[c]
                and c not in ancestors[d]
            ]
            if unrelated:
                lines.append(f"  - on another branch from: {', '.join(unrelated)}")
        lines.append("")
        (out / f"batch-{i}").mkdir()
    (out / "structure").mkdir()
    (out / "batches.md").write_text("\n".join(lines))

    taught = sum(c in exercises for c in chosen)
    print(
        f"{taught} concepts with an exercise, {len(chosen) - taught} docs only, "
        f"{len(batches)} batches"
    )
    print(f"Wrote {out}/: snapshot/, brief.md, batches.md, reports/")


def run_tests(out, slug, solution=None):
    """Return (status, message) of a solution's text, or of the stub.

    The status is pass, fail or error, from the test runner, or timeout.
    """
    source = out / "snapshot/exercises/concept" / slug
    if not source.is_dir():
        sys.exit(f"error: no concept exercise `{slug}` in the snapshot")
    files = json.loads((source / ".meta/config.json").read_text())["files"]
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp) / slug
        shutil.copytree(source, work)
        if solution is not None:
            (work / files["solution"][0]).write_text(solution)
        # What the image writes belongs to root, so it stays in the container,
        # and the result comes back on standard output. The limit is inside the
        # container too, so that none is left running.
        script = (
            "cp -r /mnt/exercise /solution && "
            f'timeout -k 5 {TIMEOUT} bin/run.sh "$0" /solution /solution >&2; '
            "status=$?; "
            'if [ "$status" = 124 ] || [ "$status" = 137 ]; then echo timeout; '
            "else cat /solution/results.json; fi"
        )
        done = subprocess.run(
            ["docker", "run", "--rm", "--network", "none", "--memory", "1500m"]
            + ["--mount", f"type=bind,src={work},dst=/mnt/exercise,ro"]
            + ["--entrypoint", "sh", IMAGE, "-c", script, slug],
            capture_output=True,
            text=True,
            errors="replace",
        )
    if done.stdout.strip() == "timeout":
        return "timeout", f"stopped after {TIMEOUT} seconds, or out of memory"
    try:
        result = json.loads(done.stdout)
    except json.JSONDecodeError:
        sys.exit(f"error: the test runner gave no result:\n{done.stderr[-2000:]}")
    message = re.sub(r"\x1b\[[0-9;]*m", "", result.get("message") or "")
    return result["status"], message


def log_of(out, reviewer, slug):
    if not (out / reviewer).is_dir():
        sys.exit(f"error: no reviewer `{reviewer}`: use the name of your batch")
    return out / "runs" / f"{reviewer}--{slug}.txt"


def run(out, reviewer, slug, solution):
    log = log_of(out, reviewer, slug)
    status, message = run_tests(out, slug, solution.read_text())
    with log.open("a") as file:
        file.write(status + "\n")
    print(f"run {len(log.read_text().split())} of {slug}\nstatus: {status}")
    if message:
        print(message)
    return 0 if status == "pass" else 1


def exemplar(out, reviewer, slug):
    path = out / "exemplars" / f"{slug}.idr"
    if not path.is_file():
        sys.exit(f"error: no concept exercise `{slug}`")
    if not log_of(out, reviewer, slug).exists():
        sys.exit("error: attempt the exercise first, with the `run` command")
    print(path.read_text(), end="")
    return 0


def runs(out):
    print("| Exercise | Reviewer | Runs | First | Last |")
    print("| --- | --- | --- | --- | --- |")
    for log in sorted((out / "runs").iterdir()):
        reviewer, slug = log.stem.split("--", 1)
        results = log.read_text().split()
        print(f"| {slug} | {reviewer} | {len(results)} | {results[0]} | {results[-1]} |")
    return 0


def verify_exercise(out, slug):
    problems = []
    status, _ = run_tests(out, slug, (out / "exemplars" / f"{slug}.idr").read_text())
    if status != "pass":
        problems.append(f"exemplar: {status}")
    status, message = run_tests(out, slug)
    hole = status == "fail" and "unimplemented hole" in message
    if not hole and not (status == "error" and "is private." in message):
        problems.append(f"stub: {status}")
    return slug, problems


def verify(out, jobs):
    bad = 0
    slugs = sorted(path.stem for path in (out / "exemplars").iterdir())
    with ThreadPoolExecutor(jobs) as pool:
        for slug, problems in pool.map(lambda s: verify_exercise(out, s), slugs):
            print(f"{slug}: {'; '.join(problems) or 'ok'}")
            bad += bool(problems)
    print(f"\n{len(slugs)} exercises, {bad} with problems")
    return 1 if bad else 0


def main():
    parser = argparse.ArgumentParser(
        description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter
    )
    commands = parser.add_subparsers(dest="command", required=True)
    p = {}
    for name in ("prepare", "run", "exemplar", "runs", "verify"):
        p[name] = commands.add_parser(name)
        p[name].add_argument("out", type=lambda text: Path(text).resolve())
    for name in ("run", "exemplar"):
        p[name].add_argument("reviewer")
        p[name].add_argument("exercise")
    p["run"].add_argument("solution", type=Path)
    p["prepare"].add_argument("--batch-size", type=int, default=7)
    p["prepare"].add_argument("--only", nargs="+", default=[], metavar="CONCEPT")
    p["verify"].add_argument("-j", "--jobs", type=int, default=8)
    args = parser.parse_args()
    if args.command == "prepare":
        if args.batch_size < 1:
            parser.error("--batch-size must be at least 1")
        prepare(args.out, args.batch_size, args.only)
        return 0
    if args.command == "run":
        return run(args.out, args.reviewer, args.exercise, args.solution)
    if args.command == "exemplar":
        return exemplar(args.out, args.reviewer, args.exercise)
    if args.command == "runs":
        return runs(args.out)
    return verify(args.out, args.jobs)


if __name__ == "__main__":
    sys.exit(main())
