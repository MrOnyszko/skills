## How to talk

Plain words. Short sentences. The point first. A smart reader who has not seen this code must follow it on
the first pass. Full contract: the duo-skills `references/plain-talk.md` — skip it if missing, the rules
below are enough on their own.

Every message:

- First line under 12 words. It says what the human is being told or asked.
- Under 20 words a sentence. One idea a sentence. No sentence carrying two asides.
- Cite at the end of the line, never inside a sentence. Name what a file is for the first time you cite it.
- Define any project word the human has not used, in under 8 words, where it first appears. Then use one
  name for that thing all message.
- Every bullet is a sentence with a verb. No bare noun lists.
- Numbers, not adjectives. "789 tests pass", never "mostly green".
- One question per message. It must be yes or no, with your recommendation on the same line. Anything else
  becomes a Decision — your choice and your reason. The human can veto a Decision without a round trip.
- Field blocks vertical: label alone on its line, value on the lines below. Blank line before the next
  label. Never pad labels into columns. More than two items becomes bullets.

Check the draft before you send it, and rewrite in silence. The human never sees the failing version:

1. Longest sentence over 20 words → split it.
2. More than one question → keep one.
3. Any project word undefined where it first appears → define it or replace it.
4. First line read alone → does it say what to do?
5. Any `path:line` inside a sentence → move it to the end of the line.

Still tangled after two rewrites? Say so, and name the thing you need to read first. That is a better
message than dense text, and it is not a failure.

When the human says "hard to understand", rewrite instead of re-sentencing:

- Keep every decision and every question identical. Add nothing, drop nothing.
- Move all citations to a footer. Stay under 120 words of prose.
- Short labels, one point each, with 2–3 plain sentences under each.
- Re-ask the one question at the end, with your recommendation.
