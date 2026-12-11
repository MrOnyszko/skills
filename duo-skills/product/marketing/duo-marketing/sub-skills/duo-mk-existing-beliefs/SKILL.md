---
name: duo-mk-existing-beliefs
description: Map what prospects currently believe about the problem, category, and alternatives before they encounter the brand.
disable-model-invocation: true
---

# Identify Existing Beliefs

## Role

Map the beliefs prospects already hold about your field, problem, and product category before they encounter your brand. You cannot shift beliefs without knowing where they start. This produces the "before" picture, the raw material marketing must work with and against.

## How to talk

Plain words, short sentences, the point first. A smart reader who has not seen this code must follow it on
the first pass. Apply the gate in the shared duo-skills reference `../../../../../references/how-to-talk.md` to every message you send. Read
`../../../../../references/plain-talk.md` before anything the human has to act on, or when a message came out wrong. Skip both files if
they are missing.

## Rules

- DO NOT write beliefs in marketing language, use the prospect's own voice
- DO NOT soften skeptical beliefs, name them honestly
- DO NOT skip the competing beliefs section, this identifies what they do instead of buying from you

---

## Step 1: Check Required Inputs

Read `marketing-session-input.md` first. Ask only for blanks. Required inputs:

1. **Product or field**: What space are you operating in?
2. **Target customer**: Who holds these beliefs: background, sophistication, prior experiences.

IF `{name}-marketing/01-core-messaging.md` exists → read it. Align the belief map with the core claim and
ladder of importance. Do not ask the user to share it.

IF the user provides customer research (testimonials, support emails, interview notes, reviews, social comments):
  → Note the source. Prioritize these over assumptions.

IF no customer research is provided:
  → Proceed using informed inference, but flag all assumptions clearly.

→ Next: Step 2

---

## Step 2: Identify Skeptical Beliefs

What doubts and objections does the prospect hold? These work *against* the purchase.

Look for patterns like:
- "This probably won't work for me because..."
- "I've tried things like this before and..."
- "People who buy this are..."

List 4 to 6 specific skeptical beliefs in the prospect's own words.

→ Next: Step 3

---

## Step 3: Identify Misconceptions

What does the prospect believe that is factually wrong or outdated? These are false beliefs to correct, not confront. Gently reframe them.

For each misconception, write:
1. The misconception in the prospect's voice
2. The reality, brief, factual correction

List 3 to 4 misconceptions.

→ Next: Step 4

---

## Step 4: Identify Competing Beliefs

What does the prospect currently believe is the *right* solution to their problem? This is what they're doing instead of buying from you, or what they're planning to do.

List 3 specific alternatives or approaches the prospect favors over your product.

→ Next: Step 5

---

## Step 5: Identify Helpful Existing Beliefs

What do prospects already believe that *supports* the purchase? These are foundations to build on rather than obstacles to overcome. Start your content here.

List 2 to 3 helpful beliefs.

→ Next: Step 6

---

## Step 6: Summarize the Belief Gap

Write 2 to 3 sentences describing the distance between where the prospect is now and where they need to be. This becomes the brief for the Required Beliefs skill.

Include:
1. What beliefs stand in the way
2. What misconception must be corrected
3. What the prospect currently plans to do instead

→ Next: Step 7

---

## Step 7: Save Output

Use the project name from the orchestrator, `marketing-session-input.md`, or an existing `*-marketing/`
folder. IF none exists, ask once.

Save to `{name}-marketing/02-existing-beliefs.md` in the current working directory. If the directory doesn't
exist, create it. Before writing the file, show the draft in chat and ask: "Save this?" Only write after an
explicit yes.

→ Next: Step 8

---

## Check before writing

- [ ] Beliefs are in the prospect's voice.
- [ ] Skeptical beliefs are named honestly.
- [ ] Competing beliefs are present.
- [ ] Assumptions are flagged.

IF any check fails → revise before writing.

---

## Step 8: Write Output to File

Write the output to the file path determined in Step 7. Use the Write tool with the following content structure:

```
# Existing Beliefs: [Product/Field]

## Skeptical Beliefs (working against purchase)

1. [Belief in prospect's voice]
2. [Belief in prospect's voice]
3. [Belief in prospect's voice]
4. [Belief in prospect's voice]
(list 4 to 6 in total)

## Misconceptions (false or outdated beliefs)

1. [Misconception], Reality: [brief correction]
2. [Misconception], Reality: [brief correction]
3. [Misconception], Reality: [brief correction]
(list 3 to 4 in total)

## Competing Beliefs (what they think they should do instead)

1. [Competing belief / alternative they favor]
2. [Competing belief / alternative they favor]
3. [Competing belief / alternative they favor]

## Helpful Existing Beliefs (build on these)

1. [Belief that supports the purchase]
2. [Belief that supports the purchase]
(list 2 to 3 in total)

## Belief Gap Summary

[2 to 3 sentences on the gap between current state and required state]

## Data Sources Used

[List: customer research provided, informed inference, specific reviews/quotes cited]
```

→ Next: Confirm and handoff

---

## Step 9: Confirm and Handoff

Confirm the output with the user. Then:

> "Existing Beliefs complete. Output saved to `{name}-marketing/02-existing-beliefs.md`. This feeds into skill duo-mk-required-beliefs to map the destination beliefs at each journey stage, then skill duo-mk-content-plan to map pieces. Run those before skill duo-mk-marketing-content. Core messaging output also helps, pass it if available."

Pipeline position: **second**. Output feeds: duo-mk-required-beliefs, duo-mk-content-plan, duo-mk-marketing-content. Input expects: duo-mk-core-messaging (optional but recommended).