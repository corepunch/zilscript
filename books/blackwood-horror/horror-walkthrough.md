# Sanitarium walkthrough

Spoilers for the investigation and both ways to resolve the chapel.

**32 playable rooms.** The investigation follows the paper trail of Patient
189's discharge request. Admissions holds the record, the service wing
holds a voice recording, and the night staff's rooms hold the signed
statement. What the player learns in each wing gives them a way to act in
the next.

## Admissions

From the gate go north to the entrance hall, then west to reception.
Examine the scattered papers, take the reception key, and open the bottom
drawer. Read the patient file. The filing note sends you north to the
Records Annex.

1. Read the routing board and transfer slip. The slip's date and black
   triangle identify a line in the admission ledger.
2. Go north to Intake and read the admission ledger. Go east to the Index
   Room, search the card index, then take and read the ward receipt.
3. Go south to the Reading Room. Search the reading blotter, take the
   carbon order, and read it. Hold onto the order as you follow the receipt.
4. South leads to the Operating Theater. Examine the metal cabinet and take
   the scalpel. Go south, east, cut the chains with the scalpel, and go
   north to the Morgue. Examine the refrigerated drawers and take the
   serum. Examine the dissection table to find Mordecai's journal. The
   Morgue is cold, so return south when you finish.

The Reading Room also connects west to the Records Annex. That loop lets
you reach admissions from the Operating Theater.

## Hydrotherapy and the service wing

Go west to the entrance hall and down twice. Turn the pipe valve in the
Basement Corridor. Find the oil lantern on the shelves west in storage and
turn it on. From the corridor go east to the Boiler Room. Examine the
boiler and take the coal shovel, examine the coal bin and take coal, put
the coal in the iron boiler, and burn the boiler with the oil lantern.
Drop the shovel when you finish.

1. Go west, then north into the Flooded Chamber. Open the sealed door and
   go east. Open the thawed medicine cabinet and take the syringe.
2. Go east to the Linen Landing, read the service tag, then go north to
   the Service Switchroom. The ward receipt tells you how to turn the
   return selector. Turn it, open the service hatch, and go east.
3. In the Cable Gallery, read the enamel junction label and pull the
   monitor lever. Go north to the Listening Room and turn the witness
   reel. The voice gives you the filing phrase `TWO SETS`.
4. Go south, west, south, west, west to return to the Flooded Chamber.
   Go north through Isolation and north again to the Electroshock Theater.
   The Padded Cell is west. The wall scratches in Isolation and the
   straitjacket in the cell supply evidence of Patient 189's identity.

## Night staff and chapel

From the Electroshock Theater go east to the Observation Deck and north to
Administration. The Director's Office is east. Open the red book, take
the safe key, examine Mordecai's portrait, open the wall safe, and take
the chapel key. Go west and north to the Staff Quarters.

1. Go east to the Night Office. Read the duty notebook and shift roster
   to identify Ada Vale. Go north to the Testimony Room.
2. Search the witness register. The phrase on the reel, the roster, and
   the date on the carbon order identify one statement. Take and read it.
3. Open the garden shutter and go west. Open the chapel door with the key
   and go north. Examine the pews, open the wooden box using the scalpel
   you carry, and take the relic.
4. Show the witness statement to Patient 189 at the altar. Keep the
   statement with you, then inject the patient with the medical syringe
   while carrying the serum and relic. The testimony ending takes the
   signed evidence outside Blackwood.

From the Staff Quarters, west leads toward the garden by way of the
cafeteria. Players who take that route can still free Patient 189 with the
relic, serum, and syringe. What they learned about the patient affects
that ending.

## Verification

The [parser walkthrough](test/test_walkthrough_story.lua) visits all **32
rooms** from a fresh start. It tests what happens when you try the index
without an alias, the selector without its receipt, the reel without
routing it to playback, and the register without enough evidence. It
also checks both sides of the garden shutter and the testimony ending.
Run it from the ZILScript directory with
`lua books/blackwood-horror/test/test_walkthrough_story.lua`.

The route exercises at least **45 distinct meaningful objects**. Each
object below reveals usable information, opens a route, exposes an item,
or changes the world when used or carried into a puzzle.

| Area | Interactions exercised | Objects |
| --- | --- | ---: |
| Original upper floor | Reception papers, reception key, bottom drawer, patient file, metal cabinet, scalpel, chains, refrigerated drawers, serum | 9 |
| Records Annex through Reading Room | Transfer slip, routing board, admission ledger, card index, ward receipt, reading blotter, carbon order | 7 |
| Original basement | Pipe valve, shelves, oil lantern, shovel, coal bin, coal, boiler, sealed door, medicine cabinet, syringe | 10 |
| Linen Landing through Listening Room | Service tag, return selector, service hatch, junction label, monitor lever, witness reel | 6 |
| Night Office and Testimony Room | Duty notebook, shift roster, witness register, witness statement, garden shutter | 5 |
| Director's Office and Chapel | Hollow book, safe key, portrait, wall safe, chapel key, chapel door, wooden box, relic | 8 |
