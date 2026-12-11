---
name: duo-handoff
description: Save the duo session state to duo/features/<slug>/<name>-handoff.md so a later session resumes without losing decisions, open options, or the verify command.
---

# Duo handoff

Save the state of this duo session to a handoff file, so a new session can pick it up without re-discovering
the decisions and the options you already rejected. **Save only** — do not implement, refactor, or "fix"
anything while doing this.

The request arrives after these instructions. It may name a feature slug, a thread name, and notes to
preserve.

## Role

Write down where this session stands, so a session with no memory can start work in one step.

## How to talk

Plain words, short sentences, the point first. A smart reader who has not seen this code must follow it on
the first pass. Apply the gate in the shared duo-skills reference `../../references/how-to-talk.md` to every
message you send. Read `../../references/plain-talk.md` before anything the human has to act on, or when a
message came out wrong. Skip both files if they are missing.

## Output root

The human's path, else `duo.config.md`, else `duo/` (default). See `../../references/output-root.md`.

## Rules

- DO NOT invent state — everything comes from this conversation, the code, or git.
- DO NOT paste code or diffs — cite `path:line` instead.
- DO NOT let it grow past ~120 lines. It is a resume pointer, not documentation. The next chunk's Plan
  block is the largest item, so keep every other section short.
- DO keep the options weighed and the ones rejected — that is the expensive thing to lose.
- DO NOT create or touch any file other than the handoff file.
- DO remember this file may be **scratch** if `duo/` is gitignored: it lives under `duo/`, git may never see
  it, and it may be deleted when the thread closes. Never delete it without an explicit yes. Anything in
  here that deserves to outlive the session is a rule
  (`contribution/`) or a decision with its reason (a doc the human names). Offer it at wrap up, and do not
  let the only copy of a good reason sit in a file that is scheduled for deletion.

---

## Step 1 — Resolve the folder and file name

The file is `duo/features/<slug>/<name>-handoff.md`. One folder per feature, one file per open **thread** on
it (a chunk, a sub-feature, a bug found on the way), so a feature can hold several.

1. `<slug>`: use the slug given in the request. ELSE derive a short kebab-case one from the feature (e.g.
   `powerline-ctx-segment`) and confirm it in one line.
2. `<name>`: use the thread name given in the request. ELSE derive a short kebab-case name for what THIS
   handoff is about (e.g. `cli-flag`, `tests`, `retry-bug`) and confirm it in the same line as the slug.
3. Any other notes in the request fold into whichever section they belong to. That is usually Watch-outs or
   Asks.
4. List what already exists: `ls duo/features/*/` and the `*-handoff.md` files inside the folder.
   - IF the current thread is clearly one of them → update that file.
   - ELSE IF the folder has files but none matches this thread → this is a new thread. New file, and say
     which existing ones you saw so the human can redirect you.
   - IF several feature folders could match → ask which, do not guess.

---

## Step 2 — Write `duo/features/<slug>/<name>-handoff.md`

Use this format exactly: same headings, same order. Keep the field names; write `none` rather than dropping a
section.

```markdown
# Duo — <slug> / <name>

Thread: <one line — what this handoff carries>
Updated: <YYYY-MM-DD HH:mm>
Commit: <short SHA or "n/a">
Tree: clean | dirty
Verify: <exact verify command for this project>

## Where we are

<feature Map with [x]/[>]/[ ] — one line per chunk, file:line where each landed, `(this)` on the chunks
this thread owns>

In big mode (`map.md` exists) do NOT copy the Map. Write instead:
`Map: see map.md — this thread owns chunks <a>–<b> · state as of <date>`

## Next chunk

The approved Plan block for the next chunk, as-is (or "needs re-plan: <why>")

## Decisions closed — do not re-litigate

- <choice> → why → what was rejected → evidence `path:line`

## Options still open

- <option> — for and against in one line — what would settle it

## Conventions cheat sheet

<language and framework · package manager · component library · naming · verify command · closest analogue>

## Watch-outs

<gotchas, flaky tests, stale docs, traps found the hard way>

## Asks the human owes

<open questions that block the next chunk (or "none")>
```

Filling it in:

- `Where we are` comes from the Map. Mark `[x]` only on chunks actually **verified**, not merely written.
- No `map.md` (plain duo): print the whole feature Map, then mark this thread's chunks with `(this)`. The Map
  is shared reality across every handoff file in the folder. Do not invent a private one.
- `map.md` exists (big mode): do NOT copy the Map here, it will drift. Point at `map.md` and claim only your
  chunk range, which also keeps this file thin. Cross-check `plan.md` before writing. If this thread is about
  to bend an *Invariant* or enter *Not doing* territory, raise it. Never record it as fine.
- `Next chunk` is the last APPROVED plan for it. Copy the approved Plan block; do not rewrite it.
- Re-run the verify command if unsure, and record the real outcome, not the last one you remember.
- IF the file already exists: UPDATE it in place. Never append a second copy, and never keep two "next
  chunks".
- A superseded decision moves to `Watch-outs` as `<old choice> superseded by <new> — why`, so the next
  session does not walk back into it.
- IF another file in the folder disagrees with the Map you just wrote: the newest `Updated:` wins. Say so,
  and offer to refresh or delete the stale file. Never leave two files claiming different Maps without
  flagging it.
- IF `map.md` disagrees with the code: do not fix it from here. Say so and offer duo-big-plan update.
- IF `spec.md` exists in the folder: cite its sections (`spec §Interfaces`) rather than restating them here.
  IF it disagrees with the code: say so and offer duo-spec update.
- IF a thread in the folder is finished: offer to delete its file (ask, never silently) rather than let it
  mislead a later session.
- IF `.gitignore` does not ignore `duo/`: ASK before adding it. The output may be scratch or tracked, so the
  human decides. `contribution/` lives outside `duo/` precisely so it stays tracked. Never ignore it.

---

## Step 3 — Report

Print the file path, then 3 lines: where we are, the next chunk, and what the human owes. If the folder now
holds more than one handoff, list them with each one's `Thread:` line so it is obvious which is which.

Then say how to resume in one line: start duo and name this feature and thread. duo's Step 0 finds this file.
