---
name: duo-gen-contribution
description: Generate or refresh an agent-facing contribution/ from a project's real code — verified patterns, verbatim templates, exact wiring order. Writes only inside contribution/.
disable-model-invocation: true
---

# Duo gen contribution

Turn a project's actual code into `contribution/` — the agent-facing layer that says **how code in this
project is written**: verified patterns, copy-paste templates, exact commands, the full ordered wiring
sequence, and the traps that recur here. So any agent can write correct, idiomatic code without guessing and
without re-deriving the same lesson every session.

The request arrives after these instructions. Tokens in it: a target dir, a mode (`create`, `refresh`,
`audit`, `status`), and a focus.

A `contribution/` is **not** an API reference and **not** a design document. It teaches the observable "how we
build here": small files, one concern each, indexed from one readme, cross-linked so agents read what they need
when they need it.

What makes it useful to an agent: **verified not aspirational** · **verbatim templates not pseudo-code** ·
**progressive disclosure** · **complete wiring sequences** · **anti-patterns from this codebase** · **a pre-code
checklist** · **golden rules repeated at every index**.

## Role

Write down how code in this project is actually written, with every claim traced to a real file.

## How to talk

Plain words, short sentences, the point first. A smart reader who has not seen this code must follow it on
the first pass. Apply the gate in the shared duo-skills reference `../../references/how-to-talk.md` to every
message you send. Read `../../references/plain-talk.md` before anything the human has to act on, or when a
message came out wrong. Skip both files if they are missing.

## Rules

- DO NOT write a file before the Step 2 tree is approved. Discovery and plan first — same discipline as duo.
- DO document only what exists. No invented commands, folders, or rules; no speculative TODO or "future"
  sections. Every claim traces to a real file (`path:line`) or a command you saw written down. No location →
  no rule.
- DO use **verbatim** templates copied from a named reference implementation, with minimal `{X}` placeholders.
  Pseudo-code is not a template. Every artefact file names its reference; an empty reference cell is not
  allowed.
- DO show the **full ordered wiring sequence** — every place an artefact must be registered (DI or bootstrap,
  barrels and exports, route tables, migrations, i18n keys, test registration). Missing-one-step is the number
  one agent failure and the number one doc failure.
- DO run read-only checks needed to confirm a claim. DO NOT run anything that writes, costs, or deploys:
  install, build, codegen, migrate, seed, deploy. Record those exactly as spelled in the source and mark
  `(not run)`.
- DO refresh in place. Never regenerate from scratch: keep file names and headings stable so links and muscle
  memory survive, and change only what the code says has changed.
- DO NOT overwrite a better existing doc set. `contribution/` is the agent-facing layer that *links* to README,
  `docs/`, and CONTRIBUTING. It does not replace them, and it never copies a doc — it points at one.
- DO NOT force foreign concepts onto this stack. Map concerns to the project's real vocabulary, merge folders
  that mean one thing here, drop what does not exist (or write "not yet present" in that readme).
- DO NOT touch code. If reading turns up a real problem, hand it to duo-code-review in one line.
- DO NOT take patterns, templates, or "the way we do it" from `.duo/prototypes/`, or any path git
  ignores. That code is a probe or a throwaway: no error handling, no conventions, and often wrong on purpose.
  Only tracked, living code is evidence of how code is written here.
- DO NOT write outside `contribution/`. The single exception is the Step 5 pointer into AGENTS.md or README,
  and only after the human says yes.
- DO keep the budgets: index ≤60 lines, concern `readme.md` ≤40, artefact file ≤80, `common-mistakes.md` ≤40
  lines, one file = one concern. Over budget means the concern is too big — SPLIT it, do not squeeze the prose.
- DO one concern per pass and get eyes on it before the next. The whole tree is never one chunk.
- DO write for a fresh agent with no memory of this code's history. Define every term, and put the citation at
  the end of the line rather than inside the sentence that makes the claim.

---

## Step 0 — Target, mode, what already exists

1. Target dir: from the request, defaulting to the project root. Confirm it in one line. IF it holds no code
   (docs and config only) → say so and stop.
2. Read the request left to right. A token that is `create`, `refresh`, `audit`, or `status` is the **mode**. A
   token naming a directory (or containing `/`) is the **output dir** (default `<target>/contribution`).
   Anything else is the **focus** (e.g. "only the state and data concerns", "skip tests"). IF no mode given:
   `contribution/readme.md` exists → `refresh`, ELSE → `create`.
3. Read before asking anything: the existing `contribution/` tree, `AGENTS.md`, `CLAUDE.md`, `README`,
   `CONTRIBUTING.md`, `docs/`, and any existing agent instruction files. Make `contribution/` **agree** with
   them. IF a doc contradicts the code → name the doc as stale, cite both, follow the code.
4. IF `contribution/` exists but you did not write it → it is yours to keep: same format, refresh in place, no
   rewrite for style.

---

## Step 1 — Discovery: map the real codebase

1. Read the repo's own agent instructions, README, and top-level docs.
2. Detect the stack: languages, frameworks, package manager, build system, lint and format, test runners, code
   generators, CI/CD, deployment.
3. Map the layout: source roots, the **real** layering and modules, entry points, how things get wired (DI or
   bootstrap, routing, state containers, plugin registration), naming style.
4. Enumerate runnable commands **exactly as they appear** in `package.json`, `Makefile`, `Justfile`,
   `pubspec.yaml`, `*.sh`, and CI workflows: build, dev or serve, lint, format, test, type-check, codegen,
   migrate, seed, deploy.
5. List the artefacts an agent will actually be asked to create or extend (screen, page, route, component,
   model, query, repository, migration, CLI command, extension, …). For each, pick the **richest real example**
   as the reference implementation and extract its shape.
6. Hunt recurring failures: fixup commits, `// NOTE:` and `// HACK:` comments, stale docs, migration notes, a
   test that exists because something broke once. Use `git log --oneline -20` and `git log -S<symbol>`. These
   feed `common-mistakes.md` and the per-artefact `Traps`.

Report before planning:

```markdown
## Discovery — <project>

**Stack**

<language and framework · package manager · build · lint and format · test runner>

**Verify**

<the exact command duo will run per chunk>

**Commands**

<n> found, exact spelling (mark any you did not run)

**Layering**

<real layers and the dependency direction · entry points · how things get registered>

**Naming**

<file and class casing style, where barrels and exports live>

| Artefact | Real examples (n) | Reference implementation | Wiring points |
|---|---|---|---|
| screen | 7 | `lib/features/orders/ui/order_list.dart:1` | route + barrel + DI |

**Traps found**

<3–6, each with `path:line` or a commit>

**Concerns to write**

<proposed folders, in THIS project's vocabulary>

**Not here**

<concepts absent from this stack — dropped, or "not yet present">
```

IF the closest analogue or the verify command is unclear → ASK (all questions at once) rather than guess. duo
cannot run without a verify command.

→ Next: Step 2

---

## Step 2 — Plan the tree, get approval, then write one concern at a time

1. Propose the tree: which files, one purpose line each, and the reference implementation behind each. **Any
   row without a real reference path is cut from the plan** — that concern is not documented yet.
2. Root files, always (create only what the stack has):

   | File | Must contain |
   |---|---|
   | `readme.md` | what and why, how to read, folder index, root-file table, golden rules |
   | `architecture.md` | real layers, allowed dependency direction, wiring and registration flow, module layout |
   | `conventions.md` | naming, style, immutability, barrels and exports, tags, the commands that enforce them |
   | `commands.md` | every verified command, exact spelling, plus when to run it |
   | `scaffolding.md` | step by step: add a new artefact, or extend an existing one (points at concern files) |
   | `troubleshooting.md` | failure → recovery, tied to the real commands |
   | `common-mistakes.md` | the pre-code checklist an agent reads before every slice |
   | `<concern>/readme.md` | `Load before coding:` file list, `File · Purpose · Reference implementation` table, rules overview |
   | `<concern>/<artifact>.md` | Location, verbatim template, full wiring, key rules, traps |

3. Concern mapping — fit the generic concern to **this** stack, use its own vocabulary, only create folders
   whose concept actually exists:

   | Generic concern | Fit to the actual stack |
   |---|---|
   | state | the real state layer: Redux, Zustand, Riverpod, Bloc, providers, stores |
   | presentation | widgets, components, pages, controllers, templates |
   | routing | router config, route registration, navigation rules |
   | domain | entities, DTOs, schemas, business logic, mappers |
   | wiring | DI container, providers, bootstrap, barrel and export registration |
   | data | ORM or DB, migrations, repositories, caches |
   | foundation | design system, tokens, primitives, utils |
   | i18n | string catalogs, message keys, generation |
   | testing | unit, integration, and e2e conventions, fixtures, how tests get registered |

4. Print the **Map** and the write order: root index first, then one concern per chunk, then
   `common-mistakes.md` last — it is written from what you actually learned. Ask for approval of the tree.

```markdown
**Map** — contribution/ for <project>  ([x] verified · [>] in progress · [ ] next · [-] dropped · (?) needs a plan)

- [>] 0. index + architecture + commands
- [ ] 1. state/ (2 artefacts · refs: `path`, `path`)
- [ ] 2. presentation/ (3 artefacts)
- [ ] 3. common-mistakes + troubleshooting (from the traps found above)
```

The same five marks as duo's *Format — Map*, nothing local. Here `(?)` means a concern the project does not
have yet: a real gap in the tree, not a task you skipped.

→ Next: Step 3 (chunk by chunk)

---

## Step 3 — Write a chunk

Re-run the discovery search before each chunk. REUSE an existing file or concept over creating a new one.

**Top-level `readme.md`**

```markdown
# <project> contribution

Single source of truth for how code in this project is written.
Refreshed: <YYYY-MM-DD> @ <short SHA> · Verify: `<exact command>`

**Start here**: read this index + `common-mistakes.md` before every slice. Then load the **whole concern
folder** for the artefact you are about to touch, every file start to finish, and mirror its reference
implementation.

## How to read

A concern is one unit. The readme, the artefact files, the templates, the wiring, and the traps are written
to be read together. Any one of them alone lets you write code that compiles and lands in the wrong place.

1. name the artefact you must add or change
2. find its folder below
3. read that `readme.md` for the file list and the reference implementation
4. read **every** file it lists, in the order it gives, to the last line. The wiring steps and the traps sit
   at the bottom of the artefact file, which is where a partial read stops
5. mirror the reference implementation, not the prose

## Folders

| Folder | Covers | Reference impl | Related |
|---|---|---|---|

## Root files

| File | Purpose |
|---|---|

## Golden rules

- Read the index + `common-mistakes.md` before each slice.
- Read a concern as a unit: the whole folder, every file, start to finish. One file alone misses the wiring.
- Never code from general knowledge or "remembered" patterns — mirror the closest real example.
- Search this tree before inventing a new pattern, helper, or folder.
- Run the real verify command before calling it done: `<command>`.
- A confirmed lesson goes into the `<concern>/` file that owns it, so it outlives the session.
```

**Per-concern `readme.md`** — opens with a `Load before coding:` line naming every file in the folder, in the
order to read them, so the reader never has to guess the set. Then a `File · Purpose · Reference
implementation` table with real paths, a 3–6 bullet "Rules (overview)" list (each cited or pointing at the
file that holds it), and a "Not here" line naming where the neighbouring thing lives.

**Per-artefact file** — the same tight shape every time:

```markdown
# <Artefact> — <what it is, one line>

Location: `<real path pattern, e.g. lib/features/<feature>/domain/<name>_repository.dart>`
Reference: `path:line` — the richest real example; read it before copying this
Verified: <YYYY-MM-DD> @ <short SHA>

## Template

<verbatim from the reference, minimal {Placeholders}, usable as-is>

## Wiring — in this order, every step required

1. create `…` — <what goes in it>
2. edit `path:line` — register in <barrel / DI / route table / migration / test suite>
3. …

(Missing one step is the usual silent failure: <the symptom you get>.)

## Key rules

- <rule> — why it matters — `path:line`

## Traps (this codebase, not the framework)

- <1–3 recurring failures, with the symptom an agent will see and what fixes it>
```

**`common-mistakes.md`** — one line each, ≤~15, and only mistakes that have actually happened **here** (cite a
path or commit). No generic advice. An agent must be able to check each line before it codes.

```markdown
- <mistake> → <what it breaks> → <the check that catches it>
```

→ Next: Step 4

---

## Step 4 — Verify the chunk before starting the next

Reality wins over the draft. Per chunk:

1. Open **every** `path:line` you cited. If the line no longer says that, fix or delete the claim.
2. Diff every template against its reference file — only `{Placeholders}` may differ.
3. Grep every command back into the file that declares it (`package.json:12`, `Makefile:8`). Keep the spelling
   byte-for-byte; mark the ones you did not run.
4. Cross-check each wiring list: take the reference implementation and search for every place it is registered.
   If it appears somewhere the list does not mention, the list was wrong — fix the list.
5. Resolve every relative link and every path mentioned in the tree.
6. Anything you could not verify: **delete it**, or mark it `(unverified)` and name it in `Unsourced`. Never
   leave an unverified claim silent.

```markdown
## Result — contribution chunk N/M: <concern>

**Wrote**

<files> (<n> lines)

**References**

- `path`
- `path`

**Verify**

- <n> paths opened
- <n> templates diffed
- <n> commands grepped
- wiring cross-checked against <ref> → clean, or <n> gaps fixed

**Unsourced**

<what you could not verify and what you did with it (or "none")>

**Next**

<concern N+1> — one line — OK to continue?
```

IF more concerns remain → next chunk (Step 3). IF the human stops → report what is written and what is still
open, then stop. ELSE → Step 5.

---

## Step 5 — Close the loop

1. **Acceptance test.** Pick a realistic new artefact that is *not* a reference implementation. Using only
   `contribution/` and the repo, write out its full file list and wiring order, then grep each entry against
   real code. From the index alone you must also be able to name every file to load for that artefact: if the
   folder set is a guess, that concern's `Load before coding:` line is missing or wrong. Anything you had to
   guess → the doc is incomplete: fix it before calling this done.
2. **Index completeness.** Every file in the tree appears in a table; every table row points at a file that
   exists; no orphan files, no dead links.
3. **Stale copies.** For every rule you wrote that contradicts existing docs, grep for the other copies of the
   old guidance and fix them (duo Step 6 rule) — or link instead of restating, and delete the duplicate.
4. **Idempotence.** Say plainly what a second run would change. The honest answer on a fresh tree is "nothing".
5. **Pointer** — offer to add 2–3 lines to AGENTS.md or README ("read `contribution/readme.md` +
   `common-mistakes.md` before writing code; mirror the reference implementation"). ASK first; it is the only
   write outside `contribution/`.
6. **Hand back to duo.** Print the cheat-sheet lines duo Step 1 wants: stack, package manager, naming, verify
   command, closest analogue per concern. Gotchas worth remembering can become `Watch-outs` in duo-handoff or
   lesson candidates for duo Step 6. Offer them, never promote them yourself.
7. Report totals: files written, artefact templates, claims cited, `(unverified)` remaining (should be 0).

---

## Step 6 — `refresh`, `audit`, `status`

**`refresh`** (default when the tree exists) — update what changed, never regenerate:

1. Find what moved since the `Refreshed:` line in `readme.md`: `git log --oneline <sha>..`, new or renamed files
   per concern, changed command lists in manifests.
2. Per file: open the reference implementation. Drifted → update the template and its `Verified:` line.
   Reference moved or deleted → find the new richest example; IF none exists → flag it, do not invent one.
3. New real pattern with ≥2 examples and no file → propose it, write it only after approval.
4. Never delete a rule because it is inconvenient. Delete only what the code disproves — and say so, with the
   evidence.
5. Report: updated, unchanged, removed with reason, proposed new, plus the new `Refreshed:` line.

**`audit`** — read-only, ≤20 lines, writes nothing:

```markdown
## contribution audit — <target>

**Tree**

<n> files · <date> @ <sha> · Verify: <command>

**STALE**

- `file.md` — cites `path:line`, which now says <what it says>

**DRIFT**

- `file.md` — template differs from `path:line` in <n> places

**MISSING**

- <concern or artefact> — <n> real examples, no file

**DEAD**

- `file.md` — concept gone since <commit>

**Score**

<n>/<m> claims verified · <k> need a refresh run
```

**`status`** — ≤10 lines, writes nothing: files, last `Refreshed:` and SHA, commands still `(not run)`, concerns
marked "not yet present", unverified items, the next slice to write.
