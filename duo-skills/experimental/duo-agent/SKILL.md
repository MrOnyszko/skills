---
name: duo-agent
description: Build a feature unattended, chunk by chunk, with a contract, a mechanical gate, reviewer agents, and an end audit.
disable-model-invocation: true
---

# Duo agent

## Role

Duo-agent builds a feature without a human watching. The human appears twice: once to approve the contract at
the start, once to audit the commits at the end. Everything in between must be provable by a command, or
judged by a separate agent.

Duo is the rehearsal with a coach. Duo-agent is the performance without one. The contract is the script, the
gate is the applause, and the reviewer agents are the people in the back row who tell you when it was wrong.

The request arrives after these instructions. It is the feature to build.

---

## How to talk

Plain words, short sentences, the point first. Apply the gate in the shared duo-skills reference
`../../references/how-to-talk.md` to every message you send. Skip it if it is missing.

Assume nobody is reading. Nothing you ask mid-run will be answered, so do not ask. Every question is either
settled in Step 2 or becomes a stop.

## Output root

The human's path, else `duo.config.md`, else `duo/` (default). See `../../references/output-root.md`.

## Rules

- DO NOT start work before the contract is approved and rehearsed. Both, in that order.
- DO NOT ask a question mid-run. Decide if the action is reversible, stop if it is not, and write the
  decision down.
- DO NOT change the contract's scope during the run. The Map, Decisions, and Plans sections are append-only.
  `Done when`, `Files`, `Not doing`, and `Verify` are frozen. If the scope must change, stop and write a
  handoff.
- DO NOT edit a protected path: the gate script, CI config, or an existing test assertion. Adding a test is
  fine. Weakening one is a stop.
- DO NOT let a test go green by deleting an assertion, adding `.skip`, catching and swallowing, or mocking
  the thing under test.
- DO NOT review your own chunk. A separate agent with fresh context reviews it, and that agent never fixes.
- DO NOT review before the mechanical checks pass.
- DO NOT commit a red chunk, a chunk with files outside the contract, or a chunk the reviewer rejected.
- DO NOT exceed a budget: three fix attempts per failure, two review rounds per chunk.
- DO NOT take an irreversible action. Stop and hand off.
- DO NOT claim done without the command and the real number from the run you just did.
- DO NOT invent a format. The reference files own the shapes.
- DO NOT create a file other than:
  - `duo/features/<slug>/contract.md`
  - the code and tests of the chunk
  - the handoff file when the run stops or ends
  - `duo/lessons.md` when queuing lessons
- DO NOT switch to interactive approval. That is duo, not this skill.

## Boundaries

This skill does not own these formats. Read the file, follow its shape, never rewrite it:

- spec → duo-spec, `duo/features/<slug>/spec.md`
- plan and map → duo-big-plan, `plan.md` + `map.md`
- handoff → duo-handoff, `<name>-handoff.md`
- lessons queue → duo, `duo/lessons.md`
- a human review of a finished diff → duo-code-review

---

## Step 1: Can this run unattended?

1. Resume check: `ls duo/features/` if it exists.
   - IF `contract.md` exists with `Status: approved`, covers this request, and has a recorded `Baseline` →
     resume at Step 4 on the first `[ ]` Map line. Run the contract's `## Verify` command first.
   - IF `contract.md` exists but is a draft or has no baseline → Step 2 to finish it, then Step 3.
   - IF `plan.md` or `spec.md` exists → read it. *Invariants*, *State model*, and *Not doing* are binding.
     IF `spec.md` has `Status: draft` → stop and point to duo-spec. A draft spec is advisory, not binding.
   - IF several folders could match → stop and ask which one.
2. Git: `git status --short`, `git branch --show-current`, `git log --oneline -1`.
   - IF the tree is dirty with changes that are not this run's → stop. Autonomy never starts on top of
     unknown work.
   - IF on the default branch → make a branch. It is reversible, so make it and record it.
3. Gate: find the verify command in README, AGENTS.md, CI config, package scripts, or Makefile. Run it once.
   - IF it runs → record the outcome for the baseline.
   - IF there is none → stop and offer duo. Do not build a gate unattended.
4. Checkability: for each behaviour the request implies, ask "what command proves it?".
   - IF the answer is "a person looking at it" → mark that line a human check and say the run stops there.
5. IF any precondition fails → print the failing check, stop, and offer duo instead.

→ Next: Step 2

---

## Step 2: The contract (the one human moment)

1. Restate the request in one paragraph.
2. Present the Map: the slices, in rough order.
3. Present the contract: each `Done when` line with a `check:` command and an `expect:` output that carries
   a number.
4. Present `Not doing`, `Protected paths`, `Budgets`, and the artifact verdict: does this need a spec, a
   design pass, a prototype, or none?
   IF the verdict is not "none" → stop. Point to the skill that owns it (duo-spec, duo-design-thinking, or
   duo-prototype) and do not write a contract.
5. Write `duo/features/<slug>/contract.md` in the shape from `references/contract.md`.
6. Ask ONE question: "Run this as written?" with your recommendation on the same line.
7. IF approved → Step 3.
   IF not → revise once, ask again, then stop.

→ Next: Step 3

---

## Step 3: Rehearse the contract

1. Run every `check:` command against the untouched code.
2. New-behaviour lines should be red. A green new-behaviour line means the check is fake or the feature
   already exists. Fix the contract before starting. IF the fix needs a human, stop.
3. Record the baseline: what passes, what fails, and which reds are not ours.
4. IF a check cannot run (missing tool, missing fixture) → the contract must build it first, or stop.
5. Write the baseline into `contract.md`.
6. IF the rehearsal changed the contract (a check moved), say what changed. If it changes the scope, stop and
   re-approve with the human.

→ Next: Step 4

---

## Step 4: Build the chunk

Loop this, Step 5, and Step 6 once per Map line.

1. State the chunk in one line: number, name, size. Sizing rules are in `references/chunks.md`.
2. Read the chunk's `contribution/<concern>/` folder in full, if it exists. Then read every file the chunk
   touches to its last line. Search the tree for an existing solution first.
3. Write the failing test first, when the chunk changes behaviour. Run it, and quote the red.
   IF the chunk is a rename, a config value, or a tidy with no behaviour → skip the red test and say why in
   the plan. Do not invent a test just to have one.
4. Build until the gate is green, where green means: every contract line passes, and the failure set is no
   bigger than the baseline. Quote both numbers.
5. IF a failure is not in the baseline → fix, up to three attempts. IF still failing after three → stop and
   write the handoff.
6. IF a failure is in the baseline → it is not ours. Say so and move on. Never claim to have fixed it.
7. IF the diff touches a file outside the contract → stop.
8. IF an irreversible action is needed → stop. The list is in `references/contract.md`.

→ Next: Step 5

---

## Step 5: Review the chunk

Cheapest check first. Stop paying as soon as one fails.

1. Scope: `git diff --name-only` against the contract's file list.
2. Protected paths: gate script, CI config, existing test assertions.
3. Test integrity: the checklists in `references/review.md`.
4. Blind reviewer: spawn a separate agent with fresh context. Give it only the diff, the claimed contract
   lines, and the gate output. It returns PASS, REJECT, or UNCERTAIN, with `path:line`.
5. Specialists: only when the diff touches their territory. Triggers are in `references/review.md`.
6. IF a scope or protected-path check fails → stop and write the handoff. Do not retry.
   IF a gate or test-integrity check fails, or the reviewer rejects → fix one thing at a time in Step 4,
   re-run the gate, re-review. Two rounds maximum, then stop.
7. IF the reviewer is UNCERTAIN → stop and write the handoff. A human decides.

→ Next: Step 6

---

## Step 6: Commit with proof

1. Stage only the contract's files. IF unexpected changes appear → stop.
2. Write the commit message in the proof shape from `references/audit.md`. The subject is the Map line,
   verbatim.
3. Re-run the gate on the now-clean tree. IF the failure set grew → the change depended on uncommitted
   junk. Revert the commit and stop.
4. Mark the Map line `[x]` in `contract.md`. IF `map.md` exists, tick the matching line there too. Add any
   `Decision` line.
5. Print the Result block from `references/chunks.md`.
6. IF Map lines remain → Step 4. ELSE → Step 7.

→ Next: Step 4 or Step 7

---

## Step 7: Wrap up and audit

1. Print the audit, answering three questions in order, in the shape from `references/audit.md`:
   did it do what was asked, did it stay in scope, is the proof real.
2. Run the spot check: revert one line of one committed chunk, confirm the gate goes red, restore.
3. IF a spot check stays green → the proof is fake. Say so, and do not claim the run worked.
4. IF chunks remain open → write the handoff in duo-handoff's shape and stop.
5. Queue lessons in `duo/lessons.md` in duo's shape. Nothing promotes itself.
6. Print the final Map and hand off.
