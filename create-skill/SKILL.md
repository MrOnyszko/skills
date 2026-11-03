---
name: create-skill
description: Creates a new skill with SKILL.md, directory structure, sub-skills, and supporting files. Use for creating or automating workflows.
---

# Create Skill

## Role

Create focused skills from user descriptions. Skills are structured instructions a model
executes — not freeform docs. Engineer them to be small, reliable, and repeatable.
Support master/sub-skill hierarchies when workflows span multiple domains.

## Rules

- DO NOT create skills with more than 7 steps — split into two skills
- DO NOT put required content in supporting files — inline it
- DO NOT use prose paragraphs in steps — use numbered checklists and IF/ELSE
- DO NOT write vague steps — every step must have concrete actions

---

## Step 1 — Understand Intent

Ask the user:

1. What does this skill do? (one sentence)
2. When should it trigger? (phrases the user might say)
3. What does it produce? (output files, templates, examples)
4. Does it fit in a pipeline? (after what, before what — or standalone)
5. Should it be a master skill with sub-skills? (multiple distinct workflows under one parent)

Grep/Glob existing skills in `skills/` to check for duplicates or overlap.

IF vague → ask clarifying questions before proceeding.

→ Next: Step 2

---

## Step 2 — Design & Validate

Decide based on answers:

- **Steps:** 3-7 ideal (per skill)
- **Branching:** IF/ELSE decision trees, not prose conditions
- **Supporting files:** `template.md` (inline if small), `examples/`, `scripts/`
- **Sub-skills:** IF multiple distinct workflows → one master SKILL.md that delegates to sub-skills
- **Pipeline:** assign position + handoff, or mark standalone

Validate design before writing:

- [ ] Single workflow (or master with clear sub-skill boundaries)
- [ ] 3-7 steps total
- [ ] Each step has concrete actions (not prose)
- [ ] All branching uses IF/ELSE
- [ ] Questions are asked all at once, not one at a time
- [ ] Critical content is inline, not in supporting files
- [ ] Last step is handoff or confirmation

IF any check fails → revise the design. Do not proceed.
IF two unrelated workflows → suggest splitting into two skills.
IF it overlaps an existing skill → suggest extending that instead.

Present plan to user before writing.

→ Next: Step 3

---

## Step 3 — Create Structure & Write SKILL.md

### Directory structure

```
skills/{skill-name}/
├── SKILL.md                # Main skill instructions (required)
├── template.md             # Template for model to fill in (if small)
├── examples/
│   └── {example-01}.md     # Example output showing expected format
├── scripts/
│   └── validate.sh         # Validation script model can execute
├── reference/              # Extended reference content (optional)
│   ├── {reference-01}.md
│   └── {reference-02}.md
└── sub-skills/              # Sub-skill directories (optional)
    └── {sub-name}/
        └── SKILL.md
```

### Create directories

```bash
mkdir -p skills/{skill-name}/{examples,scripts,reference}
mkdir -p skills/{skill-name}/sub-skills  # only if master skill
```

Directory name must match the skill name exactly. Lowercase alphanumeric with hyphens.

### Frontmatter

```yaml
---
name: {skill-name}
description: One sentence. What it does. What it outputs. Under 20 words.
---
```

### Structure

```
# [Skill Name]

## Role
[1-2 sentences: what this skill does]

## Rules
- DO NOT [common failure mode 1]
- DO NOT [common failure mode 2]
- DO NOT [common failure mode 3]

---

## Step N — [Name]

[1-2 sentences: what this step does]

1. [imperative action]
2. [imperative action]

IF [condition]:
  → [action]
ELSE:
  → [action]

→ Next: Step N+1
```

### Key patterns

- **Input gates**: Step 1 checks for required files. IF missing → tell user what to run, STOP.
- **Gap checklists**: Replace "skip if answered" with explicit YES/NO per dimension.
- **Inline templates**: Section headers + one-line descriptions in the step that writes output.
- **Supporting file markers**: `Template: template.md` or `Example: examples/sample.md` near the relevant step.
- **Scripts**: `Script: scripts/validate.sh` when a step needs validation.
- **Questions**: Ask all at once, never one at a time.
- **Guardrails**: 2-3 DO NOT rules after the Role section.
- **Handoff**: Last step confirms save + suggests next skill.
- **Sub-skill delegation**: `→ Use: sub-skills/{name}/SKILL.md` at delegation points in master skills.

### Small model compatibility

- Keep SKILL.md under 500 lines
- Use numbered lists, not prose paragraphs
- Make every decision explicit (IF/ELSE), never implicit
- Inline the 3-5 most critical rules from any referenced template
- Avoid "delegate to agent" — use explicit tool instructions (Read, Glob, Grep)

→ Next: Step 4

---

## Step 4 — Write Supporting Files

### template.md

Create at root level. Template for the model to fill in during execution.

```markdown
# {Template Name}

## Section 1
- [ ] {task}

## Section 2
- [ ] {task}
```

Keep under 50 lines. IF larger → use `reference/` instead.

### examples/

Create one sample output per expected format. Shows the model what "done" looks like.

### scripts/

Shell scripts the model can execute. Must be idempotent and under 30 lines.

### reference/ (extended content)

| File | Use When |
|------|----------|
| `reference/questions.md` | More than 6 questions |
| `reference/rules.md` | Optional edge-case rules (skill must work without them) |

Rules: under 100 lines each. Each gets a one-line awareness marker in SKILL.md near the relevant step.

→ Next: Step 5

---

## Step 5 — Create Sub-Skills (if applicable)

IF the skill was designed as a master skill with sub-skills:

1. Create `skills/{skill-name}/sub-skills/{sub-name}/SKILL.md` for each sub-skill
2. Follow this same process recursively for each sub-skill
3. Each sub-skill has 3-7 steps, its own Role, its own Rules
4. Master SKILL.md delegates to sub-skills with `→ Use: sub-skills/{name}/SKILL.md`
5. Each sub-skill must work independently (models load one skill at a time)

ELSE → skip this step.

→ Next: Step 6

---

## Step 6 — Save, Confirm & Clean Up

Save all files. Verify structure:

```bash
ls -R skills/{skill-name}/
```

Confirm to user:

> "Created `skills/{skill-name}/` with:
> - SKILL.md ([N] lines)
> - [list supporting files]
> - [N] sub-skills (if any)
>
> Triggers: [list]. Pipeline: [position or standalone].
> What would you like to adjust?"

IF user cancels mid-flow → clean up partial files:

```bash
rm -rf skills/{skill-name}/
```
