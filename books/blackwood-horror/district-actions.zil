<GLOBAL BH-COPY <>>
<GLOBAL BH-CORROBORATED <>>
<GLOBAL BH-DISPATCH <>>
<GLOBAL BH-NEGATIVE <>>
<GLOBAL BH-PUBLIC <>>

<ROUTINE BH-TICKET-LODGE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The rail has been polished where hundreds of coins would pass over it. One letter remains dark." CR> <RTRUE>)
       (<VERB? RUB>
        <TELL "Under the grime you make out EXIT, not ENTRY. This was where people waited to leave." CR> <RTRUE>)>>

<ROUTINE BH-VEHICLE-WASH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The sloping base of the trough ends in a seam that will lift." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "You lever the seam with a thumb. Beneath it, a stamped metal label records the transfer van as unloaded on the very night its travel sheet says loaded." CR> <RTRUE>)>>

<ROUTINE BH-COVERED-WALK-PROP-F ()
 <COND (<EQUAL? ,PRSO ,BH-COVERED-WALK-PROP>
        <COND (<VERB? EXAMINE>
               <TELL "The hood swung forward to keep rain off the ticket checker. It can be drawn clear. The red lining is thick enough to muffle a bell." CR>)
              (<VERB? LOOK-INSIDE LOOK-UNDER SEARCH>
               <TELL "Nell's name is stitched inside between two little red knots" ,PERIOD>)
              (<VERB? MOVE TAKE>
               <COND (<HELD? ,BH-COVERED-WALK-PROP>
                      <TELL "You've already got the hood." CR>)
                     (<IN? ,BH-COVERED-WALK-PROP ,BH-BOUNDARY-BELL-PROP>
                      <COND (<ITAKE>
                             <TELL "You pull the hood free. The branch taps the clapper again, faint as a spoon against a cup." CR>)>)
                     (<ITAKE>
                      <TELL "The fabric comes away in one piece. It is lined in bright red and bears a sewn name: Nell. Somebody made a cheerful thing for a place no one liked." CR>)>
               <RTRUE>)>)>>

<ROUTINE BH-WAITING-SHELTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "One end of the front bench has been carved with a shallow cup just large enough for a walking stick." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "The edge has been rounded and carefully sanded. The same little cup has been made in the other bench. The seats were adapted by someone who expected a patient to use them again." CR> <RTRUE>)>>

<ROUTINE BH-LAMP-NICHE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The lantern has a thumb catch where fresh wick could be fed through." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "A punched ticket is bent around the thumb catch. Its number is 189. Someone kept the return half instead of burning it." CR> <RTRUE>)>>

<ROUTINE BH-STILE-YARD-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The counter records transfers, not admissions. Three figures have been punched in by hand." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "The last three marks show two arrivals and no release. Another reader has scratched an arrow toward the porter's dispatch book." CR> <RTRUE>)>>

<ROUTINE BH-PORTER-S-BOOTH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The left columns are times. Next to them someone has sketched where the vans waited." CR> <RTRUE>)
       (<VERB? READ>
        <COND (T <SETG BH-DISPATCH T> <TELL "The porter recorded the patient at the wash until midnight. The director's copy says the van was a mile away by eleven." CR>)> <RTRUE>)>>

<ROUTINE BH-STABLE-STORE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "This tag says HOLD FOR SISTER. One corner bears a triangle impressed by a tracing press." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,BH-STABLE-STORE-PROP ,WINNER>>>
        <TELL "The tag shifts in the light. This side was worn on a jacket, rather than nailed to the lodge door." CR> <RFALSE>)>>

<ROUTINE BH-BOUNDARY-BELL-DESC (CTX)
 <COND (<EQUAL? .CTX ,M-OBJDESC>
        <TELL "Buddleia has grown into the mouth of " THE ,BH-BOUNDARY-BELL-PROP ". ">
        <COND (<IN? ,BH-COVERED-WALK-PROP ,BH-BOUNDARY-BELL-PROP>
               <TELL "A strip of red lining shows where the canvas hood cushions the clapper" ,PERIOD>)
              (T <TELL "Its longest branch brushes the clapper in the wind" ,PERIOD>)>)
       (T <RFALSE>)>>

;"Our dispatcher calls the container of PRSO without an M-CONT argument.
  The hood is still visible and removable; its folded lining is not inspectable
  as a pocket until the player frees it."
<ROUTINE BH-BOUNDARY-BELL-CONT ()
 <COND (<AND <EQUAL? ,PRSO ,BH-COVERED-WALK-PROP>
             <IN? ,PRSO ,BH-BOUNDARY-BELL-PROP>
             <VERB? LOOK-INSIDE LOOK-UNDER SEARCH>>
        <TELL "The hood is folded tight around the clapper. Pull it free if you want to look underneath" ,PERIOD>)
       (T <RFALSE>)>>

<ROUTINE BH-BOUNDARY-BELL-PROP-F ()
 <COND (<AND <EQUAL? ,PRSI ,BH-BOUNDARY-BELL-PROP> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,BH-COVERED-WALK-PROP>>
               <TELL "You need something soft enough to wrap around the clapper." CR>)
              (<IN? ,BH-COVERED-WALK-PROP ,BH-BOUNDARY-BELL-PROP>
               <TELL "The hood is already wrapped around the clapper." CR>)
              (<NOT <HELD? ,BH-COVERED-WALK-PROP>>
               <TELL "You'll need to pick up the hood first." CR>)
              (T <MOVE ,BH-COVERED-WALK-PROP ,BH-BOUNDARY-BELL-PROP>
                 <TELL "You fold the hood around the clapper. The branch still moves, but the bell can't ring." CR>)>
        <RTRUE>)
       (<EQUAL? ,PRSO ,BH-BOUNDARY-BELL-PROP>
        <COND (<VERB? EXAMINE>
               <TELL "The bell hangs over the last stretch of wall. The tongue is barely clear of the budding branch. ">
               <COND (<IN? ,BH-COVERED-WALK-PROP ,BH-BOUNDARY-BELL-PROP>
                      <TELL "The hood is tucked between the tongue and the rim." CR>)
                     (T <TELL "A fold of thick cloth between the tongue and the rim would keep them from touching." CR>)>)
              (<VERB? LISTEN>
               <COND (<IN? ,BH-COVERED-WALK-PROP ,BH-BOUNDARY-BELL-PROP>
                      <TELL "With the bell muffled, you hear three small knocks from below the wall. Then a child's voice, too low to make out. The pause after it is long enough for someone to answer." CR>)
                     (T <TELL "Two soft ringing strokes carry inland. You hear nothing back. Perhaps the tree has been calling with that bell for years." CR>)>)>)>>

<ROUTINE BH-WOOD-PILE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The bottom block was cut from the old gatepost; a different stain appears at one edge." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "You shift the block. On the cut end is a check mark and the same triangle printed on the admissions slip. It was a muster symbol, not a surname." CR> <RTRUE>)>>

<ROUTINE BH-LAUNDRY-PORCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The peg is bent toward the passage to the sewing room." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "It comes away in your fingers and leaves a comma of clean brass. The point that looked broken is a throat for a removable work tag." CR> <RTRUE>)>>

<ROUTINE BH-DYE-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The green deposit has formed around a dry bloom of leaves, not the ring the dye would have made." CR> <RTRUE>)
       (<VERB? SMELL>
        <TELL "It smells of crushed stems. Someone used a dye vat to hide a pot they had been growing." CR> <RTRUE>)>>

<ROUTINE BH-SEWING-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The wooden frame holds a strip of patient labels, each one long enough for a name." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "Under the blank tab lie two pinholes and the stencil for a new label. A strip for Patient 189 was stitched here while another name still stood beneath it." CR> <RTRUE>)>>

<ROUTINE BH-PRESS-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The press accepts a removable departure token against one nicked corner. You could mark a copy without using the original ledger." CR> <RTRUE>)
       (<VERB? PUSH>
        <COND (,BH-COPY <TELL "Your copy is already marked: HOLD PENDING A SECOND SIGNATURE." CR>) (<NOT <AND ,BH-DISPATCH <IN? ,BH-STABLE-STORE-PROP ,WINNER>>> <TELL "The stamp could mean several things. Find the porter’s entry and bring the departure token from the stable store." CR>) (T <SETG BH-COPY T> <TELL "The tag fits the nick in the press. A clean impression comes out. The triangle stood for hold pending a second signature, not discharged." CR>)> <RTRUE>)>>

<ROUTINE BH-IRONING-BAY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The wool side was turned out, though nothing about it would help a press." CR> <RTRUE>)
       (<VERB? RUB>
        <TELL "A grease mark becomes letters when rubbed: ASK VALE. A worker left instructions a letter at a time and sent the cloth to the ward." CR> <RTRUE>)>>

<ROUTINE BH-REPAIR-ALCOVE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A little bag was stitched onto the back of the cushion so it could be unpicked without ruining the seat." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "You lift the seam just far enough to see the corner of a hospital visiting pass. A second name has been written on it in a different hand." CR> <RTRUE>)>>

<ROUTINE BH-SOAP-VAULT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The mould is made of heavy iron. Its lozenge stamp is missing one point." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "It lifts half an inch and the water runs. On its underside, small initials line up with the two marks in the visiting pass." CR> <RTRUE>)>>

<ROUTINE BH-BUTTON-SHOP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The button has been flattened to fit beneath a tight sleeve. It has two incised lines, like a split V." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,BH-BUTTON-SHOP-PROP ,WINNER>>>
        <TELL "The flattened face still holds a scrap of Vale's blue thread." CR> <RFALSE>)>>

<ROUTINE BH-DRYING-RIG-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It is a copy of the release tally, made before the original was filed." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "The original tells the complete number of people who should have gone home. The later ledger is four names short." CR> <RTRUE>)>>

<ROUTINE BH-LOCKERS-LANDING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "One corner is bent for prying. A thread from the groove runs into the crease." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "The flat tin that kept the panel from closing has kept its note dry: do not burn the names, even if he asks." CR> <RTRUE>)>>

<ROUTINE BH-EXAMINATION-ANNEX-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The lamp hood has a scale, but no bulb. The numbers mark distance from a face." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "One notch illuminates a blind panel. Behind it the board bears ordinary visual-test letters, not the names heard on the treatment records." CR> <RTRUE>)>>

<ROUTINE BH-HEARING-CORRIDOR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The tube branches just before a sound trap built into the stair wall." CR> <RTRUE>)
       (<VERB? LISTEN>
        <TELL "The straight branch carries rain. In the echo branch, somebody taps the three measured bars of a night watchman's round." CR> <RTRUE>)>>

<ROUTINE BH-LENS-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The lens has two small stops. A pull on the fitted hood uncovers a line of primer." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "The focused line is an arrow, and its tip lies below the drawn eye. The apparatus was set to watch the door, not the person in the chair." CR> <RTRUE>)>>

<ROUTINE BH-PROOF-CHAMBER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The head rest has been patched with a gentle layer of felt to meet someone smaller than the clamp." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "You lift it. The fresh strip of felt covers an ink-stamped sealer's mark. The equipment was modified after it was inspected." CR> <RTRUE>)>>

<ROUTINE BH-NEGATIVE-STORE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A wide interlock is meant to let one drawer open while keeping the others shut." CR> <RTRUE>)
       (<VERB? OPEN>
        <COND (T <SETG BH-NEGATIVE T> <TELL "A small frame has stuck to the runner: it shows a man leaning through the return doorway after the staff stopped recording." CR>)> <RTRUE>)>>

<ROUTINE BH-FILM-BATH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The little stirrer only reaches one side of the tray. Several scratches stop short of the end." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "A single stroke folds into a V. This tray kept tests separated by the staff member who was actually present." CR> <RTRUE>)>>

<ROUTINE BH-TRACE-ALCOVE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The board is hinged between the poured floor and the older wall. The small curve in pencil survives where the paper was tucked." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "It opens on a blind space just wide enough for a witness's hand and a pencil. Someone accustomed to not being seen built this." CR> <RTRUE>)>>

<ROUTINE BH-STILL-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The scale is marked twice, once in degrees and again in elapsed breaths." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "The last warm reading was written after the patient's file says they stopped breathing. The new number is written by the same hand." CR> <RTRUE>)>>

<ROUTINE BH-TANG-LANDING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The coil is stretched just tight enough to respond to a light knock." CR> <RTRUE>)
       (<VERB? KNOCK>
        <TELL "One strike makes the low note on Vale's recording. The second rises as the air leaves it. The witness signal was audible outside the treatment room." CR> <RTRUE>)>>

<ROUTINE BH-SEALED-RECORDS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A proof is filed loose without its carrier. The slanted tear would match an old photograph." CR> <RTRUE>)
       (<VERB? SEARCH>
        <COND (,BH-CORROBORATED <TELL "The film and vellum match. You have a second record of the return doorway." CR>) (<NOT ,BH-NEGATIVE> <TELL "The torn edge is only half an image. Open the negative drawer in the film stores to find the other half." CR>) (T <SETG BH-CORROBORATED T> <TELL "You bring the film proof up into the opening. The shadow in the return doorway belongs to the man who claimed to be on the discharge van." CR>)> <RTRUE>)>>

<ROUTINE BH-SUNDIAL-WALK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The dial plate rotates on a small brass pin. There are no graduated hours." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "Turned toward the broken side of the wall, it points up the path to the night shelter. This was a direction marker, not a clock." CR> <RTRUE>)>>

<ROUTINE BH-CLOISTER-SEAT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Most chalk would wipe straight off. This line is protected below the rounded edge." CR> <RTRUE>)
       (<VERB? RUB>
        <TELL "A readable line says give me ten more minutes. Someone added one more tally after the sentence stops." CR> <RTRUE>)>>

<ROUTINE BH-SEED-HOUSE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The half lid covers the dry end of the tray. A folded sleeve catches in its closing lip." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "In the sleeve are instructions for starting sweet peas outside the garden wall. The paper leaves room for a new address." CR> <RTRUE>)>>

<ROUTINE BH-RAIN-COURT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The chain is knotted at a height that can be reached with a short arm." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "The lower fountain pipe rings once. The bell there answers so lightly that the last drop can be heard." CR> <RTRUE>)>>

<ROUTINE BH-LETTER-BENCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A room number appears where the return address should be. Only a patient's initials were allowed on the outer face." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,BH-LETTER-BENCH-PROP ,WINNER>>>
        <TELL "The top edge of the envelope is already slit. A small sketch of the sundial was meant as a map to the shelter." CR> <RFALSE>)>>

<ROUTINE BH-EVENING-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The little ceramic holder has two handles to let it be passed without touching hot metal." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "The handles are cold. You can see where both sides of the holder have been repaired and smoothed by different hands." CR> <RTRUE>)>>

<ROUTINE BH-NIGHT-SHELTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Most entries are only first names. The holes in the lower margin are meant for a release copy." CR> <RTRUE>)
       (<VERB? READ>
        <COND (,BH-PUBLIC <TELL "Your copy is lodged where a visitor will see it before signing." CR>) (<NOT <AND ,BH-COPY ,BH-CORROBORATED>> <TELL "Vale wanted two independent records kept together. Use the tracing press with the departure tag and compare the film against the vellum sleeve before leaving a copy." CR>) (T <SETG BH-PUBLIC T> <TELL "After the last date the other names stop, but somebody has fitted two blank pages. You put the marked copy where people will see it, not behind a locked door." CR>)> <RTRUE>)>>

<ROUTINE BH-CHAPEL-PATH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The knot is split so that one side can be opened without disturbing the other." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "The dark wing is visible beyond the lifted line. Enough people carried things out this way that the grass remains worn even after the paths vanished." CR> <RTRUE>)>>

<ROUTINE BH-TIN-SHED-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A heavy little pin has held the latch crooked. It would lift if pulled toward the outer rim." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "The pin comes away with a string loop. The person who last set it up made it easy to operate in mittens." CR> <RTRUE>)>>

<ROUTINE BH-BACK-WALL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Fingerprints on the brace cover only the middle strip, not the nails." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "Someone has cut a handhole on the outside. Anyone who could climb the wall was meant to be able to help the next person over it." CR> <RTRUE>)>>

<ROUTINE BH-DISTRICT-CHOICES ()
 <COND
  (<EQUAL? ,HERE ,BH-TICKET-LODGE>
   <CHOICE "bh-ticket-lodge.observe" "Examine the brass rail" "examine brass rail" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-ticket-lodge.act" "Rub the brass rail" "rub brass rail" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-ticket-lodge.east" "Go east to Vehicle Wash" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-ticket-lodge.south" "Go south to Waiting Shelter" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-ticket-lodge.north" "Go north to Sanitarium Gate" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-VEHICLE-WASH>
   <CHOICE "bh-vehicle-wash.observe" "Examine the metal trough" "examine metal trough" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-vehicle-wash.act" "Search the metal trough" "search metal trough" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-vehicle-wash.west" "Go west to Ticket Lodge" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-vehicle-wash.east" "Go east to Covered Walk" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-vehicle-wash.south" "Go south to Lamp Niche" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-COVERED-WALK>
   <COND (<IN? ,BH-COVERED-WALK-PROP ,BH-COVERED-WALK>
          <CHOICE "bh-covered-walk.observe" "Examine the canvas hood" "examine canvas hood" ,CHOICE-INVESTIGATE 72>
          <CHOICE "bh-covered-walk.act" "Pull the canvas hood off the hook" "pull canvas hood" ,CHOICE-PROGRESS 85>)>
   <CHOICE "bh-covered-walk.west" "Go west to Vehicle Wash" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-covered-walk.south" "Go south to Stile Yard" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-WAITING-SHELTER>
   <CHOICE "bh-waiting-shelter.observe" "Examine the oak bench" "examine oak bench" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-waiting-shelter.act" "Feel the oak bench" "touch oak bench" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-waiting-shelter.east" "Go east to Lamp Niche" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-waiting-shelter.north" "Go north to Ticket Lodge" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-waiting-shelter.south" "Go south to Porter's Booth" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-LAMP-NICHE>
   <CHOICE "bh-lamp-niche.observe" "Examine the glass lantern" "examine glass lantern" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-lamp-niche.act" "Open the glass lantern" "open glass lantern" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-lamp-niche.west" "Go west to Waiting Shelter" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-lamp-niche.east" "Go east to Stile Yard" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-lamp-niche.north" "Go north to Vehicle Wash" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-STILE-YARD>
   <CHOICE "bh-stile-yard.observe" "Examine the iron counter" "examine iron counter" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-stile-yard.act" "Read the iron counter" "read iron counter" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-stile-yard.west" "Go west to Lamp Niche" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-stile-yard.north" "Go north to Covered Walk" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-stile-yard.south" "Go south to Boundary Bell" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-PORTER-S-BOOTH>
   <CHOICE "bh-porter-s-booth.observe" "Examine the small book" "examine small book" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-porter-s-booth.act" "Read the small book" "read small book" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-porter-s-booth.east" "Go east to Stable Store" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-porter-s-booth.north" "Go north to Waiting Shelter" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-porter-s-booth.south" "Go south to Wood Pile" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-STABLE-STORE>
   <COND (<IN? ,BH-STABLE-STORE-PROP ,HERE>
   <CHOICE "bh-stable-store.observe" "Examine the iron tag" "examine iron tag" ,CHOICE-INVESTIGATE 72>
          )>
   <COND (<IN? ,BH-STABLE-STORE-PROP ,HERE>
   <CHOICE "bh-stable-store.act" "Take the iron tag" "take iron tag" ,CHOICE-PROGRESS 85>
          )>
   <CHOICE "bh-stable-store.west" "Go west to Porter's Booth" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-stable-store.east" "Go east to Boundary Bell" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-stable-store.down" "Go down to Sewing Room" "down" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-BOUNDARY-BELL>
   <CHOICE "bh-boundary-bell.observe" "Examine the boundary bell" "examine boundary bell" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-boundary-bell.act" "Listen to the boundary bell" "listen to boundary bell" ,CHOICE-PROGRESS 85>
   <COND (<IN? ,BH-COVERED-WALK-PROP ,BH-BOUNDARY-BELL-PROP>
          <CHOICE "bh-boundary-bell.unmuffle" "Take the hood off the bell" "take canvas hood" ,CHOICE-INTERACT 71>)
         (<HELD? ,BH-COVERED-WALK-PROP>
          <CHOICE "bh-boundary-bell.muffle" "Muffle the bell with the canvas hood" "put canvas hood on boundary bell" ,CHOICE-INTERACT 71>)>
   <CHOICE "bh-boundary-bell.west" "Go west to Stable Store" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-boundary-bell.north" "Go north to Stile Yard" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-boundary-bell.ne" "Go northeast to Wood Pile" "ne" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-WOOD-PILE>
   <CHOICE "bh-wood-pile.observe" "Examine the wooden block" "examine wooden block" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-wood-pile.act" "Move the wooden block" "move wooden block" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-wood-pile.north" "Go north to Porter's Booth" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-wood-pile.sw" "Go southwest to Boundary Bell" "sw" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-wood-pile.down" "Go down to Back Wall" "down" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-LAUNDRY-PORCH>
   <CHOICE "bh-laundry-porch.observe" "Examine the bent peg" "examine bent peg" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-laundry-porch.act" "Feel the bent peg" "touch bent peg" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-laundry-porch.east" "Go east to Dye Room" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-laundry-porch.south" "Go south to Press Room" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-laundry-porch.down" "Go down to Staff Quarters" "down" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-DYE-ROOM>
   <CHOICE "bh-dye-room.observe" "Examine the green vat" "examine green vat" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-dye-room.act" "Smell the green vat" "smell green vat" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-dye-room.west" "Go west to Laundry Porch" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-dye-room.east" "Go east to Sewing Room" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-SEWING-ROOM>
   <CHOICE "bh-sewing-room.observe" "Examine the wooden frame" "examine wooden frame" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-sewing-room.act" "Search the wooden frame" "search wooden frame" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-sewing-room.west" "Go west to Dye Room" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-sewing-room.south" "Go south to Repair Alcove" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-sewing-room.up" "Go up to Stable Store" "up" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-PRESS-ROOM>
   <CHOICE "bh-press-room.observe" "Examine the narrow press" "examine narrow press" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-press-room.act" "Push the narrow press" "push narrow press" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-press-room.east" "Go east to Ironing Bay" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-press-room.north" "Go north to Laundry Porch" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-press-room.south" "Go south to Soap Vault" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-IRONING-BAY>
   <CHOICE "bh-ironing-bay.observe" "Examine the white cloth" "examine white cloth" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-ironing-bay.act" "Rub the white cloth" "rub white cloth" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-ironing-bay.west" "Go west to Press Room" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-ironing-bay.east" "Go east to Repair Alcove" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-ironing-bay.south" "Go south to Button Shop" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-REPAIR-ALCOVE>
   <CHOICE "bh-repair-alcove.observe" "Examine the red cushion" "examine red cushion" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-repair-alcove.act" "Search the red cushion" "search red cushion" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-repair-alcove.west" "Go west to Ironing Bay" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-repair-alcove.north" "Go north to Sewing Room" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-repair-alcove.south" "Go south to Drying Rig" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-SOAP-VAULT>
   <CHOICE "bh-soap-vault.observe" "Examine the iron mould" "examine iron mould" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-soap-vault.act" "Pull the iron mould" "pull iron mould" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-soap-vault.east" "Go east to Button Shop" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-soap-vault.north" "Go north to Press Room" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-soap-vault.south" "Go south to Lockers Landing" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-BUTTON-SHOP>
   <COND (<IN? ,BH-BUTTON-SHOP-PROP ,HERE>
   <CHOICE "bh-button-shop.observe" "Examine the brass button" "examine brass button" ,CHOICE-INVESTIGATE 72>
          )>
   <COND (<IN? ,BH-BUTTON-SHOP-PROP ,HERE>
   <CHOICE "bh-button-shop.act" "Take the brass button" "take brass button" ,CHOICE-PROGRESS 85>
          )>
   <CHOICE "bh-button-shop.west" "Go west to Soap Vault" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-button-shop.east" "Go east to Drying Rig" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-button-shop.north" "Go north to Ironing Bay" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-DRYING-RIG>
   <CHOICE "bh-drying-rig.observe" "Examine the canvas proof" "examine canvas proof" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-drying-rig.act" "Read the canvas proof" "read canvas proof" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-drying-rig.west" "Go west to Button Shop" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-drying-rig.north" "Go north to Repair Alcove" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-drying-rig.ne" "Go northeast to Lockers Landing" "ne" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-LOCKERS-LANDING>
   <CHOICE "bh-lockers-landing.observe" "Examine the bent panel" "examine bent panel" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-lockers-landing.act" "Open the bent panel" "open bent panel" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-lockers-landing.north" "Go north to Soap Vault" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-lockers-landing.sw" "Go southwest to Drying Rig" "sw" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-lockers-landing.up" "Go up to Hearing Corridor" "up" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-EXAMINATION-ANNEX>
   <CHOICE "bh-examination-annex.observe" "Examine the metal hood" "examine metal hood" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-examination-annex.act" "Turn the metal hood" "turn metal hood" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-examination-annex.east" "Go east to Hearing Corridor" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-examination-annex.south" "Go south to Proof Chamber" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-examination-annex.down" "Go down to Observation Deck" "down" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-HEARING-CORRIDOR>
   <CHOICE "bh-hearing-corridor.observe" "Examine the speaking tube" "examine speaking tube" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-hearing-corridor.act" "Listen to the speaking tube" "listen to speaking tube" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-hearing-corridor.west" "Go west to Examination Annex" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-hearing-corridor.east" "Go east to Lens Room" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-hearing-corridor.down" "Go down to Lockers Landing" "down" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-LENS-ROOM>
   <CHOICE "bh-lens-room.observe" "Examine the glass lens" "examine glass lens" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-lens-room.act" "Turn the glass lens" "turn glass lens" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-lens-room.west" "Go west to Hearing Corridor" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-lens-room.south" "Go south to Film Bath" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-PROOF-CHAMBER>
   <CHOICE "bh-proof-chamber.observe" "Examine the leather rest" "examine leather rest" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-proof-chamber.act" "Pull the leather rest" "pull leather rest" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-proof-chamber.east" "Go east to Negative Store" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-proof-chamber.north" "Go north to Examination Annex" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-proof-chamber.south" "Go south to Trace Alcove" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-NEGATIVE-STORE>
   <CHOICE "bh-negative-store.observe" "Examine the black drawer" "examine black drawer" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-negative-store.act" "Open the black drawer" "open black drawer" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-negative-store.west" "Go west to Proof Chamber" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-negative-store.east" "Go east to Film Bath" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-FILM-BATH>
   <CHOICE "bh-film-bath.observe" "Examine the narrow tray" "examine narrow tray" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-film-bath.act" "Search the narrow tray" "search narrow tray" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-film-bath.west" "Go west to Negative Store" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-film-bath.north" "Go north to Lens Room" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-film-bath.south" "Go south to Tang Landing" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-TRACE-ALCOVE>
   <CHOICE "bh-trace-alcove.observe" "Examine the green board" "examine green board" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-trace-alcove.act" "Move the green board" "move green board" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-trace-alcove.east" "Go east to Still Room" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-trace-alcove.north" "Go north to Proof Chamber" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-trace-alcove.south" "Go south to Sealed Records" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-STILL-ROOM>
   <CHOICE "bh-still-room.observe" "Examine the warm card" "examine warm card" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-still-room.act" "Read the warm card" "read warm card" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-still-room.west" "Go west to Trace Alcove" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-still-room.east" "Go east to Tang Landing" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-TANG-LANDING>
   <CHOICE "bh-tang-landing.observe" "Examine the iron wire" "examine iron wire" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-tang-landing.act" "Knock on the iron wire" "knock on iron wire" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-tang-landing.west" "Go west to Still Room" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-tang-landing.north" "Go north to Film Bath" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-tang-landing.ne" "Go northeast to Sealed Records" "ne" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-SEALED-RECORDS>
   <CHOICE "bh-sealed-records.observe" "Examine the torn sleeve" "examine torn sleeve" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-sealed-records.act" "Search the torn sleeve" "search torn sleeve" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-sealed-records.north" "Go north to Trace Alcove" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-sealed-records.sw" "Go southwest to Tang Landing" "sw" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-sealed-records.up" "Go up to Evening Room" "up" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-SUNDIAL-WALK>
   <CHOICE "bh-sundial-walk.observe" "Examine the carved sundial" "examine carved sundial" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-sundial-walk.act" "Turn the carved sundial" "turn carved sundial" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-sundial-walk.east" "Go east to Cloister Seat" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-sundial-walk.south" "Go south to Rain Court" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-sundial-walk.up" "Go up to Overgrown Garden" "up" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-CLOISTER-SEAT>
   <CHOICE "bh-cloister-seat.observe" "Examine the wooden seat" "examine wooden seat" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-cloister-seat.act" "Rub the wooden seat" "rub wooden seat" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-cloister-seat.west" "Go west to Sundial Walk" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-cloister-seat.east" "Go east to Seed House" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-SEED-HOUSE>
   <CHOICE "bh-seed-house.observe" "Examine the green tray" "examine green tray" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-seed-house.act" "Open the green tray" "open green tray" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-seed-house.west" "Go west to Cloister Seat" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-seed-house.south" "Go south to Evening Room" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-RAIN-COURT>
   <CHOICE "bh-rain-court.observe" "Examine the iron chain" "examine iron chain" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-rain-court.act" "Pull the iron chain" "pull iron chain" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-rain-court.east" "Go east to Letter Bench" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-rain-court.north" "Go north to Sundial Walk" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-rain-court.south" "Go south to Night Shelter" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-LETTER-BENCH>
   <COND (<IN? ,BH-LETTER-BENCH-PROP ,HERE>
   <CHOICE "bh-letter-bench.observe" "Examine the yellow envelope" "examine yellow envelope" ,CHOICE-INVESTIGATE 72>
          )>
   <COND (<IN? ,BH-LETTER-BENCH-PROP ,HERE>
   <CHOICE "bh-letter-bench.act" "Take the yellow envelope" "take yellow envelope" ,CHOICE-PROGRESS 85>
          )>
   <CHOICE "bh-letter-bench.west" "Go west to Rain Court" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-letter-bench.east" "Go east to Evening Room" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-EVENING-ROOM>
   <CHOICE "bh-evening-room.observe" "Examine the white holder" "examine white holder" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-evening-room.act" "Feel the white holder" "touch white holder" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-evening-room.west" "Go west to Letter Bench" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-evening-room.north" "Go north to Seed House" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-evening-room.south" "Go south to Tin Shed" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-evening-room.down" "Go down to Sealed Records" "down" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-NIGHT-SHELTER>
   <CHOICE "bh-night-shelter.observe" "Examine the wooden board" "examine wooden board" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-night-shelter.act" "Read the wooden board" "read wooden board" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-night-shelter.east" "Go east to Chapel Path" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-night-shelter.north" "Go north to Rain Court" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-night-shelter.south" "Go south to Back Wall" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-CHAPEL-PATH>
   <CHOICE "bh-chapel-path.observe" "Examine the garden hitch" "examine garden hitch" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-chapel-path.act" "Pull the garden hitch" "pull garden hitch" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-chapel-path.west" "Go west to Night Shelter" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-chapel-path.east" "Go east to Tin Shed" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-TIN-SHED>
   <CHOICE "bh-tin-shed.observe" "Examine the rusty latch" "examine rusty latch" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-tin-shed.act" "Open the rusty latch" "open rusty latch" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-tin-shed.west" "Go west to Chapel Path" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-tin-shed.north" "Go north to Evening Room" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-tin-shed.ne" "Go northeast to Back Wall" "ne" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,BH-BACK-WALL>
   <CHOICE "bh-back-wall.observe" "Examine the wooden brace" "examine wooden brace" ,CHOICE-INVESTIGATE 72>
   <CHOICE "bh-back-wall.act" "Search the wooden brace" "search wooden brace" ,CHOICE-PROGRESS 85>
   <CHOICE "bh-back-wall.north" "Go north to Night Shelter" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-back-wall.sw" "Go southwest to Tin Shed" "sw" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "bh-back-wall.up" "Go up to Wood Pile" "up" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)>>
