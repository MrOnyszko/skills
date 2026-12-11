# The craft bar

Every screen passes all five.

- **Copy**: headline understood in under 2 seconds · CTA is a specific verb ("Save profile", never "Submit")
  · helper text ≤15 words · empty states calm and positive ("Nothing due today"), never an error · read every
  string aloud, it must sound like a person wrote it.
- **Layout**: one job per screen · one 8px spacing scale · one left alignment line · text measure ≤~65
  characters · whitespace instead of borders and boxes · mobile first, then widen.
- **Emphasis**: exactly ONE primary action per screen · hierarchy from size and weight, not from adding
  colours · neutrals plus one accent · danger styled distinctly · decide and state disabled vs hidden.
- **Accessibility**: semantic HTML (`button`, `nav`, `label for`, one `h1` then ordered headings) · contrast
  ≥4.5:1 body and ≥3:1 large · visible `:focus` · tap targets ≥44×44 with ≥8px gaps · never meaning carried
  by colour alone · respect `prefers-reduced-motion`.
- **Feedback**: every action responds within ~100ms: a loading state or an optimistic change · then a clear
  success or error toast · skeletons beat spinners for content · nothing ever looks frozen.
