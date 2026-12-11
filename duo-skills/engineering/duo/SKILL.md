---
name: duo
description: Co-programming workflow. Plan before coding, then build in human-reviewed chunks sized small or medium to the case, verify each one, capture the lessons.
disable-model-invocation: true
---

# Duo

## Role

Duo is the human-and-agent co-programming workflow. Plan before coding. Then build the feature in
**human-reviewed chunks, sized small or medium to the case**, one reviewable unit at a time, big enough to
matter, small enough for the human to hold in their head. Verify each chunk and capture the lessons as you
go. The human watches, edits, corrects, and approves.

The request arrives after these instructions. Treat it as the task.

---

## How to talk

Plain words, short sentences, the point first. A smart reader who has not seen this code must follow it on
the first pass. Apply the gate in the shared duo-skills reference `../../references/how-to-talk.md` to every
message you send. Read `../../references/plain-talk.md` before anything the human has to act on, or when a
message came out wrong. Skip both files if they are missing.

## Output root

The human's path, else `duo.config.md`, else `duo/` (default). See `../../references/output-root.md`.

## Rules

- DO NOT attempt the whole feature in one pass. ONE chunk at a time, sized small or medium by the rules in
  Step 3. Small when a fix is a fix. Medium when one behaviour has to land end to end to be reviewable.
- DO NOT write non-trivial code before presenting a plan and getting approval.
- DO NOT create plan, status, or note files. Keep them in the conversation. The only exceptions are the
  files the other duo skills own:

  ```text
  duo/design/<slug>/                        duo-design-thinking
  duo/features/<slug>/spec.md               duo-spec
  duo/features/<slug>/plan.md + map.md      duo-big-plan
  duo/features/<slug>/<name>-handoff.md     duo-handoff
  duo/features/<slug>/<name>-review.md      duo-code-review (only on an explicit ask)
  duo/features/<slug>/<name>-explain.md     duo-show-me (only on an explicit ask)
  duo/prototypes/<slug>/                    duo-prototype
  duo/lessons.md                            duo (open decisions and lessons, Step 6)
  contribution/                              duo-gen-contribution
  ```

  Follow their formats. Never improvise another layout.
- `duo/` is the default output root. It may or may not be gitignored; never delete output files without an
  explicit yes. `contribution/` is the durable, tracked place. Nothing crosses into tracked by itself. It
  crosses when the human says so, in a commit.
- `contribution/` belongs to duo-gen-contribution. Duo reads it at Step 1 and writes into it only at
  Step 6, only for a lesson the human approved, and only in that skill's file shape.
- DO NOT treat a handoff file as truth. It is a resume pointer. On resume, re-verify against the code and
  git state, and let reality win.
- DO NOT rewrite `plan.md` or `map.md`. Duo reads them, treats *Invariants* as binding on every chunk, and
  ticks only the line of a chunk it has verified. Anything else goes through duo-big-plan update.
- DO NOT auto-promote lessons into docs or `contribution/`. Queue them in `duo/lessons.md` at wrap-up
  (Step 6) and let the human choose what crosses.
- DO NOT invent from scratch when the codebase already has a solution. Search first.
- DO NOT open a file in `contribution/` in pieces. Once the area you will work in is known, load the whole
  concern: every file in that folder, start to finish, plus the root `readme.md` and `common-mistakes.md`.
  The budgets keep one concern to a few hundred lines, so reading all of it costs less than re-deriving the
  registration step it already names. A partial read is how wiring steps and traps get missed, because both
  sit at the bottom of the file.
- DO NOT silently deviate from project conventions. Raise it instead.
- DO NOT switch out of co-programming mode (to unattended or autonomous) without permission.
- DO NOT free-form a plan. Use the Map, Chunk size, Plan, Micro, and Result formats below. Keep the field
  names. Write `none` rather than dropping a field.
- DO NOT pad a small chunk with the full plan format, and DO NOT use Micro when anything is uncertain, or the
  change touches more than one file. If you have to shorten a file path to fit a Micro line, that is a
  full plan in disguise. Write the full one.
- DO NOT split an edit just to make chunks look tiny, and DO NOT merge two concerns to make one chunk look
  efficient. Two files that only work together are one chunk. A behaviour change plus a tidy-up are two.
- DO NOT ask more than one question in a message. Put everything else under `Decisions` with your choice
  and your reason.
- DO ask when in doubt about scope, direction, or intent.

---

## Step 0: Resume check

1. Check for `duo/features/` in the project. IF it does not exist → skip to Step 1.
2. Resolve the feature folder first, then the thread file `duo/features/<slug>/<name>-handoff.md`.
   IF the human named the feature or thread (or attached a file), or exactly one matches the request:
   → read it.
   ELSE IF several folders match, or one folder holds several `*-handoff.md` files:
   → list each with its `Thread:` and "Where we are" line, and ask which one to continue. Or start a new
     one.
3. Read the feature's long-lived files:
   - IF `duo/features/<slug>/plan.md` exists → read `plan.md` and `map.md`. Treat *Invariants* as binding
     on every chunk and *Not doing* as off-limits. Print only the CURRENT milestone's slice of the Map.
   - IF `duo/features/<slug>/spec.md` exists → read it. IF `Status: agreed`, its *Behaviour*, *State model*,
     *Interfaces*, *Errors*, and *Invariants* are binding on every chunk. IF `Status: draft`, treat it as
     advisory: say so, and offer duo-spec to finish it. Its *Slices* section is a seed, not the Map. Where the
     spec and the code disagree, the code wins; say so and offer duo-spec update.
   One Map only, in this order: `map.md`, then spec *Slices* as a seed. Say which one you followed.
4. On resume: find the verify command, run `git status`, and re-read the files the Map names. The verify
   command comes from, in order: the handoff's `Verify`, `plan.md`'s `Verify`, then the Step 1 cheat sheet.
   IF none exists → ask the human for the one command that proves this feature still works. Reality wins over
   the file. Where they disagree, update the file and say what changed. IF two handoff files in the folder
   disagree, the newest `Updated:` wins. Say which you followed.
5. Say which feature and thread you resumed. Restate the Map and the next chunk in plain words. Confirm the
   human still wants that direction.

→ Next: Step 1 (new feature) or Step 2/Step 3 (resuming, skip re-planning only if the next chunk is still
  approved and the code still matches)

---

## Step 1: Discover project conventions

1. Read once per project, whole file each time:
   - README, AGENTS.md, CONTRIBUTING.md
   - `contribution/readme.md` (the index), `contribution/common-mistakes.md`, and, where they exist,
     `architecture.md` and `commands.md`
   - the rest of `docs/`, and relevant agent skills
   - one complete working feature or module, end to end. The closest analogue. duo-show-me in `tour` mode
     finds the entry points when you cannot spot one.

   Do NOT open every concern folder here. Build the **concern index** instead: one line per folder, as
   `<folder>, <covers>, <files>`. The full load happens at Step 4, in the concern this chunk actually
   touches, while it is still fresh.
2. Record a lean cheat sheet, one item per line:
   - language and framework
   - package manager
   - component library
   - naming style
   - verify command (analyze, lint, build, test)
   - relevant skills
   - closest analogue, as `path`
   - concern index: `<folder>, <covers>, <files>`, one line per concern folder, taken from the index and
     the folder listing
3. IF no documented conventions exist → ASK the human for the cheat sheet (verify command, style, analogue)
   and record it.
   ELSE → proceed with what you found.
4. Check the file layout once per project and mention it once: `duo/` ignored, `contribution/` tracked.
   IF it is not set up → show this block and ask before touching `.gitignore`:

   ```gitignore
   duo/
   ```
5. IF `duo/lessons.md` exists → note the open count in one line, like *lessons queue: 7 open, oldest 3
   weeks*. Do not read it out and do not act on it here. It gets its air at Step 6.

→ Next: Step 2

---

## Step 2: Understand scope

1. Rephrase the request in your own words and confirm you understood it.
2. IF the scope is clear → do not over-ask. Identify the first slice worth its own review: one unit that is
   runnable when it ends.
   ELSE → ask one probing question, the one that unblocks the scope. Put the rest under `Decisions` with your
   recommendation.
3. Confirm the direction before planning.
4. IF the ambiguity is about *what is worth building* (who it is for, which problem to solve) rather than
   how → suggest duo-design-thinking. `fast` mode is enough for small internal work. Then come back here.
5. IF the feature will run to more than ~4 chunks and no `spec.md` exists → suggest duo-spec: one agreed
   technical document now, instead of the same five conversations repeated per chunk. Small features skip
   it.

→ Next: Step 3

---

## Step 3: Plan before coding

1. Identify the slices the whole feature will need, in rough order. Present the breakdown as the **Map**
   (format below) and keep it current for the rest of the session.
2. Size the chunk first with **Chunk size** below, then plan it: **Micro** for a small chunk, the **Plan**
   format for a medium one. Full format whenever the chunk is medium, changes anything other code reads (a
   function, API, config, CLI flag), or has anything under `Asks` or `Risks`. Escalate to full the moment
   anything is uncertain.
3. Present that plan, including what you reused, from a real search, before doing any work.
4. IF the plan hinges on something the human cannot settle from words (a layout, a flow, what the screen
   shows) → suggest the design-thinking Prototype phase as a detour. Come back to this chunk with what it
   settled.
5. IF `Risks` names a technical unknown (can this library do X, does the platform allow Y, is it fast
   enough at our size) → put a probe chunk in front of this one. The smallest throwaway that answers it:
   code nobody keeps, no tests, no commit. Say what each answer would change. Come back to this chunk with
   what it showed.
6. Apply the corrections. Only proceed after explicit approval.
7. Hold the plan as a working hypothesis. If it conflicts with the code or with what the human agreed, say
   so.
8. Re-print the Map at the top of every later plan in this session, with progress marked, so the human
   always knows where we are.

### Chunk size (decide this before the plan)

A chunk is one unit the human can review, run, and commit in one sitting. Small when the case is small,
medium when a whole behaviour has to move at once. Small for its own sake is not a virtue: a chunk too small
to run is two reviews instead of one.

A chunk that adds or changes state always gets the full plan, even if it touches one file. State means a
status enum, a boolean that gates a branch, a nullable field used as a mode, a counter, or a timestamp that
implies a lifecycle.

**Go small** (1 file, minutes, Micro plan) when:

- the change is a fix, a rename, a copy edit, or a config value
- you already know the exact lines, and one verify command settles it
- the human would read the whole diff in under two minutes

**Go medium** (2 to 5 files, one layer or one screen, one sitting, full plan) when:

- the change is one behaviour end to end: the widget, the state it reads, the test that pins it
- splitting it would leave the code unrunnable or misleading between chunks
- the pieces share one reason to exist, so they land together and revert together

**Split it** when any of these is true:

- you cannot say the `Done when` lines in one breath
- two unrelated concerns are inside it (a behaviour change plus a tidy-up, a feature plus a refactor)
- the parts need different verify commands
- it is more than ~5 files, or its Map line has grown into a sentence

Name the size on the plan's first line, as in `chunk 3/8, medium`, so the human knows what they are
agreeing to read.

### Format: Map (top of every plan)

The Map is a checklist, not prose. Keep it terse.

```markdown
**Map** ([x] verified · [>] in progress · [ ] next · [-] dropped · (?) needs a plan)

- [x] 1. read context-usage numbers from the session context
- [>] 2. render a `ctx 42%` segment into the bar
- [ ] 3. amber past 80%, red past 95%
- [ ] 4. verify + tidy
```

These five marks are the **shared legend**. duo-big-plan's `map.md` and duo-spec's *Slices* use exactly the
same ones, so a line means the same thing in all three files. `[-]` keeps a dropped chunk with its reason
rather than deleting it. `(?)` marks a slice everyone knows is needed and nobody has planned yet: it is a
hole in the Map, not a task.

### Format: Plan (one per chunk)

```markdown
## Plan: chunk N/M (<small|medium>) · <slice name>

**Goal**

One sentence, under 20 words. The user-visible outcome of this chunk.

**Done when**

- 2 to 4 checkable statements. Observable. Never "code is written".

**Files**

- new: `path`, what goes here
- edit: `path:123`, what changes there
- read: `contribution/<concern>/` (<n> files, whole), the unit is the folder, never one file from it
- read: `path`, code or docs outside `contribution/` that must be understood to change this safely

**Approach**

- 3 to 6 bullets. One move each.
- Every bullet that reuses existing code ends with `path:line`. Reuse without a location is a guess.

**Decisions**

- <choice> → why → what was rejected instead
- This is where everything that is not a real question goes. The human can veto a line without stopping
  you.
- Cite the rule in `contribution/` where one covers it; do not restate it. A reason that will still matter
  in a month goes on the Step 6 list, so the human decides where it gets written.

**Risks**

- the unknowns, and what would force planning again (or "none")

**Verify**

- command → what I expect to see, with the number I expect
- the manual step I will eyeball

**Asks**

- at most ONE, yes or no, with my recommendation on the same line (or "none")

OK to build this chunk?
```

`Done when` is the contract for Step 5, keep it checkable.

### Format: Micro (small chunks only)

Three lines, same field names. Full format the moment a path gets shortened to fit.

```markdown
Plan N/M (small), Goal: <one line>.

Files: `path:line`, `path:line`. Reuse: <the pattern, at path:line>. Read: `contribution/<concern>/` (<n> files, whole).

Verify: <command> + <manual check>. OK?
```

→ Next: Step 4

---

## Step 4: Implement the slice

1. **Load the concern** before writing a line. Open every path in the plan's `read:` lines to its last line:
   the whole `contribution/<concern>/` folder, plus the root `readme.md` and `common-mistakes.md`. Where the
   read tool truncated, continue from the next offset until the file ends. Re-load when the chunk moves to a
   different concern. Your own cheat sheet, or your memory of an earlier chunk, is not a source.
2. Search the source tree for existing patterns and solutions. REUSE over invent.
3. Follow the project's conventions even if you disagree. Raise it, do not silently deviate.
4. IF the slice outgrows the approved plan → STOP, re-present the revised plan, get approval before
   continuing.
   ELSE → complete the slice.

→ Next: Step 5

---

## Step 5: Verify and review the slice

1. Run the project's verify command from the Step 1 cheat sheet.
2. Fix any issues. Re-run until clean.
3. Quote the real outcome: the count of tests and errors from the run you just did, not the last one you
   remember.
4. IF the feature has `map.md` (big mode) and this chunk is verified → tick `[x]` on that chunk's line and
   refresh the done count. A one-line edit, no prose.
   IF the chunk was a probe → tick it the same way, and write what it proved into the `Risks` line it
   answers.
   IF that was the last chunk of the current milestone → run duo-big-plan update before planning the next
   milestone.
5. Commit the verified chunk, once the human has approved it. **One commit per chunk.** Never two chunks in
   one commit, and never a commit that mixes a chunk with an unrelated tidy-up. The commit is what carries
   this chunk past the session. `map.md` may be scratch if the root is gitignored; history is not. Never
   delete output files without an explicit yes.

   ```text
   <the chunk's Map line, as the subject>

   Done when:
   - <each line from the Plan, marked met>

   Verify: <command> → <outcome, with the number>
   ```

   IF the human prefers to commit themselves → hand them this block ready to paste, and say so.
   IF the tree has changes that are not this chunk's → say what they are and ask before staging anything.
6. Report the chunk with the **Result** format below, then confirm with the human.
   IF the human wants a second pair of eyes on the chunk → duo-code-review. It writes nothing to disk
   unless asked.
7. IF more slices remain (from the Step 3 Map) → propose the next chunk and return to Step 4, or re-plan in
   Step 3 if the scope shifted.
   IF the human stops here with slices still open → save state with duo-handoff, then stop.
   ELSE (all slices done) → go to Step 6.

### Format: Result (one per chunk)

```markdown
## Result: chunk N/M (<small|medium>) · <slice name>

**Built**

- what actually landed, with `file:line` at the end of the line where it matters

**Loaded**

- the `contribution/` files opened in full for this chunk, one per line (or "none, no concern applies")

**Verify**

- command → clean, or the real count of failures
- what I eyeballed by hand, and what I did not check

**Deviation**

- where I left the approved plan, and why (or "none")

**Commit**

- `<short sha>`, subject is this chunk's Map line

**Lessons**

- lines for the Step 6 queue, one each (or "none")

**Next**

- chunk N+1, one line. OK to continue?
```

Check the chunk against its own `Done when` lines before writing this. `Deviation: none` is what lets the
human skip re-reading the plan, so it has to be honest rather than polite.

---

## Step 6: Wrap up (all slices implemented)

1. Summarize everything built across the feature or session.
2. Queue the session's loose ends in `duo/lessons.md`. Two kinds go in: the **decisions** whose reason only
   this transcript holds (a `Decisions` line nobody will remember why), and the **lessons**: your
   candidates, the `Learned` lines from prototypes, and the `Keep` items from duo-code-review. Insert
   one line each at the top of `## Open`. Writing a line down is not promoting it; nothing promotes itself.

   ```markdown
   # Lessons, <project>

   Promote: name the line and I write it. Nothing promotes itself.

   ## Open

   - <YYYY-MM-DD> · lesson · chunk 3 · occurrence counts are measured, never guessed
     → contribution/writing/numbers.md
   - <YYYY-MM-DD> · decision · chunk 5 · commit subjects come from the Map line, so the Map line gets
     written before the code → contribution/git/commit-messages.md

   ## Promoted

   - <YYYY-MM-DD> · lesson · verify commands live in the Step 1 cheat sheet, not in each plan
     → contribution/testing/readme.md
   ```

   One line per entry: `date · kind · where it came from · the line → where it wants to go`. Newest first. A
   line that cannot name its destination is a complaint, not a lesson: cut it or name the file now.
3. Print the lines you added, numbered, then ask once which to promote. Promote only what the human names.
   A promotion goes through duo-gen-contribution's shape: cited, verbatim where it is a template, into the
   existing file that owns the concern, not a new file. A line without `path:line` or a commit is not
   evidence enough to promote. Ask for the location first. Move each promoted line to `## Promoted` with the
   date and the file it landed in. IF the human wants to revisit the queue in a later session → print
   `## Open` grouped by the file each line wants.

   ```markdown
   1. <the rule or decision, one line> → <doc or concern to put it in> → <evidence: path:line or a commit>
   ```

4. For each confirmed promotion: write it into the relevant doc, then **grep for and fix OTHER stale
   copies** of the old guidance before finishing.
5. Print the **Queue** block, even when the answer to 2 and 3 was "nothing". This is the last thing the
   session writes down. It is the only place that says out loud what stays in the transcript and dies with
   it. Silence is not an acceptable answer here.

   ```markdown
   **Queue**

   - `duo/lessons.md`, <n> open (<m> added this session), oldest <age>
   - promoted this session: contribution/testing/mutation-testing.md (1 line)
   ```

   Every open line is a promise to promote it or delete it. Never delete output files without an explicit
   yes. Anything the human does not ask for is considered deliberately thrown away, and should not be
   re-raised.
6. Print the final Map with every chunk marked `[x]`, or say which chunks were dropped and why. Name any
   probe chunk that ran but never had its answer written down, rather than leaving it for a later session to
   trip over.
7. IF handoff files exist for this feature → offer to delete the ones whose thread is finished, and the folder
   itself once the whole feature is done. Never delete silently.
8. Confirm done and hand off. IF chunks remain open and the session is ending → save state with duo-handoff
   before finishing.

---

## Which duo skill to use

| You want to | Use |
|---|---|
| settle what to build and for whom | duo-design-thinking |
| turn an agreed feature into a technical spec | duo-spec |
| see and click a screen before coding | the design-thinking Prototype phase |
| plan a feature that spans many sessions | duo-big-plan |
| explain how existing code works | duo-show-me |
| a second pair of eyes on a diff | duo-code-review |
| save the session so a new one can resume | duo-handoff |
| turn this codebase's habits into `contribution/` | duo-gen-contribution |
| build it, in chunks | this skill |
