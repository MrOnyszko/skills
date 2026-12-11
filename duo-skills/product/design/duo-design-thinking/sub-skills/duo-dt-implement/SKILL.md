---
name: duo-dt-implement
description: Phase 6 of duo design thinking — package the journey into user stories and a project-anchored handoff ready for the build pipeline.
disable-model-invocation: true
---

# Duo design thinking — Implement

Phase 6 of six. Turn everything the pipeline learned into documents a builder can work from: stories with
acceptance criteria, a handoff anchored in this project's real components, and the spec details. Run it from
the `duo-design-thinking` master, or alone.

The request arrives after these instructions. It may name the `<slug>`.

## Role

Close the loop, so building can start without re-deriving any of the thinking.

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

- DO describe designs in detail and anchor them in this project: real component names, tokens, routes, state
  owners. Never "a list of tasks".
- DO follow the shared duo-skills reference `../../../../../references/user-stories.md` for story format: GIVEN /
  WHEN / THEN plus a Mermaid flow per story.
- DO state how each Critical test finding was addressed. A finding nobody answered is a finding nobody fixed.
- DO NOT skip the decisions log. Rationale is worth as much as the decision.
- DO NOT close without the human's approval of the handoff.
- DO NOT write code here. The approved handoff leaves this method for the build pipeline. That pipeline
  owns its own path. Do not embed its rules here.
- DO keep `06-stories.md` and `06-handoff.md` under 100 lines each. Phase 6 is exempt from the phase 1 to 5
  cap.
- DO remember these artefacts may be scratch if `duo/` is gitignored. Never delete them without an explicit
  yes. Offer the rules to `contribution/` and the decisions to a doc the human names, before the folder is
  deleted.

---

## Step 1 — Read the whole journey

1. `<slug>`: named in the request. ELSE IF exactly one `duo/design/*/state.md` exists → use it and say which.
   ELSE → ask.
2. Read every artefact in order: `00-brief.md`, `01-*`, `02-*`, `03-*`, `04-*`, `05-*`.
3. Read the project's own conventions (`AGENTS.md`, `contribution/`, the closest existing feature) so every
   description names real components rather than generic ones. In `contribution/`, open every file in the
   concerns this journey touches, not just the index.
4. Restate the journey in 5 lines before writing anything: the problem, who for, what was chosen, what testing
   found, what was decided.
5. IF a phase is missing → note the gap in the handoff's Open questions rather than inventing the missing step.

→ Next: Step 2

---

## Step 2 — Write the user stories

Write `duo/design/<slug>/06-stories.md`, following `../../../../../references/user-stories.md`: one behaviour per
story, GIVEN / WHEN / THEN with nested branches, a Mermaid flow per story, and real screen, route, and field
names inside each one.

Include the failure paths testing exposed, a reuse story for each existing screen wired in, and a data-model
story with an ER diagram when anything is persisted. Close with the traceability table and the confirmed
decisions list.

→ Next: Step 3

---

## Step 3 — Write the handoff

Write `duo/design/<slug>/06-handoff.md`:

```markdown
# Handoff — <slug>

## Executive summary

<2–3 lines: what, for whom, why now>

## Problem statement

<from 02-problem.md>

## Target users

<user types, their needs, the emotional goal>

## Selected solution

- Concept: <name>
- Why this one: <evidence from prototype and test>
- Key features: <the shortlist that survived>

## Design principles

1. **<principle>** — <rationale>

## User flow

<the flow, or a Mermaid diagram>

## Designs in detail

One block per screen, citing its `04-design.md` section and the prototype file. Purpose · layout mapped to
the real components and tokens · copy · states · interactions · navigation · accessibility · which stories it
serves.

## Test findings addressed

- Critical <finding> → <what changed in the design>

## Decisions log

| Decision | Why | Alternative rejected |
|---|---|---|

## Open questions

- <for the builder, or for the human>

## Artefact index

| Phase | Files |
|---|---|
```

→ Next: Step 4

---

## Step 4 — Gate and hand off

1. Show the stories and the handoff. Ask the phase question: **"Does this cover everything we decided, and
   is anything missing or wrong?"**
2. IF the human wants changes → fix the artefact that owns them and show it again.
3. Offer the durable exits, since the `duo/` folder may be scratch:
   - decisions worth keeping → the doc the human names. Write it only after they name the file, one short
     entry each: the choice, the reason, what was rejected. This is the only write outside
     `duo/design/<slug>/`.
   - rules about how this project is built → `contribution/`, through the build pipeline's lesson step
   - `Learned` lines from Prototype → lesson candidates for the build pipeline's lesson step
   Offer them. Never promote them yourself.
4. Confirm in this shape:

   ```text
   Implement done. Stories and handoff in duo/design/<slug>/, 9 stories with acceptance criteria.
   Three decisions are only in this transcript — name a file for any of them and I will write it.
   Next: the build pipeline. It owns the technical spec and the path after that. Continue?
   ```

5. Only after an explicit yes → update `state.md`: `Phase: done`, `Iteration` unchanged, artefacts written,
   open questions.

Pipeline position: **sixth, last**. Reads: everything. Feeds: the build pipeline, which decides its own path.
