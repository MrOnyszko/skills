# The contract

The contract is the run's definition of done. It is the only thing the reviewer and the audit compare the
code against, so it has to exist before any code does, and it has to be checkable.

`duo/` is the default output root. It may be scratch or tracked. Never delete the contract without asking.
The durable record of what the run promised is in the commit messages (`audit.md`).

## File shape

`duo/features/<slug>/contract.md`

```markdown
# Contract: <slug>

Status: draft | approved <YYYY-MM-DD> · branch: <name> · level: commit unattended, human audits at end

## Verify

`<the one gate command>`
expect: exit 0, `<n>` passed, `<n>` failed, `<n>` lint errors

## Baseline

Run on `<sha>` before any change:

- `<n>` tests pass, `<n>` fail, `<n>` lint errors
- pre-existing reds not ours: `<list>` (or "none")

## Map

- [ ] 1. <slice>
- [ ] 2. <slice>

## Done when

- [ ] C1 · <observable statement>
  check: `<command>`
  expect: `<output containing a number>`
- [ ] C2 · <observable statement>
  check: `human`
  stops the run at this line

## Not doing

- <thing> · <why it is out of scope>

## Files

- <path> · <new | edit> · <what changes there>

## Protected paths

- `<gate script>`, `<CI config>`, existing assertions in `<test paths>`

## Budgets

- fix attempts per failure: 3
- review rounds per chunk: 2
- files touched per chunk: <n>
- run stops at: any human check, any protected-path change, any irreversible action

## Decisions

- <YYYY-MM-DD> · chunk N · <what I decided alone> · <why> · reversible: yes

## Plans

<append one Plan block per chunk, in the shape from chunks.md>
```

## Kinds of check

Only the first three are allowed to carry a `Done when` line on their own.

| Kind | Who runs it | Allowed |
|---|---|---|
| tool | a shell command | always; this is the backbone |
| script | a script the run writes | yes, committed with the chunk |
| reviewer | a separate agent | yes, but never the only check |
| human | a person | no, it stops the run |

A line with `check: human` is a blocker, not a task. Say how many of those the run has before it starts. If
the answer is more than zero, say which chunk they sit after.

## Rules for writing one

1. Every line names a command the agent actually has, not a command the project ought to have.
2. Every `expect` carries a number: `12 passed`, `0 errors`, `HTTP 200`, `3 rows`. "Works" is not an expect.
3. A line must be false before the work and true after. If it is true before, the feature already exists or
   the check checks nothing.
4. Lines are observable from outside. Never "the function exists" when "the endpoint returns 200" is
   available.
5. Keep the count small. Three to six lines for a medium feature. A contract with twenty lines is a spec
   pretending to be a checklist.
6. A line that needs a person is marked `human` and named as a stop.
7. Every line maps to at least one Map slice. A line no slice produces is a hole.

## The rehearsal

Run before any code changes. This is the cheapest anti-theatre test there is.

1. Run every `check:` on the untouched tree.
2. New-behaviour checks must be red. A green one is a contract bug, fix it now.
3. Existing-behaviour checks should be green, unless the feature is a fix.
4. Record the pre-existing reds. Without this list, every later claim of "fixed" and "no regressions" is
   unverifiable.
5. A check that cannot run at all (missing binary, missing fixture) is not a check. Either the contract
   builds the tool first, or the line goes.
6. Paste the real output into `Baseline`, not a summary.

## What green means

A repo with pre-existing failures can never exit 0, so green is defined against the baseline, not as an
absolute:

1. Every contract line passes.
2. The set of failures is no bigger than the baseline set. Same failures, same count, or fewer.
3. Nothing new fails. A new failure is the run's, always.

Both numbers get quoted in every Result and every commit. `412 passed, 12 failed (same 12 as baseline)` is an
honest green. `412 passed, 13 failed` is not, even if the new failure looks unrelated.

A repo that is fully green at baseline uses the simpler rule: exit 0.

## Budgets and why they exist

- **Fix attempts: 3.** The first fix is a real attempt, the second usually is too, the third is where it
  starts guessing. After three, the failure is a design problem, not a typo.
- **Review rounds: 2.** Author fixes, reviewer re-reads. A second rejection means the chunk and the reviewer
  disagree about what the chunk is, which is a human question.
- **Files per chunk: 5.** Above that the chunk stops being reviewable in one sitting and a diff check
  becomes useless.
- **Wall clock, if the harness offers one.** A run that has been going for hours without a commit is stuck,
  not thorough.

A budget that trips is a **stop**, not a warning. Print which budget tripped, which chunk, and what was left.

## Irreversible actions (stop, do not decide)

- data migration, destructive SQL, anything that rewrites stored data
- deleting files, branches, or directories outside the chunk's own new files
- force push, rebasing shared history, rewriting a commit somebody else has
- changing secrets, keys, auth config, or environment files
- changing a public interface, wire format, or database schema that other code reads
- installing or upgrading a dependency
- touching production config or infrastructure
- spending money, calling a paid API
- anything that leaves the repository

Everything else is reversible. Make the call, record it under `Decisions`, and keep moving.

## Protected paths

The gate belongs to the human. The run may grow the gate (add a check) but never soften it (delete a check,
loosen an assertion, widen a matcher, add a skip).

Protected by default:

- the verify script, Makefile target, or package script that the gate runs
- CI config and any test runner config
- assertions inside existing tests
- any baseline or snapshot the gate compares against

A chunk that needs to touch one of these is a stop, even if the change looks harmless. Snapshot updates are
the classic trap: regenerating them makes the gate green while proving nothing.

Changing a protected path is the one case where the run asks for a human. Say which path, why, and stop.
