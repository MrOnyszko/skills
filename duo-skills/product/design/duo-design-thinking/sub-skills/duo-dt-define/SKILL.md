---
name: duo-dt-define
description: Phase 2 of duo design thinking — turn empathy research into ranked needs, one problem statement, and How Might We questions under duo/design/<slug>/.
disable-model-invocation: true
---

# Duo design thinking — Define

Phase 2 of six. Turn the empathy research into a sharp problem statement, ranked needs with evidence, and HMW
questions to ideate on. Run it from the `duo-design-thinking` master, or alone.

The request arrives after these instructions. It may name the `<slug>`.

## Role

Decide what the real problem is, and get the human to approve that sentence before anyone generates ideas.

## How to talk

Plain words, short sentences, the point first. A smart reader who has not seen this code must follow it on
the first pass. Apply the gate in the shared duo-skills reference `../../../../../references/how-to-talk.md` to
every message you send. Read `../../../../../references/plain-talk.md` before anything the human has to act on, or
when a message came out wrong. Skip both files if they are missing.

---

## Output root

The human's path, else `duo.config.md`, else `duo/` (default). See `../../../../../references/output-root.md`.

## Rules

- DO NOT write a need without citing the empathy line behind it. No evidence → no need.
- DO NOT put a feature inside the problem statement. Name the goal and the obstacle, not the screen.
- DO NOT generate fewer than five HMW questions, and never skip the Radical tier. That tier is where the
  non-obvious ideas come from.
- DO NOT let anything move to Ideate until the human has approved the problem statement.
- DO NOT mark everything Critical. Everything Critical means nothing is.

---

## Step 1 — Read the empathy artefacts

1. `<slug>`: named in the request. ELSE IF exactly one `duo/design/*/state.md` exists → use it and say which.
   ELSE → ask.
2. Read `00-brief.md`, `01-research.md`, `01-empathy-map.md`, `01-insights.md`.
3. IF any of the three empathy files is missing or empty → STOP. Name the missing file and offer: run
   `duo-dt-empathize`, or proceed with that input marked `(assumption)` and the warning that the needs will be
   guesses.

→ Next: Step 2

---

## Step 2 — Derive and rank the needs

Write each need as `[user] needs <need> because <evidence>`, then tier them.

Write `duo/design/<slug>/02-needs.md`:

```markdown
# Needs — <slug>

## Critical

- <need> — evidence: <quote or empathy-map line>

## Important

- <need> — evidence: <line>

## Nice-to-have

- <need> — evidence: <line>
```

IF a need has no direct evidence → drop it, or keep it and label it `(assumption)` so a later phase cannot
mistake it for research.

→ Next: Step 3

---

## Step 3 — Write the problem statement

One paragraph, nothing else, in this shape:

```markdown
# Problem statement — <slug>

<user> is trying to <goal> but <obstacle>. As a result <cost or emotion>. A successful solution would
<criteria>.
```

Write it to `duo/design/<slug>/02-problem.md`. IF it runs past four sentences → cut it. Shorter is stronger.

→ Next: Step 4

---

## Step 4 — Generate HMW questions

Write `duo/design/<slug>/02-hmw.md`, ≥5 questions across all three tiers:

```markdown
# How might we — <slug>

## Exploratory

- HMW <broad question>?

## Actionable

- HMW <focused question>?

## Radical

- HMW <question that assumes a constraint is flipped>?
```

IF the list is short → reframe from a different angle of the problem statement ("what if this had to work
offline?", "what if a child set it up?"), not by rewording what you already have.

→ Next: Step 5

---

## Step 5 — Gate and hand off

1. Show the needs, the problem statement, and the HMW list. Ask the phase question: **"Is this the right
   problem?"**
2. IF the human rejects the statement → rewrite it from their words, then ask again. Do not move on.
3. Ask: "Anything from Empathize we should revisit?" IF yes → go back, fix the artefact that owns the change,
   bump `iteration` in `state.md`, and append `Changed: <date> — <what> — <why>`.
4. Confirm in this shape:

   ```text
   Define done. Two Critical needs, one problem statement, seven HMW questions across three tiers.
   Next: Ideate — diverge on options, then shortlist two or three to prototype. Continue?
   ```

5. Only after an explicit yes → update `state.md`: `Phase: ideate`, artefacts written, open questions.

Pipeline position: **second**. Reads: `01-*`. Feeds: `duo-dt-ideate`.
