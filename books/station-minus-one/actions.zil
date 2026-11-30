<SYNTAX WALK ACROSS OBJECT (IN-ROOM ON-GROUND) = V-CROSS>
<SYNTAX TURN OBJECT = V-SPIN>
<SYNTAX LISTEN = V-STATION-LISTEN>
<SYNTAX SMELL = V-STATION-SMELL>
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
 <COND (<NOT ,LOOP-OBSERVED>
        <COND (<NOT <IN? ,TEST-PUCK ,RECEIVER-CRADLE>>
               <SHOW-HINT 1
                "The gauge has no reference weight. It cannot measure what is on the track."
                "The staff room was used for routine checks before the station closed."
                "Find the ceramic test puck and seat it in the receiver cradle."
                "PUT PUCK IN CRADLE">)
              (T
               <SHOW-HINT 2
                "The cradle holds a reference weight. The gauge is ready."
                "The calibration stud beside the cradle runs the comparison."
                "Press the stud to weigh whatever is on the track."
                "PUSH STUD">)>)
       (<EQUAL? ,STATION-END 0>
        <SHOW-HINT 3
         "The gauge has proved something real is on the track. The platform controls are live."
         "One switch brings the train in. The other holds it where it is."
         "Choose the rescue switch or the quarantine latch on the platform post."
         "PUSH RESCUE SWITCH or PUSH QUARANTINE LATCH">)
       (T <TELL "The station has made its decision." CR>)>>

<GLOBAL LOOP-OBSERVED <>>

<ROUTINE V-STATION-LISTEN ()
 <COND (<EQUAL? ,HERE ,TICKET-HALL> <PERFORM ,V?LISTEN ,STATION-CLOCK>)
       (<EQUAL? ,HERE ,STAFF-ROOM> <PERFORM ,V?LISTEN ,STAFF-SINK>)
       (<EQUAL? ,HERE ,GAUGE-ROOM> <PERFORM ,V?LISTEN ,GAUGE-FROST>)
       (<EQUAL? ,HERE ,SN-GRATE> <PERFORM ,V?LISTEN ,SN-GRATE-PROP>)
       (<EQUAL? ,HERE ,SN-WINDOW> <PERFORM ,V?LISTEN ,SN-WINDOW-PROP>)
       (<EQUAL? ,HERE ,SN-LENGTH> <PERFORM ,V?LISTEN ,SN-LENGTH-PROP>)
       (<EQUAL? ,HERE ,SN-DRAINPLUG> <PERFORM ,V?LISTEN ,SN-DRAINPLUG-PROP>)
       (<EQUAL? ,HERE ,SN-GOODBYE-PANE>
        <COND (<FSET? ,SN-GOODBYE-BAG ,INVISIBLE>
               <TELL "The pane has no voice yet. You can hear the station around it." CR>)
              (T <PERFORM ,V?LISTEN ,SN-GOODBYE-BAG>)>)
       (<EQUAL? ,HERE ,LOWER-PLATFORM> <PERFORM ,V?LISTEN ,PLATFORM-TRACK>)>
 <RTRUE>>

<ROUTINE V-STATION-SMELL ()
 <COND (<EQUAL? ,HERE ,TICKET-HALL> <TELL "The cold has a chalky smell here. When the clock skips, you catch the faintest trace of hot dust." CR>)
       (<EQUAL? ,HERE ,STAFF-ROOM> <PERFORM ,V?SMELL ,RINSED-CUPS>)
       (<EQUAL? ,HERE ,GAUGE-ROOM> <TELL "Cold metal and the clean, sharp smell of a machine that has just switched on." CR>)
       (<EQUAL? ,HERE ,LOWER-PLATFORM> <PERFORM ,V?SMELL ,PLATFORM-TRACK>)>
 <RTRUE>>
<GLOBAL STATION-END 0>
<GLOBAL STAFF-CHAIR-TUCKED <>>

<ROUTINE STATION-CLOCK-F ()
 <COND (<VERB? EXAMINE READ>
  <TELL "The second hand sweeps up toward twelve, and every time it crosses, the clock jerks back and comes out one second behind midnight again. It has been one second to midnight for an hour. Beneath it hangs " THE ,ARRIVALS-BOARD ,PERIOD>)
       (<VERB? LISTEN>
  <TELL "It ticks steadily, and then, just at the top of the minute, there is a double tick, like a heel caught on a stair." CR>)
       (<VERB? RUB TAKE MOVE>
  <TELL "The clock is bolted high above the wickets, well out of reach." CR>)
       (<VERB? WIND>
  <TELL "There is no key and no winder. The clock takes its time from the rail signal, and the rail signal is the thing that has gone wrong." CR>)
       (<VERB? LOOK-BEHIND>
  <TELL "Only a fat grey cable, running from the clock along the ceiling toward the platform." CR>)
       (<VERB? SPIN>
  <TELL "The hands are behind glass, high above the wickets. The clock takes its time from the rail, not from anyone's fingers." CR>)>>

<ROUTINE ARRIVALS-BOARD-F ()
 <COND (<VERB? EXAMINE READ>
  <TELL "Every line of the arrivals board is blank except one: ARRIVAL MINUS ONE, due here yesterday. Beside it, where the board would say ON TIME or DELAYED, a small amber word keeps flickering: CALLING." CR>)
       (<VERB? RUB KNOCK>
  <TELL "The board is hung high under the clock. Even on tiptoe you can only reach its frame, which is faintly warm." CR>)
       (<VERB? LISTEN>
  <TELL "Each time CALLING flickers, the board gives a tiny click, the same rhythm as the platform bell." CR>)
       (<VERB? TAKE MOVE>
  <TELL "It is bolted under the clock, far out of reach." CR>)>>

<ROUTINE TICKET-WICKETS-F ()
 <COND (<VERB? EXAMINE>
  <TELL "A row of waist-high steel ticket gates, locked open for the night. Each little screen shows a red dash where the next train's time should be." CR>)
       (<VERB? PUSH MOVE KICK>
  <TELL "The nearest gate swings, clacks against its stop, and settles. The sound runs all the way round the empty hall." CR>)
       (<VERB? RUB>
  <TELL "The steel is cold enough to sting. Someone has polished the top rail to a shine with years of passing hands." CR>)
       (<VERB? CLIMB-ON CLIMB-FOO OPEN CLOSE>
  <TELL "No need. They are locked open; you can walk straight through." CR>)>>

<ROUTINE STAFF-TABLE-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,STAFF-TABLE>>
  <COND (<HELD? ,PRSO>
         <MOVE ,PRSO ,STAFF-ROOM>
         <TELL "You set the " D ,PRSO " down on the table, beside the logbook." CR>)
        (T <TELL "You aren't holding that." CR>)>)
       (<EQUAL? ,PRSI ,STAFF-TABLE> <RFALSE>)
       (<VERB? EXAMINE>
  <TELL "A scuffed staff table with tea rings all over it. The logbook lies open in the middle, where whoever is on shift can't miss it." CR>)
       (<VERB? LOOK-UNDER>
  <COND (,STAFF-CHAIR-TUCKED <TELL "The chair is tucked under the table now. You can see a crescent in the dust where its feet dragged." CR>)
        (T <TELL "Only dust, and a chair pushed back as if someone got up in a hurry." CR>)>)
       (<VERB? KNOCK>
  <TELL "It sounds hollow and cheap. Nobody answers, which is a relief." CR>)
       (<VERB? TAKE MOVE PUSH>
  <TELL "The table is screwed to the floor, in case a train ever shakes the station." CR>)>>

<ROUTINE RINSED-CUPS-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Two plain station cups, rinsed and turned upside down to drain. Both are still damp inside. You only made tea for yourself tonight." CR>)
       (<VERB? SMELL>
  <TELL "Tea, and under it something sharper, like hot brakes." CR>)
       (<VERB? RUB>
  <TELL "Both are cool and wet. One has a chip in the rim that you don't remember." CR>)
       (<VERB? TAKE>
  <TELL "You leave them where they are. Whoever rinsed the second one may want it." CR>)
       (<VERB? DRINK DRINK-FROM>
  <TELL "Both cups are empty. Only the smell of stewed tea is left in the room." CR>)
       (<VERB? LOOK-UNDER>
  <TELL "Under each cup is a small ring of water on the drainer, nothing more." CR>)>>

<ROUTINE STAFF-CHAIR-F ()
 <COND (<VERB? EXAMINE>
  <TELL "A plastic staff chair.">
  <COND (,STAFF-CHAIR-TUCKED <TELL " It is tucked neatly under the table.">)
        (T <TELL " It stands at an angle, as though someone stood up in a hurry.">)>
  <TELL " The seat is still faintly warm." CR>)
       (<VERB? CLIMB-ON CLIMB-FOO>
  <COND (,STAFF-CHAIR-TUCKED <TELL "You pull the chair out. "> <SETG STAFF-CHAIR-TUCKED <>>)>
  <TELL "You sit for a moment. From here the open logbook is right in front of you. Then the platform bell rings again, faintly, and you get up." CR>)
       (<VERB? PUSH>
  <COND (,STAFF-CHAIR-TUCKED <TELL "The chair is already under the table. Its back gives a hollow click against the edge." CR>)
        (T <SETG STAFF-CHAIR-TUCKED T>
           <TELL "You tuck the chair back under the table. It scrapes on the concrete, loud in the empty station." CR>)>)
       (<VERB? MOVE>
  <COND (,STAFF-CHAIR-TUCKED <SETG STAFF-CHAIR-TUCKED <>>
         <TELL "You pull the chair out. One foot drags through the dust and catches at just the angle you found it." CR>)
        (T <TELL "The chair is already pulled out far enough to sit down." CR>)>)>>

<ROUTINE SHIFT-LOG-F ()
 <COND (<VERB? EXAMINE READ>
  <TELL "The night operator's last entry is in pencil: “Yesterday's test train ran empty, and an empty run can leave a reflection on the rail, an echo that looks like a train arriving. To tell the difference, seat the ceramic puck in the gauge cradle and push the calibration stud. A reflection weighs nothing. I didn't build this station to wave at ghosts.”" CR>)
       (<VERB? TAKE>
  <TELL "The logbook is chained to the table leg. It belongs to the station, not to whoever is on shift." CR>)
       (<VERB? SMELL>
  <TELL "Pencil shavings and old tea. The pages are soft from damp." CR>)
       (<VERB? RUB>
  <TELL "The operator pressed hard enough to dent the paper. You can feel the last entry from the back of the page." CR>)
       (<VERB? CLOSE>
  <TELL "You start to close it, then leave it open. The next person on shift should see it." CR>)>>

<ROUTINE TEST-PUCK-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,RECEIVER-CRADLE> <HELD? ,TEST-PUCK>>
  <MOVE ,TEST-PUCK ,RECEIVER-CRADLE>
  <TELL "The puck settles into the cradle with a ceramic click. Beside it, the calibration stud glows once: the gauge has its reference weight." CR>)
       (<VERB? EXAMINE>
  <TELL "A white ceramic disc the size of your palm, heavier than it looks and faintly warm, even here. STANDARD LOAD is stamped around its rim, and one side is notched to fit the receiver cradle in the gauge room." CR>)
       (<VERB? SMELL>
  <TELL "It smells of nothing but clean clay and a little dust." CR>)
       (<VERB? RUB>
  <TELL "The glaze is smooth, and the warmth seems to come from inside it." CR>)
       (<VERB? LISTEN>
  <TELL "Held to your ear it hums very faintly, the same note as the gauge room floor." CR>)
       (<VERB? READ>
  <TELL "STANDARD LOAD. The letters are stamped around the rim, except for a gap where the notch lines up with " THE ,RECEIVER-CRADLE ,PERIOD>)
       (<VERB? SHAKE>
  <TELL "Nothing rattles. It is solid all the way through." CR>)
       (<VERB? TURN SPIN>
  <COND (<IN? ,TEST-PUCK ,RECEIVER-CRADLE> <TELL "The notch holds it exactly in place. You can lift it out, but it will not turn in the cradle." CR>)
        (T <TELL "You turn the disc over. The underside is polished in one spot, where the cradle has held it a few thousand times." CR>)>)>>

<ROUTINE RECEIVER-CRADLE-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
  <COND (<IN? ,TEST-PUCK ,RECEIVER-CRADLE>
         <TELL "The ceramic puck sits flush in the cradle. Push the stud and the gauge will weigh whatever is on the track against it." CR>)
        (T <TELL "A round hollow in the console with one notch in its rim, sized for a standard ceramic weight. The stud beside it can't run a test until the cradle holds one." CR>)>)
       (<VERB? CLOSE> <TELL "The cradle has no lid. The puck sits in the open." CR>)
       (<VERB? RUB>
  <TELL "Unlike everything else in the room, the metal is warm, as if it has been used recently." CR>)
       (<VERB? TAKE MOVE>
  <TELL "The cradle is part of the console. It isn't going anywhere." CR>)
       (<VERB? LOOK-UNDER>
  <TELL "A bundle of wires runs from underneath it into the floor, toward " THE ,PLATFORM-TRACK ,PERIOD>)
       (<VERB? KNOCK>
  <TELL "You tap the rim. The little readout does not move; the instrument is listening to the rail, not to you." CR>)>>

<ROUTINE CALIBRATION-STUD-F ()
 <COND (<VERB? EXAMINE>
  <TELL "A low, square brass button, worn smooth by thumbs. Pressing it makes the gauge weigh whatever is on the track, measured against the weight in the cradle. A needle and a little readout window sit just above it.">
  <COND (,LOOP-OBSERVED
         <TELL " The needle still rests at the full weight of a train.">
         <COND (<NOT <IN? ,TEST-PUCK ,RECEIVER-CRADLE>>
                <TELL " That is the last reading, not a new one; the cradle is empty now.">)>
         <CRLF>)
        (T <TELL " The needle rests at zero." CR>)>)
       (<VERB? PUSH>
        <COND (<NOT <IN? ,TEST-PUCK ,RECEIVER-CRADLE>>
               <TELL "EMPTY REFERENCE, says the little window over the stud. The gauge has nothing to measure against; the cradle is empty." CR>)
              (,LOOP-OBSERVED
               <TELL "Again the needle climbs to a train's weight, and again it wavers as someone aboard shifts from one foot to the other." CR>)
              (T <SETG LOOP-OBSERVED T> <SCORE-UPD 8>
                 <TELL "The needle sweeps twice. First reading: nothing. Second reading: the full weight of a train, on a track where you can see no train. Then the last digits flicker by a few kilos, the way a scale does when a person shifts from one foot to the other. A reflection cannot do that. Someone is aboard." CR>)>)
       (<VERB? RUB>
  <TELL "The brass is warm, and very slightly sticky, as though someone pressed it with a cup of tea in the other hand." CR>)
       (<VERB? MOVE>
  <TELL "It doesn't pull or turn. It only pushes." CR>)
       (<VERB? KICK>
  <TELL "Not the one instrument in the station that might tell you the truth." CR>)>>

<ROUTINE GAUGE-FROST-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Thick white frost covers the walls, the pipes and the old dials, all except the cradle and the stud. Someone has kept those two clear." CR>)
       (<VERB? RUB>
  <TELL "You scrape a dial clear with your thumb. Its needle is pinned at zero, and the frost begins to close over it again at once." CR>)
       (<VERB? LISTEN>
  <TELL "It crackles softly as the floor hums, like paper being folded very slowly." CR>)
       (<VERB? TAKE EAT>
  <TELL "It melts on your fingers and tastes of metal." CR>)>>

<ROUTINE PLATFORM-TRACK-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Two steel rails run out of one tunnel and into the other. The frost on the sleepers has melted in a thin line along each rail, as if something warm has just gone by. There is no train to be seen." CR>)
       (<VERB? LISTEN>
  <COND (,LOOP-OBSERVED
         <TELL "Now that you know what to listen for, you hear it under the hum: the slow tick of wheels standing still, waiting for a signal." CR>)
        (T <TELL "The rails sing very faintly, like a wet finger on the rim of a glass. It could be a train far off. It could be an echo." CR>)>)
       (<VERB? RUB>
  <TELL "You kneel and lay your palm on the nearest rail. It is warm, and it trembles, very slightly." CR>)
       (<VERB? SMELL>
  <TELL "Hot brakes and wet stone, the smell of a train that has only just pulled in." CR>)
       (<VERB? THROUGH CLIMB-ON CLIMB-FOO>
  <TELL "You stay on the platform. Whatever is on that track, you don't want to be standing on it when it arrives." CR>)>>

<ROUTINE HALL-LIGHTS-F ()
 <COND (<VERB? EXAMINE>
  <TELL "The ceiling lamps are dark for the night. Pale green glow strips run along the floor instead, marking the way to the platform steps." CR>)
       (<VERB? RUB>
  <TELL "The strips are faintly warm, and they hum when you press them." CR>)
       (<VERB? KICK>
  <TELL "Your boot scuffs the plastic. The strip flickers, then steadies." CR>)>>

<ROUTINE STATION-STEPS-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Worn concrete steps between the ticket hall and the lower platform, with a steel rail down the middle." CR>)
       (<VERB? LISTEN>
  <TELL "Warm air breathes up and down them, as if the station itself were breathing." CR>)
       (<VERB? CLIMB-FOO CLIMB-ON CLIMB-UP CLIMB-DOWN>
  <COND (<EQUAL? ,HERE ,TICKET-HALL>
         <COND (<VERB? CLIMB-UP> <TELL "From the hall these steps go down, to the platform." CR>)
               (T <DO-WALK ,P?DOWN>)>)
        (<VERB? CLIMB-DOWN> <TELL "This is the bottom of the steps. They lead up to the ticket hall." CR>)
        (T <DO-WALK ,P?UP>)>
  <RTRUE>)>>

<ROUTINE STAFF-SINK-F ()
 <COND (<VERB? EXAMINE>
  <TELL "A little steel sink with a dripping tap and a wire drainer. The two rinsed cups stand upside down on the drainer." CR>)
       (<VERB? LISTEN>
  <TELL "The tap drips, slowly, about once a second. Then twice, quickly, as though it has lost count." CR>)
       (<VERB? TURN SPIN OPEN CLOSE>
  <TELL "You turn the tap tight. A moment later it starts dripping again." CR>)>>

<ROUTINE GAUGE-DIALS-F ()
 <COND (<VERB? EXAMINE READ>
  <TELL "Old dials and pressure pipes cover the walls, all furred white with frost. Nobody reads these any more. The cradle and the stud on the console do the real work now." CR>)
       (<VERB? RUB>
  <TELL "You scrape a dial clear with your thumb. Its needle is pinned at zero, and the frost begins to close over it again at once." CR>)
       (<VERB? KNOCK>
  <TELL "The pipe rings like a tuning fork, and the note runs off under the floor toward " THE ,PLATFORM-TRACK ,PERIOD>)>>

<ROUTINE GAUGE-CONSOLE-F ()
 <COND (<VERB? EXAMINE>
  <TELL "A long steel console under the frosted dials. Set into it are the round receiver cradle and the square calibration stud, both clear of frost." CR>)
       (<VERB? RUB>
  <TELL "The metal is cold everywhere except around the cradle and the stud." CR>)
       (<VERB? LOOK-UNDER>
  <TELL "Bundles of wire run from underneath it into the floor, toward " THE ,PLATFORM-TRACK ,PERIOD>)>>

<ROUTINE PLATFORM-TUNNEL-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Two round black tunnel mouths, one at each end of the platform. You can see a few metres of rail into each, and then nothing." CR>)
       (<VERB? LOOK-INSIDE>
  <TELL "You lean out. A few metres in, the rails vanish into black. Nothing moves that you can see. From the tunnel on your left comes a low note." CR>)
       (<VERB? LISTEN>
  <TELL "From the left-hand tunnel comes a long, low note, like a train a very long way off, or the memory of one." CR>)
       (<VERB? SMELL>
  <TELL "Cold stone, and a breath of hot brakes." CR>)
       (<VERB? THROUGH WALK>
  <TELL "Not on foot. Whatever is in there is better met from the platform." CR>)>>

<ROUTINE PLATFORM-POST-F ()
 <COND (<VERB? EXAMINE>
  <TELL "A squat steel post at the platform edge, with the platform bell bolted to its top. It bears two controls: the red rescue switch and the grey quarantine latch. Only one of them can be used tonight." CR>)
       (<VERB? RING>
  <TELL "You ring one dull note. The rails carry it off into the dark, but a bell from this end is only a test; neither control has moved." CR>)
       (<VERB? LISTEN>
  <TELL "The platform bell still trembles, too softly to ring. In the post below it, you hear the vibration the way you would hear a pulse." CR>)
       (<VERB? RUB>
  <TELL "The post trembles faintly under your hand, in time with the rails." CR>)
       (<VERB? KICK MOVE>
  <TELL "It is set deep in the concrete and doesn't budge." CR>)
       (<VERB? LOOK-BEHIND>
  <TELL "Two leads come out of the post and meet at the rail. Whatever you decide, there's only one way to get the message through." CR>)>>

<ROUTINE UNSEEN-TRAIN-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE FIND>
  <COND (,LOOP-OBSERVED
         <TELL "You still can't see it. But the gauge has weighed it: a whole train, with someone aboard, standing just beyond the edge of the platform, waiting for a signal." CR>)
        (T
         <TELL "There is no train in sight, only the warmth on the track and the bell's call. An echo on the rail would look just the same." CR>)>)
       (<VERB? LISTEN>
  <PERFORM ,V?LISTEN ,PLATFORM-TRACK>
  <RTRUE>)
       (<VERB? BOARD THROUGH WAVE TAKE PUSH>
  <TELL "There is nothing on the track your hands can reach. The only way to answer the train is with the controls on " THE ,PLATFORM-POST ,PERIOD>)
       (<VERB? TELL HELLO>
  <COND (,LOOP-OBSERVED <TELL "You call, and wait long enough for a reply. Whoever is aboard can hear the rail, not your voice. The controls on the post will carry an answer." CR>)
        (T <TELL "Your voice comes back from both tunnels. Neither echo is quite in time with the other." CR>)>)>>

<ROUTINE PLATFORM-EDGE-F ()
 <COND (<VERB? EXAMINE>
  <TELL "A long concrete platform with a yellow line painted along its edge. The frost on it is unmarked except for your own footprints and a thin wet line along the very edge, where warmth has risen from the rails." CR>)
       (<VERB? THROUGH CLIMB-DOWN LEAP>
  <TELL "You stay behind the yellow line. Whatever is on that track, you don't want to be standing on it when it arrives." CR>)>>

<ROUTINE STATION-END-POSSIBLE ()
 <COND (,LOOP-OBSERVED <RTRUE>)
       (T <TELL "Your hand stops short. An empty reflection on the rail would look exactly like a train arriving. Nothing has told you yet whether this train is real." CR> <RFALSE>)>>

<ROUTINE RESCUE-SWITCH-F ()
 <COND (<VERB? EXAMINE>
  <TELL "A red push-switch marked EMERGENCY BERTH. Pressing it lets the train stop here, even though it belongs to yesterday. Then everyone in the colony will remember an extra stop that never happened, and no one can say what other changes to the past might come in with it." CR>)
       (<VERB? PUSH>
        <COND (<STATION-END-POSSIBLE>
          <SETG STATION-END 1> <SCORE-UPD 10>
          <TELL "You press the switch. The rail goes quiet, and then the train slides out of the dark: two lit carriages, frost on every window. A door opens, and a driver in her socks steps down and asks if this is still Tuesday. You hold the door while she counts the passengers off. By morning there will be two versions of every timetable, and one long queue for tea. You will have to explain the second cup, but first the passengers need somewhere warm to wait." CR CR "ENDING: THE EXTRA STOP" CR>
          <SN-END-CODA> <FINISH>)>
        <RTRUE>)
       (<VERB? RUB>
  <TELL "The red paint is worn through to the metal in the middle. Someone has rested a thumb here many times without ever pressing." CR>)
       (<VERB? MOVE>
  <TELL "It doesn't pull. It is a push-switch, made to be pressed once, on purpose." CR>)
       (<VERB? KICK ATTACK>
  <TELL "Whatever you decide, you want to decide it with your hand." CR>)>>

<ROUTINE QUARANTINE-LATCH-F ()
 <COND (<VERB? EXAMINE>
  <TELL "A grey latch marked QUARANTINE. Pressing it closes the berth and rings one signal back down the rail, telling its driver to brake and stay in yesterday. The train would be safe there, but it would never arrive here">
  <COND (,SN-GOODBYE-MET
         <TELL ". You would never see Nella or the child step off at this station." CR>)
        (T <TELL ", and you would never see who is aboard." CR>)>)
       (<VERB? PUSH>
        <COND (<STATION-END-POSSIBLE>
          <SETG STATION-END 2> <SCORE-UPD 10>
          <TELL "You press the latch, and the berth closes. A single note travels out along the rail under the frost; after a long pause, another comes back. The driver has heard you and is braking, safe in yesterday. The warmth fades from the rails. You keep your hand on the latch until the answering note has died, so the last thing you give the driver is not silence. Later, back in the staff room, you draw two small circles in the logbook for the two signals, so whoever works here alone tomorrow will know there was an answer." CR CR "ENDING: OUTSIDE THE TIMETABLE" CR>
          <SN-END-CODA> <FINISH>)>
        <RTRUE>)
       (<VERB? RUB>
  <TELL "It is ridged for a gloved hand and colder than the air around it." CR>)
       (<VERB? LISTEN>
  <TELL "Close to the latch you can hear the rail singing in the post behind it, waiting to carry a signal." CR>)
       (<VERB? MOVE>
  <TELL "The latch only presses in. Once pressed, it would lock." CR>)>>

<ROUTINE GO ()
 <V-VERSION> <CRLF>
 <SETG HERE ,TICKET-HALL> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <TELL "The platform bell rings. A train is asking to stop. You're alone on the night shift, and the timetable says it was due yesterday." CR CR>
 <TELL D ,HERE CR>
 <V-LOOK> <MAIN-LOOP> <AGAIN>>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
    <TELL "Score: " N ,SCORE " of " N ,SCORE-MAX " points, in " N ,MOVES>
    <COND (<1? ,MOVES> <TELL " move.">) (T <TELL " moves.">)>
    <CRLF>
    <TELL "Rank: " <GET ,RANKINGS <+ </ ,SCORE 15> 1>> "." CR>
    ,SCORE>

;"The old station runs beside today's four-room route. None of its aids
  chooses a berth: that decision remains on the lower platform."
<GLOBAL SN-ISOLATED <>>
<GLOBAL SN-DRAINED <>>
<GLOBAL SN-BYPASS-OPEN <>>
<GLOBAL SN-HEATED <>>
<GLOBAL SN-NAMED <>>
<GLOBAL SN-TICKET-DATED <>>
<GLOBAL SN-NELLA-READ <>>
<GLOBAL SN-CALLED <>>
<GLOBAL SN-ANSWERED <>>
<GLOBAL SN-VOICES-HEARD 0>
<GLOBAL SN-COIN-CADENCE <>>
<GLOBAL SN-SECOND-ANSWER <>>

<ROUTINE SN-DO-CONTACT ()
 <COND (,SN-ISOLATED <TELL "The contact is still sitting on its notch. The old wire is isolated." CR>)
       (T <SETG SN-ISOLATED T> <SCORE-UPD 3>
        <TELL "You turn until the point drops into the notch. The outer pickup goes quiet. The old call box can now send a pulse without opening the berth." CR>)>>

<ROUTINE SN-DO-DRAIN ()
 <COND (,SN-DRAINED <TELL "The sump is empty enough to keep the low cut clear." CR>)
       (T <SETG SN-DRAINED T> <SCORE-UPD 3>
        <TELL "You pull the plug. The pan empties into a broad pipe under the walk; on the other side the low cut stops sloshing." CR>)>>

<ROUTINE SN-DO-BYPASS ()
 <COND (<NOT ,SN-DRAINED>
        <TELL "Water pins it against the frame. The sump on the rail walk is still full." CR>)
       (,SN-BYPASS-OPEN <TELL "The bypass hatch is already open; the dry cut is safe on either side." CR>)
       (T <SETG SN-BYPASS-OPEN T> <SCORE-UPD 3>
        <TELL "You lift the hatch until its tongue catches. That opens a short path northwest to the Freight Ramp without crossing the ice bridge." CR>)>>

<ROUTINE SN-DO-WARM ()
 <COND (,SN-HEATED <TELL "Warm air still moves under the louver, safely below the glass." CR>)
       (T <SETG SN-HEATED T> <SCORE-UPD 3>
        <TELL "You slip the tie and lift the louver. The waiting room begins to warm without a cloud over the track. If anyone comes through tonight, the first thing they feel need not be more cold." CR>)>>

<ROUTINE SN-DO-NAMES ()
 <COND (<NOT ,SN-NELLA-READ> <TELL "A named report needs a witness record, not just a voice across the rail." CR>)
       (,SN-NAMED <TELL "The name already shows in both copies. Turning it farther would call her a mechanical copy." CR>)
       (T <SETG SN-NAMED T> <SCORE-UPD 5>
        <TELL "You turn the wheel to NAMED PASSENGER REPORT. The two current entries are clipped together instead of the first being laid across the second. Whatever happens at the berth, the station will carry Nella Vale's name." CR>)>>

<ROUTINE SN-DO-CALL ()
 <COND (<NOT ,LOOP-OBSERVED>
        <TELL "The handle is weighted to stay still until the gauge verifies a real train. Otherwise the old circuit could let an echo call itself." CR>)
       (<NOT ,SN-ISOLATED>
        <TELL "The outer pickup would bounce the call straight back. The old line is not isolated." CR>)
       (,SN-CALLED <TELL "The old call is out. If someone is there, you can answer independently at the far end of the signal walk." CR>)
       (T <SETG SN-CALLED T> <SCORE-UPD 5> <FCLEAR ,SN-NELLA-VOICE ,INVISIBLE>
        <TELL "The handle swings all the way to the tunnel. A low note goes away. It comes back at a different strength, followed by the sound a child makes into cupped hands." CR CR
              "“Not your fingers, love. The whole mitten,” says a woman. Cloth rustles against the mouthpiece. “Nella Vale, driver. Your board has us down as cancelled. Has it got anything down for us after that?”" CR>)>>

<ROUTINE SN-DO-ANSWER ()
 <COND (<NOT ,SN-CALLED> <TELL "Nothing but the bell on the modern line. The Old Call Box must send its call before this key can answer anyone." CR>)
       (,SN-ANSWERED <TELL "The amber light holds. The other caller is waiting for your verdict, not another acknowledgement." CR>)
       (T <SETG SN-ANSWERED T> <SCORE-UPD 3>
        <TELL "A tap comes back before you even lift your glove. You send two taps, neither a stop signal. For the first time tonight the platform bell is quiet enough to hear yourself breathe." CR>)>>

;"Only the occupied room advances the audible conversation. Zork's GOTO
  does not send M-EXIT; a pending interrupt expires silently offstage.
  Entry arms a fresh lead-in without replaying already heard fragments."
<ROUTINE SN-WINDOW-F (RARG)
 <COND (<AND <EQUAL? .RARG ,M-ENTER> ,LOOP-OBSERVED
             <L? ,SN-VOICES-HEARD 2>>
        <ENABLE <QUEUE I-SN-WINDOW 2>>)>
 <RFALSE>>

<ROUTINE I-SN-WINDOW ()
 <COND (<OR <NOT <EQUAL? ,HERE ,SN-WINDOW>> <NOT ,LOOP-OBSERVED>
            <G=? ,SN-VOICES-HEARD 2>>
        <DISABLE <INT I-SN-WINDOW>> <RFALSE>)>
 <SETG SN-VOICES-HEARD <+ ,SN-VOICES-HEARD 1>>
 <COND (<EQUAL? ,SN-VOICES-HEARD 1>
        <TELL CR "From the slit in the blind a child asks, “Will I need my penny again?”" CR>
        <QUEUE I-SN-WINDOW 3>)
       (T <TELL CR "A woman answers the child: “Leave it in the change pocket. The brass will sing for both of us.” Two notes sound against the sill. A pause keeps them apart." CR>
          <DISABLE <INT I-SN-WINDOW>>)>
 <RTRUE>>

<ROUTINE SN-HEAR-COIN ()
 <COND (<NOT ,LOOP-OBSERVED>
        <TELL "The loop gives a dull click. If anything else is riding the rail, the gauge in the main station could tell you." CR>)
       (,SN-COIN-CADENCE
        <TELL "Again, a low note and a higher one. Leave a breath between them." CR>)
       (T <SETG SN-COIN-CADENCE T> <SCORE-UPD 3>
          <TELL "You put an ear close to the brass. A low note holds for a breath; a higher one follows. The sound travels toward the answer key in the old signal room." CR>)>>

<ROUTINE SN-TAP-REPLY ()
 <COND (<NOT ,SN-ANSWERED>
        <TELL "You tap the casing. There is no return signal to listen for yet." CR>)
       (<NOT ,SN-COIN-CADENCE>
        <TELL "The brass gives one click and goes quiet. The answering notes pass too close together to tell apart. There was a coin wedged against the line in the change pocket." CR>)
       (,SN-SECOND-ANSWER
        <TELL "You leave the key quiet now. You have heard them both." CR>)
       (T <SETG SN-SECOND-ANSWER T> <SCORE-UPD 3>
          <TELL "You tap once, leave the breath you heard at the coin, and tap again. The driver answers on the low note. Then, on the high one, another hand answers. Neither tap asks you to move the berth." CR>)>>

<ROUTINE SN-END-CODA ()
 <SN-GOODBYE-CODA>
 <COND (<IN? ,SN-BOGIE-TWILL ,SN-CLAIM-PORTER>
        <COND (<EQUAL? ,STATION-END 1>
               <TELL "At the receiving door Venn has rolled her sleeve back down. The new blue hem rests on a child's shoulder as she stoops to ask where they want to sit." CR>)
              (T <TELL "Venn turns down the repaired cuff and slips the unused porter’s key into it. At the sealed rail there’s nothing to carry tonight, but she keeps the key near her hand." CR>)>)>
 <COND (<IN? ,SN-CLAIM-TAG ,SN-CLAIM-CUBBY>
        <TELL "Across the late docket, Venn has left both names blank and written TWO PEOPLE where the form asked for pieces. Whoever comes on shift can at least count them right." CR>)>
 <COND (<AND <EQUAL? ,STATION-END 1> ,SN-WEDGE-SEATED>
        <TELL "Someone small gets through the side gate without hearing it slam. On the other side of the glass, Calder lets herself sit down." CR>)>
 <COND (<AND <EQUAL? ,STATION-END 1> <SN-BRICK-ON-BENCH>>
        <TELL "In the old receiving bay a child's mittens come off, one reluctant finger at a time. The child cups both hands over the heat and asks if the bench can go home too." CR>)>
 <COND (,SN-ANSWERED <TELL "In the register you make a separate mark for the little answering signal, so the next operator won't mistake it for an echo." CR>)>
 <COND (<AND ,SN-HEATED <EQUAL? ,STATION-END 1>>
        <TELL "The warmed waiting room fills first. Someone puts both cups onto the same saucer so there is room on the table for a third." CR>)>
 <COND (,SN-NAMED <TELL "You leave the two copies of the register together with Nella's name facing up." CR>)>
 <COND (<IN? ,SN-DRAWER-PROP ,SN-LEDGER-PROP>
        <TELL "You leave the blue call ticket clipped across the double ledger. Someone coming on shift can no longer mistake a refused stop for a call nobody made." CR>)>
 <COND (,SN-SECOND-ANSWER
        <TELL "In the return log you leave room for the breath between the two notes. They belong to two people, not to one echo." CR>)>>

<ROUTINE SN-NOTICE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The reel carries the reader from the outer entrance to the first platform. Someone has spliced one turn of copper into the usual grey wire." CR>)
       (<VERB? SPIN> <TELL "The copper turn winds past the shutter. On the old movement counter it registers one extra opening without the shutter moving." CR>)>>

<ROUTINE SN-SIGNAL-SLIP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "One end of the slip is torn along a row of perforations. The printed end is still legible." CR>)
       (<VERB? READ> <TELL "Tuesday late working: delayed at gauge unless given a call-back. The packet for Station Minus One is signed N. Vale." CR>)>>

<ROUTINE SN-COAT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The left sleeve has a grease patch at exactly the height of a winding drum." CR>)
       (<VERB? SEARCH> <TELL "The pocket contains a paper lining, not a loose note. Someone has embroidered N.V. through both layers, using red signal thread." CR>)>>

<ROUTINE SN-LAUNDER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Everything in the basket is carefully sorted by length, except for a new wick bent round the edge." CR>)
       (<VERB? LOOK-UNDER> <TELL "Under it is a flat burn mark in the shape of a rail key. The wick was being kept as a replacement for the old station's siding lamp." CR>)>>

<ROUTINE SN-TILE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The line dividing upper and lower platforms is painted in permanent blue." CR>)
       (<VERB? RUB> <TELL "White dust comes off on your thumb. The blue line continues behind the erased stop and joins the old arrival route." CR>)>>

<ROUTINE SN-HINGE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The hinge is well greased but sprung slightly open; the tension comes from the far end of the corridor." CR>)
       (<VERB? LISTEN> <TELL "The knocks are spaced like the main bell's call, not like a part rattled by the wind." CR>)>>

<ROUTINE SN-GLOVE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A small glove, child's size, with a holdfast loop sewn at the wrist." CR>)
       (<VERB? RUB> <TELL "It is warmer inside. Only the fingertips are frozen, as if the glove was pulled off by someone handling an outdoor latch." CR>)>>

<ROUTINE SN-TEACARD-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A painted cup and the initials N.V. show on opposite faces of the token." CR>)
       (<VERB? RUB> <TELL "You can make out two chips along its rim. This is the sort of cafe tally staff turned over at the start and end of a shift." CR>)>>

<GLOBAL SN-GRATE-LATCHED <>>

<ROUTINE SN-GRATE-F (CTX)
 <COND (<EQUAL? .CTX ,M-LOOK>
        <TELL "A floor grate sags a little at the middle. ">
        <COND (,SN-GRATE-LATCHED <TELL "Its metal is quiet; you can just hear a note on the other side of the east wall. ">)
              (T <TELL "It gives a low hum; the worn middle looks just loose enough to move under a boot. ">)>
        <TELL "The gauge room lies west. Bell wire runs east toward the desk." CR>
        <RTRUE>)>>

<ROUTINE SN-GRATE-PROP-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The grate is hung on two steel straps, leaving room underneath for the old signalling conduit. The near strap has a flat patch polished by boots." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "A contact lies a finger's breadth below the grate. A wire runs from it east under the wall." CR>)
       (<VERB? KNOCK> <TELL "Three sharp taps go down the straps. Two come back from the right and one, much later, from below." CR>)
       (<VERB? LISTEN>
        <COND (,SN-GRATE-LATCHED <TELL "The grate's hum is gone. A thin ringing carries east along the wire." CR>)
              (T <TELL "The unloaded grate hums on its straps, too low to be a bell." CR>)>)
       (<VERB? CROSS>
        <COND (,SN-GRATE-LATCHED
               <TELL "You cross the grate again. The contact is still down; the note is coming from further along the wire." CR>)
              (T <SETG SN-GRATE-LATCHED T>
                 <TELL "At the middle of the grate your weight lowers it just enough. A contact clicks shut. The sound stops underfoot and starts again on the other side of the east wall." CR>)>)>>

<ROUTINE SN-LENGTH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The clamp can pivot to grip either one conductor or both. Setting it across both would short the return path." CR>)
       (<VERB? LISTEN>
        <COND (,SN-GRATE-LATCHED <TELL "A high note comes from the clamp's bare conductor, above the steady buzz." CR>)
              (T <TELL "Only the steady buzz of the desk transformer." CR>)>)
       (<VERB? SPIN>
        <TELL "You lift the jaw and swing it onto the bare conductor. The buzz at the desk stops; something unmistakably metallic keeps ringing down the rail." CR>
        <COND (,SN-GRATE-LATCHED
               <SETG SN-GRATE-LATCHED <>>
               <TELL "For a moment the wire carries the sound of your boots on the grate. A single step comes back a beat later, from far below. Whoever answered waited for you to stop." CR>)>
        <RTRUE>)>>

<ROUTINE SN-PROOFTAP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The bell has one hammer and two different stop blocks, giving it an alarm and an answer." CR>)
       (<VERB? RING> <TELL "One strike. From the metal underfoot comes the two-part answer, separated by time enough to close a switch. No echo could have waited to do that." CR>)>>

<ROUTINE SN-REED-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The reed's own frequency is marked by a pencil line and it keeps crossing the mark without touching." CR>)
       (<VERB? LISTEN> <TELL "Through the mica you hear it beating against a signal almost as strong as its own. One was started on a much warmer rail." CR>)>>

<ROUTINE SN-CONTACT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The screw bears against the outer pickup. Its faint notch identifies the position that isolates the next block." CR>)
       (<VERB? SPIN>  <SN-DO-CONTACT>)>>

<ROUTINE SN-BAFFLE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The upper hinge is warmer than the lower; the companion ladder runs right under this wall." CR>)
       (<VERB? CLOSE> <TELL "Against the felt the noise falls away. What remains is pitched too low to travel in air. The passenger signals are being carried by the structure." CR>)>>

<ROUTINE SN-DRIP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "There is ice on the drain, but none over its calibrated graduation. A hand has warmed the metal there recently." CR>)
       (<VERB? RUB> <TELL "The old calibration number appears in brass: one low pulse and then two. The same sequence has been scratched beside " THE ,SN-PROOFTAP-PROP ,PERIOD>)>>

<ROUTINE SN-OUTLET-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The isolator leaves the old fallback wire connected even when the station amplifier is cold." CR>)
       (<VERB? MOVE> <TELL "With the modern amplifier cut off, the thin line along the rail remains live. This is the circuit for a warning when no valid platform can take the train." CR>)>>

<ROUTINE SN-GRIT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Dry sand gives a wheel something to grip. The hopper has been filled from bags marked for a line south of the colony." CR>)
       (<VERB? SEARCH> <TELL "Near the neck the surface has tunnelled in. Someone tested the train brakes recently without leaving any wheel marks this side of the platform." CR>)>>

<ROUTINE SN-LAMP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The shutter restricts the beam to drivers on the old cross-tunnel. It only needs enough light to show an open siding." CR>)
       (<VERB? OPEN> <TELL "The beam leaks through three square holes in the shutter and lays out a little ladder on the opposite wall." CR>)>>

<ROUTINE SN-JOINT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Both ends have marks made by a tracking pencil. At rest they should be exactly an inch apart." CR>)
       (<VERB? RUB> <TELL "The plate moves a fraction to follow the warmer rail. The return is carrying actual heat, not just the shape of the original transmission." CR>)>>

<ROUTINE SN-BRAKE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "This lever operated a test bogie. Someone has marked the amount of travel needed to stop it on ice." CR>)
       (<VERB? MOVE> <TELL "The ratchet holds on the fourth tooth, not the third. You would never put passengers on a train that hadn't been tested from this slope." CR>)>>

<ROUTINE SN-SLEET-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A vent for the switch heaters, not the warm-air main. It has only one visible vane." CR>)
       (<VERB? LOOK-BEHIND> <TELL "A second vane hangs behind it. Its wire runs up to the station's old independent power, not the modern switch heater." CR>)>>

<ROUTINE SN-SLEEPER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The split widens across one knot but the solid half stays fast against the mounting." CR>)
       (<VERB? KNOCK> <TELL "The good half sings. The split half is dead. A rail signal has to cross a connection sound enough to ring, not just a strip of metal in the right place." CR>)>>

<ROUTINE SN-COATWIRE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Its working scale is visible through a strip of glass sweating on the inside." CR>)
       (<VERB? READ> <TELL "Three different staff hands have written readings for the same hour. Each shows a warm train arrived here without an open station." CR>)>>

<ROUTINE SN-DRAINPLUG-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The handle also throws the drainage bypass, keeping the walking path from icing over." CR>)
       (<VERB? MOVE>  <SN-DO-DRAIN>)
       (<VERB? LISTEN>
        <COND (,SN-CISTERN-DRAINED
               <TELL "The runoff no longer thunders back into the iron pan. On the other side of the bridge you can hear the platform bell stop cleanly between strokes." CR>)
              (T <TELL "The iron pan sends the water's knock back at the pipe. It sounds like a bell that has forgotten to stop." CR>)>)>>

<ROUTINE SN-RAMP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Heavy enough for a full cage, but small enough to fit between the old gauge rails." CR>)
       (<VERB? MOVE> <TELL "One pull seats it into a fine groove. Someone arranged this ramp to keep a car still while someone below opens its door." CR>)>>

<ROUTINE SN-CAGE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A hinged clasp whose stamping is clearer than the rest of the locker." CR>)
       (<VERB? OPEN> <TELL "The plate inside says MEDICAL, not FREIGHT. It was made for a container with a port at bed height." CR>)>>

<ROUTINE SN-BUNK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "A low horseshoe hook is polished on the inside.">
        <COND (<NOT <IN? ,SN-BUNK-PROP ,HERE>> <TELL " Its wider end has come clean where the sling hung.">)>
        <TELL " The crate cage lies west, the freight office north and the porter's hatch east. A stair descends south to the brake gallery." CR>
        <RTRUE>)>>

<ROUTINE SN-BUNK-PROP-F ()
 <COND (<EQUAL? ,PRSI ,SN-BUNK-PROP> <RFALSE>)
       (<AND <IN? ,SN-BUNK-PROP ,SN-BOGIE-DRAWBAR> <VERB? TAKE UNTIE>>
        <MOVE ,SN-BUNK-PROP ,WINNER>
        <TELL "You slip the loose tie off the toe without crossing the opening." CR>)
       (<AND <IN? ,SN-BUNK-PROP ,SN-BOGIE-DRAWBAR> <VERB? MOVE RAISE>>
        <SN-BOGIE-LIFT>)
       (<VERB? EXAMINE> <TELL "Wide enough to support a person's knees. Someone added short wide ties so a porter could move it alone. Either tie would fit around the toe of the low drawbar." CR>)
       (<VERB? RUB> <TELL "Your hand fits the same hollows as earlier hands. There are four sets, not the two a formal crew would have been given." CR>)>>

<ROUTINE SN-DOCKET-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The paper underneath the glass carries a purple goods stamp and a blank destination field." CR>)
       (<VERB? READ>
        <TELL "Two patient transfers marked cancelled after departure. The last pencilled instruction says keep the second seat warm." CR>
        <COND (<IN? ,SN-CLAIM-TAG ,SN-CLAIM-CUBBY>
               <TELL "A second impression on the weight glass reads TWO PEOPLE. The spaces for the names are still blank." CR>)>)>>

<ROUTINE SN-PULLEY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The pulley has two channels of very different widths; the newer one is for a single lift cable." CR>)
       (<VERB? SPIN> <TELL "One easy turn moves the small carrier below. A human load doesn't need the big gear the freight list calls for." CR>)>>

<ROUTINE SN-BOGIE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The axle label is made for a removable vehicle, stamped in block lettering." CR>)
       (<VERB? READ> <TELL "Tuesday acceptance run: this unit never left the works. Whatever was sent down the line yesterday was another vehicle entirely." CR>)>>

<ROUTINE SN-RUNNER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Black wax fills the old lettering, obscuring where the return lane was meant to meet the main walk." CR>)
       (<VERB? RUB> <TELL "The direction comes clear: emergency traffic to the annexe must share a warm siding, not wait for a formal arrival." CR>)>>

<ROUTINE SN-TRAY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The upper face has no destination marks. The only writing is a line of notches beneath its lip." CR>)
       (<VERB? LOOK-UNDER> <TELL "A notch for each return trip. The last notch is doubled, like a porter expecting to make the trip in both directions tonight." CR>)>>

<ROUTINE SN-LEDGER-PROP-F ()
 <COND (<AND <EQUAL? ,PRSI ,SN-LEDGER-PROP> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,SN-DRAWER-PROP>>
               <TELL "The two clips are for the two ends of one call ticket, not for loose exhibits." CR>)
              (<NOT <HELD? ,PRSO>> <TELL "You need the ticket in hand to feed both ends under the clips." CR>)
              (<NOT ,SN-TICKET-DATED>
               <TELL "The departure clip says YESTERDAY. The receipt clip says TODAY. Neither grips an unmarked flap." CR>)
              (T <MOVE ,PRSO ,SN-LEDGER-PROP>
                 <TELL "You slide one end under each clip. On the left the stop was refused yesterday. On the right the request arrived today. You can read both without having to cross either out." CR>)>)
       (<EQUAL? ,PRSI ,SN-LEDGER-PROP> <RFALSE>)
       (<VERB? OPEN CLOSE> <TELL "The rack holds both volumes flat. You can lift the clips without moving the pages." CR>)
       (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <TELL "One spine covers a grey register and a yellow register. There is room for both only because the width of the counter was doubled.">
        <COND (<IN? ,SN-DRAWER-PROP ,SN-LEDGER-PROP>
               <TELL " The blue call ticket lies across both pages." CR>)
              (T <TELL " A spring clip on each page waits for the opposite end of a dated call ticket." CR>)>)
       (<VERB? READ>
        <TELL "The left entry says no departure. The right shows two minor injuries checked by N. Vale after arrival. Both pages are countersigned." CR>
        <COND (<IN? ,SN-DRAWER-PROP ,SN-LEDGER-PROP>
               <TELL "Between them, the new entry preserves a request the previous shift wasn't allowed to answer." CR>)>)>>

<ROUTINE SN-STAMP-PROP-F ()
 <COND (<AND <EQUAL? ,PRSI ,SN-STAMP-PROP> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,SN-DRAWER-PROP>>
               <TELL "The recess takes a call ticket, not " THE ,PRSO ,PERIOD>)
              (<NOT <HELD? ,PRSO>> <TELL "You need the ticket in hand to line up its perforations." CR>)
              (T <MOVE ,PRSO ,SN-STAMP-PROP>
                 <TELL "The blue card fits. One end goes under each stamp." CR>)>)
       (<EQUAL? ,PRSI ,SN-STAMP-PROP> <RFALSE>)
       (<VERB? OPEN CLOSE> <TELL "It has no lid. The handle strikes the card and springs back up." CR>)
       (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <TELL "It has two hands like a clock, one for the day of departure, one for receipt. They disagree by one day.">
        <COND (<IN? ,SN-DRAWER-PROP ,SN-STAMP-PROP>
               <TELL " The call ticket sits in the recess beneath both heads." CR>)
              (T <TELL " It would take a call ticket the width of that recess. The shelf of cancelled calls is just north." CR>)>)
       (<VERB? PUSH>
        <COND (<NOT <IN? ,SN-DRAWER-PROP ,SN-STAMP-PROP>>
               <TELL "The press gives a single sound but its arms come down twice. The test receipt would have identical serial letters on two different dates." CR>)
              (,SN-TICKET-DATED
               <TELL "You catch the handle before the heads fall. Another impression would only blur the dates." CR>)
              (T <SETG SN-TICKET-DATED T> <SCORE-UPD 3>
                 <TELL "Clack-clack. The two heads leave the same serial in different inks: YESTERDAY at one end, TODAY at the other. The call is still marked cancelled, but its receipt can no longer be filed as a different call." CR>)>)>>

<ROUTINE SN-DRAWER-PROP-F ()
 <COND (<AND <NOT ,PRSI> <VERB? TAKE> <IN? ,SN-DRAWER-PROP ,SN-DRAWER>
             <NOT <FSET? ,SN-DRAWER-PROP ,TOUCHBIT>>>
        <COND (<ITAKE>
               <TELL "You ease the flap out from under the catch. There is a run of perforations at each end." CR>)>
        <RTRUE>)
       (<EQUAL? ,PRSI ,SN-DRAWER-PROP> <RFALSE>)
       (<VERB? EXAMINE>
        <TELL "The card was written on soft blue paper, with one signature printed from a different nib than the other.">
        <COND (,SN-TICKET-DATED <TELL " It now has a date at each end and the same serial on both." CR>)
              (T <TELL " The dates have been left blank." CR>)>)
       (<VERB? READ>
        <TELL "Requested stop cancelled by authority. At the bottom, in fountain pen: 'Please leave the tea things out this time.'">
        <COND (,SN-TICKET-DATED <TELL " The two impressions say YESTERDAY: DISPATCHED and TODAY: RECEIVED.">)>
        <CRLF>)>>

<ROUTINE SN-RAILMAP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Raised brass lines track current signalling into the old emergency bypass. Two pins mark a place that isn't a station anymore." CR>)
       (<VERB? RUB> <TELL "One pin is movable. It slides across the gap when you touch it, showing how a warning can get through without a stop coming into existence." CR>)>>

<ROUTINE SN-CHAIRS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The shorter side has been packed with card to stop it rocking when somebody stands up." CR>)
       (<VERB? LOOK-UNDER> <TELL "The shims are carbon copies of appeals. Half concern remembering a stop that never existed on the current timetable." CR>)>>

<ROUTINE SN-MIC-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The tube ends in wax rather than a microphone. It was designed to leave a local record when all the electric cables failed." CR>)
       (<VERB? LISTEN> <TELL "The hiss is air drawn along the tube. A touch of lingering vibration repeats two clipped syllables: 'still Tuesday?'" CR>)>>

<ROUTINE SN-TAGS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The string holds it backwards so yesterday's blue stamp cannot show through the black stamp over it." CR>)
       (<VERB? READ> <COND (<NOT ,SN-NELLA-READ> <SCORE-UPD 3>)> <SETG SN-NELLA-READ T> <TELL "The writing names the driver as Nella Vale. The staff member who received her is listed with today's date but no name." CR>)>>

<ROUTINE SN-REGISTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The wheel offers three settings: unknown, mechanical copy, or named passenger report." CR>)
       (<VERB? SPIN>  <SN-DO-NAMES>)>>

<ROUTINE SN-RADIANT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "One side has been blanked off before the modern gauge was fitted. The casing around the blind end is warm." CR>)
       (<VERB? RUB> <TELL "The flow goes into the old manifold and comes out somewhere else. Somebody made it possible to heat the old waiting room without bringing a whole platform back." CR>)>>

<ROUTINE SN-SALT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Blue grit marks a walking path intended to refreeze under someone else's feet; it isn't for the track." CR>)
       (<VERB? SPIN> <TELL "A handful rattles into the gap. The underside of the wall is wet where water has been escaping from the sump." CR>)>>

<ROUTINE SN-LOUVER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The louver admits warm air without letting steam cloud a driver's sight line. The tie holds it during transport." CR>)
       (<VERB? OPEN>  <SN-DO-WARM>)>>

<ROUTINE SN-HEAT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The lining throws heat from one side only. A technician used it to check for leaks without clouding plain glass." CR>)
       (<VERB? SPIN> <TELL "The long wall appears cold. The warm outline under the opposite floor fits a train at rest, not a hallucination waiting for you to look at it." CR>)>>

<ROUTINE SN-ROLL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The nearest blanket is packed for strangers: a broad red seam makes the fastener easy to find in poor light." CR>)
       (<VERB? OPEN> <TELL "It unrolls far enough to show the work tag. Somebody prepared a double order for a train officially carrying only its driver." CR>)>>

<ROUTINE SN-SOCKS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It is an indoor sock; the heel is rubbed white but won't bear ice underfoot." CR>)
       (<VERB? RUB> <TELL "It is dry along the sole and damp around the cuff. Whoever owns it can stand right beside a drip without being able to leave." CR>)>>

<ROUTINE SN-BASIN-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "One rim is worn away: it was set up for a person to lean on with one hand while another dresses an injury." CR>)
       (<VERB? RUB> <TELL "Your thumb finds a groove for a shallow hose. This room could receive a person off a stretcher without asking them to stand first." CR>)>>

<ROUTINE SN-BYPASS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It is too short to climb through, but long enough to swing out once the sump is draining freely." CR>)
       (<VERB? OPEN>  <SN-DO-BYPASS>)>>

;"After the connection is made, the same dark window carries a live voice.
  The physical reply at the answer key is still a separate experiment."
<ROUTINE SN-RING-F (CTX)
 <COND (<AND <EQUAL? .CTX ,M-LOOK> ,SN-CALLED>
        <TELL "Nella's voice comes through the mouthpiece. You can ask her about the cancelled stop or the passengers. The double-route box is north, the appeals desk west and First Aid Wash south." CR>
        <RTRUE>)>>

<ROUTINE SN-NELLA-VOICE-F ()
 <COND (<EQUAL? ,PRSI ,SN-NELLA-VOICE>
        <COND (<VERB? GIVE SN-SHOW>
               <TELL "“Can't see a thing through copper,” says Nella. “If it's the call ticket, read me the dates.”" CR>)
              (T <RFALSE>)>)
       (<VERB? TELL HELLO>
        <COND (<EQUAL? ,PRSI ,SN-CALL-STOP ,SN-DRAWER-PROP>
               <COND (<HELD? ,SN-DRAWER-PROP>
                      <COND (,SN-TICKET-DATED
                             <TELL "You read the two dates aloud. Something clicks in her cab. “Same serial? That's ours, then.” Nella lowers her voice. “Please don't let them file the second date as a different train.”" CR>)
                            (T <TELL "You tell her the call was cancelled. “Look at both ends,” says Nella. “If the dates are blank, run it through the press. They can't call us two trains if the serial's the same.”" CR>)>)
                     (T <TELL "Two knocks carry down the wire. “I made that call yesterday. You've heard it today. Ask the archive for the blue call ticket. See whether they left room for both.”" CR>)>)
              (<EQUAL? ,PRSI ,SN-CALL-PASSENGERS>
               <COND (,SN-ANSWERED
                      <TELL "“Two taps,” Nella tells someone in the cab. “That's a person, not a relay.” You hear a small shoe come down flat. “There. You can take your mitten off the glass now.”" CR>)
                     (T <TELL "“Two passengers. One's keeping a mitten against the glass so the frost won't cover the number.” Nella muffles the mouthpiece. “It's all right. You can use the other hand.”" CR>)>)
              (<NOT ,PRSI>
               <TELL "“Still here,” says Nella. A paper cup crumples against the mouthpiece. “You want to know about the stop or the passengers?”" CR>)
              (T <TELL "“Hold that thought,” says Nella. Something clinks against the cab floor. “I can talk about the stop or the passengers, while the line's clear.”" CR>)>)
       (<VERB? EXAMINE>
        <TELL "There is no face in the dark window, only a voice coming out of the mouthpiece. Ask Nella about the stop or the passengers." CR>)
       (<VERB? LISTEN>
        <TELL "Paper crackles on the other end. “You did write your name on it,” says Nella to someone out of earshot. “Here. I've still got the wrapper.”" CR>
        <COND (,SN-CISTERN-DRAINED
               <TELL "There's no second knock underneath her words now. “Whatever you got to stop rattling,” she says, “leave it that way.”" CR>)>
        <COND (<EQUAL? ,SN-GOODBYE-CHOICE 1>
               <TELL "“She has her word ready,” Nella says. “I haven't told her what to do with it.”" CR>)
              (<EQUAL? ,SN-GOODBYE-CHOICE 2>
               <TELL "“She showed me the way you did it,” says Nella. The wrapper goes quiet. “Palm flat. None of us has to speak.”" CR>)>)
       (<VERB? TAKE>
        <TELL "The signal carries her voice, not the rest of her." CR>)>>

<ROUTINE SN-RING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A single lead runs to the gauge circuit. Pulling the handle sends a low signal without changing the berth interlock." CR>)
       (<VERB? MOVE>  <SN-DO-CALL>)>>

<ROUTINE SN-PANEL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A cross-connection from the new route to the old. It has been braced with a card to prevent contact on both sides." CR>)
       (<VERB? MOVE> <TELL "Removing it proves whoever installed the circuit feared a false arrival notice more than an unanswered call." CR>)>>

<ROUTINE SN-CRYSTAL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Two scored marks show notes to check for before reporting that the second stop is real." CR>)
       (<VERB? LISTEN> <TELL "You hear a low, rough pulse and then a thin one. The uneven pair is not the emergency call. It sounds like a keyed response from the transfer desk." CR>)>>

<ROUTINE SN-REWIND-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "There is no recording stock on the spindle. A small contact uses the travel of the roller to measure how long the machine would have been running." CR>)
       (<VERB? SPIN> <TELL "The elapsed counter stops at an hour the line's reconstruction calls impossible. At least one clock kept running responsibly." CR>)>>

<ROUTINE SN-DUCK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The red cloth kept wet breath out of the pickup. A wire carries its vibrations down to an older part of the station." CR>)
       (<VERB? LISTEN> <TELL "One word comes through, clipped off after the first half: 'school'. Whatever the line is holding, it has conversations, not just mechanical signals." CR>)>>

<ROUTINE SN-CODING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Each groove programs a note. Straight cuts are short and a diagonal cut would sound the signal for a confirmed hold." CR>)
       (<VERB? READ> <TELL "Someone erased the diagonal cut. The safer wording uses two short calls and waits for a reply, without promising a berth." CR>)>>

<ROUTINE SN-BOXED-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The loop holds a coin stamped with this station's founding year. It is not part of the fare system." CR>)
       (<VERB? RUB> <TELL "You polish it bright enough to read a name punched through the edge. Nella has travelled this route a long time." CR>)
       (<VERB? LISTEN KNOCK> <SN-HEAR-COIN>)>>

<ROUTINE SN-CURRENT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "This key replies without granting access to the platforms. It was put there for emergency calls from inside an unstable section." CR>)
       (<VERB? PUSH>  <SN-DO-ANSWER>)
       (<VERB? KNOCK> <SN-TAP-REPLY>)>>

<ROUTINE SN-WINDOW-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The catch is an old screen control, not a window lock. Someone has set it so a person can speak without lifting anything up." CR>)
       (<VERB? MOVE> <TELL "Behind it there is a low gap for talking to someone sitting down. It preserves privacy better than the main ticket wickets." CR>)
       (<VERB? LISTEN>
        <COND (<NOT ,LOOP-OBSERVED>
               <TELL "The blind rustles. If someone were speaking on the other side, you'd hear them through the slit." CR>)
              (<L? ,SN-VOICES-HEARD 2>
               <TELL "The frame carries a low hum, like a low voice before you can make out the words." CR>)
              (T <TELL "The voices have passed down the line. The wood still hums against your ear." CR>)>)>>

<ROUTINE SN-STOOL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The stool was designed to face the door or the desk. In one direction its spindle locks where somebody made a hand stop." CR>)
       (<VERB? SPIN> <TELL "It stops where the second worker could look directly at the lower platform. This was a watch post for company, not security." CR>)>>

<ROUTINE SN-BADGE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The letters are small enough that you have to lift the badge a little to read the type." CR>)
       (<VERB? READ> <TELL "N. Vale, relief driver. It has two sets of holes; the user moved it from a heavy coat to a light uniform." CR>)>>

<ROUTINE SN-BED-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A strap for restraining the bed itself. Its hook can be lowered to make a hand rest for an injured passenger." CR>)
       (<VERB? MOVE> <TELL "Lowered, the hook leaves a place to hold the bed up from underneath. Someone expected to unfold it while the other hand held a person." CR>)>>

<ROUTINE SN-DRAWER2-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The tally has two columns, duty and relief, and one page folded into its spine." CR>)
       (<VERB? READ> <TELL "Vale relieved the driver once on her own request; a note asks not to erase the name if yesterday's journey has to be cancelled." CR>)>>

<ROUTINE SN-TRAY2-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ordinary kitchen enamel, chipped only on the side nearest the handle." CR>)
       (<VERB? RUB> <TELL "It was turned upside-down while still warm. Somebody didn't expect a second person to arrive with a message so soon." CR>)>>

<ROUTINE SN-WATERCASE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The seal is sound. It is just warm enough inside to have come from the relief quarters." CR>)
       (<VERB? SPIN> <TELL "Something heavier slides in the bottle: a stopper in a narrow tube, made so passengers can drink without taking their eyes off the rail." CR>)>>

<ROUTINE SN-STEPSLIP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The raised end is on the downhill side. An exhausted person would not have their weight sent down the stair." CR>)
       (<VERB? LOOK-UNDER> <TELL "A child has scratched an arrow for safe feet into the underside. The arrow points toward the heater manifold, not out into the cold." CR>)>>

<ROUTINE SN-CHECKCOAT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The light is wired to keep a waiter's place rather than call a train for the platform." CR>)
       (<VERB? PUSH> <TELL "You press it and a faint amber reflection settles in the steam. The station at least remembers that somebody is waiting." CR>)>>

<ROUTINE SN-BOOTMARKS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The rubber holds impressions from two differently sized pairs of boots. Neither is your own." CR>)
       (<VERB? READ> <TELL "One print ends before the edge while its smaller partner presses on across it. The train was an ordinary job for at least two people." CR>)>>

<ROUTINE SN-MAIL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Blank on the outside except for a smudge where a stamp was peeled off." CR>)
       (<VERB? OPEN> <TELL "It is addressed to 'me, the first time I come back late.' The writer did not know whether the post would run in the right order." CR>)>>

<ROUTINE SN-SLOT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Through the slot you can see an old square of daylight that no longer reaches the new parts of the station." CR>)
       (<VERB? LOOK-BEHIND> <TELL "The channel opens onto the old call box. A formal order to stop eventually travels along the very same wire as a quiet answer." CR>)>>

<ROUTINE SN-FILM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "On the near face the line ends here. Through the loose corner, the paper underneath is warmer in exactly the shape of a missing branch." CR>)
       (<VERB? LOOK-BEHIND> <TELL "The discarded route carries a small double check beside Tuesday. It was never just a shipping spur." CR>)>>

<ROUTINE SN-RIM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The curve is for a hand about to steady someone onto a platform without a step. It was a service approach, not a public entry." CR>)
       (<VERB? RUB> <TELL "The metal is warm on both faces. A train waiting in the fault must be keeping its doors lit long after an ordinary service would close them." CR>)>>

<ROUTINE SN-CHAINRISE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The two branches let one person signal to the upper deck while keeping the platform gate's separate control untouched." CR>)
       (<VERB? MOVE> <TELL "The upper branch shivers; the gate stays still. You do not need to compromise the platform interlock just to say someone is here." CR>)>>

<ROUTINE SN-RISERVIEW-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The lens only magnifies outside light falling over the platform track. It could not invent a bright object of its own." CR>)
       (<VERB? RUB> <TELL "You clear a paper-thin frost line. A warm reflection flashes inside the ice, as if two winch lights just passed each other." CR>)>>

<ROUTINE SN-SLIPKEEPER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Two receipts can travel together. They must not be separated until a waiting driver confirms a signature." CR>)
       (<VERB? PUSH> <TELL "The carbon carries an older shift's words: 'count both, whether or not they get off here.'" CR>)>>

<ROUTINE SN-VIEW-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The plate is worn exactly where fingers linger. It is at the height of an arriving passenger's hand." CR>)
       (<VERB? READ> <TELL "The engraved instruction is not a rule about time: 'Hold until the person behind you has their footing.'" CR>)>>

<ROUTINE SN-ANNEX-CHOICES ()
 <COND
 (<EQUAL? ,HERE ,SN-NOTICE>
  <CHOICE "station.annex.notice.examine" "Examine the inspection drum" "examine inspection drum" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.notice.shutter" "Try the outer shutter" "open outer shutter" ,CHOICE-INTERACT 57>
  <CHOICE "station.annex.notice.act" "Turn the inspection drum" "turn inspection drum" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.notice.down" "Go to Ticket Hall" "down" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.notice.east" "Go to Dispatch Booth" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.notice.south" "Go to Drying Cupboard" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-SIGNAL-SLIP>
  <CHOICE "station.annex.signal-slip.examine" "Examine the dispatch slip" "examine dispatch slip" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.signal-slip.act" "Read the dispatch slip" "read dispatch slip" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.signal-slip.west" "Go to Closed Entrance" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.signal-slip.south" "Go to Cloak Gallery" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-COAT>
  <CHOICE "station.annex.coat.examine" "Examine the platform coat" "examine platform coat" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.coat.act" "Search the platform coat" "search platform coat" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.coat.north" "Go to Dispatch Booth" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.coat.west" "Go to Drying Cupboard" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.coat.ne" "Go to Bell Wire Desk" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-LAUNDER>
  <CHOICE "station.annex.launder.examine" "Examine the wick basket" "examine wick basket" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.launder.act" "Look under the wick basket" "look under wick basket" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.launder.east" "Go to Cloak Gallery" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.launder.south" "Go to Old Tile Landing" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.launder.north" "Go to Closed Entrance" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-TILE>
  <CHOICE "station.annex.tile.examine" "Examine the diagram tile" "examine diagram tile" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.tile.act" "Rub the diagram tile" "rub diagram tile" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.tile.north" "Go to Drying Cupboard" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.tile.east" "Go to Shutter Foot" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.tile.south" "Go to Porter's Nook" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-HINGE>
  <CHOICE "station.annex.hinge.examine" "Examine the iron hinge" "examine iron hinge" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.hinge.act" "Listen to the iron hinge" "listen to iron hinge" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.hinge.west" "Go to Old Tile Landing" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.hinge.south" "Go to Lost Property Locker" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-GLOVE>
  <CHOICE "station.annex.glove.examine" "Examine the fabric glove" "examine fabric glove" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.glove.act" "Touch the fabric glove" "touch fabric glove" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.glove.north" "Go to Shutter Foot" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.glove.west" "Go to Porter's Nook" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-TEACARD>
  <CHOICE "station.annex.teacard.examine" "Examine the porcelain token" "examine porcelain token" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.teacard.act" "Rub the porcelain token" "rub porcelain token" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.teacard.east" "Go to Lost Property Locker" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.teacard.north" "Go to Old Tile Landing" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.teacard.west" "Go to Grit Store" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-GRATE>
  <CHOICE "station.annex.grate.examine" "Examine the floor grate" "examine floor grate" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.grate.act" "Knock on the floor grate" "knock on floor grate" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.grate.under" "Look beneath the grate" "look under floor grate" ,CHOICE-INVESTIGATE 65>
  <CHOICE "station.annex.grate.cross" "Walk across the grate" "walk across floor grate" ,CHOICE-INTERACT 67>
  <CHOICE "station.annex.grate.west" "Go to Gauge Room" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.grate.east" "Go to Bell Wire Desk" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-LENGTH>
  <CHOICE "station.annex.length.examine" "Examine the wire clamp" "examine wire clamp" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.length.act" "Turn the wire clamp" "turn wire clamp" ,CHOICE-INTERACT 60>
  <COND (,SN-GRATE-LATCHED
         <CHOICE "station.annex.length.listen" "Listen to the thin ringing at the clamp" "listen to wire clamp" ,CHOICE-INVESTIGATE 66>)>
  <CHOICE "station.annex.length.west" "Go to Acoustic Walk" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.length.north" "Go to Anechoic Stair" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.length.sw" "Go to Cloak Gallery" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.length.east" "Go to Signal Valve" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-PROOFTAP>
  <CHOICE "station.annex.prooftap.examine" "Examine the proof bell" "examine proof bell" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.prooftap.act" "Ring the proof bell" "ring proof bell" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.prooftap.south" "Go to Bell Wire Desk" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.prooftap.east" "Go to Reed Cabinet" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-REED>
  <CHOICE "station.annex.reed.examine" "Examine the bent reed" "examine bent reed" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.reed.act" "Listen to the bent reed" "listen to bent reed" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.reed.west" "Go to Anechoic Stair" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.reed.south" "Go to Signal Valve" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-CONTACT>
  <CHOICE "station.annex.contact.examine" "Examine the contact screw" "examine contact screw" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.contact.act" "Turn the contact screw" "turn contact screw" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.contact.north" "Go to Reed Cabinet" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.contact.east" "Go to Noise Baffle" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.contact.west" "Go to Bell Wire Desk" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-BAFFLE>
  <CHOICE "station.annex.baffle.examine" "Examine the hinged baffle" "examine hinged baffle" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.baffle.act" "Close the hinged baffle" "close hinged baffle" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.baffle.west" "Go to Signal Valve" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.baffle.south" "Go to Calibration Drain" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.baffle.north" "Go to Transfer Archive" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-DRIP>
  <CHOICE "station.annex.drip.examine" "Examine the drip pipe" "examine drip pipe" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.drip.act" "Rub the drip pipe" "rub drip pipe" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.drip.north" "Go to Noise Baffle" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.drip.west" "Go to Return Bus" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.drip.east" "Go to Freight Return" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-OUTLET>
  <CHOICE "station.annex.outlet.examine" "Examine the bus isolator" "examine bus isolator" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.outlet.act" "Pull the bus isolator" "pull bus isolator" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.outlet.east" "Go to Calibration Drain" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.outlet.west" "Go to Freight Ramp" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-GRIT>
  <CHOICE "station.annex.grit.examine" "Examine the grit hopper" "examine grit hopper" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.grit.act" "Search the grit hopper" "search grit hopper" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.grit.north" "Go to Siding Lamp Room" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.grit.east" "Go to Porter's Nook" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.grit.ne" "Go to Freight Ramp" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-LAMP>
  <CHOICE "station.annex.lamp.examine" "Examine the lamp shutter" "examine lamp shutter" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.lamp.act" "Open the lamp shutter" "open lamp shutter" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.lamp.south" "Go to Grit Store" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.lamp.west" "Go to Expansion Joint" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-JOINT>
  <CHOICE "station.annex.joint.examine" "Examine the expansion plate" "examine expansion plate" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.joint.act" "Touch the expansion plate" "touch expansion plate" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.joint.east" "Go to Siding Lamp Room" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.joint.south" "Go to Test Slope" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.joint.ne" "Go to Sleet Vent" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-BRAKE>
  <CHOICE "station.annex.brake.examine" "Examine the hand brake" "examine hand brake" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.brake.act" "Pull the hand brake" "pull hand brake" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.brake.north" "Go to Expansion Joint" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.brake.west" "Go to Sleet Vent" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.brake.south" "Go to Ice Bridge" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-SLEET>
  <CHOICE "station.annex.sleet.examine" "Examine the vent frame" "examine vent frame" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.sleet.act" "Look behind the vent frame" "look behind vent frame" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.sleet.east" "Go to Test Slope" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.sleet.south" "Go to Sleeper Bench" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.sleet.sw" "Go to Expansion Joint" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-SLEEPER>
  <CHOICE "station.annex.sleeper.examine" "Examine the test sleeper" "examine test sleeper" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.sleeper.act" "Knock on the test sleeper" "knock on test sleeper" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.sleeper.north" "Go to Sleet Vent" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.sleeper.east" "Go to Ice Bridge" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-COATWIRE>
  <CHOICE "station.annex.coatwire.examine" "Examine the ice gauge" "examine ice gauge" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.coatwire.act" "Read the ice gauge" "read ice gauge" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.coatwire.east" "Go to Lower Platform" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.coatwire.west" "Go to Sleeper Bench" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.coatwire.south" "Go to Heater Sump" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.coatwire.north" "Go to Test Slope" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-DRAINPLUG>
  <CHOICE "station.annex.drainplug.examine" "Examine the sump plug" "examine sump plug" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.drainplug.act" "Pull the sump plug" "pull sump plug" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.drainplug.north" "Go to Ice Bridge" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.drainplug.south" "Go to Heater Manifold" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-RAMP>
  <CHOICE "station.annex.ramp.examine" "Examine the iron chock" "examine iron chock" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.ramp.act" "Pull the iron chock" "pull iron chock" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.ramp.north" "Go to Crate Cage" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.ramp.east" "Go to Return Bus" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.ramp.sw" "Go to Grit Store" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (,SN-BYPASS-OPEN <CHOICE "station.annex.ramp.se" "Go to Low Water Cut" "se" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>)
 (<EQUAL? ,HERE ,SN-CAGE>
  <CHOICE "station.annex.cage.examine" "Examine the cargo clasp" "examine cargo clasp" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.cage.act" "Open the cargo clasp" "open cargo clasp" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.cage.south" "Go to Freight Ramp" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.cage.east" "Go to Stretcher Bay" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-BUNK>
  <CHOICE "station.annex.bunk.examine" "Examine the leather sling" "examine leather sling" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.bunk.act" "Touch the leather sling" "touch leather sling" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.bunk.west" "Go to Crate Cage" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.bunk.north" "Go to Freight Office" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.bunk.east" "Go to Porter's Hatch" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-DOCKET>
  <CHOICE "station.annex.docket.examine" "Examine the late docket" "examine late docket" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.docket.act" "Read the late docket" "read late docket" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.docket.south" "Go to Stretcher Bay" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.docket.west" "Go to Cable Loft" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.docket.east" "Go to Date Press" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-PULLEY>
  <CHOICE "station.annex.pulley.examine" "Examine the rope pulley" "examine rope pulley" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.pulley.act" "Turn the rope pulley" "turn rope pulley" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.pulley.east" "Go to Freight Office" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.pulley.north" "Go to Bogies on Blocks" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-BOGIE>
  <CHOICE "station.annex.bogie.examine" "Examine the axle label" "examine axle label" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.bogie.act" "Read the axle label" "read axle label" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.bogie.south" "Go to Cable Loft" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.bogie.west" "Go to Freight Return" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.bogie.ne" "Go to Transfer Archive" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-RUNNER>
  <CHOICE "station.annex.runner.examine" "Examine the brass marker" "examine brass marker" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.runner.act" "Rub the brass marker" "rub brass marker" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.runner.east" "Go to Bogies on Blocks" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.runner.south" "Go to Porter's Hatch" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.runner.west" "Go to Calibration Drain" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-TRAY>
  <CHOICE "station.annex.tray.examine" "Examine the hand-off tray" "examine hand-off tray" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.tray.act" "Look under the hand-off tray" "look under hand-off tray" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.tray.north" "Go to Freight Return" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.tray.west" "Go to Stretcher Bay" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.tray.east" "Go to Appeals Desk" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-LEDGER>
  <CHOICE "station.annex.ledger.examine" "Examine the double ledger" "examine double ledger" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.ledger.act" "Read the double ledger" "read double ledger" ,CHOICE-INTERACT 60>
  <COND (<HELD? ,SN-DRAWER-PROP>
         <CHOICE "station.annex.ledger.file" "Fit the call ticket under the ledger clips" "put call ticket on double ledger" ,CHOICE-INTERACT 65>)
        (<IN? ,SN-DRAWER-PROP ,SN-LEDGER-PROP>
         <CHOICE "station.annex.ledger.retrieve" "Lift the call ticket out of the clips" "take call ticket" ,CHOICE-INTERACT 55>)>
  <CHOICE "station.annex.ledger.west" "Go to Date Press" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.ledger.south" "Go to Noise Baffle" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.ledger.sw" "Go to Bogies on Blocks" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.ledger.east" "Go to Recorder's Alcove" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-STAMP>
  <CHOICE "station.annex.stamp.examine" "Examine the date stamp" "examine date stamp" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.stamp.act" "Push the date stamp" "push date stamp" ,CHOICE-INTERACT 60>
  <COND (<HELD? ,SN-DRAWER-PROP>
         <CHOICE "station.annex.stamp.load" "Fit the call ticket under the date stamp" "put call ticket in press bed" ,CHOICE-INTERACT 65>)
        (<IN? ,SN-DRAWER-PROP ,SN-STAMP-PROP>
         <CHOICE "station.annex.stamp.retrieve" "Lift the call ticket from the press bed" "take call ticket" ,CHOICE-INTERACT 55>)>
  <CHOICE "station.annex.stamp.east" "Go to Transfer Archive" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.stamp.north" "Go to Shelf of Cancelled Calls" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.stamp.west" "Go to Freight Office" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-DRAWER>
  <COND (<OR <IN? ,SN-DRAWER-PROP ,SN-DRAWER> <HELD? ,SN-DRAWER-PROP>>
         <CHOICE "station.annex.drawer.examine" "Examine the call ticket" "examine call ticket" ,CHOICE-INVESTIGATE 70>
         <CHOICE "station.annex.drawer.act" "Read the call ticket" "read call ticket" ,CHOICE-INTERACT 60>)>
  <COND (<IN? ,SN-DRAWER-PROP ,SN-DRAWER>
         <CHOICE "station.annex.drawer.take" "Free the call ticket from the catch" "take call ticket" ,CHOICE-INTERACT 65>)>
  <CHOICE "station.annex.drawer.south" "Go to Date Press" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.drawer.east" "Go to Model Cabinet" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-RAILMAP>
  <CHOICE "station.annex.railmap.examine" "Examine the rail map" "examine rail map" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.railmap.act" "Touch the rail map" "touch rail map" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.railmap.west" "Go to Shelf of Cancelled Calls" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.railmap.east" "Go to Appeals Table" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.railmap.north" "Go to Heater Manifold" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-CHAIRS>
  <CHOICE "station.annex.chairs.examine" "Examine the appeal bench" "examine appeal bench" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.chairs.act" "Look under the appeal bench" "look under appeal bench" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.chairs.west" "Go to Model Cabinet" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.chairs.south" "Go to Recorder's Alcove" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-MIC>
  <CHOICE "station.annex.mic.examine" "Examine the voice tube" "examine voice tube" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.mic.act" "Listen to the voice tube" "listen to voice tube" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.mic.north" "Go to Appeals Table" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.mic.east" "Go to Exhibit Shelf" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.mic.west" "Go to Transfer Archive" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-TAGS>
  <CHOICE "station.annex.tags.examine" "Examine the exhibit tag" "examine exhibit tag" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.tags.act" "Read the exhibit tag" "read exhibit tag" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.tags.west" "Go to Recorder's Alcove" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.tags.south" "Go to Appeals Desk" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-REGISTER>
  <CHOICE "station.annex.register.examine" "Examine the identity wheel" "examine identity wheel" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.register.act" "Turn the identity wheel" "turn identity wheel" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.register.north" "Go to Exhibit Shelf" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.register.west" "Go to Porter's Hatch" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.register.east" "Go to Old Call Box" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-RADIANT>
  <CHOICE "station.annex.radiant.examine" "Examine the heater manifold" "examine heater manifold" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.radiant.act" "Touch the heater manifold" "touch heater manifold" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.radiant.east" "Go to Runoff Walk" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.radiant.north" "Go to Heater Sump" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.radiant.south" "Go to Model Cabinet" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-SALT>
  <CHOICE "station.annex.salt.examine" "Examine the blue scoop" "examine blue scoop" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.salt.act" "Turn the blue scoop" "turn blue scoop" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.salt.west" "Go to Heater Manifold" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.salt.south" "Go to Warming Screen" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-LOUVER>
  <CHOICE "station.annex.louver.examine" "Examine the room louver" "examine room louver" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.louver.act" "Open the room louver" "open room louver" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.louver.north" "Go to Runoff Walk" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.louver.west" "Go to Thermal Inspection Bay" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-HEAT>
  <CHOICE "station.annex.heat.examine" "Examine the thermal mirror" "examine thermal mirror" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.heat.act" "Turn the thermal mirror" "turn thermal mirror" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.heat.east" "Go to Warming Screen" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.heat.south" "Go to Emergency Linen Store" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.heat.west" "Go to Low Water Cut" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-ROLL>
  <CHOICE "station.annex.roll.examine" "Examine the blanket roll" "examine blanket roll" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.roll.act" "Open the blanket roll" "open blanket roll" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.roll.north" "Go to Thermal Inspection Bay" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.roll.east" "Go to Wash Closet" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-SOCKS>
  <CHOICE "station.annex.socks.examine" "Examine the drying sock" "examine drying sock" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.socks.act" "Touch the drying sock" "touch drying sock" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.socks.west" "Go to Emergency Linen Store" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.socks.east" "Go to First Aid Wash" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-BASIN>
  <CHOICE "station.annex.basin.examine" "Examine the wash basin" "examine wash basin" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.basin.act" "Rub the wash basin" "rub wash basin" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.basin.west" "Go to Wash Closet" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.basin.south" "Go to Low Water Cut" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.basin.north" "Go to Old Call Box" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-BYPASS>
  <CHOICE "station.annex.bypass.examine" "Examine the bypass hatch" "examine bypass hatch" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.bypass.act" "Open the bypass hatch" "open bypass hatch" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.bypass.north" "Go to First Aid Wash" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.bypass.east" "Go to Thermal Inspection Bay" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (,SN-BYPASS-OPEN <CHOICE "station.annex.bypass.nw" "Go to Freight Ramp" "nw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>)
 (<EQUAL? ,HERE ,SN-RING>
  <CHOICE "station.annex.ring.examine" "Examine the signal handle" "examine signal handle" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.ring.act" "Pull the signal handle" "pull signal handle" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.ring.north" "Go to Double-Route Box" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.ring.west" "Go to Appeals Desk" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.ring.south" "Go to First Aid Wash" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-PANEL>
  <CHOICE "station.annex.panel.examine" "Examine the blue plug" "examine blue plug" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.panel.act" "Pull the blue plug" "pull blue plug" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.panel.south" "Go to Old Call Box" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.panel.east" "Go to Pitched Glass" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.panel.west" "Go to Second Shift Window" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-CRYSTAL>
  <CHOICE "station.annex.crystal.examine" "Examine the glass resonator" "examine glass resonator" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.crystal.act" "Listen to the glass resonator" "listen to glass resonator" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.crystal.west" "Go to Double-Route Box" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.crystal.south" "Go to Recorder Walk" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.crystal.east" "Go to Marker Rail" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-REWIND>
  <CHOICE "station.annex.rewind.examine" "Examine the loop roller" "examine loop roller" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.rewind.act" "Turn the loop roller" "turn loop roller" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.rewind.north" "Go to Pitched Glass" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.rewind.east" "Go to Voice Duct" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-DUCK>
  <CHOICE "station.annex.duck.examine" "Examine the red mouthpiece" "examine red mouthpiece" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.duck.act" "Listen to the red mouthpiece" "listen to red mouthpiece" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.duck.west" "Go to Recorder Walk" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.duck.north" "Go to Marker Rail" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-CODING>
  <CHOICE "station.annex.coding.examine" "Examine the coded marker" "examine coded marker" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.coding.act" "Read the coded marker" "read coded marker" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.coding.south" "Go to Voice Duct" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.coding.east" "Go to Change Pocket" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.coding.west" "Go to Pitched Glass" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-BOXED>
  <CHOICE "station.annex.boxed.examine" "Examine the station coin" "examine station coin" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.boxed.act" "Rub the station coin" "rub station coin" ,CHOICE-INTERACT 60>
  <COND (<AND ,LOOP-OBSERVED <NOT ,SN-COIN-CADENCE>>
         <CHOICE "station.annex.boxed.listen" "Listen to the coin's return signal" "listen to station coin" ,CHOICE-INTERACT 65>)>
  <CHOICE "station.annex.boxed.west" "Go to Marker Rail" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.boxed.south" "Go to Old Signal Room" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-CURRENT>
  <CHOICE "station.annex.current.examine" "Examine the answer key" "examine answer key" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.current.act" "Push the answer key" "push answer key" ,CHOICE-INTERACT 60>
  <COND (<AND ,SN-ANSWERED ,SN-COIN-CADENCE <NOT ,SN-SECOND-ANSWER>>
         <CHOICE "station.annex.current.tap" "Answer in the coin's rhythm" "knock on answer key" ,CHOICE-INTERACT 65>)>
  <CHOICE "station.annex.current.north" "Go to Change Pocket" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.current.south" "Go to Upper Return" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.current.east" "Go to Above the Old Berth" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-WINDOW>
  <CHOICE "station.annex.window.examine" "Examine the window catch" "examine window catch" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.window.act" "Pull the window catch" "pull window catch" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.window.south" "Go to Staff Room" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.window.north" "Go to Relief Nook" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.window.east" "Go to Double-Route Box" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.window.west" "Go to Relief Desk" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-STOOL>
  <CHOICE "station.annex.stool.examine" "Examine the rotating stool" "examine rotating stool" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.stool.act" "Turn the rotating stool" "turn rotating stool" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.stool.south" "Go to Second Shift Window" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.stool.west" "Go to Uniform Cupboard" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.stool.ne" "Go to Footbridge Seat" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-BADGE>
  <CHOICE "station.annex.badge.examine" "Examine the relief badge" "examine relief badge" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.badge.act" "Read the relief badge" "read relief badge" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.badge.east" "Go to Relief Nook" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.badge.north" "Go to Rest Alcove" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-BED>
  <CHOICE "station.annex.bed.examine" "Examine the linen strap" "examine linen strap" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.bed.act" "Pull the linen strap" "pull linen strap" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.bed.south" "Go to Uniform Cupboard" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.bed.east" "Go to Relief Desk" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.bed.north" "Go to Upper Return" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-DRAWER2>
  <CHOICE "station.annex.drawer2.examine" "Examine the shift tally" "examine shift tally" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.drawer2.act" "Read the shift tally" "read shift tally" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.drawer2.west" "Go to Rest Alcove" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.drawer2.north" "Go to Back Office Kitchen" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.drawer2.east" "Go to Second Shift Window" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-TRAY2>
  <CHOICE "station.annex.tray2.examine" "Examine the milk jug" "examine milk jug" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.tray2.act" "Touch the milk jug" "touch milk jug" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.tray2.south" "Go to Relief Desk" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.tray2.west" "Go to Upper Wash" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-WATERCASE>
  <CHOICE "station.annex.watercase.examine" "Examine the insulated bottle" "examine insulated bottle" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.watercase.act" "Turn the insulated bottle" "turn insulated bottle" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.watercase.east" "Go to Back Office Kitchen" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.watercase.north" "Go to Footbridge Seat" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-STEPSLIP>
  <CHOICE "station.annex.stepslip.examine" "Examine the brass footboard" "examine brass footboard" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.stepslip.act" "Look under the brass footboard" "look under brass footboard" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.stepslip.south" "Go to Upper Wash" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.stepslip.west" "Go to Watch Platform" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.stepslip.sw" "Go to Relief Nook" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-CHECKCOAT>
  <CHOICE "station.annex.checkcoat.examine" "Examine the watch plate" "examine watch plate" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.checkcoat.act" "Push the watch plate" "push watch plate" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.checkcoat.east" "Go to Footbridge Seat" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.checkcoat.south" "Go to Above the Old Berth" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.checkcoat.west" "Go to Transfer Desk" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-BOOTMARKS>
  <CHOICE "station.annex.bootmarks.examine" "Examine the tread sheet" "examine tread sheet" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.bootmarks.act" "Read the tread sheet" "read tread sheet" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.bootmarks.east" "Go to Unsent Post" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.bootmarks.north" "Go to Old Signal Room" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.bootmarks.south" "Go to Rest Alcove" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-MAIL>
  <CHOICE "station.annex.mail.examine" "Examine the return envelope" "examine return envelope" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.mail.act" "Open the return envelope" "open return envelope" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.mail.west" "Go to Upper Return" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.mail.east" "Go to Warrant Branch" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.mail.north" "Go to Ice Window" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-SLOT>
  <CHOICE "station.annex.slot.examine" "Examine the warrant slot" "examine warrant slot" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.slot.act" "Look behind the warrant slot" "look behind warrant slot" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.slot.west" "Go to Unsent Post" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.slot.north" "Go to Glass Timetable" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-FILM>
  <CHOICE "station.annex.film.examine" "Examine the timetable glass" "examine timetable glass" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.film.act" "Look behind the timetable glass" "look behind timetable glass" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.film.south" "Go to Warrant Branch" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.film.west" "Go to Old Platform Notch" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-RIM>
  <CHOICE "station.annex.rim.examine" "Examine the edge rim" "examine edge rim" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.rim.act" "Touch the edge rim" "touch edge rim" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.rim.east" "Go to Glass Timetable" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.rim.north" "Go to Counterweight Check" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.rim.ne" "Go to Above the Old Berth" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-CHAINRISE>
  <CHOICE "station.annex.chainrise.examine" "Examine the chain fork" "examine chain fork" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.chainrise.act" "Pull the chain fork" "pull chain fork" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.chainrise.south" "Go to Old Platform Notch" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.chainrise.east" "Go to Ice Window" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-RISERVIEW>
  <CHOICE "station.annex.riserview.examine" "Examine the condensation lens" "examine condensation lens" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.riserview.act" "Rub the condensation lens" "rub condensation lens" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.riserview.west" "Go to Counterweight Check" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.riserview.north" "Go to Transfer Desk" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.riserview.south" "Go to Unsent Post" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-SLIPKEEPER>
  <CHOICE "station.annex.slipkeeper.examine" "Examine the carbon presser" "examine carbon presser" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.slipkeeper.act" "Push the carbon presser" "push carbon presser" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.slipkeeper.south" "Go to Ice Window" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.slipkeeper.west" "Go to Above the Old Berth" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.slipkeeper.east" "Go to Watch Platform" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-VIEW>
  <CHOICE "station.annex.view.examine" "Examine the handrail tablet" "examine handrail tablet" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.view.act" "Read the handrail tablet" "read handrail tablet" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.view.east" "Go to Transfer Desk" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.view.west" "Go to Old Signal Room" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.view.north" "Go to Watch Platform" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.view.sw" "Go to Old Platform Notch" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>
 <RFALSE>>


<ROUTINE SN-OUTER-SHUTTER-F ()
 <COND (<VERB? EXAMINE LOOK-BEHIND>
        <TELL "A plate of frost on the outside. The inspection drum counts its movement, but the spring that pulls it clear is under the ice." CR>)
       (<VERB? OPEN PUSH MOVE>
        <TELL "You lift it the thickness of a fingernail and the wind presses it down again. The rail station is open from inside, not from the apron tonight." CR>)
       (<VERB? LISTEN KNOCK>
        <TELL "It answers with one thin tap, not the measured double note from the lower platform." CR>)>>

;"Reader-facing suggestions, kept with the book rules they call."
; The experiment belongs to the parser; these cards only describe intentions.
<ROUTINE SUGGEST-ACTIONS ()
 <SN-ANNEX-CHOICES>
 <COND (<EQUAL? ,HERE ,TICKET-HALL> <CHOICE "station.annex.notice.enter" "Enter Closed Entrance" "up" ,CHOICE-INVESTIGATE 83> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,STAFF-ROOM> <CHOICE "station.annex.window.enter" "Enter Second Shift Window" "north" ,CHOICE-INVESTIGATE 83> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,GAUGE-ROOM> <CHOICE "station.annex.grate.enter" "Enter Acoustic Walk" "east" ,CHOICE-INVESTIGATE 83> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,LOWER-PLATFORM> <CHOICE "station.annex.coatwire.enter" "Enter Ice Bridge" "west" ,CHOICE-INVESTIGATE 83> <CHOICE-DETAILS "group" "move">)>
 <COND (<IN? ,TEST-PUCK ,HERE>
  <CHOICE "station.take-puck" "Take the ceramic puck" "take puck" ,CHOICE-PROGRESS 100>
  <CHOICE "station.inspect-puck" "Check the ceramic puck's markings" "examine puck" ,CHOICE-INVESTIGATE 65>)>
 <COND (<EQUAL? ,HERE ,TICKET-HALL>
  <CHOICE "station.clock-listen" "Listen to the clock skip a beat" "listen" ,CHOICE-INTERACT 60>
  <CHOICE "station.clock" "Watch the second hand cross zero" "examine clock" ,CHOICE-INVESTIGATE 95>
  <CHOICE "station.staff" "Check the staff room" "west" ,CHOICE-PROGRESS 90>
  <CHOICE-DETAILS "group" "move">
  <CHOICE "station.gauge" "Enter the gauge room" "east" ,CHOICE-PROGRESS 85>
  <CHOICE-DETAILS "group" "move">
  <CHOICE "station.platform" "Go out onto the platform" "north" ,CHOICE-PROGRESS 80>
  <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,STAFF-ROOM>
   <CHOICE "station.log" "Read the night operator's log" "read logbook" ,CHOICE-INVESTIGATE 95>
   <CHOICE "station.tap" "Listen to the staff-room tap" "listen to tap" ,CHOICE-INTERACT 55>
   <CHOICE "station.cups" "Look at the two rinsed cups" "examine cups" ,CHOICE-INVESTIGATE 60>
   <CHOICE "station.staff-back" "Return to the ticket hall" "east" ,CHOICE-RETURN 75>
   <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,GAUGE-ROOM>
   <CHOICE "station.cradle-tap" "Tap the cradle and watch the readout" "knock on cradle" ,CHOICE-INTERACT 55>
   <CHOICE "station.cradle" "Examine the receiver cradle" "examine cradle" ,CHOICE-INVESTIGATE 70>
   <COND (<IN? ,TEST-PUCK ,WINNER>
     <CHOICE "station.seat" "Seat the ceramic puck in the cradle" "put puck in cradle" ,CHOICE-PROGRESS 100>)
    (<IN? ,TEST-PUCK ,RECEIVER-CRADLE>
     <CHOICE "station.test" "Run the return comparison" "push stud" ,CHOICE-PROGRESS 100>
     <CHOICE "station.recover" "Lift the puck out of the cradle" "take puck" ,CHOICE-INVESTIGATE 55>)>
   <CHOICE "station.gauge-back" "Return to the ticket hall" "west" ,CHOICE-RETURN 75>
   <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,LOWER-PLATFORM>
   <CHOICE "station.read-rescue" "Find out what a rescue would change" "examine switch" ,CHOICE-INVESTIGATE 90>
   <CHOICE "station.read-latch" "Find out what quarantine would do" "examine latch" ,CHOICE-INVESTIGATE 85>
   <CHOICE "station.call" "Call down the tunnel" "talk to train" ,CHOICE-INTERACT 65>
   <CHOICE "station.track" "Kneel and lay a hand on the warm rail" "touch track" ,CHOICE-INVESTIGATE 70>
   <COND (,LOOP-OBSERVED
    <CHOICE "station.rescue" "Register an emergency stop for the train" "push switch" ,CHOICE-PROGRESS 100>
    <CHOICE "station.quarantine" "Close the berth and warn the driver through the rail" "push latch" ,CHOICE-PROGRESS 99>)>
   <CHOICE "station.platform-back" "Return to the ticket hall" "south" ,CHOICE-RETURN 75>
   <CHOICE-DETAILS "group" "move">)>>

;"The relief line. The sled moves its load; heat follows the actual brick.
  Both clocks run out of earshot. Neither is a deadline for the berth."
<GLOBAL SN-SLED-MOTION 0>
<GLOBAL SN-SLED-DIVERTED <>>
<GLOBAL SN-BUFFER-SET <>>
<GLOBAL SN-BRICK-WARM <>>
<GLOBAL SN-BRICK-HEAT 0>

<ROUTINE SN-BRICK-ON-BENCH ()
 <AND ,SN-BRICK-WARM
      <OR <IN? ,SN-WARM-BRICK ,SN-SERVICE-BENCH>
          <AND <IN? ,SN-WARM-BRICK ,SN-WARM-SLEEVE>
               <IN? ,SN-WARM-SLEEVE ,SN-SERVICE-BENCH>>>>>

<ROUTINE SN-SERVICE-LAUNCH-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "A service brake lever holds the narrow supply rail.">
        <COND (<IN? ,SN-SERVICE-SLED ,HERE> <TELL " A relief sled rests at its feet.">)>
        <TELL " The warming room is west, a deep slit in the wall opens east, and the stair north runs up to Stretcher Bay." CR>
        <RTRUE>)>>

<ROUTINE SN-SERVICE-RECEIVE-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "There is a receiving bench at the height of a child's knee. The leather buffer ">
        <COND (,SN-BUFFER-SET <TELL "leans into the rail, within reach of " THE ,SN-SERVICE-CHAIN ".">)
              (T <TELL "is pulled clear of the rail, beside " THE ,SN-SERVICE-CHAIN ".">)>
        <COND (<IN? ,SN-SERVICE-SLED ,HERE> <TELL " The relief sled is resting against the buffer.">)>
        <TELL " Light leaks down from Porter's Hatch to the north; the Echo Trench is west." CR>
        <RTRUE>)>>

<ROUTINE SN-SLED-AUDIBLE? ()
 <EQUAL? ,HERE ,SN-SERVICE-LAUNCH ,SN-SERVICE-TRENCH ,SN-SERVICE-RECEIVE>>

<ROUTINE I-SN-RELIEF-SLED ()
 <COND (<EQUAL? ,SN-SLED-MOTION 1>
        <MOVE ,SN-SERVICE-SLED ,SN-SERVICE-TRENCH>
        <SETG SN-SLED-MOTION 2>
        <QUEUE I-SN-RELIEF-SLED 2>
        <COND (<SN-SLED-AUDIBLE?> <TELL CR "The wheels speak in pairs past the slit. The second pair has the little limp of a bent rim." CR> <RTRUE>)>)
       (<EQUAL? ,SN-SLED-MOTION 2>
        <COND (,SN-BUFFER-SET
               <MOVE ,SN-SERVICE-SLED ,SN-SERVICE-RECEIVE>
               <FSET ,SN-SERVICE-SLED ,OPENBIT> <SETG SN-SLED-MOTION 0>
               <DISABLE <INT I-SN-RELIEF-SLED>>
               <COND (<SN-SLED-AUDIBLE?>
                      <TELL CR "Leather takes the sound of the wheels one pair at a time. The sled is at the receiving end." CR>
                      <RTRUE>)>)
              (T <SETG SN-SLED-MOTION 3> <SETG SN-SLED-DIVERTED T>
                 <QUEUE I-SN-RELIEF-SLED 2>
                 <COND (<SN-SLED-AUDIBLE?>
                        <TELL CR "The wheels clatter past the open catch and drop onto the lower return rail." CR>
                        <RTRUE>)>)>)
       (<EQUAL? ,SN-SLED-MOTION 3>
        <MOVE ,SN-SERVICE-SLED ,SN-SERVICE-LAUNCH>
        <FSET ,SN-SERVICE-SLED ,OPENBIT> <SETG SN-SLED-MOTION 0>
        <DISABLE <INT I-SN-RELIEF-SLED>>
        <COND (<SN-SLED-AUDIBLE?>
               <TELL CR "The bent rim knocks once more, then stops. The relief sled is home again." CR>
               <RTRUE>)>)
       (T <DISABLE <INT I-SN-RELIEF-SLED>>)>
 <RFALSE>>

<ROUTINE SN-SERVICE-LEVER-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The engraved arrow points from this brake to the receiving buffer. A footnote was scratched in by hand: NO BUFFER, NO STOP. THE LOWER RAIL BRINGS IT BACK." CR>)
       (<VERB? RUB>
        <TELL "The bronze has the deep polish of somebody who didn't wait for gloves." CR>)
       (<VERB? MOVE PUSH>
        <COND (<NOT <EQUAL? ,SN-SLED-MOTION 0>> <TELL "You keep your hand off the lever while the sled is rolling." CR> <RTRUE>)>
        <COND (<NOT <IN? ,SN-SERVICE-SLED ,HERE>>
               <TELL "The brake can only release a sled from this end. The return chain is at the receiving end." CR>)
              (T <SETG SN-SLED-MOTION 1> <SETG SN-SLED-DIVERTED <>>
                 <FCLEAR ,SN-SERVICE-SLED ,OPENBIT>
                 <ENABLE <QUEUE I-SN-RELIEF-SLED 2>>
                 <TELL "You lift the brake. The first wheels slip past your boot; the rail carries the sled east, towards the slit." CR>)>)>>

<ROUTINE SN-SERVICE-SLED-F ()
 <COND (<AND <EQUAL? ,PRSI ,SN-SERVICE-SLED> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,SN-SLED-MOTION 0>> <TELL "You keep your hands off the load while the sled is moving." CR>)
              (<NOT <EQUAL? ,PRSO ,SN-WARM-BRICK ,SN-WARM-SLEEVE>>
               <TELL "The low cleats hold a brick or its flannel sleeve. " CTHE ,PRSO " would ride loose." CR>)
              (<FIRST? ,SN-SERVICE-SLED> <TELL "There is room for one parcel between the cleats, not two." CR>)
              (<HELD? ,PRSO> <MOVE ,PRSO ,SN-SERVICE-SLED>
               <TELL "You set " THE ,PRSO " between the low cleats. It cannot ride up as the sled rounds the return." CR>)
              (T <TELL "You need the parcel in hand to get it between both cleats." CR>)>)
       (<EQUAL? ,PRSI ,SN-SERVICE-SLED> <RFALSE>)
       (<VERB? EXAMINE SEARCH LOOK-INSIDE LOOK-ON>
        <COND (<EQUAL? ,SN-SLED-MOTION 0>
               <TELL "Not much more than two cleats and four wheels; the near rim is bent.">
               <COND (<FIRST? ,SN-SERVICE-SLED> <TELL " Between the cleats: " THE <FIRST? ,SN-SERVICE-SLED> ".">)
                     (T <TELL " There is nothing between the cleats.">)>
               <CRLF>)
              (T <TELL "The near wheel wobbles on the beat. You'd have to wait for the sled to stop to look into it." CR>)>)
       (<VERB? LOOK-UNDER>
        <TELL "A second rail runs just below the first. That is how the sled can go past the receiving bay and still come back." CR>)
       (<VERB? BOARD TAKE>
        <TELL "Only a small parcel fits between those cleats. Leave the wheels on the rail." CR>)>>

<ROUTINE SN-SERVICE-BOARD-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "Marks on the travel board: LOAD, OUT, CATCH, and RETURN. The pointer reads ">
        <COND (<EQUAL? ,SN-SLED-MOTION 1 2> <TELL "OUT">)
              (<EQUAL? ,SN-SLED-MOTION 3> <TELL "RETURN">)
              (<IN? ,SN-SERVICE-SLED ,SN-SERVICE-RECEIVE> <TELL "CATCH">)
              (T <TELL "LOAD">)>
        <TELL ".">
        <COND (<AND ,SN-SLED-DIVERTED <EQUAL? ,SN-SLED-MOTION 0>>
               <TELL " The chalk smudge under RETURN did not rub off when the sled came home.">)>
        <CRLF>)
       (<VERB? RUB>
        <TELL "The pointer gives under your finger and springs back. It reads the rail; moving it won't move the sled." CR>)
       (<VERB? LISTEN>
        <COND (<EQUAL? ,SN-SLED-MOTION 0> <TELL "The quiet lets you hear your own cuffs against the stone." CR>)
              (T <TELL "A faint double tick comes back from the far end of the rail, one wheel a little slower than the other." CR>)>)>>

<ROUTINE SN-SERVICE-BUFFER-F ()
 <COND (<VERB? EXAMINE>
        <TELL "A padded block with a stop pin. Inward, it catches the sled. Outward, it lets the wheels take the lower return rail." CR>)
       (<VERB? RUB>
        <COND (,SN-BUFFER-SET <TELL "You can feel the raised seam facing the rail." CR>)
              (T <TELL "The leather has been folded away from the rail. A cold screw head presses into your palm." CR>)>)
       (<VERB? PUSH CLOSE>
        <COND (,SN-BUFFER-SET <TELL "The stop pin is already seated." CR>)
              (T <SETG SN-BUFFER-SET T>
                 <TELL "You press the block in until the pin drops. The seam of the leather is now the first thing the wheels will meet." CR>)>)
       (<VERB? MOVE OPEN>
        <COND (<IN? ,SN-SERVICE-SLED ,HERE> <TELL "The sled's weight is on the block. Pull the return chain before moving it out of the way." CR>)
              (,SN-BUFFER-SET <SETG SN-BUFFER-SET <>>
               <TELL "You fold the leather block clear. The rail runs straight down to the return." CR>)
              (T <TELL "The block is already folded clear." CR>)>)>>

<ROUTINE SN-SERVICE-CHAIN-F ()
 <COND (<VERB? EXAMINE>
        <TELL "A short return chain, clipped to the latch that drops the standing sled to the lower rail." CR>)
       (<VERB? MOVE PUSH>
        <COND (<NOT <IN? ,SN-SERVICE-SLED ,HERE>>
               <TELL "A hollow click. There is no sled bearing down on the latch." CR>)
              (T <MOVE ,SN-SERVICE-SLED ,SN-SERVICE-TRENCH>
                 <FCLEAR ,SN-SERVICE-SLED ,OPENBIT>
                 <SETG SN-SLED-MOTION 3>
                 <ENABLE <QUEUE I-SN-RELIEF-SLED 2>>
                 <TELL "The chain lifts the latch. The sled sinks by a wheel's width and rolls away in the dark." CR>)>)>>

;"Thermal budget advances only for a warmed brick off the hob.
  An exposed brick cools faster; rewrapping cannot restore spent heat."
<ROUTINE I-SN-BRICK-TEMPERATURE ()
 <COND (<IN? ,SN-WARM-BRICK ,SN-WARM-HOB>
        <DISABLE <INT I-SN-BRICK-TEMPERATURE>>
        <SETG SN-BRICK-WARM T> <SETG SN-BRICK-HEAT 90>
        <COND (<EQUAL? ,HERE ,SN-SERVICE-WARM>
               <TELL CR "Condensation dries in a pale ring around the brick. The hob has warmed it through." CR>
               <RTRUE>)>)
       (,SN-BRICK-WARM
        <COND (<IN? ,SN-WARM-BRICK ,SN-WARM-SLEEVE>
               <SETG SN-BRICK-HEAT <- ,SN-BRICK-HEAT 1>>)
              (T <SETG SN-BRICK-HEAT <- ,SN-BRICK-HEAT 25>>)>
        <COND (<G? ,SN-BRICK-HEAT 0> <QUEUE I-SN-BRICK-TEMPERATURE 1>)
              (T <DISABLE <INT I-SN-BRICK-TEMPERATURE>>
                 <SETG SN-BRICK-WARM <>> <SETG SN-BRICK-HEAT 0>
                 <COND (<ACCESSIBLE? ,SN-WARM-BRICK>
                        <TELL CR "The brick has given up its last warmth. The hob can heat it through again." CR>
                        <RTRUE>)>)>)
       (T <DISABLE <INT I-SN-BRICK-TEMPERATURE>>)>
 <RFALSE>>

<ROUTINE SN-WARM-HOB-F ()
 <COND (<AND <EQUAL? ,PRSI ,SN-WARM-HOB> <VERB? PUT PUT-ON>>
        <COND (<EQUAL? ,PRSO ,SN-WARM-BRICK>
               <MOVE ,PRSO ,SN-WARM-HOB>
               <ENABLE <QUEUE I-SN-BRICK-TEMPERATURE 2>>
               <TELL "You slide the brick onto the hob. A thin line of moisture appears at its feet." CR>)
              (<EQUAL? ,PRSO ,SN-WARM-SLEEVE>
               <TELL "The pipe is hot enough to singe flannel. The cloth would only scorch on the bare hob." CR>)
              (T <TELL "The tiny hob was made to hold the brick up clear of the pipe." CR>)>)
       (<EQUAL? ,PRSI ,SN-WARM-HOB> <RFALSE>)
       (<VERB? EXAMINE RUB>
        <TELL "A warmer patch in the hob is the size of the wicker feet. A work card clipped to the pipe reads: HEAT THE BRICK FIRST. SLIP THE FLANNEL ON LAST." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "The pipe comes in from the old ward and leaves for the main station. It was somebody's answer to always running out of blankets." CR>)>>

<ROUTINE SN-WARM-BRICK-F ()
 <COND (<EQUAL? ,PRSI ,SN-WARM-BRICK> <RFALSE>)
       (<VERB? TAKE>
        <COND (<OR <IN? ,SN-WARM-BRICK ,SN-WARM-HOB> <IN? ,SN-WARM-BRICK ,SN-WARM-SLEEVE>>
               <COND (<ITAKE>
                      <COND (,SN-BRICK-WARM
                             <ENABLE <QUEUE I-SN-BRICK-TEMPERATURE 1>>
                             <TELL "You lift the brick by the wicker feet. The heat comes through to the back of your knuckles." CR>)
                            (T <DISABLE <INT I-SN-BRICK-TEMPERATURE>>
                               <TELL "You lift the brick. The wicker is still cold." CR>)>)>
               <RTRUE>)>)
       (<VERB? EXAMINE RUB>
        <COND (,SN-BRICK-WARM <TELL "Warmth moves through the brick to the heel of your hand." CR>)
              (T <TELL "The brick is cold all the way through. The wicker feet once kept it from burning somebody's knees." CR>)>)
       (<VERB? LOOK-UNDER>
        <TELL "Wicker leaves a space beneath it, wide enough to keep the hot face away from skin." CR>)>>

<ROUTINE SN-WARM-SLEEVE-F ()
 <COND (<AND <EQUAL? ,PRSI ,SN-WARM-SLEEVE> <VERB? PUT PUT-ON>>
        <COND (<EQUAL? ,PRSO ,SN-WARM-BRICK>
               <MOVE ,PRSO ,SN-WARM-SLEEVE>
               <COND (,SN-BRICK-WARM <TELL "You feed the brick into the flannel. A flat warmth remains, rather than the sharp heat against your knuckles." CR>)
                     (T <TELL "The cold brick fits. The flannel would keep in warmth if it had any to keep." CR>)>)
              (T <TELL "The heavy stitching is sized for the small heater brick, not loose things." CR>)>)
       (<EQUAL? ,PRSI ,SN-WARM-SLEEVE> <RFALSE>)
       (<VERB? EXAMINE LOOK-INSIDE>
        <TELL "A red flannel sleeve, stitched twice at the corners. A blue thread under the hem is doing the work the others gave up.">
        <COND (<IN? ,SN-WARM-BRICK ,SN-WARM-SLEEVE> <TELL " The small brick fits end to end.">)
              (T <TELL " It is empty.">)>
        <CRLF>)
       (<VERB? OPEN CLOSE>
        <TELL "It's a sleeve with an open cuff, not a bag that closes." CR>)
       (<VERB? RUB>
        <COND (<AND ,SN-BRICK-WARM <IN? ,SN-WARM-BRICK ,SN-WARM-SLEEVE>>
               <TELL "Through the wool the warmth feels as even as a hand." CR>)
              (T <TELL "Two layers of flannel, soft as old cuffs." CR>)>)>>

<ROUTINE SN-SERVICE-BENCH-F ()
 <COND (<AND <EQUAL? ,PRSI ,SN-SERVICE-BENCH> <VERB? PUT PUT-ON>>
        <COND (<NOT <HELD? ,PRSO>> <TELL "Take it in hand before you put it on the bench." CR>)
              (T <MOVE ,PRSO ,SN-SERVICE-BENCH>
                 <COND (<SN-BRICK-ON-BENCH>
                        <TELL "You leave the heat in the hollow at the good end of the bench. A small pair of knees would fit there." CR>)
                       (T <TELL "You leave " THE ,PRSO " on the quilted bench." CR>)>)>)
       (<EQUAL? ,PRSI ,SN-SERVICE-BENCH> <RFALSE>)
       (<VERB? LOOK-UNDER>
        <TELL "No regulation bolts. Just four little chocks someone could remove to drag it where a patient needed it." CR>)
       (<VERB? EXAMINE RUB SEARCH LOOK-ON>
        <TELL "There is a hollow in the quilt at the good end.">
        <COND (<SN-BRICK-ON-BENCH> <TELL " It holds heat now.">)
              (<FIRST? ,SN-SERVICE-BENCH> <TELL " Resting there: " THE <FIRST? ,SN-SERVICE-BENCH> ".">)
              (T <TELL " There is nothing in it.">)>
        <CRLF>)>>

;"Calder's round is finite. The worker walks her side of the glass while the
  player is elsewhere, but only someone in the adjoining rooms can hear it."
<GLOBAL SN-GLASS-PHASE 0>
<GLOBAL SN-GLASS-MEASURED <>>
<GLOBAL SN-WEDGE-SEATED <>>

<ROUTINE SN-GLASS-WITNESS? ()
 <EQUAL? ,HERE ,SN-GLASS-LANDING ,SN-GLASS-WATCH ,SN-GLASS-PAINT
              ,SN-GLASS-BRIDGE ,SN-GLASS-TURN>>

<ROUTINE SN-GLASS-LANDING-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "A red work bell is screwed over a glazed door without a handle. ">
        <COND (<AND <IN? ,SN-CALDER ,HERE> <NOT <FSET? ,SN-CALDER ,INVISIBLE>>>
               <TELL "Calder is on the other side with a pencil tucked through her hair. ">)
              (T <TELL "The glass holds the reflection of an unattended stool. ">)>
        <TELL "A stair runs down to the kitchen, the Felt Locker is east, and Draught Walk is north." CR>
        <RTRUE>)>>

<ROUTINE SN-GLASS-WATCH-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "The test grille is no taller than a hand. Two little clips sit exactly between the finger marks on the glass. ">
        <COND (<IN? ,SN-CALDER ,HERE> <TELL "On the other side, Calder has an ear almost to the floor. ">)>
        <TELL "The landing is south, the Bell Cabinet is east, and Painted Marks is north." CR>
        <RTRUE>)>>

<ROUTINE SN-GLASS-TURN-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "A tall swing gate meets the floor at a toe-high safety notch. ">
        <COND (,SN-WEDGE-SEATED <TELL "A small rubber wedge holds it out of the way. ">)
              (<EQUAL? ,SN-GLASS-PHASE 3> <TELL "Calder is holding it back with one boot, on the far side of the glass. ">)
              (T <TELL "The spring pulls the leaf tight across the tread. ">)>
        <TELL "Painted Marks is southwest; the Felt Footbridge is south. The gate to the northeast opens toward Watch Platform, not the main berth." CR>
        <RTRUE>)>>

<ROUTINE SN-GLASS-RETURN ()
 <MOVE ,SN-CALDER ,SN-GLASS-LANDING>
 <SETG SN-GLASS-PHASE 0>
 <DISABLE <INT I-SN-GLASS-ROUND>>>

<ROUTINE I-SN-GLASS-ROUND ()
 <COND (<EQUAL? ,SN-GLASS-PHASE 1>
        <MOVE ,SN-CALDER ,SN-GLASS-WATCH>
        <SETG SN-GLASS-PHASE 2>
        <QUEUE I-SN-GLASS-ROUND 3>
        <COND (<EQUAL? ,HERE ,SN-GLASS-WATCH>
               <TELL CR "Two heel taps follow the glass. Calder stops opposite the test grille and crouches with one hand flat to the floor." CR>
               <RTRUE>)
              (<SN-GLASS-WITNESS?>
               <TELL CR "Two heel taps go along the panes, then stop somewhere near the test grille." CR>
               <RTRUE>)>)
       (<EQUAL? ,SN-GLASS-PHASE 2>
        <COND (<IN? ,SN-DRAUGHT-TAPE ,SN-DRAUGHT-GRILLE>
               <SETG SN-GLASS-MEASURED T> <SCORE-UPD 5>
               <MOVE ,SN-CALDER ,SN-GLASS-TURN>
               <SETG SN-GLASS-PHASE 3>
               <QUEUE I-SN-GLASS-ROUND 5>
               <COND (<EQUAL? ,HERE ,SN-GLASS-TURN>
                      <TELL CR "“There. The bottom one blows the wrong way.” Calder follows the draught to the crossover and holds back the gate with her boot. “Little notch. You've half a minute.”" CR>
                      <RTRUE>)
                     (<SN-GLASS-WITNESS?>
                      <TELL CR "“It pulls the wrong way at the bottom.” Calder's voice moves toward the crossover. You hear the slow pull of the spring." CR>
                      <RTRUE>)>)
              (T <SN-GLASS-RETURN>
                 <COND (<SN-GLASS-WITNESS?>
                        <TELL CR "Calder lays one palm against the bare grille. “Cold everywhere isn't a reading.” Her heels take her back to the landing." CR>
                        <RTRUE>)>)>)
       (<EQUAL? ,SN-GLASS-PHASE 3>
        <SN-GLASS-RETURN>
        <COND (<SN-GLASS-WITNESS?>
               <COND (,SN-WEDGE-SEATED <TELL CR "When Calder lifts her boot, the rubber takes the spring's weight without a sound. You hear her heels again, walking away." CR>)
                     (T <TELL CR "Calder has to lift her boot. The spring closes the gate so fast you feel the air it moves." CR>)>
               <RTRUE>)>)
       (T <DISABLE <INT I-SN-GLASS-ROUND>>)>
 <RFALSE>>

<ROUTINE SN-ROUND-CALL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Someone filed down the clapper, so the sound travels along the panes instead of through the station. Below it, a card says: TEST GRILLE, THEN CROSSOVER." CR>)
       (<VERB? RING PUSH KNOCK>
        <COND (<NOT ,LOOP-OBSERVED>
               <TELL "The bell touches glass and nothing on the far side stirs. Start with a real reading in the gauge room, not an echo." CR>)
              (<NOT <EQUAL? ,SN-GLASS-PHASE 0>>
               <TELL "Calder is already making her round. A second call won't shorten the walk." CR>)
              (,SN-WEDGE-SEATED <TELL "Calder leans over the empty mug on her side. “Gate's done. Let me finish this.”" CR>)
              (T <FCLEAR ,SN-CALDER ,INVISIBLE>
                 <SETG SN-GLASS-PHASE 1>
                 <ENABLE <QUEUE I-SN-GLASS-ROUND 3>>
                 <TELL "The bell barely moves. A woman on its other side reaches for a pencil. “Calder,” she says, fitting it through her hair. “If you're testing the draught, give me something I can see move.”" CR>)>)>>

<ROUTINE SN-CALDER-F ()
 <COND (<AND <EQUAL? ,PRSI ,SN-CALDER> <VERB? GIVE>>
        <TELL "Calder puts a hand up on the other side. The pane stays in the way." CR>)
       (<EQUAL? ,PRSI ,SN-CALDER> <RFALSE>)
       (<VERB? TELL HELLO>
        <COND (<EQUAL? ,SN-GLASS-PHASE 2>
               <COND (<IN? ,SN-DRAUGHT-TAPE ,SN-DRAUGHT-GRILLE>
                      <TELL "“Leave both ends where they are,” says Calder. “I need a reading at the height of a child, not just mine.”" CR>)
                     (T <TELL "“A forked ribbon, one end high and the other low. The clips are there already.”" CR>)>)
              (<EQUAL? ,SN-GLASS-PHASE 3>
               <COND (,SN-WEDGE-SEATED <TELL "“It'll hold,” says Calder. She tests the weight without taking her boot off." CR>)
                     (T <TELL "“The little notch by your feet,” says Calder. “A rubber wedge'll do it without a bang.”" CR>)>)
              (,SN-WEDGE-SEATED
               <TELL "“Nothing wrong with their ears,” says Calder. “We were just making too much noise with our door.”" CR>)
              (T <TELL "Calder taps the glass with the end of her pencil. “I can reach the spring from my side. Doesn't mean you should reach for it from yours.”" CR>)>)
       (<VERB? EXAMINE>
        <TELL "The glass cuts off her shadow. Her work coat has one cuff turned twice and the other three times." CR>)
       (<VERB? TAKE RUB ATTACK>
        <TELL "There is a pane between you, just thick enough to be warm on neither side." CR>)>>

<ROUTINE SN-GLASS-FELT-F ()
 <COND (<VERB? EXAMINE LOOK-UNDER>
        <TELL "The rolls are shorter than a door and longer than a boot. Under one is a patch of bare tin where the forked ribbon has left a faint grey line." CR>)
       (<VERB? RUB>
        <TELL "The felt leaves little black ropes on your fingertips, like rubbed-out pencil." CR>)>>

<ROUTINE SN-DRAUGHT-TAPE-F ()
 <COND (<EQUAL? ,PRSI ,SN-DRAUGHT-TAPE> <RFALSE>)
       (<VERB? EXAMINE RUB>
        <TELL "A felt ribbon with forked ends, one much longer. Each end is weighted by a thread of white wire. Clipped to a grille, the two ends would feel the air at different heights." CR>)
       (<VERB? LISTEN>
        <COND (<IN? ,SN-DRAUGHT-TAPE ,SN-DRAUGHT-GRILLE>
               <TELL "The higher end brushes the glass. The low end never makes a sound; it is being blown away from it." CR>)
              (T <TELL "Neither end makes a sound in your hand." CR>)>)>>

<ROUTINE SN-BELL-COMB-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "The wire keeps its own little shadows, the way a comb keeps hair. Somebody bent it down by hand to carry the work bell and not the station bell." CR>)
       (<VERB? LISTEN>
        <COND (<EQUAL? ,SN-GLASS-PHASE 0> <TELL "The porcelain is quiet enough to hear milk drip behind the wall." CR>)
              (T <TELL "A small tremor moves toward Draught Walk, through the comb rather than across the room." CR>)>)>>

<ROUTINE SN-DRAUGHT-GRILLE-F ()
 <COND (<AND <EQUAL? ,PRSI ,SN-DRAUGHT-GRILLE> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,SN-DRAUGHT-TAPE>>
               <TELL "The clips are spaced for a forked tape, not " THE ,PRSO ,PERIOD>)
              (<NOT <HELD? ,PRSO>> <TELL "Take the forked ribbon in hand before clipping it." CR>)
              (T <MOVE ,PRSO ,SN-DRAUGHT-GRILLE>
                 <TELL "You clip the forked ribbon to the test grille. Its high end lies flat. The long lower end blows back over your knuckles." CR>)>)
       (<EQUAL? ,PRSI ,SN-DRAUGHT-GRILLE> <RFALSE>)
       (<VERB? EXAMINE SEARCH LOOK-INSIDE LOOK-UNDER>
        <TELL "The lower clip is much newer. Grey felt has collected where a back draught would pinch it.">
        <COND (<IN? ,SN-DRAUGHT-TAPE ,SN-DRAUGHT-GRILLE>
               <TELL " The ribbon pulls two ways.">)>
        <COND (,SN-GLASS-MEASURED <TELL " Calder has pencilled a low arrow on the other side of the glass.">)>
        <CRLF>)
       (<VERB? OPEN CLOSE>
        <TELL "The passage takes air at both ends. The two clips can hold something light enough to show where it goes." CR>)>>

<ROUTINE SN-GLASS-PRINT-F ()
 <COND (<VERB? READ EXAMINE>
        <TELL "The high mark says HAT. The low mark just says HERE, in the height of the hand that painted it." CR>)
       (<VERB? RUB>
        <TELL "Your thumb finds a second line in the paint, where somebody rubbed out a higher mark and brought it down." CR>)>>

<ROUTINE SN-GLASS-HANDRAIL-F ()
 <COND (<VERB? EXAMINE LOOK-UNDER>
        <TELL "Someone used three different colours of thread. They all end at the place where a little hand could leave the rail without stepping into the spring gate." CR>)
       (<VERB? RUB>
        <TELL "It is warmer than the unwrapped stone, though nothing is heating it from inside." CR>)>>

<ROUTINE SN-GLASS-GATE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "It is made of two pieces of wood held by a spring too tall for you to reach. The lower notch is for a stop, not for a foot." CR>)
       (<VERB? OPEN MOVE PUSH CLOSE>
        <COND (,SN-WEDGE-SEATED <TELL "The rubber wedge takes the weight. Pull it out only when you're ready for the gate to close." CR>)
              (<EQUAL? ,SN-GLASS-PHASE 3> <TELL "Calder holds the gate just far enough to expose the safety notch. You don't need to fight the spring." CR>)
              (T <TELL "The spring flies back as soon as you let go. A worker on the far side can hold the gate still." CR>)>)>>

<ROUTINE SN-GLASS-NOTCH-F ()
 <COND (<AND <EQUAL? ,PRSI ,SN-GLASS-NOTCH> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,SN-GLASS-WEDGE>>
               <TELL "The mouth narrows below your fingers. A rubber wedge can bend into it; " THE ,PRSO " would jump back out." CR>)
              (,SN-WEDGE-SEATED <TELL "The wedge is already taking the weight." CR>)
              (<NOT <EQUAL? ,SN-GLASS-PHASE 3>>
               <TELL "You can feel the notch, but the gate's lower edge covers it. Ask for the glass round from the landing, and leave a real draught reading on the grille." CR>)
              (<NOT <HELD? ,PRSO>> <TELL "You need the rubber wedge in hand." CR>)
              (T <MOVE ,PRSO ,SN-GLASS-NOTCH>
                 <SETG SN-WEDGE-SEATED T>
                 <TELL "You thumb the rubber wedge into the notch. Calder shifts a little weight from her boot. The gate doesn't move. The tread is clear northeast to Watch Platform." CR>)>)
       (<EQUAL? ,PRSI ,SN-GLASS-NOTCH> <RFALSE>)
       (<VERB? EXAMINE SEARCH LOOK-INSIDE RUB>
        <COND (,SN-WEDGE-SEATED <TELL "The rubber bulges a little where it takes the spring's weight." CR>)
              (<EQUAL? ,SN-GLASS-PHASE 3> <TELL "The whole notch is open now, with a lip just within reach." CR>)
              (T <TELL "Only the lower lip of the notch is exposed. Painted rubber left a dark line underneath it." CR>)>)
       (<VERB? OPEN CLOSE>
        <TELL "It is a notch, not a door. The tall leaf swings across it." CR>)>>

<ROUTINE SN-GLASS-WEDGE-F ()
 <COND (<EQUAL? ,PRSI ,SN-GLASS-WEDGE> <RFALSE>)
       (<AND <IN? ,SN-GLASS-WEDGE ,SN-GLASS-NOTCH> <VERB? TAKE MOVE>>
        <COND (<ITAKE>
               <SETG SN-WEDGE-SEATED <>>
               <COND (<EQUAL? ,SN-GLASS-PHASE 3> <TELL "You take the wedge out again. Calder is still holding the spring with her boot." CR>)
                     (T <TELL "You ease out the wedge. The gate shuts as the rubber comes free. The old stair to the kitchen is still open." CR>)>)>
        <RTRUE>)
       (<VERB? EXAMINE RUB>
        <TELL "The wedge has a curve and a flat, so it can be pushed in low and still take weight without ringing against the frame." CR>)>>

;"A claim tag is visible evidence before it can be filed. Showing leaves
  it in hand; giving leaves the real tag on Venn's side of the record."
<SYNTAX SHOW OBJECT (HELD CARRIED HAVE) TO OBJECT (FIND ACTORBIT) (IN-ROOM) = V-SN-SHOW>

<GLOBAL SN-CLAIM-CHECKED <>>
<GLOBAL SN-CLAIM-OFFERED <>>
<GLOBAL SN-CLAIM-TAG-SHOWN <>>
<GLOBAL SN-CLAIM-PENDING <>>

<ROUTINE V-SN-SHOW ()
 <TELL "You hold up " THE ,PRSO ". " CTHE ,PRSI " offers no comment." CR>>

<ROUTINE SN-CLAIM-OFFICE-F (CONTEXT)
 <COND (<AND <EQUAL? .CONTEXT ,M-ENTER> ,LOOP-OBSERVED>
        <FCLEAR ,SN-CLAIM-PORTER ,INVISIBLE>
        <COND (<AND <NOT ,SN-CLAIM-OFFERED> <NOT ,SN-CLAIM-PENDING>>
               <SETG SN-CLAIM-PENDING T>
               <ENABLE <QUEUE I-SN-CLAIM-OFFER 2>>)>)
       (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "The glass bends over a claim cubby broad enough for two open hands. ">
        <COND (<FSET? ,SN-CLAIM-PORTER ,INVISIBLE>
               <TELL "It catches a rather pale copy of your face. ">)>
        <TELL "The Receipt Gallery is west, the oil bench south and Footstep Passage east." CR>
        <RTRUE>)>>

<ROUTINE SN-VENN-DESC (CONTEXT)
 <COND (<NOT <EQUAL? .CONTEXT ,M-OBJDESC>> <RFALSE>)
       (<IN? ,SN-CLAIM-TAG ,SN-CLAIM-CUBBY>
        <TELL "Venn has slid her pen behind her ear to find the two places a name would have gone. She leaves both untouched." CR>)
       (,SN-CLAIM-TAG-SHOWN
        <TELL "Venn waits with one hand flat and the other under the lip of the cubby." CR>)
       (<NOT <IN? ,SN-BOGIE-TWILL ,SN-CLAIM-PORTER>>
        <TELL "A porter with the name VENN pinned upside-down is counting the teeth on a receipt." CR>)>
 <COND (<IN? ,SN-BOGIE-TWILL ,SN-CLAIM-PORTER>
        <TELL "Venn draws a little blue thread through her cuff. Every time it catches, she stops and lets the fold go slack instead of pulling." CR>)>
 <RTRUE>>

<ROUTINE SN-CLAIM-INVITE ()
 <SETG SN-CLAIM-OFFERED T>
 <COND (,SN-CLAIM-PENDING <SETG SN-CLAIM-PENDING <>> <DISABLE <INT I-SN-CLAIM-OFFER>>)>
 <TELL "Venn puts a thumb over the word PIECES. “I'll enter the number. You don't have to tell me their names. If you've found a heel tag, hold up the back so I can see what it counted.”" CR>>

<ROUTINE I-SN-CLAIM-OFFER ()
 <SETG SN-CLAIM-PENDING <>>
 <DISABLE <INT I-SN-CLAIM-OFFER>>
 <COND (<EQUAL? ,HERE ,SN-CLAIM-OFFICE>
        <CRLF> <SN-CLAIM-INVITE> <RTRUE>)
       (T <SETG SN-CLAIM-OFFERED T> <RFALSE>)>>

<ROUTINE SN-CLAIM-PORTER-F ()
 <COND (<AND <EQUAL? ,PRSI ,SN-CLAIM-PORTER> <VERB? SN-SHOW GIVE>>
        <COND (<EQUAL? ,PRSO ,SN-BOGIE-TWILL>
               <COND (<NOT <HELD? ,PRSO>>
                      <TELL "Venn shows you her empty palm without drawing it closer." CR>)
                     (<VERB? SN-SHOW>
                      <TELL "Venn puts the frayed end of her cuff against the glass. “Same blue underneath. If you can spare that piece, I can turn this sleeve down again.”" CR>)
                     (T <MOVE ,PRSO ,SN-CLAIM-PORTER>
                        <TELL "Venn takes the twill through the hand slot. She lays the cross-stitched cuff flat beside it. “I can leave the other sleeve alone now.”" CR>)>)
              (<NOT <EQUAL? ,PRSO ,SN-CLAIM-TAG>>
               <TELL "Venn lifts her thumb just far enough to see that you haven't brought a heel tag. “Not up to me to turn that into paperwork.”" CR>)
              (<NOT <HELD? ,PRSO>>
               <TELL "Venn holds out an empty hand. You haven't got the heel tag in yours." CR>)
              (<VERB? SN-SHOW>
               <COND (,SN-CLAIM-CHECKED
                      <SETG SN-CLAIM-TAG-SHOWN T>
                      <TELL "Venn follows the little heel marks with her thumbnail on the glass. “Not two cases, then. Two sets of feet.” She clears the low part of the cubby. “Give it here if you want that entered. You can always take it back.”" CR>)
                     (T <TELL "“Still oily,” says Venn. “Put it face down on the white blotter and press. Don't scrub somebody's heel off it.”" CR>)>)
              (<NOT ,SN-CLAIM-TAG-SHOWN>
               <TELL "“Hold up the back first.” Venn folds her hands. “I'm not putting something on record I haven't looked at.”" CR>)
              (T <MOVE ,SN-CLAIM-TAG ,SN-CLAIM-CUBBY>
                 <TELL "Venn slides the tag into the low cubby and rolls the dater back under her palm. You hear it punch the paper once for each heel. “Two people. No need to add their names.”" CR>)>)
       (<EQUAL? ,PRSI ,SN-CLAIM-PORTER> <RFALSE>)
       (<VERB? EXAMINE>
        <TELL "On the underside of her cuff somebody has cross-stitched a mark where she can stop winding it. ">
        <COND (<IN? ,SN-BOGIE-TWILL ,SN-CLAIM-PORTER>
               <TELL "The seam she is holding shut with one finger is already more blue than grey." CR>)
              (<NOT ,SN-CLAIM-OFFERED> <SN-CLAIM-INVITE>)
              (T <TELL "She notices what you're looking at. “Only got one sleeve left that fits,” she says." CR>)>)
       (<VERB? TELL HELLO>
        <COND (<IN? ,SN-CLAIM-TAG ,SN-CLAIM-CUBBY>
               <TELL "“Carbon copy's in the Freight Office. I didn't put a name on either one.” Venn turns over a blank ticket, as though to make sure." CR>)
              (<NOT ,SN-CLAIM-OFFERED> <SN-CLAIM-INVITE>)
              (,SN-CLAIM-TAG-SHOWN
               <TELL "“I've seen the heels,” says Venn. “Give me the tag if you want the two of them entered.”" CR>)
              (T <TELL "Venn holds the receipt against her cuff. “Saying it isn't the same as showing it. If you've got a heel tag, let me see the back.”" CR>)>)
       (<VERB? TAKE ATTACK RUB>
        <TELL "Your hand meets glass. Venn's doesn't." CR>)>>

<ROUTINE SN-CLAIM-PAN-F ()
 <COND (<AND <EQUAL? ,PRSI ,SN-CLAIM-PAN> <VERB? PUT PUT-ON>>
        <COND (<HELD? ,PRSO>
               <MOVE ,PRSO ,SN-CLAIM-PAN>
               <COND (<EQUAL? ,PRSO ,SN-CLAIM-TAG>
                      <TELL "The brass barely moves the pan. A pocket tag doesn't weigh what it records." CR>)
                     (T <TELL "You set " THE ,PRSO " down. The needle reads weight, not who is carrying it." CR>)>)
              (T <TELL "Take it in hand before you leave it on the pan." CR>)>)
       (<EQUAL? ,PRSI ,SN-CLAIM-PAN> <RFALSE>)
       (<VERB? LOOK-UNDER>
        <TELL "Two sets of scuffs under the low pan: one where a heel turned, one where a smaller heel was lifted off the floor." CR>)
       (<VERB? EXAMINE SEARCH LOOK-ON>
        <TELL "The needle stops short of any mark for a person.">
        <COND (<FIRST? ,SN-CLAIM-PAN> <TELL " Resting on it: " THE <FIRST? ,SN-CLAIM-PAN> ".">)>
        <CRLF>)>>

<ROUTINE SN-CLAIM-HOOK-PROP-F ()
 <COND (<VERB? LOOK-BEHIND SEARCH LOOK-UNDER>
        <COND (<FSET? ,SN-CLAIM-TAG ,INVISIBLE>
               <FCLEAR ,SN-CLAIM-TAG ,INVISIBLE>
               <TELL "Behind the hook the wall has kept a little brass heel tag out of the way of sleeves." CR>)
              (<IN? ,SN-CLAIM-TAG ,HERE>
               <TELL "The heel tag is still behind the hook, turned oily side in." CR>)
              (T <TELL "Only a pocket-shaped ring in the dust now." CR>)>)
       (<VERB? EXAMINE RUB>
        <TELL "The brass is still polished at the back. Something thin has been kept there rather than hung on it." CR>)>>

<ROUTINE SN-CLAIM-BLOTTER-F ()
 <COND (<AND <EQUAL? ,PRSI ,SN-CLAIM-BLOTTER> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,SN-CLAIM-TAG>>
               <TELL "This little patch takes the shape of a heel tag. " CTHE ,PRSO " doesn't fit it." CR>)
              (<HELD? ,PRSO>
               <MOVE ,PRSO ,SN-CLAIM-BLOTTER>
               <TELL "You nest the tag in the pale rectangle, oily side down. Press to lift the oil." CR>)
              (T <TELL "You need the heel tag in hand." CR>)>)
       (<EQUAL? ,PRSI ,SN-CLAIM-BLOTTER> <RFALSE>)
       (<VERB? EXAMINE RUB>
        <TELL "The pale part is dry, not scrubbed. The greasy marks were pressed into the cloth and left there." CR>)
       (<VERB? PUSH>
        <COND (<NOT <IN? ,SN-CLAIM-TAG ,SN-CLAIM-BLOTTER>>
               <TELL "It springs up under your thumb without marking it. There's nothing on it to press." CR>)
              (,SN-CLAIM-CHECKED <TELL "Another press won't put the marks back under the oil." CR>)
              (T <SETG SN-CLAIM-CHECKED T>
                 <TELL "You press the felt down. When you lift it, two little heel marks show on the tag: one wide and one so small its edge is nearly a circle." CR>)>)>>

<ROUTINE SN-CLAIM-TAG-F ()
 <COND (<EQUAL? ,PRSI ,SN-CLAIM-TAG> <RFALSE>)
       (<AND <VERB? TAKE> <IN? ,SN-CLAIM-TAG ,SN-CLAIM-CUBBY>>
        <COND (<ITAKE>
               <TELL "On the far side of the glass, Venn folds the carbon loose and turns the dater to the blank square. “You can change your mind,” she says. “It's your claim.”" CR>)>
        <RTRUE>)
       (<VERB? READ EXAMINE>
        <COND (,SN-CLAIM-CHECKED
               <TELL "One wide heel, one small one. The letters beside them say COUNT FEET, NOT WEIGHT." CR>)
              (T <TELL "A heel tag with a patch of oil behind the old fold. There seem to be two different marks underneath." CR>)>)
       (<VERB? RUB>
        <COND (,SN-CLAIM-CHECKED
               <TELL "One heel fits your thumb and the other doesn't quite fit your little finger." CR>)
              (T <TELL "Only the slick of oil comes away. A clean blotter could lift it instead of smearing it across the brass." CR>)>)>>

<ROUTINE SN-CLAIM-RECEIPT-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "The paper has PERSON on one half, CARRIED KIT on the other. It was copied onto a later form with only one place to write a number." CR>)
       (<VERB? LOOK-BEHIND>
        <TELL "The back says, in a hand small enough to have used the low window: DON'T TAKE MY COAT OFF THE COUNT." CR>)>>

<ROUTINE SN-CLAIM-CUBBY-F ()
 <COND (<AND <EQUAL? ,PRSI ,SN-CLAIM-CUBBY> <VERB? PUT PUT-ON>>
        <TELL "You could leave it on the lip, but only Venn can enter a claim. Give her the tag after she's seen it." CR>)
       (<EQUAL? ,PRSI ,SN-CLAIM-CUBBY> <RFALSE>)
       (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (<IN? ,SN-CLAIM-TAG ,SN-CLAIM-CUBBY>
               <TELL "The heel tag sits in the low cubby, its back still facing out. You can take it again." CR>)
              (T <TELL "There is a pale patch, and a pencil mark where the stack of claims once stopped." CR>)>)
       (<VERB? CLOSE OPEN>
        <TELL "The cubby has no door; there is room for a hand from either side." CR>)>>

<ROUTINE SN-CLAIM-STEP-F ()
 <COND (<VERB? EXAMINE LOOK-UNDER>
        <TELL "On the underside somebody wrote WAIT FOR ME left to right, then again right to left so it could be read from the other end." CR>)
       (<VERB? CROSS PUSH RUB>
        <TELL "The middle dips just enough to let one step click before the next. Not much of a sound if you're already walking beside someone." CR>)>>

;"Let what can be seen pull ahead of what a hand can reach."
<SYNTAX TURN OBJECT WITH OBJECT (HELD CARRIED HAVE) = V-SN-CISTERN-KEY>

<GLOBAL SN-CISTERN-FLOAT-PHASE 0>
<GLOBAL SN-CISTERN-TESTED <>>
<GLOBAL SN-CISTERN-DRAINED <>>

<ROUTINE SN-CISTERN-INLET-F (CONTEXT)
 <COND (<AND <EQUAL? .CONTEXT ,M-ENTER>
             <EQUAL? ,SN-CISTERN-FLOAT-PHASE 0>
             <IN? ,SN-CISTERN-FLOAT ,HERE>>
        <SETG SN-CISTERN-FLOAT-PHASE 1>
        <ENABLE <QUEUE I-SN-CISTERN-FLOAT 3>>)
       (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "A thumb-wide eddy curls back toward the dry stone. ">
        <COND (<IN? ,SN-CISTERN-FLOAT ,HERE>
               <TELL "A birch float knocks gently against the same place, close enough to pick up. ">)
              (T <TELL "A clean turn in the foam marks where something touched the stone. ">)>
        <TELL "Warm Pipe Landing is south, Spill Lip north and Gauge Cut east." CR>
        <RTRUE>)>>

<ROUTINE SN-CISTERN-LIP-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "The spill screen has been riveted into the stone below the lip. ">
        <COND (<IN? ,SN-CISTERN-FLOAT ,HERE>
               <TELL "The birch float rides up far below, on the other side of the screen. ">)>
        <TELL "Inlet Walk is south and the Recovery Net is east." CR>
        <RTRUE>)>>

<ROUTINE SN-CISTERN-NET-ROOM-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "A bent wicker net reaches over the place where the water leaves its lightest things. ">
        <COND (<IN? ,SN-CISTERN-FLOAT ,SN-CISTERN-NET>
               <TELL "The birch float lies in the nearest bend, out of the stream. ">)>
        <TELL "Spill Lip is west, Gauge Cut south and the Trap Room east." CR>
        <RTRUE>)>>

<ROUTINE SN-CISTERN-FLOAT-STOP ()
 <SETG SN-CISTERN-FLOAT-PHASE 3>
 <DISABLE <INT I-SN-CISTERN-FLOAT>>>

<ROUTINE I-SN-CISTERN-FLOAT ()
 <COND (<EQUAL? ,SN-CISTERN-FLOAT-PHASE 1>
        <COND (<NOT <IN? ,SN-CISTERN-FLOAT ,SN-CISTERN-INLET>>
               <SN-CISTERN-FLOAT-STOP> <RFALSE>)>
        <MOVE ,SN-CISTERN-FLOAT ,SN-CISTERN-LIP>
        <SETG SN-CISTERN-FLOAT-PHASE 2>
        <QUEUE I-SN-CISTERN-FLOAT 3>
        <COND (<EQUAL? ,HERE ,SN-CISTERN-INLET>
               <TELL CR "The eddy lets go. The birch float slips north without so much as a wake." CR>
               <RTRUE>)
              (<EQUAL? ,HERE ,SN-CISTERN-LIP>
               <TELL CR "Something pale rides the fall. The birch float is still visible through the bars." CR>
               <RTRUE>)>)
       (<EQUAL? ,SN-CISTERN-FLOAT-PHASE 2>
        <COND (<IN? ,SN-CISTERN-FLOAT ,SN-CISTERN-LIP>
               <MOVE ,SN-CISTERN-FLOAT ,SN-CISTERN-NET>
               <SN-CISTERN-FLOAT-STOP>
               <COND (<EQUAL? ,HERE ,SN-CISTERN-NET-ROOM>
                      <TELL CR "The wicker net nods, then straightens. It has kept the birch float." CR>
                      <RTRUE>)
                     (<EQUAL? ,HERE ,SN-CISTERN-LIP>
                      <TELL CR "The float goes past the last bar. Something taps a wicker rib to the east." CR>
                      <RTRUE>)>)
              (T <SN-CISTERN-FLOAT-STOP>)>)
       (T <SN-CISTERN-FLOAT-STOP>)>
 <RFALSE>>

<ROUTINE SN-CISTERN-FLOAT-F ()
 <COND (<AND <EQUAL? ,HERE ,SN-CISTERN-LIP> <IN? ,SN-CISTERN-FLOAT ,HERE>>
        <COND (<VERB? EXAMINE LOOK-UNDER>
               <TELL "You can see a pale edge and one end of a brass fork, but only between the riveted bars. The water will take it east." CR>)
              (<VERB? TAKE RUB OPEN MOVE SPIN PUT PUT-ON>
               <TELL "You can see it through the bars. Your fingers can't get there. The wicker net is lower down." CR>)
              (T <RFALSE>)>)
       (<EQUAL? ,PRSI ,SN-CISTERN-FLOAT> <RFALSE>)
       (<VERB? TAKE>
        <COND (<NOT <HELD? ,SN-CISTERN-FLOAT>>
               <COND (<ITAKE>
                      <COND (<EQUAL? ,SN-CISTERN-FLOAT-PHASE 1> <SN-CISTERN-FLOAT-STOP>)>
                      <TELL "The birch feels light enough to be hollow. You lift it by the brass fork: not only a float, but a key for a recessed spindle." CR>)>
               <RTRUE>)>)
       (<VERB? EXAMINE RUB LOOK-UNDER>
        <TELL "There is a long brass fork in one end of the birch, wide enough to grip a square head under water. Turn a recessed fitting with it as you would a key." CR>)
       (<VERB? SPIN>
        <TELL "The birch turns in your hand but its fork stays tight. Long ago the wood was fitted to the key so that a dropped key would not go to the bottom." CR>)>>

<ROUTINE SN-CISTERN-DRUM-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "The drum is warmer above the join than below it. A strip of paper is tucked where a hand could feel the difference before stepping down." CR>)
       (<VERB? KNOCK LISTEN>
        <COND (,SN-CISTERN-DRAINED
               <TELL "Your sound reaches the iron pan overhead, and stops there." CR>)
              (T <TELL "Water answers underneath the copper. You cannot tell right away which note you made." CR>)>)>>

<ROUTINE SN-CISTERN-EDDY-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (<IN? ,SN-CISTERN-FLOAT ,HERE>
               <TELL "The current holds the float in a small loop, not in a pocket. It will go on north if nothing takes it first." CR>)
              (T <TELL "The little circle keeps turning even after losing what was inside it." CR>)>)
       (<VERB? RUB>
        <TELL "Only the outside fringe reaches your fingers. It is not quite warm enough to steam." CR>)>>

<ROUTINE SN-CISTERN-SCREEN-F ()
 <COND (<VERB? EXAMINE RUB LOOK-UNDER>
        <TELL "The outer bars are dry where the floor leaves them. Their inside faces shine with hard, shallow water." CR>)
       (<VERB? OPEN MOVE PUSH>
        <TELL "The screen is held by four old rivets. Prying here would put a hand under the fall; the wicker net below is made for loose things." CR>)>>

<ROUTINE SN-CISTERN-TALLY-F ()
 <COND (<VERB? READ EXAMINE>
        <TELL "The lines give a sequence: TEST TAP TO OUTWARD, THEN OPEN DRAIN SPINDLE. Underneath, in a much smaller stamp: TAKE THE KEY BACK WITH YOU." CR>)
       (<VERB? LOOK-BEHIND LOOK-UNDER>
        <TELL "The hidden edge has one careful correction. It says LOWER PLATE rather than LOWER PERSON." CR>)>>

<ROUTINE SN-CISTERN-PETCOCK-F ()
 <COND (<VERB? EXAMINE>
        <TELL "A square head sits too far past the round rim for a hand. A brass fork would reach it." CR>)
       (<VERB? SPIN MOVE>
        <TELL "The rim turns easily under your fingers. The test head itself doesn't. Turn the test tap with the fork key." CR>)
       (<VERB? LISTEN RUB>
        <COND (,SN-CISTERN-TESTED
               <TELL "A narrow mark stays on the outward half of the old brown ring. The test stream went away from the heater." CR>)
              (T <TELL "The lower rim is cool and dry. Nothing is flowing through the test cut." CR>)>)>>

<ROUTINE SN-CISTERN-SPINDLE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "There is a square socket past the iron collar. The drain ">
        <COND (,SN-CISTERN-DRAINED <TELL "is open to the low bed.">)
              (T <TELL "is shut against the hill.">)>
        <CRLF>)
       (<VERB? SPIN MOVE>
        <TELL "The collar won't move the shaft. Use a fork that can reach the square head." CR>)>>

<ROUTINE V-SN-CISTERN-KEY ()
 <COND (<NOT <EQUAL? ,PRSO ,SN-CISTERN-PETCOCK ,SN-CISTERN-SPINDLE>>
        <TELL "That fitting has no square head you could reach with " THE ,PRSI ,PERIOD>)
       (<NOT <EQUAL? ,PRSI ,SN-CISTERN-FLOAT>>
        <TELL "The head is both square and recessed. " CTHE ,PRSI " won't grip it." CR>)
       (<NOT <HELD? ,SN-CISTERN-FLOAT>>
        <TELL "You'll need the fork key in your hand." CR>)
       (<EQUAL? ,PRSO ,SN-CISTERN-PETCOCK>
        <COND (,SN-CISTERN-TESTED
               <TELL "The outward mark is still plain. There is no need to waste another little stream." CR>)
              (T <SETG SN-CISTERN-TESTED T>
                 <TELL "The fork catches the head. A spoonful of water runs out and stains the far half of the ring. It will be safe to run the drain toward the low bed." CR>)>)
       (<NOT ,SN-CISTERN-TESTED>
        <TELL "Before letting the water out, test which way the forked channel runs. The little tap in Gauge Cut can show you." CR>)
       (,SN-CISTERN-DRAINED
        <SETG SN-CISTERN-DRAINED <>>
        <TELL "You turn the drain back. The water begins to lie still and deep again. The ladder in the landing remains dry." CR>)
       (T <SETG SN-CISTERN-DRAINED T>
          <TELL "The fork catches below the collar. The water runs away from the heater and takes its echo with it. The upper plate at Skin Bridge will be dry." CR>)>>

<ROUTINE SN-CISTERN-BRIDGE-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "A paddle-shaped plate reaches up toward Runoff Walk. ">
        <COND (,SN-CISTERN-DRAINED <TELL "You can see dry ribs on top of it, right up to the upper edge. ">)
              (T <TELL "Grey water covers its ribs until they meet the far wall. ">)>
        <TELL "The Tally Cavity is west, Tide Steps north and the plate goes up when dry." CR>
        <RTRUE>)>>

<ROUTINE SN-CISTERN-BOARD-F ()
 <COND (<VERB? EXAMINE RUB LOOK-UNDER>
        <COND (,SN-CISTERN-DRAINED
               <TELL "The ribs are dry now; even in thin shoes you could feel where the next step is. This is the way up to Runoff Walk." CR>)
              (T <TELL "Beneath the grey surface the plate wavers like a wrist in poor light. There is no safe place to put your weight yet." CR>)>)
       (<VERB? CROSS>
        <COND (,SN-CISTERN-DRAINED <DO-WALK ,P?UP> <RTRUE>)
              (T <TELL "The plate goes under the water before your foot reaches its next rib. The sump is still full." CR>)>)>>

<ROUTINE SN-CISTERN-PEGS-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "Three knots, tied where fingers of three different lengths could find them.">
        <COND (,SN-CISTERN-DRAINED <TELL " None is wet now.">)
              (T <TELL " Water swings the lowest knot back and forth.">)>
        <CRLF>)>>

<ROUTINE SN-CISTERN-NET-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (<IN? ,SN-CISTERN-FLOAT ,SN-CISTERN-NET>
               <TELL "The nearest bend has kept the birch float, lying with its fork toward you." CR>)
              (T <TELL "The net is empty except for a reed caught by one end. It bends down to catch an object, then lifts it onto the dry edge." CR>)>)
       (<VERB? OPEN CLOSE>
        <TELL "The net has no lid. Its nearest rib need only be low enough to take a hand." CR>)>>

<ROUTINE SN-CISTERN-CHANNEL-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (,SN-CISTERN-DRAINED
               <TELL "Two notes used to knock against each other here. Now the open arm lets the water away and leaves the heater quiet." CR>)
              (T <TELL "The fork's nearer arm is too flat to drain uphill. The second gives one hollow knock and waits." CR>)>)>>

;"What a passenger wants to say is separate from what the operator must
  decide. No turn clock, password, or irreversible gift buys a goodbye."
<SYNTAX WAVE TO OBJECT (FIND ACTORBIT) (IN-ROOM) = V-WAVE>
<SYNTAX SAY OBJECT (IN-ROOM) = V-SN-SAY-PANE>

<GLOBAL SN-GOODBYE-MET <>>
<GLOBAL SN-GOODBYE-TICKET-SEEN <>>
<GLOBAL SN-GOODBYE-CHOICE 0>
<GLOBAL SN-GOODBYE-WORD-HEARD <>>
<GLOBAL SN-GOODBYE-HAND-SEEN <>>

<ROUTINE SN-GOODBYE-PANE-F (CONTEXT)
 <COND (<AND <EQUAL? .CONTEXT ,M-ENTER> ,LOOP-OBSERVED>
        <FCLEAR ,SN-GOODBYE-NELLA ,INVISIBLE> <FCLEAR ,SN-GOODBYE-BAG ,INVISIBLE>
        <COND (<NOT ,SN-GOODBYE-MET>
               <SETG SN-GOODBYE-MET T>
               <TELL "On the other side of the pane, Nella stops trying to take a schoolbag from a child. She props it on her knee instead, so the child can go on holding it." CR>)>
        <RFALSE>)
       (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "The low sash is clear against the frame. ">
        <COND (<FSET? ,SN-GOODBYE-SASH ,OPENBIT> <TELL "A gap under it lets words through. ">)
              (T <TELL "It is shut. ">)>
        <COND (<FSET? ,SN-GOODBYE-NELLA ,INVISIBLE>
               <TELL "Your coat is the only movement in the glass. ">)>
        <TELL "A goodbye card lies here. Palm Gallery is west. Stairs descend to the old signal room." CR>
        <RTRUE>)>>

<ROUTINE SN-NELLA-PANE-DESC (CONTEXT)
 <COND (<NOT <EQUAL? .CONTEXT ,M-OBJDESC>> <RFALSE>)
       (<EQUAL? ,SN-GOODBYE-CHOICE 1>
        <TELL "Nella leans just far enough away to let the child try a word without anyone supplying it." CR>)
       (<EQUAL? ,SN-GOODBYE-CHOICE 2>
        <TELL "Beside Nella a small hand rests palm out, no longer clenched around the bag." CR>)
       (T <TELL "Nella is waiting beside a child whose schoolbag has one buckle done up and one undone." CR>)>
 <RTRUE>>

<ROUTINE SN-GOODBYE-WAVE ()
 <COND (<EQUAL? ,SN-GOODBYE-CHOICE 2>
        <TELL "The child knows the sign now. This time both your hands get there together." CR>)
       (,SN-GOODBYE-HAND-SEEN
        <SETG SN-GOODBYE-CHOICE 2>
        <TELL "You put your hand back against the low pane. Nella makes room for the sign you already know." CR>)
       (T <SETG SN-GOODBYE-CHOICE 2> <SETG SN-GOODBYE-HAND-SEEN T>
          <TELL "You hold your palm low, where it won't look like a command. After a moment the child takes one hand off the bag and copies you. Nella doesn't ask her to say anything." CR>)>>

<ROUTINE SN-GOODBYE-SAY ()
 <COND (<NOT <FSET? ,SN-GOODBYE-SASH ,OPENBIT>>
        <TELL "Your words end against the glass. Raise the low sash if you want her to hear, or wave where her eyes can find you." CR>)
       (,SN-GOODBYE-WORD-HEARD
        <SETG SN-GOODBYE-CHOICE 1>
        <TELL "Nella nods, but does not ask the child to practice the word again." CR>)
       (T <SETG SN-GOODBYE-CHOICE 1> <SETG SN-GOODBYE-WORD-HEARD T>
          <TELL "“One word, then,” says Nella, and stops there. The child tries a longer breath first. “Home,” she says, not quite to you and not quite to herself. “That's all I want to say when we get there.”" CR>)>>

<ROUTINE V-SN-SAY-PANE ()
 <COND (<AND <EQUAL? ,HERE ,SN-GOODBYE-PANE>
             <EQUAL? ,PRSO ,SN-GOODBYE-CARD>
             <NOT <FSET? ,SN-GOODBYE-NELLA ,INVISIBLE>>>
        <SN-GOODBYE-SAY>)
       (T <V-SAY>)>>

<ROUTINE SN-GOODBYE-NELLA-F ()
 <COND (<AND <EQUAL? ,PRSI ,SN-GOODBYE-NELLA> <VERB? SN-SHOW GIVE>>
        <COND (<VERB? GIVE>
               <TELL "Nella touches the inside of the pane with two fingers. She can see what you have, but there is nowhere to pass it through." CR>)
              (<NOT <EQUAL? ,PRSO ,SN-DRAWER-PROP>>
               <TELL "Nella tries to match that shape to something in the cab. Then she shakes her head, once." CR>)
              (<NOT <HELD? ,SN-DRAWER-PROP>>
               <TELL "You need the paper in your hand to hold it up to the light." CR>)
              (T <SETG SN-GOODBYE-TICKET-SEEN T>
                 <COND (,SN-TICKET-DATED
                        <TELL "Nella reads one date and then the other. She puts her finger by the pencilled words to cover the glare. You can read her lips: “You did leave the cups out.” She turns her own hand to show the child where to look. The ticket stays with you." CR>)
                       (T <TELL "Nella recognizes her pencilled line about the tea things. She touches that part of the glass. The child peers over her arm, interested in the handwriting rather than the cancellation stamp." CR>)>)>)
       (<AND <VERB? WAVE> <OR <EQUAL? ,PRSO ,SN-GOODBYE-NELLA>
                             <EQUAL? ,PRSI ,SN-GOODBYE-NELLA>>>
        <SN-GOODBYE-WAVE>)
       (<EQUAL? ,PRSI ,SN-GOODBYE-NELLA> <RFALSE>)
       (<VERB? EXAMINE>
        <TELL "There is the little streak on her collar where the cab microphone rubbed. Nella sees you looking and shifts her knee again, to give the bag more room." CR>)
       (<VERB? TELL HELLO>
        <COND (<EQUAL? ,PRSI ,SN-GOODBYE-CARD> <SN-GOODBYE-SAY>)
              (<NOT <FSET? ,SN-GOODBYE-SASH ,OPENBIT>>
               <TELL "Nella can see your lips move, but all you hear on this side is your own voice. She touches the low sash, then holds her palm where you can see it." CR>)
              (<EQUAL? ,SN-GOODBYE-CHOICE 1>
               <TELL "“Home,” Nella repeats, not as an order. “She chose it. Let her have it when there's room to hear it.”" CR>)
              (<EQUAL? ,SN-GOODBYE-CHOICE 2>
               <TELL "“You don't have to say it now,” Nella tells the child. “Keep your hand there if you like.”" CR>)
              (,SN-GOODBYE-TICKET-SEEN
               <TELL "“I wasn't asking for a name on the call ticket,” Nella says. “Just somewhere to put a cup.” She looks down. “Would you like to ask her about saying goodbye?”" CR>)
              (T <TELL "“Last thing I need is another instruction,” Nella says. Her thumb works the loose buckle without looking. “Ask about goodbye if you want to hear her word, or give her a wave. You don't have to decide the berth in here.”" CR>)>)
       (<VERB? LISTEN>
        <COND (<FSET? ,SN-GOODBYE-SASH ,OPENBIT>
               <TELL "The loose buckle makes a thin sound against the glass. Nella lets it ring instead of fastening it for her." CR>)
              (T <TELL "Through the closed sash you hear the station, not the cab. Two people on the other side are quiet enough to watch." CR>)>)
       (<VERB? TAKE ATTACK RUB>
        <TELL "There is glass here. What goes through it is a look, not a hand." CR>)>>

<ROUTINE SN-GOODBYE-SASH-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "The handle is lower than the adult handprint. You can raise it for speech or leave it shut and still see a hand." CR>)
       (<VERB? LOOK-INSIDE LOOK-BEHIND>
        <COND (<FSET? ,SN-GOODBYE-NELLA ,INVISIBLE>
               <TELL "Behind your own reflection, the next pane has no light of its own." CR>)
              (T <TELL "You can see the worn place on Nella's cuff and both buckles of the child's bag. Even when it is shut, the glass doesn't hide hands." CR>)>)
       (<VERB? LISTEN>
        <COND (<FSET? ,SN-GOODBYE-BAG ,INVISIBLE>
               <TELL "The glass keeps the platform bell out, except for its very last edge." CR>)
              (T <PERFORM ,V?LISTEN ,SN-GOODBYE-BAG>)>)
       (<VERB? OPEN RAISE>
        <COND (<FSET? ,SN-GOODBYE-SASH ,OPENBIT>
               <TELL "The gap is already wide enough for a word." CR>)
              (T <FSET ,SN-GOODBYE-SASH ,OPENBIT>
                 <TELL "You lift the sash the width of one finger.">
                 <COND (<FSET? ,SN-GOODBYE-NELLA ,INVISIBLE>
                        <TELL " Your own breath sounds nearer.">)
                       (T <TELL " There is the sound of a zipper coming to its stop. Nella leaves the pause open.">)>
                 <CRLF>)>)
       (<VERB? CLOSE LOWER>
        <COND (<FSET? ,SN-GOODBYE-SASH ,OPENBIT>
               <FCLEAR ,SN-GOODBYE-SASH ,OPENBIT>
               <TELL "You lower the sash. A palm would still show through the glass." CR>)
              (T <TELL "The sash is already down." CR>)>)>>

<ROUTINE SN-GOODBYE-CARD-F ()
 <COND (<VERB? READ EXAMINE>
        <TELL "In two hands: RAISE THE SASH TO HEAR A WORD. ASK ABOUT GOODBYE. OR WAVE LOW, WITH YOUR PALM OPEN." CR>)
       (<VERB? TAKE>
        <TELL "Someone has put a pin through each corner, to leave it at the right height." CR>)>>

<ROUTINE SN-GOODBYE-MITTEN-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "One of its thumbs was patched before either of the fingertips. A new grey stitch holds a loose end, but does not try to match the wool." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "The low hook's screw shows barely a finger above the wall. A little coat would have hung there without dragging." CR>)>>

<ROUTINE SN-GOODBYE-TREAD-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "The near side has the shallow marks people leave when they wait without putting a heel down." CR>)
       (<VERB? CROSS>
        <TELL "You walk the length of the tread. Outside, the bell goes on; it doesn't have to cover the sound of you." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "The edge is bonded to the stone. There is no cold space for a foot to catch in." CR>)>>

<ROUTINE SN-GOODBYE-CHAIR-F ()
 <COND (<VERB? CLIMB-ON BOARD>
        <TELL "You sit just long enough for the high pane to leave your line of sight. At this height you can see the rail on both sides of the window, not just your own reflection." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "The little mirror catches two faces at once if the nearer one bends down. It could have been put there to let a child see when somebody was looking back." CR>)
       (<VERB? EXAMINE RUB>
        <TELL "The hinge was worn nearly through before somebody turned it over and used the other side." CR>)>>

<ROUTINE SN-GOODBYE-PALMS-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "The lower print shows every finger. In the upper one a thumb has been lifted, as if the person had something else to hold." CR>)
       (<VERB? LISTEN>
        <COND (,LOOP-OBSERVED
               <TELL "From the shared pane to the east: one knock that sounds like it was made from the inside of a glove." CR>)
              (T <TELL "A single dry noise. It might be a knuckle, if it weren't so much like the glass cooling." CR>)>)>>

<ROUTINE SN-GOODBYE-CODA ()
 <COND (<EQUAL? ,SN-GOODBYE-CHOICE 1>
        <COND (<EQUAL? ,STATION-END 1>
               <TELL "At the bottom step, the child tries the one word she chose for arriving. “Home.” Nella waits for her to finish before lifting the bag." CR>)
              (T <TELL "Just before the rail cools, a voice finds the gap after the answering note. “Home,” says the child, as if this will now be true on that side instead." CR>)>)
       (<EQUAL? ,SN-GOODBYE-CHOICE 2>
        <COND (<EQUAL? ,STATION-END 1>
               <TELL "Through a clearing in the carriage window, you get the same small flat hand. The child puts it down only when she can reach the bottom step." CR>)
              (T <TELL "You don't ask for a second answer. In the last light from the shared pane, a small palm stays up until the train has gone." CR>)>)>>

<ROUTINE SN-GOODBYE-BAG-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
        <TELL "One buckle has scratched a pale circle in the glass. The other strap is pulled tight over something square you can't see.">
        <COND (<EQUAL? ,SN-GOODBYE-CHOICE 2> <TELL " Only one hand is gripping it now.">)>
        <CRLF>)
       (<VERB? OPEN TAKE RUB>
        <TELL "The bag is on the other side of the pane. You can't reach the strap without asking the child to put it down." CR>)
       (<VERB? LISTEN>
        <COND (<FSET? ,SN-GOODBYE-SASH ,OPENBIT>
               <TELL "The loose buckle hits the glass once. You can hear the space after it." CR>)
              (T <TELL "You see the buckle touch the glass but you don't hear it with the sash down." CR>)>)>>

;"One barred aperture, three physically different roles: look through it,
  lift its obstruction with a real tool, or reach for the thing behind it."
<GLOBAL SN-BOGIE-HIGH <>>

<ROUTINE SN-DRAWBAR-DESC (CONTEXT)
 <COND (<NOT <EQUAL? .CONTEXT ,M-OBJDESC>> <RFALSE>)
       (,SN-BOGIE-HIGH <TELL "The drawbar points into the roof like a bent finger. The caught pawl takes its whole weight.">)
       (T <TELL "The drawbar hangs almost to the floor, across the only dry recess.">)>
 <COND (<IN? ,SN-BUNK-PROP ,SN-BOGIE-DRAWBAR>
        <TELL " The free end of the leather sling lies outside the frame.">)>
 <CRLF>
 <RTRUE>>

<ROUTINE SN-BOGIE-FRAME-F ()
 <COND (<EQUAL? ,PRSI ,SN-BOGIE-FRAME>
        <COND (<VERB? PUT PUT-ON PUT-UNDER THROW>
               <COND (,SN-BOGIE-HIGH <TELL "Don't leave anything where the drawbar has to fall." CR>)
                     (T <TELL "The drawbar fills the opening. You can't put anything in behind it." CR>)>)>)
       (<VERB? EXAMINE LOOK-INSIDE SEARCH LOOK-UNDER LOOK-BEHIND>
        <TELL "The axle blocks keep the wheels clear, but the drawbar ">
        <COND (,SN-BOGIE-HIGH <TELL "is caught up by its pawl. There's space for an arm in the dry recess now.">)
              (T <TELL "lies across the dry recess. You can see under it, but its edge comes down like a blade.">)>
        <COND (<IN? ,SN-BOGIE-TWILL ,SN-BOGIE-FRAME>
               <TELL " Behind it lies " A ,SN-BOGIE-TWILL ", still in its factory fold.">)>
        <CRLF>)
       (<VERB? CLIMB-ON ENTER STAND-ON SIT THROUGH CROSS>
        <TELL "The frame shivers as you put weight on it. You step off before the wheels can find the floor." CR>)
       (<VERB? MOVE PUSH PULL TAKE>
        <TELL "Four axle blocks are taking the weight. If you move the frame, all four stop doing their job at once." CR>)>>

<ROUTINE SN-BOGIE-CONT-F ()
 <COND (<AND <EQUAL? ,PRSO ,SN-BOGIE-TWILL> <NOT ,SN-BOGIE-HIGH>>
        <COND (<VERB? EXAMINE>
               <TELL "Close enough to see the weave, not close enough to put a hand on it. The drawbar is in the way." CR>)
              (<VERB? LISTEN SMELL>
               <TELL "Nothing from the cloth itself. The iron above it smells of old rain." CR>)
              (T <TELL "You would have to put your wrist under the drawbar. The weight is too much to hold from inside." CR>)>)>>

<ROUTINE SN-BOGIE-LIFT ()
 <COND (,SN-BOGIE-HIGH <TELL "The pawl already has it." CR>)
       (<NOT <IN? ,SN-BUNK-PROP ,SN-BOGIE-DRAWBAR>>
        <TELL "The bar is too low to hold from outside. There is no safe place to get your fingers around it." CR>)
       (T <SETG SN-BOGIE-HIGH T>
          <TELL "You stand clear and lean back on the sling. The drawbar comes up, slowly enough to follow with your eyes. The pawl takes its weight with a single click." CR>)>>

<ROUTINE SN-BOGIE-DRAWBAR-F ()
 <COND (<EQUAL? ,PRSI ,SN-BOGIE-DRAWBAR>
        <COND (<VERB? PUT PUT-ON TIE>
               <COND (<NOT <EQUAL? ,PRSO ,SN-BUNK-PROP>>
                      <TELL "It needs something that will bend around the toe without scraping when it takes the weight." CR>)
                     (<NOT <HELD? ,PRSO>>
                      <TELL "Bring the leather sling here and fit it from the outside." CR>)
                     (T <MOVE ,PRSO ,SN-BOGIE-DRAWBAR>
                        <TELL "You loop one wide tie around the toe of the drawbar. The other end stays well out of the opening." CR>)>)>)
       (<VERB? LOOK-UNDER LOOK-BEHIND>
        <PERFORM ,V?LOOK-UNDER ,SN-BOGIE-FRAME>
        <RTRUE>)
       (<VERB? EXAMINE>
        <TELL "The toe is hollow underneath, about the width of a stretcher strap. ">
        <COND (,SN-BOGIE-HIGH <TELL "The pawl is holding the whole weight at the top." CR>)
              (T <TELL "The pawl would catch if you could lift the weight without getting under it." CR>)>)
       (<VERB? RAISE MOVE> <SN-BOGIE-LIFT>)
       (<VERB? PUSH LOWER>
        <COND (,SN-BOGIE-HIGH <SETG SN-BOGIE-HIGH <>>
               <TELL "From the side you press the pawl. The drawbar drops into the opening again." CR>)
              (T <TELL "The bar can't go any lower." CR>)>)>>

<ROUTINE SN-BOGIE-TWILL-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "This strip has a finished edge. Enough to turn one worn cuff, not enough to start a new sleeve." CR>)>>
