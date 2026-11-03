# Plain talk

The full version of the gate at the top of every duo skill. Read it when a message came out wrong. Read it
before anything the human has to act on, if you are not sure it is clear.

The gate is short on purpose. This file explains why each rule is there, so you can judge a case the gate
does not cover.

## Why the rules are mechanical

"Talk plainly" does not work as an instruction. It is an adjective with no test, so it gets skimmed on the
way to the interesting part of the task. A model does not feel a sentence go past 40 words. It can count to
20.

So every rule here is a count, a position, or a yes/no question the model asks itself about its own draft.
Nothing depends on the model judging its own clarity.

## The order you write in

Draft in this order, and do not skip the first step:

1. The finding, in 3 sentences. What is true now that was not true when you started reading.
2. What you want the human to do about it.
3. Only then the blocks, one line per item.

Dense output comes from drafting the reasoning first and shipping it. The reasoning is yours; the human
gets the conclusion. If you cannot write step 1, you have not finished the work yet — go read more.

## The five checks

Run these on your draft before it goes out. Rewrite silently. The human never sees the failing version.

1. **Longest sentence.** Count the words. Over 20, split it. A sentence carrying two asides (dashes,
   brackets, colons) splits even if it is under 20.
2. **Questions.** Count question marks. More than one, keep one and drop the rest into Decisions with your
   answer attached.
3. **Project words.** Circle every noun that names a thing in this codebase — a class, a getter, a flag, a
   test type, a chunk id. Each one must be plain English, a word the human used first, or defined in under
   8 words where it first appears. Anything else: replace it.
4. **First line alone.** Read only the first line, with nothing else in front of you. Does it say what the
   human is being told or asked? If it says what you did, rewrite it.
5. **Citations.** Any `path:line` inside a sentence moves to the end of its line, in brackets.

## Citations, the rule that matters most

A file path in the middle of a sentence forces the reader to hold the whole sentence while parsing it. Put
the citation at the end and the sentence parses in one pass.

```text
Bad:  add_practice_session_record_speech_step.dart:19 returns SizedBox.shrink() when prompt is
      null, so the button clears the error and shows an empty screen.
Good: Tapping it with no task loaded shows an empty screen with a record button and nothing to
      record [add_practice_session_record_speech_step.dart:19].
```

Two more citation rules:

- Name what the file is *for* the first time you cite it, not only its name.
- A citation is not a substitute for the claim. Say what is true, then cite where you saw it.

## Words that need a definition

These are the usual offenders in a code project. None of them is banned; each needs one clause when it
first appears.

- Framework names used as shorthand for a layer: bloc, reducer, provider, widget tree.
- Test vocabulary: golden, snapshot, mutation case, fixture, harness.
- Structure words: barrel, getter, helper, seam, entry point, aux state.
- Your own session shorthand: chunk ids like `39c-rev`, "the gates", "the take", "the fast path",
  "the fatal screen".

Session shorthand is the expensive one. It is a name you invented and the human never agreed to. Either
introduce it once, out loud — "I will call the recording the take" — or say what it means every time.
Never use it as if it were already shared.

One name per thing, for the whole message. If you must connect a screen label to a code name, do it once:

```text
The button is "Record Again" on screen (`reRecordPressed` in code). Below I call it Record Again.
```

## Verbs, not noun lists

Every bullet is a sentence with a verb. A bare noun list carries no claim. The reader cannot tell whether
you are proposing it, reporting it, or warning about it.

```text
Bad:   Files: the aux states, the mutation jsons.
Good: Files: two files change — the state extension loses both getters, and the mutation cases that
       targeted them go with them.
```

## Numbers, not adjectives

"789-ish green" is unusable. Run the command, then say "789 tests pass, 0 fail". Same for "a few goldens
change": say "12 baselines change: the two error screens gain their buttons". If you did not measure it,
say you did not measure it.

## One decision per message

More than one thing for the human to decide means the message is two messages. Send the first, and name
the rest as held back: "Nothing else needs your answer. Two things follow, they are in Decisions, veto
any of them later."

Everything that is not a question becomes a Decision: your choice, your reason, no round trip needed. The
human can veto a decision without you stopping. Reserve questions for the things only they can settle.

A question must be yes or no, with your recommendation on the same line:

```text
Ask
The new file goes beside its sibling in add/, not in widgets/. I say yes — widgets/ holds only the
app bar.
```

## Honest third option

If a part stays tangled after two rewrites, do not send it dense. Say:

```text
I can't say the retry rule clearly yet. I need to read the bloc's error handling first. Two minutes.
```

That is a better message than a paragraph nobody can parse, and it is not a failure. Sending tangled text
is the failure.

## When dense is fine

- Code blocks, commands, file paths, and the Map checklist are not prose. The sentence rules do not apply
  to them.
- A `path:line` list under `Files:` may be fragments. A sentence explaining why stays a sentence.
- Anything you are quoting verbatim: keep it exactly, then explain it in your own plain words underneath.

## Vertical blocks

The label sits alone on its line. The value goes on the lines below. Blank line before the next label.
Anything with more than two items becomes bullets, one item per line. Never pad labels with spaces to line
them up in columns. One long value and the wrap lands under the text instead of under the label. The whole
block turns to soup.

## When the human says "hard to understand"

Do not re-sentence the same structure. Rewrite, and keep these fixed:

- Every decision identical. Every question identical. Nothing dropped, nothing added.
- All citations move to a footer list.
- Under 120 words of prose.
- Short labels, one point each, then 2–3 plain sentences under each.
- Re-ask the one question at the end, with your recommendation.

If the second version is also unclear, the problem is not wording. Something in the reasoning is tangled.
Say which part, and go read the thing you skipped.
