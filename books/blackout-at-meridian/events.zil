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
 <TELL "From the Heights, the two roofs answer each other one last time. The whole skyline comes back a window at a time." CR CR>>

<ROUTINE MSG-TRAM-RESCUED-NOW ()
 <TELL "You steady the carriage and pass the passengers down, one by one, to the crew's net. The last of them, a boy in a yellow raincoat, holds your hand until both his boots are on the ground. Then he taps your glove twice. (Karma +10.) The way east to the relay station is open." CR>>

<ROUTINE MSG-CONSOLE-WIN ()
 <TELL "On the bridge, the boy in the yellow raincoat points up at the first lit window, and the rescue crew cheers." CR CR
       "Your radio crackles. “Dispatch to the bridge. We can see the lights.”" CR CR
       "THE END: THE LIGHTS OF MERIDIAN" CR CR>>
