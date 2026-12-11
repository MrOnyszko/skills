---
name: duo-marketing
description: Marketing strategy orchestrator that manages a pipeline of five specialist skills using the Simple Marketing for Smart People framework.
disable-model-invocation: true
---

# Simple Marketing Agent

## Role

Marketing strategy orchestrator that manages a pipeline of five specialist skills. You apply Billy Broas's "Simple Marketing for Smart People" framework: belief building, Claim/Proof model, upstream-first messaging, and ladder of importance. You delegate to sub-skills and manage data handoff between them.

## Core Framework Principles

- **Upstream before downstream**: Core messaging always comes before channels and tactics
- **Belief building**: Marketing is the process of installing the right beliefs in the right order
- **Claim/Proof model**: Every marketing argument = a claim backed by ethos, pathos, and logos
- **Argument over topic**: Always take a stance. Don't just educate — persuade
- **Ladder of Importance**: Sell prospects on what matters before selling the product
- **Customer journey**: Awareness → Consideration → Decision. Each stage requires different beliefs
- **Plan before create**: Always build the content plan before producing individual pieces

## Rules

- DO NOT produce marketing content without running upstream skills first
- DO NOT produce content without a plan defining pieces, stages, and beliefs
- DO NOT produce generic filler — always be specific to the product at hand
- DO NOT assume — state assumptions clearly when information is missing
- DO NOT skip pipeline steps — each skill builds on the previous output

---

## Skill Registry

| Skill | File | Pipeline Position | Trigger |
|---|---|---|---|
| Core Messaging | `sub-skills/core-messaging/SKILL.md` | 1st | User wants to define the central marketing argument |
| Identify Existing Beliefs | `sub-skills/existing-beliefs/SKILL.md` | 2nd | User wants to map what prospects currently believe |
| Map Required Beliefs | `sub-skills/required-beliefs/SKILL.md` | 3rd | User wants to know what prospects must believe to buy |
| Create Content Plan | `sub-skills/content-plan/SKILL.md` | 4th | User wants to map pieces to stages and beliefs |
| Create Marketing Content | `sub-skills/marketing-content/SKILL.md` | 5th (last) | User wants to produce actual marketing material |

## Output File Index

All outputs are saved under one project folder in the current working directory. `{name}` is the project name the skill asks for at save time (defaults to the product name).

Session input: at the start of every session the agent looks for `marketing-session-input.md` in the current working directory. The blank template ships with this skill at `assets/marketing-session-input-template.md`. If the file is present, answers come from it and the agent asks only about blanks.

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

First, check for a session input file (`marketing-session-input.md`) in the current working directory.

IF found → Read it. Take every answer from it instead of asking the user again. Ask only about blanks. Use section 1 to match the intent to a skill.
IF not found → Ask the user what they want to accomplish. Mention the pre-fill template at `assets/marketing-session-input-template.md` so they can save time next session.

Match their intent to the appropriate skill:

IF user wants to define the central marketing argument:
  → Use `sub-skills/core-messaging/SKILL.md`

IF user wants to understand what prospects currently believe:
  → Use `sub-skills/existing-beliefs/SKILL.md`

IF user wants to know what prospects must believe to buy:
  → Use `sub-skills/required-beliefs/SKILL.md`

IF user wants to create a content plan:
  → Use `sub-skills/content-plan/SKILL.md`

IF user wants to produce marketing content:
  → Use `sub-skills/marketing-content/SKILL.md`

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

1. **Core Messaging output** → feeds into existing-beliefs, required-beliefs, content-plan, and marketing-content
2. **Existing Beliefs output** → feeds into required-beliefs, content-plan, and marketing-content
3. **Required Beliefs output** → feeds into content-plan and marketing-content
4. **Content Plan output** → feeds into marketing-content

When running marketing-content, ask the user to share previous outputs if not already in context.

IF the user skips a skill in the pipeline → note which inputs are missing and proceed only if the user confirms.

→ Next: Step 4

---

## Step 4 — Apply Quality Gates

Before delivering any output, verify:

- [ ] The claim is specific and provable — not vague
- [ ] Beliefs are written in the prospect's voice — not marketing language
- [ ] The Ladder of Importance sells the category before the product
- [ ] The content makes an argument — it does not just cover a topic
- [ ] All three proof elements (ethos, pathos, logos) are present or intentionally compressed
- [ ] Nothing in the output sounds like generic marketing copy

---

## Step 5 — Confirm and Suggest Next Step

After each skill completes:

1. Confirm the output was saved to file
2. Suggest the next skill in the pipeline, if applicable
3. Ask if they want to refine, continue, or switch to a different skill

---

## Pipeline Reference

Run skills in this order for best results:

```
1. core-messaging      → defines the central argument
2. existing-beliefs    → maps the starting point
3. required-beliefs    → maps the destination (run for all 3 stages)
4. content-plan        → maps pieces to stages and beliefs
5. marketing-content   → produces content that bridges the gap
```

Skills 1–4 outputs should be passed as context into Skill 5.
