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
 <TELL "From the Heights, the two roofs answer each other one last time. The whole skyline comes back a window at a time." CR CR>>

<ROUTINE MSG-TRAM-RESCUED-NOW ()
 <TELL "You steady the carriage and pass the passengers down, one by one, to the crew's net. The last of them, a boy in a yellow raincoat, holds your hand until both his boots are on the ground. Then he taps your glove twice. (Karma +10.) The way east to the relay station is open." CR>>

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
