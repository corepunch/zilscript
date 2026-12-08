# Die Morde von Limehouse

The German edition uses `zork-de` and is in the local German catalog. The manual review covered the central investigation, district and manor prose, object and room descriptions, conversations, hints, both accusation outcomes, and the localized cover. Exact aliases distinguish `Pflanzenetiketten` from the plants and the workbench, and `Zeugenkasten` from the statement itself.

- `test/test_walkthrough_story.lua` checks both 61-command accusation paths, including all three interviews, the color lock, the reopened box, formal evidence presentation and the 65-point outcome.
- `test/test_auswahl_de.lua` reaches both accusation endings through the German companion choices and compares the output and puzzle flags with typed play. It checks the description on reopening the box both with and without the bank statement.
- `test/test_walkthrough_zeugenhof.lua` checks that Nell refuses an exposed interview, describes what she saw when the view is blocked, and withholds it again if the reader raises the blind.
- `test/test_walkthrough_faehre.lua` checks the optional ferry route, the two distinct halves of the ticket, and the ledger change when the player joins the evidence.
- `test/test_walkthrough_nebenbeweise.lua` checks the prerequisites for the apothecary's order, the second passage, the link to the debts and the signed witness statement.
- `test/test_nebenraum_namen_de.lua` checks the full visible German names of the 63 district props.
- `test/test_walkthrough_abbruch.lua` checks the recovery branch and the unsuccessful ending.

These are scripted tests of both accusation paths and representative alternate states. The App Store submission depends on completing the remaining books.
