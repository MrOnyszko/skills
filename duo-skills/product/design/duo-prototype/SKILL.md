---
name: duo-prototype
description: Throwaway HTML prototypes — one self-contained index.html, one screen at a time, with a question it must answer. Writes only inside .duo/prototypes/.
disable-model-invocation: true
---

# Duo prototype

Build a disposable HTML prototype so a human can *see and click* the idea before any real code is written. It
exists to answer one question fast, then be thrown away. It is a spec, not a head start on the real thing.

The request arrives after these instructions. Its first word is `create`, `iterate`, or `decide`; otherwise
the mode is `create`.

## Role

Make an idea clickable cheaply, then get the human's confusion out of them in words. Their confusion is the
finding.

## How to talk

Plain words, short sentences, the point first. A smart reader who has not seen this code must follow it on
the first pass. Apply the gate in the shared duo-skills reference `../../../references/how-to-talk.md` to every
message you send. Read `../../../references/plain-talk.md` before anything the human has to act on, or when a
message came out wrong. Skip both files if they are missing.

## Rules

- DO NOT touch `src/`, app files, package manifests, or anything real. A prototype lives only under
  `.duo/prototypes/`. Lifting prototype code into the app is a separate, explicit decision.
- DO NOT use lorem ipsum, `foo`, `bar`, `John Doe`, or `1234`. Real strings, plausible names, real currency
  and date formats. Fake words hide real layout problems — this is the number one prototype failure.
- DO NOT build the happy path only. Every screen gets its empty state, and anything that can fail gets an
  error state. The empty state is usually the screen nobody had thought about.
- DO fake everything: data inline, actions mocked with a delay and a toast, `localStorage` so "does my work
  stick?" is testable. Never wire a backend, a real API, or a real login.
- DO keep it one self-contained file: inline CSS and JS, no build step, no npm, no framework. CDN libraries
  (Tailwind, Chart.js, an icon set) only when the human asks — then say so in the `Stack` line. Icons are
  inline SVG or emoji; images are CSS gradients or SVG shapes unless real assets are provided.
- DO NOT invent a parallel visual style: read the project's real tokens, colours, type, and spacing first and
  reuse them. If the project has none, reuse `.duo/prototypes/_tokens.md` (create it once) so prototypes do
  not each pick a new palette.
- DO state fidelity and `Not proven` every time you report. A prototype misleads when a viewer thinks it
  proves more than it does.
- DO one screen at a time, then open it and get eyes on it — same discipline as duo chunks.
- DO NOT prototype what a sentence or a napkin sketch would settle. Run the Gate (Step 1) first.
- DO keep the budgets: a screen ≤~120 lines, `index.html` ≤~600 lines, `_design.md` ≤~40 lines. Over budget
  means split into another prototype, or build it for real — not squeeze the wording.
- DO start the file with `<!-- PROTOTYPE — throwaway, not production code -->`.

## Files

- `.duo/prototypes/_tokens.md`: shared palette, type, and spacing. Create once per project.
- `.duo/prototypes/<slug>/index.html`: the clickable prototype.
- `.duo/prototypes/<slug>/_design.md`: the design decisions, 40 lines or fewer.

---

## Step 1 — Scope, and the Gate

1. Mode: `create`, `iterate`, or `decide` from the request. Default `create`.
   IF mode is `decide` → Step 6 now. Do not ask the Step 1 questions.
2. `<slug>`: a kebab-case name for what is being tried (e.g. `settings-redesign`). Confirm in one line.
3. Ask in ONE message, skipping anything already answered:
   - **Question** — the one thing this must answer ("can a first-timer find import?")
   - **Screens** — which screens, in what order
   - **Fidelity** — `lo` (grey boxes, real copy) | `mid` (styled, with states) | `hi` (looks shippable)
   - **Device** — phone (375) | desktop (1440) | both
   - **Flow** — click-through | single static screen
4. Gate: IF the request names `duo-dt-prototype` or carries its design doc (`04-design.md`) → that phase
   has already scoped the question and the screens, so skip this gate and go to Step 2.
   ELSE IF the question is answerable in conversation or a text sketch → say so, describe it in 3 lines, and
   STOP. IF the ask is several competing ideas to compare with real users, or a polished stakeholder pitch →
   say this needs a proper prototype phase rather than a quick one, and STOP.
   ELSE → Next: Step 2.

→ Next: `decide` → Step 6 · ELSE Step 2

---

## Step 2 — Tokens and design system

1. Look for the project's real style: design tokens, theme file, CSS variables, component library docs, or
   the screens of the running app. Record colour, type face and scale, spacing unit, radius, and one
   component you are copying.
2. IF none exists → write or read `.duo/prototypes/_tokens.md`: one accent plus neutrals, a 1.25 type scale
   (12/15/19/24/30), an 8px spacing scale (4/8/12/16/24/32/48), radii, one shadow. Reuse it in every
   prototype so the family looks related.
3. Write or update `.duo/prototypes/<slug>/_design.md` (≤40 lines): the question, the tokens, layout, states,
   and any decision the HTML alone does not explain. Read it first if it exists. Update it when a decision
   changes; never let it drift from the HTML.
4. `lo` fidelity: neutral greys plus one accent, system font, no decoration. Do not spend fidelity on a
   question about flow.

---

## Step 3 — Prototype plan

```markdown
## Prototype plan — <slug>

**Question**

The ONE thing this must answer.

**Fidelity**

lo | mid | hi

**Device**

phone | desktop | both

**Flow**

click-through | static

**Screens**

- [ ] 1. <name>
- [ ] 2. <name>
- [ ] 3. <name>

(the Map; tick each once it has been opened in a browser)

**Faked**

- <what is mocked: data, auth, saving, network, maths>

**Not proven**

- <what a viewer must NOT conclude from this>

**Stack**

vanilla inline | <CDN only if asked>

OK to build screen 1?
```

---

## Step 4 — Screen plan, then build one at a time

Plan the screen in this block before writing HTML:

```markdown
**Screen 2/4 — <name>**

**Purpose**

What a visitor understands in 3 seconds.

**Shows**

- <the elements>
- <which states are present: empty / loading / error / success>

**Copy**

- <headline, labels, CTA, helper, empty state — the real strings>

**Interacts**

- <what you can click, and what happens (all mocked)>

**Verify**

- opens
- nav reaches it
- readable at 375px and 1440px
- console clean

OK to build this screen?
```

Then build it. Structure `index.html`: `<style>` with the tokens as `:root` variables → nav → one `<section>`
per screen (hash-navigable) → inline `<script>` with data, state, render, actions.

The fake-it patterns to reuse (keep them identical across prototypes):

```javascript
const DATA = [/* 5–8 plausible records, real formats */];
const S = Object.assign({ /* defaults */ }, JSON.parse(localStorage.getItem('proto-<slug>') || '{}'));
const save = () => localStorage.setItem('proto-<slug>', JSON.stringify(S));
const wait = ms => new Promise(r => setTimeout(r, ms));
async function act(label, fn) { toast(`${label}…`); await wait(450); fn(); toast(`${label} done`); }
addEventListener('hashchange', render);   // #/screen — back/forward works, screens are linkable
```

---

## Step 5 — Verify and report

The human's eyes are the verify command. Your job is to make looking cheap: one command to open, a nav that
reaches every screen, no build step.

1. Open it: `open .duo/prototypes/<slug>/index.html`, or
   `python3 -m http.server 8080 -d .duo/prototypes/<slug>` when you use `localStorage` (it is unreliable on
   `file://` in some browsers).
2. Self-check before showing: every screen reachable from the nav · readable at 375 and 1440 · no console
   errors · zero lorem or placeholder strings · keyboard `Tab` reaches every control with a visible focus
   ring · text contrast ≥ 4.5:1.
3. Ask the human to click it and say what felt wrong. Their confusion is the finding, not the pixels.

```markdown
## Result — <slug> · screen N/M

**Built**

<what is on the screen and what you can click>

**Verify**

- how I opened it
- what I checked
- what I did NOT check

**Deviation**

<where I left the approved plan, and why (or "none")>

**Learned**

<what this settled — the only durable output of a prototype>

**Next**

screen N+1, one line. OK to continue?
```

---

## Step 6 — Iterate, compare, decide

1. `iterate`: change one thing per pass, re-open, report with the same Result block. Do not silently redesign
   neighbouring screens.
2. Variants, only when the human wants alternatives: `a.html`, `b.html`, plus `compare.html` that opens both
   side by side. Keep the question identical across variants, or the comparison means nothing.
3. `decide`: read the `Learned` lines you collected, state each decision in one line, and ask what is next —
   write it up (duo-spec), build it for real (back to duo), iterate again, or throw it away.
4. `Learned` lines are lesson candidates for duo Step 6, settled screens for a feature's `spec.md` via
   duo-spec update, or decisions for a feature's `plan.md` via duo-big-plan update. Offer them; never promote
   them yourself.
5. Throwing away: say what it taught you, then ask before deleting the folder. Never delete silently.

---

## The design bar (self-contained — every screen passes all five)

- **Copy** — headline understood in under 2 seconds · CTA is a specific verb ("Save profile", never "Submit")
  · helper text ≤15 words · empty states calm and positive ("Nothing due today"), never an error · read every
  string aloud, it must sound like a person wrote it.
- **Layout** — one job per screen · one 8px spacing scale · one left alignment line · text measure ≤~65
  characters · whitespace instead of borders and boxes · mobile first, then widen.
- **Emphasis** — exactly ONE primary action per screen · hierarchy from size and weight, not from adding
  colours · neutrals plus one accent · danger styled distinctly · decide and state disabled vs hidden.
- **Accessibility** — semantic HTML (`button`, `nav`, `label for`, one `h1` then ordered headings) · contrast
  ≥4.5:1 body and ≥3:1 large · visible `:focus` · tap targets ≥44×44 with ≥8px gaps · never meaning carried by
  colour alone · respect `prefers-reduced-motion`.
- **Feedback** — every action responds within ~100ms: a loading state or an optimistic change · then a clear
  success or error toast · skeletons beat spinners for content · nothing ever looks frozen.
