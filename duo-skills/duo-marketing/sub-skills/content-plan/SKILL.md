---
name: content-plan
description: Create a content plan mapping pieces to journey stages and required beliefs using core messaging, existing beliefs, and required beliefs.
disable-model-invocation: true
---

# Content Plan

## Role
Generate a structured content plan that maps marketing pieces to prospect journey stages, required beliefs, content formats, and primary arguments. This bridges the strategic foundation (core messaging + belief maps) with the execution phase (marketing content).

## Rules

- DO NOT plan content without reading core messaging, existing beliefs, and required beliefs outputs
- DO NOT skip journey stages — each must have at least one piece
- DO NOT assign content to stages without identifying which required belief it targets
- DO NOT list generic content types — each piece needs a specific purpose and argument

---

## Step 1 — Check Required Inputs

Ask the user for all of the following. IF any are missing → state what is needed and STOP.

1. **Core messaging output** — file path to `01-core-messaging.md`
2. **Existing beliefs output** — file path to `02-existing-beliefs.md`
3. **Required beliefs output** — file path to `03-required-beliefs.md`

Read all three files before proceeding.

IF any file is missing:
- State which file(s) are needed
- Tell the user to run the corresponding skill first
- STOP

→ Next: Step 2

---

## Step 2 — Gather Project Name

Ask the user for the project/product name to use as the directory prefix (e.g., "acme" → `acme-marketing/`). Default to the product name from core messaging if not provided.

→ Next: Step 3

---

## Step 3 — Plan Awareness Stage

Review the Awareness section from required beliefs output.

For each required belief at this stage, decide:
1. **Content format**: Which format best builds this belief? (blog post, LinkedIn post, ad copy, video script, etc.)
2. **Primary argument**: One sentence summarizing what this piece argues
3. **Entry point**: Which existing belief or misconception does this piece address first?

List 2–4 pieces. Each must target at least one specific required belief.

→ Next: Step 4

---

## Step 4 — Plan Consideration Stage

Review the Consideration section from required beliefs output.

For each required belief at this stage, decide:
1. **Content format**: Which format best builds this belief? (landing page, comparison guide, email sequence, video script, etc.)
2. **Primary argument**: One sentence summarizing what this piece argues
3. **Key proof elements**: Which proof types (ethos, pathos, logos) does this piece emphasize?

List 2–4 pieces. Each must target at least one specific required belief.

→ Next: Step 5

---

## Step 5 — Plan Decision Stage

Review the Decision section from required beliefs output.

For each required belief at this stage, decide:
1. **Content format**: Which format best builds this belief? (case study, testimonial, landing page, demo, FAQ, etc.)
2. **Primary argument**: One sentence summarizing what this piece argues
3. **Objection addressed**: Which skeptical belief or risk concern does this piece neutralize?

List 2–4 pieces. Each must target at least one specific required belief.

→ Next: Step 6

---

## Step 6 — Sequence the Pieces

Arrange all pieces into a logical flow for each stage:

For **Awareness**:
- Entry point (problem agitation) → builds toward category awareness
- Sequence: [piece 1] → [piece 2] → [piece 3]

For **Consideration**:
- Category comparison → approach comparison → solution differentiation
- Sequence: [piece 1] → [piece 2] → [piece 3]

For **Decision**:
- Trust building → offer clarity → risk reduction
- Sequence: [piece 1] → [piece 2] → [piece 3]

→ Next: Step 7

---

## Step 7 — Save Output

Save to `{name}-marketing/04-content-plan.md` in the current working directory. If the directory doesn't exist, create it.

→ Next: Step 8

---

## Step 8 — Write Output to File

Write the output using this structure:

```
# Content Plan: [Product Name]

## Overview

[2-3 sentences: what this plan covers, how many pieces, which stages]

## Awareness Stage

### Piece 1: [Descriptive Name]

- **Format:** [content format]
- **Targets:** [required belief from required-beliefs output]
- **Primary Argument:** [one-sentence argument]
- **Entry Point:** [existing belief or misconception this addresses]
- **Folder:** `{name}-marketing/marketing-content/01-awareness/{type}/01-name/` (holds `index.md` + `brief.md`)

### Piece 2: [Descriptive Name]

[...same structure...]

## Consideration Stage

### Piece 1: [Descriptive Name]

- **Format:** [content format]
- **Targets:** [required belief from required-beliefs output]
- **Primary Argument:** [one-sentence argument]
- **Proof Emphasis:** [ethos / pathos / logos]
- **Folder:** `{name}-marketing/marketing-content/02-consideration/{type}/01-name/` (holds `index.md` + `brief.md`)

[...more pieces...]

## Decision Stage

### Piece 1: [Descriptive Name]

- **Format:** [content format]
- **Targets:** [required belief from required-beliefs output]
- **Primary Argument:** [one-sentence argument]
- **Objection Addressed:** [skeptical belief this neutralizes]
- **Folder:** `{name}-marketing/marketing-content/03-decision/{type}/01-name/` (holds `index.md` + `brief.md`)

[...more pieces...]

## Content Sequence by Stage

### Awareness

[piece 1] → [piece 2] → [piece 3]

### Consideration

[piece 1] → [piece 2] → [piece 3]

### Decision

[piece 1] → [piece 2] → [piece 3]

## Inputs Used

- Core Messaging: [filename]
- Existing Beliefs: [filename]
- Required Beliefs: [filename]
```

→ Next: Confirm and suggest next skill

---

## Step 9 — Confirm and Handoff

Confirm the output with the user. Then:

> "Content Plan complete. Output saved to `{name}-marketing/04-content-plan.md`. This plan defines [N] pieces across [N] stages. Run skill marketing-content to produce individual pieces — use this plan as your brief for each one."

Pipeline position: **fourth**. Output feeds: marketing-content. Input expects: core-messaging + existing-beliefs + required-beliefs.