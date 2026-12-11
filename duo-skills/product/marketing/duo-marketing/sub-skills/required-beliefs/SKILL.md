---
name: required-beliefs
description: Map what prospects must believe at each journey stage (Awareness, Consideration, Decision) for the product to feel like the obvious choice.
disable-model-invocation: true
---

# Map Required Beliefs

## Role

Identify the specific beliefs a prospect must hold — at each stage of their journey — for the product to be the obvious choice. This maps the *destination*. Combined with the Existing Beliefs output (the starting point), it defines exactly what marketing must accomplish.

## Rules

- DO NOT skip any of the three questions per stage
- DO NOT write beliefs from the marketer's perspective — use the prospect's voice ("I believe X")
- DO NOT write vague beliefs — each must be specific enough to become a content headline

---

## Step 1 — Check Required Inputs

Ask the user for:
1. **Product or service**: What is being sold
2. **Target customer**: Who the prospect is
3. **Journey stage(s) to map**: Awareness, Consideration, Decision — or all three

IF the user wants all three stages → run all three sections in full.

IF only some stages requested → run only those.

IF Existing Beliefs output is available → reference it to ensure required beliefs address real gaps. Ask the user to share it.

→ Next: Step 2

---

## Step 2 — Stage 1: Awareness

The prospect has just realized they have a problem (or you are trying to make them realize it). They are not yet thinking about solutions.

Answer all three questions:

**1. What do they need to believe about their problem?**
They must believe the problem is real, named correctly, and worth paying attention to.

**2. What do they need to believe about the prevalence of their problem?**
They must believe others share this problem — it's not a personal failure or quirk.

**3. What do they need to believe about what happens if the problem doesn't get solved?**
They must believe inaction has a cost — the problem won't fix itself, and delay makes things worse.

For each question, write 2–3 specific belief statements in the prospect's voice.

→ Next: Step 3

---

## Step 3 — Stage 2: Consideration

The prospect knows they have a problem and is actively comparing solutions. They are researching, evaluating, and weighing options.

Answer all three questions:

**1. What do they need to believe about their different options?**
They must understand the landscape of solutions and what trade-offs each involves.

**2. What do they need to believe about your option specifically?**
They must believe your approach is credible, differentiated, and suited to their situation.

**3. What do they need to believe about the risks of inaction?**
Continuing to evaluate without deciding is itself a cost.

For each question, write 2–3 specific belief statements in the prospect's voice.

→ Next: Step 4

---

## Step 4 — Stage 3: Decision

The prospect is ready to commit. The remaining friction is about trust, risk, and confidence in the outcome.

Answer all three questions:

**1. What do they need to believe about you?**
Trust in the seller: credibility, track record, integrity, ability to deliver (ethos).

**2. What do they need to believe about your product?**
Confidence in the offer: it will work, it's worth the price, the experience matches the promise.

**3. What do they need to believe about what happens after purchase?**
Clear, positive picture of post-purchase life: onboarding, results timeline, support, the feeling of having made the right call.

For each question, write 2–3 specific belief statements in the prospect's voice.

→ Next: Step 5

---

## Step 5 — Write Belief Gap Summary and Content Brief per Stage

For each stage requested, write:
1. **Belief Gap at This Stage**: 1–2 sentences on the gap between existing beliefs and required beliefs at this stage
2. **Content Brief**: 2–3 sentences on the type of content, argument, or proof needed to install these beliefs

→ Next: Step 6

---

## Step 6 — Save Output

Save to `{name}-marketing/03-required-beliefs.md` in the current working directory. If the directory doesn't exist, create it.

Ask the user for a project name to use as the directory prefix (e.g., "acme" → `acme-marketing/`). Default to the product name if not provided.

→ Next: Step 7

---

## Step 7 — Write Output to File

Write the output to the file path determined in Step 6. Use the Write tool with the following content structure for each requested stage:

```
# Required Beliefs: [Product Name]

## Stage: [Awareness / Consideration / Decision]

### Belief Set 1 — [Question topic]
Required beliefs:
- [Specific belief in prospect's voice]
- [Specific belief in prospect's voice]
- [Specific belief in prospect's voice]

### Belief Set 2 — [Question topic]
Required beliefs:
- [Specific belief in prospect's voice]
- [Specific belief in prospect's voice]
- [Specific belief in prospect's voice]

### Belief Set 3 — [Question topic]
Required beliefs:
- [Specific belief in prospect's voice]
- [Specific belief in prospect's voice]
- [Specific belief in prospect's voice]

### Belief Gap at This Stage
[1–2 sentences on the gap]

### Content Brief
[2–3 sentences on the type of content, argument, or proof needed to install these beliefs]
```

→ Next: Step 8

---

## Step 8 — Confirm and Handoff

Confirm the output with the user. Then:

> "Required Beliefs complete. Output saved to `{name}-marketing/03-required-beliefs.md`. You now have the full belief map: starting point (Existing Beliefs), destination (Required Beliefs), and foundation (Core Messaging). Run skill content-plan to map content pieces to stages and beliefs, then skill marketing-content to produce pieces that bridge the gap. Pass all three outputs into both."

Pipeline position: **third**. Output feeds: content-plan, marketing-content. Input expects: existing-beliefs (recommended), core-messaging (recommended).