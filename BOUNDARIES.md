# Skill boundaries

This note keeps the duo bundle loosely coupled. A skill should work alone, and still agree with the others on
shared files and tone. "Independent" means you can run it by itself. It does not mean it ignores the shared
contract.

## Three kinds of coupling

- **Hard dependency:** the skill cannot work unless another skill is installed. Avoid it.
- **Soft handoff:** the skill names the next skill, but still works without it. Keep it.
- **Shared contract:** skills agree on file names, folders, and tone. Keep it optional, or ship it with the
  bundle.

## Rules

1. Each skill passes the alone test: run it by itself and get a useful result.
2. Downstream may know upstream. Upstream must not know downstream.
3. Stable skills must not depend on experimental ones. `experimental/duo-agent` may read stable skills.
4. Prefer file contracts over skill names. Say "read `spec.md` if it exists", not "load duo-spec".
5. One owner per file. One skill writes it. The others read it.
6. Shared references are optional. Say "skip it if missing", and the skill still works.
7. Handoffs are suggestions. Name the next skill, but do not require it.
8. An internal pipeline may be tightly coupled, but it uses one session file instead of re-asking the human.
9. A skill outside `duo-skills/`, such as `create-skill`, is standalone. It must not depend on this bundle.
10. Design-thinking and duo-prototype are independent. Engineering may read design-thinking artefacts.
    Design-thinking must not depend on engineering or duo-prototype.

## Direction

```text
product/design (design-thinking)  ->  engineering (artefacts only)
product/design (duo-prototype)        standalone
product/marketing                     independent pipeline
experimental/duo-agent                ->  engineering (read only)
create-skill                          standalone
```

## Output root

Default `duo/`. The human can name another root, or `duo.config.md` can set `Output root:`. Replace `duo/`
with that root in every path. The root may or may not be gitignored; never delete output files without an
explicit yes. `contribution/` is separate and always tracked.

## File ownership

| File or folder | Owner | Readers |
|---|---|---|
| `duo/design/<slug>/` | duo-design-thinking and its sub-skills | duo-spec (`06-*` only), the human |
| `duo/prototypes/<slug>/` | duo-prototype | the human |
| `duo/features/<slug>/spec.md` | duo-spec | duo-big-plan, duo, duo-code-review, duo-agent |
| `duo/features/<slug>/plan.md` + `map.md` | duo-big-plan | duo, duo-handoff, duo-agent |
| `duo/features/<slug>/<name>-handoff.md` | duo-handoff | duo, duo-code-review, duo-agent |
| `duo/features/<slug>/<name>-review.md` | duo-code-review | the human, on request |
| `duo/features/<slug>/<name>-explain.md` | duo-show-me | the human, on request |
| `duo/features/<slug>/contract.md` | duo-agent (experimental) | duo-agent only |
| `duo/lessons.md` | duo | duo, duo-gen-contribution |
| `contribution/` | duo-gen-contribution | every skill that builds or reviews |
| `{name}-marketing/` | duo-marketing and its sub-skills | the marketing pipeline |
| `marketing-session-input.md` | the human | duo-marketing and its sub-skills |

## Checks before a fix

- Does this add a hard dependency? If yes, inline the minimum instead.
- Does this make an upstream skill know a downstream or experimental skill? If yes, remove it.
- Does this create a second writer for a file? If yes, pick one owner.
- Does this copy a shared reference into a skill? If yes, keep it short and optional.
- Does this name another skill? If yes, make it a suggestion, not a requirement.

## Ownership notes

- Design-thinking owns `duo/design/<slug>/`, including `04-design.md` and `04-prototype/`.
- Duo-prototype owns `duo/prototypes/<slug>/`, including `_design.md` and `_tokens.md`. It is standalone.
- `06-specs.md` is dropped. The technical spec belongs to duo-spec.
- State rules: duo carries a short inline rule. The full reference stays in duo-spec. (C3)
