---
name: duo-mk-marketing-content
description: Produce marketing content using the Claim/Proof model, matched to prospect journey stage.
disable-model-invocation: true
---

# Create Marketing Content

## Role

Produce marketing content that builds specific beliefs in a specific prospect at a specific journey stage — using the Claim/Proof model. This skill is downstream. It should only be run after core messaging, the belief maps, and the content plan are defined.

## How to talk

Plain words, short sentences, the point first. A smart reader who has not seen this code must follow it on
the first pass. Apply the gate in the shared duo-skills reference `../../../../../references/how-to-talk.md` to every message you send. Read
`../../../../../references/plain-talk.md` before anything the human has to act on, or when a message came out wrong. Skip both files if
they are missing.

## Rules

- DO NOT write content without stating the one-sentence argument first
- DO NOT cover a topic — make an argument
- DO NOT pitch the product in awareness-stage content — lead with the problem
- DO NOT invent proof. No testimonial, case study, statistic, credential, customer name, or outcome the user
  did not supply. When the argument needs proof you do not have, write `[PLACEHOLDER: <what is needed>]` and
  list it under `## Placeholders` in `brief.md`.

---

## Step 1 — Check Required Inputs

Read `marketing-session-input.md` and the earlier outputs at their known paths first. Ask only for blanks.

1. **Core message**: from `{name}-marketing/01-core-messaging.md`, or a brief description only when the human
   explicitly asks for a one-off piece. Mark a brief description `(assumption)`.
2. **Target belief(s)**: from `{name}-marketing/03-required-beliefs.md`, or the piece's target belief.
3. **Prospect journey stage**: Awareness, Consideration, or Decision.
4. **Content format**: one of the supported formats below.
5. **Tone**: voice and register, applied on top of the house style in
   `../../references/content-tone-and-style.md`.

IF `{name}-marketing/02-existing-beliefs.md` exists → read it to address specific objections or
misconceptions. Do not ask the user to share it.

IF `{name}-marketing/04-content-plan.md` exists → read it and select the piece to produce from the plan. Do
not ask the user to share it.

Use the words to avoid and compliance constraints from `marketing-session-input.md` if present.

### Supported Formats

**Long-form:**
- Email sequence (3–5 emails)
- Blog post / article
- Landing page copy
- Video script

**Short-form:**
- LinkedIn post (~250 words)
- Social media caption
- Ad copy (search/display/social)

**Proof / decision:**
- Case study
- Testimonial
- Comparison guide
- FAQ page
- Demo script

**Outreach / pitch:**
- Cold email
- Podcast pitch
- Partnership pitch

→ Next: Step 2

---

## Step 2 — State the Argument

Before writing any content, write the one-sentence argument:

> "This content argues that [specific claim], which means [implication for the prospect]."

IF you cannot complete this sentence → the content has no argument. Ask the human to sharpen the claim, or
sharpen it yourself and show it for approval. STOP until the sentence is clear.

→ Next: Step 3

---

## Step 3 — Choose Proof Elements

Decide which proof elements to use based on the Claim/Proof model:

- **Ethos** (credibility): credentials, case study reference, association with trusted names, transparency
- **Pathos** (emotional appeal): story, vivid scenario, identity language, emotional consequence
- **Logos** (logical reasoning): statistic, before/after, logical sequence, comparison, demonstration

All three should appear in substantial content. Short formats may compress them, but the claim must always be present.

Use only proof the user supplied or that is verifiable in the inputs. IF a proof element is missing → write
`[PLACEHOLDER: <what is needed>]` in the content and list it under `## Placeholders` in `brief.md`. Never
invent a testimonial, case study, statistic, credential, or customer name.

→ Next: Step 4

---

## Step 4 — Match to Journey Stage

Adjust tone and focus by stage:

- **Awareness**: Lead with the problem. Make the prospect feel seen and named. Do not pitch the solution yet.
- **Consideration**: Compare approaches. Make the case for your method without dismissing the prospect's intelligence. Address hidden costs of alternatives.
- **Decision**: Reduce risk. Address objections directly. Make the post-purchase picture vivid. Include social proof.

→ Next: Step 5

---

## Step 5 — Write the Content

Read `../../references/content-tone-and-style.md` (in the duo-marketing bundle's `references/` directory) and apply it: casual conversational voice, simple everyday language, no em-dashes or en-dashes inside sentences, jargon explained on first use, scannable structure with headings, short paragraphs, and bullets.

IF the session file has words to avoid or compliance constraints → apply them. Do not use the listed words,
claims, or competitor names. Respect the compliance notes.

Produce the complete content piece, properly formatted for the medium.

IF writing a landing page: Headline → Problem agitation → Solution → Proof → Offer → CTA

IF writing an email: Subject line → Hook → Argument → Proof → CTA

IF writing an ad: Headline → Claim → One proof element → CTA

IF writing a LinkedIn post: Hook → Argument → Proof → CTA or question

→ Next: Step 6

---

## Step 6 — Annotate Proof Elements

After writing, identify where ethos, pathos, and logos appear in the piece. Record the annotation for `brief.md` in Step 8 — it documents the structure for the user and stays out of the published content.

→ Next: Step 7

---

## Step 7 — Save Output

Use the project name from the orchestrator, `marketing-session-input.md`, or an existing `*-marketing/`
folder. IF none exists, ask once.

Save to `{name}-marketing/marketing-content/{stage}/{type}/{piece}/` in the current working directory. Each
piece gets its own folder with two files. If the directory doesn't exist, create it. Before writing the files,
show the draft in chat and ask: "Save this?" Only write after an explicit yes.

Structure:
- `{stage}`: `01-awareness`, `02-consideration`, or `03-decision`
- `{type}`: the content format slug from the table below
- `{piece}`: `{number}-{slug-name}`, a descriptive folder name for the piece (e.g., `01-intro-problem`)
- `index.md`: the content piece itself, clean and ready to publish
- `brief.md`: the metadata for the piece (format, stage, status, argument, beliefs, proof annotations)

Format to `{type}` slug:

| Format | `{type}` |
|---|---|
| Email sequence | `email` |
| Blog post / article | `blog-post` |
| Landing page copy | `landing-page` |
| Video script | `video` |
| LinkedIn post | `linkedin-post` |
| Social media caption | `social-caption` |
| Ad copy | `ad-copy` |
| Case study | `case-study` |
| Testimonial | `testimonial` |
| Comparison guide | `comparison-guide` |
| FAQ page | `faq` |
| Demo script | `demo` |
| Cold email | `cold-email` |
| Podcast pitch | `podcast-pitch` |
| Partnership pitch | `partnership-pitch` |

→ Next: Step 8

---

## Check before writing

- [ ] The one-sentence argument is stated.
- [ ] The piece makes an argument, not a topic summary.
- [ ] Awareness content leads with the problem.
- [ ] Proof is supplied or marked `[PLACEHOLDER: ...]`.

IF any check fails → revise before writing.

---

## Step 8 — Write Output to File

Write both files to the folder determined in Step 7. Use the Write tool. Keep metadata out of `index.md` — the published piece carries no annotations.

**`index.md`** — the content piece:

```
# [Piece Title]

[Full content, formatted for the medium]
```

**`brief.md`** — the metadata:

```
# Brief: [Piece Title]

**Format:** [content format]
**Stage:** [Awareness / Consideration / Decision]
**Status:** planned when the piece is only in the plan; draft when the content exists; review after human
review; published when live.
**Argument:** [one-sentence argument statement]

## Belief(s) This Content Builds

- [Required belief from skill duo-mk-required-beliefs output]
- [Required belief from skill duo-mk-required-beliefs output]

## Proof Element Annotations

- **Ethos:** [where and how credibility is established]
- **Pathos:** [where and how emotional appeal is used]
- **Logos:** [where and how logic/evidence is used]

## Placeholders

- [what proof is missing and who must supply it] (or "None")

## Suggested Next Content

[1–2 sentences on the natural follow-up piece to continue moving the prospect forward]
```

→ Next: Step 9

---

## Step 9 — Confirm and suggest next skill

Confirm the output with the user. Then:

> "Marketing Content complete for the [stage] stage targeting [belief(s)]. Output saved to `{name}-marketing/marketing-content/{stage}/{type}/{piece}/` (index.md + brief.md). Suggested next steps: (1) produce more content pieces from the plan, (2) refine this piece based on feedback, (3) run a different skill if you need to revisit the belief map or core message."

Pipeline position: **fifth (last)**. Input expects: duo-mk-core-messaging + duo-mk-existing-beliefs + duo-mk-required-beliefs + duo-mk-content-plan (all recommended).