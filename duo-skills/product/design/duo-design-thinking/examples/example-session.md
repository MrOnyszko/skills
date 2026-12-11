# Example session — onboarding-redesign

What a finished `duo/design/onboarding-redesign/` looks like. Read it to see how thin each artefact is
supposed to be, and how the phases point back at each other.

## state.md

```markdown
# Design — onboarding-redesign

Phase: implement
Iteration: 2
Updated: 2026-03-14
Brief: new mobile users drop off before they see any value
Success: half of new users finish their first real task on day one
Written: 00-brief, 01-research, 01-empathy-map, 01-insights, 02-needs, 02-problem, 02-hmw, 03-dump,
         03-shortlist, 04-design, 04-readme, 05-plan, 05-results, 06-stories, 06-handoff
Open questions: does the offline draft need a server-side conflict rule?
Changed: 2026-03-11 — added a skip path to the tour — 2 of 3 testers could not find the end
```

## What each phase produced

| Phase | File | The finding |
|---|---|---|
| Empathize | `01-empathy-map.md` | People skip the feature tour, then cannot find anything |
| Empathize | `01-insights.md` | They need to do something real in the first minute — tension: the tour is where the account gets configured |
| Define | `02-problem.md` | A new user is trying to reach their first real entry but the tour stands in the way |
| Define | `02-needs.md` | 2 Critical, 3 Important, 1 Nice-to-have |
| Ideate | `03-dump.md` | 18 ideas |
| Ideate | `03-shortlist.md` | 3 shortlisted; 4 rejected. Progressive first task · skip-to-task with a later tour · import from email |
| Prototype | `04-design.md` | 3 screens, exact tokens, real copy, empty and error states |
| Test | `05-results.md` | n=3, 2 Critical, both about the empty state |
| Implement | `06-stories.md` | 9 stories with acceptance criteria, 1 data-model story |

## How the iterations went

1. Empathize → Define → Ideate → Prototype → Test.
2. Test found the tour had no visible end, so two of three people abandoned. Loop back to Prototype, add the
   skip path, re-test.
3. Second pass clean on that finding. Proceeded to Implement, and the loop counter went to 2.

## What left the folder

The folder is `duo/`, so it is scratch. Three things left before it was deleted:

- one rule into `contribution/testing/` — empty states get tested before happy paths.
- one decision, with its reason, into the doc the human named (`contribution/onboarding/readme.md`) —
  first-run task chosen over the feature tour.
- `Learned` lines from the prototype went to the build pipeline's lesson step.

Everything else was deleted with the folder, deliberately. `06-stories.md` and `06-handoff.md` went to
the build pipeline, which chose its own path.
