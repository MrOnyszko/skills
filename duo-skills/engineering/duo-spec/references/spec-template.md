# Spec template

Use this shape for `spec.md`. Keep the field names. Write `none` rather than dropping a field.

```markdown
# Spec — <slug>

Updated: <YYYY-MM-DD>
Status: draft
Sources: <what you actually read — contribution/<concern>, path:line, duo/design/<slug>/06-stories.md, …>
Analogue: <path:line — the working thing this copies>
Reviewer: <name, or "not walked yet">

## Problem

<2–4 sentences. Who, what hurts, why now. Their words where you have them.>

## Outcome

<what a user can do at the end that they cannot today. Observable.>

## Non-goals

- <what is out, and why> (or "none yet")

## Behaviour

- **B1** Given <legal state> · When <event> · Then <observable result>
- **B2** …
- **B3** Given <legal state> · When <illegal event> · Then rejected with <named error>, state unchanged

(cite the story it came from when one exists: `← 06-stories.md US1`. Every B line starts from a state named
in *State model*, or the feature is stateless.)

## Data

<shapes and fields. For each: type, who writes it, who reads it, stored or derived, the file the existing one
lives in, and the legal and illegal combinations. Stored fields have one writer. Derived fields are computed
in one place and never stored twice.>

## State model

Owner: <module or file that owns every write>
States: <the complete list, including unknown and terminal states>
Events: <the complete list of things that can cause a transition>

| State | Event | Guard | Next | Effects | Rejected with |
|---|---|---|---|---|---|
| <state> | <event> | <condition, at path:line> | <next state> | <what else changes> | <named error when the guard fails> |

Illegal transitions:

| From | Event | Why illegal | Rejection | Test |
|---|---|---|---|---|
| <state> | <event> | <reason> | <named error> | <test file:line> |

Write "none" when the feature has no lifecycle state. A state-free feature still writes the section, so the
absence is explicit.

## Interfaces

| Name | Signature | Returns | Errors | Callers | Reuse of |
|---|---|---|---|---|---|
| <fn/api/flag> | <inputs> | <outputs> | <typed errors> | <who calls it> | `path:line` |

## Errors

The domain states and transitions live in *State model*. This table is what the user sees when a transition
is rejected or a load fails.

| UI state | Happens when | User sees | Logged |
|---|---|---|---|
| loading | <request in flight> | <skeleton or spinner> | <what, and at what level> |
| empty | <request succeeded with no rows> | <the empty copy> | <nothing, or the count> |
| error | <named error> | <the error copy and the next action> | <the error id and the state> |
| partial | <some data loaded, some failed> | <what is shown and what is missing> | <what failed> |
| offline | <no connection> | <the offline copy and retry> | <the failure, once> |

Drop the partial and offline rows when they cannot happen, rather than leaving them blank.

## Invariants

| ID | Statement | Scope | Enforced by | Test | If violated |
|---|---|---|---|---|---|
| I1 | <must hold after every chunk> | <rows, module, or boundary> | <type, constraint, guard at path:line> | <test file:line> | <what the code does> |

Write "none" when there is no invariant. A rule with no enforcement point belongs in *Known gaps*.

### Known gaps

| ID | Statement | Scope | Why not enforced yet | Closes in |
|---|---|---|---|---|
| G1 | <the rule that should hold> | <scope> | <the missing mechanism> | <slice N> |

A line in *Known gaps* is not an invariant. It becomes one only when its slice lands the enforcement and the
test.

## Files

- new: `path` — what goes here
- edit: `path:line` — what changes there
- read: `path` — what must be understood before touching it

## Tests

| Covers | Test | Type | Command |
|---|---|---|---|
| B1 | <test name or file> | unit · integration · golden | <command> |
| X1 | <illegal transition test> | state | <command> |
| I1 | <invariant violation test> | invariant | <command> |

B rows cover behaviour. X rows cover illegal transitions. I rows cover invariants.

Feature verify: <command> → <the number you expect>

## Slices

Legend: [x] verified · [>] in progress · [ ] next · [-] dropped · (?) needs a plan — the shared legend from
duo's *Format — Map*. `?` on a slice means its contract is still missing, so it is not buildable yet.

- [ ] 1. <slice title> · `path:line` · spec §<Section name> · <small|medium>
- [ ] 2. …

## Risks

- <risk, including state explosion> · early warning <what you would see> · cheapest probe <slice N>

## Decisions

- <choice> → <why> → <what was rejected> → evidence `path:line`

## Open questions

- <only what the human must settle, each one naming the section it blocks> (or "none")
```

Filling it in:

- Length is not a limit. If *Behaviour* needs 40 lines because the thing has 40 behaviours, write 40. The
  compressions to avoid are the silent ones: a field with no owner, an error state "handled", a test row with
  no command.
- Every name in *Data*, *State model*, and *Interfaces* is a name that already exists in this codebase, or a
  new one you flagged as new. No third kind.
- *Behaviour* lines are the contract. Write them so a stranger could test them without asking you anything.
  Every B line starts from a state named in *State model*, or is stateless. Every illegal transition has its
  own B line.
- *State model* must be complete before *Interfaces*. The state rules are in `state-and-invariants.md`.
- *Invariants* follow `state-and-invariants.md`: no line without an enforcement point, a test, and a
  violation behavior. A rule that cannot be enforced yet goes to *Known gaps* with a slice.
- *Errors* is the user-facing view. It cites *State model*; it does not repeat the domain states.
- *Slices* is duo's starting Map. Small to medium, sized by duo's Chunk size rule. Do not pre-split into
  micro-steps, and do not merge two concerns into one slice. A slice that adds or changes state carries the
  state, its owner, the guard, the rejection, and the test. A slice that adds an invariant carries its
  enforcement point and its test. A state model slice comes before slices that depend on its states.
- *Open questions* is allowed to be short and *Decisions* is allowed to be long. That is the direction this
  skill pushes work in.
