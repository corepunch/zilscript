;"Local relief work: ridge warning, village bedding, and the live witness.
  The three optional discoveries change the return epilogue but never block
  the original finale. Rooms and object declarations live in dungeon.zil."

<GLOBAL BWD-DRAIN-LOW <>>
<GLOBAL BWD-RIDGE-SENT <>>
<GLOBAL BWD-MATCHED <>>
<GLOBAL BWD-WRAPPED <>>
<GLOBAL BWD-BEDDING-SENT <>>
<GLOBAL BWD-REPEAT-HEARD <>>
<GLOBAL BWD-SAMPLE-PRINTED <>>
<GLOBAL BWD-WITNESS-SENT <>>

<ROUTINE BWD-HINGE-F ()
 <COND (<VERB? EXAMINE> <TELL "The lower pin has worn to a bright half-moon. The door is gone; its hinge still moves when the shelters breathe." CR>)
       (<VERB? PUSH MOVE> <TELL "The hinge turns half an inch. Somewhere underneath, water answers the click." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-NAILS-F ()
 <COND (<VERB? EXAMINE> <TELL "The top nail is green; the water must have stood that high for a long while. The north passage was built higher than this one." CR>)
       (<VERB? RUB> <TELL "The highest nail has a wire around it. Someone measured a child against this wall well after the flood." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-SLUICE-F ()
 <COND (<VERB? EXAMINE RUB KNOCK>
        <COND (,BWD-DRAIN-LOW
               <TELL "The blue notch marks a safe depth. The float has dropped below it; the treads on the crossing are clear." CR>)
              (<VERB? RUB KNOCK>
               <TELL "The float shivers without dropping. Water must actually leave the drain." CR>)
              (T <TELL "A blue notch marks a safe depth. The brass float is above the notch. Pumping the drain would clear the crossing." CR>)>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-COUNTER-F ()
 <COND (<VERB? EXAMINE> <TELL "There is a shallow circle cut into the felt. Someone set a hot cup here often enough to burn its shape into the stone." CR>)
       (<VERB? RUB> <TELL "The felt is only damp at the edges. This would still be a good place to rest." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-DRAIN-F ()
 <COND (<VERB? EXAMINE> <TELL "A bent tube leads to a channel farther down the slope. Push the piston to send water out of the shelter." CR>)
       (<VERB? PUSH MOVE USE RPG-POWER>
        <COND (,BWD-DRAIN-LOW <TELL "Only a trickle remains in the drain." CR>)
              (T <SETG BWD-DRAIN-LOW T>
                 <TELL "The piston coughs. Water slips under the blue mark and you hear the boards at the crossing settle." CR>)>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-BENCH-F ()
 <COND (<VERB? EXAMINE> <TELL "The groove takes one fine strand. A warning signal needs a note fine enough to pass through the slotted rotor." CR>)
       (<VERB? RUB> <TELL "A thumbnail catches in the groove. Whoever did this had to hear the note again and again." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-MEASURE-F ()
 <COND (<VERB? EXAMINE> <TELL "Above the blue line is safe footing. Below it the crossing is too deep to see the next tread. The drain pit controls this water." CR>)
       (<VERB? RUB> <TELL "Your finger traces a set of small grooves: people tested the water here, not from the dry end." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-CABINET-F ()
 <COND (<VERB? EXAMINE> <TELL "The cupboard has a spring catch, not a lock. Open it to look for a part small enough to fit the ridge rotor." CR>)
       (<VERB? OPEN> <COND (<FSET? ,BWD-CABINET-PROP ,OPENBIT>
               <TELL "It is already open." CR>)
              (T <FSET ,BWD-CABINET-PROP ,OPENBIT>
                 <COND (<IN? ,BWD-REED ,BWD-CABINET-PROP> <TELL "You catch the spring with your thumb. Inside, a small ceramic reed lies in a felt groove." CR>)
                       (T <TELL "You open it. It is empty." CR>)>)>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-TELLTALE-F ()
 <COND (<VERB? EXAMINE> <TELL "The strip lifts twice. Two short notes meant shelter, not an order to run. The rotor was cut to make that warning." CR>)
       (<VERB? LISTEN> <TELL "Click, click. It is the same interval as two footsteps, with plenty of room for a slower third." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-RAG-F ()
 <COND (<VERB? EXAMINE> <TELL "The bars protect a drainage channel, not a doorway. Past the grating the duct comes up against the old rotor." CR>)
       (<VERB? PULL BW-PULL MOVE> <TELL "The grating is pinned from below. You straighten one sodden strip instead of sending it down the drain." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-ROTOR-F ()
 <COND (<AND <VERB? PUT PUT-ON BW-FIT> <EQUAL? ,PRSI ,BWD-ROTOR-PROP>>
        <COND (<NOT <EQUAL? ,PRSO ,BWD-REED>> <TELL "That will not fit. A reed would fit in the near slot. That slot speaks at the end of a pulse; a bare rotor just rattles." CR>)
              (<NOT <IN? ,BWD-REED ,WINNER>> <TELL "Hold it in your hand before fitting it." CR>)

              (T <MOVE ,BWD-REED ,BWD-ROTOR-PROP> <TELL "The reed touches both walls of the slot. The next gust sets it humming." CR>)>)
       (<AND <EQUAL? ,PRSO ,BWD-ROTOR-PROP> <VERB? EXAMINE LOOK-INSIDE>> <TELL "A reed would fit in the near slot. That slot speaks at the end of a pulse; a bare rotor just rattles." CR>)
       (<AND <EQUAL? ,PRSO ,BWD-ROTOR-PROP> <VERB? OPEN USE>> <TELL "A reed would fit in the near slot. That slot speaks at the end of a pulse; a bare rotor just rattles." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-WIND-F ()
 <COND (<VERB? EXAMINE> <TELL "Two layers of paper fold the echoes inward. You can hear the rotor from this recess without the storm drowning it out." CR>)
       (<VERB? LISTEN> <TELL "The sound in the folds is the rotor, separated from the rush of wind." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-LOOKOUT-F ()
 <COND (<VERB? EXAMINE> <TELL "The crank lets wind into the rotor. With a fitted reed and the duct drained, turning it sends a two-note warning down to camp." CR>)
       (<VERB? TURN BW-TURN MOVE PUSH USE>
        <COND (,BWD-RIDGE-SENT <TELL "The shelters below know the signal now. They answer with two knocks." CR>)
              (<NOT <IN? ,BWD-REED ,BWD-ROTOR-PROP>>
               <TELL "The bare rotor clatters. Fit the ceramic reed in the wind rotor first." CR>)
              (<NOT ,BWD-DRAIN-LOW>
               <TELL "The rotor hums, but the flooded duct swallows it. Lower the water at " THE ,BWD-DRAIN-PROP ,PERIOD>)
              (T <SETG BWD-RIDGE-SENT T>
                 <TELL "Two short notes carry down the ridge. For a second there is no reply. Then they come back, the second knock made by a smaller hand." CR>)>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-CHALK-F ()
 <COND (<VERB? EXAMINE> <TELL "The people collecting bedding wrote down names, not numbers. Ren put her name and her grandfather’s on one line." CR>)
       (<VERB? READ> <TELL "The first names have a red string across them. Follow the bedding tally to learn where those households meant to wait." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-WARM-F ()
 <COND (<VERB? EXAMINE> <TELL "The top is too hot, the sides just right. The marks at knee height are from children warming their hands." CR>)
       (<VERB? RUB> <TELL "The heat travels under your fingernails. Outside, the rain does not seem quite so loud." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-TALLY-F ()
 <COND (<VERB? READ EXAMINE> <TELL "The tally reads REN + GRANDFATHER: RED BIRD. The tag they need is on the nest cord in the rookery. Match it to the bedding basket when you take it out." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-SLEEP-F ()
 <COND (<AND <VERB? PUT PUT-ON BW-FIT> <EQUAL? ,PRSI ,BWD-SLEEP-PROP>>
        <COND (<NOT <EQUAL? ,PRSO ,BWD-TAG>> <TELL "That will not fit. The lid closes over a neat shallow notch. A red-bird tag would catch there without ripping the linen." CR>)
              (<NOT <IN? ,BWD-TAG ,WINNER>> <TELL "Hold it in your hand before fitting it." CR>)
              (,BWD-MATCHED <TELL "That household’s bedding is already matched." CR>)
              (T <SETG BWD-MATCHED T> <MOVE ,BWD-TAG ,BWD-SLEEP-PROP> <TELL "The tag catches. Under the basket’s handle you find a blanket stitched to a smaller one. In the mending room, the quilt frame can hold them together." CR>)>)
       (<AND <EQUAL? ,PRSO ,BWD-SLEEP-PROP> <VERB? EXAMINE LOOK-INSIDE>> <TELL "The lid closes over a neat shallow notch. A red-bird tag would catch there without ripping the linen." CR>)
       (<AND <EQUAL? ,PRSO ,BWD-SLEEP-PROP> <VERB? OPEN USE>> <TELL "The lid closes over a neat shallow notch. A red-bird tag would catch there without ripping the linen." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-SILL-F ()
 <COND (<VERB? EXAMINE> <TELL "The marks stop at Ren’s chin. The last one was added while her grandfather was sitting close enough to hold the ribbon taut." CR>)
       (<VERB? RUB> <TELL "Someone left the last knot loose. There can be another mark if they make it home." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-BREAD-F ()
 <COND (<VERB? EXAMINE> <TELL "The clamp can hold bread with one hand, the way a neighbor might hold a door. The bite marks are small." CR>)
       (<VERB? PUSH MOVE> <TELL "The clamp opens. You leave the bread where the next person can get at it." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-ROOK-F ()
 <COND (<VERB? EXAMINE> <TELL "The cord is worn at the red-bird loop. Families hung their bedding tags here so they could carry a basket with both hands." CR>)
       (<VERB? PULL BW-PULL MOVE> <TELL "The cord springs back. Only the tag clipped to it should come away." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-APRON-F ()
 <COND (<VERB? EXAMINE> <TELL "The bottom link hangs in the gutter so water doesn’t drum on the windows. A loop above it was repaired with a crooked bit of wire." CR>)
       (<VERB? LISTEN> <TELL "Between the drops you hear someone counting only the people who have actually arrived." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-QUEUE-F ()
 <COND (<VERB? EXAMINE> <TELL "The rail is worn at the corner where families wait. Marks for the next place are carved in chalk, easy to rub out." CR>)
       (<VERB? RUB> <TELL "A low notch is deep enough for a child to curl three fingers into it." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-CHAPEL-F ()
 <COND (<VERB? EXAMINE> <TELL "The point is blunt so it won’t split thick linen. A tag on a loose blanket can be mended without unpicking the whole thing." CR>)
       (<VERB? RUB> <TELL "The needle rocks in the cork. Whoever left it set it where the next worker couldn’t prick a finger." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-QUILT-F ()
 <COND (<VERB? EXAMINE> <TELL "Tightening this frame will hold a whole household’s blankets together. First match the tag to its bedding basket so the right patch will show." CR>)
       (<VERB? PULL BW-PULL MOVE USE>
        <COND (,BWD-WRAPPED <TELL "The right bundles are tied. The crew hook at the river window will call the carriers." CR>)
              (<NOT ,BWD-MATCHED> <TELL "You could tie any two blankets here. Match the red bird tag to its basket in the blanket store before tightening the frame." CR>)
              (T <SETG BWD-WRAPPED T>
                 <TELL "You pull out the slack. A bigger quilt folds around a smaller one without hiding its corner. They can carry both without letting go of each other." CR>)>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-PLAY-F ()
 <COND (<VERB? EXAMINE> <TELL "The crowded square has an extra footprint in it. They must have given someone a turn who showed up late." CR>)
       (<VERB? RUB> <TELL "Chalk comes away on your palm. You put your own small dash next to the added square." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-RIVER-F ()
 <COND (<VERB? EXAMINE> <TELL "Pull the hook to tell the bedding crew that the packets are ready. They should stay where there is shelter until the blankets are identified and tied." CR>)
       (<VERB? PULL BW-PULL MOVE USE>
        <COND (,BWD-BEDDING-SENT <TELL "You hear the carriers on the sheltered path. They have what they came for." CR>)
              (<NOT ,BWD-WRAPPED> <TELL "No one should come out in this rain for loose blankets. Draw the quilt frame tight first." CR>)
              (T <SETG BWD-BEDDING-SENT T>
                 <TELL "A hook answers yours from downriver. Someone takes up the bedding. Ren holds the smaller corner while her grandfather takes the weight." CR>)>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-WAKE-F ()
 <COND (<VERB? EXAMINE> <TELL "The handrail is doubled where a place on the deck used to move. A crew that had to run here wanted one thing that would stay put." CR>)
       (<VERB? RUB> <TELL "The next tremor holds itself to the deck. The handrail keeps your fingers steady." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-LENS-F ()
 <COND (<VERB? EXAMINE> <TELL "The pupil is a tiny clock. It records one change after another, whether or not anyone has agreed to it." CR>)
       (<VERB? LISTEN> <TELL "The pupil rocks three times and resets. The sound might be a memory, except that it never breathes." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-CHEST-F ()
 <COND (<VERB? EXAMINE> <TELL "The envelope keeps a blank strip from curling in dry air. There is a thumb tab to open it." CR>)
       (<VERB? OPEN> <COND (<FSET? ,BWD-CHEST-PROP ,OPENBIT>
               <TELL "It is already open." CR>)
              (T <FSET ,BWD-CHEST-PROP ,OPENBIT>
                 <COND (<IN? ,BWD-SAMPLE ,BWD-CHEST-PROP> <TELL "The sleeve opens along its seam. A blank strip lies flat inside." CR>)
                       (T <TELL "You open it. It is empty." CR>)>)>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-HALL-F ()
 <COND (<VERB? EXAMINE> <TELL "One long shadow appears at the same point every time. It is the length of a single press, not the length of a voice." CR>)
       (<VERB? RUB> <TELL "A series of identical hills presses back. A hand at the other end would not make exactly the same mark twice." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-PRINT-F ()
 <COND (<VERB? EXAMINE> <TELL "The rack loads a recording one strip at a time. An empty strip goes through the printing bed farther in, not here." CR>)
       (<VERB? PUSH MOVE> <TELL "One empty clip advances. Its click is much louder than the paper it has not carried." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-WHISPER-F ()
 <COND (<VERB? EXAMINE> <TELL "The horn curls toward its source instead of out to a room. Listen through it to compare a live answer with a playback." CR>)
       (<VERB? LISTEN>
        <SETG BWD-REPEAT-HEARD T>
        <TELL "You hold your breath through two pulses. The same crowd answers each time, on exactly the same beat. Nobody is taking a breath on the far end." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-CLOAK-F ()
 <COND (<VERB? EXAMINE> <TELL "Inside the turned cuff there is a repaired seam, and a small thumb mark in the dust. It belonged to someone who expected to come back." CR>)
       (<VERB? RUB> <TELL "Your fingers find the place an elbow used to be. No printed answer could tell you that." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-CUSTODY-F ()
 <COND (<VERB? EXAMINE READ> <TELL "The plate says HOLD THE ORIGINAL. In smaller type: leave the duplicate in circulation. The record was built to keep the two apart." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-REGISTER-F ()
 <COND (<VERB? EXAMINE> <TELL "The original was a command to stay; the repeat was stored as an answer. Nothing here proves anybody spoke back." CR>)
       (<VERB? READ> <TELL "The same mark appears for every household. A copy can prove the repetition without destroying the original." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-REDACTOR-F ()
 <COND (<AND <VERB? PUT PUT-ON BW-FIT> <EQUAL? ,PRSI ,BWD-REDACTOR-PROP>>
        <COND (<NOT <EQUAL? ,PRSO ,BWD-SAMPLE>> <TELL "That will not fit. The bed holds a strip tight to record a sample. Compare the recording through the ear trumpet before choosing what to print." CR>)
              (<NOT <IN? ,BWD-SAMPLE ,WINNER>> <TELL "Hold it in your hand before fitting it." CR>)
              (,BWD-SAMPLE-PRINTED <TELL "No need to print it twice. Carry the sample to " THE ,BWD-SERVICE-PROP ,PERIOD>)
              (<NOT ,BWD-REPEAT-HEARD> <TELL "The bed cannot tell one impression from another. Listen through the copper ear trumpet before selecting the repeat." CR>)
              (T <SETG BWD-SAMPLE-PRINTED T>
                 <PUTP ,BWD-SAMPLE ,P?DESC "printed strip">
                 <TELL "You press the repeat into the strip and lift it out again. The marks are identical. The original remains in custody." CR>)>)
       (<AND <EQUAL? ,PRSO ,BWD-REDACTOR-PROP> <VERB? EXAMINE LOOK-INSIDE>> <TELL "The bed holds a strip tight to record a sample. Compare the recording through the ear trumpet before choosing what to print." CR>)
       (<AND <EQUAL? ,PRSO ,BWD-REDACTOR-PROP> <VERB? OPEN USE>> <TELL "The bed holds a strip tight to record a sample. Compare the recording through the ear trumpet before choosing what to print." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-COUNTERFOIL-F ()
 <COND (<VERB? EXAMINE> <TELL "One notch per loop makes the repeat length visible. You could count the intervals without understanding a single word." CR>)
       (<VERB? LISTEN> <TELL "After three clicks the spool pauses, then makes exactly the same three. Nobody waits for a turn to speak." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-SERVICE-F ()
 <COND (<AND <VERB? PUT PUT-ON BW-FIT> <EQUAL? ,PRSI ,BWD-SERVICE-PROP>>
        <COND (<EQUAL? ,PRSO ,BWD-SAMPLE> <BWD-SEND-SAMPLE>)
              (T <TELL "Only a printed strip will pass through the speaker’s slot." CR>)>)
       (<VERB? EXAMINE> <TELL "A printed strip can travel down the slot to the crew. They can hear the repeated answer beside their own live call." CR>)
       (<VERB? USE PUSH MOVE> <BWD-SEND-SAMPLE>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-SEND-SAMPLE ()
 <COND (,BWD-WITNESS-SENT <TELL "The service speaker is quiet. The crew has kept your copy." CR>)
       (<NOT ,BWD-SAMPLE-PRINTED> <TELL "The speaker has nothing to relay. Print a sample of the repeated answer first." CR>)
       (<NOT <IN? ,BWD-SAMPLE ,WINNER>> <TELL "Bring the printed strip to the speaker; a memory of it will not fit in the slot." CR>)
       (T <SETG BWD-WITNESS-SENT T>
          <MOVE ,BWD-SAMPLE ,BWD-SERVICE-PROP>
          <TELL "A repeated chant goes down the speaker. A woman on the deck below interrupts it with one plain sentence: 'I am here, and I haven't answered yet.'" CR>)>>

<ROUTINE BWD-REED-F ()
 <COND (<VERB? EXAMINE> <TELL "A spot of enamel marks the root. The narrow end will touch both walls of the rotor slot." CR>)
       (<AND <VERB? TAKE> ,BWD-RIDGE-SENT <IN? ,BWD-REED ,BWD-ROTOR-PROP>>
        <TELL "Leave the reed in place while people are using the signal." CR>)>>

<ROUTINE BWD-TAG-F ()
 <COND (<VERB? EXAMINE READ> <TELL "This tag shows a red bird with one crooked wing. The bedding tally names the household that drew it." CR>)
       (<AND <VERB? TAKE> ,BWD-MATCHED <IN? ,BWD-TAG ,BWD-SLEEP-PROP>>
        <TELL "The basket is spoken for. Leave its tag where the crew can see it." CR>)>>

<ROUTINE BWD-SAMPLE-DESC ()
 <COND (,BWD-SAMPLE-PRINTED <TELL "A printed strip is lying here." CR>)
       (T <TELL "A blank strip is lying here." CR>)>>

<ROUTINE BWD-SAMPLE-F ()
 <COND (<VERB? EXAMINE READ>
        <COND (,BWD-SAMPLE-PRINTED
               <TELL "The strip preserves three identical impressions. There is no space for a different reply." CR>)
              (T <TELL "The blank strip is not ink paper. Pressure instead of ink will lift a mark on it." CR>)>)
       (<AND <VERB? TAKE> ,BWD-WITNESS-SENT <IN? ,BWD-SAMPLE ,BWD-SERVICE-PROP>>
        <TELL "The crew still needs the copy. Leave it in the speaker." CR>)>>

<ROUTINE BWD-SLUICE-ROOM (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL <GETP ,HERE ,P?LDESC> CR>
        <COND (,BWD-DRAIN-LOW
               <TELL "The float makes a light knock below the blue mark." CR>)
              (T <TELL "The float keeps knocking against its stop." CR>)>)>>

<ROUTINE BWD-CROSSING-ROOM (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL <GETP ,HERE ,P?LDESC> CR>
        <COND (,BWD-DRAIN-LOW
               <TELL "Water has fallen below the treads. You can cross without getting your feet wet." CR>)
              (T <TELL "Water covers the crossing treads. The piston pump can lower it." CR>)>)>>

<ROUTINE BWD-LOOKOUT-ROOM (RARG)
 <COND (<AND <EQUAL? .RARG ,M-LOOK> ,BWD-RIDGE-SENT>
        <TELL "The camp is answering from under cover." CR>)> <RFALSE>>
<ROUTINE BWD-SLEEP-ROOM (RARG)
 <COND (<AND <EQUAL? .RARG ,M-LOOK> ,BWD-MATCHED>
        <TELL "The red bird faces outward on the basket." CR>)> <RFALSE>>
<ROUTINE BWD-QUILT-ROOM (RARG)
 <COND (<AND <EQUAL? .RARG ,M-LOOK> ,BWD-BEDDING-SENT>
        <TELL "The padded table is empty now. The workers have taken the bedding." CR>)> <RFALSE>>
<ROUTINE BWD-RIVER-ROOM (RARG)
 <COND (<AND <EQUAL? .RARG ,M-LOOK> ,BWD-BEDDING-SENT>
        <TELL "There is no more movement on the crossing; the carriers are sheltered." CR>)> <RFALSE>>
<ROUTINE BWD-REGISTER-ROOM (RARG)
 <COND (<AND <EQUAL? .RARG ,M-LOOK> ,BWD-WITNESS-SENT>
        <TELL "Fresh marks after the old impressions are no longer all the same length." CR>)> <RFALSE>>
<ROUTINE BWD-SERVICE-ROOM (RARG)
 <COND (<AND <EQUAL? .RARG ,M-LOOK> ,BWD-WITNESS-SENT>
        <TELL "A live voice checks for a reply and waits long enough to get one." CR>)> <RFALSE>>

<ROUTINE BWD-AFTERMATH ()
 <COND (,BWD-RIDGE-SENT <TELL "The people from the ridge shelters use two knocks to find each other at the door." CR>)>
 <COND (,BWD-BEDDING-SENT <TELL "Ren and her grandfather step across carrying one bundle by its two corners." CR>)>
 <COND (,BWD-WITNESS-SENT <TELL "The Worldship no longer answers for the people. It has left enough silence after each call for someone to say no." CR>)>>

<ROUTINE BWD-CHOICES ()
 <COND (<AND <EQUAL? ,HERE ,RIDGE> ,BW-SHIELD> <CHOICE "bwd.ridge.east" "Visit the shelter passages" "east" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,VILLAGE> <CHOICE "bwd.village.west" "Visit Chalk Court and the bedding crew" "west" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BW-WORLDSHIP> <CHOICE "bwd.gallery.up" "Climb to the records deck" "up" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-HINGE>
        <CHOICE "bwd.hinge.inspect" "Examine the iron hinge" "examine iron hinge" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.hinge.test" "Ease the hinge forward" "push iron hinge" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.hinge.east" "Go east to Nail Hall" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.hinge.down" "Go down to Drain Pit" "down" ,CHOICE-RETURN 66>
        <CHOICE "bwd.hinge.west" "Go west to the ridge" "west" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-NAILS>
        <CHOICE "bwd.nails.inspect" "Examine the flood nails" "examine flood nails" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.nails.test" "Feel the flood marks" "touch flood nails" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.nails.west" "Go west to Hinge Mouth" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.nails.north" "Go north to Sluice Shelf" "north" ,CHOICE-RETURN 66>
        <CHOICE "bwd.nails.east" "Go east to Wire Bench" "east" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-SLUICE>
        <CHOICE "bwd.sluice.inspect" "Examine the sluice gauge" "examine sluice gauge" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.sluice.test" "Check the water level by touch" "touch sluice gauge" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.sluice.south" "Go south to Nail Hall" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.sluice.east" "Go east to Measuring Alcove" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.sluice.west" "Go west to Intake Counter" "west" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-COUNTER>
        <CHOICE "bwd.counter.inspect" "Examine the intake counter" "examine intake counter" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.counter.test" "Feel the dry edge of the counter" "touch intake counter" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.counter.east" "Go east to Sluice Shelf" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.counter.south" "Go south to Drain Pit" "south" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-DRAIN>
        <CHOICE "bwd.drain.inspect" "Examine the piston pump" "examine piston pump" ,CHOICE-INVESTIGATE 84>
        <COND (<NOT ,BWD-DRAIN-LOW> <CHOICE "bwd.drain.test" "Work the drain pump" "push piston pump" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.drain.up" "Go up to Hinge Mouth" "up" ,CHOICE-RETURN 66>
        <CHOICE "bwd.drain.north" "Go north to Intake Counter" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-BENCH>
        <CHOICE "bwd.bench.inspect" "Examine the wire bench" "examine wire bench" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.bench.test" "Feel where the wire ran" "touch wire bench" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.bench.west" "Go west to Nail Hall" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.bench.north" "Go north to Measuring Alcove" "north" ,CHOICE-RETURN 66>
        <CHOICE "bwd.bench.east" "Go east to Reed Cupboard" "east" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-MEASURE>
        <CHOICE "bwd.measure.inspect" "Examine the depth peg" "examine depth peg" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.measure.test" "Feel the wear on the depth peg" "touch depth peg" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.measure.west" "Go west to Sluice Shelf" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.measure.south" "Go south to Wire Bench" "south" ,CHOICE-RETURN 66>
        <COND (,BWD-DRAIN-LOW <CHOICE "bwd.measure.north" "Go north to Rag Grating" "north" ,CHOICE-RETURN 66>)>)
       (<EQUAL? ,HERE ,BWD-CABINET>
        <CHOICE "bwd.cabinet.inspect" "Examine the reed cupboard" "examine reed cupboard" ,CHOICE-INVESTIGATE 84>
        <COND (<NOT <FSET? ,BWD-CABINET-PROP ,OPENBIT>> <CHOICE "bwd.cabinet.test" "Open the spring catch" "open reed cupboard" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.cabinet.west" "Go west to Wire Bench" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.cabinet.north" "Go north to Pressure Telltale" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-TELLTALE>
        <CHOICE "bwd.telltale.inspect" "Examine the pressure strip" "examine pressure strip" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.telltale.test" "Listen for the old warning" "listen to pressure strip" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.telltale.south" "Go south to Reed Cupboard" "south" ,CHOICE-RETURN 66>
        <COND (,BWD-DRAIN-LOW <CHOICE "bwd.telltale.west" "Go west to Rag Grating" "west" ,CHOICE-RETURN 66>)>
        <CHOICE "bwd.telltale.north" "Go north to Wind Rotor" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-RAG>
        <CHOICE "bwd.rag.inspect" "Examine the rag grating" "examine rag grating" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.rag.test" "Try to clear the grating" "pull rag grating" ,CHOICE-INTERACT 95>
        <COND (,BWD-DRAIN-LOW <CHOICE "bwd.rag.south" "Go south to Measuring Alcove" "south" ,CHOICE-RETURN 66>)>
        <COND (,BWD-DRAIN-LOW <CHOICE "bwd.rag.east" "Go east to Pressure Telltale" "east" ,CHOICE-RETURN 66>)>
        <CHOICE "bwd.rag.north" "Go north to Still-Air Recess" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-ROTOR>
        <CHOICE "bwd.rotor.inspect" "Examine the wind rotor" "examine wind rotor" ,CHOICE-INVESTIGATE 84>
        <COND (<IN? ,BWD-REED ,WINNER> <CHOICE "bwd.rotor.test" "Fit the reed in the wind rotor" "fit ceramic reed in wind rotor" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.rotor.south" "Go south to Pressure Telltale" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.rotor.west" "Go west to Still-Air Recess" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.rotor.north" "Go north to Line Lookout" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-WIND>
        <CHOICE "bwd.wind.inspect" "Examine the paper wind sock" "examine paper wind sock" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.wind.test" "Listen from beside the wind sock" "listen to paper wind sock" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.wind.south" "Go south to Rag Grating" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.wind.east" "Go east to Wind Rotor" "east" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-LOOKOUT>
        <CHOICE "bwd.lookout.inspect" "Examine the shelter crank" "examine shelter crank" ,CHOICE-INVESTIGATE 84>
        <COND (<AND <NOT ,BWD-RIDGE-SENT> ,BWD-DRAIN-LOW <IN? ,BWD-REED ,BWD-ROTOR-PROP>> <CHOICE "bwd.lookout.test" "Send the warning down the ridge" "turn shelter crank" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.lookout.south" "Go south to Wind Rotor" "south" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-CHALK>
        <CHOICE "bwd.chalk.inspect" "Examine the chalk slate" "examine chalk slate" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.chalk.test" "Read the chalk slate" "read chalk slate" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.chalk.west" "Go west to Warming Bench" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.chalk.north" "Go north to Bedding Ward" "north" ,CHOICE-RETURN 66>
        <CHOICE "bwd.chalk.east" "Go east to the village" "east" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-WARM>
        <CHOICE "bwd.warm.inspect" "Examine the stone warmer" "examine stone warmer" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.warm.test" "Warm your hands" "touch stone warmer" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.warm.east" "Go east to Chalk Court" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.warm.north" "Go north to Bread Steps" "north" ,CHOICE-RETURN 66>
        <CHOICE "bwd.warm.west" "Go west to The Rookery" "west" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-TALLY>
        <CHOICE "bwd.tally.inspect" "Examine the bedding tally" "examine bedding tally" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.tally.test" "Read the household bedding tally" "read bedding tally" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.tally.south" "Go south to Chalk Court" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.tally.east" "Go east to Blanket Store" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.tally.west" "Go west to Bread Steps" "west" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-SLEEP>
        <CHOICE "bwd.sleep.inspect" "Examine the bedding basket" "examine bedding basket" ,CHOICE-INVESTIGATE 84>
        <COND (<AND <NOT ,BWD-MATCHED> <IN? ,BWD-TAG ,WINNER>> <CHOICE "bwd.sleep.test" "Match the tag to the bedding basket" "fit red bird tag in bedding basket" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.sleep.west" "Go west to Bedding Ward" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.sleep.north" "Go north to Child’s Sill" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-SILL>
        <CHOICE "bwd.sill.inspect" "Examine the measuring ribbon" "examine measuring ribbon" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.sill.test" "Feel the knot on the measuring ribbon" "touch measuring ribbon" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.sill.south" "Go south to Blanket Store" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.sill.sw" "Go down the steps to Play Court" "down" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-BREAD>
        <CHOICE "bwd.bread.inspect" "Examine the bread clamp" "examine bread clamp" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.bread.test" "Try the one-handed bread clamp" "push bread clamp" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.bread.south" "Go south to Warming Bench" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.bread.east" "Go east to Bedding Ward" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.bread.north" "Go north to Queue Shelter" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-ROOK>
        <CHOICE "bwd.rook.inspect" "Examine the nest cord" "examine nest cord" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.rook.test" "Test how the nest cord is held" "pull nest cord" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.rook.east" "Go east to Warming Bench" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.rook.north" "Go north to Rain Apron" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-APRON>
        <CHOICE "bwd.apron.inspect" "Examine the apron chain" "examine apron chain" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.apron.test" "Listen beyond the rain" "listen to apron chain" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.apron.south" "Go south to The Rookery" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.apron.east" "Go east to Queue Shelter" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.apron.north" "Go north to River Window" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-QUEUE>
        <CHOICE "bwd.queue.inspect" "Examine the queue rail" "examine queue rail" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.queue.test" "Feel the child-sized grip" "touch queue rail" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.queue.south" "Go south to Bread Steps" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.queue.west" "Go west to Rain Apron" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.queue.east" "Go east to Mending Chapel" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.queue.north" "Go north to Play Court" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-CHAPEL>
        <CHOICE "bwd.chapel.inspect" "Examine the mending needle" "examine mending needle" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.chapel.test" "Touch the handle of the mending needle" "touch mending needle" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.chapel.west" "Go west to Queue Shelter" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.chapel.north" "Go north to Quilt Table" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-QUILT>
        <CHOICE "bwd.quilt.inspect" "Examine the quilt frame" "examine quilt frame" ,CHOICE-INVESTIGATE 84>
        <COND (<AND ,BWD-MATCHED <NOT ,BWD-WRAPPED>> <CHOICE "bwd.quilt.test" "Fold the blankets together" "pull quilt frame" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.quilt.south" "Go south to Mending Chapel" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.quilt.west" "Go west to Play Court" "west" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-PLAY>
        <CHOICE "bwd.play.inspect" "Examine the hopscotch line" "examine hopscotch line" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.play.test" "Touch the chalk at the added square" "touch hopscotch line" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.play.ne" "Climb the steps to the child’s sill" "up" ,CHOICE-RETURN 66>
        <CHOICE "bwd.play.south" "Go south to Queue Shelter" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.play.east" "Go east to Quilt Table" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.play.west" "Go west to River Window" "west" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-RIVER>
        <CHOICE "bwd.river.inspect" "Examine the crew hook" "examine crew hook" ,CHOICE-INVESTIGATE 84>
        <COND (<AND ,BWD-WRAPPED <NOT ,BWD-BEDDING-SENT>> <CHOICE "bwd.river.test" "Call the carriers to shelter" "pull crew hook" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.river.south" "Go south to Rain Apron" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.river.east" "Go east to Play Court" "east" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-WAKE>
        <CHOICE "bwd.wake.inspect" "Examine the wake handrail" "examine wake handrail" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.wake.test" "Steady yourself against the handrail" "touch wake handrail" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.wake.north" "Go north to Lens Stair" "north" ,CHOICE-RETURN 66>
        <CHOICE "bwd.wake.east" "Go east to Supply Cradle" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.wake.down" "Go down to the sound gallery" "down" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-LENS>
        <CHOICE "bwd.lens.inspect" "Examine the glass eye" "examine glass eye" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.lens.test" "Listen to the little clock" "listen to glass eye" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.lens.south" "Go south to Wake Walk" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.lens.north" "Go north to Inkless Hall" "north" ,CHOICE-RETURN 66>
        <CHOICE "bwd.lens.east" "Go east to Print Queue" "east" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-CHEST>
        <CHOICE "bwd.chest.inspect" "Examine the paper sleeve" "examine paper sleeve" ,CHOICE-INVESTIGATE 84>
        <COND (<NOT <FSET? ,BWD-CHEST-PROP ,OPENBIT>> <CHOICE "bwd.chest.test" "Open the sleeve at its seam" "open paper sleeve" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.chest.west" "Go west to Wake Walk" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.chest.north" "Go north to Print Queue" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-HALL>
        <CHOICE "bwd.hall.inspect" "Examine the pressure ruler" "examine pressure ruler" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.hall.test" "Feel the impressions on the ruler" "touch pressure ruler" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.hall.south" "Go south to Lens Stair" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.hall.east" "Go east to Listening Booth" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.hall.north" "Go north to Custody Drawer" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-PRINT>
        <CHOICE "bwd.print.inspect" "Examine the printing rack" "examine printing rack" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.print.test" "See what an empty clip does" "push printing rack" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.print.west" "Go west to Lens Stair" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.print.south" "Go south to Supply Cradle" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.print.north" "Go north to Listening Booth" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-WHISPER>
        <CHOICE "bwd.whisper.inspect" "Examine the copper ear trumpet" "examine copper ear trumpet" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.whisper.test" "Listen through the bent horn" "listen to copper ear trumpet" ,CHOICE-PROGRESS 95>
        <CHOICE "bwd.whisper.west" "Go west to Inkless Hall" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.whisper.south" "Go south to Print Queue" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.whisper.north" "Go north to Voice Register" "north" ,CHOICE-RETURN 66>
        <CHOICE "bwd.whisper.east" "Go east to Cloak Pocket" "east" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-CLOAK>
        <CHOICE "bwd.cloak.inspect" "Examine the conductor sleeve" "examine conductor sleeve" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.cloak.test" "Feel the repaired cuff" "touch conductor sleeve" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.cloak.west" "Go west to Listening Booth" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.cloak.north" "Go north to Printing Bed" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-CUSTODY>
        <CHOICE "bwd.custody.inspect" "Examine the custody plate" "examine custody plate" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.custody.test" "Read the original’s custody rules" "read custody plate" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.custody.south" "Go south to Inkless Hall" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.custody.east" "Go east to Voice Register" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.custody.north" "Go north to Counterfoil Cage" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-REGISTER>
        <CHOICE "bwd.register.inspect" "Examine the voice register" "examine voice register" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.register.test" "Read the marks in the voice register" "read voice register" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.register.south" "Go south to Listening Booth" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.register.west" "Go west to Custody Drawer" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.register.east" "Go east to Printing Bed" "east" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-REDACTOR>
        <CHOICE "bwd.redactor.inspect" "Examine the printing bed" "examine printing bed" ,CHOICE-INVESTIGATE 84>
        <COND (<AND ,BWD-REPEAT-HEARD <NOT ,BWD-SAMPLE-PRINTED> <IN? ,BWD-SAMPLE ,WINNER>> <CHOICE "bwd.redactor.test" "Print a sample of the identical marks" "fit blank strip in printing bed" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.redactor.south" "Go south to Cloak Pocket" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.redactor.west" "Go west to Voice Register" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.redactor.north" "Go north to Service Hatch" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-COUNTERFOIL>
        <CHOICE "bwd.counterfoil.inspect" "Examine the counterfoil spool" "examine counterfoil spool" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.counterfoil.test" "Listen for the repeated interval" "listen to counterfoil spool" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.counterfoil.south" "Go south to Custody Drawer" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.counterfoil.east" "Go east to Service Hatch" "east" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-SERVICE>
        <CHOICE "bwd.service.inspect" "Examine the service speaker" "examine service speaker" ,CHOICE-INVESTIGATE 84>
        <COND (<AND ,BWD-SAMPLE-PRINTED <NOT ,BWD-WITNESS-SENT> <IN? ,BWD-SAMPLE ,WINNER>> <CHOICE "bwd.service.test" "Send the proof to the crew below" "use service speaker" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.service.south" "Go south to Printing Bed" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.service.west" "Go west to Counterfoil Cage" "west" ,CHOICE-RETURN 66>)
       (T <RFALSE>)>
<COND (<OR <IN? ,BWD-REED ,HERE>
            <AND <EQUAL? ,HERE ,BWD-CABINET> <FSET? ,BWD-CABINET-PROP ,OPENBIT> <IN? ,BWD-REED ,BWD-CABINET-PROP>>>
        <CHOICE "bwd.reed.take" "Pick up the ceramic reed" "take ceramic reed" ,CHOICE-PROGRESS 100>)>
 <COND (<OR <IN? ,BWD-TAG ,HERE> <AND <EQUAL? ,HERE ,BWD-ROOK> <IN? ,BWD-TAG ,BWD-ROOK-PROP>>>
        <CHOICE "bwd.tag.take" "Unclip the red bird tag" "take red bird tag" ,CHOICE-PROGRESS 100>)>
 <COND (<OR <IN? ,BWD-SAMPLE ,HERE>
            <AND <EQUAL? ,HERE ,BWD-CHEST> <FSET? ,BWD-CHEST-PROP ,OPENBIT> <IN? ,BWD-SAMPLE ,BWD-CHEST-PROP>>>
        <COND (,BWD-SAMPLE-PRINTED
               <CHOICE "bwd.sample.retake" "Pick up the printed strip" "take printed strip" ,CHOICE-PROGRESS 100>)
              (T <CHOICE "bwd.sample.take" "Pick up the blank strip" "take blank strip" ,CHOICE-PROGRESS 100>)>)>>
