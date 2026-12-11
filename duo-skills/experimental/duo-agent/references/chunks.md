# Chunks and formats

Copied from duo so this skill stands alone. If duo's formats change, change this file to match. A session
must be able to switch between duo and duo-agent without relearning any block.

## Map

The Map is a checklist, not prose. Keep it terse.

```markdown
**Map** ([x] verified · [>] in progress · [ ] next · [-] dropped · (?) needs a plan)

- [x] 1. <slice>
- [>] 2. <slice>
- [ ] 3. <slice>
```

`[-]` keeps a dropped chunk with its reason rather than deleting it. `(?)` marks a slice everyone knows is
needed and nobody has planned: a hole in the Map, not a task. This legend is shared with duo-big-plan's
`map.md` and duo-spec's *Slices*, so a line means the same thing in all three files.

## Chunk size

A chunk is one unit the human can audit in one sitting after the run. Small when the case is small, medium
when a whole behaviour has to move at once. Small for its own sake is not a virtue: a chunk too small to run
is two reviews instead of one.

A chunk that adds or changes state always gets the full plan, even if it touches one file. State means a
status enum, a boolean that gates a branch, a nullable field used as a mode, a counter, or a timestamp that
implies a lifecycle.

**Go small** (1 file, minutes, Micro plan) when:

- the change is a fix, a rename, a copy edit, or a config value
- you already know the exact lines, and one verify command settles it

**Go medium** (2 to 5 files, one layer or one screen, full plan) when:

- the change is one behaviour end to end: the widget, the state it reads, the test that pins it
- splitting it would leave the code unrunnable or misleading between chunks
- the pieces share one reason to exist, so they land together and revert together

**Split it** when:

- you cannot say the `Done when` lines in one breath
- two unrelated concerns are inside it, like a behaviour change plus a tidy-up
- the parts need different verify commands
- it is more than about 5 files, or its Map line has grown into a sentence

Name the size on the plan's first line, as in `chunk 3/8 · medium`.

## Plan (one per chunk)

Write it before building, and keep it in `contract.md` under `## Plans`. Unattended runs have nobody to
present it to, so the plan is a record, not an approval gate. The approval already happened in Step 2.

```markdown
## Plan: chunk N/M (<small|medium>) · <slice name>

**Goal**

One sentence, under 20 words. The user-visible outcome of this chunk.

**Done when**

- the contract lines this chunk closes, quoted: C1, C3

**Files**

- new: `path`, what goes here
- edit: `path:123`, what changes there
- read: `contribution/<concern>/` (<n> files, whole), the unit is the folder, never one file from it
- read: `path`, what had to be understood to change this safely

**Approach**

- 3 to 6 bullets. One move each.
- Every bullet that reuses existing code ends with `path:line`.

**Decisions**

- <choice> → why → what was rejected instead

**Risks**

- the unknowns, and what would force a stop (or "none")

**Verify**

- `<command>` → the number I expect
```

## Micro (small chunks only)

Three lines, same field names. Use the full format the moment a path gets shortened to fit.

```markdown
Plan N/M (small), Goal: <one line>.

Files: `path:line`, `path:line`. Read: `contribution/<concern>/`. Reuse: <the pattern, at path:line>.

Verify: `<command>` → <expected number>.
```

## Result (one per chunk)

Printed after the commit. It is the run's log line for a human auditing later.

```markdown
## Result: chunk N/M (<small|medium>) · <slice name>

**Built**

- what actually landed, with `file:line` at the end of the line where it matters

**Contract**

- C1 · met, proof: `<command>` → `<real output>`
- C2 · not met: `<why, and what is left>`

**Verify**

- `<command>` → clean, or the real count of failures
- what I checked by hand, and what I did not check

**Review**

- `<reviewer>` PASS, N findings closed / UNCERTAIN / REJECT after 2 rounds

**Deviation**

- where I left the plan, and why (or "none")

**Commit**

- `<short sha>`, subject is this chunk's Map line

**Decisions**

- calls made alone, one each (or "none")

**Next**

- chunk N+1, one line.
```

Check the chunk against its own contract lines before writing this. `Deviation: none` is what lets the audit
skip re-reading the plan, so it has to be honest rather than polite.
