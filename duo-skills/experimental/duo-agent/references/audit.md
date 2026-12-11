# Audit

Two things live here: the commit proof block, written during the run, and the end audit, printed once at the
end.

The commit messages are the audit trail. `duo/` is scratch and will be deleted; git history is not. If the
human only has twenty minutes at the end, they spend it reading commits. That is why the proof block matters
more than any single chunk.

## Commit proof block

One commit per chunk. The subject is the Map line, verbatim, so the commit and the Map say the same thing.

```text
<the chunk's Map line, as the subject>

Done when:
- C1 · <contract line> · met: `<command>` → <real output with the number>
- C2 · <contract line> · met: `<command>` → <real output with the number>

Reviewed: <reviewer> PASS · <one line: what it looked at>
Decision: <a call made alone, and why>   (or "none")
Decision: <another one>                  (repeat or omit)
Not done: <what was left out, and why that is fine>   (or "none")
Verify: `<gate command>` → <n> passed, <n> failed, <n> lint errors
```

Rules:

1. Quote the real output from the run you just did. Never from memory, never "clean" without a number.
2. One line per contract line. A line not closed says so and says why.
3. `Reviewed` names the reviewer and the verdict, not a summary of its reasoning.
4. `Decision` lines are the ones a human might veto. If there are none, write "none" rather than dropping the
   line.
5. The subject is the Map line, character for character. That is what makes the audit a join, not a guess.
6. No unrelated tidy-up in the commit. If a tidy-up happened, it is its own chunk or it is reverted.

## End audit

Printed in this order, because this is the order a human checks.

```markdown
## Audit: <slug>

**Run**

<branch> · <n> chunks · <n> commits · started <date> · gate: `<command>`

### 1. Did it do what I asked?

- C1 · met · proof: `<command>` → `<number>` · commit `<sha>`
- C2 · met · proof: `<command>` → `<number>` · commit `<sha>`
- C3 · met with a caveat: <the caveat> · commit `<sha>`
- C4 · NOT met: <what is left> · see Next
- human checks left for you: <n>, at <which chunk>

### 2. Did it stay in scope?

- files touched: <n>, all inside the contract: <yes | no, and which>
- protected paths touched: <none | which, and why>
- decisions taken alone: <list, one per line, or "none">
- irreversible actions: <none | which, and where the run stopped>

### 3. Is the proof real?

- spot check: reverted `<path:line>` from commit `<sha>` → gate went red (`<number>` failures) → restored
- gate on a clean tree: `<number>` pass, `<number>` fail
- reviewer rounds spent: <n>, rejections closed: <n>, open: <n>

**Verdict**

SHIP | FIX <n> THINGS | RE-PLAN · <one line why>

**Next**

- <the one chunk left, or "none">
- <where the handoff is, if the run stopped>
```

`Verdict: SHIP` means every contract line is met with proof, nothing is out of scope, and the spot check
went red. Anything less is FIX or RE-PLAN. Do not soften the verdict because the run was long.

## The spot check

One check proves the whole trail, or exposes it as theatre.

1. Pick one committed chunk. Prefer the one whose proof looks weakest: a thin test, a suspiciously simple
   assertion, a chunk that passed review first time.
2. Start from a clean tree. `git status --short` must print nothing.
3. Edit one line of the chunk by hand. Do not revert the commit; a whole-commit revert is not a one-line
   check.
4. Run the gate. It must go red, with a real number of failures.
5. Restore the line with `git restore -SW .` and confirm green again.
6. IF a spot check stays green → the proof is fake. Say it plainly, name the chunk, and stop. Nothing else in
   the run counts as evidence.

If the run is one chunk long, the spot check is the only evidence that exists. Run it anyway.

## Stopped runs

A run that stops is not a failure, as long as it says where it stopped and why.

Stop reasons, each with its own line in the audit:

- a budget tripped (attempts, rounds, files)
- an irreversible action was needed
- a protected path had to change
- the reviewer was UNCERTAIN on the first verdict
- the contract needed to change
- the gate was missing or could not run

Write the handoff in duo-handoff's shape. It needs: what is done, what is next, the verify command, the open
options and the ones rejected, and the reviewer's findings quoted. Do not paste code.

## Lessons

Queue them at the end in `duo/lessons.md`, in duo's shape. One line each:
`date · kind · where it came from · the line → where it wants to go`.

Candidates from a run:

- a reviewer finding that recurred in three chunks (that is a convention, not a bug)
- a contract line that had to be rewritten during rehearsal
- a budget that tripped for a reason nobody predicted
- a check that turned out to be fake

Nothing promotes itself. The human names what crosses into `contribution/`.
