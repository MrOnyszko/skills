# Review

The run has no human watching, so the reviewer replaces the person who would have said "no, wait". Two rules
make that work: the reviewer never fixes, and the reviewer never knows what the author was thinking.

## Order: cheapest first

Stop paying the moment one step fails.

| # | Step | Cost | Fail means |
|---|---|---|---|
| 1 | gate | seconds | chunk is not done, back to Step 4 |
| 2 | scope diff | instant | chunk touched files it should not have, stop |
| 3 | protected paths | instant | chunk softened the gate, stop |
| 4 | test integrity | one agent or a read | proof is fake, back to Step 4 |
| 5 | blind reviewer | one agent | chunk is wrong or unclear, fix and re-review |
| 6 | specialists | one agent each | conditional, only when triggered |

A lint failure never reaches an agent. A rejected reviewer never reaches a specialist.

## 1. Scope diff

```bash
git diff --name-only
git status --short
```

Compare against `## Files` in `contract.md`.

- IF a path is not listed and is not a new test for a listed behaviour → stop. Say which path and why it is
  not covered.
- IF a planned path is missing → the chunk is not finished. Back to Step 4.
- IF the diff includes formatting churn, a lockfile, or generated files → stop and ask. Autonomy has no
  business regenerating things nobody planned.

## 2. Protected paths

```bash
git diff --name-only -- <gate script> <ci config> <test paths>
git diff -U0 -- <test paths> | grep -E '^-.*(assert|expect|should|toBe|toEqual)'
```

A removed assertion line is a stop, always. A changed assertion is a stop unless the contract line explains
it. Snapshot or baseline files regenerated is a stop.

## 3. Test integrity

Read the test diff, not the test file. The question is: would this test still fail if the code broke?

Stop if the diff does any of these:

- removes or comments out an assertion
- adds `.skip`, `.only`, `xit`, `xdescribe`, `@pytest.mark.skip`, or a disabled test
- wraps the assertion in a try/catch, or swallows the failure
- changes `toBe` to `toBeTruthy`, or any matcher that got wider
- mocks or stubs the exact unit under test, so the test verifies the mock
- asserts on a snapshot nobody can read
- adds a test that passes before the code change (proved by the rehearsal)

A new test is only proof if it was red during Step 3 and green at Step 4. That is the whole reason the
rehearsal exists.

## 4. Blind reviewer

Spawn a separate agent, in a fresh context, with a brief like this one. Fill the brackets and nothing else.
Do not paste the conversation.

```text
You are reviewing one chunk of an autonomous change. You did not write it, you do not know what the
author was thinking, and you will not fix it. Judge only what is in front of you.

Inputs

- diff: <git diff output>
- contract lines claimed: <C1, C2, quoted>
- gate output: <command and raw output>
- files the chunk was allowed to touch: <list>

Answer in this order. Cite path:line for every answer. No suggestions to rewrite, only locations.

1. Does the diff do what the claimed lines say? Name anything claimed but missing, and anything present
   but not claimed.
2. Is any file touched that the allowed list does not cover?
3. Do the tests check the claimed behaviour, or do they mirror the implementation? Look for removed
   assertions, skips, swallowed errors, widened matchers, and mocks of the unit under test.
4. Is any protected path touched, or any existing test weakened?
5. Would a reader who never saw the plan follow this diff in one pass? Name the first line they would
   stumble on.

Verdict: PASS | REJECT | UNCERTAIN
Findings: at most 5, worst first, each as `SEVERITY · what is wrong · why it matters [path:line]`.
Severity: BLOCK | SHOULD | QUESTION.
```

Give the reviewer nothing else. Not the plan, not the earlier chunks, not the last verdict. If it knows what
you meant, it agrees with what you meant.

## Reviewer rules

- Read-only. It reports; the author fixes.
- Fresh context every chunk.
- Never sees another reviewer's verdict, so it cannot anchor on agreement.
- Every finding carries `path:line`. No location, no finding.
- Cap at 5 findings. A reviewer with 20 findings is reviewing the codebase, not the chunk.
- It may say UNCERTAIN. That is honest, not a failure.
- It never edits the gate, or proposes that the gate be edited.

## Verdicts

| Verdict | Meaning | Next |
|---|---|---|
| PASS | the chunk is what it claims | commit |
| REJECT | a real problem, located | fix, one at a time, then re-review |
| UNCERTAIN | cannot be settled from the diff | stop and write the handoff |

A reject that says "this is wrong" without a location is a UNCERTAIN in disguise. Ask it for the line, or
treat it as UNCERTAIN.

## 5. Specialists (conditional)

Only when the diff touches the territory. Each is a separate agent with the same read-only rules.

| Trigger in the diff | Specialist asks |
|---|---|
| auth, session, permissions, tokens | can an unauthorised caller reach this? |
| user input, file paths, URLs, SQL, HTML | is it validated and escaped at the boundary? |
| data model, migration, stored format | does old data still read? |
| state machine, status enum, mode flag, nullable-as-mode, counter | who is the one writer, what guards the write, and which test goes red if the guard is removed? |
| public API, CLI flag, wire format | does a caller break? |
| threads, queues, retries, timers | what happens on double delivery or interruption? |
| secrets, keys, env files, logging | does anything sensitive reach a log or a commit? |

No trigger, no specialist. Running all six on every chunk doubles the cost for nothing.

## Two rounds, then stop

1. Round 1: reviewer rejects, author fixes one finding at a time, gate re-run, reviewer re-reads.
2. Round 2: same again.
3. A second reject ends the run. The chunk goes into the handoff with the reviewer's findings quoted.

Two agents that keep disagreeing are not converging, they are negotiating. A human settles it later.
