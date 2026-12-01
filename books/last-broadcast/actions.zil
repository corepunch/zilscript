;"Annex mechanisms and choices."
;"Optional corroboration and protection of the accounts. None of this
  evidence replaces the instrument comparison or the witness interviews."

<ROUTINE LX-TIDE-TRACE ()
 <COND (,LX-TIDE-NOTED <TELL "The tide entry is already in the margin of your casebook." CR>)
       (T <SETG LX-TIDE-NOTED T>
        <TELL "You draw a line from the high-water notch to 9:20. A boat anywhere near the landing would have needed hands on the slip; its seals haven't moved." CR>)>>

<ROUTINE LX-ISOLATE-MONITOR ()
 <COND (,LX-MONITOR-OFF <TELL "The selector is still on the isolated replay return." CR>)
       (T <SETG LX-MONITOR-OFF T>
        <TELL "You turn past MICROPHONE and stop at REPLAY RETURN. Nothing changes on the air; at Witness Playback you can now hear the playback circuit alone." CR>)>>

<ROUTINE LX-HEAR-MONITOR ()
 <COND (<NOT ,LX-MONITOR-OFF>
        <TELL "All you hear is the live hum. Select REPLAY RETURN in the Line Selector Room; this cup is nothing but a monitor." CR>)
       (,LX-MONITOR-HEARD <TELL "The cough is still there, then the same thump a revolution later." CR>)
       (T <SETG LX-MONITOR-HEARD T>
        <TELL "An old test disc turns on the line stand. A cough and a small toe-tap repeat exactly one turn apart, audible with the live microphone cut off. You mark how a perfect witness to the sound can give a worthless witness to the room." CR>)>>

<ROUTINE LX-RELEASE-RUN ()
 <COND (,LX-SERVICE-CUT <TELL "The witness cutout still holds the test gear clear." CR>)
       (T <SETG LX-SERVICE-CUT T>
        <TELL "The old circuit drops out with a click. The short way from the Test Rack to the Transfer Recess is clear. This cutout has nothing to do with the hatch beneath the office." CR>)>>

<ROUTINE LX-SEAL-AUDIT ()
 <COND (,LX-MARKED-ACCOUNTS <TELL "The gear under a roof is already on the workers' copy." CR>)
       (T <SETG LX-MARKED-ACCOUNTS T>
        <TELL "You press the gear into unused wax, then mark the owner's copy in pencil so they cannot be switched. The carbon clamp in the Duplicating Room can now hold them side by side." CR>)>>

<ROUTINE LX-READ-AUDIT ()
 <COND (<NOT ,LX-MARKED-ACCOUNTS> <TELL "The copies are visually identical. Mark the workers' copy with the parcel stamp first, or a switched cover could undo the whole comparison." CR>)
       (,LX-AUDITED <TELL "The two columns are distinct. No need to disturb the clamped evidence." CR>)
       (T <SETG LX-AUDITED T>
        <TELL "The other column comes clear. This is not a wage never earned: a man's work is credited on one sheet and paid to Vane on the other. You note the number for the men themselves, separate from the murder." CR>)>>

<ROUTINE LX-REGISTER-LISTENER ()
 <COND (,LX-SECOND-WITNESS <TELL "You have already copied the listener's observation without treating it as a sighting." CR>)
       (T <SETG LX-SECOND-WITNESS T>
        <TELL "You write down a mainland listener's exact sentence: 'I heard her through the whole appeal.' Then the note in a smaller hand: 'I did not say I saw her.' Both are needed." CR>)>>

<ROUTINE LX-CLEAR-RISER ()
 <COND (,LX-RISER-OPEN <TELL "The catch is clear and the narrow stair is open." CR>)
       (T <SETG LX-RISER-OPEN T>
        <TELL "You pull the catch clear of the rain-swollen frame. The narrow stair now links the public log and the roof without passing the bunkroom." CR>)>>

<ROUTINE LX-SEAL-COPIES ()
 <COND (<NOT <AND ,LX-AUDITED ,LX-MONITOR-HEARD>>
        <TELL "The two slots wait for independent work. Test replay at Witness Playback and compare the two pay copies in the Duplicating Room before sealing them." CR>)
       (,LX-SEALED <TELL "Both covers hold. You could open them again when a witness is here, but you don't need to." CR>)
       (T <SETG LX-SEALED T> <SCORE-UPD 3>
        <TELL "One cover takes the monitor finding; the other takes the workers' duplicate. Neither needs to hide behind the other. They can leave Saint Bride in different hands." CR>)>>

<ROUTINE LX-CODA ()
 <COND (,LX-SEALED
        <TELL "At first light the cooperative collects its stamped packet. The constable takes a different one. She asks who sorted the papers. Two people say they did, and both of them are right." CR>)>>

<ROUTINE LX-EBB-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A lead scale with hand-cut notches. Every cut has the wire brushed away except the 9:20 mark." CR>)
       (<VERB? READ> <TELL "The watchman measured two feet above normal at 9:20. Nobody in an ordinary pilot boat could have reached the station then." CR>)>>

<ROUTINE LX-BOATHOOK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The shaft has been laid with the thin end towards the slip so it can be handed to someone below." CR>)
       (<VERB? RUB> <TELL "The tar smudges, but the fresh lashing does not. The hook has not pulled anyone aboard tonight." CR>)
       (<VERB? TAKE MOVE>
        <TELL CTHE ,LX-BOATHOOK-PROP " is lashed fast to the rack at two points. It pivots out over the slip, but it isn't a loose tool you can carry away." CR>)>>

<ROUTINE LX-BOATHOOK-RACK-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <TELL "The shelf and upright form a rack. New rope lashes the tarred boat hook to it at two points, leaving its thin end pointing down the slip." CR>)
       (<VERB? RUB MOVE TAKE>
        <TELL "The rack is bolted to the wall. The new lashing feels taut; salt hasn't had time to work its way into the rope." CR>)>>

<ROUTINE LX-DRYSLIP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The block is chained to the ways on both sides; no launch can pass without bringing a second chain into play." CR>)
       (<VERB? MOVE> <TELL "The two chains sing in different notes. Their padlocks were put on in dry weather, before the gale." CR>)>>

<ROUTINE LX-CREEK-PROP-F ("OPTIONAL" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<FSET? ,LX-CREEK-PROP ,OPENBIT>
               <TELL CTHE ,LX-CREEK-PROP " is tipped back, leaving the speaking port open." CR>)
              (T <TELL CA ,LX-CREEK-PROP " seals the mouth of the speaking port." CR>)>)
       (.CONTEXT <RFALSE>)
       (<VERB? EXAMINE>
        <TELL "An iron striking plate on the inside keeps the flap from slamming in the wind." CR>)
       (<VERB? OPEN>
        <COND (<FSET? ,LX-CREEK-PROP ,OPENBIT> <TELL "The flap is already tipped back." CR>)
              (T <FSET ,LX-CREEK-PROP ,OPENBIT>
                 <TELL "Wind comes in short, unrelated shoves. It sounds nothing like the steady wash heard during the appeal." CR>)>)
       (<VERB? CLOSE>
        <COND (<FSET? ,LX-CREEK-PROP ,OPENBIT> <FCLEAR ,LX-CREEK-PROP ,OPENBIT>
               <TELL "Iron meets stone. The sound in the speaking port drops away." CR>)
              (T <TELL "The flap already covers the port." CR>)>)
       (<VERB? LISTEN>
        <COND (<FSET? ,LX-CREEK-PROP ,OPENBIT>
               <TELL "Three rough bursts scoop through the speaking port, then there is a gap you could fit a word in. Nothing here has the steady wash of the appeal." CR>)
              (T <TELL "The closed flap muffles the wind to a rasp against stone. You hear no air moving through the port." CR>)>)
       (<VERB? LOOK-INSIDE SEARCH>
        <COND (<FSET? ,LX-CREEK-PROP ,OPENBIT>
               <TELL "Beyond the open flap is a short throat in the masonry. Fresh spray gathers on its lower lip." CR>)
              (T <TELL "The flap sits flush in its iron frame. You can't see into the port with it closed." CR>)>)>>

<ROUTINE LX-TIDEHOUSE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The rollers mark a tide-height strip with an independent clock. This trace has the tide sorted from the sound mark." CR>)
       (<VERB? READ>  <LX-TIDE-TRACE>)>>

<ROUTINE LX-STEPS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The drum holds plain copper used to link the tide recorder to the station." CR>)
       (<VERB? SPIN> <TELL "Nothing runs on lacquer here. The drum gives one little bell note as its loose locking catch passes the upright." CR>)>>

<ROUTINE LX-MORTAR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The shelf has a narrow footing. Its lamp could only be handled by someone standing in the covered walk." CR>)
       (<VERB? LOOK-BEHIND> <TELL "A notch lets the lamp cord through without leaving the shutter open. From the water a green light proves very little about who can see a face." CR>)>>

<ROUTINE LX-DRYSTEP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It is heavy enough for a boat twice the size of the usual mail boat. The bolt is new, the paint worn." CR>)
       (<VERB? KNOCK> <TELL "The sound goes through the dry ledge. Whoever hauled here could make themselves heard in the stores, though not over a live microphone in the studio." CR>)>>

<ROUTINE LX-DUBBING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "One contact is engraved AUX. It is shiny while the studio contact above it is not." CR>)
       (<VERB? RUB> <TELL "The white letters come up on your sleeve. The newer engraving reads REPLAY RETURN, the return path for a gramophone rather than a speaking person." CR>)>>

<ROUTINE LX-RUSH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The frame holds old horsehair for quieting a valve or a badly placed clock." CR>)
       (<VERB? SEARCH> <TELL "Between the frame and the horsehair is a blue paper ring, to mark a cue that repeats at the same angle on every turn." CR>)>>

<ROUTINE LX-SILENCE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A lacquer blank with no centre label. The sprung finger is a spring-loaded pencil; a needle would mark it much more finely." CR>)
       (<VERB? SPIN> <TELL "The shallow groove drags the pencil round by exactly the same fraction every time. You could make one interruption repeat in exactly the same place on any number of plays." CR>)>>

<ROUTINE LX-SELECTOR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The blank is a silent position. The engineer can compare playback noise with the room noise without sending anything out." CR>)
       (<VERB? SPIN>  <LX-ISOLATE-MONITOR>)>>

<ROUTINE LX-ECHO-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The unpowered microphone in the hood couldn't put a signal into the line in this condition." CR>)
       (<VERB? MOVE> <TELL "Lifting the hood reveals a cable wound directly back into itself. The route for a sounding voice must lie elsewhere." CR>)>>

<ROUTINE LX-REED-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Two tuning marks are printed on the barrel. This is not a ship's whistle; it tests the narrow speech band." CR>)
       (<VERB? LISTEN> <TELL "A reed in the opposite pipe answers the wind, but the whistle does not. The sound under the appeal need not have come from any microphone." CR>)>>

<ROUTINE LX-JOIN-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The blob was left after making a loose wire permanent. It has the orange of last week's builders' paint across one side." CR>)
       (<VERB? RUB> <TELL "It is warm from today's current. The other end of this line is powered by the recorder drive, not the cabinet amplifier." CR>)>>

<ROUTINE LX-ECHOPORT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The mounted earpiece can audition anything selected without putting it to air. Its return jack is marked MONITOR." CR>)
       (<VERB? LISTEN>  <LX-HEAR-MONITOR>)>>

<ROUTINE LX-SUMP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The pin was tied up rather than fitted. Its card gives a limit and then records two sheared predecessors." CR>)
       (<VERB? READ> <TELL "The latest break is logged at 9:23. Whatever scraped along the cable route earlier did not stop this pump." CR>)>>

<ROUTINE LX-PLASTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The flakes left by the groove are old and easy to crumble. One edge has a clean diagonal chip." CR>)
       (<VERB? RUB> <TELL "White dust falls from most of the wall but the diagonal chip is held in red varnish. This corridor could bruise a shoulder, not create the wound upstairs." CR>)>>

<ROUTINE LX-LOOP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The live cables are held just freely enough to shift under their own warmth." CR>)
       (<VERB? RUB> <TELL "The long bright streaks are at waist height, as if someone steadied a long object here while rounding the corner." CR>)>>

<ROUTINE LX-SPLICE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "This tongue drops an iron fire screen through the passage if a rubber cable ignites." CR>)
       (<VERB? MOVE> <TELL "You feel the screen push back through the handle. It is locked UP by an insurer's padlock, and that is not an improvement." CR>)>>

<ROUTINE LX-RACK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The two service wires have different coloured threads and meet the office clock on opposite sides." CR>)
       (<VERB? READ> <TELL "The recording line is red; the cloth by the brief voltage drop shows blue lint. They cannot be treated as evidence of the same failure." CR>)>>

<ROUTINE LX-WALLCODE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The end of the nail aligns with a scored line left by the carpenter." CR>)
       (<VERB? RUB> <TELL "The recorded twist is less than the width of the noise at eleven volts. The stair hasn't settled tonight, so the office hatch can be operated normally." CR>)>>

<ROUTINE LX-ROLLUP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It is a yellow copy meant to be removed after handing back a tool." CR>)
       (<VERB? LOOK-UNDER> <TELL "At twenty past nine the wrench was put back; initial M. The top number was crossed out, not this one. Somebody expects the long white entry to get all the attention." CR>)>>

<ROUTINE LX-RETURNKEY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It isolates the test gear without disabling the station. The floor plan implies a short turn through the transfer recess on this side." CR>)
       (<VERB? PUSH>  <LX-RELEASE-RUN>)>>

<ROUTINE LX-CHARTROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The index records money owed by room number and family, not by employee number." CR>)
       (<VERB? READ> <TELL "The amount for Mercer's father never moved into the paid column. His room number matches the more recent maintenance roster." CR>)>>

<ROUTINE LX-FLAPDOOR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The front is attached to an old screw through the face. The single line along it corresponds to an inside pocket." CR>)
       (<VERB? MOVE> <TELL "Behind the lip is a numbered pay docket. A little pressure brought it out, not a key; so the wrong person might also have found it." CR>)>>

<ROUTINE LX-DESKAPRON-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The two linked plates let a worker make copies at the same time without swapping witnesses." CR>)
       (<VERB? SPIN> <TELL "A sheet fed from the left goes into the owner's drawer. One from the right goes to the cooperative. The right stop was set up first." CR>)>>

<ROUTINE LX-SACK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "One account pays by the container, the other by the hours it took to repair it." CR>)
       (<VERB? READ> <TELL "The repair account is still unsigned. Vane's instructions tell the keeper to charge both amounts but pay only the first." CR>)>>

<ROUTINE LX-UNIONSEAL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The face shows a gear under a roof, the seal the workers used for shared purchases." CR>)
       (<VERB? PUSH>  <LX-SEAL-AUDIT>)>>

<ROUTINE LX-FORM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The deed includes a separate provision for equipment at scrap value. The equipment schedule has fewer names than the rooms." CR>)
       (<VERB? READ> <TELL "The station was not to go silent at once. The buyer wanted the workers to finish reclaiming the copper unpaid, under the old weekly wage." CR>)>>

<ROUTINE LX-ENAMEL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The tray has one dent near the inner rim. The outside sill is part of the waiting queue, not the office." CR>)
       (<VERB? LOOK-UNDER> <TELL "Fingernail scratches record the number of weeks ordinary workers received nothing. Nobody wrote a name where the owner could read it from indoors." CR>)>>

<ROUTINE LX-PLAIN-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The clamp can hold the two pay copies side by side without mixing the columns." CR>)
       (<VERB? OPEN>  <LX-READ-AUDIT>)>>

<ROUTINE LX-CANVAS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The clear slit faces the landing and the waves. Its edges show where a person has held it open during a long watch." CR>)
       (<VERB? OPEN> <TELL "The main landing is visible from here, but the office windows are not. An islander could truthfully have seen the whole shore and missed an indoor crossing." CR>)>>

<ROUTINE LX-QUERY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "No call number was issued for the night's appeal. The braid is too clean to belong to an old service ticket." CR>)
       (<VERB? READ> <TELL "The ticket is marked WITNESSED AT RECEIVER. A listener on the mainland heard everything that went out; they saw precisely nothing." CR>)>>

<ROUTINE LX-KETTLE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The row of dents aligns with the wet coats hanging in the shelter." CR>)
       (<VERB? RUB> <TELL "Two are deep enough to trap a hairpin. This little place was a queue and a shelter, not a table set to disguise a meeting." CR>)>>

<ROUTINE LX-PAD-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A straight slit beside the seam has been folded over to hide the stuffing." CR>)
       (<VERB? LOOK-UNDER> <TELL "The seam is repaired with white surgical thread. The doctor's kindness left the same clear marks whether she was hiding a secret or not." CR>)>>

<ROUTINE LX-WICKETS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It was used for messages people got tired of taking all the way upstairs." CR>)
       (<VERB? SEARCH> <TELL "A chalk number survives on its bent end: one envelope held for Tomas before the mainland called, not a single word about whom he called." CR>)>>

<ROUTINE LX-WASH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The rags have been rinsed without soap. The lowest is folded to keep its edge from touching the floor." CR>)
       (<VERB? RUB> <TELL "The rinsed edge is slightly sticky. This was ordinary dressing work, not someone washing a metal implement in haste." CR>)>>

<ROUTINE LX-ENVELOPE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It was addressed to the doctor's practice and then turned to face the wall." CR>)
       (<VERB? LOOK-BEHIND> <TELL "Behind it is a clean blotting half-sheet. Ruth's initials are in the impression; the disclosure had already been written when she left the kitchen." CR>)>>

<ROUTINE LX-WITNESSLIST-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Written in two columns: heard, and seen. The latter is very thin." CR>)
       (<VERB? READ>  <LX-REGISTER-LISTENER>)>>

<ROUTINE LX-WALKFAST-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The cleat takes a guy rope at a shallow angle, where salt usually lifts the colour out of the metal." CR>)
       (<VERB? RUB> <TELL "The lead was not added to strengthen the roof. It was a noise-damper to keep this thump out of the cutting room." CR>)>>

<ROUTINE LX-ICECHUTE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The cup is graduated on the outside. Its markings are tall enough to read from the signal platform." CR>)
       (<VERB? READ> <TELL "At nine the gauge would have overflowed. A quiet cough in the recording could not have been audible from any open window on this deck." CR>)>>

<ROUTINE LX-LATTICE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Cotton pulled through three holes offers a direction check without looking at the loose wire of the vane." CR>)
       (<VERB? RUB> <TELL "The outside strip jumps west but the inside part hardly stirs. The wind on the monitor circuit is coming from another source." CR>)>>

<ROUTINE LX-CONDOR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The ferrule has worked loose but the line stays fast. You can hear its movement from below deck." CR>)
       (<VERB? LISTEN> <TELL "It clicks only once under a load, then rings down. The repetition under the appeal was not a struggling aerial." CR>)>>

<ROUTINE LX-LEVER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A spring closes the gate over the lamp. It can also shelter an unlit space without signalling any vessel offshore." CR>)
       (<VERB? PUSH> <TELL "The flash passes over the covered walk. From the bunkroom someone could have kept track of the lamp without seeing who stood on the aerial platform." CR>)>>

<ROUTINE LX-RAINRAIL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "There is room for one boot in the shallow part of the repair. A person going too fast leaves a heel scrape." CR>)
       (<VERB? RUB> <TELL "The repair is smooth except for a fresh crescent. It matches a boot turning rather than an instrument dropped from the roof." CR>)>>

<ROUTINE LX-RISER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "This catch controls the shutter of the narrow stair behind the public log, not the murder passage." CR>)
       (<VERB? MOVE>  <LX-CLEAR-RISER>)>>

<ROUTINE LX-SOAK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The block is light enough to act as a sounding piece for movements along the wires." CR>)
       (<VERB? KNOCK> <TELL "The thin sound from here travels to the rubbish stairs, not the studio; the station has ways people can move without walking past a microphone." CR>)>>

<ROUTINE LX-SPINE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The binder separates a voluntary statement from independent measurements." CR>)
       (<VERB? READ> <TELL "The reused card says allegation first, time second. The numbered index you have been assembling has the order the other way round." CR>)>>

<ROUTINE LX-TAGSTAMP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The die marks a packet as sealed without anyone having to read its contents." CR>)
       (<VERB? PUSH> <TELL "You test the solid part of the seal. It makes a neat ring: the police copy could stay closed here while the workers' copy stays readable." CR>)>>

<ROUTINE LX-LIFTBENCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The support can swing out towards the doorway. It was positioned for whoever had to leave in a hurry." CR>)
       (<VERB? MOVE> <TELL "It comes up without a squeak. From here nobody need be paraded through the upstairs rooms simply to tell the truth." CR>)>>

<ROUTINE LX-ROPECROSS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The cord makes two separate slips available to anyone filing proof while work is in progress." CR>)
       (<VERB? MOVE> <TELL "You pull out enough cord for two covers. One goes grey with dust. The fresh one can go in the packet for the police." CR>)>>

<ROUTINE LX-BOXSLOT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "One open slot reads WITNESS. The other is marked ACCOUNTS. There is enough room to record facts without tying them to the same accusation." CR>)
       (<VERB? OPEN>  <LX-SEAL-COPIES>)>>

<ROUTINE LX-SLAT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The wording asks the witness separately what they did, heard, and saw. There is no place to fill in what someone else remembers." CR>)
       (<VERB? READ> <TELL "On the back a stranger has written: 'I know what a voice sounds like when it comes out of a speaker.' It is the rule tonight's lies relied on." CR>)>>

<ROUTINE LX-COLDWALK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The shield isolates air and lets vibrations through the floor. It is old enough to have been used before the station ran." CR>)
       (<VERB? RUB> <TELL "The outline behind it holds the same faint hum on both sides. Not everything blocked to the ear is blocked on the line." CR>)>>

<ROUTINE LX-RAINCHECK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "This capstan moves a packet to the next ledge only. The sea side cannot be reached until the morning watch." CR>)
       (<VERB? SPIN> <TELL "The rope lifts an inch and stays. It buys room to keep the papers dry, not an apparent escape for anyone caught on Saint Bride tonight." CR>)>>

<ROUTINE LX-ANNEX-CHOICES ()
 <COND
 (<EQUAL? ,HERE ,LX-EBB>
  <CHOICE "last-broadcast.annex.ebb.examine" "Examine the tide marker" "examine tide marker" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.ebb.act" "Read the tide marker" "read tide marker" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.ebb.west" "Go to Saint Bride Landing" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.ebb.east" "Go to Boat-hook Rack" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.ebb.south" "Go to East Breakwater" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-BOATHOOK>
  <CHOICE "last-broadcast.annex.boathook.examine" "Examine the tarred hook" "examine tarred hook" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.boathook.act" "Touch the tarred hook" "touch tarred hook" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.boathook.west" "Go to Ebb Steps" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.boathook.north" "Go to Dry Slip" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.boathook.south" "Go to Lamp Cut" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-DRYSLIP>
  <CHOICE "last-broadcast.annex.dryslip.examine" "Examine the cradle block" "examine cradle block" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.dryslip.act" "Pull the cradle block" "pull cradle block" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.dryslip.south" "Go to Boat-hook Rack" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.dryslip.east" "Go to East Breakwater" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.dryslip.west" "Go to Reliance Shelter" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-CREEK>
  <CHOICE "last-broadcast.annex.creek.examine" "Examine the weighted flap" "examine weighted flap" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.creek.act" "Open the weighted flap" "open weighted flap" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.creek.west" "Go to Dry Slip" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.creek.south" "Go to Sea Recorder House" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.creek.north" "Go to Ebb Steps" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.creek.east" "Go to Dubbing Walk" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-TIDEHOUSE>
  <CHOICE "last-broadcast.annex.tidehouse.examine" "Examine the punched chart" "examine punched chart" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.tidehouse.act" "Read the punched chart" "read punched chart" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.tidehouse.north" "Go to East Breakwater" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.tidehouse.south" "Go to Coil Steps" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-STEPS>
  <CHOICE "last-broadcast.annex.steps.examine" "Examine the wire drum" "examine wire drum" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.steps.act" "Turn the wire drum" "turn wire drum" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.steps.north" "Go to Sea Recorder House" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.steps.west" "Go to Lamp Cut" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-MORTAR>
  <CHOICE "last-broadcast.annex.mortar.examine" "Examine the lamp niche" "examine lamp niche" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.mortar.act" "Look behind the lamp niche" "look behind lamp niche" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.mortar.east" "Go to Coil Steps" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.mortar.west" "Go to Fisherman's Turn" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.mortar.north" "Go to Boat-hook Rack" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-DRYSTEP>
  <CHOICE "last-broadcast.annex.drystep.examine" "Examine the mooring eye" "examine mooring eye" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.drystep.act" "Knock on the mooring eye" "knock on mooring eye" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.drystep.east" "Go to Lamp Cut" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.drystep.west" "Go to Plaster Run" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-DUBBING>
  <CHOICE "last-broadcast.annex.dubbing.examine" "Examine the ebonite jack" "examine ebonite jack" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.dubbing.act" "Rub the ebonite jack" "rub ebonite jack" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.dubbing.south" "Go to Broadcast Studio" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.dubbing.north" "Go to Rush Basket Room" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.dubbing.west" "Go to East Breakwater" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.dubbing.east" "Go to Line Selector Room" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-RUSH>
  <CHOICE "last-broadcast.annex.rush.examine" "Examine the wicker muffler" "examine wicker muffler" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.rush.act" "Search the wicker muffler" "search wicker muffler" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.rush.south" "Go to Dubbing Walk" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.rush.east" "Go to Blank-Groove Bench" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-SILENCE>
  <CHOICE "last-broadcast.annex.silence.examine" "Examine the lacquer coupon" "examine lacquer coupon" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.silence.act" "Turn the lacquer coupon" "turn lacquer coupon" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.silence.west" "Go to Rush Basket Room" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.silence.south" "Go to Line Selector Room" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-SELECTOR>
  <CHOICE "last-broadcast.annex.selector.examine" "Examine the monitor selector" "examine monitor selector" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.selector.act" "Turn the monitor selector" "turn monitor selector" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.selector.north" "Go to Blank-Groove Bench" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.selector.south" "Go to Dead Microphone Nook" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.selector.west" "Go to Dubbing Walk" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-ECHO>
  <CHOICE "last-broadcast.annex.echo.examine" "Examine the felt hood" "examine felt hood" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.echo.act" "Pull the felt hood" "pull felt hood" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.echo.north" "Go to Line Selector Room" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.echo.east" "Go to Test Whistle Room" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.echo.south" "Go to Intake Sump" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-REED>
  <CHOICE "last-broadcast.annex.reed.examine" "Examine the test whistle" "examine test whistle" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.reed.act" "Listen to the test whistle" "listen to test whistle" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.reed.west" "Go to Dead Microphone Nook" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.reed.north" "Go to Jointing Desk" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-JOIN>
  <CHOICE "last-broadcast.annex.join.examine" "Examine the solder stump" "examine solder stump" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.join.act" "Touch the solder stump" "touch solder stump" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.join.south" "Go to Test Whistle Room" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.join.north" "Go to Witness Playback" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.join.east" "Go to Evidence Recess" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-ECHOPORT>
  <CHOICE "last-broadcast.annex.echoport.examine" "Examine the witness cup" "examine witness cup" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.echoport.act" "Listen to the witness cup" "listen to witness cup" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.echoport.south" "Go to Jointing Desk" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.echoport.east" "Go to Covered Eave" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-SUMP>
  <CHOICE "last-broadcast.annex.sump.examine" "Examine the shear pin" "examine shear pin" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.sump.act" "Read the shear pin" "read shear pin" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.sump.west" "Go to Generator Room" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.sump.east" "Go to Plaster Run" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.sump.north" "Go to Dead Microphone Nook" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.sump.ne" "Go to Splice Well" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-PLASTER>
  <CHOICE "last-broadcast.annex.plaster.examine" "Examine the lime flake" "examine lime flake" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.plaster.act" "Rub the lime flake" "rub lime flake" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.plaster.west" "Go to Intake Sump" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.plaster.north" "Go to Cable Bend" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.plaster.east" "Go to Fisherman's Turn" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-LOOP>
  <CHOICE "last-broadcast.annex.loop.examine" "Examine the cable shoe" "examine cable shoe" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.loop.act" "Rub the cable shoe" "rub cable shoe" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.loop.south" "Go to Plaster Run" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.loop.west" "Go to Splice Well" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-SPLICE>
  <CHOICE "last-broadcast.annex.splice.examine" "Examine the fire tongue" "examine fire tongue" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.splice.act" "Pull the fire tongue" "pull fire tongue" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.splice.east" "Go to Cable Bend" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.splice.north" "Go to Dry Relay Cut" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.splice.sw" "Go to Intake Sump" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-RACK>
  <CHOICE "last-broadcast.annex.rack.examine" "Examine the cable tag" "examine cable tag" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.rack.act" "Read the cable tag" "read cable tag" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.rack.south" "Go to Splice Well" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.rack.east" "Go to Cavity Stair" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-WALLCODE>
  <CHOICE "last-broadcast.annex.wallcode.examine" "Examine the nail witness" "examine nail witness" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.wallcode.act" "Touch the nail witness" "touch nail witness" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.wallcode.west" "Go to Dry Relay Cut" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.wallcode.north" "Go to Tool Return Bay" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.wallcode.ne" "Go to Pay Desk" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-ROLLUP>
  <CHOICE "last-broadcast.annex.rollup.examine" "Examine the peg slip" "examine peg slip" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.rollup.act" "Look under the peg slip" "look under peg slip" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.rollup.south" "Go to Cavity Stair" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.rollup.west" "Go to Test Rack" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.rollup.ne" "Go to Evidence Recess" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-RETURNKEY>
  <CHOICE "last-broadcast.annex.returnkey.examine" "Examine the witness cutout" "examine witness cutout" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.returnkey.act" "Push the witness cutout" "push witness cutout" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.returnkey.east" "Go to Tool Return Bay" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (,LX-SERVICE-CUT <CHOICE "last-broadcast.annex.returnkey.west" "Go to Transfer Recess" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>)
 (<EQUAL? ,HERE ,LX-CHARTROOM>
  <CHOICE "last-broadcast.annex.chartroom.examine" "Examine the wages index" "examine wages index" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.chartroom.act" "Read the wages index" "read wages index" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.chartroom.west" "Go to Service Workshop" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.chartroom.north" "Go to Numbered Drawers" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.chartroom.sw" "Go to Cavity Stair" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.chartroom.south" "Go to Duplicating Room" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-FLAPDOOR>
  <CHOICE "last-broadcast.annex.flapdoor.examine" "Examine the drawer lip" "examine drawer lip" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.flapdoor.act" "Pull the drawer lip" "pull drawer lip" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.flapdoor.south" "Go to Pay Desk" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.flapdoor.east" "Go to Docket Alcove" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-DESKAPRON>
  <CHOICE "last-broadcast.annex.deskapron.examine" "Examine the docket press" "examine docket press" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.deskapron.act" "Turn the docket press" "turn docket press" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.deskapron.west" "Go to Numbered Drawers" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.deskapron.south" "Go to Stores Office" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.deskapron.ne" "Go to Errand Stair" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-SACK>
  <CHOICE "last-broadcast.annex.sack.examine" "Examine the repair account" "examine repair account" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.sack.act" "Read the repair account" "read repair account" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.sack.north" "Go to Docket Alcove" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.sack.east" "Go to Parcel Room" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-UNIONSEAL>
  <CHOICE "last-broadcast.annex.unionseal.examine" "Examine the parcel stamp" "examine parcel stamp" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.unionseal.act" "Push the parcel stamp" "push parcel stamp" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.unionseal.west" "Go to Stores Office" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.unionseal.south" "Go to Sale Forms Office" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.unionseal.north" "Go to Storm Statement Room" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-FORM>
  <CHOICE "last-broadcast.annex.form.examine" "Examine the unsigned deed" "examine unsigned deed" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.form.act" "Read the unsigned deed" "read unsigned deed" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.form.north" "Go to Parcel Room" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.form.west" "Go to Counting House Porch" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.form.east" "Go to Investigator's Shelf" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-ENAMEL>
  <CHOICE "last-broadcast.annex.enamel.examine" "Examine the pay tray" "examine pay tray" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.enamel.act" "Look under the pay tray" "look under pay tray" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.enamel.east" "Go to Sale Forms Office" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.enamel.west" "Go to Duplicating Room" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-PLAIN>
  <CHOICE "last-broadcast.annex.plain.examine" "Examine the carbon clamp" "examine carbon clamp" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.plain.act" "Open the carbon clamp" "open carbon clamp" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.plain.east" "Go to Counting House Porch" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.plain.north" "Go to Pay Desk" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.plain.ne" "Go to Reliance Shelter" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-CANVAS>
  <CHOICE "last-broadcast.annex.canvas.examine" "Examine the storm shutter" "examine storm shutter" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.canvas.act" "Open the storm shutter" "open storm shutter" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.canvas.south" "Go to Telegraph Room" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.canvas.north" "Go to Callers' Booth" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.canvas.east" "Go to Dry Slip" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.canvas.sw" "Go to Duplicating Room" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-QUERY>
  <CHOICE "last-broadcast.annex.query.examine" "Examine the inquiry ticket" "examine inquiry ticket" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.query.act" "Read the inquiry ticket" "read inquiry ticket" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.query.south" "Go to Reliance Shelter" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.query.east" "Go to Second Kettle Room" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.query.ne" "Go to Covered Eave" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-KETTLE>
  <CHOICE "last-broadcast.annex.kettle.examine" "Examine the tea counter" "examine tea counter" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.kettle.act" "Touch the tea counter" "touch tea counter" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.kettle.west" "Go to Callers' Booth" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.kettle.north" "Go to Seating Gallery" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-PAD>
  <CHOICE "last-broadcast.annex.pad.examine" "Examine the seat pad" "examine seat pad" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.pad.act" "Look under the seat pad" "look under seat pad" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.pad.south" "Go to Second Kettle Room" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.pad.east" "Go to Errand Stair" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-WICKETS>
  <CHOICE "last-broadcast.annex.wickets.examine" "Examine the errand hook" "examine errand hook" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.wickets.act" "Search the errand hook" "search errand hook" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.wickets.west" "Go to Seating Gallery" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.wickets.south" "Go to Clean Rag Room" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.wickets.sw" "Go to Docket Alcove" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-WASH>
  <CHOICE "last-broadcast.annex.wash.examine" "Examine the rag rack" "examine rag rack" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.wash.act" "Touch the rag rack" "touch rag rack" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.wash.north" "Go to Errand Stair" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.wash.east" "Go to Unused Envelope Shelf" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.wash.south" "Go to Top of the Rack" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-ENVELOPE>
  <CHOICE "last-broadcast.annex.envelope.examine" "Examine the sealed envelope" "examine sealed envelope" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.envelope.act" "Look behind the sealed envelope" "look behind sealed envelope" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.envelope.west" "Go to Clean Rag Room" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.envelope.south" "Go to Public Listener's Log" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-WITNESSLIST>
  <CHOICE "last-broadcast.annex.witnesslist.examine" "Examine the listener log" "examine listener log" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.witnesslist.act" "Read the listener log" "read listener log" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.witnesslist.north" "Go to Unused Envelope Shelf" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (,LX-RISER-OPEN <CHOICE "last-broadcast.annex.witnesslist.west" "Go to Roof Service Riser" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>)
 (<EQUAL? ,HERE ,LX-WALKFAST>
  <CHOICE "last-broadcast.annex.walkfast.examine" "Examine the rain cleat" "examine rain cleat" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.walkfast.act" "Rub the rain cleat" "rub rain cleat" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.walkfast.south" "Go to Aerial Platform" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.walkfast.east" "Go to Spill Roof" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.walkfast.west" "Go to Witness Playback" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.walkfast.sw" "Go to Callers' Booth" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-ICECHUTE>
  <CHOICE "last-broadcast.annex.icechute.examine" "Examine the rain cup" "examine rain cup" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.icechute.act" "Read the rain cup" "read rain cup" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.icechute.west" "Go to Covered Eave" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.icechute.north" "Go to Wind Screen" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.icechute.ne" "Go to Auxiliary Lamp Cabinet" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-LATTICE>
  <CHOICE "last-broadcast.annex.lattice.examine" "Examine the wind strip" "examine wind strip" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.lattice.act" "Touch the wind strip" "touch wind strip" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.lattice.south" "Go to Spill Roof" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.lattice.east" "Go to Aerial Anchor" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-CONDOR>
  <CHOICE "last-broadcast.annex.condor.examine" "Examine the anchor sleeve" "examine anchor sleeve" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.condor.act" "Listen to the anchor sleeve" "listen to anchor sleeve" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.condor.west" "Go to Wind Screen" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.condor.south" "Go to Auxiliary Lamp Cabinet" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-LEVER>
  <CHOICE "last-broadcast.annex.lever.examine" "Examine the flash gate" "examine flash gate" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.lever.act" "Push the flash gate" "push flash gate" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.lever.north" "Go to Aerial Anchor" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.lever.east" "Go to Slate Walk" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.lever.west" "Go to Mail Capstan" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.lever.sw" "Go to Spill Roof" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-RAINRAIL>
  <CHOICE "last-broadcast.annex.rainrail.examine" "Examine the slate tie" "examine slate tie" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.rainrail.act" "Touch the slate tie" "touch slate tie" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.rainrail.west" "Go to Auxiliary Lamp Cabinet" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.rainrail.south" "Go to Roof Service Riser" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-RISER>
  <CHOICE "last-broadcast.annex.riser.examine" "Examine the service catch" "examine service catch" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.riser.act" "Pull the service catch" "pull service catch" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.riser.north" "Go to Slate Walk" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.riser.west" "Go to Top of the Rack" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (,LX-RISER-OPEN <CHOICE "last-broadcast.annex.riser.east" "Go to Public Listener's Log" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>)
 (<EQUAL? ,HERE ,LX-SOAK>
  <CHOICE "last-broadcast.annex.soak.examine" "Examine the insulation block" "examine insulation block" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.soak.act" "Knock on the insulation block" "knock on insulation block" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.soak.east" "Go to Roof Service Riser" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.soak.north" "Go to Clean Rag Room" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.soak.south" "Go to Witness Chair" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-SPINE>
  <CHOICE "last-broadcast.annex.spine.examine" "Examine the file spine" "examine file spine" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.spine.act" "Read the file spine" "read file spine" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.spine.south" "Go to Staff Bunkroom" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.spine.east" "Go to Insurance Landing" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.spine.west" "Go to Jointing Desk" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.spine.sw" "Go to Tool Return Bay" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.spine.ne" "Go to Quiet Cut" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-TAGSTAMP>
  <CHOICE "last-broadcast.annex.tagstamp.examine" "Examine the report die" "examine report die" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.tagstamp.act" "Push the report die" "push report die" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.tagstamp.west" "Go to Evidence Recess" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.tagstamp.north" "Go to Witness Chair" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.tagstamp.ne" "Go to Investigator's Shelf" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-LIFTBENCH>
  <CHOICE "last-broadcast.annex.liftbench.examine" "Examine the folded handrail" "examine folded handrail" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.liftbench.act" "Pull the folded handrail" "pull folded handrail" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.liftbench.south" "Go to Insurance Landing" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.liftbench.east" "Go to Transfer Recess" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.liftbench.north" "Go to Top of the Rack" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-ROPECROSS>
  <CHOICE "last-broadcast.annex.ropecross.examine" "Examine the proof cord" "examine proof cord" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.ropecross.act" "Pull the proof cord" "pull proof cord" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.ropecross.west" "Go to Witness Chair" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.ropecross.south" "Go to Investigator's Shelf" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (,LX-SERVICE-CUT <CHOICE "last-broadcast.annex.ropecross.east" "Go to Test Rack" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>)
 (<EQUAL? ,HERE ,LX-BOXSLOT>
  <CHOICE "last-broadcast.annex.boxslot.examine" "Examine the seal box" "examine seal box" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.boxslot.act" "Open the seal box" "open seal box" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.boxslot.north" "Go to Transfer Recess" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.boxslot.east" "Go to Storm Statement Room" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.boxslot.west" "Go to Sale Forms Office" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.boxslot.sw" "Go to Insurance Landing" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-SLAT>
  <CHOICE "last-broadcast.annex.slat.examine" "Examine the statement card" "examine statement card" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.slat.act" "Read the statement card" "read statement card" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.slat.west" "Go to Investigator's Shelf" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.slat.north" "Go to Quiet Cut" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.slat.south" "Go to Parcel Room" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-COLDWALK>
  <CHOICE "last-broadcast.annex.coldwalk.examine" "Examine the acoustic shield" "examine acoustic shield" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.coldwalk.act" "Touch the acoustic shield" "touch acoustic shield" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.coldwalk.south" "Go to Storm Statement Room" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.coldwalk.east" "Go to Mail Capstan" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.coldwalk.sw" "Go to Evidence Recess" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-RAINCHECK>
  <CHOICE "last-broadcast.annex.raincheck.examine" "Examine the hand capstan" "examine hand capstan" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.raincheck.act" "Turn the hand capstan" "turn hand capstan" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.raincheck.west" "Go to Quiet Cut" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.raincheck.east" "Go to Auxiliary Lamp Cabinet" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>
 <RFALSE>>

;"Main station and investigation."
<SYNTAX TURN OBJECT = V-SPIN>
<SYNTAX LISTEN = V-LB-LISTEN>
<SYNTAX LOOK THROUGH OBJECT = V-LOOK-INSIDE>
<GLOBAL LB-PEN-STILL <>>

<ROUTINE V-LB-LISTEN ()
	<COND (<HERE? LB-LANDING>
		<TELL "A wave runs out between the planks. In the few seconds before the next one, you hear " THE ,LB-STATION-CLOCK " ticking." CR>)
		(<HERE? LB-HALL>
		<TELL "Drops fall from the oilskins. The hall loudspeaker that carried Ada's voice is silent now." CR>)
		(<HERE? LB-STUDIO>
		<TELL "Ruth mouths the station call. The felt swallows her voice a step from her lips. You can hear your own breathing better than the sea." CR>)
		(<HERE? LB-CONTROL>
		<TELL "The racks give off a thin electrical hum. Nothing is coming from the gramophone speaker." CR>)
		(<HERE? LB-OFFICE LB-PASSAGE> <LB-HATCH-AUDIO>)
		(<HERE? LB-RECEIVER-HOOD> <LB-PROOF-LISTEN>)
		(<HERE? LB-GENERATOR>
		<TELL "The diesel thumps steadily. A loose collar on the cable conduit rattles as the governor takes up the load. The sound runs north along the passage." CR>)
		(T <TELL "You hold still for a moment. Nothing rises above the ordinary sounds of the station." CR>)>
	<RTRUE>>

<ROUTINE LB-KITCHEN-LOOK (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Edith Shaw sits at the station kitchen table. ">
		<COND (<NOT <IN? ,LB-BLUE-CUP ,LB-KITCHEN>>
		       <TELL "The cup left a pale ring in the wood. ">)>
		<COND (<FSET? ,LB-BAG ,OPENBIT> <TELL "Her medical bag stands open at her elbow.">)
			(T <TELL "Her medical bag is clasped shut.">)>
		<TELL " The hall is east, the telegraph room west." CR> <RTRUE>)>>

<ROUTINE LB-ARCHIVE-LOOK (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Shelves of numbered discs smell of damp cardboard. On the reading table, ">
		<COND (<FSET? ,LB-SLEEVE ,OPENBIT> <TELL "an open cardboard sleeve lies apart from the rest.">)
			(T <TELL "a single cardboard sleeve lies apart from the rest.">)>
		<TELL " The only way out is back west into the cutting room." CR> <RTRUE>)>>

<ROUTINE LB-CUTTING-LOOK (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Warm lacquer smells of pear drops. ">
		<COND (<FSET? ,LB-CUTTER ,OPENBIT> <TELL "The cutter's inspection cover stands open.">)
			(T <TELL "The cutter stands under its inspection cover.">)>
		<TELL " The register stands beside a curl of lacquer. The control room is south, and a door east opens into the archive." CR> <RTRUE>)>>

<ROUTINE LB-CONTROL-LOOK (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Orange valves warm the air. ">
		<COND (<AND <IN? ,LB-STYLUS ,LB-PLAYER> <IN? ,LB-DISC ,LB-PLAYER>>
			<TELL "Nearby, the gramophone is ready to play, beside the routing switch.">)
			(T <TELL "The gramophone stands beside the routing switch.">)>
		<TELL " The studio is west. Doors lead north to the cutting room and south to the workshop." CR> <RTRUE>)>>

<ROUTINE LB-STATION-CLOCK-F ()
	<COND (<VERB? EXAMINE READ>
		<TELL "Salt has whitened the rim, but the glass still seals the face. The station clock is running: 9:35. Its spring movement does not depend on the generator. At 9:17 you heard the appeal begin; at 9:21 Ruth found Vane. You wrote both times in your casebook." CR>
		<RTRUE>)
		(<VERB? LISTEN> <TELL "Under the wind you can just hear it ticking, steady as a pulse. Whoever keeps it wound has kept it going through worse nights than this." CR> <RTRUE>)
		(<VERB? RUB> <TELL "The salt crust is gritty under your fingers and flakes away from the rim. The glass beneath is cold, and perfectly dry inside." CR> <RTRUE>)
		(<VERB? KNOCK> <TELL "The glass gives back a dull tap. The second hand does not so much as falter." CR> <RTRUE>)
		(<VERB? SPIN WIND> <TELL "There is no key in the case, and the clock needs no help from you. It is running perfectly well." CR> <RTRUE>)>>
<ROUTINE LB-CASEBOOK-F ()
	<COND (<VERB? EXAMINE READ>
		<TELL "The casebook has two columns: heard and seen. At 9:17 the appeal began; at 9:21 Vane was found. Your auditory note reads: two coughs, then “Even this old island can learn to speak.”" CR>
		<COND (,LB-CLOCK <TELL "Measured: the office hands date a voltage fault, not a death." CR>)>
		<COND (,LB-SOUND <TELL "Heard again: the appeal survives in a groove." CR>)>
		<COND (,LB-PROVENANCE <TELL "Authenticated: edge number, duration and cutting entry identify the recording." CR>)>
		<COND (,LB-ROUTE <TELL "Traversed: the service route bypasses the studio." CR>)>
		<COND (,LB-WEAPON <TELL "Matched: a brass rim, its notch and the wound." CR>)>
		<COND (,LB-TRACE <TELL "Matched: blood within a repaired heel and the passage print." CR>)>
		<COND (,LB-RUTH-CLEARED <TELL "Tested: the announcer mistook a heater lamp for a live feed." CR>)>
		<COND (,LB-EDITH-CLEARED <TELL "Tested: the doctor's bloodied dressing and her patient's interval agree." CR>)>
		<COND (,LB-TOMAS-CLEARED <TELL "Tested: mainland challenges place the operator at his key." CR>)>
		<COND (,LB-MOTIVE <TELL "Read and answered: wages, unissued shares, and a threatened destruction of the accounts." CR>)>
		<TELL "Notes record observations, not verdicts. Reconstructing the casebook organizes established facts." CR> <RTRUE>)
		(<VERB? RECONSTRUCT> <LB-RECONSTRUCT>)>>
<ROUTINE GO ()
	<V-VERSION> <CRLF>
	<SETG COMPACT-ROOM-LISTS T>
	<SETG HERE ,LB-LANDING> <SETG VERBOSE T> <SETG LIT T>
	<SETG FUMBLE-PROB 0>
	<SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER>
	<MOVE ,WINNER ,HERE>
	<TELL "You came to value Saint Bride's transmitter. Now Vane is dead and a gale has cut off the island. You noted the last broadcast in your casebook." CR CR>
	<TELL D ,HERE CR>
	<V-LOOK> <MAIN-LOOP>>

<SYNTAX USE OBJECT ON OBJECT = V-USE-ON>
<SYNTAX USE OBJECT WITH OBJECT = V-USE-WITH>
<SYNTAX COMPARE OBJECT WITH OBJECT = V-COMPARE>
<SYNTAX RECONSTRUCT OBJECT = V-RECONSTRUCT>
<SYNTAX HINT = V-HINTS>
<SYNONYM HINT HINTS HELP>
<SYNTAX ACCUSE OBJECT (FIND ACTORBIT) (IN-ROOM) = V-ACCUSE>
<SYNTAX SHOW OBJECT TO OBJECT (FIND ACTORBIT) = V-SHOW>

<ROUTINE V-USE-WITH () <TELL "That tool does not fit this mechanism." CR>>
<ROUTINE V-USE-ON () <TELL "That is not the right tool for this job." CR>>
<ROUTINE V-COMPARE () <LB-COMPARE>>

<GLOBAL HINT-KEY 0>
<GLOBAL HINT-LEVEL 0>

<ROUTINE SHOW-HINT (KEY ATTENTION DIRECTION ACTION COMMAND)
    <COND (<EQUAL? ,HINT-KEY .KEY>
           <COND (<L? ,HINT-LEVEL 4>
                  <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>)
          (T
           <SETG HINT-KEY .KEY>
           <SETG HINT-LEVEL 1>)>
    <COND (<EQUAL? ,HINT-LEVEL 1> <TELL .ATTENTION CR>)
          (<EQUAL? ,HINT-LEVEL 2> <TELL .DIRECTION CR>)
          (<EQUAL? ,HINT-LEVEL 3> <TELL .ACTION CR>)
          (T <TELL .COMMAND CR>)>
    <RTRUE>>

<ROUTINE V-HINTS ()
 <COND (<NOT ,LB-CLOCK>
        <SHOW-HINT 1
           "The stopped office clock may be recording a different event."
           "The generator room has a voltage chart."
           "Compare the chart with the office clock to date the power fault."
           "TAKE CHART in the generator room; COMPARE CHART WITH CLOCK in the office.">)
       (<NOT ,LB-SOUND>
        <SHOW-HINT 2
           "The appeal is six minutes you heard but have not examined."
           "The archive above the studio holds a recording sleeve."
           "Find the disc and a playback stylus, then play the disc on the control-room gramophone."
           "OPEN SLEEVE; TAKE DISC; TAKE STYLUS in workshop; FIT STYLUS; PUT DISC IN GRAMOPHONE; PLAY DISC.">)
       (<NOT ,LB-PROVENANCE>
        <SHOW-HINT 3
           "Anyone could have cut a disc. Whose voice is on this one?"
           "The cutting room logs every recording."
           "Take the disc to the cutting register and compare them."
           "COMPARE DISC WITH REGISTER in the cutting room.">)
       (<NOT ,LB-ROUTE>
        <SHOW-HINT 4
           "Someone reached the office without passing through the studio."
           "A hatch connects two rooms, but it is bolted."
           "Use the workshop spanner on the office hatch, then go through it."
           "USE SPANNER ON HATCH in the office; go through HATCH.">)
       (<NOT ,LB-WEAPON>
        <SHOW-HINT 5
           "Vane was struck with something heavy and round."
           "The cutting room has a machine with moving parts."
           "Examine the disc cutter; take its loose counterweight to the body and compare the rim with the wound."
           "EXAMINE CUTTER; TAKE WEIGHT; COMPARE WEIGHT WITH WOUND.">)
       (<NOT ,LB-TRACE>
        <SHOW-HINT 6
           "Blood marks the service passage."
           "One witness has repaired boots."
           "Bring the boots to the passage and compare the heel repair with the print."
           "TAKE BOOTS; COMPARE BOOTS WITH STAIN in the passage.">)
       (<NOT ,LB-RUTH-CLEARED>
        <SHOW-HINT 7
           "Ruth was near a microphone. She was not the voice."
           "Show her what you heard."
           "Show the disc to Ruth and test her account of the red lamp."
           "SHOW DISC TO RUTH.">)
       (<NOT ,LB-EDITH-CLEARED>
        <SHOW-HINT 8
           "Edith treated a cut. Whose blood is on that dressing?"
           "Open her medical bag."
           "Examine the dressing inside and show it to Edith."
           "OPEN BAG; EXAMINE DRESSING; SHOW DRESSING TO EDITH.">)
       (<NOT ,LB-TOMAS-CLEARED>
        <SHOW-HINT 9
           "Tomas was at the telegraph. Someone was at the other end."
           "A receipt names a mainland correspondent."
           "Read the telegraph receipt and show it to Tomas."
           "READ RECEIPT; SHOW RECEIPT TO TOMAS.">)
       (<NOT ,LB-MOTIVE>
        <SHOW-HINT 10
           "Ada has a reason, but a reason is not a proof."
           "The archive wage ledger tells a history."
           "Read the wage ledger and show it to Ada."
           "READ LEDGER; SHOW LEDGER TO ADA.">)
       (T
        <SHOW-HINT 11
           "The evidence is complete."
           "The casebook can be reconstructed."
           "Reconstruct the casebook, then confront a suspect in person."
           "RECONSTRUCT CASEBOOK; then ACCUSE a suspect.">)>>
<ROUTINE V-RECONSTRUCT () <TELL "Reconstruct the evidence in your casebook." CR>>
<ROUTINE V-SHOW () <TELL "That exhibit does not answer this person's difficulty." CR>>
<ROUTINE V-ACCUSE () <LB-ACCUSE>>

<ROUTINE LB-SLEEVE-F ()
	<COND (<VERB? EXAMINE READ>
		<TELL "A stiff sleeve, marked REHEARSAL in pencil. ">
		<COND (<FSET? ,LB-SLEEVE ,OPENBIT>
			<TELL "Its flap is open. ">
			<COND (<IN? ,LB-DISC ,LB-SLEEVE> <TELL "A lacquer disc is inside.">) (T <TELL "It is empty.">)>)
			(T <TELL "Its flap is folded tight.">)>
		<COND (<AND <IN? ,LB-LEDGER ,LB-ARCHIVE> <NOT <FSET? ,LB-LEDGER ,TOUCHBIT>>>
		       <TELL " Beneath the sleeve, the corner of a wage ledger pokes out.">)>
		<CRLF> <RTRUE>)
		(<VERB? SMELL> <TELL "Damp cardboard and pencil shavings." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Stiff card, softened at the corners by handling." CR> <RTRUE>)
		(<VERB? LOOK-UNDER> <COND (<AND <IN? ,LB-LEDGER ,LB-ARCHIVE> <NOT <FSET? ,LB-LEDGER ,TOUCHBIT>>> <TELL "Under the sleeve, the corner of a wage ledger pokes out." CR>) (T <TELL "Nothing but the scarred top of " THE ,LB-READING-TABLE ,PERIOD>)> <RTRUE>)>>
<ROUTINE LB-DISC-F ()
	<COND
		(<AND <VERB? ATTACK KICK> <EQUAL? ,PRSO ,LB-DISC>> <TELL "There is only one copy of those six minutes. You keep it intact." CR> <RTRUE>)
		(<VERB? EXAMINE READ>
		<TELL "An aluminium-based lacquer disc, sixteen inches across. Edge number A17; one continuous band, about six minutes at the marked speed. It requires the control-room gramophone and a playback stylus. The edge is chipped; the groove is sound." CR>
		<RTRUE>)
		(<VERB? PLAY> <LB-PLAY>)
		(<VERB? COMPARE> <LB-COMPARE>)
		(<VERB? SHOW> <LB-SHOW>)
		(<VERB? SMELL> <TELL "Faintly of lacquer, and of the cardboard of its sleeve." CR> <RTRUE>)
		(<VERB? RUB> <TELL "You hold it by the edge, as any engineer would. A thumb on the groove would leave a print for the needle to play." CR> <RTRUE>)
		(<VERB? LISTEN>
			<COND (<IN? ,LB-DISC ,LB-PLAYER> <LB-PLAY>)
				(T <TELL "The groove is silent. It needs a needle and a turntable." CR> <RTRUE>)>)
		(<VERB? SHAKE> <TELL "You do not shake sixteen inches of lacquer. It would crack like ice on a pond." CR> <RTRUE>)>>
<ROUTINE LB-WORKBENCH-F ()
	<COND (<VERB? EXAMINE SEARCH>
		<TELL "A scrap of black felt covers one corner, well away from the solder burns.">
		<COND (<AND <IN? ,LB-STYLUS ,LB-WORKSHOP> <NOT <FSET? ,LB-STYLUS ,TOUCHBIT>>>
		       <TELL " A sapphire playback stylus glints against the felt.">)>
		<CRLF> <RTRUE>)
		(<VERB? SMELL> <TELL "Rosin flux and scorched varnish." CR> <RTRUE>)
		(<VERB? RUB> <TELL "The wood is pitted with little craters where hot solder has dropped." CR> <RTRUE>)
		(<VERB? KNOCK> <TELL "Tools jump and rattle along the bench. The felt in the corner hardly stirs." CR> <RTRUE>)
		(<VERB? LOOK-UNDER> <TELL "Under the bench are crates of spare valves, packed in straw." CR> <RTRUE>)>>
<ROUTINE LB-STYLUS-F ()
	<COND (<VERB? EXAMINE>
		<TELL "A sapphire playback stylus, kept apart from the cutter to prevent a costly confusion. Its sapphire fits the control-room gramophone pickup. It is small enough to lose a fortune." CR> <RTRUE>)
		(<VERB? USE-ON>
			<COND (<EQUAL? ,PRSI ,LB-PLAYER> <LB-MOUNT>)
				(T <TELL "The stylus belongs on the control-room gramophone, not there." CR> <RTRUE>)>)
		(<VERB? RUB> <TELL "You keep your thumb off the sapphire tip. The steel shank is cool and finely made." CR> <RTRUE>)
		(<VERB? SHAKE> <TELL "It is so light you can hardly feel it move." CR> <RTRUE>)>>
<ROUTINE LB-PLAYER-F ()
	<COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
		<TELL "A spring-driven broadcast gramophone. The transmitter feed is disconnected, so any experiment will stay in this room." CR>
		<COND (<IN? ,LB-STYLUS ,LB-PLAYER> <TELL "The sapphire stylus is fitted to the pickup." CR>)
			(T <TELL "The pickup is bare; it takes the playback stylus from the workshop." CR>)>
		<COND (<IN? ,LB-DISC ,LB-PLAYER> <TELL "The lacquer disc rests on its platter." CR>)
			(T <TELL "The platter is empty; it wants the archive disc." CR>)>
		<COND (<AND <IN? ,LB-STYLUS ,LB-PLAYER> <IN? ,LB-DISC ,LB-PLAYER>> <TELL "It is ready to play." CR>)>
		<RTRUE>)
		(<VERB? USE-ON USE-WITH>
			<COND (<OR <AND <VERB? USE-ON> <EQUAL? ,PRSO ,LB-STYLUS>> <AND <VERB? USE-WITH> <EQUAL? ,PRSI ,LB-STYLUS>>> <LB-MOUNT>)
				(T <TELL "Only the workshop playback stylus fits the pickup." CR> <RTRUE>)>)
		(<VERB? PLAY LISTEN> <LB-PLAY>)
		(<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,LB-PLAYER> <EQUAL? ,PRSO ,LB-STYLUS>> <LB-MOUNT>)
		(<AND <VERB? PUT-ON> <EQUAL? ,PRSI ,LB-PLAYER> <EQUAL? ,PRSO ,LB-DISC>> <PERFORM ,V?PUT ,LB-DISC ,LB-PLAYER> <RTRUE>)
		(<VERB? PUT PUT-ON>
			<COND (<EQUAL? ,PRSI ,LB-PLAYER>
				<COND (<NOT <EQUAL? ,PRSO ,LB-DISC>> <TELL "Only the disc belongs on this platter." CR> <RTRUE>)>)>)
		(<VERB? OPEN CLOSE> <TELL "The platter stays open; the disc must lie flat on it." CR> <RTRUE>)
		(<VERB? SPIN> <TELL "You give the platter a push. It turns freely on its spindle and slowly comes to rest." CR> <RTRUE>)
		(<VERB? WIND> <TELL "You give the crank a few turns until the spring is firm. The motor is ready whenever a record is." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Machine oil and the faint, dusty sweetness of shellac." CR> <RTRUE>)
		(<VERB? RUB> <TELL "The turntable felt is soft and clean. Someone looks after this machine." CR> <RTRUE>)>>
<ROUTINE LB-MOUNT ()
	<COND (<IN? ,LB-STYLUS ,LB-PLAYER> <TELL "The pickup is already fitted." CR>)
		(<NOT <AND <HELD? ,LB-STYLUS> <ACCESSIBLE? ,LB-STYLUS> <ACCESSIBLE? ,LB-PLAYER>>>
		<TELL "You need the stylus in your hand, beside the gramophone, to fit it." CR>)
		(T <MOVE ,LB-STYLUS ,LB-PLAYER> <TELL "You fit the sapphire stylus to the pickup. It remains mounted on the gramophone until you take it again. ">
			<COND (<IN? ,LB-DISC ,LB-PLAYER> <TELL "The gramophone is ready to play." CR>)
				(T <TELL "The gramophone is ready for the archive disc." CR>)>)>
	<RTRUE>>
<ROUTINE LB-PLAY ()
	<COND (<NOT <ACCESSIBLE? ,LB-PLAYER>> <TELL "The playback apparatus is in the control room." CR>)
		(<NOT <IN? ,LB-DISC ,LB-PLAYER>> <TELL "Put the archive disc in the gramophone first." CR>)
		(<AND <NOT <IN? ,LB-STYLUS ,LB-PLAYER>> <HELD? ,LB-STYLUS>> <TELL "The pickup is bare. You are carrying the playback stylus; fit it to the gramophone first." CR>)
		(<NOT <IN? ,LB-STYLUS ,LB-PLAYER>> <TELL "The pickup is bare. Bring the stylus from the workshop and fit it to " THE ,LB-PLAYER ,PERIOD>)
		(T <COND (<NOT ,LB-SOUND> <SCORE-UPD 3>)> <SETG LB-SOUND T>
		<TELL "The disc turns. Ada's voice asks the mainland for help. A gull coughs twice; she says, “Even this old island can learn to speak.”|Two coughs, then that sentence: the sequence you noted in your casebook, now turning beneath a needle. A later stutter repeats the first syllable with mechanical patience. This appeal existed in a groove before it was supposedly spoken live.|At the centre, a pencilled timing mark sets the start at 9:17. Six minutes would carry the voice past 9:22. Ruth in the studio may recognise the rehearsal; the cutting register can authenticate its origin." CR>)>
	<RTRUE>>

<ROUTINE LB-BOARD-F ()
	<COND (<VERB? EXAMINE READ>
		<TELL "The appeal board smells of fresh varnish. It lists tonight's order: 9:12 power test; 9:16 Ruth leaves office; 9:17 Ada speaks; 9:21 Ruth discovers Vane. Ruth wrote the last entry in a hand no longer fit for broadcasting. The two public times agree with your casebook." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Turpentine and new varnish. The board was lettered today." CR> <RTRUE>)
		(<VERB? RUB> <TELL "The varnish is still faintly tacky. Your fingertip leaves a print beside the 9:17 line, and you wipe it away with your handkerchief." CR> <RTRUE>)
		(<VERB? KNOCK> <TELL "Thin plywood, hollow as a drum. It rattles on its nail." CR> <RTRUE>)
		(<VERB? LOOK-BEHIND> <TELL "You tilt the board on its nail. Behind it is only a paler oblong of wall where an older notice used to hang." CR> <RTRUE>)>>

<ROUTINE LB-OFFICE-CLOCK-F ()
	<COND (<VERB? EXAMINE READ>
		<TELL "The office clock reads 9:12. Beneath it: SYNCHRONOUS MOVEMENT -- RESTART BY HAND AFTER UNDERVOLTAGE. The winding knob is innocent; this clock never had a spring. ">
		<COND (,LB-CLOCK <TELL "The voltage chart has explained it: the hands date the 9:12 power fault, not the death." CR>)
			(T <TELL "Its time needs an independent witness." CR>)>
		<RTRUE>)
		(<VERB? COMPARE> <LB-COMPARE>)
		(<VERB? LISTEN> <TELL "You put your ear close. An electric clock like this should hum faintly while it runs; this one is silent." CR> <RTRUE>)
		(<VERB? RUB> <TELL "The bakelite case is cool and smooth under your hand." CR> <RTRUE>)
		(<VERB? KNOCK> <TELL "You tap the glass. The hands do not stir." CR> <RTRUE>)
		(<VERB? SPIN> <TELL "You leave the hands exactly where they are. Until something explains them, they are evidence." CR> <RTRUE>)>>

<ROUTINE LB-BODY-F ()
	<COND (<VERB? EXAMINE SEARCH>
		<TELL "One blow behind the ear. No struggle, no long chase. The body has stiffened in the attitude of someone signing away another person's future. A crescent of brass dust marks the wound. The crescent is interrupted by one narrow gap. ">
		<COND (,LB-WEAPON <TELL "The notched brass counterweight made it. ">)
			(T <TELL "Whatever made it had a matching notch in its edge. ">)>
		<COND (,LB-CLOCK <TELL "The office clock records the electrical fault; the wound belongs to the later interval." CR>)
			(T <TELL "The office clock has yet to account for its stopped hands." CR>)>
		<RTRUE>)
		(<VERB? COMPARE> <LB-COMPARE>)
		(<VERB? SMELL> <TELL "Bay rum and cigar smoke, and beneath them the flat, coppery smell you noticed from the door." CR> <RTRUE>)
		(<VERB? RUB> <TELL "His hand is cold, and the fingers have begun to stiffen. You let it rest where it was." CR> <RTRUE>)
		(<VERB? MOVE PUSH> <TELL "You will not move him. The police will want him as he was found, and so do you." CR> <RTRUE>)
		(<VERB? LOOK-UNDER> <TELL "Under the chair there is only a dropped fountain pen, its cap still on." CR> <RTRUE>)
		(<VERB? KICK ATTACK MUNG STRIKE KISS> <TELL "Whatever you think of Julian Vane, he is past answering for it." CR> <RTRUE>)
		(<VERB? PUT-ON PUT> <COND (<EQUAL? ,PRSI ,LB-BODY> <TELL "You lay nothing on him. Hold an exhibit up to the wound and compare them instead." CR> <RTRUE>)>)>>

<ROUTINE LB-MICROPHONE-F ()
	<COND
		(<VERB? LOOK-BEHIND> <TELL "The cable loops back through a hole in the floor. The lamp on its collar tells you nothing about what happened at the far end." CR> <RTRUE>)
		(<VERB? EXAMINE>
		<TELL "The felt around the microphone smells of old tobacco. The microphone wears a red supply lamp. Its tiny plate says HEATER, not ON AIR. It shows that the microphone is warm, not that its voice reaches the transmitter. Ruth has been treating the two as synonymous." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "You lean close. The microphone gives you nothing back but a faint tick from its warm casing." CR> <RTRUE>)
		(<VERB? RUB> <TELL "The casing is warm under your fingers, warmer than anything else in the studio." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Hot dust and singed felt, the smell of a small element left on for hours." CR> <RTRUE>)
		(<VERB? KNOCK>
			<TELL "You tap the grille. ">
			<COND (,LB-RUTH-CLEARED
				<TELL "Ruth waits for the rattle to die. “You and I heard that. If you want to know whether the mainland did, ask the mainland.”" CR>)
				(T <TELL "Ruth lifts one finger, the way she must have done to silence guests. “The grille is warm. That used to be enough for me.” She turns the collar until its plate faces you." CR>)>
			<RTRUE>)>>

<ROUTINE LB-SWITCH-F ()
	<COND
		(<VERB? LOOK-BEHIND> <TELL "Two cloth-covered leads disappear into the rack, tagged in pencil. Different sources, the same wire out to sea." CR> <RTRUE>)
		(<VERB? EXAMINE READ>
		<TELL "The routing switch selects MIC or DISC independently of the microphone's red heater lamp. It was found at DISC. A wax dab under its guard records that position; turning it now would tell you nothing about then. The gramophone supplies the second feed." CR> <RTRUE>)
		(<VERB? TURN SPIN PUSH MOVE> <TELL "The transmitter is isolated. You test the routing lever without disturbing the wax witness mark: MIC and DISC are independent of the studio heater lamp." CR> <RTRUE>)
		(<VERB? RUB> <TELL "The bakelite lever is smooth and cool. Under the guard the wax feels brittle; one careless shove would crumble it." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Somewhere in the rack behind it a relay ticks once, then is quiet." CR> <RTRUE>)>>

<ROUTINE LB-CUTTER-F ()
	<COND (<VERB? EXAMINE SEARCH>
		<FSET ,LB-CUTTER ,OPENBIT>
		<COND (<IN? ,LB-WEIGHT ,LB-CUTTER> <TELL "Inside its open cover, a loose brass counterweight rests in a cradle." CR>)>
		<TELL "The cutter engraves lacquer on an aluminium base. Its inspection cover lifts without a tool. The register records every cut by edge number and duration." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Warm machine oil and lacquer, strongest around the turntable." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Silent. The motor is switched off at the wall." CR> <RTRUE>)
		(<VERB? RUB> <TELL "The steel bed of the turntable is cold and polished smooth." CR> <RTRUE>)
		(<VERB? SPIN> <TELL "The heavy turntable moves a quarter of the way round under your hand and stops." CR> <RTRUE>)>>

<ROUTINE LB-REGISTER-F ()
	<COND (<VERB? EXAMINE READ>
		<TELL "The register sits on a sloping stand beside the cutter. It has two entries: 8:10, R. Bell, B03, two-minute microphone test, destroyed; 8:40, A. Mercer, A17, six-minute appeal, completed. Both were cut before the gale reached the aerial. ">
		<COND (,LB-PROVENANCE <TELL "The A17 entry has been matched to the disc you heard." CR>)
			(T <TELL "Compare the actual disc with this register after hearing it." CR>)>
		<RTRUE>)
		(<VERB? COMPARE> <LB-COMPARE>)
		(<VERB? RUB> <TELL "Good heavy paper, ruled in red. The pencil entries have not smudged." CR> <RTRUE>)
		(<VERB? LOOK-UNDER> <TELL "Under the stand is only a box of blank aluminium discs, still in their wrapping." CR> <RTRUE>)>>

<ROUTINE LB-GENERATOR-F ()
	<COND
		(<VERB? LAMP-OFF> <TELL "You leave the flywheel running. The last person to lose the light in this building is still upstairs." CR> <RTRUE>)
		(<VERB? EXAMINE>
		<TELL "The generator shudders on its rubber feet, powering the lights and clocks. Accumulators buffer the transmitter; a small voltage sag can stop an office clock without silencing the station. Its mechanical recorder stamps the voltage chart independently of the electric clocks." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "A deep, steady thump, so regular you stop hearing it until you listen. Beneath it the recording instrument ticks off the minutes." CR> <RTRUE>)
		(<VERB? RUB> <TELL "The casing is hot and shivering. Your hand comes away grey with oily soot." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Diesel, hot oil and scorched rubber." CR> <RTRUE>)
		(<VERB? KICK> <TELL "You would only hurt your foot, and every light in the station hangs on this engine." CR> <RTRUE>)>>

<ROUTINE LB-CHART-F ()
	<COND (<VERB? EXAMINE READ>
		<TELL "The voltage chart records a brief fall below clock-running voltage at 9:12 and normal supply at 9:13. Every later minute is steady. The mechanical recorder and the station clock agree on the minute. The office hands have a different story to tell." CR> <RTRUE>)
		(<VERB? COMPARE> <LB-COMPARE>)
		(<VERB? SMELL> <TELL "Violet recorder ink and warm machine oil." CR> <RTRUE>)
		(<VERB? RUB> <TELL "The paper is glazed, so the ink lies on the surface. The trace is quite dry." CR> <RTRUE>)>>

<ROUTINE LB-STAIN-F ()
	<COND (<VERB? EXAMINE SEARCH>
		<COND (<NOT ,LB-STAIN-SEEN> <SCORE-UPD 2>)> <SETG LB-STAIN-SEEN T> <TELL "Up close the damp stone smells of hot rubber. The stain is a heel print in diluted blood, pointing away from the office hatch. One square repair has been fixed diagonally across its edge, making a distinctive diamond interruption. ">
		<COND (,LB-TRACE <TELL "The repaired heel of Ada's boots fills it exactly." CR>)
			(T <TELL "It is precise enough to test against a real heel, not merely imagine a similar shape." CR>)>
		<RTRUE>)
		(<VERB? COMPARE> <LB-COMPARE>)
		(<VERB? SMELL> <TELL "Wet stone, and under it something faintly metallic." CR> <RTRUE>)
		(<VERB? RUB KICK> <TELL "You keep well clear of it. A smudged print is no use to anyone." CR> <RTRUE>)>>

<ROUTINE LB-TABLE-F ()
	<COND (<VERB? EXAMINE SEARCH>
		<TELL "Glass dust from a broken tumbler clings to the scrubbed grain of the table. Two cups have gone cold. Edith keeps looking at the cup opposite hers; she and Ruth were here together during the appeal. Her medical bag is within reach, with permission to inspect it." CR> <RTRUE>)
		(<VERB? KNOCK> <TELL "Solid deal, scrubbed white. The cups jump in their saucers, and Edith steadies them without looking." CR> <RTRUE>)
		(<VERB? RUB> <TELL "The grain is rough from scrubbing, and here and there something catches at your fingertip like grit." CR> <RTRUE>)
		(<VERB? LOOK-UNDER> <TELL "Only the flagstones, still damp from a recent mopping." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Carbolic soap and stewed tea." CR> <RTRUE>)>>

<ROUTINE LB-BAG-F ()
	<COND
		(<VERB? OPEN SEARCH LOOK-INSIDE>
		<COND (<NOT <FSET? ,LB-BAG ,OPENBIT>>
			<FSET ,LB-BAG ,OPENBIT> <TELL "Edith turns the clasp for you. ">)>
		<COND (<IN? ,LB-DRESSING ,LB-BAG>
			<TELL "Beneath a spare roll of gauze is a bloodied dressing." CR>
			<THIS-IS-IT ,LB-DRESSING>)
			(T <TELL "Edith holds the bag open. Spare gauze and a roll of instruments, nothing else from tonight." CR>)>
		<RTRUE>)
		(<VERB? EXAMINE>
		<TELL "A medical bag, kept private rather than locked. Edith has given permission to inspect it. ">
		<COND (<FSET? ,LB-BAG ,OPENBIT>
			<TELL "It stands open now. ">
			<COND (<IN? ,LB-DRESSING ,LB-BAG> <TELL "A bloodied dressing rests inside.">) (T <TELL "The evidence has been removed.">)>)
			(T <TELL "It is still closed.">)>
		<CRLF> <RTRUE>)
		(<VERB? SMELL> <TELL "Carbolic, iodine and old leather." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Good leather, much mended. The clasp is worn smooth with use." CR> <RTRUE>)>>
<ROUTINE LB-DRESSING-F ()
	<COND (<VERB? EXAMINE READ>
		<COND (<NOT ,LB-DRESSING-SEEN> <SCORE-UPD 2>)> <SETG LB-DRESSING-SEEN T> <TELL "The bloodied dressing bears the time 9:17 and initials R.B. in Edith's tidy hand. Three tiny glass fragments adhere to it. A surface cut, not a head wound. ">
		<COND (,LB-EDITH-CLEARED <TELL "Edith has named the patient: Ruth Bell." CR>)
			(T <TELL "Show it to Edith and ask whose blood required the discretion." CR>)>
		<RTRUE>)
		(<VERB? SHOW> <LB-SHOW>)
		(<VERB? SMELL> <TELL "Iodine, and the stale sweetness of dried blood." CR> <RTRUE>)>>

<ROUTINE LB-TELEGRAPH-F ()
	<COND (<VERB? EXAMINE>
		<TELL "The telegraph is a two-way landline. Messages are challenged minute by minute, with unpredictable reply groups; the mainland stamps its acknowledgement on the receipt. No recorded local performance could answer those challenges." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "The sounder clicks in short bursts: a coast station passing the weather, a silence, then more." CR> <RTRUE>)
		(<VERB? RUB PUSH> <TELL "You keep your hand off the key. One careless touch would send nonsense to the mainland under Tomas's name." CR> <RTRUE>)>>

<ROUTINE LB-RECEIPT-F ()
	<COND (<VERB? EXAMINE READ>
		<COND (<NOT ,LB-RECEIPT-SEEN> <SCORE-UPD 2>)> <SETG LB-RECEIPT-SEEN T> <TELL "The telegraph receipt carries mainland challenges and Tomas's correct returns at every minute from 9:16 through 9:22. The far-end stamps are intact. Between them, an outgoing message asks a bookmaker for another week. ">
		<COND (,LB-TOMAS-CLEARED <TELL "Tomas has owned to both sides of the strip." CR>)
			(T <TELL "Show it to Tomas; the shame and the alibi are on the same strip." CR>)>
		<RTRUE>)
		(<VERB? SHOW> <LB-SHOW>)
		(<VERB? RUB> <TELL "Thin paper tape gummed onto a backing form. The mainland stamps are pressed deep into it." CR> <RTRUE>)>>

<ROUTINE LB-AERIAL-F ()
	<COND (<VERB? EXAMINE>
		<TELL "The aerial sings through the rain. The gulls have left. The double cough you heard behind the appeal is absent from this wet iron. Somewhere a voice has carried better weather into the storm." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "The wires hum one low note, which rises whenever a gust comes." CR> <RTRUE>)
		(<VERB? RUB> <TELL "You keep your hands to yourself. A transmitting aerial is no thing to grab in the rain." CR> <RTRUE>)
		(<VERB? CLIMB-FOO CLIMB-UP> <TELL "Not in this wind, and not without a harness." CR> <RTRUE>)>>

<ROUTINE LB-LAMP-F ()
	<COND
		(<VERB? LISTEN> <TELL "Each raindrop makes a dry little hiss. The lamp has no way of telling you whose voice is on the carrier." CR> <RTRUE>)
		(<VERB? EXAMINE READ>
		<TELL "The green signal lamp follows the transmitter carrier. It cannot distinguish a live voice from a record, or truth from a man being paid to read it. From here the studio's red lamp is invisible: no outside witness could have seen it." CR> <RTRUE>)
		(<VERB? RUB> <TELL "The glass is hot. Raindrops hiss and vanish where they strike it." CR> <RTRUE>)
		(<VERB? LOOK-BEHIND> <TELL "Its cable runs down the mast to the transmitter below." CR> <RTRUE>)>>

<ROUTINE LB-BOOTS-F ()
	<COND (<VERB? EXAMINE SEARCH>
		<TELL "Ada's leather boots, offered without grace. The left heel has a square leather repair set diagonally across the edge. Rust-red moisture remains in its stitching. A deliberate repair, not the shape of an ordinary heel. Ada permits you to carry them; her permission sounds like a challenge." CR> <RTRUE>)
		(<VERB? COMPARE> <LB-COMPARE>)
		(<VERB? SMELL> <TELL "Wet leather and dubbin, and something sour in the stitching." CR> <RTRUE>)
		(<VERB? RUB> <TELL "The leather is still damp, though the bunkroom is dry." CR> <RTRUE>)
		(<VERB? LOOK-INSIDE> <TELL "Nothing inside but a worn insole, shaped by years of Ada's feet." CR> <RTRUE>)
		(<VERB? WEAR> <TELL "They are a size too small for you, and they are evidence." CR> <RTRUE>)>>

<ROUTINE LB-ROSTER-F ()
	<COND (<VERB? EXAMINE READ>
		<TELL "The maintenance roster assigns Ada the 9:15 inspection beneath the office. The service hatch has a square spindle; the workshop spanner operates it from either side. Ada signed the spanner back at 9:20. Ruth and Edith are assigned to the kitchen, Tomas to the landline. This is duty, not proof of obedience." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Cheap paper held by a single drawing pin. The initials on it are in several hands." CR> <RTRUE>)
		(<VERB? LOOK-BEHIND> <TELL "You lift the corner. Behind it is only distemper, a little paler where the light never reaches." CR> <RTRUE>)>>

<ROUTINE LB-LEDGER-F ()
	<COND (<VERB? EXAMINE READ>
		<COND (<NOT ,LB-LEDGER-SEEN> <SCORE-UPD 3>)> <SETG LB-LEDGER-SEEN T> <TELL "The wage ledger records eleven years of deductions for transmitter shares that were never issued. Mercer, H.: deceased; balance carried forward. Ada's father died still paying for a station he did not own. Vane has marked the accounts for destruction after tomorrow's sale. Ada is the surviving Mercer. These figures have left her something to answer for her father." CR> <RTRUE>)
		(<VERB? SHOW> <LB-SHOW>)
		(<VERB? SMELL> <TELL "Mildew and old ink. It has been kept somewhere damp for years." CR> <RTRUE>)
		(<VERB? SHAKE> <TELL "Nothing falls from between the pages." CR> <RTRUE>)
		(<VERB? RUB> <TELL "The cloth cover is worn through at the spine." CR> <RTRUE>)>>

<ROUTINE LB-VANE-F ()
	<COND (<VERB? EXAMINE>
		<TELL "Vane owned Saint Bride and treated its inhabitants as replaceable components. Each of the four survivors has a reason to hate him. A reason is not a route through an office wall." CR> <RTRUE>)>>

<ROUTINE LB-BROADCAST-F ()
	<COND (<VERB? EXAMINE>
		<TELL "At 9:17 Ada's voice began the six-minute appeal. Ruth found Vane at 9:21. The investigation must distinguish the continuing voice from the continuing presence of its owner. Your casebook can reconstruct the evidence when the experiments are complete." CR> <RTRUE>)>>

<ROUTINE LB-SPANNER-F ()
	<COND (<VERB? EXAMINE> <TELL "A square-socket service spanner, made for the office hatch. There is only one; it is quite large enough to be absent conspicuously." CR> <RTRUE>)
		(<VERB? USE-ON>
			<COND (<EQUAL? ,PRSI ,LB-HATCH> <LB-OPEN-HATCH>)
				(T <TELL "The spanner operates the service hatch, not that." CR> <RTRUE>)>)
		(<VERB? SHAKE> <TELL "It is heavy and well balanced. Inside, the square socket is worn bright." CR> <RTRUE>)
		(<VERB? RUB> <TELL "The handle is gritty with dried oil." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Machine oil and iron." CR> <RTRUE>)>>
<ROUTINE LB-HATCH-F ()
	<COND (<VERB? EXAMINE>
		<COND (<FSET? ,LB-HATCH ,OPENBIT> <TELL "The hatch stands open. Fresh blood has dried along the underside of its square spindle, where a hand or a heel brushed it. The passage and office are connected now." CR>)
			(T <TELL "A flush service hatch with a square spindle. Ordinary fingers cannot turn it. The service spanner in the workshop was made for the job." CR>)> <RTRUE>)
		(<VERB? USE-ON USE-WITH OPEN UNLOCK>
			<COND (<OR <AND <VERB? USE-ON> <EQUAL? ,PRSO ,LB-SPANNER>> <AND <VERB? USE-WITH OPEN UNLOCK> <EQUAL? ,PRSI ,LB-SPANNER>>> <LB-OPEN-HATCH>)
				(<FSET? ,LB-HATCH ,OPENBIT> <TELL "The hatch is already open." CR> <RTRUE>)
				(T <TELL "Only the square service spanner fits; the hatch will not open without it." CR> <RTRUE>)>)
		(<VERB? CLOSE>
			<COND (<FSET? ,LB-HATCH ,OPENBIT> <FCLEAR ,LB-HATCH ,OPENBIT> <TELL "You lower the hatch. The square bolt falls home." CR>)
				(T <TELL "The hatch is already bolted shut." CR>)>
			<RTRUE>)
		(<VERB? KNOCK>
			<COND (<FSET? ,LB-HATCH ,OPENBIT>
				<TELL "The rim gives a sharp tap. Through the opening you can hear it fall away on the other side." CR>)
				(<HERE? LB-PASSAGE>
				<TELL "Your knuckles ring on the iron underside. Nothing stirs in the office above." CR>)
				(T <TELL "The hatch gives back a hollow boom, and somewhere below the sound runs away along a tunnel." CR>)>
			<RTRUE>)
		(<VERB? LISTEN> <LB-HATCH-AUDIO>)
		(<VERB? RUB> <TELL "The iron is cold. The square spindle stands proud of the plate, its corners worn bright." CR> <RTRUE>)>>
<ROUTINE LB-PEN-F ()
	<COND (<VERB? EXAMINE>
		<TELL "A black fountain pen on a short desk chain. The blotter has a felt groove the right size for it. ">
		<COND (,LB-PEN-STILL <TELL "The pen is resting in the felt." CR>)
			(T <TELL "The floor trembles, nudging its barrel against the inkwell. The stopped clock has nothing to do with that tick." CR>)>)
		(<VERB? LISTEN>
			<COND (,LB-PEN-STILL <TELL "The felt swallows the sound." CR>)
				(T <TELL "The ticking is the barrel touching brass, not a clock moving." CR>)>)
		(<VERB? TOUCH RUB>
			<COND (,LB-PEN-STILL <TELL "Soft felt grips the barrel. It cannot roll back to the brass on its own." CR>)
				(T <TELL "The barrel goes quiet under your finger. As soon as you let go, it ticks against the rim again." CR>)>)
		(<VERB? PUSH>
			<COND (,LB-PEN-STILL <TELL "The pen is already quiet in its felt groove." CR>)
				(T <SETG LB-PEN-STILL T>
				   <TELL "You roll the pen into the felt groove. The ticking stops; the floorboards go right on trembling." CR>)>)
		(<VERB? MOVE RAISE>
			<COND (,LB-PEN-STILL <SETG LB-PEN-STILL <>>
				<TELL "You lift the pen out of the felt. Against the brass rim it starts ticking again." CR>)
				(T <TELL "The desk chain gives you just enough room to move the pen between the felt and the brass rim." CR>)>)
		(<VERB? TAKE>
			<TELL "The desk chain is too short to take it, but there is room to move it from the inkwell into the felt." CR>)
		(T <RFALSE>)>
	<RTRUE>>

<ROUTINE LB-HATCH-AUDIO ()
	<COND (<HERE? LB-OFFICE>
		<COND (<FSET? ,LB-HATCH ,OPENBIT>
			<TELL "The diesel's pulse comes up through the open square as plainly as if it stood beside the desk. In the hall you would never know there was a passage under this floor." CR>)
			(T <COND (<NOT ,LB-PEN-STILL>
				<TELL "A pen ticks against the brass inkwell as the floorboards tremble. ">)>
			<TELL "Through the shut hatch you feel the engine more than you hear it." CR>)>)
		(<FSET? ,LB-HATCH ,OPENBIT>
			<TELL "The diesel beats behind you. ">
			<COND (,LB-PEN-STILL <TELL "The tapping upstairs has stopped, but the diesel runs on." CR>)
				(T <TELL "Above it, a faint ticking comes through the opening: something small on the desk is being shaken by something two rooms away." CR>)>)
		(T <TELL "Water drips off the conduit. To the south is the slow diesel beat; the shut plate cuts out the office altogether." CR>)>
	<RTRUE>>

;"A single governor change is audible only where the open route carries it.
  It changes no evidence, and closing the iron restores the original test."
<ROUTINE I-LB-GOVERNOR ()
	<COND (<AND <HERE? LB-OFFICE LB-PASSAGE> <FSET? ,LB-HATCH ,OPENBIT>>
		<TELL CR "The diesel misses half a beat as its load changes. ">
		<COND (,LB-PEN-STILL
			<TELL "You hear just the engine this time. The other sound was never a second machine." CR>)
			(<HERE? LB-OFFICE>
			<TELL "For that instant the pen on the desk stops ticking. Then both sounds come back together." CR>)
			(T <TELL "The little ticking overhead stops with it. Then the big sound below and the small one above resume together." CR>)>
		<RTRUE>)>
	<RFALSE>>

<ROUTINE LB-OPEN-HATCH ()
	<COND (<NOT <AND <HELD? ,LB-SPANNER> <ACCESSIBLE? ,LB-SPANNER> <ACCESSIBLE? ,LB-HATCH>>>
		<TELL "Hold the service spanner within reach of the hatch." CR>)
		(<FSET? ,LB-HATCH ,OPENBIT> <TELL "The hatch is already open." CR>)
		(T <FSET ,LB-HATCH ,OPENBIT> <TELL "The bolt turns. You lift the hatch on its counterbalanced hinges. Warm air rises, carrying oil and wet brick." CR>
		   <ENABLE <QUEUE I-LB-GOVERNOR 3>>)>
	<RTRUE>>

;"Both direct and indirect evidence objects expose the verb for reader menus."
<ROUTINE LB-PAIR? (A B)
	<AND <OR <AND <EQUAL? ,PRSO .A> <EQUAL? ,PRSI .B>> <AND <EQUAL? ,PRSO .B> <EQUAL? ,PRSI .A>>>
		<ACCESSIBLE? .A> <ACCESSIBLE? .B>>>
<ROUTINE LB-COMPARE ()
	<COND (<LB-PAIR? ,LB-WEIGHT ,LB-BODY>
		<COND (<NOT ,LB-WEAPON> <SCORE-UPD 5>)> <SETG LB-WEAPON T>
		<TELL "The crescent on the brass rim fits the wound. A tiny broken notch matches the missing interruption in the bruise; blood remains behind the weight's retaining lug. This is the weapon, carried from the cutting room and put back after the blow. You preserve it in the casebook as a measurement, not a flourish." CR>)
		(<LB-PAIR? ,LB-CHART ,LB-OFFICE-CLOCK>
		<COND (<NOT ,LB-CLOCK> <SCORE-UPD 3>)> <SETG LB-CLOCK T>
		<TELL "9:12 aligns exactly: voltage fell, the synchronous office clock stalled, and nobody restarted it. The stopped hands date an electrical fault, not a killing. The murder belongs between Ruth leaving Vane alive at 9:16 and finding him at 9:21. You rule a new interval in the casebook." CR>)
		(<LB-PAIR? ,LB-DISC ,LB-REGISTER>
		<COND (<NOT ,LB-SOUND> <TELL "Matching the number is not enough: hear what this disc actually contains before identifying it as the transmitted appeal." CR>)
			(T <COND (<NOT ,LB-PROVENANCE> <SCORE-UPD 5>)> <SETG LB-PROVENANCE T> <TELL "A17, six minutes, Ada Mercer, 8:40. Number, duration and the gull cough all agree. Ruth's two-minute test cannot be this disc. The entry attributes this complete appeal to Ada before the scheduled broadcast. The register proves advance preparation; it cannot establish who started playback or where anyone went." CR>)>)
		(<LB-PAIR? ,LB-BOOTS ,LB-STAIN>
		<COND (<NOT ,LB-STAIN-SEEN> <TELL "Examine the stain closely before choosing what to compare." CR>)
			(T <COND (<NOT ,LB-TRACE> <SCORE-UPD 5>)> <SETG LB-TRACE T> <TELL "The square heel repair fills the diamond interruption exactly. Blood is caught inside the repair stitching, not painted on the sole: these boots walked through wet blood away from Vane's office. The matching smear on the hatch is above them. The measurements describe a journey; they do not supply its explanation." CR>)>)
		(T <TELL "These do not share a useful measurement. A comparison needs matching times, dimensions or distinctive marks, with both physical exhibits within reach." CR>)>
	<RTRUE>>

<ROUTINE LB-RUTH-F ()
	<COND (<LB-MANNERS ,LB-RUTH> <RTRUE>)
		(<VERB? EXAMINE>
		<TELL "Ruth Bell has the trained stillness of an announcer whose next line will ruin someone. Ask her about the microphone, the broadcast, or Vane." CR>
		<COND (<HELD? ,LB-BLUE-CUP> <TELL "She catches sight of the blue cup and puts her free hand flat on the felt-lined ledge." CR>)>
		<COND (,LB-RUTH-CLEARED <TELL "She has stopped watching the red lamp. When you are ready, she will make the station's first honest announcement tonight." CR>)> <RTRUE>)
		(<VERB? TELL>
			<COND (<EQUAL? ,PRSI ,LB-TEA-TOPIC ,LB-BLUE-CUP> <LB-RUTH-TEA-TOPIC>)
				(<EQUAL? ,PRSI ,LB-MICROPHONE>
				<TELL "“Ada asked me to leave the lamp on. I did. Vane wouldn’t come: at 9:16 I left him alive, then broke a glass in the kitchen. Edith dressed my hand.” Ruth rubs a fleck of felt from the stamped plate. “I thought the red meant live. It says HEATER. Funny how small a word can get when you don’t want to read it.”" CR>)
				(<EQUAL? ,PRSI ,LB-DISC ,LB-BROADCAST>
					<COND (,LB-RUTH-CLEARED <TELL "Ruth leans to the grille, then steps away from it. “Six minutes of her voice. I never saw her at the microphone during the appeal; I only heard her. That leaves her enough time to go below and come back. Put that in your notes, not ‘Ruth saw Ada.’”" CR>)
						(T <TELL "“I heard Ada all through the appeal.” Ruth turns towards the microphone as if someone were about to speak into it. “I was in the kitchen. If you bring me the recording, ask me what I recognise. Don’t ask me where she sat.”" CR>)>)
				(<EQUAL? ,PRSI ,LB-VANE> <TELL "“At 9:16 I left him alive in the office. Edith saw me enter the kitchen straight away. At 9:21 I left her there and found him dead. He owed us wages. That doesn't make what happened a pay rise.”" CR>)
				(T <TELL "“Ask me about the microphone, the broadcast, or Vane. I can tell you what I saw. What I heard appears more troublesome.”" CR>)> <RTRUE>)
		(<AND <VERB? SHOW GIVE> <EQUAL? ,PRSO ,LB-BLUE-CUP> <EQUAL? ,PRSI ,LB-RUTH>>
		 <LB-RUTH-CUP>)
		(<VERB? SHOW GIVE> <LB-SHOW>)
		(<VERB? ACCUSE> <LB-ACCUSE>)
		(<VERB? LISTEN>
			<COND (,LB-RUTH-CLEARED
				<TELL "Ruth begins the station call, stops, then tries a first line that isn't the station's. “I was in the kitchen,” she says quietly. The red lamp burns on." CR>)
				(T <TELL "Ruth is murmuring the station call under her breath, over and over, as if to keep her voice in working order: “Saint Bride calling. Saint Bride calling.”" CR>)>
			<RTRUE>)
		(<VERB? RUB> <TELL "Ruth steps back before your hand reaches her sleeve. “I am quite steady, thank you.”" CR> <RTRUE>)>>
<ROUTINE LB-EDITH-F ()
	<COND (<LB-MANNERS ,LB-EDITH> <RTRUE>)
		(<VERB? EXAMINE>
		<COND (<EQUAL? ,LB-TEA-SCENE 3>
			<TELL "Both Edith's hands lie open on the table. The empty chair is drawn out." CR>)
			(T <TELL "Edith Shaw is washing her hands by rubbing them together, without water." CR>)>
		<TELL "Her medical bag is within reach. Ask about the bag, the broadcast, Vane, or the tea." CR>
		<COND (,LB-EDITH-CLEARED <TELL "Now that the patient is named, she has the plain impatience of a doctor kept from useful work." CR>)> <RTRUE>)
		(<VERB? TELL>
			<COND (<EQUAL? ,PRSI ,DETAIL-CUPS ,LB-BLUE-CUP> <LB-EDITH-TEA-TOPIC>)
				(<EQUAL? ,PRSI ,LB-BAG ,LB-DRESSING>
				<COND (,LB-EDITH-CLEARED <TELL "“Ruth's cut hand, from 9:16 to 9:21. She was beside me throughout the appeal until she went to fetch Vane. We were both afraid he would dismiss her for breaking the glass. A splendid standard for an employer.”" CR>)
					(T <TELL "“The blood in my bag belongs to a patient. You may inspect it. I will not make medical privacy look less suspicious merely to suit you.”" CR>)>)
				(<EQUAL? ,PRSI ,LB-BROADCAST> <TELL "“I heard the appeal from the kitchen. Ruth came in at 9:16, before it started, and stayed until 9:21. A voice through a wall is not a medical observation of its owner.”" CR>)
				(<EQUAL? ,PRSI ,LB-VANE> <TELL "“He threatened to expose my treatment of union men who could not pay. There was nothing unlawful in treating them; he only needed their next employers to know. He was alive when Ruth left him at 9:16. The clock is irrelevant to the wound.”" CR>)
				(T <TELL "“Ask about the medical bag, the broadcast, or Vane. You may examine the bag. I would prefer a fact to an insinuation.”" CR>)> <RTRUE>)
		(<AND <VERB? SHOW GIVE> <EQUAL? ,PRSO ,LB-BLUE-CUP> <EQUAL? ,PRSI ,LB-EDITH>>
		 <LB-EDITH-CUP>)
		(<VERB? SHOW GIVE> <LB-SHOW>)
		(<VERB? ACCUSE> <LB-ACCUSE>)
		(<VERB? LISTEN> <TELL "She is breathing slowly and deliberately, the way she would tell a frightened patient to." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Edith looks at your hand until you take it back. “If anyone's pulse wants taking, I can manage it myself.”" CR> <RTRUE>)>>
<ROUTINE LB-TOMAS-F ()
	<COND (<LB-MANNERS ,LB-TOMAS> <RTRUE>)
		(<VERB? EXAMINE>
		<TELL "Tomas Vale holds his hands flat, as though they might otherwise transmit a confession. Ask about the receipt, the broadcast, or Vane." CR>
		<COND (,LB-TOMAS-CLEARED <TELL "He has stopped hiding the outgoing side of the receipt. It is a small, sensible revolution." CR>)> <RTRUE>)
		(<VERB? TELL>
			<COND (<EQUAL? ,PRSI ,LB-RECEIPT>
				<COND (,LB-TOMAS-CLEARED <TELL "“The bookmaker knows. You know. Vane knew. Oddly, the third is no longer the worst of it. I shall leave the island owing an ordinary sum to an ordinary brute.”" CR>)
					(T <TELL "“The mainland can verify my times. Please read the receipt yourself. I would rather be suspected of murder than discuss the message on the other side.” He pauses. “That came out badly.”" CR>)>)
				(<EQUAL? ,PRSI ,LB-BROADCAST> <TELL "“I heard Ada from 9:17. I was answering challenge groups on this telegraph from 9:16 until 9:22. A recording cannot know which numbers the mainland will choose next.”" CR>)
				(<EQUAL? ,PRSI ,LB-RELIEF-TOPIC> <LB-TOMAS-RELIEF>)
				(<EQUAL? ,PRSI ,LB-VANE> <TELL "“He bought my gambling debt. Then he charged me for the favour every payday. I wanted to leave, not become a murderer permanently resident here.”" CR>)
				(T <TELL "“Ask about the receipt, the broadcast, or Vane. I have no talent for looking innocent. The telegraph is better at it.”" CR>)> <RTRUE>)
		(<VERB? SHOW GIVE> <LB-SHOW>)
		(<VERB? ACCUSE> <LB-ACCUSE>)
		(<VERB? LISTEN> <TELL "Under the click of the sounder he is counting softly to himself, the way operators count code groups." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Tomas flinches as though you had touched a live wire. “Sorry. Nerves.”" CR> <RTRUE>)>>
<ROUTINE LB-ADA-F ()
	<COND (<LB-MANNERS ,LB-ADA> <RTRUE>)
		(<VERB? EXAMINE>
		<TELL "Ada Mercer is looking at the space between her hands. Her speech is exact; her breathing less so. Ask about the boots, the broadcast, Vane, or the roster." CR>
		<COND (,LB-TRACE <TELL "When you mention the heel repair she draws her bare feet under the chair." CR>)
			(,LB-MOTIVE <TELL "She no longer speaks of the owner, only of Vane." CR>)> <RTRUE>)
		(<VERB? TELL>
			<COND (<EQUAL? ,PRSI ,LB-BOOTS ,LB-ROSTER>
				<COND (,LB-TRACE <TELL "“I should have burned them.” Ada catches the words too late. “Because they are worn out. You can take down whichever version you prefer.”" CR>)
					(T <TELL "“I repaired the heel myself. I inspect the cable passage every evening; it is my route on the roster. Take the boots if you must. I have had enough of standing.”" CR>)>)
				(<EQUAL? ,PRSI ,LB-DISC> <LB-ADA-EXHIBIT ,LB-DISC>)
				(<EQUAL? ,PRSI ,LB-WEIGHT> <LB-ADA-EXHIBIT ,LB-WEIGHT>)
				(<EQUAL? ,PRSI ,LB-BROADCAST>
					<COND (,LB-PROVENANCE <LB-ADA-EXHIBIT ,LB-DISC>)
						(T <TELL "“Everyone heard me speaking. Ask Ruth. The recording equipment exists for emergencies; an island is a series of emergencies with water between them.”" CR>)>)
				(<EQUAL? ,PRSI ,LB-STAIN>
					<COND (,LB-TRACE <LB-ADA-EXHIBIT ,LB-BOOTS>)
						(T <TELL "“It is a service passage. You must distinguish a trace of routine work from something that happened tonight.”" CR>)>)
				(<EQUAL? ,PRSI ,LB-VANE ,LB-LEDGER>
					<COND (,LB-MOTIVE <TELL "“My father thought the shares would keep me here safely after he died. Instead they kept us both paying. I wanted the proof to live longer than Vane's ownership.”" CR>)
						(T <TELL "“The accounts are in the archive. If you want to understand this station, read them. People are noisier than figures and generally less exact.”" CR>)>)
				(T <TELL "“Ask about my boots, the roster, the broadcast, or Vane. Please make it a question whose answer you intend to hear.”" CR>)> <RTRUE>)
		(<VERB? SHOW GIVE> <LB-SHOW>)
		(<VERB? ACCUSE> <LB-ACCUSE>)
		(<VERB? LISTEN> <TELL "Her breathing is quick and shallow, though her voice, when she speaks, stays perfectly level." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Ada does not move away. She simply waits until you take your hand back." CR> <RTRUE>)>>

<ROUTINE LB-MANNERS (WHO)
	<COND (<OR <VERB? ATTACK MUNG KICK STRIKE> <AND <VERB? THROW> <EQUAL? ,PRSI .WHO>>>
		<TELL "One blow has already been struck at Saint Bride tonight. You came to account for it, not to add another, and " D .WHO " knows it." CR>)
		(<VERB? HELLO> <TELL D .WHO " answers with a short nod. Nobody in the station has much use for pleasantries tonight." CR>)
		(<VERB? KISS> <TELL "Scarcely the moment, and scarcely the conduct of an insurance investigator." CR>)
		(<VERB? TAKE PUSH MOVE> <TELL D .WHO " is a witness, not an exhibit. You leave everyone exactly where they are." CR>)
		(<VERB? FOLLOW> <TELL "Nobody is going anywhere tonight. The gale has seen to that." CR>)
		(T <RFALSE>)>>

<ROUTINE LB-SHOW ()
	<COND (<NOT <AND <HELD? ,PRSO> <ACCESSIBLE? ,PRSO> <ACCESSIBLE? ,PRSI>>>
		<TELL "Take the exhibit in hand first; a witness answers for what is held out to them." CR>)
		(<AND <EQUAL? ,PRSI ,LB-ADA> <OR <EQUAL? ,PRSO ,LB-DISC ,LB-BOOTS> <EQUAL? ,PRSO ,LB-WEIGHT>>>
			<LB-ADA-EXHIBIT ,PRSO>)
		(<AND <EQUAL? ,PRSO ,LB-DISC> <EQUAL? ,PRSI ,LB-RUTH>>
		<COND (<NOT ,LB-SOUND> <TELL "“It is a disc,” says Ruth. “We have dozens. Hear it first; tell me whether it is the one you heard tonight.”" CR>)
			(T <COND (<NOT ,LB-RUTH-CLEARED> <SCORE-UPD 5>)> <SETG LB-RUTH-CLEARED T> <TELL "Ruth puts her thumbnail just shy of the timing mark and makes the gull’s two dry coughs. “The rehearsal. I was in the cutting room at 8:40. Ada recorded all six minutes. She told me to leave the microphone heater on tonight, and I thought that meant she was live.” She takes her hand off the disc. “At 9:16 I reached the kitchen, cut my hand on a glass, and stayed with Edith until 9:21. Ada did not need me to lie. She needed me to misunderstand.”|The tiny glass cut is still visible. You have both a recording witness and a medical witness to test." CR>)>)
		(<AND <EQUAL? ,PRSO ,LB-DRESSING> <EQUAL? ,PRSI ,LB-EDITH>>
		<COND (<NOT ,LB-DRESSING-SEEN> <TELL "Edith looks at your hands. She cannot identify what she has not examined." CR>)
			(T <COND (<NOT ,LB-EDITH-CLEARED> <SCORE-UPD 5>)> <SETG LB-EDITH-CLEARED T> <TELL "“Ruth Bell. Three fragments of glass, here, here and here.” Edith points without touching. “She entered at 9:16; I dated the dressing 9:17 while the appeal began. She sat with me until 9:21. We can account for one another throughout the interval. I concealed a patient's name, not Vane's death.”|The matching little cut on Ruth's hand explains the blood. It does not match the blunt head wound." CR>)>)
		(<AND <EQUAL? ,PRSO ,LB-RECEIPT> <EQUAL? ,PRSI ,LB-TOMAS>>
		<COND (<NOT ,LB-RECEIPT-SEEN> <TELL "Tomas glances at the receipt. Without reading the stamps, you cannot say what it proves." CR>)
			(T <COND (<NOT ,LB-TOMAS-CLEARED> <SCORE-UPD 5>)> <SETG LB-TOMAS-CLEARED T> <TELL "Tomas turns the receipt over. “A bookmaker. Forty-seven pounds. Vane was going to tell my mother; you may think that funny if you have not met her.”|The mainland's unpredictable challenges required his hand at the key every minute, 9:16 to 9:22. No interval remains for the office journey. He has hidden a debt, not a departure." CR>)>)
		(<AND <EQUAL? ,PRSO ,LB-LEDGER> <EQUAL? ,PRSI ,LB-ADA>>
		<COND (<NOT ,LB-LEDGER-SEEN> <TELL "Ada waits. You have not read what you are asking her to answer." CR>)
			(T <COND (<NOT ,LB-MOTIVE> <SCORE-UPD 5>)> <SETG LB-MOTIVE T> <TELL "Ada touches her father's name. “He promised shares instead of wages. Then sold the station as though none of us had paid for it. Tomorrow he meant to burn the accounts. He told me so at nine-fifteen.”|Her anger is unmistakable; its existence proves no murder. But the ledger explains why a prepared recording might become more than insurance against a failed microphone. “Do not let them call him a generous man,” she says." CR>)>)
		(T <TELL "That exhibit does not resolve this witness's contradiction. Each survivor has something specific to explain." CR>)>
	<RTRUE>>

<ROUTINE LB-NEXT ()
	<COND (<NOT ,LB-CLOCK> <TELL "The office clock may date a power fault. Bring the generator room's voltage chart to it and compare them." CR>)
		(<NOT ,LB-SOUND> <TELL "Test the voice. Open the archive sleeve; take its disc and the workshop stylus to the control room. Fit the stylus, put the disc in the gramophone, and play it." CR>)
		(<NOT ,LB-PROVENANCE> <TELL "Authenticate the heard recording: take the disc to the cutting register and compare them." CR>)
		(<NOT ,LB-ROUTE> <TELL "Test the service route. Use the workshop spanner on the office hatch, then go through it to verify where the passage leads." CR>)
		(<NOT ,LB-WEAPON> <TELL "Examine the disc cutter and take its loose counterweight to the body. Compare the brass rim with the wound." CR>)
		(<NOT ,LB-TRACE> <TELL "Examine the passage stain. Bring Ada's boots there and compare their heel repair with the print." CR>)
		(<NOT ,LB-RUTH-CLEARED> <TELL "Show the heard disc to Ruth. Test her interpretation of the microphone's red lamp." CR>)
		(<NOT ,LB-EDITH-CLEARED> <TELL "Open Edith's medical bag, examine its dressing, and show it to her. Learn whose blood it carries." CR>)
		(<NOT ,LB-TOMAS-CLEARED> <TELL "Read the telegraph receipt and show it to Tomas. A remote witness can verify a local alibi." CR>)
		(<NOT ,LB-MOTIVE> <TELL "Read the archive wage ledger and show it to Ada. Her reply belongs to the case, though a motive alone never does." CR>)
		(T <TELL "The evidence is sufficient. Reconstruct the casebook, then confront a suspect in person. A wrong accusation will not close the investigation." CR> <RFALSE>)>
	<RTRUE>>
<ROUTINE LB-COMPLETE? ()
	<AND ,LB-CLOCK ,LB-SOUND ,LB-PROVENANCE ,LB-ROUTE ,LB-WEAPON ,LB-TRACE
		,LB-RUTH-CLEARED ,LB-EDITH-CLEARED ,LB-TOMAS-CLEARED ,LB-MOTIVE>>
<ROUTINE LB-RECONSTRUCT ()
	<COND (<NOT <LB-COMPLETE?>>
		<TELL "There is still a gap in the reconstruction. The casebook records established observations; an unanswered measurement or untested witness cannot become a fact by being written neatly. The casebook's optional hint gives explicit guidance if you want it." CR>)
		(T <COND (<NOT ,LB-RECONSTRUCTED> <SCORE-UPD 5>)> <SETG LB-RECONSTRUCTED T>
		<TELL "You draw two lines in the casebook: SOUND and PERSON.|Fixed points: the office hands stopped at 9:12 for an electrical reason. Vane was alive at 9:16 and found at 9:21. A six-minute appeal began at 9:17; the sound existed before that interval.|Physical facts: the notched brass rim matches the wound. Blood crossed the service route, away from the office, inside the stitching of a distinctive repaired heel. The route never enters the studio.|Witnesses: a dated dressing tests the kitchen pair's account; unpredictable mainland challenges test the operator's. The wage accounts explain what was at stake, but anger does not identify a hand.|Leave the last line blank. Which claimed presence survives only as sound, while the physical evidence places its owner elsewhere? Decide whose name belongs there. Accuse that person in person; the casebook will not choose for you." CR>)>
	<RTRUE>>
<ROUTINE LB-ACCUSE ()
	<COND (<EQUAL? ,PRSO ,LB-RUTH>
		<COND (<AND ,LB-RUTH-CLEARED ,LB-EDITH-CLEARED>
			<TELL "Ruth has explained the rehearsal she witnessed, and the dated dressing corroborates her kitchen interval with Edith. That is a tested account, not an unexplained departure. The accusation fails; the investigation remains open." CR>)
			(T <TELL "Ruth asks you to distinguish what she saw from what she heard. You have not tested her full interval or connected her physically to the wound. The accusation fails; you may continue questioning her." CR>)>)
		(<EQUAL? ,PRSO ,LB-EDITH>
		<COND (,LB-EDITH-CLEARED
			<TELL "The dated dressing belongs to a glass cut, and the patient and physician account for one another through the interval. Your charge does not explain that tested evidence. The accusation fails; the investigation remains open." CR>)
			(T <TELL "Edith waits for a fact that puts her at the wound, rather than a suspicion about her manner. You have not tested her interval. The accusation fails; she remains available for questions." CR>)>)
		(<EQUAL? ,PRSO ,LB-TOMAS>
		<COND (,LB-TOMAS-CLEARED
			<TELL "The mainland challenged Tomas's telegraph hand throughout 9:16-9:22. Your theory requires him both at the key and in the office. The accusation fails without costing you evidence; continue the investigation." CR>)
			(T <TELL "A nervous operator is not a measured absence. You have not tested his stated interval or connected him physically to the killing. The accusation fails; you may continue." CR>)>)
		(<EQUAL? ,PRSO ,LB-ADA>
			<COND (<NOT ,LB-RECONSTRUCTED> <TELL "Ada waits. A theory needs a reconstructed sequence, not a collection of suspicions. Consult your casebook and reconstruct it before making this charge." CR>)
				(T <SETG LB-WON T> <SCORE-UPD 10>
				<TELL "“The voice stayed here,” you say. “You did not.”|Ada looks once at the heel repair. “I recorded an appeal to save the place. Then he said he would burn my father's name with the accounts. I started the disc because I knew what I was going to do. Not because the machine failed. Because it worked.”|She describes the counterweight, the hatch, and the spanner returned at nine-twenty. You write the admission beneath the facts which earned it. The ledger will go to the workers; the rest goes to the police. You tear the carbon copy carefully along its perforation, leaving Ada's confession attached to the evidence. Neither fact cancels the other.|Ruth makes one last announcement. No music, no rehearsal: Julian Vane is dead; the station will remain silent until morning. Outside, the gulls have returned. They have nothing prepared.||THE LAST BROADCAST -- CASE SOLVED.||" >
				<LB-TEA-CODA> <LX-CODA> <FINISH>)>)
		(T <TELL "Accuse a person, with evidence sufficient to withstand an answer." CR>)>
	<RTRUE>>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
	<TELL "Score: " N ,SCORE " of " N ,SCORE-MAX " points, in " N ,MOVES>
	<COND (<1? ,MOVES> <TELL " move.">) (T <TELL " moves.">)>
	<CRLF>
	<TELL "Rank: " <GET ,RANKINGS <+ </ ,SCORE 17> 1>> "." CR>
	,SCORE>
<ROUTINE LB-RECORD-CROSSING ()
	<COND (<NOT ,LB-ROUTE>
		<SETG LB-ROUTE T> <SCORE-UPD 2>
		<TELL "The office and service passage connect directly. Someone could cross between them without setting foot in the studio." CR CR>)>
	<RFALSE>>

<ROUTINE LB-OFFICE-F (RARG)
	<COND (<AND <EQUAL? .RARG ,M-ENTER> <VERB? WALK> <EQUAL? ,PRSO ,P?UP>>
		<LB-RECORD-CROSSING>)
		(<EQUAL? .RARG ,M-LOOK>
		<TELL "Vane's body slumps beneath the office clock. A chained pen rests on the desk. ">
		<COND (<FSET? ,LB-HATCH ,OPENBIT> <TELL "Warm air rises through the open service hatch.">)
			(T <TELL "The service hatch is bolted shut.">)>
		<TELL " The hall is back to the south." CR> <RTRUE>)>>
<ROUTINE LB-PASSAGE-F (RARG)
	<COND (<AND <EQUAL? .RARG ,M-ENTER> <VERB? WALK> <EQUAL? ,PRSO ,P?DOWN>>
		<LB-RECORD-CROSSING>)
		(<EQUAL? .RARG ,M-LOOK>
		<TELL "Pipes sweat over a dark stain on the floor. ">
		<COND (<FSET? ,LB-HATCH ,OPENBIT> <TELL "Lamplight falls through the open hatch overhead.">)
			(T <TELL "The office hatch is shut overhead.">)>
		<TELL " The tunnel runs back south to the generator room." CR> <RTRUE>)>>

<ROUTINE LB-WEIGHT-F ()
	<COND
		(<VERB? LOOK-BEHIND SEARCH> <TELL "You tilt the brass in the light without rubbing the rim. A dark fleck has lodged behind the lug, beyond the reach of a fast wipe." CR> <RTRUE>)
		(<AND <VERB? ATTACK KICK> <EQUAL? ,PRSO ,LB-WEIGHT>> <TELL "You keep the weight unmarked. You already have one blow to account for." CR> <RTRUE>)
		(<VERB? EXAMINE>
		<TELL "A loose brass counterweight, heavy enough to balance the cutting arm. One rim has a broken notch and a damp polished crescent. Something dark remains behind its retaining lug. Its edge has the shape of an incomplete crescent." CR> <RTRUE>)
		(<VERB? COMPARE> <LB-COMPARE>)
		(<VERB? SMELL> <TELL "Brass and lacquer, and faintly something like iron." CR> <RTRUE>)
		(<VERB? RUB> <TELL "You touch only the clean face. The rest may have more to tell than your fingers would leave on it." CR> <RTRUE>)
		(<VERB? SHAKE> <TELL "It is heavy for its size, a solid pound or more of brass." CR> <RTRUE>)>>

<ROUTINE LB-ADA-EXHIBIT (EXHIBIT)
	<COND (<EQUAL? .EXHIBIT ,LB-DISC>
		<COND (,LB-PROVENANCE
			<TELL "“A reserve,” Ada says. “I cut the appeal in case the live feed failed. Preparing for a fault is my job.” She keeps looking at the label, not at you. “You have proved when that voice was made. You have not proved where I stood when it was played.”" CR>)
			(,LB-SOUND <TELL "“My voice, yes. A reserve recording. You can hear what is on it; its edge and the cutting entry can tell you the rest.” Ada draws her hands away from the disc." CR>)
			(T <TELL "“A disc is not yet an accusation. Have you listened to it?” Ada does not reach for it." CR>)>)
		(<EQUAL? .EXHIBIT ,LB-BOOTS>
		<COND (,LB-TRACE
			<TELL "“Inside the stitching?” Ada repeats. She begins to say “routine inspection”, then stops. The repair is her own work; now she will not look at it. “You have measured it. I cannot improve a measurement by speaking.”" CR>)
			(T <TELL "“I repair my own soles. That square patch is mine. If you think the boots tell you where I went, measure them against something. Don't ask me to supply the ground.”" CR>)>)
		(<EQUAL? .EXHIBIT ,LB-WEIGHT>
		<COND (,LB-WEAPON
			<TELL "Ada starts to turn the counterweight, then stops before her thumb reaches the dark retaining lug. “I cleaned that machine every morning. Not this evening.” Her voice has lost its broadcast precision. “Anyone could lift it. That is all I can say about it.”" CR>)
			(T <TELL "“The cutter's counterweight. Loose, by design. It is meant to balance an arm, not prove a theory. What have you matched its edge to?”" CR>)>)>
	<RTRUE>>

<ROUTINE LB-HEEL-REPAIR-F ()
    <COND (<VERB? EXAMINE>
           <SETG LB-STAIN-SEEN T>
           <TELL "One corner of the diamond sits right on the curve of the heel. Along its opposite edge the stitches left a row of tiny dots." CR>)
		(<VERB? RUB> <TELL "You do not touch the print. The pattern is too useful to spoil." CR> <RTRUE>)>>

<ROUTINE DETAIL-WINDING-KNOB-F ()
    <COND (<VERB? READ> <TELL "SET. There is no winding mark." CR>)
          (<VERB? SPIN> <TELL "The minute hand trembles under your thumb. You let go before you change the reading. This knob sets the hands." CR>)>>

<ROUTINE DETAIL-HEATER-PLATE-F ()
    <COND (<VERB? READ> <TELL "HEATER. The pencilled arrow points to the lamp that shows when the microphone is warm." CR>)
		(<VERB? RUB> <TELL "The punched letters are sharp-edged under your thumb. The pencilled arrow does not smudge." CR> <RTRUE>)>>

<ROUTINE LB-ARCHIVE-PAPERS-F ()
    <COND (<VERB? READ> <TELL "REQUISITION. Below it are spaces for a date, an item and a signature. The lines are blank." CR>)
		(<VERB? SEARCH> <TELL "You leaf through them. Every sheet is a blank requisition form, curling in the damp." CR> <RTRUE>)
		(<VERB? RUB> <TELL "The paper is cold and limp with damp." CR> <RTRUE>)
		(<VERB? LOOK-UNDER> <TELL "Only the scarred top of " THE ,LB-READING-TABLE ,PERIOD> <RTRUE>)>>

<ROUTINE DETAIL-WAX-DAB-F ()
    <COND (<VERB? RUB> <TELL "You touch the wax on the guard. Its broken edge fits the piece on the switch at DISC." CR>)
		(<VERB? SMELL> <TELL "Ordinary candle wax, the kind kept in every drawer on the island for power cuts." CR> <RTRUE>)>>

<ROUTINE LB-COVERED-WALK-F ()
    <COND (<VERB? CROSS>
           <COND (<EQUAL? ,HERE ,LB-PLATFORM> <DO-WALK ,P?EAST>)
                 (T <DO-WALK ,P?WEST>)>)
		(<VERB? LISTEN> <TELL "Rain drums on the corrugated tin like gravel thrown on a roof." CR> <RTRUE>)
		(<VERB? RUB> <TELL "The boards are slick at the edges and dry down the middle." CR> <RTRUE>)>>

<ROUTINE LB-HALL-STAIRS-F ()
    <COND (<VERB? CLIMB-FOO CLIMB-UP> <DO-WALK ,P?UP>)
		(<VERB? RUB> <TELL "The handrail is greasy with years of hands, and the worn treads are as smooth as soap." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Nothing moves upstairs but the rain on the slates." CR> <RTRUE>)>>

<ROUTINE LB-TELEGRAPH-STAIRS-F ()
    <COND (<VERB? CLIMB-FOO CLIMB-UP> <DO-WALK ,P?UP>)
		(<VERB? RUB> <TELL "The iron is wet, and cold enough to ache." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Rain drums on the trapdoor at the top." CR> <RTRUE>)>>

<ROUTINE LB-HALL-LIGHT-F ()
	<COND
		(<VERB? RUB> <TELL "You cannot reach it from here. It swings well inside the door, out of the rain." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Its bracket creaks at the end of every swing, a small sound the wind keeps losing." CR> <RTRUE>)>>

<ROUTINE LB-CONTROL-LIGHT-F ()
	<COND
		(<VERB? RUB> <TELL "The glass is warm. It glows as steadily under your finger as before." CR> <RTRUE>)
		(<VERB? LOOK-BEHIND> <TELL "A pair of cloth-covered wires runs from the lamp down into the transmitter rack." CR> <RTRUE>)>>

<ROUTINE LB-LACQUER-CURL-F ()
	<COND
		(<VERB? RUB> <TELL "It is soft and faintly sticky, and it clings to your finger until you flick it back onto the bench." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Sharp and sweet, like pear drops." CR> <RTRUE>)>>

<ROUTINE DETAIL-CUTTING-NEEDLE-F ()
	<COND
		(<VERB? RUB> <TELL "You stop short of the point. It was made to carve a groove a hair wide, and it would carve you as gladly." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Hot lacquer, faint but sharp." CR> <RTRUE>)>>

<ROUTINE DETAIL-BLACK-FELT-F ()
	<COND
		(<VERB? RUB> <TELL "Soft and worn smooth, like the cloth of a billiard table." CR> <RTRUE>)
		(<VERB? LOOK-UNDER> <TELL "You lift the edge. There is only the scarred bench beneath." CR> <RTRUE>)>>

<ROUTINE DETAIL-CUPS-F ()
	<COND
		(<AND <VERB? EXAMINE> <EQUAL? ,LB-TEA-SCENE 3> <IN? ,LB-BLUE-CUP ,LB-KITCHEN>>
		 <TELL "Edith's spoon is still in her cup. The blue one is empty, with its handle turned toward the pulled-out chair." CR> <RTRUE>)
		(<AND <VERB? EXAMINE> <EQUAL? ,LB-TEA-SCENE 2> <IN? ,LB-BLUE-CUP ,LB-KITCHEN>>
		 <TELL "Her own tea is untouched. The empty blue cup is nearby, where you put it." CR> <RTRUE>)
		(<AND <VERB? EXAMINE> <NOT <IN? ,LB-BLUE-CUP ,LB-KITCHEN>>>
		 <TELL "A spoon stands in Edith's cold tea. The pale ring beside it belongs to the blue cup." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Stewed tea, gone cold and bitter." CR> <RTRUE>)
		(<VERB? DRINK DRINK-FROM TAKE> <TELL "Cold, stewed, and not yours. You leave Edith's tea where it is." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Stone cold, both of them." CR> <RTRUE>)>>

<ROUTINE DETAIL-BRASS-DUST-F ()
	<COND
		(<VERB? RUB> <TELL "You do not touch it. The pattern is the only witness the wound has." CR> <RTRUE>)>>

<ROUTINE LB-DOORS-F ()
	<COND
		(<VERB? KNOCK> <TELL "You rap on the frame. Nobody answers; everyone in the station is already where they mean to be." CR> <RTRUE>)
		(<VERB? OPEN CLOSE> <TELL "You leave it as it is. In this weather a shut door only bangs." CR> <RTRUE>)>>

<ROUTINE LB-SEA-F ()
	<COND
		(<VERB? EXAMINE> <TELL "Water climbs the outside face of the breakwater, folds over the top, and comes through the gaps in the planks." CR> <RTRUE>)
		(<VERB? CROSS ENTER> <TELL "The next wave takes the entire top of it. You step back until the soles of your shoes stop slipping." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "The sea booms against the stone, and the planks shudder under your feet." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Salt, weed and cold." CR> <RTRUE>)>>

<ROUTINE LB-COATS-F ()
	<COND
		(<VERB? WEAR TAKE> <TELL "You lift a heavy sleeve. Rain runs down it onto your cuff. Someone will need their oilskin when the boat gets back." CR> <RTRUE>)
		(<VERB? SHAKE> <TELL "A shower of cold drops lands in the puddle. All four owners must have come in soaked." CR> <RTRUE>)
		(<VERB? SEARCH LOOK-INSIDE> <TELL "You go through the pockets: matches, a pipe, a tide table, a mainland bus ticket. Nothing that belongs to tonight." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Wet rubberised cotton and sheep's wool." CR> <RTRUE>)>>

<ROUTINE LB-CABINETS-F ()
	<COND
		(<VERB? LOOK-BEHIND> <TELL "The backs are jammed against the wall. Pale stripes in the dust show they haven't been moved in years." CR> <RTRUE>)
		(<VERB? OPEN SEARCH> <TELL "Every drawer is locked. The police can have the keys; tonight's evidence is in plainer sight." CR> <RTRUE>)
		(<VERB? KNOCK> <TELL "The steel gives back a dull, full sound. Nothing in these is empty." CR> <RTRUE>)>>

<ROUTINE LB-FELT-F ()
	<COND
		(<VERB? SMELL> <TELL "Cigarettes and damp wool. The felt has been soaking up more than sound." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Soft and dusty. It swallows the sound of your hand completely." CR> <RTRUE>)
		(<VERB? KNOCK> <TELL "Your knock makes no sound at all, which is the point of it." CR> <RTRUE>)>>

<ROUTINE LB-VALVES-F ()
	<COND
		(<VERB? LISTEN> <TELL "A low, even hum, and now and then the tick of hot metal." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Warm through the mesh. You take your hand away before it becomes hot." CR> <RTRUE>)>>

<ROUTINE LB-SHELVES-F ()
	<COND
		(<VERB? SEARCH> <TELL "You run a finger along the numbers. Nothing on the shelves is out of order." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Your fingertip comes away grey with dust." CR> <RTRUE>)>>

<ROUTINE LB-READING-TABLE-F ()
	<COND
		(<VERB? LOOK-UNDER> <TELL "Nothing under it but dust and a dropped pencil stub." CR> <RTRUE>)
		(<VERB? KNOCK> <TELL "The table rocks on one short leg and settles." CR> <RTRUE>)>>

<ROUTINE LB-WORKSHOP-SHELVES-F ()
	<COND
		(<VERB? SEARCH> <TELL "Spare parts, every one of them, sorted by size. Nothing here belongs to tonight." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Your hand comes away smelling of rubber insulation." CR> <RTRUE>)>>

<ROUTINE LB-LADDER-F ()
	<COND
		(<VERB? CLIMB-FOO CLIMB-UP CLIMB-DOWN> <COND (<EQUAL? ,HERE ,LB-WORKSHOP> <DO-WALK ,P?DOWN>) (T <DO-WALK ,P?UP>)>)
		(<VERB? RUB> <TELL "The rungs are warm and faintly greasy from the engine below." CR> <RTRUE>)>>

<ROUTINE LB-PIPES-F ()
	<COND
		(<VERB? RUB> <TELL "Cold and wet. A drop runs down your wrist." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Water ticks somewhere inside " THE ,LB-PIPES ,PERIOD> <RTRUE>)>>

<ROUTINE LB-RANGE-F ()
	<COND
		(<VERB? SMELL> <TELL "Hot iron and the faint bitter smell of a kettle that has boiled dry once too often." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Warm as a sleeping cat. You keep your hand there longer than you meant to." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "The kettle ticks and settles, and the fire shifts in the grate." CR> <RTRUE>)>>

<ROUTINE LB-KITCHEN-WINDOW-F ()
	<COND
		(<VERB? OPEN> <TELL "You would let the gale into the only warm room on the island." CR> <RTRUE>)
		(<VERB? KNOCK> <TELL "The glass shivers in its frame. Edith glances up, then away." CR> <RTRUE>)>>

<ROUTINE LB-BATTERIES-F ()
	<COND
		(<VERB? SMELL> <TELL "A sharp, sour whiff of acid." CR> <RTRUE>)
		(<VERB? RUB> <TELL "You think better of it. Battery acid eats through tweed." CR> <RTRUE>)>>

<ROUTINE LB-BUNKS-F ()
	<COND
		(<VERB? LOOK-UNDER SEARCH> <TELL "Only swept boards and a strapped kitbag." CR> <RTRUE>)
		(<VERB? RUB> <TELL "The blankets are coarse grey wool, and cold." CR> <RTRUE>)
		(<VERB? CLIMB-ON> <TELL "You sit on the edge of the nearest bunk. The springs complain, and Ada does not offer you her chair." CR> <RTRUE>)>>

<ROUTINE LB-STATION-F ()
	<COND
		(<VERB? THROUGH ENTER WALK-TO> <DO-WALK ,P?NORTH> <RTRUE>)
		(<VERB? LISTEN> <TELL "Over the wind you can hear the generator thumping somewhere underneath it, steady as a ship's engine." CR> <RTRUE>)>>


<ROUTINE SUGGEST-ACTIONS () <LX-ANNEX-CHOICES>>

;"Isolated return-line demonstration. None of this writes case evidence."
<GLOBAL LB-RETURN-COUPLED <>>
<GLOBAL LB-RETURN-PENDING <>>
<GLOBAL LB-RETURN-MARK 0>
<GLOBAL LB-RETURN-OPEN-SEEN <>>
<GLOBAL LB-RETURN-CLOSED-SEEN <>>

<ROUTINE LB-JOB-BOARD-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "Pike's pencilled job: PROVE RETURN WITH CUTOUT OPEN AND SHUT. Crank bell should strike either way. Never accept a clean ring without its matching mark. No connection to the aerial." CR>
        <RTRUE>)>>

<ROUTINE LB-PIKE-F ()
 <COND (<LB-MANNERS ,LB-PIKE> <RTRUE>)
       (<VERB? EXAMINE>
        <TELL "Pike pulls a scrap of paper through the contacts until the grey streak stops. She watches the paper, not you. She could tell you about the spring crank or the broadcast." CR>
        <RTRUE>)
       (<VERB? TELL>
        <COND (<EQUAL? ,PRSI ,LB-PROVING-CRANK>
               <COND (<AND ,LB-RETURN-OPEN-SEEN ,LB-RETURN-CLOSED-SEEN>
                      <TELL "Pike shuts the lid of her oil tin. “Two marks with it shut. One with it open. The first was just our own bell being loud. Write the difference down before someone promotes it to a voice.”" CR>)
                     (T <TELL "Pike reels a greasy thread off the spindle. “Wind the crank. There's time to get next door before it runs down. Leave the cutout open first. I want to know what reaches the far end with nothing connected.”" CR>)>)
              (<EQUAL? ,PRSI ,LB-BROADCAST>
               <TELL "Pike holds a contact up to the light. “I heard the appeal same as you. From the landing, clear as a church bell. If you want someone who saw her, don't put my name under it.”" CR>)
              (T <TELL "“The crank? The broadcast?” Pike wipes her fingers on the underside of the bench. “Go on. I've two hands; one can keep working.”" CR>)>
        <RTRUE>)
       (<VERB? ACCUSE>
        <TELL "Pike sets down the contact. “If you've a time and a place, start with those.” You have nothing placing her near the office; the investigation remains open." CR>
        <RTRUE>)
       (<VERB? LISTEN>
        <COND (,LB-RETURN-PENDING
               <TELL "“Don't count it in your head,” Pike says. She bends her ear towards the slowing spring. “Our clocks aren't in this circuit.”" CR>)
              (T <TELL "Pike counts the contacts as she cleans them, always stopping at two." CR>)>
        <RTRUE>)>>

<ROUTINE LB-PROVING-CRANK-F ()
 <COND (<VERB? EXAMINE>
        <COND (,LB-RETURN-PENDING <TELL "The spring is running down. It has not struck the test yet." CR>)
              (T <TELL "The clock spring leaves time to reach the receiver after you wind it. Its shaft also strikes the local bell mechanically, with no wire at all." CR>)>
        <RTRUE>)
       (<VERB? SPIN WIND PUSH MOVE>
        <COND (,LB-RETURN-PENDING
               <TELL "The catch is already falling. Winding it again won't make it arrive any sooner." CR>)
              (T <SETG LB-RETURN-PENDING T>
                 <TELL "You wind the spring and feel the ratchet take. Pike gets the thread clear of the teeth. “Go on, then. Crank bell first. It's the other one we're paying for.”" CR>
                 <ENABLE <QUEUE I-LB-RETURN-STRIKE 4>>)>
        <RTRUE>)>>

<ROUTINE LB-RETURN-CUTOUT-F ()
 <COND (<VERB? EXAMINE>
        <COND (,LB-RETURN-COUPLED <TELL "The lever is shut, bridging the contacts. The receiver can now answer a pulse, but nothing can reach the aerial." CR>)
              (T <TELL "The raised lever leaves a gap between the contacts. The local bell will still strike, but the return wire cannot carry a pulse." CR>)>
        <RTRUE>)
       (<VERB? CLOSE PUSH>
        <COND (,LB-RETURN-COUPLED <TELL "The lever is already shut." CR>)
              (T <SETG LB-RETURN-COUPLED T> <TELL "You shut the lever. Both copper ends now touch the same blade." CR>)>
        <RTRUE>)
       (<VERB? OPEN MOVE RAISE>
        <COND (,LB-RETURN-COUPLED
               <SETG LB-RETURN-COUPLED <>>
               <TELL "You lift the blade clear. The local bell is still tied to the spring; the return wire is not." CR>)
              (T <TELL "The lever is already open." CR>)>
        <RTRUE>)>>

<ROUTINE LB-PROOF-BELLS-F ()
 <COND (<VERB? EXAMINE>
        <TELL "A rod from the spring reaches the CRANK bell through the wall. The RETURN bell has no rod; an electromagnet carries its little hammer." CR>
        <RTRUE>)
       (<VERB? LISTEN> <LB-PROOF-LISTEN>)
       (<VERB? KNOCK>
        <TELL "A fingernail gives the brass a high tick. It sounds surprisingly official; it is still only your fingernail." CR>
        <RTRUE>)>>

<ROUTINE LB-PROOF-LISTEN ()
 <COND (,LB-RETURN-PENDING <TELL "The hammers have not fallen yet. Wait here; they're close enough to tell apart by ear." CR>)
       (T <TELL "The bells are still. The paper strip can tell you what passed while you were away." CR>)>
 <RTRUE>>

<ROUTINE LB-PROOF-STRIP-F ()
 <COND (<VERB? EXAMINE READ>
        <COND (<EQUAL? ,LB-RETURN-MARK 0>
               <TELL "The paper is blank. Each hammer stamps its lane when it falls, even when nobody is here to listen." CR>)
              (<EQUAL? ,LB-RETURN-MARK 1>
               <SETG LB-RETURN-OPEN-SEEN T>
               <TELL "The latest row has one dot under CRANK. The RETURN lane is untouched. Something rang all right; nothing came back down the wire." CR>)
              (T <SETG LB-RETURN-CLOSED-SEEN T>
                 <TELL "The latest row has two dots, one under CRANK and one under RETURN. The second hammer answered a pulse; the first would have fallen without one." CR>)>
        <RTRUE>)>>

<ROUTINE I-LB-RETURN-STRIKE ()
 <SETG LB-RETURN-PENDING <>>
 <SETG LB-RETURN-MARK <COND (,LB-RETURN-COUPLED 2) (T 1)>>
 <COND (<HERE? LB-RECEIVER-HOOD>
        <TELL CR "The left bell gives one hard note. ">
        <COND (,LB-RETURN-COUPLED
               <TELL "A second, thinner note comes from the right. Something has answered through the wire." CR>)
              (T <TELL "You wait for the right bell. Its hammer never lifts." CR>)>
        <RTRUE>)
       (<HERE? LB-RETURN-BENCH>
        <TELL CR "Pike catches the crank as the spring lets go. “Don't ask me which bell. Ask the strip.” The felt partition gives back nothing you could swear to." CR>
        <RTRUE>)>
 <RFALSE>>

;"Roof watch: a direct sight, an apparent second light, and a reversible check.
  These observations belong to the roof and never enter the murder casebook."

<GLOBAL LB-LOW-WET-SEEN <>>
<GLOBAL LB-LOW-DRY-SEEN <>>
<GLOBAL LB-WATCH-ENTERED <>>

<ROUTINE LB-LOW-SLOT-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE LOOK-UNDER>
        <COND (<NOT <FSET? ,LB-ROOF-HOOD ,OPENBIT>>
               <TELL "No yellow light reaches the slot. There is still something ticking softly on the roof: it is rain striking tar." CR>)
              (<FSET? ,LB-SCUPPER ,OPENBIT>
               <SETG LB-LOW-DRY-SEEN T>
               <TELL "One yellow light holds steady at the end of the slot. Below it, rain follows separate dark tracks to the open scupper; none makes a second light." CR>)
              (T <SETG LB-LOW-WET-SEEN T>
                 <TELL "Two yellow lights lie one above the other. The upper one is steady. When a raindrop lands below, the lower one breaks into pieces and comes back." CR>)>)
       (<VERB? TOUCH RUB>
        <TELL "The brass is shiny where generations of watchmen put a hand out to steady themselves. It does not pivot." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-SCUPPER-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE SEARCH>
        <COND (<FSET? ,LB-SCUPPER ,OPENBIT>
               <TELL "The lifted plug exposes a row of bricks. Rain goes through the gaps fast enough that it cannot form a flat surface." CR>)
              (T <TELL "A black pool lies behind the seated plug. The rim of the wheel is scored OPEN clockwise. It isn't much of a drain with the plug down." CR>)>)
       (<VERB? SPIN OPEN PUSH>
        <COND (<FSET? ,LB-SCUPPER ,OPENBIT> <TELL "The plug is already up. Rain goes on through." CR>)
              (T <FSET ,LB-SCUPPER ,OPENBIT>
                 <TELL "You spin the wheel. The plug rises. A pine needle kinks as it goes through. The pool dwindles to little streams between the bricks." CR>)>)
       (<VERB? CLOSE MOVE>
        <COND (<FSET? ,LB-SCUPPER ,OPENBIT>
               <FCLEAR ,LB-SCUPPER ,OPENBIT>
               <TELL "You seat the plug. Water from two roofs joins behind it; a single flat skin returns to the bottom of the valley." CR>)
              (T <TELL "The plug is already seated." CR>)>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-HIGH-FRAME-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (<FSET? ,LB-ROOF-HOOD ,OPENBIT>
               <TELL "From this angle the one lamp is plainly visible. Its flame is still. You can also see the valley floor, but no second fixture stands there." CR>)
              (T <TELL "One lamp is plainly visible from above. The slate hood cuts the outward light; a bright hairline still shows where its sides join." CR>)>)
       (<VERB? MOVE RUB>
        <TELL "You feel the heads of three screws in the iron. There is only one angle this frame can give you." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-ROOF-HOOD-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
        <COND (<FSET? ,LB-ROOF-HOOD ,OPENBIT>
               <TELL "The hood is raised. One lamp's light falls straight across the valley and down onto whatever covers its floor." CR>)
              (T <TELL "The hood is down. The warm seam under it says the lamp itself is still burning." CR>)>)
       (<VERB? OPEN MOVE RAISE>
        <COND (<FSET? ,LB-ROOF-HOOD ,OPENBIT> <TELL "The hood is already raised." CR>)
              (T <FSET ,LB-ROOF-HOOD ,OPENBIT> <TELL "You lift the hood; the light reaches the far wall again." CR>)>)
       (<VERB? CLOSE PUSH>
        <COND (<FSET? ,LB-ROOF-HOOD ,OPENBIT>
               <FCLEAR ,LB-ROOF-HOOD ,OPENBIT>
               <TELL "Slate meets slate. The lamp still warms the inside of the hood, but the valley goes dark." CR>)
              (T <TELL "The hood is already down." CR>)>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-BEAM-GAUGE-F ()
 <COND (<VERB? EXAMINE READ>
        <COND (<FSET? ,LB-ROOF-HOOD ,OPENBIT>
               <TELL "A steady yellow square lies on the chalk. The opening is fixed against the wall; a passing reflection would not make that sharp an edge." CR>)
              (T <TELL "The chalk is the colour of old bone. No square falls here while the lamp is hooded." CR>)>)
       (<VERB? TOUCH RUB>
        <TELL "Chalk comes away on your fingertip. It rubs out easily; the light isn't a mark someone drew." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-WATCH-SHEET-F ()
 <COND (<VERB? EXAMINE READ>
        <COND (,LB-WATCH-ENTERED
               <TELL "LIGHTS COUNTED (wet roof): 2. LAMPS CONFIRMED: 1. The 2 is written small, but Mabel has not rubbed it out." CR>)
              (T <TELL "The printed boxes distinguish LIGHTS COUNTED from LAMPS CONFIRMED. Mabel's pencil stops between them. You could check the low slot or the high frame without filling either box on her behalf." CR>)>
        <RTRUE>)>>

<ROUTINE LB-FEN-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Mabel wrings the glove in the direction the fingers bend. She could explain the lamps or the watch sheet." CR>
        <RTRUE>)
       (<VERB? TELL>
        <COND (<EQUAL? ,PRSI ,LB-MARKER-TOPIC>
               <COND (,LB-WATCH-ENTERED
                      <TELL "Mabel puts a clean glove over the pencil so it won't roll. “I left the first number in. Nobody learns much from a perfect sheet.”" CR>)
                     (<AND ,LB-LOW-WET-SEEN ,LB-LOW-DRY-SEEN>
                      <SETG LB-WATCH-ENTERED T>
                      <TELL "Mabel lays the wet glove across the sill and writes in two separate boxes. “Two lights, one fitting. My relief shouldn't have to guess which I meant.”" CR>)
                     (T <TELL "Mabel shakes a bead of rain from her little finger. “From Low Sight I counted two. High Sight's supposed to tell me how many are screwed to something. Try it yourself before I write one number where the other goes.”" CR>)>)
              (<EQUAL? ,PRSI ,LB-WATCH-SHEET>
               <TELL "“The printed boxes are the good part,” Mabel says. She puts a finger on the first. “My predecessor used the same box for a lamp and for any shine that looked like one.”" CR>)
              (T <TELL "“The sheet or the lamps?” She works a thumbnail into a seam. “If it's about the office, I haven't been below the roof all shift.”" CR>)>
        <RTRUE>)
       (<VERB? ACCUSE>
        <TELL "Mabel leaves the pencil flat on the sill. “Which of these steps puts me in the office?” You have none. The investigation remains open." CR>
        <RTRUE>)
       (T <LB-MANNERS ,LB-FEN>)>>

<ROUTINE LB-WATCH-RECESS-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,LB-WATCH-ENTERED
               <TELL "Mabel Fen has laid a wet glove across the sill. Her watch sheet now has two very different numbers in adjacent boxes.">)
              (T <TELL "Mabel Fen is pinching water from the ends of a wet glove. She has drawn a pencil line across a watch sheet but stopped just before the box headed LAMPS.">)>
        <TELL " Low Sight is west, Beam Gauge Walk east and High Sight north." CR>
        <RTRUE>)>>

;"Gear for the shore crew. Showing an object and handing it over are different acts."

<GLOBAL LB-COAT-BRUSHED <>>
<GLOBAL LB-COAT-MENDED <>>
<GLOBAL LB-COAT-PENDING <>>
<GLOBAL LB-COAT-ISSUED <>>

<ROUTINE LB-GEAR-ROSTER-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "NOLL, SHORE ROUND. The line for his spare coat is blank. Someone wrote under it in small letters: NOT THE RACK, THE MAN. Lending a coat to the rack has never kept him dry." CR>
        <RTRUE>)>>

<ROUTINE LB-COAT-PEG-F ()
 <COND (<VERB? EXAMINE>
        <COND (<IN? ,LB-OILSKIN ,LB-PEG-PORCH>
               <TELL "The peg has a deep groove where a loop has rested for years. This is where you found the spare." CR>)
              (T <TELL "The small peg is bare. Its groove keeps one dark crescent of oil from the coat's hanging loop." CR>)>)
       (<VERB? RUB TOUCH>
        <TELL "The groove is worn smooth. A child who could reach this peg once must have been very proud of it." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-OILSKIN-F ()
 <COND (<VERB? EXAMINE>
        <COND (,LB-COAT-MENDED
               <TELL "A close row of fresh stitches runs behind the split; the old white initials still sit on the patch outside it." CR>)
              (,LB-COAT-BRUSHED
               <TELL "Without the salt you can see the split follows a worn fold in the cuff. The white initials S.G. are on older cloth, not in the torn part." CR>)
              (T <TELL "Salt has stiffened a split in the yellow cuff. A scrap stitched to it carries the initials S.G.; whatever ripped is under the white crust." CR>)>)
       (<AND <VERB? USE-WITH> <EQUAL? ,PRSI ,LB-SALT-BRUSH>>
        <LB-BRUSH-COAT>)
       (<VERB? RUB TOUCH>
        <COND (,LB-COAT-MENDED <TELL "The underside of the repair lies flat. The old patch is still rough outside." CR>)
              (,LB-COAT-BRUSHED <TELL "The small torn edges are soft again." CR>)
              (T <TELL "The salt scratches like glass. A soft brush would loosen it without enlarging the tear." CR>)>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-SALT-BRUSH-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The ties around the brush are full of fine white grit. The bristles are much softer than the salt they pull out." CR>)
       (<AND <VERB? USE-ON> <EQUAL? ,PRSI ,LB-OILSKIN>>
        <LB-BRUSH-COAT>)
       (<VERB? RUB TOUCH>
        <TELL "The ends of the horsehair bend over your thumb and spring straight again." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-BRUSH-COAT ()
 <COND (<NOT <AND <HELD? ,LB-SALT-BRUSH> <ACCESSIBLE? ,LB-OILSKIN>>>
        <TELL "Hold the brush with the coat within reach first." CR>)
       (,LB-COAT-MENDED <TELL "The cuff is clean, and rubbing at the new stitches won't improve them." CR>)
       (,LB-COAT-BRUSHED <TELL "No more salt comes off." CR>)
       (T <SETG LB-COAT-BRUSHED T>
          <TELL "Salt comes out in little white falls. You stop just short of the old patch. The torn cloth underneath can bend again." CR>)>
 <RTRUE>>

<ROUTINE LB-SEAM-ROOM-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (<IN? ,LB-ELLEN ,LB-SEAM-ROOM>
               <TELL "Ellen Gill straightens a bent needle between her teeth, then sights along it. The oak seam block rests across both knees.">)
              (T <TELL "Ellen's stool is empty. A clean thread hangs from the edge of her block.">)>
        <TELL " The Oil Steps lie west, the Salt Store south, and the Issue Landing east." CR>
        <RTRUE>)>>

<ROUTINE LB-SEAM-BLOCK-F ()
 <COND (<VERB? EXAMINE>
        <TELL "One end of the oak is rounded to the shape of a wrist. There are no knife marks close to that end." CR>)
       (<VERB? RUB TOUCH>
        <TELL "You could pull a wet cuff across this wood without snagging even a loose thread." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-ELLEN-F ()
 <COND (<VERB? EXAMINE>
        <COND (,LB-COAT-MENDED
               <TELL "Ellen holds the loose end of her thread where she can find it without looking. The spare cuff is finished." CR>)
              (,LB-COAT-PENDING
               <TELL "Ellen has the cuff flat on her wrist block. She is following the inside fold, leaving the old patch clear." CR>)
              (<HELD? ,LB-OILSKIN>
               <TELL "Ellen stops with the point of the needle in her sleeve. She has seen the yellow cuff in your hand. “Show me which side went.”" CR>)
              (T <TELL "Ellen winds the end of her thread twice around one finger before threading it. She will talk about the shore gear if asked." CR>)>
        <RTRUE>)
       (<AND <VERB? TELL> <EQUAL? ,PRSI ,LB-OILSKIN ,LB-COAT-TOPIC>>
        <COND (,LB-COAT-MENDED <TELL "“My brother put those initials there because he kept leaving his coat in the wrong house. Never guessed they'd outlast the oil.”" CR>)
              (T <TELL "“Don't tear out the old patch. The fold under it split, not the patch itself. Brush out the salt; then I can take it.”" CR>)>
        <RTRUE>)
       (<AND <VERB? SHOW GIVE> <EQUAL? ,PRSI ,LB-ELLEN> <EQUAL? ,PRSO ,LB-OILSKIN>>
        <COND (<NOT <HELD? ,LB-OILSKIN>>
               <TELL "Ellen waits; she needs you to hold the coat first." CR>)
              (<VERB? SHOW>
               <TELL "Ellen steadies the cuff with one fingertip but leaves it in your hand. “That is the old cloth. Keep it outside the new seam.”" CR>)
              (,LB-COAT-MENDED
               <TELL "“That one doesn't need me again.” Ellen folds her needle into a cloth. “Let Noll try it on.”" CR>)
              (<NOT ,LB-COAT-BRUSHED>
               <TELL "Ellen keeps both hands under the block. “Salt first, thread second. There's a brush in the store.” You still have the coat." CR>)
              (T <MOVE ,LB-OILSKIN ,LB-ELLEN>
                 <SETG LB-COAT-PENDING T>
                 <TELL "Ellen takes the coat right out of your hand. “Hold your breath a moment, that's all. I'll bring it through when the seam lies down.”" CR>
                 <ENABLE <QUEUE I-LB-COAT-HANDOFF 4>>)>
        <RTRUE>)
       (T <LB-MANNERS ,LB-ELLEN>)>>

<ROUTINE I-LB-COAT-HANDOFF ()
 <COND (,LB-COAT-PENDING
        <SETG LB-COAT-PENDING <>>
        <COND (<IN? ,LB-OILSKIN ,LB-ELLEN>
               <SETG LB-COAT-MENDED T>
               <MOVE ,LB-ELLEN ,LB-ISSUE-LANDING>
               <MOVE ,LB-OILSKIN ,LB-ISSUE-RACK>
               <COND (<HERE? LB-SEAM-ROOM>
                      <TELL CR "Ellen bites through the thread, gathers the coat, and goes east. “I'll leave it where he can try both arms.”" CR>
                      <RTRUE>)
                     (<HERE? LB-ISSUE-LANDING>
                      <TELL CR "Ellen comes through from the west, a yellow sleeve projecting from her bundle. “There's a difference between fixed and fitted,” she tells Noll, laying the coat on the rack." CR>
                      <RTRUE>)>)>)>
 <RFALSE>>

<ROUTINE LB-ISSUE-LANDING-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "The last step has worn hollow where men waited for coats before going out. ">
        <COND (,LB-COAT-ISSUED
               <TELL "Noll fastens his shoulder strap over a yellow sleeve.">)
              (T <TELL "Noll is shortening his shoulder strap beside a wooden issue rack.">)>
        <COND (<IN? ,LB-ELLEN ,LB-ISSUE-LANDING>
               <TELL " Ellen Gill stands under the drip edge, winding her thread away from the rain.">)>
        <TELL " The Seam Room is west; the Storm Bench is south." CR>
        <RTRUE>)>>

<ROUTINE LB-ISSUE-RACK-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (<IN? ,LB-OILSKIN ,LB-ISSUE-RACK>
               <TELL "The spare coat is on the issue rack. One cuff is still folded back where Ellen finished the seam." CR>)
              (T <TELL "Rain streaks the two slats. An issue rack doesn't prove somebody was ever fitted." CR>)>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,LB-ISSUE-RACK> <EQUAL? ,PRSO ,LB-OILSKIN>>
        <COND (<NOT <HELD? ,LB-OILSKIN>> <TELL "Take the coat first." CR>)
              (<NOT ,LB-COAT-MENDED> <TELL "Put it on the rack when the split is repaired, not while the damp wood can get into it." CR>)
              (T <MOVE ,LB-OILSKIN ,LB-ISSUE-RACK> <TELL "You lay the coat down. Noll doesn't take it while you still have business with it." CR>)>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-NOLL-F ()
 <COND (<VERB? EXAMINE>
        <COND (,LB-COAT-ISSUED <TELL "Noll has one hand halfway out of a yellow cuff. He moves his wrist once, all the way around, and sets his shoulder strap against the cloth." CR>)
              (T <TELL "Noll pulls the strap tight with one bare hand. He keeps looking at the rain on the steps." CR>)>
        <RTRUE>)
       (<AND <VERB? TELL> <EQUAL? ,PRSI ,LB-OILSKIN ,LB-COAT-TOPIC>>
        <COND (,LB-COAT-ISSUED <TELL "“The cuff turns,” Noll says. “The last one didn't. You only find that out halfway down the rail.”" CR>)
              (T <TELL "“I don't mind an old coat. I mind finding out halfway down the rail that I can't turn my wrist.”" CR>)>
        <RTRUE>)
       (<AND <VERB? SHOW GIVE> <EQUAL? ,PRSI ,LB-NOLL> <EQUAL? ,PRSO ,LB-OILSKIN>>
        <COND (<NOT <HELD? ,LB-OILSKIN>>
               <TELL "Noll waits for you to put it in his reach." CR>)
              (<NOT ,LB-COAT-MENDED>
               <TELL "Noll touches the split without putting a finger through it. “It'll catch on the rail. I need the hand inside that cuff.” He leaves it with you." CR>)
              (<VERB? SHOW>
               <TELL "Noll slides a finger along the fresh inside seam without taking the coat. “No snag. I could use that.”" CR>)
              (T <SETG LB-COAT-ISSUED T>
                 <MOVE ,LB-OILSKIN ,LB-NOLL>
                 <TELL "Noll takes the coat and tries the cuff before he fastens a single button. “Good enough for the rail,” he says. He does not look at the initials. His hand fits." CR>)>
        <RTRUE>)
       (T <LB-MANNERS ,LB-NOLL>)>>

<ROUTINE LB-WEATHER-STRAP-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Rain beads on the unbroken part of the strap. At the slashed end the oil has lifted, and water soaks straight in." CR>)
       (<VERB? RUB TOUCH>
        <TELL "One side slips away under your fingers; at the cut the wet fibres catch. Now you know why a torn cuff matters." CR>)
       (T <RFALSE>)>
 <RTRUE>>

;"The loose board travels in the world, not in a narration-only queue."
<GLOBAL LB-BOARD-WASH 0>

<ROUTINE LB-SORTING-TALLY-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "The stripes sort the packing gear by where it fits, not who owns it. RED: ACROSS THE CUT. Strainer clears from the Net Arch if the water takes a piece." CR>
        <RTRUE>)>>

<ROUTINE LB-RUNNEL-LIP-F (RARG)
 <COND (<EQUAL? .RARG ,M-ENTER>
        <COND (<AND <EQUAL? ,LB-BOARD-WASH 0> <IN? ,LB-DRIFT-BOARD ,LB-RUNNEL-LIP>>
               <SETG LB-BOARD-WASH 1> <ENABLE <QUEUE I-LB-BOARD-DRIFT 4>>)>)
       (<EQUAL? .RARG ,M-LOOK>
        <TELL "The floor falls away into a white runnel. It drains in the direction of the Net Arch. Sorting Bay is south; the Near Socket is east." CR>
        <COND (<IN? ,LB-DRIFT-BOARD ,LB-RUNNEL-PROP>
               <TELL "The red-striped board is bumping along the inner lip, still visible but beyond your fingers." CR>)>
        <RTRUE>)>>

<ROUTINE I-LB-BOARD-DRIFT ()
 <COND (<EQUAL? ,LB-BOARD-WASH 1>
        <COND (<IN? ,LB-DRIFT-BOARD ,LB-RUNNEL-LIP>
               <MOVE ,LB-DRIFT-BOARD ,LB-RUNNEL-PROP>
               <SETG LB-BOARD-WASH 2>
               <ENABLE <QUEUE I-LB-BOARD-DRIFT 4>>
               <COND (<HERE? LB-RUNNEL-LIP>
                      <TELL CR "Water lifts the red-striped end and takes the board past the dry edge. You can still see it, but would need something longer than an arm." CR>
                      <RTRUE>)>)
              (T <SETG LB-BOARD-WASH 3>)>)
       (<EQUAL? ,LB-BOARD-WASH 2>
        <SETG LB-BOARD-WASH 3>
        <COND (<IN? ,LB-DRIFT-BOARD ,LB-RUNNEL-PROP>
               <MOVE ,LB-DRIFT-BOARD ,LB-DRAIN-STRAINER>
               <COND (<HERE? LB-RUNNEL-LIP>
                      <TELL CR "The stripe slips round the bend towards the iron strainer at the Net Arch. The water here is clear of it now." CR>
                      <RTRUE>)
                     (<HERE? LB-STRAINER-LANDING>
                      <TELL CR "The red-striped board strikes the strainer and stays. Water climbs between the bars and falls on the far side." CR>
                      <RTRUE>)>)>)>
 <RFALSE>>

<ROUTINE LB-RUNNEL-PROP-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (<IN? ,LB-DRIFT-BOARD ,LB-RUNNEL-PROP>
               <TELL "The shallow water is fast, and the board is just beyond your hand. A hook could get through the iron rail." CR>)
              (T <TELL "Water skirts the near lip, then turns sharply toward an iron strainer downstream." CR>)>
        <RTRUE>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,LB-RUNNEL-PROP>>
        <TELL "There's no reason to give the storm a second piece of equipment." CR>
        <RTRUE>)>>

<ROUTINE LB-RUNNEL-CONT ()
 <COND (<AND <EQUAL? ,PRSO ,LB-DRIFT-BOARD> <VERB? TAKE>>
        <TELL "You can see the stripe but your fingers will not reach. The iron rail will take a long hook, not a person." CR>
        <RTRUE>)>>

<ROUTINE LB-DRAIN-STRAINER-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (<IN? ,LB-DRIFT-BOARD ,LB-DRAIN-STRAINER>
               <TELL "The cork board is pinned here by the current. Its stripe goes under the hinge." CR>)
              (T <TELL "Rain pulls fragments of bark through the bars. Nothing the width of a board would make it under." CR>)>
        <COND (<FSET? ,LB-DRAIN-STRAINER ,ONBIT>
               <TELL "The hinged frame is tilted enough to reach inside." CR>)
              (T <TELL "You could open the hinged frame by the slack counterweight." CR>)>
        <RTRUE>)
       (<VERB? OPEN MOVE>
        <COND (<FSET? ,LB-DRAIN-STRAINER ,ONBIT> <TELL "The frame is already up on its weight." CR>)
              (T <FSET ,LB-DRAIN-STRAINER ,ONBIT>
                 <TELL "You take the counterweight's slack and the hinged frame tilts. A board caught here would now be in reach." CR>)>
        <RTRUE>)
       (<VERB? CLOSE PUSH>
        <COND (<FSET? ,LB-DRAIN-STRAINER ,ONBIT>
               <FCLEAR ,LB-DRAIN-STRAINER ,ONBIT>
               <TELL "You ease the frame down. Its outer rail is too wide to reach around." CR>)
              (T <TELL "The frame is already down." CR>)>
        <RTRUE>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,LB-DRAIN-STRAINER>>
        <TELL "The strainer is a way to recover things, not a store for them." CR>
        <RTRUE>)>>

<ROUTINE LB-STRAINER-CONT ()
 <COND (<AND <EQUAL? ,PRSO ,LB-DRIFT-BOARD> <VERB? TAKE> <NOT <FSET? ,LB-DRAIN-STRAINER ,ONBIT>>>
        <TELL "You can see it, but the outer rail keeps your arm back. Open the hinged frame or fish it up with the reach hook." CR>
        <RTRUE>)>>

<ROUTINE LB-RECOVER-BOARD ()
 <COND (<NOT <AND <HELD? ,LB-REACH-HOOK> <ACCESSIBLE? ,LB-DRIFT-BOARD>>>
        <TELL "Hold the reach hook beside the board first." CR>)
       (<OR <IN? ,LB-DRIFT-BOARD ,LB-RUNNEL-PROP> <IN? ,LB-DRIFT-BOARD ,LB-DRAIN-STRAINER>>
        <MOVE ,LB-DRIFT-BOARD ,HERE>
        <TELL "The hook finds a small slot at the striped end. You draw the cork board over the rail onto the dry paving. Now it is safe to take." CR>)
       (T <TELL "There is no need to fish it up from here. You can take it directly." CR>)>
 <RTRUE>>

<ROUTINE LB-REACH-HOOK-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The handle is just long enough to work through either of the iron rails. Its tip is wider than a fishhook and narrower than the slot in a board." CR>)
       (<VERB? RUB TOUCH>
        <TELL "The grip is polished by rain and hands. At the far end a small turn in the iron catches your thumb." CR>)
       (<AND <VERB? USE-ON> <EQUAL? ,PRSI ,LB-DRIFT-BOARD>> <LB-RECOVER-BOARD>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-DRIFT-BOARD-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Cork keeps this board on the water. Its near edge has a lifting slot and its two ends carry the same red stripe as the crossing sockets." CR>)
       (<VERB? RUB TOUCH>
        <TELL "The cork dents slightly under your finger. Its two end plates do not; those are made to take a person's weight." CR>)
       (<AND <VERB? USE-WITH> <EQUAL? ,PRSI ,LB-REACH-HOOK>> <LB-RECOVER-BOARD>)
       (<VERB? CROSS> <LB-CROSS-FROM-HERE>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-SPANNED? ()
 <OR <IN? ,LB-DRIFT-BOARD ,LB-NEAR-SILL> <IN? ,LB-DRIFT-BOARD ,LB-FAR-SILL>>>

<ROUTINE LB-SILL-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (<LB-SPANNED?>
               <TELL "The stripe crosses the slot at both banks. The board rests exactly on both stone catches." CR>)
              (T <TELL "A red stripe comes up to each sharp edge, but nothing fills the gap. A board with that stripe would rest in both stone catches." CR>)>)
       (<VERB? RUB TOUCH>
        <TELL "The paint is rough to the touch so someone setting a board can feel the right place in the dark." CR>)
       (<VERB? CROSS> <LB-CROSS-FROM-HERE>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,LB-NEAR-SILL ,LB-FAR-SILL>>
        <COND (<NOT <EQUAL? ,PRSO ,LB-DRIFT-BOARD>> <TELL "Only the marked board can carry your weight across the cut." CR>)
              (<NOT <HELD? ,LB-DRIFT-BOARD>> <TELL "Take the board before trying to lay it." CR>)
              (T <MOVE ,LB-DRIFT-BOARD ,PRSI>
                 <TELL "The board drops into this catch. Its far end settles in the opposite socket. The lifting slot stays on this bank; the board will take your weight from either side." CR>)>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-SOCKET-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "A narrow cut separates two stone sockets. ">
        <COND (<LB-SPANNED?>
               <TELL "A red stripe runs across both banks on the board. ">
               <COND (<OR <AND <HERE? LB-NEAR-SOCKET> <IN? ,LB-DRIFT-BOARD ,LB-NEAR-SILL>>
                          <AND <HERE? LB-FAR-SOCKET> <IN? ,LB-DRIFT-BOARD ,LB-FAR-SILL>>>
                      <TELL "The lifting slot is on this side. ">)
                     (T <TELL "This end is plain; the lifting slot is across the cut. ">)>)
              (T <TELL "You can see the opposite socket, but there is nothing to step on. ">)>
        <COND (<HERE? LB-NEAR-SOCKET>
               <TELL "Runnel Lip is west, Tool Peg south, and the crossing east." CR>)
              (T <TELL "Store Stairs are south, Strainer Landing north, and the crossing west." CR>)>
        <RTRUE>)>>

<ROUTINE LB-BOARD-EAST ()
 <COND (<LB-SPANNED?> ,LB-FAR-SOCKET)
       (T <TELL "There is nothing to step on. The Store Stairs reach the far bank without a board." CR> <RFALSE>)>>

<ROUTINE LB-BOARD-WEST ()
 <COND (<LB-SPANNED?> ,LB-NEAR-SOCKET)
       (T <TELL "There is nothing to step on. Go around by the Store Stairs or Net Arch." CR> <RFALSE>)>>

<ROUTINE LB-STAIR-RAIL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The marks slope upward at both corners. Boards were brought round the stairs often enough to leave their own route when the cut had no crossing." CR>)
       (<VERB? TOUCH RUB>
        <TELL "The worn handspan feels smooth until you reach the far turn. The stairs are still dry enough to get across without taking anything." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-SEINE-ROLL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "A knot wraps the oldest part of the net where it can do the least harm. From the arch you can look down to where bark stops at the strainer." CR>)
       (<VERB? TOUCH RUB>
        <TELL "The net is dry on top and salted below. Someone tied it here to keep the next high water from making it a second strainer." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<SYNTAX WALK ACROSS OBJECT = V-CROSS>

<ROUTINE LB-CROSS-FROM-HERE ()
 <COND (<AND <HERE? LB-NEAR-SOCKET> <EQUAL? ,PRSO ,LB-NEAR-SILL ,LB-DRIFT-BOARD>>
        <DO-WALK ,P?EAST>)
       (<AND <HERE? LB-FAR-SOCKET> <EQUAL? ,PRSO ,LB-FAR-SILL ,LB-DRIFT-BOARD>>
        <DO-WALK ,P?WEST>)
       (T <TELL "There is no prepared crossing there." CR> <RTRUE>)>>

;"Edith's kitchen and Ruth's studio. This exchange has no evidence effects."
<GLOBAL LB-TEA-SCENE 0>

<ROUTINE LB-BLUE-CUP-F ("OPTIONAL" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<AND <HERE? LB-KITCHEN> <EQUAL? ,LB-TEA-SCENE 3>>
               <TELL CTHE ,LB-BLUE-CUP " is back beside Edith's, empty, the handle turned toward the empty chair." CR>)
              (<AND <HERE? LB-KITCHEN> <EQUAL? ,LB-TEA-SCENE 2>>
               <TELL CTHE ,LB-BLUE-CUP " is here too, empty. A dark leaf sticks to the bottom." CR>)
              (<HERE? LB-KITCHEN>
               <TELL CA ,LB-BLUE-CUP " sits nearest your hand. Its tea has gone cold." CR>)
              (T <TELL CA ,LB-BLUE-CUP " stands where you left it." CR>)>
        <RTRUE>)
       (.CONTEXT <RFALSE>) (<VERB? EXAMINE>
        <COND (<G? ,LB-TEA-SCENE 1>
               <TELL "There is a stain at the bottom of the empty cup in the shape of a little country. Around the handle the glaze has worn down to the clay." CR>)
              (T <TELL "A blue cup with a chip opposite the handle. The tea in it has gone cold. Whoever usually holds it has worn a thumb-sized hollow in the glaze." CR>)>)
       (<VERB? TOUCH RUB>
        <TELL "The chip is rough. Turn the handle the other way and your lip would never find it." CR>)
       (<VERB? DRINK DRINK-FROM>
        <COND (<G? ,LB-TEA-SCENE 1> <TELL "The cup is empty." CR>)
              (T <TELL "The tea is cold and not yours. You don't drink it." CR>)>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-EDITH-TEA-TOPIC ()
 <COND (<EQUAL? ,LB-TEA-SCENE 3>
        <TELL "Edith turns the blue handle toward the empty chair. “I'll put the kettle on again when they let her off. I can wait till she asks.”" CR>)
       (<EQUAL? ,LB-TEA-SCENE 2>
        <TELL "“Was she holding it herself?” Edith takes her hand off the bag clasp. “Good. I wanted to go and see. I didn't want to make her be seen.”" CR>)
       (T <TELL "Edith stirs once, though the sugar has long since sunk. “Blue is Ruth's. She said she had to get back to the microphone. I put it where her hand would find it.” She looks at the silent cup. “She wasn't asked to leave it.”" CR>)>
 <RTRUE>>

<ROUTINE LB-RUTH-TEA-TOPIC ()
 <COND (<G? ,LB-TEA-SCENE 1>
        <TELL "“I wasn't thirsty,” Ruth says. Then, much more quietly, “Tell Edith I'll come down when I'm done here. I won't call it being seen to.”" CR>)
       (<EQUAL? ,LB-TEA-SCENE 1>
        <TELL "Ruth takes her hand off the microphone stand. “If you've brought it for me, the ledge is fine. I can pick it up. You don't have to see me do it.”" CR>)
       (T <TELL "“I left mine where Edith put it,” says Ruth. Her hand closes around nothing. “It has a chip. She always turns it to the back.”" CR>)>
 <RTRUE>>

<ROUTINE LB-RUTH-CUP ()
 <COND (<NOT <HELD? ,LB-BLUE-CUP>>
        <TELL "The cup would have to be in your hand first." CR>)
       (<VERB? SHOW>
        <COND (<G? ,LB-TEA-SCENE 1>
               <TELL "Ruth smiles without showing her teeth. “It's the right cup. It was the right cup before.”" CR>)
              (T <SETG LB-TEA-SCENE 1>
                 <TELL "Ruth turns the chip away from herself. “Does the cup have to say where I was, too?” She sees your hand still holding it. “If you've brought it for me, the ledge is fine.”" CR>)>)
       (T <LB-SET-TEA-DOWN>)>
 <RTRUE>>

<ROUTINE LB-SET-TEA-DOWN ()
 <COND (<NOT <AND <HELD? ,LB-BLUE-CUP> <HERE? LB-STUDIO>>>
        <TELL "First take the cup and bring it within reach of the ledge." CR>)
       (<G? ,LB-TEA-SCENE 1>
        <MOVE ,LB-BLUE-CUP ,LB-STUDIO-LEDGE>
        <TELL "You set the empty cup beside her. This time she just nods." CR>)
       (T <MOVE ,LB-BLUE-CUP ,LB-STUDIO-LEDGE>
          <COND (<EQUAL? ,LB-TEA-SCENE 1>
                 <TELL "You leave the cup on the felt, with the chip to the back. Ruth waits until your hand is away. ">)
                (<EQUAL? ,PRSI ,LB-RUTH>
                 <TELL "Ruth takes the blue cup in her free hand and sets it on the felt. The other hand comes away from the stand. ">)
                (T <TELL "You set the blue cup on the felt. For once nothing in the room clicks. ">)>
          <SETG LB-TEA-SCENE 2>
          <TELL "She slips one finger through the handle, then a second. “She turned it that way even when I didn't need her to.” There is only a swallow left. She finishes it and leaves the cup where it was. “Tell her I'll come downstairs when I'm done.”" CR>)>
 <RTRUE>>

<ROUTINE LB-EDITH-CUP ()
 <COND (<NOT <HELD? ,LB-BLUE-CUP>>
        <TELL "First take the cup in hand." CR>)
       (<VERB? SHOW>
        <COND (<G? ,LB-TEA-SCENE 1>
               <TELL "Edith looks down at the empty cup. “That's Ruth's. I know. You can give it to me, if she's finished.”" CR>)
              (T <TELL "“It's only her tea,” says Edith. She turns the chip away from you with the tip of her spoon." CR>)>)
       (T <MOVE ,LB-BLUE-CUP ,LB-KITCHEN>
          <COND (<EQUAL? ,LB-TEA-SCENE 2>
                 <SETG LB-TEA-SCENE 3>
                 <TELL "Edith puts the cup down beside her own. You pass on that Ruth will come downstairs when she's done. Edith draws out the empty chair with her foot, just one small scrape. “Then I'll sit here.” She doesn't touch her bag." CR>)
                (T <TELL "Edith takes the cup and sets its chip toward the wall. “It can wait here.”" CR>)>)>
 <RTRUE>>

<ROUTINE LB-STUDIO-LEDGE-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,LB-STUDIO-LEDGE> <EQUAL? ,PRSO ,LB-BLUE-CUP>>
        <LB-SET-TEA-DOWN>)
       (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (<IN? ,LB-BLUE-CUP ,LB-STUDIO-LEDGE>
               <TELL "The blue cup stands on the felt, its chip turned toward the wall." CR>)
              (T <TELL "The felt is there so an announcer can set something down without broadcasting the sound." CR>)>
        <RTRUE>)>>

<ROUTINE LB-TEA-CODA ()
 <COND (<AND <EQUAL? ,LB-TEA-SCENE 3> <IN? ,LB-BLUE-CUP ,LB-KITCHEN>>
        <TELL "After the announcement, Edith sets the kettle back on the range. She leaves the blue cup with the handle facing the empty chair." CR CR>)>>

;"Bess wants the name kept; Len wants the warmth dispatched. Neither needs
  to be told anything about Vane. Two acceptable outcomes, no case flags."
<GLOBAL LB-BESS-PERMISSION <>>
<GLOBAL LB-RELIEF-SENT 0>

<ROUTINE LB-TOMAS-RELIEF ()
 <COND (<G? ,LB-RELIEF-SENT 0>
        <TELL "Tomas moves the telegraph lead aside so a drop can fall between it and the shelf. “If Len put it in the sling, nothing more to send. There are households I should never have had to put on a list.”" CR>)
       (T <TELL "“When the storm first cut the path I asked for a list of who was cold,” Tomas says. “Bess sent me a parcel that was warm. I haven't asked again.”" CR>)>>

<ROUTINE LB-BESS-F ()
 <COND (<VERB? EXAMINE>
        <COND (<IN? ,LB-NAME-STRIP ,LB-BESS>
               <TELL "Bess loops the strip over two fingers while she looks for the opening in her own cuff." CR>)
              (<G? ,LB-RELIEF-SENT 0>
               <TELL "Bess threads the empty needle at last." CR>)
              (T <TELL "Bess has pricked the pad of her thumb. She keeps pressing it on a piece of brown paper to see if the mark has stopped growing." CR>)>
        <RTRUE>)
       (<AND <EQUAL? ,PRSO ,LB-BESS> <VERB? TELL>
             <EQUAL? ,PRSI ,LB-RELIEF-TOPIC ,LB-WOOL-PARCEL ,LB-NAME-STRIP>>
        <COND (<EQUAL? ,LB-RELIEF-SENT 2>
               <TELL "“The Carters can unpick it themselves, if they want,” Bess says. “That's a better thing to be able to do than have it read out to you.”" CR>)
              (<IN? ,LB-NAME-STRIP ,LB-BESS>
               <TELL "“My sister is Nora Carter now. But when she stitched this she thought she'd always be Nora Dunn. I'm not throwing either name out.”" CR>)
              (T <SETG LB-BESS-PERMISSION T>
                 <TELL "“Len wants wool. I want my sister's stitching kept out of the handover. Bring me the strip if you like. Or tuck it deep and close the parcel; Nora can find it herself when she's warm. Don't hand it over open.”" CR>)>
        <RTRUE>)
       (<AND <EQUAL? ,PRSI ,LB-BESS> <VERB? SHOW GIVE>
             <EQUAL? ,PRSO ,LB-NAME-STRIP>>
        <COND (<VERB? SHOW>
               <TELL "Bess starts to say the name, then only touches a loose red end. “There she is.” She leaves the strip in your hand." CR>)
              (<NOT <HELD? ,LB-NAME-STRIP>>
               <TELL "You'll have to take the strip out of its wrapping first." CR>)
              (T <MOVE ,LB-NAME-STRIP ,LB-BESS>
                 <TELL "Bess holds the strip against her cuff to check its length. “Trust wool to get there first,” she says. “Thank you.”" CR>)>
        <RTRUE>)
       (<AND <EQUAL? ,PRSO ,LB-BESS> <VERB? HELLO>>
        <TELL "Bess taps her thumb twice on the paper. “If it's for the distribution, talk to Len. If it's about how we've packed things, talk to me.”" CR>
        <RTRUE>)>>

<ROUTINE LB-LEN-F ()
 <COND (<VERB? EXAMINE>
        <COND (<G? ,LB-RELIEF-SENT 0>
               <TELL "Len's hands are empty, but they still fall the distance apart they did with the sling between them." CR>)
              (T <TELL "Len moves each knot half an inch with his thumb. The second time round he finds none that move." CR>)>
        <RTRUE>)
       (<AND <EQUAL? ,PRSO ,LB-LEN> <VERB? TELL>
             <EQUAL? ,PRSI ,LB-RELIEF-TOPIC ,LB-WOOL-PARCEL ,LB-NAME-STRIP>>
        <COND (<G? ,LB-RELIEF-SENT 0>
               <TELL "“I'll put it right in their kitchen, not on the step,” Len says. “Houses feel warmer if there's something waiting inside.”" CR>)
              (T <TELL "“Give me the wool, or set the parcel in the sling. I'll take it by the cottage path. If there's a name strip, finish with Bess first. Doesn't need to come open for my benefit.”" CR>)>
        <RTRUE>)
       (<AND <EQUAL? ,PRSI ,LB-LEN> <VERB? SHOW GIVE>>
        <COND (<EQUAL? ,PRSO ,LB-WOOL-PARCEL>
               <COND (<VERB? SHOW>
                      <TELL "Len leaves both hands on the sling. “That looks dry. Are you showing it to me, or handing it over? You can set it in the sling if it’s for the cottages.”" CR>
                      <RTRUE>)
                     (T <LB-RELIEF-DELIVER>)>)
              (<EQUAL? ,PRSO ,LB-NAME-STRIP>
               <TELL "Len shields the cloth from the open end of the boat room with his forearm. “I don't need to read that. Ask Bess where it belongs.”" CR>
               <RTRUE>)>)>>

<ROUTINE LB-RELIEF-DELIVER ()
 <COND (<G? ,LB-RELIEF-SENT 0> <TELL "Len has already tied off that load." CR>)
       (<NOT <HELD? ,LB-WOOL-PARCEL>> <TELL "Take the parcel before passing it to Len." CR>)
       (<FSET? ,LB-WOOL-PARCEL ,OPENBIT>
        <TELL "Len puts his palm over the open end without looking. “Close the parcel first. It'll snag on the sling like that, and I don't need to see what's in it.”" CR>)
       (<AND <IN? ,LB-NAME-STRIP ,LB-WOOL-PARCEL> ,LB-BESS-PERMISSION>
        <SETG LB-RELIEF-SENT 2>
        <MOVE ,LB-WOOL-PARCEL ,LB-LOAD-SLING>
        <TELL "Len draws the sling around the wrapped wool. “Not a name on it.” He tucks the opening against his chest. “Doesn't need one where it's going.”" CR>)
       (<IN? ,LB-NAME-STRIP ,LB-BESS>
        <SETG LB-RELIEF-SENT 1>
        <MOVE ,LB-WOOL-PARCEL ,LB-LOAD-SLING>
        <TELL "Len seats the parcel low in the sling. “Good. The thing that goes has gone. The thing that stays has stayed.” He ties a lifting knot with one pull." CR>)
       (T <TELL "Len keeps his hands on the knots. “Bess wants to say what happens to the name strip. We have a minute. Go and ask her about the relief.”" CR>)>
 <RTRUE>>

<ROUTINE LB-WOOL-PARCEL-F ()
 <COND (<AND <EQUAL? ,PRSI ,LB-WOOL-PARCEL> <VERB? PUT PUT-ON>
             <NOT <EQUAL? ,PRSO ,LB-NAME-STRIP>>>
        <TELL "This wool is meant for somebody's bed. Leave other things out of it." CR>
        <RTRUE>)
       (<AND <G? ,LB-RELIEF-SENT 0> <VERB? OPEN TAKE UNWRAP EMPTY>>
        <TELL "The lifting knots hold the whole parcel together now. Len rests his hand on them; it's packed for the cottages." CR>
        <RTRUE>)
       (<VERB? SEARCH LOOK-INSIDE>
        <COND (<NOT <FSET? ,LB-WOOL-PARCEL ,OPENBIT>>
               <TELL "The folded wool keeps what's inside out of sight." CR>)
              (<IN? ,LB-NAME-STRIP ,LB-WOOL-PARCEL>
               <TELL CA ,LB-NAME-STRIP " rests between the folds, under a loose red end." CR>)
              (T <TELL "Only the dry wool folds touch each other." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE>
        <TELL "The wool is still warm from drying. Its two folded edges meet like a mouth">
        <COND (<FSET? ,LB-WOOL-PARCEL ,OPENBIT>
               <TELL ", open under a loose loop">
               <COND (<IN? ,LB-NAME-STRIP ,LB-WOOL-PARCEL>
                      <TELL "; a red thread sticks out, still attached to an embroidered strip">)>)
              (T <TELL ", closed by its loop">)>
        <TELL ,PERIOD>
        <RTRUE>)
       (<VERB? OPEN CLOSE>
        <COND (<VERB? CLOSE>
               <COND (<FSET? ,LB-WOOL-PARCEL ,OPENBIT>
                      <FCLEAR ,LB-WOOL-PARCEL ,OPENBIT>
                      <TELL "You fold the warm edge inward and pull the loop over it." CR>)
                     (T <TELL "The folded edge is already caught under the loop." CR>)>)
              (<FSET? ,LB-WOOL-PARCEL ,OPENBIT> <TELL "The loop is already slack." CR>)
              (T <FSET ,LB-WOOL-PARCEL ,OPENBIT>
                 <TELL "The loop slips aside and the folded edge opens." CR>)>
        <RTRUE>)>>

<ROUTINE LB-NAME-STRIP-F ()
 <COND (<AND <VERB? TAKE> <IN? ,LB-NAME-STRIP ,LB-BESS>>
        <TELL "Bess hasn't offered to hand it back." CR>
        <RTRUE>)
       (<VERB? READ EXAMINE>
        <TELL "The strip reads NORA DUNN in red. The tail of the last N is a tree with three branches. It isn't a mark anybody would put on an inventory." CR>
        <RTRUE>)>>

<ROUTINE LB-PACKING-LESSON-F ()
 <COND (<VERB? READ EXAMINE>
        <TELL "The lesson is sewn in wool, not written: a loose loop on one side; a tight one on the other. Small embroidered hands show you how to close a parcel without exposing what's inside." CR>
        <RTRUE>)
       (<VERB? TOUCH RUB>
        <TELL "The ends of the thread are knotted on the front. Whoever made this wanted children to feel where the fingers go." CR>
        <RTRUE>)>>

<ROUTINE LB-RELIEF-GRILLE-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE LOOK-BEHIND>
        <COND (<HERE? LB-PARCEL-STORE>
               <TELL "You can see the trestle in the Exchange Counter through the bars. The shelf does not touch them; even a small hand could not reach either side." CR>)
              (<IN? ,LB-WOOL-PARCEL ,LB-RELIEF-SHELF>
               <TELL "A parcel of wool sits on the low shelf beyond the grille. The near edge of the shelf is behind solid brick. To touch anything on it you would have to use the store door by the Side Entry." CR>)
              (T <TELL "One square on the shelf is a lighter colour than the rest. Nothing is close enough to touch through the grille." CR>)>
        <RTRUE>)
       (<VERB? TOUCH RUB PUSH MOVE OPEN TAKE ENTER THROUGH>
        <COND (<HERE? LB-PARCEL-STORE> <TELL "The bars are set in brick. The Side Entry is east." CR>)
              (T <TELL "The bars are set in brick. Your fingers touch neither shelf nor latch. The Side Entry is north." CR>)>
        <RTRUE>)
       (<AND <EQUAL? ,PRSI ,LB-RELIEF-GRILLE> <VERB? PUT PUT-ON THROW>>
        <COND (<EQUAL? ,PRSO ,LB-NAME-STRIP>
               <TELL "The cloth would fit, but you can't reach far enough to set it on anything. It would fall straight to the ground." CR>)
              (T <TELL "That's too wide for the gap. There's a door through the Side Entry." CR>)>
        <RTRUE>)>>

<ROUTINE LB-RELIEF-SHELF-F ("OPTIONAL" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<FIRST? ,LB-RELIEF-SHELF>
               <TELL "On " THE ,LB-RELIEF-SHELF " you see ">
               <PRINT-CONTENTS ,LB-RELIEF-SHELF>
               <TELL ".">)
              (T <TELL "A clean square in the dust marks " THE ,LB-RELIEF-SHELF ".">)>
        <CRLF> <RTRUE>)
       (.CONTEXT <RFALSE>)
       (<VERB? EXAMINE>
        <COND (<IN? ,LB-WOOL-PARCEL ,LB-RELIEF-SHELF>
               <TELL "The shelf divides the room at the height a child can reach. A wool parcel rests on the low part." CR>)
              (T <TELL "It looks exactly how a shelf should after it has done its job." CR>)>
        <RTRUE>)>>

<ROUTINE LB-LOAD-SLING-F ("OPTIONAL" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<IN? ,LB-WOOL-PARCEL ,LB-LOAD-SLING>
               <TELL "Len has a load lying ready in " THE ,LB-LOAD-SLING ": " THE ,LB-WOOL-PARCEL ", well back from the damp. Its knots lift clear of the boards." CR>)
              (T <TELL CA ,LB-LOAD-SLING " lies slack at Len's feet, with nothing in it." CR>)>
        <RTRUE>)
       (.CONTEXT <RFALSE>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,LB-LOAD-SLING>>
        <COND (<EQUAL? ,PRSO ,LB-WOOL-PARCEL> <LB-RELIEF-DELIVER>)
              (T <TELL "Len steadies the sling. “Only this load, please. There's a long path before anybody can put it down.”" CR>
                 <RTRUE>)>)
       (<VERB? EXAMINE LOOK-INSIDE>
        <COND (<IN? ,LB-WOOL-PARCEL ,LB-LOAD-SLING>
               <TELL "The sling hugs the wool along both sides. The carrying knots stand up ready for a hand." CR>)
              (T <TELL "The centre of the sling is deep enough to stop a wool parcel sliding out; the margin is broad enough to draw across it." CR>)>
        <RTRUE>)>>

<ROUTINE LB-RELIEF-BASIN-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
        <TELL "The water makes two small rings at the copper dent, then one big one. The basin is wedged into the sill and keeps the broken gutter off the path." CR>
        <RTRUE>)
       (<VERB? LISTEN>
        <TELL "The dent answers a falling drop like the short note of a wooden spoon on a pan." CR>
        <RTRUE>)
       (<VERB? TOUCH TAKE MOVE>
        <TELL "The rim gives no purchase. Below it the little path goes round dry toward the Sling Floor." CR>
        <RTRUE>)>>

<ROUTINE LB-RELIEF-HATCH-F ()
 <COND (<VERB? EXAMINE>
        <TELL "A chimney holds it upright. The hinge wears a bright crescent where a hundred boots walked down beside it." CR>
        <RTRUE>)
       (<VERB? ENTER THROUGH CLIMB-FOO CLIMB-DOWN>
        <DO-WALK ,P?DOWN>
        <RTRUE>)
       (<VERB? CLOSE>
        <TELL "Its end would thump right into the chimney. The route down is open." CR>
        <RTRUE>)>>

<ROUTINE LB-EXCHANGE-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Bess Dunn stands behind a trestle. ">
        <COND (<IN? ,LB-NAME-STRIP ,LB-BESS>
               <TELL "She has threaded her needle and is slipping a red strip into her cuff. ">)
              (<G? ,LB-RELIEF-SENT 0>
               <TELL "She has threaded her needle again. Whatever she is mending, the stitches face in. ">)
              (T <TELL "She holds an unthreaded needle like a pointer, moving it from face to face as people pass. ">)>
        <TELL "A packing lesson hangs beside the counter. Felt Lane is east, the Peep Grille west and the Drying Gallery north." CR>
        <RTRUE>)>>

<ROUTINE LB-BOAT-ROOM-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "A rescue boat sits under the roof. Len Sayer makes up loads for the cottage paths. The sling floor is east." CR>
        <RTRUE>)>>

<ROUTINE LB-FELT-FOOTPRINTS-F ()
 <COND (<VERB? EXAMINE FOLLOW>
        <TELL "The prints slant west to the counter. They were made by stocking feet; whoever lifted the child did not have time to find its shoes." CR> <RTRUE>)
       (<VERB? TOUCH RUB>
        <TELL "The felt is soft under the fingers except where the cloth has worn thin under heels." CR> <RTRUE>)>>

<ROUTINE LB-DRYING-SAUCERS-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
        <TELL "Half the saucers hold water and half only a little lint. The one with a lion on it sits under a child's shirt with no buttons." CR> <RTRUE>)
       (<VERB? LOOK-UNDER>
        <TELL "Somebody turned each saucer so the chip was toward the wall. Underneath there is nothing fancier than three dried feet of glaze." CR> <RTRUE>)
       (<VERB? TAKE MOVE>
        <TELL "If you move the saucers the shirts will go on dripping. The bare boards are slippery enough without that." CR> <RTRUE>)>>

<ROUTINE LB-LOW-DOOR-F ()
 <COND (<VERB? EXAMINE TOUCH RUB>
        <TELL "There is a thumbprint in the primer at the height of the latch. A very small thumb could let you into the store." CR> <RTRUE>)
       (<VERB? ENTER THROUGH> <DO-WALK ,P?WEST> <RTRUE>)
       (<VERB? OPEN>
        <TELL "It stands open. All you need to take is a step west." CR> <RTRUE>)>>

<ROUTINE LB-MEASUREMENTS-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "The marks are in three hands. Each hand has added one in pencil at the bottom: WITH SHOES, BOOTS, WITHOUT. It took them all morning to agree on a size for the stair." CR> <RTRUE>)
       (<VERB? TOUCH RUB>
        <TELL "The chimney is cool, but black dust still comes away at the edge of the tape. The strip is held fast." CR> <RTRUE>)>>

<ROUTINE LB-WASHER-WALL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The patch is the colour of a chipped egg. All the basket handles wore it at the same height. Whoever carries your load this way has just room to turn." CR> <RTRUE>)
       (<VERB? TOUCH RUB>
        <TELL "It's dry as you run your shoulder over it. The gutter runs down the far side of the walk." CR> <RTRUE>)>>

<ROUTINE LB-STRETCHER-F ()
 <COND (<VERB? EXAMINE>
        <TELL "A child's size is chalked at one end and adult at the other. There's a single loop so whoever has only one good hand can hold on from either end." CR> <RTRUE>)
       (<VERB? TAKE MOVE>
        <TELL "It is here in case someone cannot make the turn upright. Better leave it where two people can reach it." CR> <RTRUE>)
       (<VERB? SIT LIE-DOWN ENTER>
        <TELL "The canvas sinks into a seat, but the crossbar is designed for someone lying still, not waiting in comfort. You get up again." CR> <RTRUE>)>>
