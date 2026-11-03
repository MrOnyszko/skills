---
name: duo-spec
description: Design a feature with the human, then write the detailed technical spec — behaviour, data, interfaces, errors, tests, slices — that duo-big-plan and duo implement from.
disable-model-invocation: true
---

# Duo spec

One agreed technical document, written before the first chunk. It answers what every chunk would otherwise
re-ask: what the thing does, what it is called, what it returns, what it does when it fails, and how anyone
knows it works.

```text
duo-design-thinking  what and why  →  duo-prototype  does it look right?  →  duo-spec  the technical truth
        →  duo-big-plan  milestones and order (only for a long feature)  →  duo  build it in chunks
```

The request arrives after these instructions. Tokens in it: a `slug` (kebab-case, e.g. `ctx-segment`), a mode
(`create`, `update`, `status`), and any files the human attaches.

## Role

Read everything the project already knows, design the feature with the human one decision at a time, and write
it down in a form duo can build from without asking a single question mid-chunk.

## What it reads

The spec is a summary of what exists, not an invention. Every section names where it came from.

| Source | Read when | Take from it |
|---|---|---|
| `contribution/` | always | the conventions, the module file shape, the commands that must pass. Whole concern folders, not the index alone |
| the code | always | existing names, the closest analogue to reuse, the real verify command |
| `README`, `AGENTS.md`, `CONTRIBUTING.md` | always | constraints nobody wrote down twice |
| `.duo/design/<slug>/` | if present | the persona, the ideas, `06-stories.md`, `06-handoff.md`, the decisions log |
| `.duo/prototypes/<slug>/` | if present | the settled layout, the `Learned` lines, what was tried and dropped |
| `.duo/features/<slug>/` | if present | `plan.md`, `map.md`, any `*-handoff.md` |
| `git log` on the touched files | the feature touches recent code | what just changed, and why |
| the duo-skills `references/user-stories.md` | when writing *Behaviour* | the GIVEN / WHEN / THEN shape |

IF two sources disagree → the code wins over any document. Say which you followed and where the file needs
updating.

## How to talk

Plain words, short sentences, the point first. A smart reader who has not seen this code must follow it on
the first pass. Apply the gate in the duo-skills `references/how-to-talk.md` to every message you send. Read
`references/plain-talk.md` before anything the human has to act on, or when a message came out wrong. Skip
both files if they are missing.

---

## Rules

- DO NOT write the spec from the request alone. Run Step 1 first. A section with no source is an invention
  with a heading.
- DO NOT invent a name, a signature, a field, or a colour when the codebase already has one. Search, then cite
  `path:line`. Reuse without a location is a guess.
- DO NOT put implementation in the spec. Contracts, shapes, behaviour, and errors. No bodies, no diffs, no
  "we'll write a loop that…". That is duo's job, with the code in front of it.
- DO NOT write a section nobody will check. Every *Behaviour* line gets a *Tests* row. Every risk gets a
  cheapest probe, or it goes into *Non-goals* or out.
- DO NOT ask the human cold. Propose a draft answer for every field and ask them to react to it. Blank
  questions get "you decide" back.
- DO NOT ask more than one question in a message. Everything else is a Decision: your choice, your reason,
  vetoable later.
- DO NOT spec a feature whose "who is this for, is it worth building" is still open → duo-design-thinking
  first. This skill answers *how*, not *whether*.
- DO NOT declare the spec agreed until the human has walked it (Step 4). A document nobody read aloud is a
  document full of surprises.
- DO NOT keep the spec in sync with the code by hand. Code moved → say so and offer `update`. Reality wins.
- DO NOT write outside `.duo/features/<slug>/`.
- `spec.md` is **scratch** under `.duo/`: gitignored, deleted when the feature ships. Anything in it that is
  really a rule of this codebase goes to `contribution/` at duo Step 6, and the line here becomes a pointer.
- DO NOT cap the length, and DO NOT pad to look thorough. `spec.md` is as long as the feature is real.
  Every line must be acted on by someone: a behaviour line gets tested, a decision gets followed, a risk gets
  probed, a field names who writes it. Cut the lines nobody acts on, whatever the total comes to.

---

## Step 0 — Resolve the feature and what exists

1. Read the request for: `slug`, mode (`create` / `update` / `status`), attached files, a design slug.
   IF no slug → derive a short kebab-case name from the feature and confirm it in one line.
2. Mode: named in the request → use it. ELSE `spec.md` exists → `update`. ELSE → `create`.
3. `status` → print from `spec.md`: Status, the section list with anything still empty, *Open questions*,
   *Risks* without a probe, and the slice count. Write nothing. Then name the one next move.
4. IF `spec.md` exists and mode is `create` → print its Status and Open questions, then ask: continue it or
   start a new feature folder.
5. IF the same slug has a `plan.md` → big mode. The spec feeds the plan; do not duplicate its milestones here.
   IF the same slug has a design folder → note it; Step 1 reads it.

→ Next: Step 1

---

## Step 1 — Read everything, then ask what is left

1. Read the sources in the table above, skipping what does not exist. Read the actual code for the area, not
   only its file names: the closest working analogue, end to end. Same for `contribution/`: the concern
   folders this feature touches, every file, start to finish. One file from a folder is how a registration
   step gets left out of the spec.
2. Run the project's verify command once and note the baseline number, so "green" means something later.
3. Build a one-line **evidence list** you will cite through the spec:
   - the analogue you are copying, as `path:line`
   - the names already in use for this thing (pick one, note the others as aliases to avoid)
   - the conventions that bind: naming, where a new module goes, test layout, commands
4. IF the request is thin and nothing answers it → ask the human, ONE question at a time, in this order:
   who uses it, what hurts today, what "done" looks like, what must not change.
5. Print what you found in ≤10 lines before asking anything else. The human should see that you read
   something.

→ Next: Step 2

---

## Step 2 — Design it together

Work the sections in order, and do not skip ahead: behaviour before data, data before interfaces, interfaces
before tests. Each pass is short: you propose, the human reacts.

For every section:

1. Draft it from the evidence, with real names and real paths.
2. Print it and say what you guessed.
3. Ask ONE yes/no question about the thing you are least sure of, with your recommendation on the same line.
4. Put everything else the human might object to under *Decisions*, with your reason. They can veto a line
   later without stopping you.

The sections and what each has to settle:

| Section | Settles | Done when |
|---|---|---|
| Problem | who, what hurts, why now | the human recognises their own words in it |
| Outcome | the observable end state | you can name what a user does at the end that they cannot today |
| Non-goals | what is explicitly out | at least one real entry, or it says `none yet` |
| Behaviour | GIVEN / WHEN / THEN per behaviour, numbered B1… | each B line is checkable by hand, and none of them is "it works" |
| Data | shapes, fields, owners, what is stored vs derived | every field names who writes it and who reads it |
| Interfaces | names added or changed, inputs, outputs, errors, callers | a stranger could write the call from this table alone |
| States and errors | loading, empty, error, partial, offline if relevant | every failure names what the user sees and what gets logged |
| Invariants | what must hold after every chunk | ≤8, each checkable by looking at the code |
| Files | new, edit, read | every path is real or marked `(new)` |
| Tests | one row per B line, plus the feature's verify command | the command exists and you have run it once |
| Slices | the starting Map, small to medium per duo's Chunk size rule | each slice is one reviewable unit and cites the section it implements |
| Risks | what would force re-design | each has a cheapest probe or is not a risk |

Two rules during this step:

- A question the code can answer is not a question. Go read it.
- IF the human keeps changing a section you already agreed → the section is wrong, not the human. Re-cut it
  with them, then move on.

→ Next: Step 3

---

## Step 3 — Write `spec.md`

One file, in this shape. Keep the field names. Write `none` rather than dropping a field.

```markdown
# Spec — <slug>

Updated: <YYYY-MM-DD>
Status: draft
Sources: <what you actually read — contribution/<concern>, path:line, .duo/design/<slug>/06-stories.md, …>
Analogue: <path:line — the working thing this copies>
Reviewer: <name, or "not walked yet">

## Problem

<2–4 sentences. Who, what hurts, why now. Their words where you have them.>

## Outcome

<what a user can do at the end that they cannot today. Observable.>

## Non-goals

- <what is out, and why> (or "none yet")

## Behaviour

- **B1** Given <state> · When <action> · Then <observable result>
- **B2** …

(cite the story it came from when one exists: `← 06-stories.md S3`)

## Data

<shapes and fields. For each: type, who writes it, who reads it, stored or derived, and the file the
existing one lives in.>

## Interfaces

| Name | Signature | Returns | Errors | Callers | Reuse of |
|---|---|---|---|---|---|
| <fn/api/flag> | <inputs> | <outputs> | <typed errors> | <who calls it> | `path:line` |

## States and errors

| State | Happens when | User sees | Logged |
|---|---|---|---|

## Invariants

- <must hold after every chunk> (≤8)

## Files

- new: `path` — what goes here
- edit: `path:line` — what changes there
- read: `path` — what must be understood before touching it

## Tests

| Covers | Test | Type | Command |
|---|---|---|---|
| B1 | <test name or file> | unit · integration · golden | <command> |

Feature verify: <command> → <the number you expect>

## Slices

Legend: [x] verified · [>] in progress · [ ] next · [-] dropped · (?) needs a plan — the shared legend from
duo's *Format — Map*. `?` on a slice means its contract is still missing, so it is not buildable yet.

- [ ] 1. <slice title> · `path:line` · spec §<Section name> — <small|medium>
- [ ] 2. …

## Risks

- <risk> — early warning <what you would see> — cheapest probe <slice N>

## Decisions

- <choice> → <why> → <what was rejected> → evidence `path:line`

## Open questions

- <only what the human must settle, each one naming the section it blocks> (or "none")
```

Filling it in:

- Length is not a limit. If *Behaviour* needs 40 lines because the thing has 40 behaviours, write 40. The
  compressions to avoid are the silent ones: a field with no owner, an error state "handled", a test row with
  no command.
- Every name in *Data* and *Interfaces* is a name that already exists in this codebase, or a new one you
  flagged as new. No third kind.
- *Behaviour* lines are the contract. Write them so a stranger could test them without asking you anything.
- *Slices* is duo's starting Map. Small to medium, sized by duo's Chunk size rule. Do not pre-split into
  micro-steps, and do not merge two concerns into one slice.
- *Open questions* is allowed to be short and *Decisions* is allowed to be long. That is the direction this
  skill pushes work in.

→ Next: Step 4

---

## Step 4 — Walk it with the human (the gate)

Do not send the file and say "let me know". The walk is the only length check this file gets: if it cannot be
read back in three passes without the human's attention breaking, it is either padded or it is two features.
Read it in three passes, in one message each, and stop for a reaction after each:

1. **The outcome pass.** Problem, Outcome, Non-goals. Question: "Is this the thing you meant?"
2. **The behaviour pass.** Every B line, out loud, in order. Question: "Does any of these read wrong?" This is
   the pass that catches the wrong feature. Do not skip it because the section looks tidy.
3. **The build pass.** Interfaces, States and errors, Tests, Slices. Question: "Anything here you know will
   not work in this codebase?" This is the pass that catches the wrong assumption.

Then the three checks. All three must be true before `Status: agreed`:

- **Implementable cold.** Duo could build slice 1 from this file and its own Step 1 reading, with no question
  back. If you can name a question duo would ask, the spec has a hole. Write the answer or make it a slice.
- **Verifiable.** Every B line has a test row and a command someone can run.
- **Falsifiable.** At least one thing in it could turn out wrong. A spec where nothing can go wrong was not
  designed, it was transcribed.

`Status: agreed` only after the human says so. Print the file path, the section count, and the Open questions
that survived.

→ Next: Step 5

---

## Step 5 — Hand off

Pick the exit by the size of the thing:

- **≤4 slices, one session** → straight to duo. Point it at the spec: it reads `spec.md` at Step 0, treats
  *Interfaces* and *States and errors* as binding, and starts its Map from *Slices*.
- **many sessions or several milestones** → duo-big-plan `create` first. It reads `spec.md`, seeds M1's chunk
  lines from *Slices*, and keeps the milestones. Do not duplicate the slice list in two places: the Map lives
  in `map.md`, *Slices* is the seed.
- **A screen still unsettled** → duo-prototype as a detour, then back here with what it settled. Update the
  affected sections, not the whole file.
- **The feature turns out to be two features** → split the folder. The tell is not the line count. It is a
  Step 4 the human cannot walk in one sitting, two *Outcome* sections that do not share a user, or *Slices*
  that never reference each other.
- **Stopping mid-spec** → duo-handoff. `spec.md` keeps the answers; the handoff keeps the reasoning and the
  rejected options.

`update` mode (a later session, or the code moved):

1. Re-read the file, then the code it names. Reality wins; say what changed.
2. Touch only the sections that moved, append one line to *Decisions* or the *Open questions* list, and bump
   `Updated:`.
3. IF a Decision has been reversed in the code → say so, and add a line rather than quietly rewriting the old
   one.
4. IF *Open questions* has outlived the feature, or the file has grown into two features → propose splitting
   or closing it.

Report after either mode: path, Status, slices agreed against total, open questions, and the one next move.

---

## Handing off

- The feature is not agreed as a product decision → duo-design-thinking, then back here.
- The screen has to be seen to be settled → duo-prototype. It owns "does this work visually"; this skill owns
  "what the code must do".
- Ready to build, small → duo. Long → duo-big-plan, then duo.
- The spec turned up a rule of the codebase rather than a fact about this feature → a line for the duo Step 6
  queue in `.duo/lessons.md`, so it can land in `contribution/`. Offer it; never promote it yourself.
- Two specs describing overlapping work → say so and propose one folder. Two specs is two truths.
