# User stories

`duo-dt-implement` writes `.duo/design/<slug>/06-stories.md` in this shape. Stories are what the build hangs
on: duo's chunk `Done when` lines and duo-code-review's contract check both trace back to them.

## Document header

```markdown
# <feature> — user stories

Status: <planning | building>
Stack: <project and framework>
Scope: <platform, users, constraints>
Reused screens: <existing screens wired in, or none>
```

## Context summary

Before the first story, write what a builder needs to anchor the stories in this project: the design-system
components in play, the data and schema conventions, the existing screens being reused, and the framework
pattern the feature follows. Without this the stories read as abstract wishes.

## One story

````markdown
### US1 — <title>

**As a** <role>
**I want** <what>
**so that** <the value>

- GIVEN <precondition>
- AND <another precondition>
- WHEN <action or trigger>
- THEN <observable outcome>
- AND <another outcome>
  - GIVEN <branch precondition>
  - WHEN <branch action>
  - THEN <branch outcome>

```mermaid
flowchart TD
    A[<start>] --> B{<decision or state>}
    B -->|<branch>| C[<outcome 1>]
    B -->|<branch>| D[<outcome 2>]
```
````

## Story rules

- **One behaviour per story.** A second distinct behaviour becomes US2.
- GIVEN / WHEN / THEN are mandatory. Chain extras with `AND`.
- Use nested branches for the edge cases, not a paragraph after the list.
- Outcomes are observable. "It works nicely" is not an outcome; "the bar shows `ctx 42%` in amber" is.
- Every story gets a Mermaid flow with the branches labelled.
- Name the real screen, component, route, table, and field inside the story, so a builder can verify it
  without translating.

## Special stories

- **Reuse story** — "reuse <existing screen> for <purpose>", naming the screen and stating that no new screen
  is built. These are the stories duo implements first.
- **Data-model story** — a story addressed to the developer, giving the persistent schema, entities, enums,
  relations, foreign keys, serialisation, and any default rows, plus a Mermaid ER diagram.

## Closing sections

```markdown
## Traceability

| Story | Feature area | Reuses existing screen |
|---|---|---|
| US1 | <area> | no |

## Confirmed decisions

1. **<decision>** — <rationale, and which stories depend on it>.
```

The traceability table is what makes a scope cut honest: a story with no feature area is a story nobody
committed to building.
