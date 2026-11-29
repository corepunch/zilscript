# Blackwood: witnesses beyond the treatment rooms

The four new regions are an optional counter-investigation. They make the
sanitarium a workplace with transport, laundry, maintenance and visitors,
rather than an unbroken row of medical threats. The road's brass rail started
as a fare-taking surface but marked departures. The press, uniforms and film
were used by people who kept spare copies. Finally the garden has chairs
arranged for visitors and seed packets meant for another address.

- **Service road and ticket lodge:** go south from the gate. Prove the van did
  not leave when the director said it did. Read the small dispatch book and take
  the iron tag from the stable store. The wall path connects to the garden.
- **Laundry and sewing rooms:** up from staff quarters, or down from the stable
  store. Bring the dispatch entry and the tag to the narrow press. The mark
  means a release was held, not complete. The nested accounts of the staff make
  small, ordinary acts of care visible before the disquiet returns.
- **Disputed measurements:** up from the observation deck, or along the
  maintenance links from the laundry. Compare the physical negative from the
  black drawer with the torn sleeve. Neither half by itself can expose the
  contradiction. Light is different here from the old cold medical chambers:
  the challenge is acquiring corroboration, not burning turns on the hidden
  temperature clock.
- **Garden refuges:** down from the overgrown garden or in from the service
  trail. Only both independent records belong on the wooden shelter board.
  Nothing in this route provides the serum, syringe, relic or chapel key.
  It adds a public consequence after the established testimony conclusion.

Zork I's visible physical affordances in its window and trap-door puzzles
informed the movable press and drawer. The Lurking Horror's interlocking
tunnel and service network suggested optional ways back via laundry and
garden rather than a second required corridor. No Infocom text was reused.

The full extension walkthrough exercises all 40 added rooms and their 40
local fixtures, both sides of new exits, early failed proof actions, repeat
reads, and the final testimony route with a posted record. The original route
still proves the 32-room base and remains valid without the new evidence.
The world has 72 playable rooms and 183 object declarations. A new raw VM
snapshot layout is required: room declarations are placed early to keep
packed exit targets byte-sized, and the book keeps most new adjectives
within the existing dictionary vocabulary.

## The Visiting Passage

This seven-room optional passage joins Patient Ward to Overgrown Garden.
A level apron and two loops through the shoe room, cobbled recess and
listening bench make sense as places for someone who could not easily
stand or walk. The weighted leaf blocks the quieter signal, not travel:
the garden is available from the ward even before anyone solves the
encounter. The hidden fact is not that the building can make a second
noise; it is whose hands the signal might have reached.

At Hush Sill, one tentative attempt can fail with useful information:

> **listen**
>
> The iron stop takes the movement first and carries it into the sill.
> Something much smaller follows, but the wood shakes too hard to
> separate it.

The visitor can pad the partition's heel with the actual felt clog or
bring the canvas hood from the outside bell. These are both physical and
reversible; iron only transmits the noise again. Look at the partition to
see what is fitted, or take it back out. Listen to or feel the sill when
it is quiet enough. No turn clock or score is attached. The pressed hand
positions reinterpret the original drawing; Patient 189 can greet the
visitor differently without giving a lore point. The inherited ending
does not require any of this, but carries a short gesture if you knew why
to stop at the sill.

[Object tests](test/test-object-visiting-sill.zil) demonstrate listening
before and after fitting the clog. The [parser replay](test/test_walkthrough_visiting_passage.lua)
visits all seven rooms, takes the hood off the older bell to use here,
fails with hard iron, restores a damped partition, and completes the
original testimony route both with and without the visiting-passage coda.
