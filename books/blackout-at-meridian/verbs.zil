;"General parser actions and their replies."

;"Objects handle story actions first; these are fallback replies."
<ROUTINE V-RPG-ATTACK () <SAY-NO-TARGET>>

<ROUTINE V-RPG-POWER () <SAY-NO-POWER>>

<ROUTINE V-RPG-RESCUE () <SAY-NO-RESCUE>>

<ROUTINE V-RPG-DISABLE () <SAY-NO-CONTROL>>

<ROUTINE V-RPG-STATUS () <PRINT-STATUS ,HERO> <CRLF>>

;"Use the clock's one-shot bypass only from parser verbs. V-RPG-STATUS
  itself is also called by SCORE in some books; SCORE already bypasses the
  clock and would otherwise carry the flag over to the next real action."
<ROUTINE V-RPG-DIAGNOSE ()
 <COND (<NOT ,CLOCK-PAUSED> <SETG CLOCK-WAIT T>)>
 <V-RPG-STATUS>>

;"An on-demand sheet, not a new turn. Read from the same tables as combat
  and sheet export; never derive the stats again from the chosen preset."

<ROUTINE SAY-NO-TARGET () <TELL "That is not a target." CR>>

<ROUTINE SAY-NO-RESCUE () <TELL "Nobody needs rescuing there." CR>>

<ROUTINE SAY-NO-CONTROL () <TELL "That is not a control system." CR>>

<ROUTINE SAY-NO-POWER () <TELL "That does not help." CR>>

<ROUTINE V-BOOK-HELP ()
 <MSG-HELP-HOW>
 <COND (<NOT ,RESCUED> <MSG-HELP-RESCUE <EQUAL? ,HERE ,BRIDGE>>)
       (,MD-RELAY <MD-CITY-HELP>)
       (T <MSG-HELP-RELAY>)>>

<ROUTINE V-BOOK-LISTEN ()
 <COND (<EQUAL? ,HERE ,DISPATCH> <MSG-LISTEN-DISPATCH>)
       (<EQUAL? ,HERE ,BRIDGE>
        <COND (<MD-BRIDGE-CALL-AVAILABLE?> <MD-NOTICE-BRIDGE-CALL>)
              (T <MSG-LISTEN-BRIDGE>)>)
       (<EQUAL? ,HERE ,MD-SORTING-LOFT>
        <TELL "Hangers knock together in Jude's hands. When he stops, you can hear a pencil scratch from across the table." CR>)
       (<EQUAL? ,HERE ,MD-X-COAT-RAMP>
        <COND (,MD-DRIP-RUG-UP <TELL "Warm air hums in the uncovered grille. The voices come from the Sorting Loft, not the floor." CR>)
              (T <TELL "There is a small, steady breath under the rug. From the loft comes the clack of wooden hangers." CR>)>)
       (<NOT <EQUAL? ,HERE ,RELAY>> <TELL "Listen to anything nearby that seems worth checking. Across the city, rain is still falling." CR>)
       (,DISABLED <MSG-LISTEN-RELAY-DRONE-DOWN>)
       (<MD-DRONE-WATCHING-WALL?>
        <TELL "The rotors whine against the far wall, not over the lever. The console's hum is close enough to feel" ,PERIOD>)
       (T <MSG-LISTEN-RELAY>)>>

<ROUTINE MSG-HELP-HOW ()
 <TELL "Type commands such as LOOK, EXAMINE BOARD or NORTH. The tram rescue and relay encounter roll d100 against your ranks. Higher rolls are better. A failure costs Health, and at 0 Health your night is over. District rescues depend on finding a safe route and getting help. DIAGNOSE shows your Health and Karma." CR>>

<ROUTINE MSG-HELP-RESCUE (AT-BRIDGE)
 <COND (.AT-BRIDGE <TELL "You are on the bridge. RESCUE the PASSENGERS before going east. To avoid the risky roll, take the orange strap and tie it to the rails first." CR>)
       (T <TELL "Right now: go north to the bridge and RESCUE the PASSENGERS." CR>)>>

<ROUTINE MSG-HELP-RELAY ()
 <TELL "Right now: in the relay station, STRIKE the DRONE or DISABLE the CONSOLE. USE KIT restores up to 20 Health once, for 10 Karma." CR>>

<ROUTINE MSG-LISTEN-DISPATCH ()
 <TELL "Only the rain on the glass." CR>>

<ROUTINE MSG-LISTEN-BRIDGE ()
 <TELL "Rain, wind, and the cable creaking over the river." CR>>

<ROUTINE MSG-LISTEN-RELAY-DRONE-DOWN ()
 <TELL "The deep hum of the console, and nothing else." CR>>

<ROUTINE MSG-LISTEN-RELAY ()
 <TELL "The deep hum of the console and the high whine of the drone's rotors." CR>>

<ROUTINE V-VERSION () <MSG-VERSION>>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
 <V-RPG-STATUS>>

<ROUTINE V-USE () <MSG-USE>>

<ROUTINE V-MD-SHOW ()
 <TELL CTHE ,PRSI " doesn't know what you want to show about " THE ,PRSO ,PERIOD>>

<ROUTINE V-MD-SNAG ()
 <TELL "You can't get a useful hold on " THE ,PRSO " with " THE ,PRSI ,PERIOD>>
