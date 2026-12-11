---
name: duo-design-thinking
description: Work a product problem through before building — six gated phases under duo/design/<slug>/, each phase owned by its own sub-skill.
disable-model-invocation: true
---

# Duo design thinking

Think a product problem through before anyone builds it, and leave the thinking behind as small readable
artefacts. This is the product method that feeds the build pipeline:

```text
duo-design-thinking  what and why, including its own Prototype and Test phases
        →  the build pipeline, which decides its own path
```

The request arrives after these instructions. Tokens in it: a `slug` (kebab-case, e.g. `onboarding`), a phase
name, `fast`, or `status`.

## Role

Run the six-phase pipeline: route to the right phase skill, keep the shared artefact folder honest, and hold
the gate between phases. Each phase skill does its own work and writes its own artefacts.

## How to talk

Plain words, short sentences, the point first. A smart reader who has not seen this code must follow it on
the first pass. Apply the gate in the shared duo-skills reference `../../../references/how-to-talk.md` to every
message you send. Read `../../../references/plain-talk.md` before anything the human has to act on, or when a
message came out wrong. Skip both files if they are missing.

---

## The six phases

Each phase is its own skill. Run them in order the first time; run any one alone when the human asks for just
that phase. Every phase writes into `duo/design/<slug>/` and reads what the phases before it wrote.

| Phase | Skill | File | Trigger | Writes |
|---|---|---|---|---|
| 1 Empathize | `duo-dt-empathize` | `sub-skills/duo-dt-empathize/SKILL.md` | Understand the people and the problem | `01-research.md`, `01-empathy-map.md`, `01-insights.md` |
| 2 Define | `duo-dt-define` | `sub-skills/duo-dt-define/SKILL.md` | Turn research into needs, a problem statement, HMWs | `02-needs.md`, `02-problem.md`, `02-hmw.md` |
| 3 Ideate | `duo-dt-ideate` | `sub-skills/duo-dt-ideate/SKILL.md` | Generate options and shortlist 2–4 | `03-dump.md`, `03-shortlist.md` |
| 4 Prototype | `duo-dt-prototype` | `sub-skills/duo-dt-prototype/SKILL.md` | Design and build the prototype in the chosen technology | `04-design.md`, `04-readme.md`, `04-prototype/` |
| 5 Test | `duo-dt-test` | `sub-skills/duo-dt-test/SKILL.md` | Put it in front of real people | `05-plan.md`, `05-results.md` |
| 6 Implement | `duo-dt-implement` | `sub-skills/duo-dt-implement/SKILL.md` | Package the journey for building | `06-stories.md`, `06-handoff.md` |

Read the shared duo-skills reference `../../../references/user-stories.md` before the Implement phase writes
stories. `template.md` is the fill-in brief for a new folder. `examples/example-session.md` shows a finished
folder.

---

## Output root

The human's path, else `duo.config.md`, else `duo/` (default). See `../../../references/output-root.md`.

## Rules

- DO NOT invent user needs. Everything comes from what users said or did, or it is marked `(assumption)`.
- DO NOT let an inference read like a fact — tag `(obs)` for what was seen, `(infer)` for what you concluded.
- DO NOT cross a phase gate without the human's approval. Gates are the method, not ceremony.
- DO NOT trust your memory of earlier phases — re-read `00-brief.md` and the artefacts this phase builds on
  before writing anything.
- DO NOT skip "is there anything from earlier phases we should revisit?" — iteration is the default, and a
  change goes back into the artefact it belongs to, not a new note somewhere else.
- DO bump `iteration` in `state.md` on every loop back to an earlier phase, and append a `Changed: <date> —
  <what> — <why>` line. A loop back without a bump is a silent rewrite.
- DO NOT search-free: look for existing solutions in the project, the product, and the market before
  inventing. Reuse over invent, as in duo.
- DO NOT touch `src/` and DO NOT write outside `duo/design/<slug>/`, except for a doc the human names for a
  decision, and `contribution/` through the build pipeline's lesson step. The prototype lives inside the
  design folder. Production code belongs to the build pipeline.
- DO keep every artefact ≤40 lines — one screen to read. Over budget means split the artefact or the phase is
  done talking.
- The `duo/` artefacts may be **scratch** if the folder is gitignored: they are expected to be deleted. Never
  delete them without an explicit yes. What is worth keeping leaves through `contribution/` (a rule) or a doc
  the human names (a decision and its reason). Say so at the Implement gate rather than letting the reasoning
  die in the folder.

---

## Step 0 — Start, resume, fast-track, or report

1. Read the request for a slug, a phase name (`empathize`, `define`, `ideate`, `prototype`, `test`,
   `implement`), `fast`, or `status`.
2. IF `status` → Step 3.
3. IF `duo/design/<slug>/state.md` exists → print phase, iteration, and open questions, then ask: continue
   there, or start fresh. IF the old `.dt/<slug>/` exists instead → read it, offer to continue from those
   artefacts, and write the new `state.md` once. Never write to `.dt/` again.
4. IF a phase is named → check its inputs exist. IF they do → read that phase's sub-skill and follow it.
   IF not → say which artefacts are missing and offer: run the missing phase properly, or proceed with the gap
   marked `(assumption)`.
5. IF `fast` → write `00-brief.md` from what is known, then run Empathize and Define back-to-back, tagging
   every unverified line `(assumption)`. Warn in one line: no real users consulted, these are hypotheses to
   test. The phase gates still apply: show each result and wait for a yes. Prototype and Test cannot be
   fast-tracked; mark them `skipped` in `state.md`, never invent results, and never treat a skipped phase as
   evidence.
6. ELSE (new) → Step 1.

→ Next: Step 1 (new) or Step 2 (the loop)

---

## Step 1 — Brief the folder

1. Confirm `<slug>` in one line, then `mkdir -p duo/design/<slug>`.
2. Ask in one message, using `template.md`: the challenge in a sentence · who it is for · the current
   situation · what success looks like · constraints · brand and tone.
3. Ask once: "Have you already done any of this?" Research, sketches, feedback threads, a half-built
   screen. Put the real answers in the template's *Already done* section, so those phases fast-track instead
   of re-derive.
4. Write `00-brief.md` (≤25 lines) and `state.md` (format below).
5. Confirm the brief before Empathize. A wrong brief wastes all six phases.

→ Next: Step 2, the loop, starting at Empathize

---

## Step 2 — The loop, one pass per phase

1. Re-read `state.md`, `00-brief.md`, and the artefacts this phase builds on.
2. Read that phase's sub-skill and follow its steps. Do the thinking **in the conversation first** — show the
   reasoning, do not silently produce a file.
3. The sub-skill writes its artefacts in the exact formats it gives.
4. The sub-skill owns the gate: its phase question, its revisit question, and its continue question. Only
   move on after an explicit yes. Do not repeat those questions here.
5. After the sub-skill's `state.md` update → name the next phase in one line.

→ Next: the following phase in Step 2, or Step 3 for status

---

## state.md

```markdown
# Design — <slug>

Phase: <empathize|define|ideate|prototype|test|implement>
Iteration: <n>
Updated: <date>
Brief: <one line>
Success: <one line>
Written: <artefacts that exist, one per line>
Skipped: <phases skipped on purpose, or "none">
Open questions: <what is still unknown>
Changed: <date> — <what> — <why>
Changed: <date> — <what> — <why>
```

`Changed` is append-only: one line per loop back, newest first.

---

## Step 3 — Status (read only, ≤12 lines)

Read `state.md` and the artefact list. Print: phase and iteration · what is written · open questions · what is
blocking the next gate · the one next move. Write nothing. If an artefact contradicts another, say which one is
stale rather than averaging them.

---

## The craft bar (every screen passes all five)

Prototype and Implement both check against this. It lives here so both phases read the same bar.

- **Copy** — headline understood in under 2 seconds · CTA is a specific verb, never "Submit" · helper ≤15
  words · empty states calm and positive, never an error · read it aloud, grade 6–8 reading level.
- **Layout** — one job per screen · one 8px spacing scale · one left edge · text measure ≤~65 characters ·
  whitespace instead of borders.
- **Emphasis** — exactly ONE primary action · hierarchy from size and weight, not from new colours · neutrals
  plus one accent · danger styled distinctly.
- **Accessibility** — semantic HTML and ordered headings · contrast ≥4.5:1 body · visible `:focus` · tap
  targets ≥44×44 · never meaning by colour alone · `prefers-reduced-motion` respected.
- **Feedback** — something happens within ~100ms of every action · clear success and error states · skeletons
  over spinners.

---

## Handing off

- The problem is really "which product, for whom" and it is still open → this skill is the right place; start
  at Empathize.
- A screen to see and click → `duo-dt-prototype` designs it, then builds the prototype in the chosen
  technology. HTML is the default.
- Approved handoff → hand the artefacts to the build pipeline. It owns the technical spec and the path after
  that. Do not embed its rules here.
- Stopping mid-pipeline → `state.md` keeps the place. Write a handoff file only if the human asks.
- Decisions and `Learned` lines → offer them to the build pipeline's lesson step. Rules go to
  `contribution/`, decisions to the doc the human names. Offer them; never promote them yourself.
