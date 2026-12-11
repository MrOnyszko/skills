---
name: duo-mk-required-beliefs
description: Map what prospects must believe at each journey stage (Awareness, Consideration, Decision) for the product to feel like the obvious choice.
disable-model-invocation: true
---

# Map Required Beliefs

## Role

Identify the specific beliefs a prospect must hold, at each stage of their journey, for the product to be the obvious choice. This maps the *destination*. Combined with the Existing Beliefs output (the starting point), it defines exactly what marketing must accomplish.

## How to talk

Plain words, short sentences, the point first. A smart reader who has not seen this code must follow it on
the first pass. Apply the gate in the shared duo-skills reference `../../../../../references/how-to-talk.md` to every message you send. Read
`../../../../../references/plain-talk.md` before anything the human has to act on, or when a message came out wrong. Skip both files if
they are missing.

## Rules

- DO NOT skip any of the three questions per stage
- DO NOT write beliefs from the marketer's perspective, use the prospect's voice ("I believe X")
- DO NOT write vague beliefs, each must be specific enough to become a content headline

---

## Step 1: Check Required Inputs

Read `marketing-session-input.md` first. Ask only for blanks. Required inputs:

1. **Product or service**: What is being sold.
2. **Target customer**: Who the prospect is.
3. **Journey stages to map**: Awareness, Consideration, Decision, or all three.

IF the user wants all three stages → run all three sections in full.

IF only some stages are requested → say which stage will have no beliefs, and that duo-mk-content-plan needs every
stage covered. Ask the human to confirm the gap or run all three.

IF `{name}-marketing/02-existing-beliefs.md` exists → read it. Do not ask the user to share it.

→ Next: Step 2

---

## Step 2: Stage 1, Awareness

The questions below are our own framing, not a reproduction of the book.

The prospect has just realized they have a problem (or you are trying to make them realize it). They are not
yet thinking about solutions.

Answer all three questions:

**1. What does the prospect need to accept about the problem itself?**
The problem is real, named correctly, and worth attention.

**2. What does the prospect need to accept about how common the problem is?**
Other people have it too. It is not a personal failure or a quirk.

**3. What does the prospect need to accept about the cost of leaving it alone?**
Doing nothing has a cost. The problem will not fix itself, and delay makes it worse.

For each question, write 2 to 3 specific belief statements in the prospect's voice.

→ Next: Step 3

---

## Step 3: Stage 2, Consideration

The prospect knows they have a problem and is actively comparing solutions. They are researching, evaluating, and weighing options.

Answer all three questions:

**1. What does the prospect need to accept about the choices available?**
They need a clear map of the options and the trade-offs each one carries.

**2. What does the prospect need to accept about this approach?**
This approach is credible, different, and suited to their situation.

**3. What does the prospect need to accept about the cost of waiting?**
Keeping the decision open is itself a cost.

For each question, write 2 to 3 specific belief statements in the prospect's voice.

→ Next: Step 4

---

## Step 4: Stage 3, Decision

The prospect is ready to commit. The remaining friction is about trust, risk, and confidence in the outcome.

Answer all three questions:

**1. What does the prospect need to accept about the seller?**
Credibility, track record, integrity, and the ability to deliver.

**2. What does the prospect need to accept about the offer?**
It will work, it is worth the price, and the experience will match the promise.

**3. What does the prospect need to accept about life after purchase?**
A clear picture of onboarding, the results timeline, support, and the feeling of making the right call.

For each question, write 2 to 3 specific belief statements in the prospect's voice.

→ Next: Step 5

---

## Step 5: Write Belief Gap Summary and Content Brief per Stage

For each stage requested, write:
1. **Belief Gap at This Stage**: 1 to 2 sentences on the gap between existing beliefs and required beliefs at this stage
2. **Content Brief**: 2 to 3 sentences on the type of content, argument, or proof needed to install these beliefs

→ Next: Step 6

---

## Step 6: Save Output

Use the project name from the orchestrator, `marketing-session-input.md`, or an existing `*-marketing/`
folder. IF none exists, ask once.

Save to `{name}-marketing/03-required-beliefs.md` in the current working directory. If the directory doesn't
exist, create it. Before writing the file, show the draft in chat and ask: "Save this?" Only write after an
explicit yes.

→ Next: Step 7

---

## Check before writing

- [ ] All three questions per stage are answered.
- [ ] Beliefs are in the prospect's voice.
- [ ] Each belief is specific enough for a headline.
- [ ] Missing stages are named as gaps.

IF any check fails → revise before writing.

---

## Step 7: Write Output to File

Write the output to the file path determined in Step 6. Use the Write tool with the following content structure for each requested stage:

```
# Required Beliefs: [Product Name]

## Stage: [Awareness / Consideration / Decision]

### Belief Set 1: [Question topic]
Required beliefs:
- [Specific belief in prospect's voice]
- [Specific belief in prospect's voice]
- [Specific belief in prospect's voice]

### Belief Set 2: [Question topic]
Required beliefs:
- [Specific belief in prospect's voice]
- [Specific belief in prospect's voice]
- [Specific belief in prospect's voice]

### Belief Set 3: [Question topic]
Required beliefs:
- [Specific belief in prospect's voice]
- [Specific belief in prospect's voice]
- [Specific belief in prospect's voice]

### Belief Gap at This Stage
[1 to 2 sentences on the gap]

### Content Brief
[2 to 3 sentences on the type of content, argument, or proof needed to install these beliefs]
```

→ Next: Step 8

---

## Step 8: Confirm and Handoff

Confirm the output with the user. Then:

> "Required Beliefs complete. Output saved to `{name}-marketing/03-required-beliefs.md`. You now have the full belief map: starting point (Existing Beliefs), destination (Required Beliefs), and foundation (Core Messaging). Run skill duo-mk-content-plan to map content pieces to stages and beliefs, then skill duo-mk-marketing-content to produce pieces that bridge the gap. Pass all three outputs into both."

Pipeline position: **third**. Output feeds: duo-mk-content-plan, duo-mk-marketing-content. Input expects: duo-mk-existing-beliefs (recommended), duo-mk-core-messaging (recommended).