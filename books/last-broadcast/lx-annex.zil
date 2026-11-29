;"Optional corroboration and protection of the accounts. None of this
  evidence replaces the instrument comparison or the witness interviews."
<GLOBAL LX-TIDE-NOTED <>>
<GLOBAL LX-MONITOR-OFF <>>
<GLOBAL LX-MONITOR-HEARD <>>
<GLOBAL LX-SERVICE-CUT <>>
<GLOBAL LX-RISER-OPEN <>>
<GLOBAL LX-MARKED-ACCOUNTS <>>
<GLOBAL LX-AUDITED <>>
<GLOBAL LX-SECOND-WITNESS <>>
<GLOBAL LX-SEALED <>>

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
       (T <SETG LX-SEALED T>
        <TELL "One cover takes the monitor finding; the other takes the workers' duplicate. Neither needs to hide behind the other. They can leave Saint Bride in different hands." CR>)>>

<ROUTINE LX-CODA ()
 <COND (,LX-SEALED
        <TELL "At first light the cooperative collects its stamped packet. The constable takes a different one. She asks who sorted the papers. Two people say they did, and both of them are right." CR>)>>

<ROUTINE LX-EBB-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A lead scale with hand-cut notches. Every cut has the wire brushed away except the 9:20 mark." CR>)
       (<VERB? READ> <TELL "The watchman measured two feet above normal at 9:20. Nobody in an ordinary pilot boat could have reached the station then." CR>)>>

<ROUTINE LX-BOATHOOK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The shaft has been laid with the thin end towards the slip so it can be handed to someone below." CR>)
       (<VERB? RUB> <TELL "The tar smudges, but the fresh lashing does not. The hook has not pulled anyone aboard tonight." CR>)>>

<ROUTINE LX-DRYSLIP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The block is chained to the ways on both sides; no launch can pass without bringing a second chain into play." CR>)
       (<VERB? MOVE> <TELL "The two chains sing in different notes. Their padlocks were put on in dry weather, before the gale." CR>)>>

<ROUTINE LX-CREEK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "An iron striking plate on the inside keeps the flap from slamming in the wind." CR>)
       (<VERB? OPEN> <TELL "Wind comes in short, unrelated shoves. It sounds nothing like the steady wash heard during the appeal." CR>)>>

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
