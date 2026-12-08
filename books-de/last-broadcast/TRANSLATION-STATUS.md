# Die letzte Sendung: German edition in progress

This edition is incomplete and is not ready for the catalog or release.

A German command route reaches the solved case in 73 steps. From the zilscript
directory run `lua books-de/last-broadcast/test/test_de_route.lua`; set
`TRACE_DE_ROUTE=1` to inspect the full transcript. The test checks the evidence
gates, reconstruction, one ending, and several critical German clue texts.
Core locations, the opening, casebook, evidence comparisons, witness disclosures,
recording, reconstruction, ending and all four levels of each hint were reviewed
against the English source. The reviewed ending restores the original ZIL
paragraph markers and preserves the distinction between physical evidence,
testimony and Ada's confession.

Still to do:

- Review every other visible line against the English source. The remaining
  machine draft contains factual omissions, incorrect names and terms, mixed
  formal and informal address, and missing paragraph markers.
- Translate and test all companion choice labels, hidden commands and details;
  they are not covered by the typed route. Translate vocabulary and player
  instructions for all objects, conversations and optional routes.
- Review alternate evidence states, optional districts, tea and relief codas,
  and every rejection and hint in context. Play those routes through the parser.
- Validate the German catalog metadata in the app. Run the broader book regression suite
  and review the complete book before calling the edition finished.

German noun synonyms were added for the tested route. They are not a complete
vocabulary pass. The underlying draft retains English synonyms and adjectives.
