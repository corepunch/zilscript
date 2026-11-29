;"Campaign boundary and the opening scene. A round in the initial encounter
  is not a shift. Leave outcomes requiring the tabletop Judge unresolved."
<GLOBAL SW-ENTRY-DAY 1>
<GLOBAL SW-ENTRY-SHIFT 1>
<GLOBAL SW-DAY 1>
<GLOBAL SW-SHIFT 1>
<GLOBAL SW-MAGNETO-ROUND 0>
<GLOBAL SW-MAGNETO-DECISION 0>
<GLOBAL SW-FIRST-BLOOD-PENDING <>>
<GLOBAL SW-SNEAK-ATTACK-PENDING <>>
<SYNTAX ACCEPT OBJECT = V-SW-ACCEPT>
<SYNTAX REFUSE OBJECT = V-SW-REFUSE>
<ROUTINE V-SW-ACCEPT () <TELL "There is no decision about that here." CR>>
<ROUTINE V-SW-REFUSE () <V-SW-ACCEPT>>

<ROUTINE GO ()
 <SETG HERE ,SW-SETUP> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <RPG-PREPARE>
 <COND (<0? ,RPG-PRESET-INDEX> <V-LOOK>)
       (T <RPG-BEGIN ,SW-BEGIN> <SETG CLOCK-WAIT <>>)>
 <MAIN-LOOP> <AGAIN>>

<ROUTINE SW-BEGIN ()
 <SETG SW-DAY ,SW-ENTRY-DAY> <SETG SW-SHIFT ,SW-ENTRY-SHIFT>
 <COND (<AND <EQUAL? ,SW-DAY 1> <EQUAL? ,SW-SHIFT 1>>
        <SETG HERE ,HEROES-PLAIN>
        <TELL "An alien construct took the heroes from Central Park. In space they saw a second construct holding their enemies. The stars vanished and the Beyonder drew scattered pieces of worlds together. He promised each group its greatest desires if it destroyed the other. Galactus and Doctor Doom confronted him and were repelled. The two groups have landed apart on the Battleplanet." CR CR
              "Day 1, Morning: A Matter of Magneto." CR>)
       (T <SETG HERE ,HB-MONITOR> <REMOVE ,SW-MAGNETO>
          <TELL "This encounter starts at Herobase without simulating First Blood." CR>)>
 <MOVE ,WINNER ,HERE>
 <COND (<EQUAL? ,SW-DAY 2>
        <TELL "Day 2, Morning: The Tempest." CR> <SW-TEMPEST-SHIFT ,SW-DAY ,SW-SHIFT>)
       (<EQUAL? ,SW-SHIFT 4>
        <TELL "Day 1, Night: Call of Galactus." CR> <SW-CALL-GALACTUS>)>
 <V-LOOK>>

<ROUTINE SW-FIRST-BLOOD ()
 <COND (<EQUAL? ,RPG-PRESET-INDEX 3>
        <TELL "Iron Man's radar picks up an unidentified object before the attackers appear." CR>)>
 <TELL "The villains crest the ridge, led by Kang and Doctor Octopus. Doom, Galactus and Ultron are absent. This is the start of First Blood." CR>
 <SW-TACTICAL-BOUNDARY>>

<ROUTINE SW-TACTICAL-BOUNDARY ()
 <TELL "The module now requires team placement and a tactical fight. This playtest stops here without assigning an outcome." CR>>

<ROUTINE SW-MAGNETO-F ()
 <COND (<NOT <EQUAL? ,PRSO ,SW-MAGNETO>> <RFALSE>)
       (<VERB? EXAMINE TALK TELL LISTEN>
        <TELL "The Beyonder placed Magneto among the heroes. The heroes must decide whether he is one of them. You may accept or refuse Magneto." CR>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)
       (<VERB? SW-ACCEPT SW-REFUSE>
        <COND (<NOT <0? ,SW-MAGNETO-DECISION>>
               <TELL "You have already made your decision." CR>)
              (<VERB? SW-ACCEPT> <SETG SW-MAGNETO-DECISION 1>
               <TELL "You accept Magneto as one of the heroes." CR>)
              (T <SETG SW-MAGNETO-DECISION 2>
                 <TELL "You do not accept Magneto as one of the heroes." CR>)>
        <RTRUE>)
       (<VERB? RPG-ATTACK>
        <TELL "A fight with Magneto needs the module's tactical rules. No attack or Karma result has been recorded." CR>
        <RTRUE>)>>

<ROUTINE V-WAIT ("OPTIONAL" (NUM 1))
 <COND (<NOT ,RPG-STARTED> <TELL "Choose a hero first." CR>)
       (,SW-FIRST-BLOOD-PENDING <SW-TACTICAL-BOUNDARY>)
       (,SW-SNEAK-ATTACK-PENDING
        <TELL "Day 3, Morning: Sneak Attack requires duty assignments, sector placement and surprise rounds. This test stops before that encounter." CR>)
       (<AND <EQUAL? ,SW-DAY 1> <EQUAL? ,SW-SHIFT 4>>
        <SETG SW-DAY 2> <SETG SW-SHIFT 1>
        <TELL "Day 2, Morning: The Tempest." CR> <SW-TEMPEST-SHIFT ,SW-DAY ,SW-SHIFT>)
       (<EQUAL? ,SW-DAY 1>
        <COND (<L? ,SW-MAGNETO-ROUND 2>
               <SETG SW-MAGNETO-ROUND <+ ,SW-MAGNETO-ROUND 1>>
               <COND (<EQUAL? ,SW-MAGNETO-ROUND 2>
                      <REMOVE ,SW-MAGNETO>
                      <TELL "After the second round Magneto flies away." CR>)
                     (T <TELL "The first round passes." CR>)>)
              (T <SETG SW-SHIFT 2> <SETG SW-FIRST-BLOOD-PENDING T> <SW-FIRST-BLOOD>)>)
       (T <SW-ADVANCE-TEMPEST>)>>

<ROUTINE SW-ADVANCE-TEMPEST ()
 <COND (<L? ,SW-SHIFT 4>
        <SETG SW-SHIFT <+ ,SW-SHIFT 1>>
        <TELL "Day 2, ">
        <COND (<EQUAL? ,SW-SHIFT 2> <TELL "Afternoon.">)
              (<EQUAL? ,SW-SHIFT 3> <TELL "Evening.">)
              (T <TELL "Night.">)>
        <CRLF>
        <SW-TEMPEST-SHIFT ,SW-DAY ,SW-SHIFT>)
       (T <SETG SW-DAY 3> <SETG SW-SHIFT 1>
          <SW-TEMPEST-SHIFT ,SW-DAY ,SW-SHIFT>
          <COND (<G? <STAT ,HERO ,A-HEALTH> 0>
                 <SETG SW-SNEAK-ATTACK-PENDING T>
                 <TELL "Day 3, Morning: Sneak Attack. The next event requires a team and a tactical map." CR>)>)>>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T)) <V-RPG-STATUS>>

<ROUTINE SUGGEST-ACTIONS ()
 <COND (<EQUAL? ,HERE ,SW-SETUP>
        <CHOICE "sw.preset.spider" "Choose Spider-Man" "choose spider-man" ,CHOICE-PROGRESS 100>
        <CHOICE "sw.preset.storm" "Choose Storm" "choose storm" ,CHOICE-PROGRESS 100>
        <CHOICE "sw.preset.iron" "Choose Iron Man" "choose iron man" ,CHOICE-PROGRESS 100>
        <CHOICE "sw.preset.thor" "Choose Thor" "choose thor" ,CHOICE-PROGRESS 100>)
       (T
        <SW-NAVIGATION-CHOICES>
        <COND (<AND ,SW-TEMPEST-ACTIVE <SW-TEMPEST-OUTSIDE? ,HERE>
                    <NOT ,SW-TEMPEST-TRIED> <G? <SW-TEMPEST-POWER-TIER> 0>>
               <CHOICE "sw.tempest.focus" "Control the Tempest" "focus tempest" ,CHOICE-INVESTIGATE 90>)
              (<AND <EQUAL? ,HERE ,HB-MONITOR> ,SW-TEMPEST-MONITOR-DOWN
                    <NOT ,SW-TEMPEST-REPAIR-DUE>
                    <NOT <EQUAL? <SW-TEMPEST-DAMAGE-AT ,HERE> ,SW-TEMPEST-LANDSLIDE>>>
               <CHOICE "sw.tempest.repair" "Repair the monitor" "repair monitor" ,CHOICE-INVESTIGATE 90>)>
        <COND (<AND <IN? ,SW-MAGNETO ,HERE> <0? ,SW-MAGNETO-DECISION>>
               <CHOICE "sw.magneto.accept" "Accept Magneto" "accept magneto" ,CHOICE-INVESTIGATE 100>
               <CHOICE "sw.magneto.refuse" "Refuse Magneto" "refuse magneto" ,CHOICE-INVESTIGATE 99>)>
        <COND (<NOT <OR ,SW-FIRST-BLOOD-PENDING ,SW-SNEAK-ATTACK-PENDING>>
               <CHOICE "sw.wait" "Wait" "wait" ,CHOICE-PROGRESS 80>)>)>>
