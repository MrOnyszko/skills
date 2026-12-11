---
name: duo-spec
description: Design a feature with the human, then write the detailed technical spec; behaviour, data, state model, interfaces, errors, invariants, tests, and slices. duo-big-plan and duo implement from it.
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
| the shared duo-skills reference `../../references/user-stories.md` | when writing *Behaviour* | the GIVEN / WHEN / THEN shape |
| the duo-spec reference `references/state-and-invariants.md` | when writing *State model* or *Invariants* | the state table, invariant register, and enforcement ladder |

IF two sources disagree → the code wins over any document. Say which you followed and where the file needs
updating.

## How to talk

Plain words, short sentences, the point first. A smart reader who has not seen this code must follow it on
the first pass. Apply the gate in the shared duo-skills reference `../../references/how-to-talk.md` to every
message you send. Read `../../references/plain-talk.md` before anything the human has to act on, or when a
message came out wrong. Skip both files if they are missing.

---

## Rules

- DO read `references/state-and-invariants.md` before writing *State model* or *Invariants*, and before
  marking any slice buildable.
- DO NOT write the spec from the request alone. Run Step 1 first. A section with no source is an invention
  with a heading.
- DO NOT invent a name, a signature, a field, or a colour when the codebase already has one. Search, then cite
  `path:line`. Reuse without a location is a guess.
- DO NOT put implementation in the spec. Contracts, shapes, behaviour, and errors. No bodies, no diffs, no
  "we'll write a loop that…". That is duo's job, with the code in front of it.
- DO NOT write a section nobody will check. Every *Behaviour* line gets a *Tests* row. Every invariant gets
  an enforcement point and a test. Every illegal transition gets a rejection and a test.
- DO NOT call a line an invariant until something enforces it. If nothing does, it is a named gap in *Known
  gaps*, with a slice that closes it.
- DO NOT add a boolean, status string, nullable field, or mode flag without a state model. One owner writes
  each state, every transition has a guard in the write path, and every illegal transition is either
  unrepresentable or rejected with a named error.
- Every *Behaviour* line names a legal state from *State model*, or the feature is stateless. A behaviour
  that starts from an illegal state is not a behaviour, it is a bug.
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
   *Risks* without a probe, the slice count, *Known gaps*, and any invariant with no enforcement point. Write
   nothing. Then name the one next move.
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

Work the sections in order, and do not skip ahead: behaviour before data, data before state model, state model
before interfaces, interfaces before errors and tests. Each pass is short: you propose, the human reacts.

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
| Behaviour | GIVEN / WHEN / THEN per behaviour, numbered B1… | each B line starts from a legal *State model* state or is stateless, is checkable by hand, and none of them is "it works"; every illegal transition has its own B line |
| Data | shapes, fields, owners, legal and illegal combinations, what is stored vs derived | every field names who writes it and who reads it, and every constrained combination is either legal or rejected |
| State model | states, events, guards, next states, effects, one owner, illegal transitions | every state and event is named, one writer owns each state, and every illegal transition is unrepresentable or rejected with a named error |
| Interfaces | names added or changed, inputs, outputs, errors, callers | a stranger could write the call from this table alone |
| Errors | loading, empty, error, partial, offline if relevant | every failure names what the user sees and what gets logged |
| Invariants | what must hold after every chunk | ≤8; each names its enforcement point, its test, and what happens when it is violated; a line with no enforcement is a *Known gap*, not an invariant |
| Files | new, edit, read | every path is real or marked `(new)` |
| Tests | one row per B line, one per invariant, one per illegal transition, plus the feature's verify command | the command exists and you have run it once |
| Slices | the starting Map, small to medium per duo's Chunk size rule | each slice is one reviewable unit, cites the section it implements, and carries its state, guard, rejection, and test when it adds or changes state |
| Risks | what would force re-design, including state explosion | each has a cheapest probe or is not a risk; a state model with too many combinations gets split or drawn |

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

- **B1** Given <legal state> · When <event> · Then <observable result>
- **B2** …
- **B3** Given <legal state> · When <illegal event> · Then rejected with <named error>, state unchanged

(cite the story it came from when one exists: `← 06-stories.md S3`. Every B line starts from a state named
in *State model*, or the feature is stateless.)

## Data

<shapes and fields. For each: type, who writes it, who reads it, stored or derived, the file the existing one
lives in, and the legal and illegal combinations. Stored fields have one writer. Derived fields are computed
in one place and never stored twice.>

## State model

Owner: <module or file that owns every write>
States: <the complete list, including unknown and terminal states>
Events: <the complete list of things that can cause a transition>

| State | Event | Guard | Next | Effects | Rejected with |
|---|---|---|---|---|---|
| <state> | <event> | <condition, at path:line> | <next state> | <what else changes> | <named error when the guard fails> |

Illegal transitions:

| From | Event | Why illegal | Rejection | Test |
|---|---|---|---|---|
| <state> | <event> | <reason> | <named error> | <test file:line> |

Write "none" when the feature has no lifecycle state. A state-free feature still writes the section, so the
absence is explicit.

## Interfaces

| Name | Signature | Returns | Errors | Callers | Reuse of |
|---|---|---|---|---|---|
| <fn/api/flag> | <inputs> | <outputs> | <typed errors> | <who calls it> | `path:line` |

## Errors

The domain states and transitions live in *State model*. This table is what the user sees when a transition
is rejected or a load fails.

| UI state | Happens when | User sees | Logged |
|---|---|---|---|
| loading | <request in flight> | <skeleton or spinner> | <what, and at what level> |
| empty | <request succeeded with no rows> | <the empty copy> | <nothing, or the count> |
| error | <named error> | <the error copy and the next action> | <the error id and the state> |
| partial | <some data loaded, some failed> | <what is shown and what is missing> | <what failed> |
| offline | <no connection> | <the offline copy and retry> | <the failure, once> |

Drop the partial and offline rows when they cannot happen, rather than leaving them blank.

## Invariants

| ID | Statement | Scope | Enforced by | Test | If violated |
|---|---|---|---|---|---|
| I1 | <must hold after every chunk> | <rows, module, or boundary> | <type, constraint, guard at path:line> | <test file:line> | <what the code does> |

Write "none" when there is no invariant. A rule with no enforcement point belongs in *Known gaps*.

### Known gaps

| ID | Statement | Scope | Why not enforced yet | Closes in |
|---|---|---|---|---|
| G1 | <the rule that should hold> | <scope> | <the missing mechanism> | <slice N> |

A line in *Known gaps* is not an invariant. It becomes one only when its slice lands the enforcement and the
test.

## Files

- new: `path` — what goes here
- edit: `path:line` — what changes there
- read: `path` — what must be understood before touching it

## Tests

| Covers | Test | Type | Command |
|---|---|---|---|
| B1 | <test name or file> | unit · integration · golden | <command> |
| X1 | <illegal transition test> | state | <command> |
| I1 | <invariant violation test> | invariant | <command> |

B rows cover behaviour. X rows cover illegal transitions. I rows cover invariants.

Feature verify: <command> → <the number you expect>

## Slices

Legend: [x] verified · [>] in progress · [ ] next · [-] dropped · (?) needs a plan — the shared legend from
duo's *Format — Map*. `?` on a slice means its contract is still missing, so it is not buildable yet.

- [ ] 1. <slice title> · `path:line` · spec §<Section name> · <small|medium>
- [ ] 2. …

## Risks

- <risk, including state explosion> · early warning <what you would see> · cheapest probe <slice N>

## Decisions

- <choice> → <why> → <what was rejected> → evidence `path:line`

## Open questions

- <only what the human must settle, each one naming the section it blocks> (or "none")
```

Filling it in:

- Length is not a limit. If *Behaviour* needs 40 lines because the thing has 40 behaviours, write 40. The
  compressions to avoid are the silent ones: a field with no owner, an error state "handled", a test row with
  no command.
- Every name in *Data*, *State model*, and *Interfaces* is a name that already exists in this codebase, or a
  new one you flagged as new. No third kind.
- *Behaviour* lines are the contract. Write them so a stranger could test them without asking you anything.
  Every B line starts from a state named in *State model*, or is stateless. Every illegal transition has its
  own B line.
- *State model* must be complete before *Interfaces*: every state, event, guard, next state, effect, and
  illegal transition. If an event can arrive from outside, name the unknown state or the rejection boundary.
- *Invariants* has no line without an enforcement point, a test, and a violation behavior. A rule that cannot
  be enforced yet goes to *Known gaps* with a slice. An invariant holds before the feature and after it; if
  its check cannot be green until the feature exists, it is a *Behaviour* line, not an invariant.
- *Errors* is the user-facing view. It cites *State model*; it does not repeat the domain states.
- *Slices* is duo's starting Map. Small to medium, sized by duo's Chunk size rule. Do not pre-split into
  micro-steps, and do not merge two concerns into one slice. A slice that adds or changes state carries the
  state, its owner, the guard, the rejection, and the test. A slice that adds an invariant carries its
  enforcement point and its test. A state model slice comes before slices that depend on its states.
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
3. **The build pass.** State model, Interfaces, Errors, Tests, Slices. Question: "Anything here you know will
   not work in this codebase?" This is the pass that catches the wrong assumption.

Then the four checks. All four must be true before `Status: agreed`:

- **Implementable cold.** Duo could build slice 1 from this file and its own Step 1 reading, with no question
  back. If you can name a question duo would ask, the spec has a hole. Write the answer or make it a slice.
- **Verifiable.** Every B line has a test row and a command someone can run. Every invariant has a test and
  an enforcement point, and every illegal transition has a rejection test.
- **State-complete.** Every state and transition is named, one writer owns each state, every illegal
  transition is unrepresentable or rejected with a named error, and every invariant names its enforcement
  point. A *Known gap* is named as a gap, not called an invariant.
- **Falsifiable.** At least one thing in it could turn out wrong. A spec where nothing can go wrong was not
  designed, it was transcribed.

`Status: agreed` only after the human says so. Print the file path, the section count, and the Open questions
that survived.

→ Next: Step 5

---

## Step 5 — Hand off

Pick the exit by the size of the thing:

- **≤4 slices, one session** → straight to duo. Point it at the spec: it reads `spec.md` at Step 0, treats
  *Interfaces*, *State model*, *Errors*, and *Invariants* as binding, reads *Known gaps* before planning,
  and starts its Map from *Slices*.
- **many sessions or several milestones** → duo-big-plan `create` first. It reads `spec.md`, seeds M1's chunk
  lines from *Slices*, copies the *State model* ownership into *Boundaries*, and keeps the milestones. Do not
  duplicate the slice list in two places: the Map lives in `map.md`, *Slices* is the seed.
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
