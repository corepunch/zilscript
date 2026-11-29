;"Asterion's auxiliary decks. Their instruments corroborate the existing
  findings without substituting for them or decoding the wafer."
<GLOBAL VX-MIST-CLOSED <>>
<GLOBAL VX-PRESSURE-KNOWN <>>
<GLOBAL VX-READBACK-OPEN <>>
<GLOBAL VX-TALLY-KNOWN <>>
<GLOBAL VX-OPTICAL-PATH <>>
<GLOBAL VX-RETURN-PROVEN <>>
<GLOBAL VX-CLEAN-HOLD <>>
<GLOBAL VX-LADDER-OPEN <>>
<GLOBAL VX-BOUND-PROOF <>>

<ROUTINE VX-CLOSE-MIST ()
 <COND (,VX-MIST-CLOSED <TELL "The mist is held in the casing. The white tips are still damp." CR>)
       (T <SETG VX-MIST-CLOSED T>
        <TELL "You turn it to SELF-TEST. The drops against the floor slow; at the Root Tray you will be able to hear dripping from the real case, without the circulating spray." CR>)>>

<ROUTINE VX-READ-PRESSURE ()
 <COND (,VX-PRESSURE-KNOWN <TELL "The strip hasn't moved. The pressure stayed within the same two marks." CR>)
       (T <SETG VX-PRESSURE-KNOWN T>
        <TELL "No interpolated trace: the stylus made a runnel you can feel. At the claimed decompression the actual pressure never varied enough to fold a gasket. You copy both reference marks, not the conclusion someone fitted between them." CR>)>>

<ROUTINE VX-OPEN-READBACK ()
 <COND (<NOT ,VX-PRESSURE-KNOWN> <TELL "The interlock labels the cut VERIFIED REFERENCE ONLY. Read the pressure counter first; a guess could preserve the wrong record." CR>)
       (,VX-READBACK-OPEN <TELL "The bar stays up. The reading cut is available both ways." CR>)
       (T <SETG VX-READBACK-OPEN T>
        <TELL "The bar lifts on its dovetail. There is a narrow shortcut to the Time Base through the released reference slot. No power has come on." CR>)>>

<ROUTINE VX-READ-TALLY ()
 <COND (,VX-TALLY-KNOWN <TELL "There are still four physical witness entries, even if you remember a fifth light in the cabin." CR>)
       (T <SETG VX-TALLY-KNOWN T>
        <TELL "Each entry pairs a date with the oxygen volume the sleeper actually drew. One line has a blot instead of a name, but the volume joins the same four traces. You leave the blot as it is." CR>)>>

<ROUTINE VX-SHUNT-READBACK ()
 <COND (<NOT ,TERMINATED> <TELL "You can see the live return on the braid. Terminate the incoming bus in the Receive Relay first. There is nothing safe to read in this state." CR>)
       (,VX-OPTICAL-PATH <TELL "The dummy bridge still takes the return. This path cannot play the sample." CR>)
       (T <SETG VX-OPTICAL-PATH T>
        <TELL "The braid grounds against the dummy bridge. An optical index, and nothing that can be heard, now reaches the Readback Niche." CR>)>>

<ROUTINE VX-LOCK-WITNESS ()
 <COND (<NOT ,VX-OPTICAL-PATH> <TELL "The return could still carry speech to the tray. Ground the braid on the Shield Bench before reading any mark this close to the edge." CR>)
       (,VX-RETURN-PROVEN <TELL "The light still crosses two separable offsets with a single source. Your copy is on paper." CR>)
       (T <SETG VX-RETURN-PROVEN T>
        <TELL "The index reads training first, reconstruction second, outgoing request third. Nothing gets less human in the index; the direction of travel is simply no longer in dispute." CR>)>>

<ROUTINE VX-SCREEN-HOLD ()
 <COND (,VX-CLEAN-HOLD <TELL "The mechanical flag still shows TEST LINE EXCLUDED." CR>)
       (T <SETG VX-CLEAN-HOLD T>
        <TELL "The shutter lowers out of the field. The cargo tray and the return circuit are physically separated. A clean copy can be handled there without crossing the experiment." CR>)>>

<ROUTINE VX-OPEN-LADDER ()
 <COND (,VX-LADDER-OPEN <TELL "The catch is firm. The rung path to the ward is safe both ways." CR>)
       (T <SETG VX-LADDER-OPEN T>
        <TELL "You pull the catch across the spring line and the ladder stops shaking. A shortcut onto the wardrobe service deck opens. It won't make the actual trip to the cold core any safer." CR>)>>

<ROUTINE VX-BIND-PROOF ()
 <COND (<NOT <AND ,VX-PRESSURE-KNOWN ,VX-TALLY-KNOWN ,VX-RETURN-PROVEN ,VX-CLEAN-HOLD>>
        <TELL "You need the independent pressure and sleep observations, the grounded optical index and an isolated cargo tray. Otherwise sealing this packet would hide a dependency." CR>)
       (,VX-BOUND-PROOF <TELL "The independent observations are bound and may travel without a playable sample." CR>)
       (T <SETG VX-BOUND-PROOF T>
        <TELL "The press creases the support slips around the index. The packet names every instrument, so a rescuer needn't trust either your account or a voice to test any part of it." CR>)>>

<ROUTINE VX-GARDEN-CODA ()
 <COND (,VX-BOUND-PROOF
        <TELL "Mara gives the officer the bound pressure, sleep and optical records first. He reads them without asking any of you to remember out loud. Outside the custody room there is finally nothing you have to make the others believe by yourself." CR>)>>

<ROUTINE VX-LATTICE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It records the change from warm cabin to cold radiation shield over the last twenty hours." CR>)
       (<VERB? READ> <TELL "Four people made five separate heat impressions in the central ring. One moved whenever Senn did, but only after the clocks were corrected." CR>)>>

<ROUTINE VX-CERAM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "This was cut from the wall facing the receiving antenna. Its rough face is meant to trap telltale dust." CR>)
       (<VERB? RUB> <TELL "It warms under your finger and holds the mark for three heartbeats. No such print was found on the sample from the nursery." CR>)>>

<ROUTINE VX-SPOOLTURN-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The fork transmits a turn without producing any electrical signal. It was used on archive casings." CR>)
       (<VERB? SPIN> <TELL "A red tab moves up without a click. The mechanical indicator can be read without ever waking the electronics." CR>)>>

<ROUTINE VX-STENCIL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It draws the contour of a hand tool with a knurled grip. It has someone else's inventory underneath." CR>)
       (<VERB? RUB> <TELL "The lower mark becomes clear: the old cutter was replaced with insulated ceramic before Ivo's first chance to enter the relay." CR>)>>

<ROUTINE VX-MASK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The fibre is not torn or scorched. The cuff was rolled up to keep it from fouling a nearby switch." CR>)
       (<VERB? SEARCH> <TELL "A work tag has been stitched under both folds. Copper contact live; isolate from the return side, not the doctor's side." CR>)>>

<ROUTINE VX-SURVEYOR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Four little weights were used to keep the yard level. A fifth would have to ride most of its weight elsewhere." CR>)
       (<VERB? PUSH> <TELL "The beam stays level with the weight held against its stop. The body readings elsewhere did not omit the heaviest possible extra passenger." CR>)>>

<ROUTINE VX-CLIPJOINT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The jaw is made to hold a forked wire away from any surface that could pick up a signal." CR>)
       (<VERB? OPEN> <TELL "A single old copper strand lies stuck to the underside. A room can be read electronically by a circuit that never meant to live there." CR>)>>

<ROUTINE VX-TRIM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The strip measures structure-borne movement from the outer station, not any voice carried by a receiver." CR>)
       (<VERB? READ> <TELL "One pulse held a bolt in motion long past the end of the recorded incident. The machinery preserved events while memory joined them into a story." CR>)>>

<ROUTINE VX-ROOTS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The root hairs are real, uncharacteristically pale because the lamps have been dimmed to save power." CR>)
       (<VERB? RUB> <TELL "The steady touch goes on feeling cold even when you remember a hand growing warm. At least one kind of evidence can be repeated." CR>)
       (<VERB? LISTEN>
        <COND (,VX-MIST-CLOSED <TELL "Without the circulating spray, individual drops land away from the case, where the fine roots descend." CR>)
              (T <TELL "Through the circulating spray, you can't tell where any single drop lands. There is a cutoff at the Mist Manifold." CR>)>)>>

<ROUTINE VX-CRESS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Each experiment counts both seed and dishes. Nobody is named in the measured sequence." CR>)
       (<VERB? READ> <TELL "The same first leaf was remembered by two people; one had not arrived yet. Only the little card can place it in the seed order." CR>)>>

<ROUTINE VX-SLEEVE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The roots and the flowering branch are not the same variety. Both keep their living edge after they are joined." CR>)
       (<VERB? RUB> <TELL "The scar under your thumb is irregular and hard. Nothing about why the flowers were chosen can be learned by reconstructing the scar." CR>)>>

<ROUTINE VX-MIST-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The visible shutter admits or excludes mist from the plant case. This circuit is not connected to the speakers." CR>)
       (<VERB? SPIN>  <VX-CLOSE-MIST>)>>

<ROUTINE VX-FOODTAG-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The seal carries two separate lots, an old cold one and a warmed replacement." CR>)
       (<VERB? LOOK-BEHIND> <TELL "Beneath the flap is a note from Mara: keep the cold stock until it has been observed twice, not until it matches a report." CR>)>>

<ROUTINE VX-TRAY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It is empty but not clean. A single translucent grain stays at the bottom after three rinses." CR>)
       (<VERB? OPEN> <TELL "Inside the lid someone has cut four shallow initials. A fifth stroke was started and stopped before you can tell whose it was." CR>)>>

<ROUTINE VX-SOIL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It can be moved by hand without opening a valve. The jar beside it shows the actual water, taking no account of the indicated level." CR>)
       (<VERB? PUSH> <TELL "The stem rises as the water falls. Somebody put its flag on the wrong way round. You would not accuse the plant drain of changing its story." CR>)>>

<ROUTINE VX-PERCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The brush was made for hand pollination. It has lost exactly enough bristles to stop reaching the inner flowers." CR>)
       (<VERB? RUB> <TELL "It bends against your glove in about the same way a finger would bend. You don't have to think it is alive to handle it carefully." CR>)>>

<ROUTINE VX-ANTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It tests airflow without touching the intake. The grey on it is dust from the living side, not particulate from the receiver." CR>)
       (<VERB? SEARCH> <TELL "The bottom edge has no lint at all. There was a dry check when only the ducts outside this room were cold." CR>)>>

<ROUTINE VX-SOUND-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The vane has no power and cannot have spun since the fan was switched out. Its own movement doesn't explain the sound passing it." CR>)
       (<VERB? LISTEN> <TELL "A burr comes through each time the coolant motor starts. Air moving between rooms isn't the same as a conversation." CR>)>>

<ROUTINE VX-BASTION-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Each suit nozzle closes its own seal when disconnected. The metal sleeve carries the date of the last integrity check." CR>)
       (<VERB? MOVE> <TELL "You release the latch just as far as the safety stop. It closes without a hiss, which is why the recorded voice can't be the room pressure failing." CR>)>>

<ROUTINE VX-CASE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The exposed edge has no trough or tear. The lab uses this to distinguish actual compression from an alarm's abstract reading." CR>)
       (<VERB? RUB> <TELL "A soft ring rolls under your thumb and comes back. The actual station seal recovered like this during the incident." CR>)>>

<ROUTINE VX-COUNTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Its forks engage the station wall. No memory reconstruction could change the impressions under the read head." CR>)
       (<VERB? READ>  <VX-READ-PRESSURE>)>>

<ROUTINE VX-VALVE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It can be pulled to a test notch, but not beyond. The second valve in the coolant well is the live isolation point." CR>)
       (<VERB? MOVE> <TELL "The testing cell draws clean air. The lever strikes a mark stamped with three signatures and a quip from Ivo about the fourth." CR>)>>

<ROUTINE VX-BREATH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The dates of four fit checks are printed on the plastic strip beside the mask." CR>)
       (<VERB? RUB> <TELL "The strip takes a smear from your glove. Beneath it someone wrote that Lena found the mask uncomfortable, on a date with no fifth test." CR>)>>

<ROUTINE VX-TRAP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The small bar latches over the access slot. It protects the pressure copy from accidental overwrite, not from anyone desperate to read it." CR>)
       (<VERB? PUSH>  <VX-OPEN-READBACK>)>>

<ROUTINE VX-BED-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A routine mark, not a name, is repeatedly sewn into the strap. Somebody repaired the pillow without taking it apart." CR>)
       (<VERB? LOOK-UNDER> <TELL "An older set of needle holes lies underneath. The repair didn't create the first occupant any more than it proved the last one." CR>)>>

<ROUTINE VX-WRITING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The plate carries a deep signature and one shallow tracer line. You can tell which physically pressed on it." CR>)
       (<VERB? READ> <TELL "The shallow line looks like Lena's to you. The longer you believe that, the stranger it is that there is no original on the plate." CR>)>>

<ROUTINE VX-SOUNDCLOTH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It is for hearing assessment, not pressure. There is no speaker in it, although the fabric has a little cavity round each ear." CR>)
       (<VERB? LISTEN> <TELL "You hear your own warm breath stop and start. Through the fabric it could easily sound like someone waiting to talk." CR>)>>

<ROUTINE VX-COINS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The glue has been put on carefully to leave the scratched side readable. Nothing holds it at the centre." CR>)
       (<VERB? RUB> <TELL "The marking runs too far to be an initial. It matches a deck and shift number: somebody was establishing when they were physically here." CR>)>>

<ROUTINE VX-MATTRESS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It records the shape of sleep and waking against the pressure record. All four rest blocks overlap once." CR>)
       (<VERB? READ> <TELL "You remember standing awake with Lena during that overlap. The chart doesn't accuse anyone; it only makes its repeated shape." CR>)>>

<ROUTINE VX-MARAWASH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Each quarter was used for a different hand. A note says to leave the empty ones folded when done." CR>)
       (<VERB? OPEN> <TELL "Four marks, and a thumbprint of your own across a fold. Someone was checking a past memory of having left a different pattern." CR>)>>

<ROUTINE VX-INSOCK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Hospital issue from stock carried in by Mara. Its toe sticks out where the cuff hasn't dried." CR>)
       (<VERB? RUB> <TELL "Your fingers fit in the toe. Whoever you remember tending here, the sock itself was made to fit any patient." CR>)>>

<ROUTINE VX-OUTLINE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The page uses dates, not names. Witnesses kept it outside the cabin so an observation wouldn't rely on the patient's report." CR>)
       (<VERB? READ>  <VX-READ-TALLY>)>>

<ROUTINE VX-STUTTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The test line ought to transmit one direction only. Heat has loosened a little solder from the plate." CR>)
       (<VERB? RUB> <TELL "Heat is retained on the route labelled RETURN. The reconstruction had at least one physical opportunity to become transmission." CR>)>>

<ROUTINE VX-EDGE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It has a front for the etched index and a rear for the information that must not be played." CR>)
       (<VERB? READ> <TELL "The etched marks show two offsets applied to one training phrase, not two separate recordings from two people." CR>)>>

<ROUTINE VX-DIAL2-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The screw drive changes which sample arrives first; it cannot add a sample where none is recorded." CR>)
       (<VERB? SPIN> <TELL "One little physical turn rearranges a response around a greeting. It would be easy to give the answer meaning you put there yourself." CR>)>>

<ROUTINE VX-TRIAL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The card is one sheet with two turns. A child has drawn an arrow away from the corner." CR>)
       (<VERB? READ> <TELL "The cue asks for a calm voice after the third blink. Whoever spoke it did not mean to tell a stranger that a hull had failed." CR>)>>

<ROUTINE VX-POCHE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The little winding detects returns; it does not make a signal. You would not power a rescue call through it." CR>)
       (<VERB? MOVE> <TELL "It releases as far as the safety stop. The opposite light drops twice, so an open decoder could still accept old repetitions." CR>)>>

<ROUTINE VX-MUTE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "One end goes to a dummy bridge, not to the power return. The braid was made for safely reading a casing, not a voice." CR>)
       (<VERB? MOVE>  <VX-SHUNT-READBACK>)>>

<ROUTINE VX-SHARD-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The strip contains separation marks, not the contained signal. Only the optical path could read it without opening the circuit." CR>)
       (<VERB? READ>  <VX-LOCK-WITNESS>)>>

<ROUTINE VX-MEMENTO-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "There is nothing to play in it. The numbering gave each plain description a separate paper identity." CR>)
       (<VERB? OPEN> <TELL "A note in Senn's hand says not machine record or patient voice, but 'The thing I most wanted to hear.' The top of the page has been clipped off." CR>)>>

<ROUTINE VX-WIND-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "This is a physical signal flag for a rescue ship. It can't be pulsed in the same band as the monitor." CR>)
       (<VERB? RUB> <TELL "The ribbon is cold and unmarked. A knotted part will be visible through a lens without anybody's electronics having to guess what it said." CR>)>>

<ROUTINE VX-CRANK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It puts a safety flag into the beam physically. It is not a substitute for pushing the actual rendezvous beacon in the cupola." CR>)
       (<VERB? SPIN> <TELL "The lowered blade opens up a white sector in the view. Whoever meets the station will see a clean patch before seeing a signal." CR>)>>

<ROUTINE VX-CARGO-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The saddle can hold a sealed archive without opening it. There is no induction coil in it." CR>)
       (<VERB? MOVE> <TELL "It slides into a protected groove. The archive could travel as material evidence without ever making a sound." CR>)>>

<ROUTINE VX-LATCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The shutter protects the clean cargo hold from test-loop signals. A mechanical flag shows which side is isolated." CR>)
       (<VERB? CLOSE>  <VX-SCREEN-HOLD>)>>

<ROUTINE VX-FLAG-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The first line is plain directions for accepting sealed cargo. It is not a description of what to expect to hear." CR>)
       (<VERB? READ> <TELL "A second line asks the custody officer to contact the physician before asking the crew to tell the story aloud." CR>)>>

<ROUTINE VX-LIBRAR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The punch stamps one line on the cargo tag. The station did not use it for ordinary letters." CR>)
       (<VERB? PUSH> <TELL "The clean tag comes out dated and blank except for an instruction: KEEP UNPLAYED. It could stay true even on a morning you remembered differently." CR>)>>

<ROUTINE VX-RISER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The catch releases a plain mechanical shortcut from the ladder to the medical side. It doesn't open the Cold Core interlock." CR>)
       (<VERB? MOVE>  <VX-OPEN-LADDER>)>>

<ROUTINE VX-VEST-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It has four signature holes. Beside them the line reads cargo accepted by hand." CR>)
       (<VERB? READ> <TELL "The spare line is neither a person slot nor an invitation to guess. Whatever you send may cross without somebody having to call it alive." CR>)>>

<ROUTINE VX-OBS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "This instrument recorded structure heat before the returning signal. It has no electrical pickup at all." CR>)
       (<VERB? SEARCH> <TELL "Its chart shows four periodic heat sources and a fifth very smooth region that only appears after processing. The smooth part isn't a body." CR>)>>

<ROUTINE VX-NUMBERS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The index assigns numbers to alterations and gives descriptions separate from claims of loss." CR>)
       (<VERB? READ> <TELL "The page bearing the fifth number is for a recovered voice test. It does not identify a living crew member or their absence." CR>)>>

<ROUTINE VX-SILVER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The exposed side is black except for a low pale line. It isn't hard to see one more body in the repeat dots where a shadow should be." CR>)
       (<VERB? RUB> <TELL "The dot pattern smears under your glove. Those marks arrived after development. The four standing marks under them stay clear." CR>)>>

<ROUTINE VX-STILE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The peg measures the opening for a cold packet. It would still admit too much heat if abandoned at its full possible travel." CR>)
       (<VERB? PUSH> <TELL "The latch stops at the old peg. The exposed beam never crosses the position of the packet." CR>)>>

<ROUTINE VX-ASH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The case contains paper, no components. You can read records of proof without using the instrument they refer to." CR>)
       (<VERB? OPEN> <TELL "The top slip says the archive may contain suffering; it does not say the archive may be played for convenience." CR>)>>

<ROUTINE VX-SHUTTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "This pin takes a rubbing of a passive surface. It can't make the optical read head transmit a signal." CR>)
       (<VERB? PUSH> <TELL "The pin presses a thin grey line into the carrier. Someone can hold an account without holding the machine it happened in." CR>)>>

<ROUTINE VX-GUARD-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "There is a scratch marking which way to face a sealed object. Every observer can check the same scratch by hand." CR>)
       (<VERB? RUB> <TELL "Under the dust there is a groove, then four short marks. Someone wanted the reading to be done together, not just repeated." CR>)>>

<ROUTINE VX-TRANSFER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It closes a paper proof around supporting slips. The press touches no wafer. What survives in this package need not be replayable." CR>)
       (<VERB? PUSH>  <VX-BIND-PROOF>)>>

<ROUTINE VX-ANNEX-CHOICES ()
 <COND
 (<EQUAL? ,HERE ,VX-LATTICE>
  <CHOICE "silent-vector.annex.lattice.examine" "Examine the joint card" "examine joint card" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.lattice.act" "Read the joint card" "read joint card" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.lattice.sw" "Go to Habitat Junction" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.lattice.east" "Go to Ceramic Yard" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.lattice.south" "Go to Switch Dressing" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-CERAM>
  <CHOICE "silent-vector.annex.ceram.examine" "Examine the ceramic sample" "examine ceramic sample" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.ceram.act" "Touch the ceramic sample" "touch ceramic sample" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.ceram.west" "Go to Thermal Lattice" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.ceram.north" "Go to Jig Loft" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SPOOLTURN>
  <CHOICE "silent-vector.annex.spoolturn.examine" "Examine the adjusting fork" "examine adjusting fork" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.spoolturn.act" "Turn the adjusting fork" "turn adjusting fork" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.spoolturn.south" "Go to Ceramic Yard" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.spoolturn.west" "Go to Tool Audit" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.spoolturn.north" "Go to Root Tray" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-STENCIL>
  <CHOICE "silent-vector.annex.stencil.examine" "Examine the audit stencil" "examine audit stencil" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.stencil.act" "Rub the audit stencil" "rub audit stencil" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.stencil.east" "Go to Jig Loft" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.stencil.west" "Go to Switch Dressing" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.stencil.south" "Go to Crop Record" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-MASK>
  <CHOICE "silent-vector.annex.mask.examine" "Examine the orange sleeve" "examine orange sleeve" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.mask.act" "Search the orange sleeve" "search orange sleeve" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.mask.east" "Go to Tool Audit" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mask.south" "Go to Balance Bay" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mask.north" "Go to Thermal Lattice" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SURVEYOR>
  <CHOICE "silent-vector.annex.surveyor.examine" "Examine the balance weight" "examine balance weight" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.surveyor.act" "Push the balance weight" "push balance weight" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.surveyor.north" "Go to Switch Dressing" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.surveyor.west" "Go to Fine Fittings" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-CLIPJOINT>
  <CHOICE "silent-vector.annex.clipjoint.examine" "Examine the insulating clip" "examine insulating clip" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.clipjoint.act" "Open the insulating clip" "open insulating clip" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.clipjoint.east" "Go to Balance Bay" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.clipjoint.north" "Go to Anchor Test" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.clipjoint.west" "Go to Air Plenum Lobby" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-TRIM>
  <CHOICE "silent-vector.annex.trim.examine" "Examine the motion pointer" "examine motion pointer" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.trim.act" "Read the motion pointer" "read motion pointer" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.trim.south" "Go to Fine Fittings" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.trim.north" "Go to Handwriting Booth" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-ROOTS>
  <CHOICE "silent-vector.annex.roots.examine" "Examine the root tray" "examine root tray" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.roots.act" "Touch the root tray" "touch root tray" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.roots.north" "Go to Galley" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.roots.west" "Go to Crop Record" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.roots.south" "Go to Jig Loft" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-CRESS>
  <CHOICE "silent-vector.annex.cress.examine" "Examine the crop card" "examine crop card" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.cress.act" "Read the crop card" "read crop card" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.cress.east" "Go to Root Tray" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.cress.south" "Go to Cradled Orchard" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.cress.north" "Go to Tool Audit" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SLEEVE>
  <CHOICE "silent-vector.annex.sleeve.examine" "Examine the graft sleeve" "examine graft sleeve" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.sleeve.act" "Rub the graft sleeve" "rub graft sleeve" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.sleeve.north" "Go to Crop Record" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.sleeve.east" "Go to Mist Manifold" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-MIST>
  <CHOICE "silent-vector.annex.mist.examine" "Examine the mist dial" "examine mist dial" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.mist.act" "Turn the mist dial" "turn mist dial" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.mist.west" "Go to Cradled Orchard" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mist.south" "Go to Dry Seed Vault" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mist.east" "Go to Plant Drain" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-FOODTAG>
  <CHOICE "silent-vector.annex.foodtag.examine" "Examine the seed seal" "examine seed seal" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.foodtag.act" "Look behind the seed seal" "look behind seed seal" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.foodtag.north" "Go to Mist Manifold" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.foodtag.east" "Go to Lunch Bench" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-TRAY>
  <CHOICE "silent-vector.annex.tray.examine" "Examine the rice tin" "examine rice tin" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.tray.act" "Open the rice tin" "open rice tin" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.tray.west" "Go to Dry Seed Vault" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.tray.north" "Go to Plant Drain" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.tray.east" "Go to Bored Ring" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SOIL>
  <CHOICE "silent-vector.annex.soil.examine" "Examine the float stem" "examine float stem" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.soil.act" "Push the float stem" "push float stem" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.soil.south" "Go to Lunch Bench" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.soil.east" "Go to Pollination Bench" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.soil.west" "Go to Mist Manifold" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-PERCH>
  <CHOICE "silent-vector.annex.perch.examine" "Examine the little brush" "examine little brush" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.perch.act" "Touch the little brush" "touch little brush" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.perch.west" "Go to Plant Drain" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.perch.east" "Go to Unpowered Duct" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.perch.north" "Go to First Rehearsal Berth" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-ANTER>
  <CHOICE "silent-vector.annex.anter.examine" "Examine the lint pad" "examine lint pad" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.anter.act" "Search the lint pad" "search lint pad" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.anter.south" "Go to Service Spine" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.anter.north" "Go to Unpowered Duct" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.anter.east" "Go to Fine Fittings" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.anter.west" "Go to Suit Service" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SOUND>
  <CHOICE "silent-vector.annex.sound.examine" "Examine the unpowered vane" "examine unpowered vane" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.sound.act" "Listen to the unpowered vane" "listen to unpowered vane" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.sound.south" "Go to Air Plenum Lobby" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.sound.east" "Go to Suit Service" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.sound.west" "Go to Pollination Bench" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-BASTION>
  <CHOICE "silent-vector.annex.bastion.examine" "Examine the umbilical nozzle" "examine umbilical nozzle" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.bastion.act" "Pull the umbilical nozzle" "pull umbilical nozzle" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.bastion.west" "Go to Unpowered Duct" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.bastion.north" "Go to Seal Laboratory" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.bastion.east" "Go to Air Plenum Lobby" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-CASE>
  <CHOICE "silent-vector.annex.case.examine" "Examine the reference gasket" "examine reference gasket" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.case.act" "Touch the reference gasket" "touch reference gasket" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.case.south" "Go to Suit Service" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.case.west" "Go to Pressure Recorder" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.case.east" "Go to Dry Manifold" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-COUNTER>
  <CHOICE "silent-vector.annex.counter.examine" "Examine the mechanical counter" "examine mechanical counter" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.counter.act" "Read the mechanical counter" "read mechanical counter" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.counter.east" "Go to Seal Laboratory" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.counter.north" "Go to Dry Manifold" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.counter.west" "Go to Return Test Booth" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-VALVE>
  <CHOICE "silent-vector.annex.valve.examine" "Examine the drain lever" "examine drain lever" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.valve.act" "Pull the drain lever" "pull drain lever" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.valve.south" "Go to Pressure Recorder" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.valve.east" "Go to Mask Shelf" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.valve.west" "Go to Seal Laboratory" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-BREATH>
  <CHOICE "silent-vector.annex.breath.examine" "Examine the breathing mask" "examine breathing mask" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.breath.act" "Rub the breathing mask" "rub breathing mask" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.breath.west" "Go to Dry Manifold" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.breath.east" "Go to Pressure Hatch Step" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.breath.north" "Go to Med Prep Alcove" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-TRAP>
  <CHOICE "silent-vector.annex.trap.examine" "Examine the interlock bar" "examine interlock bar" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.trap.act" "Push the interlock bar" "push interlock bar" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.trap.west" "Go to Mask Shelf" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (,VX-READBACK-OPEN <CHOICE "silent-vector.annex.trap.north" "Go to Time Base" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>)
 (<EQUAL? ,HERE ,VX-BED>
  <CHOICE "silent-vector.annex.bed.examine" "Examine the stitched strip" "examine stitched strip" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.bed.act" "Look under the stitched strip" "look under stitched strip" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.bed.west" "Go to Clinic" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.bed.east" "Go to Handwriting Booth" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.bed.south" "Go to Pollination Bench" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.bed.north" "Go to Sleep Chart Room" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-WRITING>
  <CHOICE "silent-vector.annex.writing.examine" "Examine the signature plate" "examine signature plate" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.writing.act" "Read the signature plate" "read signature plate" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.writing.west" "Go to First Rehearsal Berth" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.writing.north" "Go to Padded Locker" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.writing.south" "Go to Anchor Test" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.writing.east" "Go to Loss Index" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SOUNDCLOTH>
  <CHOICE "silent-vector.annex.soundcloth.examine" "Examine the padded hood" "examine padded hood" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.soundcloth.act" "Listen to the padded hood" "listen to padded hood" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.soundcloth.south" "Go to Handwriting Booth" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.soundcloth.east" "Go to Collector's Wall" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-COINS>
  <CHOICE "silent-vector.annex.coins.examine" "Examine the scratched coin" "examine scratched coin" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.coins.act" "Rub the scratched coin" "rub scratched coin" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.coins.west" "Go to Padded Locker" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.coins.south" "Go to Sleep Chart Room" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.coins.east" "Go to Readback Niche" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-MATTRESS>
  <CHOICE "silent-vector.annex.mattress.examine" "Examine the sleep chart" "examine sleep chart" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.mattress.act" "Read the sleep chart" "read sleep chart" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.mattress.north" "Go to Collector's Wall" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mattress.east" "Go to Med Prep Alcove" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mattress.south" "Go to First Rehearsal Berth" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-MARAWASH>
  <CHOICE "silent-vector.annex.marawash.examine" "Examine the dated blotter" "examine dated blotter" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.marawash.act" "Open the dated blotter" "open dated blotter" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.marawash.west" "Go to Sleep Chart Room" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.marawash.north" "Go to Under the Ward" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.marawash.south" "Go to Mask Shelf" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-INSOCK>
  <CHOICE "silent-vector.annex.insock.examine" "Examine the patient sock" "examine patient sock" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.insock.act" "Touch the patient sock" "touch patient sock" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.insock.south" "Go to Med Prep Alcove" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.insock.east" "Go to Observation Seat" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-OUTLINE>
  <CHOICE "silent-vector.annex.outline.examine" "Examine the observation tally" "examine observation tally" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.outline.act" "Read the observation tally" "read observation tally" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.outline.west" "Go to Under the Ward" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (,VX-LADDER-OPEN <CHOICE "silent-vector.annex.outline.south" "Go to Unpowered Ladder" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>)
 (<EQUAL? ,HERE ,VX-STUTTER>
  <CHOICE "silent-vector.annex.stutter.examine" "Examine the cutback diode" "examine cutback diode" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.stutter.act" "Touch the cutback diode" "touch cutback diode" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.stutter.west" "Go to Receive Relay" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.stutter.north" "Go to Foil Reader" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.stutter.east" "Go to Pressure Recorder" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-EDGE>
  <CHOICE "silent-vector.annex.edge.examine" "Examine the foil cassette" "examine foil cassette" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.edge.act" "Read the foil cassette" "read foil cassette" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.edge.south" "Go to Return Test Booth" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.edge.east" "Go to Time Base" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.edge.north" "Go to Manual Signal Reach" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-DIAL2>
  <CHOICE "silent-vector.annex.dial2.examine" "Examine the phase dial" "examine phase dial" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.dial2.act" "Turn the phase dial" "turn phase dial" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.dial2.west" "Go to Foil Reader" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.dial2.east" "Go to Training Haul" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (,VX-READBACK-OPEN <CHOICE "silent-vector.annex.dial2.south" "Go to Pressure Hatch Step" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>
  <CHOICE "silent-vector.annex.dial2.north" "Go to Shield Bench" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-TRIAL>
  <CHOICE "silent-vector.annex.trial.examine" "Examine the hinged cue card" "examine hinged cue card" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.trial.act" "Read the hinged cue card" "read hinged cue card" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.trial.west" "Go to Time Base" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.trial.south" "Go to Pickup Drawer" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-POCHE>
  <CHOICE "silent-vector.annex.poche.examine" "Examine the passive pickup" "examine passive pickup" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.poche.act" "Pull the passive pickup" "pull passive pickup" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.poche.north" "Go to Training Haul" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.poche.east" "Go to Shield Bench" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-MUTE>
  <CHOICE "silent-vector.annex.mute.examine" "Examine the grounding braid" "examine grounding braid" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.mute.act" "Pull the grounding braid" "pull grounding braid" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.mute.west" "Go to Pickup Drawer" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mute.north" "Go to Readback Niche" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mute.ne" "Go to Bored Ring" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mute.south" "Go to Time Base" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SHARD>
  <CHOICE "silent-vector.annex.shard.examine" "Examine the readback strip" "examine readback strip" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.shard.act" "Read the readback strip" "read readback strip" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.shard.south" "Go to Shield Bench" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.shard.east" "Go to Envelope Test" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.shard.west" "Go to Collector's Wall" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.shard.ne" "Go to Capsule Rack" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-MEMENTO>
  <CHOICE "silent-vector.annex.memento.examine" "Examine the numbered envelope" "examine numbered envelope" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.memento.act" "Open the numbered envelope" "open numbered envelope" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.memento.west" "Go to Readback Niche" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.memento.south" "Go to Passive Evidence Press" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-WIND>
  <CHOICE "silent-vector.annex.wind.examine" "Examine the signal ribbon" "examine signal ribbon" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.wind.act" "Touch the signal ribbon" "touch signal ribbon" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.wind.down" "Go to Launch Cupola" "down" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.wind.north" "Go to Beacon Winch" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.wind.south" "Go to Foil Reader" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-CRANK>
  <CHOICE "silent-vector.annex.crank.examine" "Examine the hand crank" "examine hand crank" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.crank.act" "Turn the hand crank" "turn hand crank" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.crank.south" "Go to Manual Signal Reach" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.crank.east" "Go to Capsule Rack" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-CARGO>
  <CHOICE "silent-vector.annex.cargo.examine" "Examine the retaining collar" "examine retaining collar" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.cargo.act" "Pull the retaining collar" "pull retaining collar" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.cargo.west" "Go to Beacon Winch" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.cargo.south" "Go to Cargo Console" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.cargo.sw" "Go to Readback Niche" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.cargo.north" "Go to Transfer Vestibule" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-LATCH>
  <CHOICE "silent-vector.annex.latch.examine" "Examine the cargo shutter" "examine cargo shutter" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.latch.act" "Close the cargo shutter" "close cargo shutter" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.latch.north" "Go to Capsule Rack" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.latch.east" "Go to Write-only Shelf" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.latch.south" "Go to Isolated Storage" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-FLAG>
  <CHOICE "silent-vector.annex.flag.examine" "Examine the transfer card" "examine transfer card" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.flag.act" "Read the transfer card" "read transfer card" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.flag.west" "Go to Cargo Console" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.flag.north" "Go to Stores Flagging" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-LIBRAR>
  <CHOICE "silent-vector.annex.librar.examine" "Examine the stores punch" "examine stores punch" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.librar.act" "Push the stores punch" "push stores punch" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.librar.south" "Go to Write-only Shelf" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.librar.east" "Go to Unpowered Ladder" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-RISER>
  <CHOICE "silent-vector.annex.riser.examine" "Examine the safety catch" "examine safety catch" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.riser.act" "Pull the safety catch" "pull safety catch" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.riser.west" "Go to Stores Flagging" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.riser.south" "Go to Transfer Vestibule" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (,VX-LADDER-OPEN <CHOICE "silent-vector.annex.riser.north" "Go to Observation Seat" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>)
 (<EQUAL? ,HERE ,VX-VEST>
  <CHOICE "silent-vector.annex.vest.examine" "Examine the manifest plate" "examine manifest plate" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.vest.act" "Read the manifest plate" "read manifest plate" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.vest.north" "Go to Unpowered Ladder" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.vest.south" "Go to Capsule Rack" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.vest.east" "Go to Passive Evidence Press" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-OBS>
  <CHOICE "silent-vector.annex.obs.examine" "Examine the witness cylinder" "examine witness cylinder" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.obs.act" "Search the witness cylinder" "search witness cylinder" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.obs.south" "Go to Physical Archive" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.obs.north" "Go to Loss Index" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.obs.west" "Go to Lunch Bench" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.obs.sw" "Go to Shield Bench" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.obs.east" "Go to Calibration Gate" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-NUMBERS>
  <CHOICE "silent-vector.annex.numbers.examine" "Examine the accession fold" "examine accession fold" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.numbers.act" "Read the accession fold" "read accession fold" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.numbers.south" "Go to Bored Ring" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.numbers.east" "Go to Photo Dark" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.numbers.west" "Go to Handwriting Booth" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SILVER>
  <CHOICE "silent-vector.annex.silver.examine" "Examine the silver print" "examine silver print" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.silver.act" "Rub the silver print" "rub silver print" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.silver.west" "Go to Loss Index" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.silver.south" "Go to Calibration Gate" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-STILE>
  <CHOICE "silent-vector.annex.stile.examine" "Examine the calibration latch" "examine calibration latch" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.stile.act" "Push the calibration latch" "push calibration latch" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.stile.north" "Go to Photo Dark" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.stile.east" "Go to Isolated Storage" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.stile.west" "Go to Bored Ring" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-ASH>
  <CHOICE "silent-vector.annex.ash.examine" "Examine the insulated tin" "examine insulated tin" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.ash.act" "Open the insulated tin" "open insulated tin" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.ash.west" "Go to Calibration Gate" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.ash.south" "Go to Record Cut" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.ash.north" "Go to Cargo Console" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SHUTTER>
  <CHOICE "silent-vector.annex.shutter.examine" "Examine the write pin" "examine write pin" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.shutter.act" "Push the write pin" "push write pin" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.shutter.north" "Go to Isolated Storage" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.shutter.east" "Go to Opposite Observation" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.shutter.west" "Go to Passive Evidence Press" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-GUARD>
  <CHOICE "silent-vector.annex.guard.examine" "Examine the evidence shelf" "examine evidence shelf" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.guard.act" "Touch the evidence shelf" "touch evidence shelf" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.guard.west" "Go to Record Cut" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.guard.north" "Go to Passive Evidence Press" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-TRANSFER>
  <CHOICE "silent-vector.annex.transfer.examine" "Examine the packet press" "examine packet press" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.transfer.act" "Push the packet press" "push packet press" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.transfer.south" "Go to Opposite Observation" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.transfer.north" "Go to Envelope Test" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.transfer.west" "Go to Transfer Vestibule" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.transfer.east" "Go to Record Cut" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>
 <RFALSE>>
