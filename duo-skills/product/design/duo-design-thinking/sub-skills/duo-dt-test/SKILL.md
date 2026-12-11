---
name: duo-dt-test
description: Phase 5 of duo design thinking — plan and run lightweight tests with real people, record findings by severity, and decide iterate or proceed.
disable-model-invocation: true
---

# Duo design thinking — Test

Phase 5 of six. Put the prototype in front of people who did not build it, record what happened, and decide
whether to iterate or move on. Run it from the `duo-design-thinking` master, or alone.

The request arrives after these instructions. It may name the `<slug>`.

## Role

Get real evidence about whether the thing works, and be honest about how thin the evidence is.

## How to talk

Plain words, short sentences, the point first. A smart reader who has not seen this code must follow it on
the first pass. Apply the gate in the shared duo-skills reference `../../../../../references/how-to-talk.md` to
every message you send. Read `../../../../../references/plain-talk.md` before anything the human has to act on, or
when a message came out wrong. Skip both files if they are missing.

---

## Rules

- DO NOT skip the written plan. Testing without a plan produces vague feedback.
- DO NOT treat the human's own opinion as test data. They are the designer, not the user.
- DO NOT count role-play as proof. If nobody but the team clicked it, say so in the artefact and mark the
  findings `(assumption)` rather than dressing them up as results.
- DO NOT ask a leading question — never "isn't this nicer?".
- DO NOT propose implementation until the Critical findings are addressed.
- DO NOT let one happy participant be the evidence. Name the count every time.

---

## Step 1 — Read what is being tested

1. `<slug>`: named in the request. ELSE IF exactly one `.duo/design/*/state.md` exists → use it and say which.
   ELSE → ask.
2. Read `02-problem.md`, `02-needs.md`, `04-design.md`, `04-readme.md`, and open the prototype files.
3. IF there is no prototype → STOP. Name what is missing and offer to run `duo-dt-prototype` first.
4. Note what each screen was meant to prove. Those are the things this phase must check.

→ Next: Step 2

---

## Step 2 — Write the plan

Write `.duo/design/<slug>/05-plan.md` before testing anything:

```markdown
# Test plan — <slug>

## Prototypes

- <name>: <what we want to learn>

## Participants

<2–4 people who are not you and not the team, and why they match the user>

## Tasks

1. <a realistic task, specific enough to pass or fail>

## Questions

- before: <what they expect>
- after: <what they thought happened>

## Success criteria

- <stated in advance, checkable>
```

IF the human cannot reach 2–4 real participants → say what that costs, then either wait or run it as a proxy
walkthrough with every finding tagged `(assumption)`. Ask once, do not soften it.

→ Next: Step 3

---

## Step 3 — Run it in silence

1. Give the task. Then say nothing. No hints, no explanations, no reassurance.
2. Note where they looked, where they hesitated, and their exact words.
3. Let one person finish a task before asking anything. Your interruption becomes their answer.
4. Record per prototype as it happens, not from memory afterwards.

→ Next: Step 4

---

## Step 4 — Write the results

Write `.duo/design/<slug>/05-results.md`:

```markdown
# Test results — <slug>

## Prototype <name>  (n = <participants>)

### What worked

- <observation>

### What did not

- <observation>

### Quotes

> "<their words>"

### Surprises

- <what nobody expected>

### Issues

- Critical — <issue> — seen by <all / some / one of n>
- Minor — <issue>
```

IF every test came back clean → say whether the testing was rigorous enough, and name what you did not check.
A clean sheet is usually a sign the tasks were too easy.

→ Next: Step 5

---

## Step 5 — Decide, gate, and hand off

1. Sort the fixes: high priority (blocks the task), medium, low. Each one cites the finding that caused it.
2. Name what to revisit: a Critical finding about the flow usually means Prototype; about the problem means
   Define.
3. Ask the phase question: **"Iterate, loop back, or proceed to Implement?"**
4. IF the human proceeds despite Critical findings → record the risk in `state.md` under Open questions rather
   than dropping it.
5. Update `state.md` for the chosen path:
   - proceed to Implement → `Phase: implement`, `Iteration` unchanged.
   - iterate → `Phase: prototype` (improve the design, then test again), bump `Iteration`, and add a
     `Changed` line.
   - loop back → `Phase: define` or `ideate`, whichever the findings point at, bump `Iteration`, and add a
     `Changed` line.
   In every case: artefacts written, open questions.
6. Confirm in this shape:

   ```text
   Test done. 3 participants, 2 Critical findings, both about the empty state.
   Recommendation: loop back to Prototype for one pass before Implement. I'd do that.
   Loop back?
   ```

Pipeline position: **fifth**. Reads: `04-*`. Feeds: `duo-dt-implement`, or a loop back to Prototype/Define.
