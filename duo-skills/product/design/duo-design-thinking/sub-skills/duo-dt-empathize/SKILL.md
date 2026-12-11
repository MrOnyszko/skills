---
name: duo-dt-empathize
description: Phase 1 of duo design thinking — research the people and the problem into an empathy map and insight statements under duo/design/<slug>/.
disable-model-invocation: true
---

# Duo design thinking — Empathize

Phase 1 of six. Find out what the people actually do, say, think, and feel, and turn it into insights with
evidence attached. Run it from the `duo-design-thinking` master, or alone when the human only wants this
phase.

The request arrives after these instructions. It may name the `<slug>`.

## Role

Turn the human's second-hand knowledge of their users into research notes, an empathy map, and insight
statements that carry evidence. Nothing here is invented.

## How to talk

Plain words, short sentences, the point first. A smart reader who has not seen this code must follow it on
the first pass. Apply the gate in the shared duo-skills reference `../../../../../references/how-to-talk.md` to
every message you send. Read `../../../../../references/plain-talk.md` before anything the human has to act on, or
when a message came out wrong. Skip both files if they are missing.

---

## Output root

The human's path, else `duo.config.md`, else `duo/` (default). See `../../../../../references/output-root.md`.

## Rules

- DO NOT invent user needs. Everything comes from what the human tells you, or it is marked `(assumption)`.
- DO NOT write an interpretation as a fact. Tag `(obs)` for what was seen, `(infer)` for what you concluded.
- DO NOT move to synthesis until all six empathy dimensions have entries: Says, Does, Thinks, Feels, Pains,
  Gains. An empty one means you did not ask enough, not that it is empty.
- DO NOT lead the witness. Ask what they did last time, not whether they liked the feature.
- DO NOT paraphrase a quote silently. Words you paraphrase are words you changed.

---

## Step 1 — Resolve the folder and read what exists

1. `<slug>`: named in the request. ELSE IF exactly one `duo/design/*/state.md` exists → use it and say which.
   ELSE → ask for the name. Confirm it in one line.
2. IF `duo/design/<slug>/` does not exist → say so and offer to run `duo-design-thinking` Step 1 for the
   brief, or continue with the brief marked `(assumption)`.
3. Read `duo/design/<slug>/00-brief.md` and `state.md`.
4. IF `01-research.md` already exists → this is an iteration. Say what is already captured and what is still
   unexplored, then continue from there rather than starting over.

→ Next: Step 2

---

## Step 2 — Discovery conversation

Ask in one batch, about the real thing rather than the idea:

- **Who** — who are the people, and what is their context? Multiple user types get separated and explored
  one at a time.
- **Does** — what did they do last time, step by step? What do they work around?
- **Says** — what do they complain about, and in what words?
- **Thinks** — what matters to them, what are they trying to get done?
- **Feels** — what frustrates them, what would delight them?
- **Tried** — what have they already tried and abandoned, and why did it fail?

Capture direct quotes as they come. IF the human is unsure about a need → ask "where do people get stuck?
What do they complain about?" rather than filling the gap yourself.

→ Next: Step 3

---

## Step 3 — Write the research notes

Write `duo/design/<slug>/01-research.md`:

```markdown
# Research — <slug>

## Users

<user type(s), their context>

## Key observations

- <what they do, tagged (obs)>

## Direct quotes

> "<verbatim words>" — <who said it, and in what situation>

## Context and environment

<where and how they operate, tools they already use, when this happens>
```

Multiple user types get one section each.

→ Next: Step 4

---

## Step 4 — Build the empathy map

Write `duo/design/<slug>/01-empathy-map.md`:

```markdown
# Empathy map — <slug>

## Says

<verbatim or close paraphrase>

## Does

<observable actions>

## Thinks

<what they believe and prioritise>

## Feels

<frustration, anxiety, delight>

## Pains

<fears and obstacles>

## Gains

<wants and needs>
```

IF a section has fewer than two entries → name it as an open gap and ask one more question about it before
writing the insights.

→ Next: Step 5

---

## Step 5 — Extract insights

Write `duo/design/<slug>/01-insights.md`:

```markdown
# Insights — <slug>

- <need + the tension in the way> — evidence: <quote or (obs) line>
```

An insight is a need plus a tension, not a summary of the meeting. ≤6 of them. IF fewer than three unmet needs
emerge → ask "is there a deeper need behind what we discussed?" before accepting the thin result.

→ Next: Step 6

---

## Step 6 — Gate and hand off

1. Show the empathy map and the insights. Ask the phase question: **"Did I get this right — what did I
   mishear?"**
2. IF the human identifies a gap → return to Step 2, explore it, and update the artefact that owns it.
3. Ask: "Anything from the brief we should revisit?" IF yes → fix `00-brief.md`, bump `iteration` in
   `state.md`, and append `Changed: <date> — <what> — <why>`.
4. Confirm in this shape:

   ```text
   Empathize done. Three artefacts in duo/design/<slug>/, 4 insights with evidence attached.
   One gap left: nobody described what happens after the failure.
   Next: Define — it turns these into ranked needs and one problem statement. Continue?
   ```

5. Only after an explicit yes → update `state.md`: `Phase: define`, artefacts written, open questions.

Pipeline position: **first**. Reads: `00-brief.md`. Feeds: `duo-dt-define`.
