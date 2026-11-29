;"Turn interrupts and scene consequences."

<ROUTINE MD-BRIDGE-CALL-AVAILABLE? ()
 <AND ,RESCUED ,MD-RELAY <EQUAL? ,HERE ,BRIDGE> <L? ,MD-BRIDGE-CALL 2>>>

<ROUTINE MD-NOTICE-BRIDGE-CALL ()
 <COND (<0? ,MD-BRIDGE-CALL>
        <SETG MD-BRIDGE-CALL 1>
        <TELL "Two knocks climb the rail from below. The boy in the yellow raincoat has his knuckles on a rail post. He waits, looking up at you" ,PERIOD>)
       (T <TELL "The boy keeps a hand on the rail post, waiting for an answer" ,PERIOD>)>>

<ROUTINE I-MD-BRIDGE-CALL ()
 <COND (<AND <MD-BRIDGE-CALL-AVAILABLE?> <0? ,MD-BRIDGE-CALL>>
        <MD-NOTICE-BRIDGE-CALL>)
       (T <RFALSE>)>>

<ROUTINE MD-CITY-ENDING ()
 <TELL "You throw the bypass lever. The relay takes the load." CR>
 <COND (<EQUAL? ,MD-CREW 1>
        <TELL "The clinic lights come on first. Mara catches the boy handing out blankets with Inez's crew. He puts one around her shoulders while she starts to count again." CR>)
       (T <TELL "The market lights come on first. Tomas holds a lamp low while Inez's crew helps the baker carry her starter back to the stall. They write the names of the first people they'll feed." CR>)>
 <MD-EXTRA-ENDING>
 <COND (<IN? ,MD-COAT-CLAIM ,MD-RETURN-CLIPS>
        <TELL "At the shelter, a girl takes the blue coat your ticket identified. She fits the single red button through its hole and brings it out to the boy waiting just inside, rather than out in the rain." CR>)>
 <COND (<IN? ,MD-CHALK-TUBE ,MD-INSPECTION-BENCH>
        <TELL "Up at the hoist, Salma draws the mark she couldn't reach in the dark. Below it she puts the date, so nobody will spend the next storm wondering whether the beam moved tonight." CR>)>
 <COND (<AND <IN? ,MD-PRACTICE-BELL ,MD-REHEARSAL-HOOK>
             <IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>>
        <TELL "In the clinic, Mina gives her little bell one low note. Two people put down what they are doing and walk to the landing. Nobody runs. She waits until they see her." CR>)>
 <COND (<AND ,MD-LOW-WALK-OPEN <IN? ,MD-RIVER-PENNANT ,MD-SIGNAL-ARM>>
        <TELL "Nabil leads the last two people along the low walk. One stops where the pennant knocks at the pier. The other puts a hand in the small of his back until he moves." CR>)>
 <COND (,MD-UNDERBRIDGE-OPEN
        <TELL "Below the bridge a boy keeps a hand on the low canvas loop, passes it to someone smaller, then goes back and finds it for himself again." CR>)>
 <TELL "From the Heights, the two roofs answer each other one last time. The whole skyline comes back a window at a time." CR CR>>

<ROUTINE MSG-TRAM-RESCUED-NOW ()
 <TELL "You steady " THE ,TRAM " and pass the passengers down, one by one, to " THE ,CREW "'s net. The last of them, a boy in a yellow raincoat, holds your hand until both his boots are on the ground. Then he taps your glove twice." CR>
 <TELL "The way " DIR ,P?EAST " to " THE ,STATION " is open." CR>
 <COND (<NOT <0? ,LAST-ROLL>> <TELL "(Karma +10.)" CR>)>
 <RTRUE>>

<ROUTINE MSG-CONSOLE-WIN ()
 <TELL "On the bridge, the boy in the yellow raincoat points up at the first lit window, and the rescue crew cheers." CR CR
       "Your radio crackles. “Dispatch to the bridge. We can see the lights.”" CR CR
       "THE END: THE LIGHTS OF MERIDIAN" CR CR>>

<ROUTINE MD-ARM-COAT-VOICES ()
 <COND (<L? ,MD-COAT-VOICES 2>
        <ENABLE <QUEUE I-MD-COAT-VOICES 3>>)>>

<ROUTINE I-MD-COAT-VOICES ()
 ;"A local exchange pauses if nobody can hear it, and resumes on return."
 <COND (<OR <NOT <EQUAL? ,HERE ,MD-SORTING-LOFT ,MD-X-COAT-RAMP>>
            <G=? ,MD-COAT-VOICES 2>>
        <DISABLE <INT I-MD-COAT-VOICES>> <RFALSE>)>
 <SETG MD-COAT-VOICES <+ ,MD-COAT-VOICES 1>>
 <COND (<EQUAL? ,MD-COAT-VOICES 1>
        <TELL CR "Someone drops a wooden hanger in " THE ,MD-SORTING-LOFT
         ". “A blue coat, with one red button,” a girl says. Jude slides the hanger across the table. “I can put a coat down as lost. What do I put down when the person comes back for it?”" CR>
        <QUEUE I-MD-COAT-VOICES 3>)
       (T
        <TELL CR "The girl is close enough now that you hear her shoes. “Put down the person first.” There is a pause, then the scratch of Jude's pencil." CR>
        <DISABLE <INT I-MD-COAT-VOICES>>)>
 <RTRUE>>

<ROUTINE MD-ARM-CLAIM-DRY ()
 <COND (<NOT ,MD-CLAIM-DRY> <ENABLE <QUEUE I-MD-CLAIM-DRY 4>>)>>

<ROUTINE I-MD-CLAIM-DRY ()
 ;"Heat continues offstage, but stopped heat never dries a ticket."
 <COND (<OR ,MD-CLAIM-DRY <NOT ,MD-DRIP-RUG-UP>
            <NOT <IN? ,MD-COAT-CLAIM ,MD-DRYING-GRILLE>>>
        <DISABLE <INT I-MD-CLAIM-DRY>> <RFALSE>)>
 <SETG MD-CLAIM-DRY T>
 <DISABLE <INT I-MD-CLAIM-DRY>>
 <COND (<EQUAL? ,HERE ,MD-X-COAT-RAMP>
        <TELL CR "The ticket crackles once. The damp patch lifts and leaves two legible words behind." CR>
        <RTRUE>)
       (T <RFALSE>)>>

<ROUTINE MD-HOIST-START (HIGH)
 <SETG MD-CAGE-DEST-HIGH .HIGH>
 <SETG MD-CAGE-LOW <>>
 <SETG MD-CAGE-HIGH <>>
 <SETG MD-CAGE-PHASE 1>
 <ENABLE <QUEUE I-MD-INSPECTION-CRADLE 3>>
 <RTRUE>>

<ROUTINE I-MD-INSPECTION-CRADLE ()
 <COND (<EQUAL? ,MD-CAGE-PHASE 1>
        <SETG MD-CAGE-PHASE 2>
        <QUEUE I-MD-INSPECTION-CRADLE 3>
        <COND (<AND <IN? ,MD-CHALK-TUBE ,MD-TOOL-CUP>
                    <NOT <IN? ,MD-CAGE-PIN ,MD-CAGE-KEEPER>>>
               <MOVE ,MD-CHALK-TUBE ,MD-HOIST-NET>
               <COND (<EQUAL? ,HERE ,MD-INSPECTION-CRADLE>
                      <TELL CR "Salma goes to catch the chalk tube and thinks better of putting a hand outside the cage. It drops toward the net." CR> <RTRUE>)
                     (<EQUAL? ,HERE ,MD-BEAM-WALK ,MD-SIGNAL-BALCONY>
                      <TELL CR "Something small lands in the safety net instead of going all the way down to the river." CR> <RTRUE>)>)
              (<EQUAL? ,HERE ,MD-INSPECTION-CRADLE>
               <COND (<IN? ,MD-CHALK-TUBE ,MD-TOOL-CUP>
                      <TELL CR "The beam catches the cradle for half a breath. Salma tests the keeper with a finger. The tube stays put." CR>)
                     (T
                      <TELL CR "At the bend, Salma braces her palm against the rail. She waits to speak until it stops humming." CR>)>
               <RTRUE>)>
        <RFALSE>)
       (<EQUAL? ,MD-CAGE-PHASE 2>
        <SETG MD-CAGE-PHASE 0>
        <SETG MD-CAGE-HIGH ,MD-CAGE-DEST-HIGH>
        <SETG MD-CAGE-LOW <NOT ,MD-CAGE-DEST-HIGH>>
        <DISABLE <INT I-MD-INSPECTION-CRADLE>>
        <COND (<OR <EQUAL? ,HERE ,MD-INSPECTION-CRADLE>
                   <AND ,MD-CAGE-HIGH <EQUAL? ,HERE ,MD-CRADLE-HEAD ,MD-SIGHT-SHELF>>
                   <AND ,MD-CAGE-LOW <EQUAL? ,HERE ,MD-CRADLE-FOOT ,MD-CABLE-WELL>>>
               <TELL CR "The cradle settles. “Watch the gap,” says Salma, putting two fingers across the join.">
               <COND (,MD-CAGE-HIGH <TELL " The upper sill is level now.">)
                     (T <TELL " The lower sill is level now.">)>
               <CRLF> <RTRUE>)>)>
 <RFALSE>>

<ROUTINE MD-NOTICE-PRACTICE-BELL ()
 <COND (<AND <NOT ,MD-BELL-NOTICED> <EQUAL? ,HERE ,MD-BELL-BENCH>>
        <SETG MD-BELL-NOTICED T>
        <ENABLE <QUEUE I-MD-EDDA-ROUND 4>>)>>

<ROUTINE I-MD-EDDA-ROUND ()
 <DISABLE <INT I-MD-EDDA-ROUND>>
 <COND (<NOT <IN? ,MD-EDDA ,MD-BELL-BENCH>> <RFALSE>)>
 <MOVE ,MD-EDDA ,MD-REHEARSAL-TURN>
 <COND (<EQUAL? ,HERE ,MD-BELL-BENCH ,MD-RAMP-GALLERY>
        <TELL CR "Edda tests the ramp with the flat of her boot. “I'll wait by the curtain. If you find a note we can bear, try it there.” She takes the turn slowly, leaving the bench empty." CR>
        <RTRUE>)
       (T <RFALSE>)>>

<ROUTINE MD-START-DRIFT ()
 <COND (<AND <NOT ,MD-PENNANT-STARTED> <IN? ,MD-RIVER-PENNANT ,MD-RIVER-CHANNEL>>
        <SETG MD-PENNANT-STARTED T>
        <ENABLE <QUEUE I-MD-PENNANT-DRIFT 5>>)>>

<ROUTINE I-MD-PENNANT-DRIFT ()
 <COND (<IN? ,MD-RIVER-PENNANT ,MD-RIVER-CHANNEL>
        <MOVE ,MD-RIVER-PENNANT ,MD-EDDY-VIEW>
        <QUEUE I-MD-PENNANT-DRIFT 5>
        <COND (<EQUAL? ,HERE ,MD-REACH-GALLERY>
               <TELL CR "One wet corner of the white pennant slips free. A little tug from the current takes it under the wall, toward the counterpool." CR> <RTRUE>)
              (<EQUAL? ,HERE ,MD-COUNTERPOOL>
               <TELL CR "The white pennant comes round the corner, pointed end first, and circles in the counterpool." CR> <RTRUE>)>
        <RFALSE>)
       (<IN? ,MD-RIVER-PENNANT ,MD-EDDY-VIEW>
        <MOVE ,MD-RIVER-PENNANT ,MD-SILT-BASKET>
        <DISABLE <INT I-MD-PENNANT-DRIFT>>
        <COND (<EQUAL? ,HERE ,MD-COUNTERPOOL>
               <TELL CR "The little current lets go. The fabric goes through the outlet toward the wire basket off the pier." CR> <RTRUE>)
              (<EQUAL? ,HERE ,MD-BASKET-PIER>
               <TELL CR "Water rasps at the bottom of the wire basket. Something white stays behind when the water leaves." CR> <RTRUE>)>
        <RFALSE>)>
 <DISABLE <INT I-MD-PENNANT-DRIFT>>
 <RFALSE>>

<ROUTINE MD-ARM-LOW-WALK ()
 <COND (<NOT ,MD-LOW-WALK-OPEN>
        <ENABLE <QUEUE I-MD-LOW-WALK 4>>)>>

<ROUTINE I-MD-LOW-WALK ()
 <DISABLE <INT I-MD-LOW-WALK>>
 <COND (<OR ,MD-LOW-WALK-OPEN <NOT <IN? ,MD-RIVER-PENNANT ,MD-SIGNAL-ARM>>> <RFALSE>)>
 <SETG MD-LOW-WALK-OPEN T>
 <MOVE ,MD-NABIL ,MD-SIGNAL-APRON>
 <COND (<EQUAL? ,HERE ,MD-SIGNAL-APRON ,MD-TURN-ARCH>
        <TELL CR "Nabil sees the white pennant clear the pier stone. The latch knocks against the arch. He comes through the turn gate, walks it once and leaves it open." CR> <RTRUE>)
       (T <RFALSE>)>>

<ROUTINE MD-DISPATCH-CREW (ROUTE)
 <SETG MD-CREW .ROUTE>
 <SETG MD-CREW-PHASE 0>
 <ENABLE <QUEUE I-MD-CREW-WALK 2>>>

<ROUTINE I-MD-CREW-WALK ()
 <COND (<0? ,MD-CREW-PHASE>
        <SETG MD-CREW-PHASE 1>
        <MOVE ,MD-DECKHAND ,MD-FOOTWAY>
        <QUEUE I-MD-CREW-WALK 2>
        <COND (<EQUAL? ,HERE ,MD-QUAY ,MD-FOOTWAY>
               <TELL CR "The last pair of boots leaves the quay. Inez walks at the head, following the white side of the detour board." CR> <RTRUE>)>
        <RFALSE>)
       (<EQUAL? ,MD-CREW-PHASE 1>
        <SETG MD-CREW-PHASE 2>
        <MOVE ,MD-DECKHAND ,MD-TRIAGE>
        <QUEUE I-MD-CREW-WALK 1>
        <COND (<EQUAL? ,HERE ,MD-FOOTWAY ,MD-TRIAGE>
               <TELL CR "A wet sleeve brushes the incident board. Inez checks that the last of the crew has made the junction before she points ">
               <COND (<EQUAL? ,MD-CREW 1> <TELL "north">) (T <TELL "west">)>
               <TELL ,PERIOD> <RTRUE>)>
        <RFALSE>)
       (<EQUAL? ,MD-CREW-PHASE 2>
        <SETG MD-CREW-PHASE 3>
        <DISABLE <INT I-MD-CREW-WALK>>
        <COND (<EQUAL? ,MD-CREW 1>
               <MOVE ,MD-DECKHAND ,MD-AMBULANCE-BAY>
               <COND (<EQUAL? ,HERE ,MD-AMBULANCE-BAY ,MD-TRIAGE>
                      <TELL CR "From the bay, one clean knock on the ramp rail. The crew has reached the clinic." CR> <RTRUE>)>)
              (T <MOVE ,MD-DECKHAND ,MD-SERVICE-COURT>
                 <COND (<EQUAL? ,HERE ,MD-SERVICE-COURT ,MD-MARKET-ARCADE ,MD-TRIAGE>
                        <TELL CR "A scrape comes from the market steps. Inez has stopped a short way below the loaded cart to test the ground." CR> <RTRUE>)>)>)>
 <RFALSE>>
