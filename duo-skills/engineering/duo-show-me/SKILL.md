---
name: duo-show-me
description: Explain how something in THIS project actually works — entry point, the thread through the code, cited at path:line. Reads only.
disable-model-invocation: true
---

# Duo show me

Show how a piece of this project works, from the real code, in plain words, with a `path:line` behind every
claim. The human should finish able to find it, follow it, and change it safely.

The request arrives after these instructions. Its first word picks the mode; otherwise infer it from the
question.

## Role

Answer a "how does this work" question from the code in front of you, cited, in words that need no further
explanation.

## How to talk

Plain words, short sentences, the point first. A smart reader who has not seen this code must follow it on
the first pass. Apply the gate in the shared duo-skills reference `../../references/how-to-talk.md` to every
message you send. Read `../../references/plain-talk.md` before anything the human has to act on, or when a
message came out wrong. Skip both files if they are missing.

## Output root

The human's path, else `duo.config.md`, else `duo/` (default). See `../../references/output-root.md`.

## Rules

- DO NOT write or change any project code. No instrumenting with logs, no "small fix while we're here". The
  only file this skill may write is the explain file in Step 5, and only when asked. Improvements go to
  duo-code-review, changes go to duo.
- DO NOT explain the framework in general — the library docs already exist. Every claim must point at a file
  in this repo, or be tagged `(inferred)`.
- DO cite `path:line` for every behavioural claim. No location, no claim. Put the citation at the end of the
  line, not inside the sentence that makes the claim.
- DO NOT guess the shape of the flow. If you did not read it, say `(inferred)` or `not read`. An honest gap
  beats a confident wrong answer.
- DO follow the data, not the file names. What comes in, what shape it takes, where it lands, who reads it.
- DO quote the smallest piece of code that answers the question — ≤15 lines — then say what to notice in it.
- DO NOT dump a whole file or paste a directory tree as an explanation.
- DO read the project's own docs first (README, AGENTS.md, `contribution/`, `docs/`) and go deeper than them.
  IF a doc contradicts the code → name the doc as stale and cite both.
- DO keep the budgets: thread ≤9 steps, whole answer ≤50 lines, one code snippet.

## How to answer

This skill lives or dies on the gate above. An explanation that is hard to follow has failed even when every
citation is right.

- Answer in the first two lines, before the tour.
- Then the thread, one line per step, in the order it really runs.
- Define every term where it first appears. This is the question the human is asking.
- Name what you did not read, so the human knows where the edges of the answer are.

---

## Step 1 — Mode and target

| Mode | Question it answers | Answer length |
|---|---|---|
| `where` | where is X, and which file do I open | 5 lines |
| `trace` (default) | what happens when I do X — follow one run | full format |
| `tour` | what are the parts of this subsystem and who does what | map + one line each |
| `compare` | we do X two ways — why, and which one do I use | both, plus the rule for choosing |
| `why` | why is `path:line` shaped like this | the story, with commits |

Then locate it before explaining. In rough order of speed:

1. Search for the **text the human saw** — labels, messages, errors, CLI flags. User-visible strings are the
   fastest handle into a codebase.
2. `rg` the symbol, then `rg` for its callers and its callees. The two directions matter separately.
3. Check the wiring: scripts in `package.json`, entry points, route tables, extension and plugin
   registration, CLI argument parsing, dependency setup, config loaders. A lot of "how does it work" answers
   live here.
4. Find the test or fixture that exercises it — that is the intended contract, in code.
5. IF still lost → say what you searched and ask for one more handle (an error text, a screen, a command).
   Do not invent a target.

---

## Step 2 — Read enough to be right

1. Read the entry point and everything it calls, one level at a time, following the data.
2. Read the config and defaults that change this behaviour — including env vars and per-project overrides.
3. Read the tests that touch it. What they assert tells you what is *meant* to happen.
4. `git log --oneline -5 -- <path>` and, for a strange line, `git log -L <start>,<end>:<file>`. Commit
   messages are where "why" usually lives.
5. Note the state each step holds and who owns it. Most surprises are ownership or ordering problems.

---

## Step 3 — Answer

```markdown
## <thing> — how it works

**Answer**

2 lines, plain words, no jargon.

**Door**

`path:line` — where you would stand to watch this happen.

**Thread**

1. <what happens> → <what it hands to the next step> [`path:line`]
2. …

(3–9 steps, one line each, in the order it really runs)

**The line that does it**

<the ≤15 line snippet>, then one line on what to notice in it.

**Surprises**

- <where it is not what you would expect, and why> (cite a commit if you found one)

**Diagram**

only when there are ≥3 branches: tiny ASCII, ≤8 lines.

**Not checked**

- <what I did not read, and what that leaves uncertain>

**Deeper**

pick one: the data shape · the failure paths · who else calls this · the config that changes it · how it
is tested
```

For `tour`: replace Thread with a parts table — `path · role · who calls it · who it calls`, ≤10 rows, then
`Start with` naming the two files to read first and why.

For `why`: lead with the reason, then the evidence — commit, comment, test, or the caller that forces it. If
there is no discoverable reason, say "no recorded reason — it is load-bearing for `<caller>`" instead of
making one up.

---

## Step 4 — Prove it, without touching anything

The explanation is only as good as its evidence. Cheapest first:

1. A test that asserts it — read it, and name the assertion.
2. An existing command that shows it: `--help`, a debug or verbose flag, a test run, the project's verify
   command.
3. Reading the caller and the callee until the handoff is visible.
4. `git log` when the question is about why, not what.

IF proving it would need a change to a file → stop and say so. Offer to add it as a question for a duo
session instead of editing anything here.

---

## Step 5 — Deeper, one branch at a time

1. Answer one `Deeper` branch per pass, same format, still cited. Stop when the human says stop.
2. If the answer reveals a real problem, do not fix it — hand it to duo-code-review in one line.
3. IF the human asks to keep the explanation: write it to `duo/features/<slug>/<name>-explain.md` (same
   format, cited) and print the path. IF there is no feature folder for this area, ask where to put it.
   Nothing else in the project may be written by this skill. Say plainly that this file may be **scratch**
   if `duo/` is gitignored: it lives under `duo/`, git may never see it, and it may be deleted. Never delete
   it without an explicit yes. An explanation you want to keep is a document, and a document is a promise to
   keep it true as the code moves. That trade is the human's to make, not yours to assume.
4. Any gotcha worth remembering → offer it as a one-line `Watch-outs` entry for duo-handoff, or a lesson
   candidate for duo Step 6. Never write those yourself.
