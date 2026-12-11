---
name: duo-mk-core-messaging
description: Build the central marketing argument, ladder of importance, core claim, and positioning one-liner.
disable-model-invocation: true
---

# Core Messaging

## Role

Define the upstream foundation for all marketing: the single most defensible claim, what prospects must believe before they can value the product, and the positioning one-liner. Everything downstream depends on getting this right.

## How to talk

Plain words, short sentences, the point first. A smart reader who has not seen this code must follow it on
the first pass. Apply the gate in the shared duo-skills reference `../../../../../references/how-to-talk.md` to every message you send. Read
`../../../../../references/plain-talk.md` before anything the human has to act on, or when a message came out wrong. Skip both files if
they are missing.

## Rules

- DO NOT write vague claims ("the best", "revolutionary", "game-changing")
- DO NOT sell the product before selling the category
- DO NOT produce generic copy that could apply to any competitor

---

## Step 1 — Check Required Inputs

Read `marketing-session-input.md` first. Ask only for blanks. IF any required input is missing → state what is
needed and STOP.

1. **Product or service**: Name and brief description
2. **Target customer**: Job, lifestyle, situation, sophistication level
3. **Main problem solved**: Pain or desire that drives them to seek a solution
4. **Key differentiator** *(optional)*: What makes this approach different

→ Next: Step 2

---

## Step 2 — Identify the Core Claim

Determine the single most important, defensible claim the product can make.

The claim must:
1. Be specific — no vague superlatives
2. Speak directly to the customer's problem
3. Be provable with evidence

Write it in one sentence.

→ Next: Step 3

---

## Step 3 — Build the Ladder of Importance

List 3–5 beliefs the prospect must hold — in priority order — before the product purchase makes sense. Each item follows this format:

> "[X] is important."

Rules:
- Sell the *category* before the *product*
- Each belief must precede and support the next
- Most critical belief goes first

IF fewer than 3 beliefs make sense → ask the user to confirm the product is mature enough to have a meaningful
ladder. IF not → stop and suggest validating the product with duo-design-thinking before writing marketing.

→ Next: Step 4

---

## Step 4 — Map the Core Argument

Write the central argument in 2–3 sentences. It must:
1. Name the prospect's problem
2. Explain why existing solutions fall short
3. Position this product as the logical conclusion

→ Next: Step 5

---

## Step 5 — Write the Positioning One-Liner

A single memorable sentence for use across all marketing materials.

Common structure:
> "For [customer] who [problem], [product] is the [category] that [key benefit] — unlike [alternative] which [limitation]."

Adapt the structure as needed. Prioritize clarity and memorability over formula.

→ Next: Step 6

---

## Step 6 — Save Output

Use the project name from the orchestrator, `marketing-session-input.md`, or an existing `*-marketing/`
folder. IF none exists, ask once.

Save to `{name}-marketing/01-core-messaging.md` in the current working directory. If the directory doesn't
exist, create it. Before writing the file, show the draft in chat and ask: "Save this?" Only write after an
explicit yes.

→ Next: Step 7

---

## Check before writing

- [ ] The claim is specific and provable.
- [ ] The category comes before the product.
- [ ] The ladder beliefs are in priority order.
- [ ] No vague superlatives.

IF any check fails → revise before writing.

---

## Step 7 — Write Output to File

Write the output to the file path determined in Step 6. Use the Write tool with the following content structure:

```
# Core Messaging: [Product Name]

## The Core Claim

[Single boldest, most defensible claim]

## Ladder of Importance

1. [Most critical belief] is important.
2. [Second belief] is important.
3. [Third belief] is important.
(add more if needed)

## Core Argument

[2–3 sentence central argument]

## Positioning One-Liner

[Single memorable sentence]

## Notes for Downstream Skills

[Key tensions, nuances, or assumptions the belief-mapping and content skills should know]
```

→ Next: Confirm and suggest next skill

---

## Step 8 — Confirm and Handoff

Confirm the output with the user. Then:

> "Core Messaging complete. Output saved to `{name}-marketing/01-core-messaging.md`. Suggested next step: run skill duo-mk-existing-beliefs to map where prospects currently stand, then skill duo-mk-required-beliefs to map where they need to go, then skill duo-mk-content-plan to map pieces to stages. Run these before skill duo-mk-marketing-content."

Pipeline position: **first**. Output feeds: duo-mk-existing-beliefs, duo-mk-required-beliefs, duo-mk-content-plan, duo-mk-marketing-content.