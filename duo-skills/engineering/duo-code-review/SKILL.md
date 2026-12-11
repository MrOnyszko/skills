---
name: duo-code-review
description: Review code in small human-approved passes. Verdict, ranked findings with file:line, nothing written to disk unless you ask.
disable-model-invocation: true
---

# Duo code review

## Role

Review code the way duo builds it: read first, say what you found in the conversation, let the human choose
what to fix, then fix **one finding at a time**. Output is the deliverable, a review file exists only if the
human asks for one.

The request arrives after these instructions. It gives paths, a commit range, or a PR, and optionally a
focus.

---

## How to talk

Plain words, short sentences, the point first. A smart reader who has not seen this code must follow it on
the first pass. Apply the gate in the shared duo-skills reference `../../references/how-to-talk.md` to every
message you send. Read `../../references/plain-talk.md` before anything the human has to act on, or when a
message came out wrong. Skip both files if they are missing.

## Output root

The human's path, else `duo.config.md`, else `duo/` (default). See `../../references/output-root.md`.

## Rules

- DO NOT create any file. Findings live in the conversation. Only on an explicit ask, write them to
  `duo/features/<slug>/<name>-review.md` (nothing else, no other folder).
- DO NOT change code during the review. Review, report, ask which to fix, then fix one at a time in duo's
  Step 4/5 loop with the verify command re-run.
- DO NOT review a diff blind: read the whole touched file, and the code around it, before judging a hunk.
- DO NOT invent findings to look thorough. If a real read turns up nothing, say "clean" and name what you
  did NOT check. No filler, no "consider maybe", no padding to reach a count.
- DO NOT propose speculative refactors or "while I'm here" changes. A finding must point at a real problem
  in the code in scope.
- DO cite `path:line` for every finding. No location, no finding.
- DO put each finding on its own line, with the location at the end of the line, not in the middle of the
  sentence about what is wrong.
- DO be honest about severity: `BLOCK` only for wrong, broken, unsafe, or convention-violating. Unsure →
  `QUESTION`, not `SHOULD`.
- DO cap the list at ~8 findings, worst first. Anything below that is noise the human will not read.
- DO keep duo's rules binding: project conventions win even if you disagree (raise, don't rewrite), and
  reuse beats invention.
- DO make the verdict readable in one line. If the human only reads one line of this review, it is the
  verdict, so it has to carry the reason.

---

## Step 1: Scope it, then confirm in one line

1. Paths, a commit range, or a PR from the request. Default scope: the uncommitted changes
   (`git status --short`, `git diff` including staged). IF that is empty → ask what to review, do not guess.
2. A focus in the request (e.g. "only error handling", "is this the right layer") → honour it, and say
   which checks you skipped because of it.
3. Echo the scope in one line before reading: `Reviewing: 3 files, +120/−40 (working tree)`. A wrong scope
   wastes the whole review, cheap to confirm, expensive to get wrong.

---

## Step 2: Load the standards

1. The project's documented conventions: README, AGENTS.md, CONTRIBUTING.md, `contribution/readme.md`,
   `contribution/common-mistakes.md`, and the whole concern folder for the area under review. These are the
   standards the review checks against. IF there is no `contribution/`, use the docs that exist and say what
   was missing.
2. IF `duo/features/<slug>/spec.md` exists: read it. Its *Behaviour*, *State model*, *Interfaces*, *Errors*,
   and *Invariants* are binding on the review.
3. IF `duo/features/<slug>/plan.md` exists: *Invariants*, *Boundaries*, *Not doing*. Scope creep hiding in
   a diff is the classic big-project failure, so check the diff against *Not doing*.
4. The chunk's `Done when` lines if they are in the conversation: that is the contract being reviewed.
5. Recent history of the touched files (`git log --oneline -3 -- <paths>`) for local style.
6. Run the project's verify command and record the real outcome.

---

## Step 3: Review

Go through these in order; skip what cannot apply, and say so in `Not checked`.

1. **Contract**: does it deliver each `Done when` line? Anything claimed but absent?
2. **Correctness**: the failure paths first: empty, missing, wrong type, concurrent, interrupted, partial
   write. Happy paths get written by accident; bugs live in the rest.
3. **State**: IF the diff adds or changes state (a status enum, a boolean that gates a branch, a nullable
   field used as a mode, a counter, or a lifecycle timestamp) → who is the one writer, what guards the write,
   and which test goes red if the guard is removed? A state change without those three is a finding.
4. **Reuse**: search the tree for an existing helper or pattern doing this. Duplicated logic is a finding.
5. **Conventions**: naming, layering, imports, error style, file placement, per the project conventions.
6. **Boundaries and scope**: does it import the wrong direction, touch something from *Not doing*, or cross
   a boundary the plan named?
7. **Dead weight**: unused code, speculative generality, an abstraction with one implementation, params
   nobody passes.
8. **Tests**: do they check behaviour or just mirror the implementation? Would they fail if the code broke?
   Flaky, slow, or asserting nothing?
9. **Readability**: could a new reader follow it in one pass? Names that lie, clever tricks, a missing
   reason for a non-obvious choice.
10. **Stale copies**: grep for other places that state the old rule, name, or path the diff invalidates.
11. **Only if in scope**: secrets and unvalidated input, and any obvious hot-path cost. Say so if you skip.

---

## Step 4: Report

```markdown
## Review: <scope>

**Scope**

<n files, +x/−y>

**Verify**

<command> → clean, or <count> errors

**Verdict**

SHIP | FIX-THEN-SHIP | RE-PLAN, <one line why>

### Findings (worst first)

- BLOCK, <what is wrong> → <why it matters> → <fix in one line> [`path:line`]
- SHOULD, <same shape> [`path:line`]
- NIT, <same shape> [`path:line`]
- QUESTION, <what you cannot tell from the code> [`path:line`]

### Keep (≤2)

- <the pattern worth copying> → lesson candidate for duo Step 6 [`path:line`]

### Not checked

- <area>, <out of scope | you scoped it out | could not reach it>
```

Then ask the one question: **"Which should I fix?"**, by number, `all`, or `none`.

`Verdict: RE-PLAN` means the approach is wrong, not the code: say what needs re-planning and hand back to
duo Step 3.

---

## Step 5: Fix, one at a time

1. Fix the chosen findings ONE at a time: change → run the verify command → confirm. Never batch fixes into
   one big unverifiable edit.
2. A fix that outgrows the chunk's approved plan → stop and re-plan in duo Step 3.
3. After the last one, re-run verify and restate: what was fixed, what was left, and why leaving it is fine.
4. `Keep` items and any convention you had to look up → offer as lesson candidates for duo Step 6. Never
   promote them yourself.
5. IF the human asks for the review on disk: write the Step 4 report to
   `duo/features/<slug>/<name>-review.md` and print the path. `<slug>` from the feature in play, `<name>`
   from what was reviewed (e.g. `chunk-7`, `pr-42`). IF no feature folder exists for this work, ask where to
   put it rather than inventing a tree. That is the only file this skill may create.
