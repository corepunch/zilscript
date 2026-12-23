<SYNTAX WALK ACROSS OBJECT (IN-ROOM ON-GROUND) = V-CROSS>
<SYNTAX TURN OBJECT = V-SPIN>
<SYNTAX LISTEN = V-STATION-LISTEN>
<SYNTAX SMELL = V-STATION-SMELL>
<SYNTAX HINT = V-HINTS>
<SYNONYM HINT HINTS HELP>

<GLOBAL HINT-KEY 0>
<GLOBAL HINT-LEVEL 0>

<ROUTINE SHOW-HINT (KEY ATTENTION DIRECTION INFERENCE)
    <COND (<EQUAL? ,HINT-KEY .KEY>
           <COND (<L? ,HINT-LEVEL 3>
                  <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>)
          (T <SETG HINT-KEY .KEY> <SETG HINT-LEVEL 1>)>
    <COND (<EQUAL? ,HINT-LEVEL 1> <TELL .ATTENTION CR>)
          (<EQUAL? ,HINT-LEVEL 2> <TELL .DIRECTION CR>)
          (T <TELL .INFERENCE CR>)>
    <RTRUE>>

<ROUTINE V-HINTS ()
 <COND (<NOT ,LOOP-OBSERVED>
        <COND (<AND <HELD? ,TEST-PUCK> <NOT <IN? ,TEST-PUCK ,RECEIVER-CRADLE>>>
               <SHOW-HINT 4
                "The gauge needs a reference weight. You’re carrying one."
                "The gauge room is east of the ticket hall."
                "The notch in the ceramic puck matches the receiver cradle.">)
              (<IN? ,TEST-PUCK ,HERE>
               <TELL "The ceramic puck is here. Its notch matches the cradle in the gauge room." CR>)
              (<AND <NOT <IN? ,TEST-PUCK ,STAFF-ROOM>>
                    <NOT <IN? ,TEST-PUCK ,RECEIVER-CRADLE>>>
               <TELL "The gauge needs the ceramic reference puck you set down." CR>)
              (<NOT <IN? ,TEST-PUCK ,RECEIVER-CRADLE>>
               <SHOW-HINT 1
                "The gauge has no reference weight. It cannot measure what is on the track."
                "The staff room was used for routine checks before the station closed."
                "The ceramic puck beside the shift log has a notch shaped like the receiver cradle.">)
              (T
               <SHOW-HINT 2
                "The cradle holds a reference weight. The gauge is ready."
                "The calibration stud beside the cradle runs the comparison."
                "The stud starts the weighing. The window above it shows the weight on the track.">)>)
       (<EQUAL? ,STATION-END 0>
        <SHOW-HINT 3
         "The gauge has proved something real is on the track. The platform controls are live."
         "One switch brings the train in. The other holds it where it is."
         "The rescue switch and quarantine latch are side by side on the platform post.">)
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
       (<EQUAL? ,HERE ,LOWER-PLATFORM> <PERFORM ,V?LISTEN ,PLATFORM-TRACK>)
       (<EQUAL? ,HERE ,SN-RING> <PERFORM ,V?LISTEN ,SN-RING-PROP>)
       (T <TELL "You hear the station’s ventilation in the distance." CR>)>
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
       (<VERB? TAKE>
        <COND (<ITAKE> <TELL "You take the ceramic puck. STANDARD LOAD is stamped beside the notch that fits the cradle in the gauge room." CR>)> <RTRUE>)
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
                 <TELL "The needle sweeps twice. First reading: nothing. Second reading: the full weight of a train, on a track where you can see no train. Then the last digits flicker by a few kilos, the way a scale does when a person shifts from one foot to the other. A reflection cannot do that. Someone is aboard. You can answer the train from the control post on the lower platform." CR>)>)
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
 <TELL "The platform bell rings. Yesterday’s train is asking to stop. You’re alone on nights. Before you answer, is there really a train on the track?" CR CR>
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
        <ENABLE <QUEUE I-SN-SUMP 2>>
        <TELL "You pull the plug. The pan empties into a broad pipe under the walk; on the other side the low cut stops sloshing." CR>)>>

<ROUTINE SN-DO-BYPASS ()
 <COND (<NOT ,SN-DRAINED>
        <TELL "Water pins it against the frame. The sump on the rail walk is still full." CR>)
       (,SN-BYPASS-OPEN <TELL "The bypass hatch is already open; the dry cut is safe on either side." CR>)
       (T <SETG SN-BYPASS-OPEN T> <SCORE-UPD 3>
        <TELL "You lift the hatch until its tongue catches. The low cut below is clear." CR>)>>

<ROUTINE SN-DO-WARM ()
 <COND (,SN-HEATED <TELL "The flap is up. Warm air is still moving through the duct." CR>)
       (T <SETG SN-HEATED T> <SCORE-UPD 3>
          <TELL "You lift the flap. Far down the duct a radiator knocks, then another. If anyone gets off tonight they can wait somewhere warm." CR>)>>

<ROUTINE I-SN-SUMP ()
 <DISABLE <INT I-SN-SUMP>>
 <SETG SN-CISTERN-DRAINED T>
 <COND (<==? ,HERE ,SN-DRAINPLUG ,SN-CISTERN-LANDING ,SN-RADIANT>
        <TELL CR "The water rattles down the last few feet of copper. In the sudden quiet you can hear the bell finish ringing." CR>)
       (T <RFALSE>)>>

<ROUTINE SN-DO-NAMES ()
 <COND (,SN-NAMED <TELL "Nella Vale. The ink has dried on both copies." CR>)
       (<NOT <IN? ,SN-DRAWER-PROP ,SN-LEDGER-PROP>>
        <TELL "The signature runs off the page after the N. The rest belongs on the missing half of the blue call ticket." CR>)
       (T <SETG SN-NELLA-READ T> <SCORE-UPD 3>
          <SETG SN-NAMED T> <SCORE-UPD 5>
          <TELL "You match the broken N to the curve on the ticket. Nella Vale. The last stroke of her name crosses both dates. You copy it onto both pages, under DRIVER, not CARGO." CR>)>>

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
 <COND (<AND ,SN-HEATED <==? ,STATION-END 1>>
        <TELL "The waiting room fills first. Someone sets two cups on one saucer to make room for a third." CR>)>
 <COND (<IN? ,SN-BOGIE-TWILL ,SN-CLAIM-PORTER>
        <COND (<EQUAL? ,STATION-END 1>
               <TELL "At the receiving door Venn has rolled her sleeve back down. The new blue hem rests on a child's shoulder as she stoops to ask where they want to sit." CR>)
              (T <TELL "Venn turns down the repaired cuff and slips the unused porter's key into it. At the sealed rail there's nothing to carry tonight, but she keeps the key near her hand." CR>)>)>
 <COND (,SN-ANSWERED <TELL "In the register you make a separate mark for the little answering signal, so the next operator won't mistake it for an echo." CR>)>
 <COND (,SN-NAMED <TELL "You leave the two copies of the register together with Nella's name facing up." CR>)>
 <COND (<IN? ,SN-DRAWER-PROP ,SN-LEDGER-PROP>
        <TELL "You leave the blue call ticket clipped across the double ledger. Someone coming on shift can no longer mistake a refused stop for a call nobody made." CR>)>
 <COND (,SN-SECOND-ANSWER
        <TELL "In the return log you leave room for the breath between the two notes. They belong to two people, not to one echo." CR>)>>

<ROUTINE SN-NOTICE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The reel carries the reader from the outer entrance to the first platform. Someone has spliced one turn of copper into the usual grey wire." CR>)
       (<VERB? SPIN> <TELL "The copper turn winds past the shutter. On the old movement counter it registers one extra opening without the shutter moving." CR>)>>

<ROUTINE SN-OUTER-SHUTTER-F ()
 <COND (<VERB? EXAMINE LOOK-BEHIND>
        <TELL "A plate of frost on the outside. The inspection drum counts its movement, but the spring that pulls it clear is under the ice." CR>)
       (<VERB? OPEN PUSH MOVE>
        <TELL "You lift it the thickness of a fingernail and the wind presses it down again. The rail station is open from inside, not from the apron tonight." CR>)
       (<VERB? LISTEN KNOCK>
        <TELL "It answers with one thin tap, not the measured double note from the lower platform." CR>)>>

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

<ROUTINE SN-CONTACT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The screw bears against the outer pickup. Its faint notch identifies the position that isolates the next block." CR>)
       (<VERB? SPIN>  <SN-DO-CONTACT>)>>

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

<ROUTINE SN-BUNK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "A low horseshoe hook is polished on the inside.">
        <COND (<NOT <IN? ,SN-BUNK-PROP ,HERE>> <TELL " Its wider end has come clean where the sling hung.">)>
        <TELL " The platform is west, the freight office north. Stairs descend south to the brake gallery." CR>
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
        <TELL "Two patient transfers marked cancelled after departure. The last pencilled instruction says keep the second seat warm." CR>)>>

<ROUTINE SN-BOGIE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The axle label is made for a removable vehicle, stamped in block lettering." CR>)
       (<VERB? READ> <TELL "Tuesday acceptance run: this unit never left the works. Whatever was sent down the line yesterday was another vehicle entirely." CR>)>>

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
        <SN-DO-NAMES>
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

<ROUTINE SN-RADIANT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "One side has been blanked off before the modern gauge was fitted. The casing around the blind end is warm." CR>)
       (<VERB? RUB> <TELL "The flow goes into the old manifold and comes out somewhere else. Somebody made it possible to heat the old waiting room without bringing a whole platform back." CR>)>>

<ROUTINE SN-BYPASS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "It is too short to climb through, but long enough to swing out once the sump is draining freely." CR>)
       (<VERB? OPEN>  <SN-DO-BYPASS>)>>

;"After the connection is made, the same dark window carries a live voice.
  The physical reply at the answer key is still a separate experiment."
<ROUTINE SN-RING-F (CTX)
 <COND (<AND <EQUAL? .CTX ,M-LOOK> ,SN-CALLED>
        <TELL "Nella's voice comes through the mouthpiece. You can ask her about the cancelled stop or the passengers. The double-route box is north." CR>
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
 <COND (<VERB? LISTEN>
        <COND (,SN-CALLED <PERFORM ,V?LISTEN ,SN-NELLA-VOICE>)
              (T <TELL "The mouthpiece is quiet." CR>)>)
       (<AND <VERB? TELL HELLO> <EQUAL? ,PRSO ,SN-RING-PROP>>
        <COND (,SN-CALLED <TELL "Nella is on the line. You can speak to her directly." CR>)
              (T <TELL "The handle sends a call. There’s no voice in the mouthpiece yet." CR>)>)
       (<VERB? EXAMINE> <TELL "A single lead runs to the gauge circuit. Pulling the handle sends a low signal without changing the berth interlock." CR>)
       (<VERB? MOVE>  <SN-DO-CALL>)>>

<ROUTINE SN-PANEL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A cross-connection from the new route to the old. It has been braced with a card to prevent contact on both sides." CR>)
       (<VERB? MOVE> <TELL "Removing it proves whoever installed the circuit feared a false arrival notice more than an unanswered call." CR>)>>

<ROUTINE SN-CRYSTAL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Two scored marks show notes to check for before reporting that the second stop is real." CR>)
       (<VERB? LISTEN> <TELL "You hear a low, rough pulse and then a thin one. The uneven pair is not the emergency call. It sounds like a keyed response from the transfer desk." CR>)>>

<ROUTINE SN-BOXED-PROP-F ()
 <COND (<VERB? EXAMINE TAKE> <TELL "The penny is wedged tight against the wire. Someone has filed two little flats on its edge." CR>)
       (<VERB? LISTEN KNOCK> <SN-HEAR-COIN>)>>

<ROUTINE SN-LOUVER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A flap in the duct leads to the waiting room. The hinge is warm." CR>)
       (<VERB? OPEN MOVE> <SN-DO-WARM>)>>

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

<ROUTINE SN-ANNEX-CHOICES ()
 <COND
 (<EQUAL? ,HERE ,SN-NOTICE>
  <CHOICE "station.annex.notice.examine" "Examine the inspection drum" "examine inspection drum" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.notice.shutter" "Try the outer shutter" "open outer shutter" ,CHOICE-INTERACT 57>
  <CHOICE "station.annex.notice.act" "Turn the inspection drum" "turn inspection drum" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.notice.down" "Go to Ticket Hall" "down" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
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
  <CHOICE "station.annex.length.east" "Go to Signal Valve" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-CONTACT>
  <CHOICE "station.annex.contact.examine" "Examine the contact screw" "examine contact screw" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.contact.act" "Turn the contact screw" "turn contact screw" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.contact.west" "Go to Bell Wire Desk" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-COATWIRE>
  <CHOICE "station.annex.coatwire.examine" "Examine the ice gauge" "examine ice gauge" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.coatwire.act" "Read the ice gauge" "read ice gauge" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.coatwire.east" "Go to Lower Platform" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.coatwire.south" "Go to Heater Sump" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-DRAINPLUG>
  <CHOICE "station.annex.drainplug.examine" "Examine the sump plug" "examine sump plug" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.drainplug.act" "Pull the sump plug" "pull sump plug" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.drainplug.north" "Go to Ice Bridge" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.drainplug.south" "Go to Heater Manifold" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.drainplug.down" "Descend the ladder" "down" ,CHOICE-PROGRESS 75> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-BUNK>
  <CHOICE "station.annex.bunk.examine" "Examine the leather sling" "examine leather sling" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.bunk.act" "Touch the leather sling" "touch leather sling" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.bunk.north" "Go to Freight Office" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.bunk.south" "Go to Service Brake Gallery" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-DOCKET>
  <CHOICE "station.annex.docket.examine" "Examine the late docket" "examine late docket" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.docket.act" "Read the late docket" "read late docket" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.docket.south" "Go to Stretcher Bay" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.docket.east" "Go to Date Press" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-BOGIE>
  <CHOICE "station.annex.bogie.examine" "Examine the axle label" "examine axle label" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.bogie.act" "Read the axle label" "read axle label" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.bogie.ne" "Go to Transfer Archive" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-LEDGER>
  <CHOICE "station.annex.ledger.examine" "Examine the double ledger" "examine double ledger" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.ledger.act" "Read the double ledger" "read double ledger" ,CHOICE-INTERACT 60>
  <COND (<HELD? ,SN-DRAWER-PROP>
         <CHOICE "station.annex.ledger.file" "Fit the call ticket under the ledger clips" "put call ticket on double ledger" ,CHOICE-INTERACT 65>)
        (<IN? ,SN-DRAWER-PROP ,SN-LEDGER-PROP>
         <CHOICE "station.annex.ledger.retrieve" "Lift the call ticket out of the clips" "take call ticket" ,CHOICE-INTERACT 55>)>
  <CHOICE "station.annex.ledger.west" "Go to Date Press" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.ledger.sw" "Go to Bogies on Blocks" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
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
  <CHOICE "station.annex.drawer.south" "Go to Date Press" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-RADIANT>
  <COND (<NOT ,SN-HEATED>
         <CHOICE "station.annex.radiant.vent" "Warm the waiting room" "open vent" ,CHOICE-INTERACT 67>)>
  <CHOICE "station.annex.radiant.examine" "Examine the heater manifold" "examine heater manifold" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.radiant.act" "Touch the heater manifold" "touch heater manifold" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.radiant.north" "Go to Heater Sump" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-BYPASS>
  <CHOICE "station.annex.bypass.examine" "Examine the bypass hatch" "examine bypass hatch" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.bypass.act" "Open the bypass hatch" "open bypass hatch" ,CHOICE-INTERACT 60>)
 (<EQUAL? ,HERE ,SN-RING>
  <CHOICE "station.annex.ring.examine" "Examine the signal handle" "examine signal handle" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.ring.act" "Pull the signal handle" "pull signal handle" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.ring.north" "Go to Double-Route Box" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-PANEL>
  <CHOICE "station.annex.panel.examine" "Examine the blue plug" "examine blue plug" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.panel.act" "Pull the blue plug" "pull blue plug" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.panel.south" "Go to Old Call Box" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.panel.east" "Go to Pitched Glass" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.panel.west" "Go to Second Shift Window" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-CRYSTAL>
  <CHOICE "station.annex.crystal.examine" "Examine the glass resonator" "examine glass resonator" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.crystal.act" "Listen to the glass resonator" "listen to glass resonator" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.crystal.west" "Go to Double-Route Box" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-CURRENT>
  <CHOICE "station.annex.current.examine" "Examine the answer key" "examine answer key" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.current.act" "Push the answer key" "push answer key" ,CHOICE-INTERACT 60>
  <COND (<AND ,SN-ANSWERED ,SN-COIN-CADENCE <NOT ,SN-SECOND-ANSWER>>
         <CHOICE "station.annex.current.tap" "Answer in the coin's rhythm" "knock on answer key" ,CHOICE-INTERACT 65>)>
  <CHOICE "station.annex.current.up" "Go to Shared Pane" "up" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-WINDOW>
  <CHOICE "station.annex.window.coin" "Listen to the penny" "listen to penny" ,CHOICE-INVESTIGATE 68>
  <CHOICE "station.annex.window.examine" "Examine the window catch" "examine window catch" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.window.act" "Pull the window catch" "pull window catch" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.window.south" "Go to Staff Room" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "station.annex.window.east" "Go to Double-Route Box" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-SERVICE-LAUNCH>
  <CHOICE "station.annex.servicelaunch.examine" "Examine the service rail" "examine service rail" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.servicelaunch.north" "Go to Stretcher Bay" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-CISTERN-LANDING>
  <CHOICE "station.annex.cistern.examine" "Examine the warm drum" "examine warm drum" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.cistern.up" "Climb back to Heater Sump" "up" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,SN-CLAIM-OFFICE>
  <CHOICE "station.annex.claim.examine" "Examine the claim cubby" "examine claim cubby" ,CHOICE-INVESTIGATE 70>)
 (<EQUAL? ,HERE ,SN-GOODBYE-PANE>
  <CHOICE "station.annex.goodbye.examine" "Examine the low sash" "examine low sash" ,CHOICE-INVESTIGATE 70>
  <CHOICE "station.annex.goodbye.act" "Raise the low sash" "open low sash" ,CHOICE-INTERACT 60>
  <CHOICE "station.annex.goodbye.down" "Go to Old Signal Room" "down" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>
 <RFALSE>>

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

;"The service launch: sled mechanic removed, room retained as passage."
<ROUTINE SN-SERVICE-LAUNCH-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "A service rail leads north to Stretcher Bay." CR>
        <RTRUE>)>>

;"A claim tag is visible evidence before it can be filed. Showing leaves
  it in hand; giving leaves the real tag on Venn's side of the record."
<SYNTAX SHOW OBJECT (HELD CARRIED HAVE) TO OBJECT (FIND ACTORBIT) (IN-ROOM) = V-SN-SHOW>

<GLOBAL SN-CLAIM-OFFERED <>>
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
        <TELL "The claim glass bends over a cubby broad enough for two open hands. The freight office is south. ">
        <COND (<FSET? ,SN-CLAIM-PORTER ,INVISIBLE>
               <TELL "It catches a rather pale copy of your face.">)>
        <CRLF>
        <RTRUE>)>>

<ROUTINE SN-VENN-DESC (CONTEXT)
 <COND (<NOT <EQUAL? .CONTEXT ,M-OBJDESC>> <RFALSE>)
       (<NOT <IN? ,SN-BOGIE-TWILL ,SN-CLAIM-PORTER>>
        <TELL "A porter with the name VENN pinned upside-down is counting the teeth on a receipt." CR>)>
 <COND (<IN? ,SN-BOGIE-TWILL ,SN-CLAIM-PORTER>
        <TELL "Venn draws a little blue thread through her cuff. Every time it catches, she stops and lets the fold go slack instead of pulling." CR>)>
 <RTRUE>>

<ROUTINE SN-CLAIM-INVITE ()
 <SETG SN-CLAIM-OFFERED T>
 <COND (,SN-CLAIM-PENDING <SETG SN-CLAIM-PENDING <>> <DISABLE <INT I-SN-CLAIM-OFFER>>)>
 <COND (<IN? ,SN-BOGIE-TWILL ,SN-CLAIM-PORTER>
        <TELL "Venn smooths the cloth flat. “One cuff wide. As if somebody measured.”" CR>)
       (T <TELL "Venn puts a thumb over the word PIECES. “I count luggage. Not people.” She picks at a seam. “If you see any blue twill down by the bogies, I could use a little.”" CR>)>>

<ROUTINE I-SN-CLAIM-OFFER ()
 <SETG SN-CLAIM-PENDING <>>
 <DISABLE <INT I-SN-CLAIM-OFFER>>
 <COND (<EQUAL? ,HERE ,SN-CLAIM-OFFICE>
        <CRLF> <SN-CLAIM-INVITE> <RTRUE>)
       (T <SETG SN-CLAIM-OFFERED T> <RFALSE>)>>

<GLOBAL SN-CUFF-MENDED <>>

<ROUTINE SN-CLAIM-PORTER-F ()
 <COND (<AND <EQUAL? ,PRSI ,SN-CLAIM-PORTER> <VERB? SN-SHOW GIVE>>
        <COND (<EQUAL? ,PRSO ,SN-BOGIE-TWILL>
               <COND (<NOT <HELD? ,PRSO>>
                      <TELL "Venn shows you her empty palm without drawing it closer." CR>)
                     (<VERB? SN-SHOW>
                      <TELL "Venn puts the frayed end of her cuff against the glass. “Same blue underneath. If you can spare that piece, I can turn this sleeve down again.”" CR>)
                     (T <MOVE ,PRSO ,SN-CLAIM-PORTER>
                        <COND (<NOT ,SN-CUFF-MENDED> <SETG SN-CUFF-MENDED T> <SCORE-UPD 5>)>
                        <TELL "Venn takes the twill through the hand slot. She lays the cross-stitched cuff flat beside it. “I can leave the other sleeve alone now.”" CR>)>)
              (T
               <TELL "Venn glances at what you're showing her. “Nothing to enter there.”" CR>)>)
       (<EQUAL? ,PRSI ,SN-CLAIM-PORTER> <RFALSE>)
       (<VERB? EXAMINE>
        <TELL "On the underside of her cuff somebody has cross-stitched a mark where she can stop winding it. ">
        <COND (<IN? ,SN-BOGIE-TWILL ,SN-CLAIM-PORTER>
               <TELL "The seam she is holding shut with one finger is already more blue than grey." CR>)
              (<NOT ,SN-CLAIM-OFFERED> <SN-CLAIM-INVITE>)
              (T <TELL "She notices what you're looking at. “Only got one sleeve left that fits,” she says." CR>)>)
       (<VERB? TELL HELLO>
        <COND (<IN? ,SN-BOGIE-TWILL ,SN-CLAIM-PORTER>
               <TELL "“The thread just reaches,” Venn says without looking up. She draws the torn edges together." CR>)
              (T <SN-CLAIM-INVITE>)>)
       (<VERB? TAKE ATTACK RUB>
        <TELL "Your hand meets glass. Venn's doesn't." CR>)>>

<ROUTINE SN-CLAIM-CUBBY-F ()
 <COND (<AND <EQUAL? ,PRSI ,SN-CLAIM-CUBBY> <VERB? PUT PUT-ON>>
        <TELL "The lip slopes back towards you. If you mean to give something to Venn, put it in her hand." CR>)
       (<EQUAL? ,PRSI ,SN-CLAIM-CUBBY> <RFALSE>)
       (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <TELL "There is a pale patch, and a pencil mark where the stack of claims once stopped." CR>)
       (<VERB? CLOSE OPEN>
        <TELL "The cubby has no door; there is room for a hand from either side." CR>)>>

;"Ordinary meltwater keeps its own time."
<GLOBAL SN-CISTERN-DRAINED <>>

<ROUTINE SN-CISTERN-DRUM-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "The drum is warmer above the join than below it. A strip of paper is tucked where a hand could feel the difference before stepping down." CR>)
       (<VERB? KNOCK LISTEN>
        <COND (,SN-CISTERN-DRAINED
               <TELL "Your sound reaches the iron pan overhead, and stops there." CR>)
              (T <TELL "Water answers underneath the copper. You cannot tell right away which note you made." CR>)>)>>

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
        <TELL "A goodbye card lies here. Stairs descend to the old signal room." CR>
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

<ROUTINE SN-GOODBYE-CODA ()
 <COND (<EQUAL? ,SN-GOODBYE-CHOICE 1>
        <COND (<EQUAL? ,STATION-END 1>
               <TELL "At the bottom step, the child tries the one word she chose for arriving. “Home.” Nella waits for her to finish before lifting the bag." CR>)
              (T <TELL "Just before the rail cools, a voice finds the gap after the answering note. “Home,” says the child, as if this will now be true on that side instead." CR>)>)
       (<EQUAL? ,SN-GOODBYE-CHOICE 2>
        <COND (<EQUAL? ,STATION-END 1>
               <TELL "Through a clearing in the carriage window, you get the same small flat hand. The child puts it down only when she can reach the bottom step." CR>)
              (T <TELL "You don't ask for a second answer. In the last light from the shared pane, a small palm stays up until the train has gone." CR>)>)>>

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
