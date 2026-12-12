# Pi Skills

A collection of skills for [Pi](https://github.com/badlogic/pi-mono), the coding agent. Each skill is a folder
with a `SKILL.md` file that tells the model how to do one job well.

## What is a skill

A skill is a small instruction pack. It has a name, a one-line description, and a body of steps. Pi shows the
name and description to the model. Most skills here set `disable-model-invocation: true`, so the model cannot
load them on its own.

Think of it like a recipe card taped to the kitchen wall: you only read it when you're cooking that dish.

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
as `<name>-<timestamp>`. It keeps one backup per skill. That way a bad install never eats your old copy, and the
backup stays outside the folder Pi scans for skills.

After installing, restart your Pi sessions so the new skills show up.

## Skills

Call a skill by name with the slash command, then give it the real task.

```text
/skill:<name> <your request>
```

The request can go on the same line or in your next message. A real request names the thing, the symptom, or
the outcome. It is not an instruction about how the skill should behave.

Only `duo-big-plan`, `duo-handoff`, and `create-skill` load on their own. The rest need the slash command. For
sub-skills, call the orchestrator and name the phase.

The examples below use one running case: creating tasks in a mobile app.

### Design

- **`duo-design-thinking`**: runs a product problem through six gated design phases.
    - `/skill:duo-design-thinking task-creation`
- **`duo-prototype`**: builds a throwaway HTML prototype, one question and one screen at a time.
    - `/skill:duo-prototype create a task creation screen for a mobile app, mid fidelity`

### Engineering

- **`duo`**: the main workflow. Plan one chunk, get approval, build, verify, commit.
    - `/skill:duo add a due-date picker to the task creation screen`
- **`duo-spec`**: writes the technical spec.
    - `/skill:duo-spec task-creation`
- **`duo-big-plan`**: holds the plan and map for a large feature across many sessions.
    - `/skill:duo-big-plan create offline-task-sync`
- **`duo-handoff`**: saves session state so the next session can resume.
    - `/skill:duo-handoff task-creation due-date-picker`
- **`duo-code-review`**: reviews code in small passes, with a verdict and ranked findings.
    - `/skill:duo-code-review review the last three commits on the task-creation branch`
- **`duo-show-me`**: explains existing code, cited, read only.
    - `/skill:duo-show-me trace what happens when I save a new task`
- **`duo-gen-contribution`**: writes and refreshes `contribution/`, the how-we-build-here layer.
    - `/skill:duo-gen-contribution refresh src/features/tasks/`

### Marketing

- **`duo-marketing`**: runs a marketing pipeline through five specialist sub-skills.
    - `/skill:duo-marketing write the launch email sequence for the tasks feature`

### Tools

- **`duo-agent`**: builds a feature unattended, with a contract, a mechanical gate, reviewer agents, and an end
  audit.
    - `/skill:duo-agent build offline-task-sync`
- **`create-skill`**: builds a new skill from a description.
    - `/skill:create-skill create a skill for writing App Store release notes`

`create-skill/` is standalone. `duo-skills/` groups skills into `product/design/`, `product/marketing/`,
`engineering/`, and `experimental/`. Design and marketing keep their phase skills in a `sub-skills/` folder
inside each orchestrator.

Design-thinking and duo-prototype are independent: engineering may read design-thinking artefacts, but
design-thinking does not depend on engineering or duo-prototype. Shared references live in
`duo-skills/references/`: tone, plain language, user story shape, and the output root. `duo-spec` keeps its own
`references/state-and-invariants.md`; `duo-agent` keeps its own references for the contract, chunks, review,
and audit.

## How to use the bundle

Most work starts with `/skill:duo`. Duo is the hub. The other skills are detours you take when the current thing
is bigger or fuzzier than duo can hold.

| Signal                                     | Reach for              |
|--------------------------------------------|------------------------|
| Bigger than expected, or losing the thread | `duo-big-plan`         |
| Big new feature, no clear picture          | `duo-design-thinking`  |
| Cannot picture how it should look          | `duo-prototype`        |
| Do not know how to build it in code        | `duo-spec`             |
| Want a second pair of eyes                 | `duo-code-review`      |
| Stopping for the day                       | `duo-handoff`          |
| Do not understand existing code            | `duo-show-me`          |
| No written conventions                     | `duo-gen-contribution` |
| Want it built without you watching         | `duo-agent`            |
| Writing marketing content                  | `duo-marketing`        |
| Building a new skill                       | `create-skill`         |

There are two valid shapes:

- **Hub and spokes:** duo first, detour when needed. This is the everyday model.
- **Pipeline:** run `duo-design-thinking`, then `duo-spec`, then `duo-big-plan`, then `duo`. This shines on big
  work. You can run it on smaller work too when you want the documents.

You can mix them, and a pipeline is not a contract you must finish.

## Shared rules

- **One question per message.** Every skill asks one yes/no question with a recommendation. Everything else
  goes under `Decisions`, so you can veto without a round trip.
- **The human is the gate.** Every chunk, phase, and finding waits for an explicit yes.
- **The skills refuse work on purpose.** `duo-big-plan` refuses small features, `duo-prototype` refuses
  questions a sentence could settle, and `duo-agent` refuses when there is no mechanical gate. That refusal is
  a feature.
- **Nothing promotes itself.** Lessons wait in `duo/lessons.md` until you name what crosses into
  `contribution/`.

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

## Credits

`duo-marketing` applies the "Simple Marketing for Smart People" framework by Billy Broas. The skills describe
the ideas in their own words; no text from the book is reproduced here.

## License

MIT. See [LICENSE](LICENSE).
