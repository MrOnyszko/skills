---
name: duo-big-plan
description: Write and maintain duo/features/<slug>/plan.md and map.md so many sessions keep the same direction on a big feature.
---

# Duo big plan

Own the long-lived layer of a feature that spans many sessions.

The request arrives after these instructions. It names a feature slug and optionally a mode: `create`,
`update`, or `status`.

Four files, four decay rates:

| File | Answers | Written when | Owner |
|---|---|---|---|
| `spec.md` | what it does, what it is called, what it returns, what fails | before the first chunk, then on change | duo-spec |
| `plan.md` | why this shape, what would change my mind | milestones, scope, sequencing | this skill |
| `map.md` | what is left, in what order, who owns it | every verified chunk | this skill (duo ticks lines) |
| `<name>-handoff.md` | what do I do first in this new session | every session end | duo-handoff |

Chunk detail never lives here. The chunk's Plan block (duo Step 3) is the only place detail is allowed. And
the technical truth never lives here either: that is `spec.md`, which duo-spec owns.

## Role

Keep the direction of a multi-session feature written down where a new session will find it. Keep it short
enough that it stays true. Plan and record. Do not implement.

## How to talk

Plain words, short sentences, the point first. A smart reader who has not seen this code must follow it on
the first pass. Apply the gate in the shared duo-skills reference `../../references/how-to-talk.md` to every
message you send. Read `../../references/plain-talk.md` before anything the human has to act on, or when a
message came out wrong. Skip both files if they are missing.

## Output root

The human's path, else `duo.config.md`, else `duo/` (default). See `../../references/output-root.md`.

## Rules

- DO NOT create these files for small work. Run the Gate (Step 2) first and write nothing if it fails.
  Big-plan creep on a one-session feature is the failure mode to design against.
- DO NOT enumerate the whole feature as chunks up front. Name only the CURRENT milestone's chunks. Later
  milestones get a `done when` line and nothing else. Chunks get written as you learn — that is the point.
- DO NOT put code, diffs, file-by-file notes, or Plan blocks in `plan.md`. Test every line: *would this
  still be true if the implementation changed twice?* If no → `map.md` or a handoff file.
- DO NOT edit `plan.md` often. Only on milestone close, a sequencing change, or a scope change — and each
  write appends one change-log line. Never silently edit, never rewrite history.
- DO ask "is the approach still right?" at every milestone close and record the answer, even "yes,
  unchanged". That question is the whole reason the file exists.
- DO keep the budgets: `plan.md` ≤120 lines, `map.md` one line per chunk, one milestone section ≤40 lines.
  Over budget means SPLIT into another feature folder — not compress the wording.
- DO keep one invariant list. IF `spec.md` exists, `plan.md` points to its *Invariants* and does not copy
  them. Two lists drift.
- DO NOT implement, refactor, or review code in this skill. Plan and record only.
- DO remember both files live under the output root. `duo/` may be gitignored, so the files may be scratch.
  Never delete them without an explicit yes. The other durable layer is `contribution/`. So anything in
  `plan.md` that will still be
  true in a year is not really plan material. An *Invariant* that is really a rule of the codebase goes to
  `contribution/`, and the line here becomes a pointer to it. A *Sequencing decision* whose reason has to
  outlive this folder goes into a doc the human names, and the line here becomes a pointer to that.

---

## Step 1 — Resolve slug, mode, what exists

1. `<slug>`: given in the request. ELSE derive a short kebab-case name from the feature (e.g.
   `powerline-ctx-segment`) and confirm it in one line.
2. Mode: `create`, `update`, or `status` if the request names one. IF not given: `plan.md` exists →
   `update`, ELSE → `create`.
3. Read what already exists before asking anything: `plan.md`, `map.md`, `spec.md` (duo-spec, if written),
   `ls duo/features/<slug>/`, and
   each `*-handoff.md` (its `Thread:` and `Next chunk` lines). Read the code enough to answer your own
   questions. IF `spec.md` has `Status: draft` → treat its *Slices* as a proposal, not a commitment, and say
   so before seeding any Map line.

→ Next: `status` → Step 7 · `create` → Step 2 · `update` → Step 6

---

## Step 2 — Gate (create only)

Answer in one line each, from the request or from the code:

- more than one milestone?
- will it span more than one session?
- does it cross more than two layers (data + state + UI, CLI + core + tests, …)?

IF fewer than two are yes → say "this fits in plain duo — no plan.md/map.md", give the reason in one line,
and STOP. Write no files.
ELSE → Next: Step 3.

---

## Step 3 — Ask once (create only)

Ask in ONE message, and skip anything the code or the existing files already answer:

1. **Outcome**: what exists at the end that does not today, in user-visible terms?
2. **Not doing**: what are you explicitly NOT doing?
3. **Shape**: the 3 to 6 moves you already expect, and why that order?
4. **Invariants**: what must stay true after every chunk (≤6)?
5. **Risks**: what scares you most, and what would you probe first?
6. **Milestones**: how would you cut it into things you could demo or hand over (3 to 7)?

IF the human already has notes or handoff files for this feature → propose answers from them and ask for
corrections instead of asking cold.

→ Next: Step 4

---

## Step 4 — Write `plan.md`

```markdown
# Big plan — <slug>

Updated: <YYYY-MM-DD>
Status: active | blocked | paused
Verify: <exact command>
Milestone gate: <what must pass before a milestone may be called done>

## Outcome

<2–3 lines: what exists at the end that does not today, in user-visible terms>

## Not doing

<explicit exclusions, one line each · the highest-value section in a long project>

## Approach

- <3–6 moves, in order, one line each, plus why this order>

## Invariants: must hold after every chunk

<IF spec.md exists: "See spec.md §Invariants." Do not repeat the list here. ELSE: ≤6 testable statements,
e.g. "no layer imports upward", "the old config format still loads">

## Boundaries

<what may depend on what · where new code goes · what must not be touched>
<IF spec.md exists: "State ownership: see spec §State model.">

## Milestones

1. <name> · done when <observable outcome> · chunks 1 to 6 · <status>
2. <name> · done when <observable outcome> · chunks · <status>

(3 to 7 total; each one could be demoed or handed to someone else)

## Sequencing decisions: do not re-litigate

- <choice> → why → rejected alternative → evidence `path:line`

## Risks

- <risk> · early warning <what you would see> · cheapest probe <chunk N>

## Change log

<YYYY-MM-DD> · <what changed> · <why>
```

Filling it in:

- `Not doing` gets real entries or says `none yet`, never left out. It is what stops scope creep at 2am.
- `Invariants` must be checkable by looking at the code, not by opinion.
- Any risk without a cheap probe is a guess. Either name the probe (an early chunk that ends in a throwaway
  experiment, deleted afterwards, nothing committed) or move it to `Not doing` / drop it.
- A *Sequencing decisions* line stays one line: the choice, the reason in a clause, the rejected
  alternative. `plan.md` may be scratch if the root is gitignored, so a reason that must survive the feature
  goes into a doc the human names, and this line points at the doc. Two copies of the same rationale means
  one of them will be the stale one.
- Later milestones stay unnamed beyond their `done when` until they become current (Step 5.4).

---

## Step 5 — Write `map.md`

```markdown
# Map — <slug>

Updated: <YYYY-MM-DD>
Done: 0/6
Blocked: none

Legend: [x] verified · [>] in progress · [ ] next · [-] dropped · (?) needs a plan — the shared legend,
defined in duo's *Format — Map*. Same marks, same meaning, no local variants.

## M1 — <milestone name>  (done when: <observable outcome>)

- [ ] 1. <chunk title> · <file:line or path tbd> · <spec §X or none> · thread: <name or unassigned>
- [ ] 2. <probe the risky thing> · path tbd · <spec §X or none> · thread: unassigned

## M2 — <milestone name>  (done when: <observable outcome>)

(chunks named when M2 becomes current)
```

Filling it in:

- One line per chunk, always: `status. title · file:line or path tbd · spec §X or none · thread`.
  Longer than that means a Plan block leaked out — move it.
- Number chunks continuously across milestones, so `chunks 1–6` in `plan.md` stays meaningful.
- Put the probe for each named risk early in its milestone — cheaper to prove than to re-plan. It is an
  ordinary chunk with an ordinary `[x]`, earned the same way as every other line: duo verifies it, the human
  approves it. Write what it proved onto the matching *Risks* line in `plan.md`, so the next reader knows
  which risks are dead. A probe that ran but was never ticked is an open question nobody owns. Update mode
  names it.
- Only M1's chunks are listed at create time. Later milestones keep a placeholder line.
- Chunks are sized by duo's **Chunk size** rule: small to medium, one reviewable unit each. Do not pre-split
  a milestone into micro-chunks here. A line like "add the import" is not a chunk.
- IF `spec.md` exists → its *Slices* section seeds M1's lines, and every Map line names the spec section in
  its `spec §X` slot, like `spec §Interfaces`. Use `none` when no section applies. Sections are named, not
  numbered, so the citation survives a re-cut.
- Dropped chunks stay as `[-] … — dropped: <reason>`. Deleting them loses the reason.

Then report: print both paths, the current milestone with its gate, and the first 3 chunks. Ask for
approval of the **slice order only** (not their detail — that is duo's Step 3 job). Then continue in duo
on chunk 1.

→ Next: duo Step 3

---

## Step 6 — Update mode (maintenance, not rewriting)

1. Re-verify before trusting anything: run the `Verify` command from `plan.md`, run `git status`, and
   compare the code against `map.md`. Tick lines that are actually done. Reality wins — say what changed.
   Name any probe chunk that ran but was never ticked, and any risk still carrying no probe. IF a
   *Sequencing decisions* entry has been reversed in the code: that is a superseded decision. Say so, and
   append a change-log line rather than quietly rewriting the entry.
2. IF the current milestone meets its gate →
   ask "is the approach still right?", record the answer (including "yes, unchanged") as a change-log line,
   mark the milestone done, and only NOW name the next milestone's chunks in `map.md`.
   ELSE → skip to 3.
3. Update what moved: milestones, risks, sequencing decisions, `Not doing`. Append one change-log line:
   `<date> · <what changed> · <why>`.
4. IF a thread is finished: offer to delete its handoff file (ask, never silently).
5. IF `plan.md` is over ~120 lines, or a milestone section over ~40 lines → propose splitting the
   overflowing part into its own feature folder with its own `plan.md`.
   ELSE → keep it as is; do not compress wording to fit.
6. Report: current milestone, done against total, what changed in the file, next chunk.

---

## Step 7 — Status mode (read only, ≤12 lines)

Read `map.md` and each `*-handoff.md` (`Thread:`, `Next chunk`). Print at most: done count, current
milestone and its gate, threads in progress (name, chunk, last touched), anything blocked, the next 3
chunks, and the last change-log line. Write nothing. If `map.md` contradicts the code, say so and offer
Update mode instead of reporting fiction.
