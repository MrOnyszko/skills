---
name: create-skill
description: Creates a new skill with SKILL.md, references, examples, and sub-skills. Use for building or automating workflows.
---

# Create skill

## Role

Create focused skills from user descriptions. A skill is a small instruction pack a model executes, not a
freeform document. Make it small, reliable, and repeatable. Support master and sub-skill hierarchies when a
workflow spans more than one job.

## How to talk

Plain words, short sentences, the point first. A smart reader who has not seen this workspace must follow it
on the first pass.

Every message:

- First line under 12 words. It says what the human is being told or asked.
- Under 20 words a sentence. One idea a sentence.
- One question per message. It must be yes or no, with your recommendation on the same line. Everything else
  becomes a Decision: your choice and your reason. The human can veto a Decision without a round trip.
- Cite at the end of the line, never inside a sentence. Name what a file is for the first time you cite it.
- Define any project word the human has not used, in under 8 words, where it first appears. Then use one name
  for that thing all message.
- Every bullet is a sentence with a verb. No bare noun lists.
- Numbers, not adjectives. "3 skills overlap", never "several skills overlap".
- Field blocks vertical: label alone on its line, value below. Blank line before the next label. More than
  two items becomes bullets.

Check the draft before you send it, and rewrite in silence. The human never sees the failing version:

1. Longest sentence over 20 words → split it.
2. More than one question → keep one.
3. Any project word undefined where it first appears → define it or replace it.
4. First line read alone → does it say what to do?
5. Any citation inside a sentence → move it to the end of the line.

When the human says "hard to understand", rewrite instead of re-sentencing:

- Keep every decision and every question identical. Add nothing, drop nothing.
- Stay under 120 words of prose.
- Short labels, one point each, with 2 to 3 plain sentences under each.
- Re-ask the one question at the end, with your recommendation.

## Rules

- DO NOT write more steps than the job needs. Aim for 3 to 7. IF the workflow needs more, split it into a
  master skill plus sub-skills.
- DO NOT put a required step or an unstated decision only in a supporting file. Inline the steps. Supporting
  files are for shared conventions, templates, and examples the skill can work without.
- DO NOT use prose paragraphs in steps. Use numbered actions and IF/ELSE branches.
- DO NOT write vague steps. Every step names a concrete action and its output.
- DO NOT ask more than one question in a message. Ask one yes/no question with your recommendation, and put
  the rest in Decisions.
- DO NOT delete files without asking. List the files, ask for an explicit yes, then delete only what this
  skill created.
- DO delegate to another skill or agent when the work needs a separate context. Name the skill, the handoff,
  and what comes back.
- DO name capabilities, not harness tools: inspect files, search the workspace, run a command, write a file,
  edit a file. IF you name a tool, use the name your harness provides.
- DO follow the repo's invocation convention. IF the repo has a frontmatter key that hides workflow skills
  from the model, copy that key from an existing skill. Do not invent one.

---

## Step 1: Understand intent and scope

1. Read the request and inspect the workspace. Search for existing `SKILL.md` files with the harness's
   search tool or a shell command, and check for overlap.
2. Derive a brief with five lines:
   - What it does, in one sentence.
   - When it triggers, as phrases the user might say.
   - What it produces, such as files, templates, or examples.
   - Where it sits, standalone or after and before another skill.
   - Its shape, one skill or a master with sub-skills.
3. Present the brief as Decisions. Then ask one yes/no question: "Does this brief match what you want?"
4. IF the answer is no → ask one targeted question per message until the brief is right.
5. Decide the target folder. Default to the current workspace root. IF the repo groups skills, use the right
   group folder. IF the harness has a global skills folder, use the path its docs give. Otherwise use the
   folder the user chooses.
6. IF an existing skill overlaps → suggest extending that skill instead of adding a duplicate.

→ Next: Step 2

---

## Step 2: Design and validate

Decide:

- **Steps:** 3 to 7. More than 7 → split into a master skill plus sub-skills.
- **Branching:** IF/ELSE decision trees, not prose conditions.
- **Supporting files:** `references/` for shared conventions, `examples/`, `scripts/`, and `template.md` for a
  small fill-in form.
- **Sub-skills:** IF there are distinct workflows → one master `SKILL.md` that delegates to sub-skills.
- **Invocation:** match the repo. IF it hides workflow skills from the model, copy its frontmatter key.
  Otherwise leave the frontmatter to `name` and `description`.
- **Pipeline:** assign a position and a handoff, or mark it standalone.

Validate before writing:

- [ ] Single workflow, or a master with clear sub-skill boundaries
- [ ] 3 to 7 steps, or a justified split
- [ ] Each step has concrete actions, not prose
- [ ] All branching uses IF/ELSE
- [ ] One question per message, with a recommendation
- [ ] Required content is inline, not only in a supporting file
- [ ] Every capability named exists in the harness: inspect, search, run, write, edit
- [ ] Last step confirms the output or hands off

IF a check fails → revise the design. Do not proceed.
IF there are two unrelated workflows → suggest two skills.
IF it overlaps an existing skill → suggest extending that skill.

Present the plan, then ask one yes/no question before writing.

→ Next: Step 3

---

## Step 3: Create the structure and write SKILL.md

### Directory structure

```text
<root>/<skill-name>/
├── SKILL.md                # Main skill instructions (required)
├── template.md             # Small fill-in form (optional)
├── examples/
│   └── sample.md           # One example output per format
├── scripts/
│   └── validate.sh         # Validation script the model can run
├── references/             # Shared conventions (optional)
│   └── {topic}.md
└── sub-skills/             # Sub-skill directories (optional)
    └── {sub-name}/
        └── SKILL.md
```

`<root>` is the folder the user chose in Step 1. Do not hardcode `skills/`. Skills can live at the workspace
root or inside a group folder the repo already uses.

### Create the folders

Create the folder with the harness's file tool, or with a shell command such as:

```bash
mkdir -p "<root>/<skill-name>"
```

Directory name must match the skill name exactly. Lowercase alphanumeric with hyphens.

### Frontmatter

Start with the two keys skill harnesses usually read:

```yaml
---
name: {skill-name}
description: One sentence. What it does. What it outputs. Under 20 words.
---
```

IF the repo has a key that hides workflow skills from the model, copy its name and value from an existing
skill. Do not invent a key. IF the repo has no such key, say in the Role that the skill runs only when the
human calls it explicitly.

### Structure

```text
# {Skill Name}

## Role
[1 to 2 sentences: what this skill does]

## How to talk
[Point to a shared reference, or inline the tone rules]

## Rules
- DO NOT [common failure 1]
- DO NOT [common failure 2]
- DO NOT [common failure 3]

---

## Step N: [Name]

[1 to 2 sentences: what this step does]

1. [imperative action]
2. [imperative action]

IF [condition]:
  → [action]
ELSE:
  → [action]

→ Next: Step N+1
```

### Key patterns

- **Input gates:** Step 1 checks for required files. IF missing → tell the user what to run, STOP.
- **Gap checklists:** replace "skip if answered" with an explicit YES/NO per item.
- **Inline templates:** section headers plus one-line descriptions in the step that writes the output.
- **Supporting file markers:** `Reference: references/{topic}.md` or `Example: examples/sample.md` near the
  step that uses it. The skill must still work if the file is missing.
- **Scripts:** `Script: scripts/validate.sh` when a step needs a check.
- **Questions:** one question per message. Put the rest in Decisions.
- **Guardrails:** 3 to 5 DO NOT rules after the Role.
- **Handoff:** the last step confirms the output and suggests the next skill.
- **Sub-skill delegation:** `→ Use: sub-skills/{name}/SKILL.md` at the delegation point.
- **Other-skill delegation:** `→ Use: {skill-name}` or `→ Handoff: {skill-name}`, naming what comes back.

### Small model compatibility

- Keep `SKILL.md` under 500 lines.
- Use numbered lists, not prose paragraphs.
- Make every decision explicit with IF/ELSE.
- Inline the 3 to 5 most critical rules even when a reference covers them.
- Delegation is allowed. Name the skill, the handoff, and the return value.

→ Next: Step 4

---

## Step 4: Write supporting files

### template.md

Create at the skill root. It is a fill-in form the model uses during execution.

```markdown
# {Template Name}

## Section 1
- [ ] {task}

## Section 2
- [ ] {task}
```

Keep it under 50 lines. IF larger → use `references/` instead.

### examples/

Create one sample output per expected format. It shows the model what "done" looks like.

### scripts/

Shell scripts the model can run with the harness's shell tool. Make them idempotent and under 30 lines.

### references/

Use this for shared conventions and long explanations, not for required steps.

| File | Use when |
|---|---|
| `references/questions.md` | there are more than 6 discovery questions |
| `references/rules.md` | edge cases that the skill can work without |

Rules: under 100 lines each. Each file gets a one-line awareness marker in `SKILL.md` near the step that
uses it. The skill must still work if the file is missing.

→ Next: Step 5

---

## Step 5: Create sub-skills (if applicable)

IF the skill was designed as a master skill with sub-skills:

1. Create `<root>/<skill-name>/sub-skills/<sub-name>/SKILL.md` for each sub-skill.
2. Follow this same process for each sub-skill.
3. Each sub-skill gets 3 to 7 steps, its own Role, and its own Rules.
4. The master delegates with `→ Use: sub-skills/<name>/SKILL.md`.
5. Each sub-skill must work independently, because the model loads one skill at a time.

ELSE → skip this step.

→ Next: Step 6

---

## Step 6: Save, confirm, and clean up

1. Verify the files with the harness's file listing tool, or a shell command such as:

   ```bash
   find "<root>/<skill-name>" -maxdepth 2 -type f | sort
   ```

2. Confirm to the user:

   > "Created `<root>/<skill-name>/` with:
   > - SKILL.md ([N] lines)
   > - [list of supporting files]
   > - [N] sub-skills (if any)
   >
   > Triggers: [list]. Pipeline: [position or standalone].
   > What would you like to adjust?"

3. IF this repo installs skills with a script, remind the user to add the new folder to the script's list.

4. IF the user cancels mid-flow → list the files this skill created, then ask: "Delete these files?" Delete
   them with the harness's file tool only after an explicit yes. Never delete anything this skill did not
   create.
