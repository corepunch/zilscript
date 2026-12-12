;"Character setup."

;"The Water That Answers character identity and setup.
   No stats, no dice — pure puzzle-solving."

<CONSTANT CHARACTER-SIZE 32>
<GLOBAL HERO <ITABLE 32 0>>
<GLOBAL HERO-NAME <ITABLE 33 (BYTE) 0>>

<ROUTINE BECOME (TBL KIND)
 <PUT .TBL 0 .KIND>
 .TBL>

<ROUTINE BECAME? (TBL) <NOT <0? <GET .TBL 0>>>>

;"The hero's name: a line the reader types, kept in HERO-NAME. READ stores
  the reply lowercase, so the name is capitalised word by word. A line with
  characters outside printable ASCII is refused rather than stored half; a
  blank line keeps the current name."
<ROUTINE NAME-STATUS ("AUX" (I 1) C (STATUS 1))
 <REPEAT ()
  <SET C <GETB ,P-INBUF .I>>
  <COND (<OR <0? .C> <G? .I 119>> <RETURN>)
        (<OR <L? .C 32> <G? .C 126>> <SET STATUS 0> <RETURN>)
        (<N==? .C 32> <SET STATUS 2>)>
  <SET I <+ .I 1>>>
 .STATUS>

;"Spaces are collapsed, and a name longer than the table is cut at the last
  whole word that fits."
<ROUTINE COPY-NAME ("AUX" (I 1) (J 0) C (CAP T) (SPACE 0))
 <REPEAT ()
  <SET C <GETB ,P-INBUF .I>>
  <COND (<OR <0? .C> <G? .I 119>> <RETURN>)
        (<G? .J 31>
         <COND (<AND <N==? .C 32> <G? .SPACE 0>> <SET J .SPACE>)>
         <RETURN>)>
  <COND (<AND <==? .C 32> <OR <0? .J> <==? <GETB ,HERO-NAME <- .J 1>> 32>>>)
        (T
         <COND (<==? .C 32> <SET SPACE .J>)>
         <COND (<AND .CAP <NOT <L? .C 97>> <NOT <G? .C 122>>> <SET C <- .C 32>>)>
         <SET CAP <EQUAL? .C 32 45>>
         <PUTB ,HERO-NAME .J .C>
         <SET J <+ .J 1>>)>
  <SET I <+ .I 1>>>
 <COND (<AND <G? .J 0> <==? <GETB ,HERO-NAME <- .J 1>> 32>> <SET J <- .J 1>>)>
 <PUTB ,HERO-NAME .J 0>>

<ROUTINE NAMED? () <OR ,RPG-PRESET-NAME <NOT <0? <GETB ,HERO-NAME 0>>>>>

<ROUTINE PRINT-NAME ("AUX" (I 0) C)
 <COND (,RPG-PRESET-NAME <PRINT ,RPG-PRESET-NAME> <RTRUE>)>
 <REPEAT () <SET C <GETB ,HERO-NAME .I>> <COND (<0? .C> <RETURN>)>
  <PRINTC .C> <SET I <+ .I 1>>>>

;"Asks for a name (the book's prompt), stores it, and returns 0 when the
  line was refused, 1 when it was blank and 2 when the name was stored."
<ROUTINE ASK-NAME ("AUX" STATUS)
 <NAME-PROMPT>
 <READ ,P-INBUF ,P-LEXV>
 <SET STATUS <NAME-STATUS>>
 <COND (<==? .STATUS 2> <COPY-NAME> <SETG RPG-PRESET-NAME <>>)>
 .STATUS>

;"Objects handle story actions first; these are fallback replies."
<ROUTINE V-RPG-CHOOSE () <SAY-NO-PROFILE>>
<ROUTINE V-RPG-NAME () <SAY-NO-NAME>>
<ROUTINE V-RPG-STATUS ()
 <COND (<BECAME? ,HERO>
        <COND (<NAMED?> <PRINT-NAME> <TELL ", ">)>
        <RPG-PRESET-TITLE ,RPG-PRESET-INDEX> <TELL "." CR>)
       (T <TELL "Open a case file first." CR>)>>

<ROUTINE V-RPG-DIAGNOSE ()
 <COND (<NOT ,CLOCK-PAUSED> <SETG CLOCK-WAIT T>)>
 <V-RPG-STATUS>>

<SYNTAX STATUS = V-RPG-CHARACTER>
<SYNONYM STATUS STAT STATS>

<ROUTINE V-RPG-CHARACTER ()
 <COND (<NOT ,CLOCK-PAUSED> <SETG CLOCK-WAIT T>)>
 <COND (<NOT <BECAME? ,HERO>> <TELL "Open a case file first." CR>)
       (T <COND (<NAMED?> <PRINT-NAME> <CRLF>)>
          <COND (<G? ,RPG-PRESET-INDEX 0>
                 <STATUS-PROFILE> <RPG-PRESET-TITLE ,RPG-PRESET-INDEX> <CRLF>)>)>>

;"The story calls this once, after it has accepted the player's character.
  Selection, previews and naming are setup, so play starts at turn zero."
<GLOBAL RPG-STARTED <>>

<ROUTINE RPG-PREPARE () <SETG CLOCK-PAUSED T>>

<ROUTINE RPG-BEGIN (OPENING)
 <COND (,RPG-STARTED <RFALSE>)>
 <SETG RPG-STARTED T>
 <SETG CLOCK-PAUSED <>>
 <SETG CLOCK-WAIT T>
 <APPLY .OPENING>
 <RTRUE>>

;"Optional pre-game contract."
<GLOBAL RPG-PRESETS 0>
<GLOBAL RPG-PRESET-INDEX 0>
<GLOBAL RPG-PRESET-NAME <>>

<ROUTINE RPG-PRESET-COUNT ()
 <COND (<0? ,RPG-PRESETS> 0) (T <GET ,RPG-PRESETS 0>)>>

<ROUTINE RPG-PRESET-AT (INDEX)
 <COND (<OR <L? .INDEX 1> <G? .INDEX <RPG-PRESET-COUNT>>> <RFALSE>)
       (T <GET ,RPG-PRESETS .INDEX>)>>

<ROUTINE RPG-EXPORT-PRESETS ("AUX" (I 1) ENTRY ID TITLE DESC)
 <REPEAT ()
  <SET ENTRY <RPG-PRESET-AT .I>>
  <COND (<NOT .ENTRY> <RETURN>)>
  <TELL <GET .ENTRY 0>> <SET ID <TAKE-OUTPUT>>
  <RPG-PRESET-TITLE .I> <SET TITLE <TAKE-OUTPUT>>
  <RPG-PRESET-SUMMARY .I> <SET DESC <TAKE-OUTPUT>>
  <SETUP-PRESET .ID .TITLE .DESC>
  <SET I <+ .I 1>>>>

<ROUTINE RPG-SELECT-PRESET (INDEX "OPTIONAL" NAME "AUX" ENTRY)
 <SET ENTRY <RPG-PRESET-AT .INDEX>>
 <COND (<OR <NOT .ENTRY> ,RPG-STARTED <BECAME? ,HERO>> <RFALSE>)>
 <BECOME ,HERO <GET .ENTRY 1>>
 <SETG RPG-PRESET-INDEX .INDEX>
 <SETG RPG-PRESET-NAME .NAME>
 <RTRUE>>

;"Story parser vocabulary. Objects can handle each action before these defaults."

<ROUTINE NAME-PROMPT () <TELL "Type your investigator name (up to 32 plain letters, digits or punctuation)." CR>>

<SYNTAX CHOOSE OBJECT = V-RPG-CHOOSE>
<SYNONYM CHOOSE SELECT>

<SYNTAX NAME OBJECT = V-RPG-NAME>
<SYNTAX DIAGNOSE = V-RPG-DIAGNOSE>
<SYNONYM DIAGNOSE CHECKUP>
<SYNTAX HINT = V-HINTS>
<SYNONYM HINT HINTS HELP>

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
 <COND (<NOT ,HAVE-MARKER>
        <SHOW-HINT 1
         "The tape reels are turning. Someone left a recording."
         "The pump room west of the landing holds the tape machine."
         "Listen to the tape to hear the work order."
         "LISTEN TO TAPE">)
       (T
        <SHOW-HINT 2
         "You have the work order written down. Someone is waiting for it."
         "Noor rigged the telephone on the landing east of the pump room."
         "Use the telephone to report the work order to Noor."
         "USE TELEPHONE">)>>

<ROUTINE STATUS-PROFILE () <TELL "Profile: ">>

<ROUTINE SAY-NO-PROFILE () <TELL "That is not a profile." CR>>
<ROUTINE SAY-NO-NAME () <TELL "That has no name to give." CR>>

;"Evidence state for the tape investigation."
<CONSTANT INV-SOLVED 2>

;"District actions."

<SYNTAX TURN OBJECT (FIND TURNBIT) (HELD CARRIED ON-GROUND IN-ROOM) = V-TURN-BARE>

<ROUTINE V-TURN-BARE () <TELL "It does not turn." CR>>

<GLOBAL SCORE-MAX 50>
<GLOBAL RANKINGS
    <LTABLE "Caller"
         "Line Listener"
         "Exchange Operator"
         "Signal Tracer"
         "Circuit Master">>

<GLOBAL WT-CHART-READ <>>
<GLOBAL WT-DIVERTED <>>
<GLOBAL WT-HUMAN-BEAT <>>
<GLOBAL WT-INSTRUCTIONS <>>
<GLOBAL WT-ISOLATED <>>
<GLOBAL WT-MAP-COPY <>>
<GLOBAL WT-PROVEN <>>
<GLOBAL WT-RELEASED <>>
<GLOBAL WT-SAFETY-READ <>>
<GLOBAL WT-SIGNED <>>
<GLOBAL WT-WITNESS-HEARD <>>

<ROUTINE WT-FIXTURE-F ()
 <COND (<VERB? TAKE MOVE> <TELL "The bolts go into the concrete." CR>)
       (<VERB? EXAMINE SEARCH>
        <COND (<==? ,PRSO ,WT-DIVIDER> <TELL "Two bright scratches bracket a slot marked C/4. The rails are dull everywhere else." CR>)
              (T <TELL "A thread of white cotton catches on a splinter. Someone tore a seam here in a hurry." CR>)>)>>

<ROUTINE WT-SWITCH-BAY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The tracing shows where circuit C leaves the human exchange. The handoff is marked on the meter downstairs." CR> <RTRUE>)
       (<VERB? READ>
        <COND (T <COND (<NOT ,WT-CHART-READ> <SCORE-UPD 2>)> <SETG WT-CHART-READ T> <TELL "There are two strokes for voices and one for mains. The third stroke runs to the meter bank, not the gate." CR>)> <RTRUE>)>>

<ROUTINE WT-METER-BANK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The white needle has settled in an inked crescent, not against its stop." CR> <RTRUE>)
       (<VERB? KNOCK>
        <COND (<NOT ,WT-HUMAN-BEAT> <SETG WT-HUMAN-BEAT T> <SCORE-UPD 3>)>
        <TELL "The first two clicks lift a red tab marked PUBLIC. It has a twin on the bypass fuse to the east." CR>
        <TELL "The needle kicks with the third click of the tape. A sound could cross the bridge even if the gate motor could not." CR> <RTRUE>)>>

<ROUTINE WT-FUSE-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE SEARCH MOVE USE TAKE>
        <COND (,WT-ISOLATED <TELL "The red tab is out. The wire is quite still." CR>)
              (<VERB? EXAMINE SEARCH>
               <TELL "The copper jumper bypasses the fuse. A red tab can be pulled to break the public line. Two strokes on it match the wiring chart." CR>)
              (<NOT ,WT-CHART-READ> <TELL "Two strokes or three? The chart north of the meter should tell you." CR>)
              (<NOT ,WT-HUMAN-BEAT> <TELL "You need to see which tab answers the first two clicks. Try tapping the meter to the west." CR>)
              (T <SETG WT-ISOLATED T> <SETG LOUD <>> <SCORE-UPD 4>
                 <TELL "You pull the red tab. Two clicks die. The third goes on, somewhere beyond the frame to the east." CR>)>
        <RTRUE>)>>

<ROUTINE WT-COUNTER-RELAY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The shunt is stamped C/4, then again with a second set of initials. It could fit the black test socket in the island sampler." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,WT-COUNTER-RELAY-PROP ,WINNER>>>
        <TELL "One face of the shunt is warm, though neither rail touches it." CR> <RFALSE>)>>

<ROUTINE WT-SURVEY-LANDING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The map has one depression where the relief should show an island." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "A boundary pin has been driven over the omitted island. Under your thumb it is rough, not worn smooth like the others." CR> <RTRUE>)>>

<ROUTINE WT-MAP-CABINET-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The cabinet contains the blank registration board that should hold a whole second survey." CR> <RTRUE>)
       (<VERB? OPEN>
        <COND (T <COND (<NOT ,WT-MAP-COPY> <SCORE-UPD 2>)> <SETG WT-MAP-COPY T> <TELL "One scraped-out tracing still shows a crawlway between the original gate and the rescue slip. It is not drawn on the public plan." CR>)> <RTRUE>)>>

<ROUTINE WT-WASHDOWN-RACK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A white cloth patch carries the printed name of Elin Reed. Risa at the quay keeps the roll of names." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,WT-WASHDOWN-RACK-PROP ,WINNER>>>
        <TELL "The stitch holes are dry; it was cut off a wet coat and brought here." CR> <RFALSE>)>>

<ROUTINE WT-SAMPLERS-NOOK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The sampler tang has the same C/4 prefix as the numbered shunt. An insulated inspection point leads into the gate return." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN USE>
        <COND (,WT-PROVEN <TELL "You already proved the return source locally." CR>) (<NOT <IN? ,WT-COUNTER-RELAY-PROP ,WINNER>> <TELL "The sampler socket takes a numbered shunt. Without one, the reading would float." CR>) (<NOT ,WT-ISOLATED> <TELL "Both lines move the needle. Pull the bypass fuse on the public side first." CR>)
              (T <SETG WT-PROVEN T> <SCORE-UPD 5> <TELL "The insulated needle moves over its witness line. The call is in the island return even with the telephone exchange disconnected." CR>)> <RTRUE>)>>

<ROUTINE WT-RELAY-STAIR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The coil core has been stripped thin enough to pick up signal without a physical line." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "The third click sounds through your thumb. The investigator on the tape was riding the switching circuit." CR> <RTRUE>)>>

<ROUTINE WT-HAND-LATCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The gate latch is a manual safety release, not a lock. The lead plate below the return vane gives the safe sequence." CR> <RTRUE>)
       (<VERB? MOVE>
        <COND (,WT-RELEASED <TELL "The gate latch is at rest; the duplicate feed remains isolated." CR>) (<NOT ,WT-SAFETY-READ> <TELL "A lead stamp says: See plate below return vane." CR>)
              (<NOT ,WT-PROVEN> <TELL "The handle jumps. No release without a reading at the island sampler." CR>)
              (<NOT ,WT-ISOLATED> <TELL "The latch resists. The return line is still live." CR>) (T <SETG WT-RELEASED T> <SCORE-UPD 5> <TELL "You move the latch against residual pressure. The west guide frees; the duplicate feed is now isolated mechanically as well as electrically." CR>)> <RTRUE>)>>

<ROUTINE WT-SIGNAL-SHELTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Under the board are scratches made from the side that faces the river." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "One date matches the tape. A line of big crosses follows it, then the small initials E.R." CR> <RTRUE>)>>

<ROUTINE WT-FOG-LOOKOUT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The sill gives a clear sightline to the lost rescue slip." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "Out of the small window the old ferry lamp and the false front of the station line up. You can see exactly why the road lookout did not see the boat." CR> <RTRUE>)>>

<ROUTINE WT-DISPATCH-ALCOVE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The horn has two routes to the outside world. The cord is not the one running back to Noor." CR> <RTRUE>)
       (<VERB? LISTEN>
        <COND (T <COND (<NOT ,WT-WITNESS-HEARD> <SCORE-UPD 3>)> <SETG WT-WITNESS-HEARD T> <TELL "A distant woman says not to give your position. This time she says it after a pause and waits for you to answer." CR>)> <RTRUE>)>>

<ROUTINE WT-RETURN-VANE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The vane changes the direction in which the return line radiates. Without the emergency procedure, the transmitter could point anywhere." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <COND (,WT-DIVERTED <TELL "The transmission stays aimed at the signal shelter." CR>) (<NOT ,WT-INSTRUCTIONS> <TELL "The rod will not turn without the emergency procedure." CR>)
              (<NOT <AND ,WT-ISOLATED ,WT-PROVEN ,WT-RELEASED>>
               <TELL "The plate calls for three checks first: isolate the exchange, prove the island return, and open the hand latch." CR>)
              (T <SETG WT-DIVERTED T> <SCORE-UPD 5> <TELL "The rod points to the old signal shelter. The gate line can now be reported without saying where you are." CR>)> <RTRUE>)>>

<ROUTINE WT-BYPASS-STAIR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The plate was etched by somebody who expected the station crew to read it on the way back up." CR> <RTRUE>)
       (<VERB? READ>
        <COND (T <COND (<NOT ,WT-INSTRUCTIONS> <SCORE-UPD 3>)> <SETG WT-INSTRUCTIONS T> <SETG WT-SAFETY-READ T> <TELL "It lists three physical operations: isolate the public line, prove the island return, release the gate latch. With all three, Noor can preserve the warning without forwarding the voice." CR>)> <RTRUE>)>>

<ROUTINE WT-DISTRICT-CHOICES ()
 <COND (<==? ,HERE ,WT-QUAY-TURN>
   <CHOICE "wt-quay-turn.north" "North: Tally Porch" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-quay-turn.west" "West: Dispatch Alcove" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
        <CHOICE "wt-quay.ask" "Speak to Risa about the missing worker" "examine Risa" ,CHOICE-INVESTIGATE 85>)
       (<==? ,HERE ,WT-TALLY-PORCH>
   <CHOICE "wt-tally-porch.south" "South: Quay Turn" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-tally-porch.west" "West: Return Vane" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
        <CHOICE "wt-tally.rope" "Inspect the dry rope" "examine rope" ,CHOICE-INVESTIGATE 75>)>
 <COND
  (<EQUAL? ,HERE ,WT-SWITCH-BAY>
   <CHOICE "wt-switch-bay.observe" "Examine the wiring chart" "examine wiring chart" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-switch-bay.act" "Read the wiring chart" "read wiring chart" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-switch-bay.south" "Go south to Meter Bank" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-switch-bay.north" "Go north to Pumping station" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-METER-BANK>
   <CHOICE "wt-meter-bank.observe" "Examine the spare meter" "examine spare meter" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-meter-bank.act" "Tap the spare meter" "knock on spare meter" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-meter-bank.east" "Go east to Fuse Room" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-meter-bank.north" "Go north to Switch Bay" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-FUSE-ROOM>
   <CHOICE "wt-fuse-room.east" "East: Counter Relay" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-fuse-room.observe" "Examine the bypass fuse" "examine bypass fuse" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-fuse-room.act" "Inspect the fittings of the bypass fuse" "search bypass fuse" ,CHOICE-PROGRESS 85>
   <COND (<NOT ,WT-ISOLATED>
          <CHOICE "wt-fuse-room.pull" "Pull the public line fuse" "pull fuse" ,CHOICE-PROGRESS 88>)>
   <CHOICE "wt-fuse-room.west" "Go west to Meter Bank" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-COUNTER-RELAY>
   <CHOICE "wt-counter-relay.west" "West: Fuse Room" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <COND (<IN? ,WT-COUNTER-RELAY-PROP ,HERE>
   <CHOICE "wt-counter-relay.observe" "Examine the numbered shunt" "examine numbered shunt" ,CHOICE-INVESTIGATE 72>
          )>
   <COND (<IN? ,WT-COUNTER-RELAY-PROP ,HERE>
   <CHOICE "wt-counter-relay.act" "Take the numbered shunt" "take numbered shunt" ,CHOICE-PROGRESS 85>
          )> <RTRUE>)
  (<EQUAL? ,HERE ,WT-SURVEY-LANDING>
   <CHOICE "wt-survey-landing.east" "East: Map Cabinet" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-survey-landing.observe" "Examine the raised plan" "examine raised plan" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-survey-landing.act" "Feel the raised plan" "touch raised plan" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-survey-landing.up" "Go up to Landing" "up" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-MAP-CABINET>
   <CHOICE "wt-map-cabinet.east" "East: Washdown Rack" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-map-cabinet.west" "West: Survey Landing" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-map-cabinet.observe" "Examine the steel cabinet" "examine steel cabinet" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-map-cabinet.act" "Open the steel cabinet" "open steel cabinet" ,CHOICE-PROGRESS 85> <RTRUE>)
  (<EQUAL? ,HERE ,WT-WASHDOWN-RACK>
   <CHOICE "wt-washdown-rack.east" "East: Samplers' Nook" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-washdown-rack.west" "West: Map Cabinet" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <COND (<IN? ,WT-WASHDOWN-RACK-PROP ,HERE>
   <CHOICE "wt-washdown-rack.observe" "Examine the name patch" "examine name patch" ,CHOICE-INVESTIGATE 72>
          )>
   <COND (<IN? ,WT-WASHDOWN-RACK-PROP ,HERE>
   <CHOICE "wt-washdown-rack.act" "Take the name patch" "take name patch" ,CHOICE-PROGRESS 85>
          )> <RTRUE>)
  (<EQUAL? ,HERE ,WT-SAMPLERS-NOOK>
   <CHOICE "wt-samplers-nook.west" "West: Washdown Rack" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-samplers-nook.observe" "Examine the sampler knob" "examine sampler knob" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-samplers-nook.act" "Turn the sampler knob" "turn sampler knob" ,CHOICE-PROGRESS 85> <RTRUE>)
  (<EQUAL? ,HERE ,WT-RELAY-STAIR>
   <CHOICE "wt-relay-stair.south" "South: Hand Latch" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-relay-stair.north" "North: Signal Shelter" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-relay-stair.observe" "Examine the induction coil" "examine induction coil" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-relay-stair.act" "Feel the induction coil" "touch induction coil" ,CHOICE-PROGRESS 85> <RTRUE>)
  (<EQUAL? ,HERE ,WT-HAND-LATCH>
   <CHOICE "wt-hand-latch.north" "North: Relay Stair" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-hand-latch.observe" "Examine the gate latch" "examine gate latch" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-hand-latch.act" "Pull the gate latch" "pull gate latch" ,CHOICE-PROGRESS 85> <RTRUE>)
  (<EQUAL? ,HERE ,WT-SIGNAL-SHELTER>
   <CHOICE "wt-signal-shelter.west" "West: Fog Lookout" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-signal-shelter.south" "South: Relay Stair" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-signal-shelter.observe" "Examine the splintered bench" "examine splintered bench" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-signal-shelter.act" "Search the splintered bench" "search splintered bench" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-signal-shelter.down" "Go down to Landing" "down" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-FOG-LOOKOUT>
   <CHOICE "wt-fog-lookout.east" "East: Signal Shelter" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-fog-lookout.observe" "Examine the lookout shutter" "examine lookout shutter" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-fog-lookout.act" "Open the lookout shutter" "open lookout shutter" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-fog-lookout.south" "Go south to Dispatch Alcove" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-DISPATCH-ALCOVE>
   <CHOICE "wt-dispatch-alcove.observe" "Examine the emergency horn" "examine emergency horn" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-dispatch-alcove.act" "Listen to the emergency horn" "listen to emergency horn" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-dispatch-alcove.north" "Go north to Fog Lookout" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-dispatch-alcove.east" "Go east to Quay Turn" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-RETURN-VANE>
   <CHOICE "wt-return-vane.south" "South: Bypass Stair" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-return-vane.east" "East: Tally Porch" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-return-vane.observe" "Examine the return vane" "examine return vane" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-return-vane.act" "Turn the return vane" "turn return vane" ,CHOICE-PROGRESS 85> <RTRUE>)
  (<EQUAL? ,HERE ,WT-BYPASS-STAIR>
   <CHOICE "wt-bypass-stair.north" "North: Return Vane" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-bypass-stair.observe" "Examine the lead plate" "examine lead plate" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-bypass-stair.act" "Read the lead plate" "read lead plate" ,CHOICE-PROGRESS 85> <RTRUE>)>>

<GLOBAL DOCTOR-SKILLS <LTABLE 0>>
<GLOBAL REPORTER-SKILLS <LTABLE 0>>
<GLOBAL MECHANIC-SKILLS <LTABLE 0>>
<SETG RPG-PRESETS <LTABLE <TABLE "doctor" DOCTOR-SKILLS>
                         <TABLE "reporter" REPORTER-SKILLS>
                         <TABLE "mechanic" MECHANIC-SKILLS>>>

<GLOBAL HAVE-MARKER <>>
<GLOBAL HEARD-TRACK <>>
<GLOBAL REPORT-DETAIL 0>
<GLOBAL LOUD <>>
<GLOBAL RESPONSE-LOGGED <>>
<GLOBAL CALLED-PARTNER <>>
<GLOBAL EVIDENCE-CHECK <TABLE 0>>

<SYNTAX USE OBJECT = V-USE>
<SYNTAX STUDY OBJECT = V-SEARCH>
<SYNTAX PRY OBJECT = V-OPEN>
<SYNTAX CALL OBJECT = V-CALL-PARTNER>
<SYNTAX CALL NOOR = V-CALL-NOOR>

<ROUTINE V-CALL-PARTNER () <TELL "You need the station telephone to call Noor." CR>>

<ROUTINE V-CALL-NOOR ()
 <COND (<==? ,HERE ,PUMP-LANDING> <PERFORM ,V?CALL-PARTNER ,TELEPHONE>)
       (T <V-CALL-PARTNER>)>>

<ROUTINE RPG-PRESET-TITLE (INDEX)
 <COND (<==? .INDEX 1> <TELL "Doctor">)
       (<==? .INDEX 2> <TELL "Reporter">)
       (T <TELL "Mechanic">)>>

<ROUTINE RPG-PRESET-SUMMARY (INDEX)
 <COND (<==? .INDEX 1> <TELL "Hear what a failing breath reveals. Highest composure.">)
       (<==? .INDEX 2> <TELL "Catch a voice contradicting its own story. Skilled at interviews.">)
       (T <TELL "Hear the difference between a working pump and a recording. Skilled at repair.">)>>

<ROUTINE GO ()
 <V-VERSION> <CRLF>
 <SETG HERE ,PROFILE-DESK> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <RPG-PREPARE>
 <COND (<0? ,RPG-PRESET-INDEX> <V-LOOK>)
       (T <RPG-BEGIN ,OPEN-CASE> <SETG CLOCK-WAIT <>>)>
 <MAIN-LOOP> <AGAIN>>

<ROUTINE PROFILE-DESK-F (RARG)
 <COND (<==? .RARG ,M-LOOK>
        <TELL "To open the case, type CHOOSE DOCTOR, CHOOSE REPORTER, or CHOOSE MECHANIC." CR>)>>

<ROUTINE CHOOSE-F ("AUX" INDEX)
 <SET INDEX <COND (<==? ,PRSO ,CARD-DOCTOR> 1)
                  (<==? ,PRSO ,CARD-REPORTER> 2) (T 3)>>
 <COND (<VERB? EXAMINE READ> <RPG-PRESET-SUMMARY .INDEX> <CRLF>)
       (<VERB? RPG-CHOOSE>
        <COND (<RPG-SELECT-PRESET .INDEX> <RPG-BEGIN ,OPEN-CASE>)>)
       (<VERB? TAKE TOUCH> <TELL "The file can stay here. Choose the profile to take the case." CR>)>>

<ROUTINE OPEN-CASE ()
 <SETG HERE ,PUMP-ROOM> <MOVE ,WINNER ,HERE>
 <TELL "At 02:13 Noor forwarded a call asking you to open Gate Four. It was bricked up nineteen years ago." CR CR>
 <TELL D ,HERE CR> <V-LOOK>>

<ROUTINE PUMP-ROOM-F (RARG)
 <COND (<==? .RARG ,M-LOOK>
        <TELL "Silt marks the wall behind a running tape machine. A relay cover sits beside it. The passage east reaches the telephone, and a fresh cable runs south to the switch bay." CR>
        <COND (<AND ,HEARD-TRACK <NOT ,RESPONSE-LOGGED>>
               <TELL "The second track is still playing." CR>)> <RTRUE>)>>

<ROUTINE LANDING-F (RARG)
 <COND (<==? .RARG ,M-LOOK>
        <TELL "A telephone hangs on the cold wall. The tape reels turn through the doorway west. A survey stair goes down and a ladder climbs to the signal shelter." CR>
        <COND (,LOUD <TELL "From below the stairs comes a slow scrape, as if someone is locating each step with a pole." CR>)> <RTRUE>)>>

<ROUTINE TAPE-F ()
 <COND (<NOT ,RPG-STARTED> <TELL "Open a case file first." CR>)
       (<VERB? READ LISTEN EXAMINE>
        <COND (<NOT ,HAVE-MARKER>
               <SETG HAVE-MARKER T>
               <SCORE-UPD 2>
               <TELL "A woman reads a work order in a level voice: 'Gate Four. Counterweight jammed. Isolate circuit C before opening.' You write it down. Her chair scrapes. From much farther away, a second voice gives your name." CR>
               <SETG HEARD-TRACK T>
               <SCORE-UPD 2>
               <TELL "Your hands tighten on the recorder. The second track sits in the shadow of the first." CR>)
              (T <TELL "Your notes still say: Gate Four, circuit C. The work order does not change." CR>)>
        <COND (<0? <GET ,EVIDENCE-CHECK 0>>
               <TELL "The tape still holds more than the words you wrote down." CR>)>
        <RTRUE>)
       (<VERB? SEARCH>
        <COND (<NOT ,HAVE-MARKER> <TELL "The reels are still running. You have not heard what is on the tape." CR>)
              (<NOT <0? <GET ,EVIDENCE-CHECK 0>>> <TELL "You've already taken what you can from a clean listen." CR>)
              (T <PUT ,EVIDENCE-CHECK 0 ,INV-SOLVED> <CORROBORATE>)>
        <RTRUE>)
       (<VERB? TAKE REMOVE TOUCH> <TELL "The reels are turning. Better to leave the tape on its spindles." CR>)>>

<ROUTINE CORROBORATE ()
 <SCORE-UPD 3>
 <COND (<==? ,REPORT-DETAIL 4> <FSET ,RELAY-BOX ,OPENBIT>)>
 <SETG REPORT-DETAIL ,RPG-PRESET-INDEX>
 <COND (<==? ,REPORT-DETAIL 1>
        <TELL "Between the two voices you hear one long inhalation, then none. The first woman was reading an instruction. The second voice speaks without breathing." CR>)
       (<==? ,REPORT-DETAIL 2>
        <TELL "The first woman identifies herself by surname. The second answers before the question has been asked. Someone added a reply to a conversation that never took place." CR>)
       (T <TELL "The pump relay normally clicks twice. The tape has three clicks, exactly one second apart. The spare trigger is wired into the telephone feed." CR>)>>

<ROUTINE WT-EXPOSED? () <OR <FSET? ,RELAY-BOX ,OPENBIT> <==? ,REPORT-DETAIL 4>>>

<ROUTINE I-WT-ANSWER ()
 <DISABLE <INT I-WT-ANSWER>>
 <COND (<OR ,WT-ISOLATED ,WT-DIVERTED> <RFALSE>)>
 <SETG LOUD T>
 <COND (<==? ,HERE ,PUMP-ROOM> <TELL CR "A third click. The reels turn backward once, paying out exactly the length of your name." CR>)
       (<==? ,HERE ,PUMP-LANDING> <TELL CR "Something scrapes the lowest stair. From the receiver you hear it take the next step first." CR>)
       (T <RFALSE>)>>

<ROUTINE COVER-F ()
 <COND (<AND <WT-EXPOSED?> <VERB? EXAMINE SEARCH TOUCH>>
        <TELL "The splice shines in the open box. A fresh cable runs south from it." CR>)
       (<VERB? EXAMINE SEARCH TOUCH>
        <TELL "The cover bows around one rusted screw. It will come away if you pry it carefully." CR> <RTRUE>)
       (<VERB? OPEN PUSH MOVE TAKE>
        <COND (<NOT ,HAVE-MARKER>
               <TELL "The cover can wait. Listen to the tape first." CR>)
              (<WT-EXPOSED?>
               <TELL "The splice is already exposed. Take the work order to " THE ,TELEPHONE ,PERIOD>)
              (T <FSET ,RELAY-BOX ,OPENBIT>
                 <COND (<0? ,REPORT-DETAIL> <SETG REPORT-DETAIL 4>)>
                 <ENABLE <QUEUE I-WT-ANSWER 3>>
                 <TELL "You ease the cover away from the rusted screw. Under it, a splice links the recorder to the main line." CR>)>
        <RTRUE>)>>

<ROUTINE TRACK-F ()
 <COND (<VERB? EXAMINE LISTEN READ>
        <COND (<NOT ,HEARD-TRACK> <TELL "The spare track sits in the shadow of the main recording." CR>)
              (,RESPONSE-LOGGED <TELL "You have the last words down. Nothing follows them." CR>)
              (T <SETG RESPONSE-LOGGED T>
                 <SCORE-UPD 5>
                 <TELL "You wind the spare track back. The voice isn't asking to be let out. It says: 'When she calls, don't say where you are.'" CR>)>
        <RTRUE>)
       (<VERB? TAKE TOUCH> <TELL "It is a second recording on the same tape." CR>)>>

<ROUTINE PHONE-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <TELL "Noor rigged the telephone to her desk. The handset is warm from her last call." CR>)
       (<VERB? CALL-PARTNER>
        <COND (<NOT ,HAVE-MARKER>
               <TELL "Noor picks up. 'Listen to the tape first. I'll be here when you need me.'" CR>)
              (<NOT ,CALLED-PARTNER>
               <SETG CALLED-PARTNER T>
               <SCORE-UPD 3>
               <TELL "Noor asks for the time, then for one thing you can see. The wax on the cord is green. You tell her. She stays on the line while you decide whether to go back to the tape or use the telephone to report the work order." CR>)
              (T <TELL "Noor is still on the line. Take the time you need." CR>)>
        <RTRUE>)
       (<VERB? USE>
        <COND (<NOT ,HAVE-MARKER>
               <TELL "'I need the work order,' Noor says. The tape machine is west." CR>)
              (T
               <TELL "You read back the order: Gate Four, circuit C. Noor repeats the order, word for word." CR>
               <COND (<G? ,REPORT-DETAIL 0> <TELL "She logs your corroborating detail as a separate piece of evidence, leaving the original work order intact for the crew." CR>
                      <COND (<==? ,REPORT-DETAIL 1> <TELL "She adds: 'second speaker, no breath.' " CR>)
                            (<==? ,REPORT-DETAIL 2> <TELL "She preserves the reply separately from the original call." CR>)
                            (<==? ,REPORT-DETAIL 3> <TELL "She sends a crew to trace the telephone feed once the water falls." CR>)
                      >)>
               <COND (<WT-EXPOSED?> <TELL "She tells the first crew to photograph the splice before touching it." CR>)>
               <COND (,RESPONSE-LOGGED <TELL "You give her the last warning without telling her where you are." CR>)>
               <COND (,LOUD <TELL "As the scraping reaches the landing, Noor cuts the circuit. The footsteps stop one stair short." CR>)
                     (T <TELL "In the pump room the reels slow to a stop. For the first time tonight, the telephone has a dial tone." CR>)>
               <COND (<AND ,WT-ISOLATED ,WT-PROVEN ,WT-RELEASED ,WT-DIVERTED>
                      <TELL "You give Noor the isolation, the local sampler test and the manual release in that order. She keeps the rescue line open toward the shelter, not the public exchange. A clear voice thanks you once. The warning is still on the tape; it does not have to keep calling." CR>)
                     (,WT-MAP-COPY
                      <TELL "You read her the missing connection on the survey. If the next caller needs to put a boat in, the crew will have an honest chart this time." CR>)>
               <COND (,WT-SIGNED
                      <TELL "Noor repeats Elin Reed's name and spells it back for the log. The report no longer says 'unidentified second worker.'" CR>)>
               <TELL "CASE CLOSED" CR> <FINISH>)>
        <RTRUE>)
       (<VERB? TAKE TOUCH> <TELL "The telephone is bolted to the landing wall." CR>)>>

<ROUTINE V-USE () <TELL "Use something nearby." CR>>
<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
 <TELL "Score: " N ,SCORE " of " N ,SCORE-MAX " points, in " N ,MOVES>
 <COND (<1? ,MOVES> <TELL " move.">) (T <TELL " moves.">)>
 <CRLF>
 <TELL "Rank: " <GET ,RANKINGS <+ </ ,SCORE 12> 1>> "." CR>
 ,SCORE>

<ROUTINE RPG-EXPORT-SHEET ("AUX" NAME)
 <COND (<NOT ,RPG-STARTED> <RFALSE>)>
 <COND (<NAMED?> <PRINT-NAME>) (T <TELL "Investigator">)>
 <SET NAME <TAKE-OUTPUT>>
 <RPG-PRESET-TITLE ,RPG-PRESET-INDEX>
 <SHEET-IDENTITY .NAME <TAKE-OUTPUT>>
 <RTRUE>>

;"Reader choices."

<ROUTINE SUGGEST-ACTIONS ()
 <COND (<EQUAL? ,HERE ,PROFILE-DESK>
        <CHOICE "case.doctor" "Take the case as the doctor" "choose doctor" ,CHOICE-INVESTIGATE 100>
        <CHOICE "case.reporter" "Take the case as the reporter" "choose reporter" ,CHOICE-INVESTIGATE 99>
        <CHOICE "case.mechanic" "Take the case as the mechanic" "choose mechanic" ,CHOICE-INVESTIGATE 98>)
       (<EQUAL? ,HERE ,PUMP-ROOM>
        <COND (<NOT ,HAVE-MARKER>
               <CHOICE "pump.order" "Listen to the recorded work order" "listen to tape" ,CHOICE-PROGRESS 100>)
              (T
               <COND (<0? <GET ,EVIDENCE-CHECK 0>>
                      <CHOICE "pump.check" "Separate the two voices for corroboration" "search tape" ,CHOICE-INVESTIGATE 90>)>
               <COND (<NOT <WT-EXPOSED?>>
                      <CHOICE "pump.push" "Pry the relay cover for physical evidence" "open cover" ,CHOICE-INVESTIGATE 85>)>
               <COND (<NOT ,RESPONSE-LOGGED>
                      <CHOICE "pump.listen" "Listen to the second track" "listen to track" ,CHOICE-INVESTIGATE 80>)>)>
        <CHOICE "pump.switchbay" "Follow the fresh cable into the switch bay" "south" ,CHOICE-INVESTIGATE 75>
        <CHOICE "pump.landing" "Go to the telephone on the landing" "east" ,CHOICE-PROGRESS 95>)
       (<EQUAL? ,HERE ,PUMP-LANDING>
        <COND (,HAVE-MARKER
               <CHOICE "landing.report" "Report the work order and close the case" "use telephone" ,CHOICE-PROGRESS 100>
               <COND (<NOT ,CALLED-PARTNER>
                      <CHOICE "landing.support" "Call Noor for support before returning" "call telephone" ,CHOICE-INVESTIGATE 90>)>)>
        <CHOICE "landing.return" "Return to the pump room" "west" ,CHOICE-RETURN 70>
        <CHOICE "landing.survey" "Follow the old survey stairs down" "down" ,CHOICE-INVESTIGATE 75>
        <CHOICE "landing.signal" "Climb to the exterior signal shelter" "up" ,CHOICE-INVESTIGATE 73>)
       (T <WT-DISTRICT-CHOICES>)>>

<ROUTINE WT-QUAY-ROPE-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "The rope was dried in loose coils so it will still bend when someone takes hold of it with cold hands." CR>)
       (<VERB? MOVE PULL TAKE>
        <TELL "The working length still ties off the platform. Leave that loose end for the next person." CR>)>>

<ROUTINE WT-NAME-WITNESS ()
 <COND (,WT-SIGNED <TELL "Risa keeps a finger on the new entry. “Reed. I won’t lose her again.”" CR>)
       (<IN? ,WT-WASHDOWN-RACK-PROP ,WINNER>
        <SETG WT-SIGNED T> <SCORE-UPD 3>
        <TELL "Risa turns the patch over in your hand. “My stitching. Elin could never sew a straight line.” She writes the name in the blank beside her own and signs beneath it." CR>)
       (T <TELL "“Two coats came back. One name was cut out.” Risa shows you a blank on the roll. “They hung them on the washdown rack, below the landing.”" CR>)>
 <RTRUE>>

<ROUTINE WT-RISA-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <TELL "Risa watches the part of the quay where boots would come up out of the water." CR>
        <RTRUE>)
       (.CONTEXT <RFALSE>)
       (<AND <VERB? GIVE> <==? ,PRSO ,WT-WASHDOWN-RACK-PROP>> <WT-NAME-WITNESS>)
       (<AND <EQUAL? ,PRSO ,WT-RISA> <VERB? TELL HELLO EXAMINE>>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <WT-NAME-WITNESS>)>>
