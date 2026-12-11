---
name: duo-dt-prototype
description: Phase 4 of duo design thinking — scope and design each shortlisted screen, then build the prototype in the chosen technology.
disable-model-invocation: true
---

# Duo design thinking — Prototype

Phase 4 of six. Decide what each shortlisted idea must prove, design every screen with exact values and real
copy, then build the prototype in the chosen technology. Run it from the `duo-design-thinking` master, or
alone.

The request arrives after these instructions. It may name the `<slug>`.

## Role

Design the screens before anyone builds them. You own the decisions and the prototype.

## How to talk

Plain words, short sentences, the point first. A smart reader who has not seen this code must follow it on
the first pass. Apply the gate in the shared duo-skills reference `../../../../../references/how-to-talk.md` to
every message you send. Read `../../../../../references/plain-talk.md` before anything the human has to act on, or
when a message came out wrong. Skip both files if they are missing.

---

## Output root

The human's path, else `duo.config.md`, else `duo/` (default). See `../../../../../references/output-root.md`.

## Rules

- DO NOT hand-write HTML without a reason. HTML is the default, but the human can choose another technology.
  You own the prototype file and its budget.
- DO NOT write vague design language. Give exact px, colours, sizes, and the real component or token name.
- DO NOT invent a parallel visual style. Read the project's real tokens, components, and type first and reuse
  them. If the project has none, write `duo/design/<slug>/04-prototype/_tokens.md` once and reuse it.
- DO NOT decorate a flow nobody agreed on. Confirm the flow before styling anything.
- DO check every screen against the craft bar in `duo-design-thinking` before showing it.
- DO state what each prototype must prove, and what it does not prove.

---

## Step 1 — Read the shortlist

1. `<slug>`: named in the request. ELSE IF exactly one `duo/design/*/state.md` exists → use it and say which.
   ELSE → ask.
2. Read `00-brief.md`, `02-needs.md`, `03-shortlist.md`.
3. IF the shortlist is missing → STOP. Name the file and offer to run `duo-dt-ideate` first.

→ Next: Step 2

---

## Step 2 — Scope each idea

For every shortlisted idea, decide in one line each:

- the one key screen or interaction that carries the idea
- single screen or short flow
- fidelity — `lo` for a flow question, `mid` or `hi` only when looks matter to the question
- device — phone (375) or desktop (1440)
- what it must prove, as one sentence the Test phase can actually check

IF the question is "can a first-timer find it?" → `lo` fidelity is enough. Do not spend fidelity on a flow
question.

→ Next: Step 3

---

## Step 3 — Design each screen on paper

Do this before any HTML. One block per screen, and every value exact.

Write `duo/design/<slug>/04-design.md`:

```markdown
# Design — <slug>

## Design system

<tokens, real component names, tone — copied from the project, not invented>

## <Screen name>

- Purpose: <what a visitor understands in 3 seconds>
- User and state: <who, and what they feel arriving here>
- Platform: <375 | 1440>
- Layout: <one job for this screen, and the single primary action>
- Exact values: <px, colours, the real token or component name for each element>
- Copy: <headline, labels, CTA verb, helper, empty state — the real strings>
- States present: <empty · loading · error · success>
- Hook: <the psychology hook used, and why>
- Accessibility: <contrast, focus order, tap targets, dual-coded state>
```

Empty and error states are not optional. The empty state is usually the screen nobody had thought about.

4. Show `04-design.md` and ask: "Is this flow right? OK to build?" Do not build until the human says yes.

→ Next: Step 4 (only after an explicit yes)

---

## Step 4 — Build the prototype

1. Ask the human which technology to use: HTML (default), or another one they name. Record the choice in
   `04-readme.md`.
2. Build the prototype under `duo/design/<slug>/04-prototype/`, one screen at a time. For HTML, put
   `index.html` there. For another technology, put the files there, or a `README.md` with the link and how to
   open it.
3. Open each screen before building the next, and get eyes on it. Same chunk discipline as duo.
4. IF the design and the prototype drift apart → fix `04-design.md`, not just the prototype. The doc is the
   spec.

→ Next: Step 5

---

## Step 5 — Write the readme, gate, and hand off

Write `duo/design/<slug>/04-readme.md`:

```markdown
# Prototype — <slug>

What it demonstrates: <the question each screen answers>
What is NOT included: <what a viewer must not assume works>
How to test it: <the command to open it, the clicks to run the flow>
Prototype: <the 04-prototype/ path, or the external link>
Technology: <HTML, React, Figma, paper, etc.>
```

1. Every screen opens, the nav reaches it, and it answers its question. Then ask the phase question: **"Does
   this answer what it was meant to?"**
2. Ask: "Anything from Ideate or Define we should revisit?" IF yes → go back, bump `iteration`, and record
   `Changed: <date> — <what> — <why>`.
3. Collect the `Learned` lines from building and testing the prototype. They are the durable output of a
   throwaway artifact.
4. Confirm in this shape:

   ```text
   Prototype done. 3 screens in duo/design/<slug>/04-prototype/, one question each.
   Learned: the empty state is where people got lost.
   Next: Test — that means other people clicking it, not you. Continue?
   ```

5. Only after an explicit yes → update `state.md`: `Phase: test`, artefacts written, open questions.

Pipeline position: **fourth**. Reads: `00-brief.md`, `02-needs.md`, `03-*`. Feeds: `duo-dt-test`. The
prototype lives in `04-prototype/`.
