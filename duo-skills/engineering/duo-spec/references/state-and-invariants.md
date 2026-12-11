# State and invariants

Read this before designing, planning, or reviewing anything that holds state. The rules here make state
machines and invariants explicit enough that a chunk cannot silently break them.

## The hard rule

- **No invariant without an enforcement point.** If nothing enforces it, it is a known gap, not an
  invariant. A gap gets a slice, or becomes a non-goal.
- **No new state without a state model.** A boolean, nullable field, status string, mode flag, counter, or
  timestamp that gates behaviour is state.
- **One owner per state.** Only the owner writes it. Everyone else reads.
- **Every transition has a guard in the write path.** The UI may also guard, but the UI is not the guard.
- **Every illegal transition is unrepresentable or rejected with a named error.** The rejection and the
  unchanged state both get a test.
- **If combinations are constrained, model the state.** If they are genuinely independent, flags are fine.

## What counts as state

State is anything whose value changes what the system may do next.

- a status enum or status string
- a boolean that gates a branch
- a nullable field used as a mode, where null means "not loaded", "empty", or "failed"
- a timestamp that implies a lifecycle stage, like `publishedAt` or `deletedAt`
- a counter, queue position, retry count, or attempt number
- a cache, session, auth flag, or feature flag that changes behaviour
- a stored value that must agree with another stored value

Not state: a pure derived value, a config constant, or an attribute that genuinely does not constrain any
other attribute. `emailVerified` and `theme` can both be independent flags. `isDraft`, `isPublished`, and
`isDeleted` cannot.

## Smells

- Three booleans where one state exists.
- A status string plus `*At` fields that can disagree.
- A guard only in the UI, so the API accepts what the button hides.
- Validation copied into several handlers, each slightly different.
- Transition logic scattered across routes, jobs, and callbacks.
- Derived state stored twice, with no single writer.
- `if (x) ... else if (y) ...` with no final branch for the other legal states.
- One null meaning "not loaded", "loaded but empty", and "failed".
- A default branch that silently accepts an unknown state.
- Tests cover the happy transition only.

## State model

Write one model per thing that has a lifecycle. Keep it short.

```markdown
Owner: <module or file that owns every write>
States: <the complete list, including unknown and terminal states>
Events: <the complete list of things that can cause a transition>

| State | Event | Guard | Next | Effects | Rejected with |
|---|---|---|---|---|---|
| draft | publish | title is non-empty | published | set publishedAt, emit Published | InvalidTransition |
| published | publish | none | published | none | AlreadyPublished |
```

Then list the illegal transitions on purpose:

```markdown
| From | Event | Why illegal | Rejection | Test |
|---|---|---|---|---|
| published | edit | published is immutable | ImmutableRecord | publish.test.ts:42 |
```

Rules for the model:

- Name every state once, in one place: an enum, a union type, or a constant. Do not repeat the list in
  comments and branches.
- Include an explicit unknown state when data can arrive from outside, or reject unknown values at the
  boundary.
- Give every non-terminal state at least one outgoing transition. Name terminal states and the one event
  that may leave them, if any.
- List side effects. A transition that writes two stores must say so, and say what happens if the second
  write fails.
- Put the transition function in the owner. Callers ask the owner; they do not set the field themselves.
- If the model has more than about seven states or fifteen transitions, draw it and split the feature.

## Invariant register

Write one row per invariant. The enforcement column is the point of the table.

```markdown
| ID | Statement | Scope | Enforced by | Test | If violated |
|---|---|---|---|---|---|
| I1 | an order has exactly one payment | order + payment | unique constraint on payment.order_id | payment.test.ts:88 | reject the second payment, log a warning |
| I2 | a published post always has a title | post | publish guard in post.ts:120 | post.test.ts:51 | InvalidTransition, state unchanged |
```

Enforcement, strongest first:

1. **Unrepresentable.** The type, constructor, or schema cannot hold the bad value. A union type where
   `published` requires a title. A database `NOT NULL` plus a foreign key.
2. **Single writer plus guard.** One function owns the write, checks the rule, and returns a typed error.
3. **Database constraint or transaction.** The store enforces it across rows or tables.
4. **Boundary assertion.** A runtime check where data enters or leaves the system. It must fail loudly, not
   log and continue.
5. **Test only.** The weakest form. It proves the paths it covers, not the ones nobody wrote.

A test is mandatory for every guard, even when the type already makes the value impossible. The test proves
the guard is wired in. Remove the enforcement and run the test: it must go red. If it stays green, it is
testing a copy of the rule, not the rule.

An invariant holds before the feature and after it. If the check cannot be green until the feature exists, it
is a goal, not an invariant. Write it as a behaviour line instead.

A gap looks like this, and never gets called an invariant:

```markdown
| G1 | every account has exactly one owner | accounts | not enforced yet | none | slice 4 adds the constraint and backfill |
```

## Tests a state machine needs

- one test per legal transition, including the effect
- one test per guard rejection: wrong state, wrong actor, missing field, stale version
- one test per illegal transition: the state does not change and the named error is returned
- one test per invariant: construct the violation through the public API and expect rejection
- one test that removes the guard and fails, proving the guard is the thing doing the work
- one test for duplicate events, out-of-order events, retries, and restart, when those can happen
- one test that maps every existing stored value to a legal state, for legacy data

## Review questions

Ask these of the diff, in order. Cite `path:line` for every answer.

1. Which state variables does this diff add, read, or write?
2. What are all their combinations, and which are legal?
3. Who is the one writer? Is the write behind the owner?
4. What guards each write? Is the guard in the write path, not only in the UI?
5. What does every reader do with unknown or illegal values?
6. Which test goes red if a guard is removed?
7. Which invariant is enforced where, and by what mechanism?
8. Is derived state stored twice? Who keeps the copies in sync?
9. If one effect succeeds and the next fails, what state is left behind?
10. What happens on a duplicate event, an out-of-order event, a retry, or a restart?

## Chunks

- A chunk that adds or changes state uses the full plan, even if it touches one file.
- The state, its owner, the guard, the rejection, and the test land in the same chunk. Do not split a state
  from its guard: the code between the two chunks is a lie.
- A chunk that adds an invariant carries its enforcement point and its test, or records a named gap with a
  slice that closes it.
- A state model change is a re-plan, not a tidy-up.

## Legacy state

Do not rewrite a working system to satisfy this file. Map it first.

1. Reconstruct the model from the code and the data. Write down every value that exists today.
2. Add a test that enumerates those values and maps each one to a legal state. Unknown values become an
   explicit unknown state, not a silent default.
3. Mark unenforced invariants as gaps with a slice each. Do not promote a gap to an invariant until the
   slice lands.
4. Prefer one transition function over scattered guards, then move callers to it one at a time.

## A small example

This is a state pile. Sixteen combinations exist, and three make sense:

```ts
let isLoading = false;
let hasError = false;
let data: Data | null = null;
```

This is a state model. The invalid combinations cannot be constructed:

```ts
type Request =
  | { state: "idle" }
  | { state: "loading" }
  | { state: "ready"; data: Data }
  | { state: "failed"; error: Error };
```

The invariant "ready always has data" is enforced by the type. The transition is the only writer:

```ts
function fail(request: Request, error: Error): Request {
  if (request.state !== "loading") {
    throw new InvalidTransition("fail", request.state);
  }
  return { state: "failed", error };
}
```

The test calls `fail` on an `idle` request, expects `InvalidTransition`, and confirms the request is
unchanged. Remove the guard and the test goes red. That is enforcement, not a comment.
