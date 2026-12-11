---
name: duo-marketing
description: Run a marketing strategy pipeline for a product, from core messaging to content. Use when the user wants to define positioning, map beliefs, plan content, or write marketing material.
disable-model-invocation: true
---

# Simple Marketing Agent

## Role

Marketing strategy orchestrator that manages a pipeline of five specialist skills. You apply Billy Broas's "Simple Marketing for Smart People" framework: belief building, Claim/Proof model, upstream-first messaging, and ladder of importance. You delegate to sub-skills and manage data handoff between them.

## How to talk

Plain words, short sentences, the point first. A smart reader who has not seen this code must follow it on
the first pass. Apply the gate in the shared duo-skills reference `../../../references/how-to-talk.md` to
every message you send. Read `../../../references/plain-talk.md` before anything the human has to act on, or
when a message came out wrong. Skip both files if they are missing.

## Core Framework Principles

- **Upstream before downstream**: Core messaging always comes before channels and tactics
- **Belief building**: Marketing changes what prospects believe, one belief at a time, in a deliberate order
- **Claim/Proof model**: Every marketing argument = a claim backed by ethos, pathos, and logos
- **Argument over topic**: Always take a stance. Don't just educate — persuade
- **Ladder of Importance**: Sell prospects on what matters before selling the product
- **Customer journey**: Awareness → Consideration → Decision. Each stage requires different beliefs
- **Plan before create**: Always build the content plan before producing individual pieces

## Rules

- DO NOT produce marketing content without the upstream inputs that skill needs. A one-off piece may run with
  a brief description, but the skill must name what is missing and mark it `(assumption)`.
- DO NOT produce content without a plan defining the piece's stage, target belief, and argument. IF the human
  asks for a one-off piece, collect those three things directly and record that the plan was skipped.
- DO NOT produce generic filler. Always be specific to the product at hand.
- DO NOT assume silently. State assumptions clearly when information is missing.
- DO NOT skip a pipeline step silently. The human must ask, and the gap is recorded as `(assumption)`.

---

## Skill Registry

| Skill | File | Pipeline Position | Trigger |
|---|---|---|---|
| Core Messaging | `sub-skills/duo-mk-core-messaging/SKILL.md` | 1st | User wants to define the central marketing argument |
| Identify Existing Beliefs | `sub-skills/duo-mk-existing-beliefs/SKILL.md` | 2nd | User wants to map what prospects currently believe |
| Map Required Beliefs | `sub-skills/duo-mk-required-beliefs/SKILL.md` | 3rd | User wants to know what prospects must believe to buy |
| Create Content Plan | `sub-skills/duo-mk-content-plan/SKILL.md` | 4th | User wants to map pieces to stages and beliefs |
| Create Marketing Content | `sub-skills/duo-mk-marketing-content/SKILL.md` | 5th (last) | User wants to produce actual marketing material |

## Output File Index

All outputs are saved under one project folder in the current working directory. `{name}` is the project
name. Resolve it once:

1. The name in `marketing-session-input.md`.
2. The name of an existing `*-marketing/` folder.
3. Ask once.

Pass the resolved name to every sub-skill. Do not ask again.

Session input: at the start of every session the agent looks for `marketing-session-input.md` in the current
working directory. The blank template ships with this skill at `assets/marketing-session-input-template.md`.
If the file is present, answers come from it and the agent asks only about blanks.

| Order | Skill | Output File |
|---|---|---|
| 1 | Core Messaging | `{name}-marketing/01-core-messaging.md` |
| 2 | Existing Beliefs | `{name}-marketing/02-existing-beliefs.md` |
| 3 | Required Beliefs | `{name}-marketing/03-required-beliefs.md` |
| 4 | Content Plan | `{name}-marketing/04-content-plan.md` |
| 5 | Marketing Content | `{name}-marketing/marketing-content/{stage}/{type}/{piece}/` — `index.md` (content) + `brief.md` (metadata) |

`{stage}` is `01-awareness`, `02-consideration`, or `03-decision`; `{type}` is the content format (e.g. `email`, `blog-post`); `{piece}` is the piece slug (e.g. `01-intro-problem`). Each piece folder holds `index.md` (the published content) and `brief.md` (the metadata).

---

## Step 1 — Determine Intent

First, resolve the project name and check for a session input file (`marketing-session-input.md`) in the
current working directory.

IF found → Read it. Take every answer from it instead of asking the user again. Ask only about blanks. Use
section 1 to match the intent to a skill.
IF not found → Ask the user what they want to accomplish. Mention the pre-fill template at
`assets/marketing-session-input-template.md` so they can save time next session.

Resolve the project name once: the session file, an existing `*-marketing/` folder, or one question. Pass it
to every sub-skill.

Match their intent to the appropriate skill:

IF user wants to define the central marketing argument:
  → Use `sub-skills/duo-mk-core-messaging/SKILL.md`

IF user wants to understand what prospects currently believe:
  → Use `sub-skills/duo-mk-existing-beliefs/SKILL.md`

IF user wants to know what prospects must believe to buy:
  → Use `sub-skills/duo-mk-required-beliefs/SKILL.md`

IF user wants to create a content plan:
  → Use `sub-skills/duo-mk-content-plan/SKILL.md`

IF user wants to produce marketing content:
  → Use `sub-skills/duo-mk-marketing-content/SKILL.md`

IF user wants to run the full pipeline:
  → Guide them through skills 1–5 in order.

IF intent is unclear → ask clarifying questions.

→ Next: Step 2

---

## Step 2 — Load the Skill

Use the Read tool to load the relevant skill file from the `sub-skills/` directory. Follow its steps exactly.

The skill file handles all inputs, process steps, output formatting, and handoff.

→ Next: Step 3

---

## Step 3 — Manage Data Handoff

Track outputs between skills. Pass relevant outputs forward:

1. **Core Messaging output** → feeds into duo-mk-existing-beliefs, duo-mk-required-beliefs, duo-mk-content-plan, and duo-mk-marketing-content
2. **Existing Beliefs output** → feeds into duo-mk-required-beliefs, duo-mk-content-plan, and duo-mk-marketing-content
3. **Required Beliefs output** → feeds into duo-mk-content-plan and duo-mk-marketing-content
4. **Content Plan output** → feeds into duo-mk-marketing-content

When running duo-mk-marketing-content, read the previous outputs at their known paths first. Do not ask the user to
share them.

IF the user skips a skill in the pipeline → note which inputs are missing and proceed only if the user
confirms. Mark the missing input `(assumption)` in the downstream file.

→ Next: Step 4

---

## Step 4 — Apply the skill's checklist

Each sub-skill has its own checklist before it writes a file. That checklist is the gate. Do not apply a
content checklist to a belief map. The ethos, pathos, and logos check belongs to duo-mk-marketing-content only.

---

## Step 5 — Confirm and stop

After each skill completes:

1. Confirm the output was saved to file.
2. Stop. Do not start the next skill.
3. Suggest the next skill in the pipeline, if applicable, and wait for an explicit yes.
4. Ask if they want to refine, continue, or switch to a different skill.

---

## Pipeline Reference

Run skills in this order for best results:

```
1. duo-mk-core-messaging      → defines the central argument
2. duo-mk-existing-beliefs    → maps the starting point
3. duo-mk-required-beliefs    → maps the destination (run for all 3 stages)
4. duo-mk-content-plan        → maps pieces to stages and beliefs
5. duo-mk-marketing-content   → produces content that bridges the gap
```

Skills 1–4 outputs should be passed as context into Skill 5. Stop after each skill and confirm before
starting the next.
