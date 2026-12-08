# Die Morde von Limehouse

The German draft uses `zork-de`. Room and object labels, the central investigation, both accusation outcomes and the in-game hints have received a manual pass. German object and action vocabulary covers those commands. The parser accepts compound clues such as `Pflanzenetiketten` without confusing them with the plants or their workbench.

- `test/test_walkthrough_story.lua` checks both 61-command accusation paths, including all three interviews, the color lock, the reopened box, formal evidence presentation and the 65-point outcome.
- `test/test_walkthrough_zeugenhof.lua` checks that Nell refuses an exposed interview, describes what she saw when the view is blocked, and withholds it again if the reader raises the blind.
- `test/test_walkthrough_faehre.lua` checks the optional ferry route, the two distinct halves of the ticket, and the ledger change when the player joins the evidence.

The draft is uncatalogued. The optional districts still need prose and grammar review, German command coverage, and walkthroughs. The current German manuscript includes offline machine translation outside the reviewed text.
