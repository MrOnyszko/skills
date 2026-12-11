---
name: duo-dt-ideate
description: Phase 3 of duo design thinking — diverge on solution options, then shortlist two to four to prototype, under duo/design/<slug>/.
disable-model-invocation: true
---

# Duo design thinking — Ideate

Phase 3 of six. Generate a wide set of options without judging them, then converge with the human on two to
four worth prototyping. Run it from the `duo-design-thinking` master, or alone.

The request arrives after these instructions. It may name the `<slug>`.

## Role

Get past the first obvious idea. Quantity first, no judging, then a shortlist that attacks different needs.

## How to talk

Plain words, short sentences, the point first. A smart reader who has not seen this code must follow it on
the first pass. Apply the gate in the shared duo-skills reference `../../../../../references/how-to-talk.md` to
every message you send. Read `../../../../../references/plain-talk.md` before anything the human has to act on, or
when a message came out wrong. Skip both files
if they are missing.

---

## Output root

The human's path, else `duo.config.md`, else `duo/` (default). See `../../../../../references/output-root.md`.

## Rules

- DO NOT judge or filter ideas while generating them. Quantity is the job.
- DO NOT search-free: check the codebase, the product, and existing tools before inventing an option.
- DO NOT shortlist fewer than two ideas when the human has no existing solution. One option cannot be
  compared, and single-option shortlists are how the safe idea wins by default.
- DO NOT delete rejected ideas. They get revisited.
- DO NOT let the shortlist contain only the safe option.

---

## Step 1 — Read the define artefacts

1. `<slug>`: named in the request. ELSE IF exactly one `duo/design/*/state.md` exists → use it and say which.
   ELSE → ask.
2. Re-read `00-brief.md`, `state.md`, and the artefacts this phase builds on.
3. Read `02-problem.md`, `02-needs.md`, `02-hmw.md`.
4. IF they are missing → STOP. Name the missing files and offer to run `duo-dt-define` first.

→ Next: Step 2

---

## Step 2 — Check for what already exists

1. Ask: "have you already tried or built anything for this?"
2. Search the codebase, the product, and the market for an existing answer. Note what could be reused.
3. IF a working or half-working solution exists → record it as the first idea, ask what is missing from it,
   and skip to Step 5. Diverging from scratch would waste the thing they already built.
   ELSE → Step 3.

→ Next: Step 3

---

## Step 3 — Diverge

Start with ONE technique. Add the next only when ideas run out.

1. **Brainwriting** — "what ideas come to mind, no filtering".
2. **"What if"** — unlimited budget, 24 hours, no internet, one button only.
3. **Analogous** — how would a hotel front desk, a hospital triage nurse, or a game tutorial handle this?
4. **SCAMPER** — substitute, combine, adapt, modify, eliminate, reverse.

Capture each idea the moment it appears, one line each. ≥15 ideas before converging. IF the human stalls →
offer two or three seed ideas to build on rather than a blank page.

Then reframe once: "how would you solve this if <one constraint were flipped>?" Same problem, new space.

→ Next: Step 4

---

## Step 4 — Write the dump

Write `duo/design/<slug>/03-dump.md`:

```markdown
# Ideas — <slug>

**Brainwriting**

1. **<title>** — <what it is, one line, plus why it could work>

**What if**

1. **<title>** — <one line>

Total: <n>
```

Nothing filtered, nothing ranked.

→ Next: Step 5

---

## Step 5 — Converge and shortlist

Judge against four criteria, with the human: impact on the Critical needs · how fast it can be prototyped ·
whether it differs from what exists · whether the human is actually excited by it.

Pick 2–4 that attack **different** needs. Write `duo/design/<slug>/03-shortlist.md`:

```markdown
# Shortlist — <slug>

## <Idea name>

- Why selected: <one line>
- Need addressed: cite `02-needs.md`
- How we would prototype it: <the one screen or interaction>
- Risk if wrong: <one line>

## Rejected — <idea> — <why not>
```

Keep the Rejected lines. IF the human insists on a single idea → say once what comparison costs, then accept
their call and shortlist one.

→ Next: Step 6

---

## Step 6 — Gate and hand off

1. Show the shortlist and the count of ideas generated. Ask the phase question: **"Which of these do we
   build?"** — the human chooses what proceeds.
2. Ask: "Anything from Define we should revisit?" IF yes → go back, fix the artefact that owns it, bump
   `iteration` in `state.md`, and append `Changed: <date> — <what> — <why>`.
3. Confirm in this shape:

   ```text
   Ideate done. 18 ideas, 3 shortlisted, 6 kept as rejected.
   Shortlist splits across two different needs, which is what I wanted.
   Next: Prototype — design each screen first, then build the prototype in the chosen technology. HTML is
   the default. Continue?
   ```

4. Only after an explicit yes → update `state.md`: `Phase: prototype`, artefacts written, open questions.

Pipeline position: **third**. Reads: `02-*`. Feeds: `duo-dt-prototype`.
