# Pi Skills

A collection of skills for [Pi](https://github.com/badlogic/pi-mono), the coding agent.
Each skill is a folder with a `SKILL.md` file that tells the model how to do one job well.

## What is a skill

A skill is a small instruction pack. It has a name, a one line description ("what it does and when to use it"),
and a body of steps. Pi shows the name and description to the model. Most skills here set
`disable-model-invocation: true`, so the model cannot load them on its own; call those by name with
`/skill:<name>`. Skills without the flag load when the task matches, so they stay cheap until you need them.

Think of it like a recipe card taped to the kitchen wall: you only read the card when you're actually cooking that dish.

## What's inside

| Folder | What it does |
|---|---|
| `create-skill/` | Builds a new skill from a description. Checks structure, steps, and sub-skills. |
| `duo-skills/` | A bundle of co-programming skills, plus shared reference notes used by all of them. |

### Inside `duo-skills/`

Skills are grouped by the kind of work they do.

| Group | Skill | What it does |
|---|---|---|
| design | `duo-design-thinking` | Runs a product problem through six gated design phases. |
| design | `duo-prototype` | Builds throwaway HTML prototypes, one question and one screen at a time. |
| marketing | `duo-marketing` | Runs a marketing pipeline through five specialist sub-skills. |
| engineering | `duo-spec` | Writes the technical spec: behaviour, data, state model, interfaces, errors, invariants, tests, slices. |
| engineering | `duo-big-plan` | Holds the plan and map for a large feature across many sessions. |
| engineering | `duo` | The main workflow: plan first, then build in small human reviewed chunks. |
| engineering | `duo-handoff` | Saves session state so the next session picks up where you stopped. |
| engineering | `duo-code-review` | Reviews code in small passes, with a verdict and ranked findings. |
| engineering | `duo-gen-contribution` | Turns a change into a clean contribution write-up. |
| engineering | `duo-show-me` | Explains something by showing it, not by describing it. |
| experimental | `duo-agent` | Builds a feature unattended: contract first, mechanical gate, reviewer agents, end audit. |

The folders are `product/design/`, `product/marketing/`, `engineering/`, and `experimental/`. Design and
marketing keep their phase skills in a `sub-skills/` folder inside each orchestrator.

Design-thinking and duo-prototype are independent skills. Engineering may read design-thinking artefacts.
Design-thinking does not depend on engineering or duo-prototype.

`duo-skills/references/` holds shared notes on tone, plain language, and user story shape. `duo-spec` keeps
its own `references/state-and-invariants.md` for state model and invariant design.

`duo-agent/` keeps its own `references/` folder for the contract shape, chunk formats, reviewer briefs, and
audit blocks, so it works without loading `duo` first.

## Credits

`duo-marketing` applies the "Simple Marketing for Smart People" framework by Billy Broas.
The skills describe the ideas in their own words; no text from the book is reproduced here.

## Install

The install script copies the skill folders into Pi's global skills directory (`~/.pi/agent/skills`), so every
project on your machine can use them.

```bash
./install.sh
```

Useful flags:

```bash
./install.sh --link        # symlink instead of copy, so edits in this repo are live
./install.sh --dry-run     # show what would happen, change nothing
./install.sh --target DIR  # install into a different folder
```

Set `PI_SKILLS_DIR` to change the default target without passing a flag.

If a skill folder already exists in the target, the script moves it to a sibling `skills-backup/` folder first,
as `<name>-<date>`. That way a bad install never eats your old copy, and the backup stays outside the folder Pi
scans for skills.

After installing, restart your Pi sessions so the new skills show up.

## Use

Call a skill by name with the slash command, then give it the request:

- `/skill:duo plan this feature before coding`
- `/skill:duo-spec write the technical spec for ctx-segment`
- `/skill:duo-code-review review this diff`
- `/skill:duo-prototype make a prototype of this screen`
- `/skill:create-skill create a skill for release notes`

The request can go on the same line or in your next message. A skill with `disable-model-invocation: true`
does not load from plain words, so the slash command is the reliable way in.

Only `duo-big-plan`, `duo-handoff`, and `create-skill` are model-invokable. The model can load those when the
task matches their descriptions.

## Output root

By default, duo writes to `duo/`. Add `duo/` to `.gitignore` if you want the output scratch. To keep it
tracked, leave it out of `.gitignore`.

To choose another root, add a `duo.config.md` at the workspace root:

```markdown
# Duo config

Output root: docs/duo
```

The human can also name a root in the request, which wins over the config file. Never delete output files
without an explicit yes. `contribution/` is separate and always tracked.

## Add your own skill

```bash
mkdir -p my-skill
$EDITOR my-skill/SKILL.md
```

Each `SKILL.md` starts with frontmatter:

```yaml
---
name: my-skill
description: One sentence. What it does. What it outputs.
---
```

Then the body. Keep it short, use numbered steps, and make every decision explicit. Or just ask `create-skill`
to build it for you.

## License

MIT. See [LICENSE](LICENSE).
