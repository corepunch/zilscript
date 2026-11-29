# The Limehouse Killings: Book Map

## Promise

In Victorian Limehouse, turn a locked-room suspicion into evidence a
witness can repeat and an inspector can rely on. The manor's polished
rooms conceal work done through the kitchen, garden, trades and river
routes. The detective's advantage is comparison, not a talent for guessing
which reluctant person sounds guilty. Spoilers below.

## Story spine

1. **Arrive at a contradiction.** The gate telegram and the hall establish
   Lord Ashworth's death and a study bolted from within. The hall is the
   manor hub and the place the case returns to when Lestrade arrives.
2. **Test the room.** The torn page and colored books in the library turn
   reading into the physical opening of a hidden stair. Reach the study,
   inspect the desk and fireplace, and recover the unsent letter and
   wolfsbane bottle. The dial box is a separate clue: the engraving connects
   to a person, and aligning it exposes a bank statement.
3. **Interview all three.** Moriarty on poison, Lady Ashworth on her
   alibi and Hudson on his interval supply distinct interview beats and
   move some actors. Lestrade arrives when all three interviews and at
   least three evidence discoveries are recorded.
4. **Turn objects into an argument.** Compare the bottle to the greenhouse
   labels. Show Lestrade the unsent letter (threat), the tested bottle
   (method) and the bank statement (motive). A knife with an initial or an
   untested label does not replace any of those presentations.
5. **Choose how to lead the charge.** Accuse Moriarty with the letter or the
   poison after all three presentations. The opening response differs but
   both lead to the same arrest. An unsupported accusation prompts a
   correction instead of ending the investigation.

The canonical [walkthrough](walkthrough.txt) is 60 commands; the shape of
the surrounding 74-room world appears in the same atlas.

## Districts and scenes

- **Manor and immediate grounds (required evidence):** hall to library and
  study, dining room and kitchen, servants' quarters and pantry, then the
  garden and greenhouse. Desk, fireplace, box and greenhouse turn room
  prose into specific comparisons. The hidden stair explains the escape
  when solved, but the charge itself checks the presented proof.
- **River and coach streets (optional):** ferry time plus an altered ticket
  and matching counterfoil can show a return trip. An initial in that
  record is still not identification. Coach lanes make Limehouse a
  traversable neighborhood rather than a sequence of evidence screens.
- **Chemists and commercial backshops (optional):** duplicated instructions
  make the portable order stub meaningful at the chemist's balance. This
  corroborates an after-hours reweighing; it does not test the manor bottle.
- **Rates office and survey (optional):** match the private copy against
  the rolled plan before the clerk's schedule connects the omitted stair
  to a creditor. Hidden architecture is distinct from who used it.
- **Wick market, gardens and watch lodgings (optional):** connect the lower
  wall and pantry to outer routes. Carry an intact witness statement from
  the Common Table to the filing point. Gossip does not become testimony
  simply because the detective heard it.

**Covered Crescent (optional).** Lower Wall ↔ Women’s Landing, outside through Print Window and Brick Arcade or behind Cloth Recess via the Lamp Steps. Lowering the real canvas changes who can see Nell, not what a signed statement proves.

## State and boundaries

An interview, a discovery and a formal presentation are different acts.
`EVIDENCE-FOUND` and `SUSPECTS-INTERVIEWED` bring Lestrade; the three presentation
flags gate the charge. `POISON-IDENTIFIED` must come from a comparison before
the bottle is accepted. Ferry, drug-order, debt and witness corroboration
can add lines to the arrest without replacing proof. Wrong charges are
recoverable; repeatedly tasting poison is a terminal hazard, not a deadline.
Early design notes are not gate authority.

- `LH-COURT-BLIND`, `LH-COURT-BLIND-F` and `LH-NELL-STATEMENT` own the sightline and response. The real signed object stays in player custody and is still filed only at Delivery Stair. See the [blind](test/test-object-crescent-blind.zil) and [crescent route](test/test_walkthrough_crescent.lua).

## Where to edit

- [dungeon.zil](dungeon.zil): flags, actor and evidence vocabulary, and
  physical layout. Start with `ASHWORTH-ENTRANCE-HALL`, `LIBRARY`, `STUDY`,
  `GREENHOUSE` and the LH-prefixed outer circuits.
- [actions.zil](actions.zil): `SOLVE-CIPHER`, `LOCKED-BOX-F` and `IDENTIFY-POISON`
  own the local transformations; `CHECK-CASE-PROGRESS`, `INSPECTOR-F` and
  `V-ACCUSE` own the legal thresholds. `LH-STRAND-OFFICE-PROP-F` and
  `LH-DEBT-CLERK-PROP-F` are examples of optional corroboration.
- [limehouse-killings.zil](limehouse-killings.zil): shared Zork imports and
  layout version. [EXPANSION.md](EXPANSION.md) gives neighborhood intent.

## Reuse and regressions

Reuse the split between investigation, presentation and accusation. An
NPC can say what kind of proof is missing without accepting the story or
item too early. Test [the manor spine](test/test_walkthrough_story.lua),
[late evidence](test/test_walkthrough_late_evidence.lua),
[box custody and dial](test/test-object-locked-box.zil) and
[outer routes and prerequisite checks](test/test_walkthrough_expansion.lua).
