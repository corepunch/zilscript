;"Character setup and mechanics."

;"The Water That Answers character mechanics, status and setup.
   The reader only consumes the exported character cards and sheet."

<CONSTANT CHARACTER-SIZE 32>
<CONSTANT MAX-OFFSET 16>
;"Live character data. The active profile is copied once."
<GLOBAL HERO <ITABLE 32 0>>
<GLOBAL HERO-NAME <ITABLE 33 (BYTE) 0>>
<GLOBAL LAST-ROLL 0>
<GLOBAL LAST-TIER 0>

;"Attributes and resources"
<ROUTINE STAT (TBL ATTR) <GET .TBL .ATTR>>
<ROUTINE SET-STAT (TBL ATTR N) <PUT .TBL .ATTR .N> .N>
<ROUTINE MAX-STAT (TBL ATTR) <GET .TBL <+ .ATTR ,MAX-OFFSET>>>

;"A resource starts full."
<ROUTINE SET-RESOURCE (TBL ATTR MAX)
 <PUT .TBL <+ .ATTR ,MAX-OFFSET> .MAX>
 <PUT .TBL .ATTR .MAX>
 .MAX>

;"Spending refuses (false) when the resource is short or N is not positive."

;"Gaining stops at the maximum and returns what was gained."
<ROUTINE GAIN (TBL ATTR N "AUX" ROOM)
 <SET ROOM <- <MAX-STAT .TBL .ATTR> <STAT .TBL .ATTR>>>
 <COND (<L? .N .ROOM> <SET ROOM .N>)>
 <COND (<L? .ROOM 0> <SET ROOM 0>)>
 <SET-STAT .TBL .ATTR <+ <STAT .TBL .ATTR> .ROOM>>
 .ROOM>

;"Losing stops at zero and returns what was lost."
<ROUTINE LOSE (TBL ATTR N "AUX" HAVE)
 <SET HAVE <STAT .TBL .ATTR>>
 <COND (<L? .N 0> <SET N 0>)>
 <COND (<L? .HAVE .N> <SET N .HAVE>)>
 <SET-STAT .TBL .ATTR <- .HAVE .N>>
 .N>

;"Roll once; the check succeeds when the tier reaches REQUIRED."
<ROUTINE CHECK (TBL ATTR DIFFICULTY REQUIRED "AUX" ROLL TIER)
 <SET ROLL <RANDOM 100>>
 <SET TIER <INV-GRADE .TBL .ATTR .DIFFICULTY .ROLL>>
 <SETG LAST-ROLL .ROLL>
 <SETG LAST-TIER .TIER>
 <REPORT-CHECK .TBL .ATTR .DIFFICULTY .ROLL .TIER>
 <COND (<L? .TIER .REQUIRED> <RFALSE>) (T <RTRUE>)>>

;"The book's report of a check, e.g. 'Rank 30; d100 57; success.': the
  story's labels for what was rolled against (CHECK-TERMS), the roll, and the
  tier's name (TIER-NAME)."
<ROUTINE REPORT-CHECK (TBL ATTR DIFFICULTY ROLL TIER)
 <CHECK-TERMS .TBL .ATTR .DIFFICULTY>
 <TELL " " N .ROLL "; ">
 <TIER-NAME .TIER>
 <TELL "." CR>>

;"An archetype is an LTABLE of starting values for attributes 1, 2, ...
  BECOME copies them, remembers the archetype, and then derives the
  rest (resources, maxima)."
<ROUTINE BECOME (TBL KIND "AUX" (I 1) N)
 <SET N <GET .KIND 0>>
 <REPEAT ()
  <COND (<G? .I .N> <RETURN>)>
  <PUT .TBL .I <GET .KIND .I>>
  <SET I <+ .I 1>>>
 <PUT .TBL 0 .KIND>
 <DERIVE-CHARACTER .TBL>
 .TBL>

<ROUTINE BECAME? (TBL) <NOT <0? <GET .TBL 0>>>>

;"The sheet shows SHEET-LAYOUT's attributes, two to a line, by the
  story's labels. A resource with a ceiling shows 'now/max'."
<ROUTINE PRINT-SHEET-ENTRY (TBL ATTR)
 <ATTR-NAME .ATTR>
 <TELL ": " N <STAT .TBL .ATTR>>
 <COND (<==? .ATTR ,A-COMPOSURE> <TELL "/" N <MAX-STAT .TBL .ATTR>>)>>

<ROUTINE PRINT-SHEET (TBL "AUX" (I 1) N)
 <SET N <GET ,SHEET-LAYOUT 0>>
 <REPEAT ()
  <COND (<G? .I .N> <RETURN>)>
  <PRINT-SHEET-ENTRY .TBL <GET ,SHEET-LAYOUT .I>>
  <COND (<NOT <G? <+ .I 1> .N>> <TELL ", "> <PRINT-SHEET-ENTRY .TBL <GET ,SHEET-LAYOUT <+ .I 1>>>)>
  <CRLF>
  <SET I <+ .I 2>>>>

<ROUTINE PRINT-STATUS (TBL)
 <TELL "Composure " N <STAT .TBL ,A-COMPOSURE>
       " of " N <MAX-STAT .TBL ,A-COMPOSURE> ".">>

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
 <COND (<BECAME? ,HERO> <PRINT-STATUS ,HERO> <CRLF>)
       (T <SAY-NO-STATUS>)>>

;"Use the clock's one-shot bypass only from parser verbs. V-RPG-STATUS
  itself is also called by SCORE in some books; SCORE already bypasses the
  clock and would otherwise carry the flag over to the next real action."
<ROUTINE V-RPG-DIAGNOSE ()
 <COND (<NOT ,CLOCK-PAUSED> <SETG CLOCK-WAIT T>)>
 <V-RPG-STATUS>>

;"The original parser spelling is also accepted in an RPG."
<SYNTAX STATUS = V-RPG-CHARACTER>
<SYNONYM STATUS STAT STATS>

;"An on-demand sheet, not a new turn. Read from the same tables as combat
  and sheet export; never derive the stats again from the chosen preset."
<ROUTINE V-RPG-CHARACTER ()
 <COND (<NOT ,CLOCK-PAUSED> <SETG CLOCK-WAIT T>)>
 <COND (<NOT <BECAME? ,HERO>> <SAY-NO-CHARACTER>)
       (T <COND (<NAMED?> <PRINT-NAME> <CRLF>)>
          <COND (<G? ,RPG-PRESET-INDEX 0>
                 <STATUS-PROFILE> <RPG-PRESET-TITLE ,RPG-PRESET-INDEX> <CRLF>)>
          <PRINT-SHEET ,HERO>)>>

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

;"Report the same ordered rows and live resources used by PRINT-SHEET.
  The host owns the export format and escaping."
<ROUTINE EXPORT-SHEET-RANKS (TBL "AUX" (I 1) N A)
 <SET N <GET ,SHEET-LAYOUT 0>>
 <REPEAT ()
  <COND (<G? .I .N> <RETURN>)>
  <SET A <GET ,SHEET-LAYOUT .I>>
  <INVESTIGATOR-SHEET-ROW .TBL .A>
  <SET I <+ .I 1>>>>

;"Optional pre-game contract. Books define stable IDs and archetype tables,
  plus display title/summary callbacks. Reading the catalog initializes
  only a scratch character: no player, clocks, world or RNG are touched."
<GLOBAL RPG-PRESETS 0>
<GLOBAL RPG-PREVIEW <ITABLE 32 0>>
<GLOBAL RPG-PRESET-INDEX 0>
<GLOBAL RPG-PRESET-NAME <>>

<ROUTINE RPG-PRESET-COUNT ()
 <COND (<0? ,RPG-PRESETS> 0) (T <GET ,RPG-PRESETS 0>)>>

<ROUTINE RPG-PRESET-AT (INDEX)
 <COND (<OR <L? .INDEX 1> <G? .INDEX <RPG-PRESET-COUNT>>> <RFALSE>)
       (T <GET ,RPG-PRESETS .INDEX>)>>

<ROUTINE RPG-CLEAR-PREVIEW ("AUX" (I 0))
 <REPEAT ()
  <COND (<==? .I ,CHARACTER-SIZE> <RETURN>)>
  <PUT ,RPG-PREVIEW .I 0>
  <SET I <+ .I 1>>>>

<ROUTINE RPG-EXPORT-PRESETS ("AUX" (I 1) ENTRY ID TITLE DESC)
 <REPEAT ()
  <SET ENTRY <RPG-PRESET-AT .I>>
  <COND (<NOT .ENTRY> <RETURN>)>
  <TELL <GET .ENTRY 0>> <SET ID <TAKE-OUTPUT>>
  <RPG-PRESET-TITLE .I> <SET TITLE <TAKE-OUTPUT>>
  <RPG-PRESET-SUMMARY .I> <SET DESC <TAKE-OUTPUT>>
  <SETUP-PRESET .ID .TITLE .DESC>
  <RPG-CLEAR-PREVIEW>
  <BECOME ,RPG-PREVIEW <GET .ENTRY 1>>
  <EXPORT-SHEET-RANKS ,RPG-PREVIEW>
  <SET I <+ .I 1>>>
 <RPG-CLEAR-PREVIEW>>

;"Used by a host before GO, and by the parser-only setup for compatibility.
  The host passes a validated display name, not a parser command."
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
<SYNONYM DIAGNOSE HEALTH>

<ROUTINE STATUS-PROFILE () <TELL "Profile: ">>

<ROUTINE SAY-NO-PROFILE () <TELL "That is not a profile." CR>>
<ROUTINE SAY-NO-NAME () <TELL "That has no name to give." CR>>
<ROUTINE SAY-NO-STATUS () <TELL "Open a case file first." CR>>
<ROUTINE SAY-NO-CHARACTER () <TELL "Choose a character first." CR>>

;"Skill percentages, evidence attempts and bounded composure."
<CONSTANT A-MEDICINE 1>
<CONSTANT A-INTERVIEW 2>
<CONSTANT A-REPAIR 3>
<CONSTANT A-COMPOSURE 4>
<CONSTANT INV-REGULAR 1>
<CONSTANT INV-HARD 2>
<CONSTANT INV-EXTREME 5>
<CONSTANT INV-READY 0>
<CONSTANT INV-FAILED 1>
<CONSTANT INV-SOLVED 2>
<CONSTANT INV-SPENT 3>

<GLOBAL SHEET-LAYOUT <LTABLE A-MEDICINE A-INTERVIEW A-REPAIR A-COMPOSURE>>

<ROUTINE DERIVE-CHARACTER (TBL)
 <SET-RESOURCE .TBL ,A-COMPOSURE <STAT .TBL ,A-COMPOSURE>>>

<ROUTINE INV-TARGET (VALUE DIFFICULTY)
 <COND (<OR <L? .VALUE 0> <G? .VALUE 100>
            <NOT <EQUAL? .DIFFICULTY ,INV-REGULAR ,INV-HARD ,INV-EXTREME>>> 0)
       (T </ .VALUE .DIFFICULTY>)>>

<ROUTINE INV-GRADE (TBL ATTR DIFFICULTY ROLL)
 <COND (<AND <G? .ROLL 0> <NOT <G? .ROLL <INV-TARGET <STAT .TBL .ATTR> .DIFFICULTY>>>> 1)
       (T 0)>>

;"Book-owned one-cell attempt record, shared by all approaches to one
  opportunity. Invalid or repeated actions consume no roll. -1 is blocked."
<ROUTINE INV-ATTEMPT (STATE TBL ATTR DIFFICULTY PUSH?)
 <COND (<NOT <==? <GET .STATE 0> <COND (.PUSH? ,INV-FAILED) (T ,INV-READY)>>>
        -1)
       (<CHECK .TBL .ATTR .DIFFICULTY 1>
        <PUT .STATE 0 ,INV-SOLVED> 1)
       (T <PUT .STATE 0 <COND (.PUSH? ,INV-SPENT) (T ,INV-FAILED)>> 0)>>

;"The adventure chooses when a shock may happen and supplies the two losses."
<ROUTINE INV-SHOCK (TBL SMALL LARGE "AUX" BEFORE)
 <SET BEFORE <STAT .TBL ,A-COMPOSURE>>
 <COND (<CHECK .TBL ,A-COMPOSURE ,INV-REGULAR 1>
        <LOSE .TBL ,A-COMPOSURE .SMALL>)
       (T <LOSE .TBL ,A-COMPOSURE .LARGE>)>
 <- .BEFORE <STAT .TBL ,A-COMPOSURE>>>

<ROUTINE ATTR-NAME (ATTR)
 <COND (<==? .ATTR ,A-MEDICINE> <TELL "Medicine">)
       (<==? .ATTR ,A-INTERVIEW> <TELL "Interview">)
       (<==? .ATTR ,A-REPAIR> <TELL "Repair">)
       (<==? .ATTR ,A-COMPOSURE> <TELL "Composure">)>>

<ROUTINE TIER-NAME (TIER)
 <COND (<0? .TIER> <TELL "failure">) (T <TELL "success">)>>

<ROUTINE CHECK-TERMS (TBL ATTR DIFFICULTY)
 <TELL "d100; need " N <INV-TARGET <STAT .TBL .ATTR> .DIFFICULTY> " or less; rolled">>

<ROUTINE INVESTIGATOR-SHEET-ROW (TBL ATTR)
 <ATTR-NAME .ATTR>
 <SHEET-ROW <TAKE-OUTPUT> <STAT .TBL .ATTR>
  <COND (<==? .ATTR ,A-COMPOSURE> <MAX-STAT .TBL .ATTR>) (T 0)>
  <COND (<==? .ATTR ,A-COMPOSURE> "resources") (T "abilities")>>>

;"District actions."

<SYNTAX TURN OBJECT (FIND TURNBIT) (HELD CARRIED ON-GROUND IN-ROOM) = V-TURN-BARE>

<ROUTINE V-TURN-BARE () <TELL "It does not turn." CR>>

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

<ROUTINE WT-SWITCH-BAY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The tracing shows where circuit C leaves the human exchange. The handoff is marked on the meter downstairs." CR> <RTRUE>)
       (<VERB? READ>
        <COND (T <SETG WT-CHART-READ T> <TELL "There are two strokes for voices and one for mains. The third stroke runs to the meter bank, not the gate." CR>)> <RTRUE>)>>

<ROUTINE WT-OPERATOR-BOOTH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Both earpieces are wired into the exchange, but only the left one has a microphone return." CR> <RTRUE>)
       (<VERB? LISTEN>
        <TELL "The right cup carries the breathing in the old recording. The left cup carries a fan that is turning now." CR> <RTRUE>)>>

<ROUTINE WT-CLOCK-GALLERY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The middle clock is hinged, not stalled. Turning it would expose the stamping plate." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "Its back was stamped AFTER DISCONNECT. Someone needed one clock to run after the others stopped." CR> <RTRUE>)>>

<ROUTINE WT-METER-BANK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The white needle has settled in an inked crescent, not against its stop." CR> <RTRUE>)
       (<VERB? KNOCK>
        <TELL "The needle kicks with the third click of the tape. A sound could cross the bridge even if the gate motor could not." CR> <RTRUE>)>>

<ROUTINE WT-FUSE-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The fuse mount has been reseated around a deliberate copper jumper. There is no sign of a short." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "The jury-rigged jumper was fitted by hand, after the mains had already been isolated." CR> <RTRUE>)>>

<ROUTINE WT-CABLE-WELL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The broken conduit forms a shallow U beneath the sill. Someone covered the open end with a plate." CR> <RTRUE>)
       (<VERB? LISTEN>
        <TELL "From the dead end comes the ringing of a telephone that is not connected to this exchange." CR> <RTRUE>)>>

<ROUTINE WT-PATCH-BALCONY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A chalk arrow directs you to the selector. The chart in the switch bay explains which branch is safe to isolate." CR> <RTRUE>)
       (<VERB? MOVE>
        <COND (,WT-ISOLATED <TELL "The public branch is already isolated." CR>) (<NOT ,WT-CHART-READ> <TELL "The worn labels look identical. Read the wiring chart in the switch bay before you pull anything." CR>) (T <SETG WT-ISOLATED T> <TELL "You isolate the exchange from the gate relay. The spare call does not stop, but now it cannot travel to a live public line." CR>)> <RTRUE>)>>

<ROUTINE WT-COUNTER-RELAY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The shunt is stamped C/4, then again with a second set of initials. It could fit the black test socket in the island sampler." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,WT-COUNTER-RELAY-PROP ,WINNER>>>
        <TELL "One face of the shunt is warm, though neither rail touches it." CR> <RFALSE>)>>

<ROUTINE WT-TELEPHONE-WALK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The small plate is sprung for a quick look at the conductor behind it." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "Two cloth sheaths appear. One is rotted. The one still carrying the voice was pulled through recently." CR> <RTRUE>)>>

<ROUTINE WT-SURVEY-LANDING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The map has one depression where the relief should show an island." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "A boundary pin has been driven over the omitted island. Under your thumb it is rough, not worn smooth like the others." CR> <RTRUE>)>>

<ROUTINE WT-HIGH-MARK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Pencil crosses mark previous high water. The newest cross was made below the oldest layer of scale." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "The last named flood was nineteen years ago. A witness has dated a lower mark this morning." CR> <RTRUE>)>>

<ROUTINE WT-STONE-GAGE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The two shutters are hinged to protect a paper screen from the spray." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "The dry reading goes DOWN as you lift the shutter. The live measurement is coming from underneath the riverbed." CR> <RTRUE>)>>

<ROUTINE WT-FLOOD-DOOR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The broad cast door is bolted through to the next bay." CR> <RTRUE>)
       (<VERB? KNOCK>
        <TELL "The knock comes back three times. The third sound is soft and close, like knuckles on your side of the door." CR> <RTRUE>)>>

<ROUTINE WT-SURVEY-BED-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "One reference stud has an arrow with a short shaft. Its collar can be turned to uncover an old number." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "The collar reveals a zero below the currently published river bed. Somebody chose a wrong datum to make the flooded bay disappear." CR> <RTRUE>)>>

<ROUTINE WT-CRACK-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The micrometer glass keeps a record of movement between the halves of the joint." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "The gauge drags under a light touch. The crack has recently closed, not opened." CR> <RTRUE>)>>

<ROUTINE WT-OUTFLOW-BEND-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A dry bellows is fitted over the sample pipe. A puff would show where that pipe ends." CR> <RTRUE>)
       (<VERB? PUSH>
        <TELL "Air comes back from two mouths in the channel. What the plan called a dead end is an active branch." CR> <RTRUE>)>>

<ROUTINE WT-ROOST-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The maintenance tick marks end where boots can stand without wet ankles." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "NO RESPONSE BELOW THIS LINE has been written upside down: it was meant to be read by someone climbing out, not someone looking down." CR> <RTRUE>)>>

<ROUTINE WT-MAP-CABINET-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The cabinet contains the blank registration board that should hold a whole second survey." CR> <RTRUE>)
       (<VERB? OPEN>
        <COND (T <SETG WT-MAP-COPY T> <TELL "One scraped-out tracing still shows a crawlway between the original gate and the rescue slip. It is not drawn on the public plan." CR>)> <RTRUE>)>>

<ROUTINE WT-INSTRUCTION-HALL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The stand teaches a door release with the actual weight of the lock removed." CR> <RTRUE>)
       (<VERB? PUSH>
        <TELL "Push or pull, the mock latch gives before its pointer moves. A trainee could count on a false success." CR> <RTRUE>)>>

<ROUTINE WT-HEARING-BENCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The fork hangs far enough from the board to vibrate without hitting it." CR> <RTRUE>)
       (<VERB? LISTEN>
        <COND (T <SETG WT-HUMAN-BEAT T> <TELL "The left prong gives the same falling beat the work order labels as a human breath." CR>)> <RTRUE>)>>

<ROUTINE WT-RESCUE-MOCKUP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The harness can be tugged where a second worker would hold it. The return webbing has a worn white handprint." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "At the other end the knot lands at exactly adult shoulder height. There had to be another person in the flooded bay." CR> <RTRUE>)>>

<ROUTINE WT-LIFELINE-STORE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The crank turns through an unusual free arc before touching the ratchet." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "Half an arm-span goes slack silently. A worker could have been pulled under before the lookout heard the ratchet." CR> <RTRUE>)>>

<ROUTINE WT-INSTRUCTOR-BOX-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "An instructor has drawn the release signal twice and then crossed out the second drawing." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "One tap means SEND HELP. Three mean HOLD THE GATE. The caller's second voice is asking for the wrong signal." CR> <RTRUE>)>>

<ROUTINE WT-BREATHING-RIG-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The hood is too stiff to unfold without starting at the seam." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "The name patch says E. Reed, not the name in the transcript. Somebody updated the paper but not the training kit." CR> <RTRUE>)>>

<ROUTINE WT-LAUNCH-GANTRY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A spring catch holds the boat trainer vertically clear of the floor." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "The catch opens toward the wall where a second worker would stand, not toward the water. It was possible to release a boat without being seen." CR> <RTRUE>)>>

<ROUTINE WT-WASHDOWN-RACK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A white cloth patch carries the printed name of Elin Reed. An embossed safety register ought to still accept it." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,WT-WASHDOWN-RACK-PROP ,WINNER>>>
        <TELL "The stitch holes are dry; it was cut off a wet coat and brought here." CR> <RFALSE>)>>

<ROUTINE WT-ASSESSMENT-DESK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The register classifies failed runs in red and successful rescues in pencil." CR> <RTRUE>)
       (<VERB? READ>
        <COND (,WT-SIGNED <TELL "You already recorded Elin Reed's rescue qualification." CR>) (<NOT <IN? ,WT-WASHDOWN-RACK-PROP ,WINNER>> <TELL "An embossed imprint has to match the name patch from the washdown rack." CR>) (T <SETG WT-SIGNED T> <TELL "The name patch fits the embossing on the training register. Elin Reed passed the rescue drill three weeks before Gate Four jammed. She cannot have been an unnamed substitute." CR>)> <RTRUE>)>>

<ROUTINE WT-ISLAND-APPROACH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The marker is rotten through except for an iron number plate." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "The Island was not one of the numbered gate bays. It is a place somebody could shelter outside the motor current." CR> <RTRUE>)>>

<ROUTINE WT-RUBBLE-SLIP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The wheels of the sloping cradle are fixed at the same angle, as if made for one narrow boat." CR> <RTRUE>)
       (<VERB? PUSH>
        <TELL "Pushing it half a handspan lines up the grooves. The launch was taken back into service long after the slip was listed as blocked." CR> <RTRUE>)>>

<ROUTINE WT-SAMPLERS-NOOK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The sampler tang has the same C/4 prefix as the numbered shunt. An insulated inspection point leads into the gate return." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <COND (,WT-PROVEN <TELL "You already proved the return source locally." CR>) (<NOT <IN? ,WT-COUNTER-RELAY-PROP ,WINNER>> <TELL "You would need the numbered shunt from the counter relay to get a reliable local test." CR>) (T <SETG WT-PROVEN T> <TELL "The insulated needle moves over its witness line. The call is in the island return even with the telephone exchange disconnected." CR>)> <RTRUE>)>>

<ROUTINE WT-REED-BED-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A screen of willow hides the edge of the approach. One tie seems much younger than the others." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "Beneath the fastener is a strip of station safety tape. Someone has been coming here and leaving no name." CR> <RTRUE>)>>

<ROUTINE WT-SPAN-FOOTING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The stone pier is old. The bright grease in the bearing slots is not." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Under the water the foot feels warm. A motor is still capable of drawing power from this side." CR> <RTRUE>)>>

<ROUTINE WT-HIDE-OF-BELLS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A jar makes a neat rain cover without muffling the sound completely." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "You lift the jar. The bell is screwed down, but not connected. Someone was testing a substitute alarm for the men on the island." CR> <RTRUE>)>>

<ROUTINE WT-RESCUE-SLIP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The rope of the lifebuoy has been spliced at a different point from its twin on the wall." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "The rope stops short of the waterline. The real rescue could only have happened from a boat, not from the island's edge." CR> <RTRUE>)>>

<ROUTINE WT-ROPE-LOFT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The jacket has an old diagonal repair where a wet belt might tear through." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "You turn the cuff back. The narrow inside seam holds two small perforations. It belonged to the same rescue harness as the training dummy." CR> <RTRUE>)>>

<ROUTINE WT-SHINGLE-PERCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The vane has no compass letters. Its maker used it to match current direction from above." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "Pointed across the flow, its short plate throws a line of light onto the hidden sourceline below the gate." CR> <RTRUE>)>>

<ROUTINE WT-RELAY-STAIR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The coil core has been stripped thin enough to pick up signal without a physical line." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "The third click sounds through your thumb. The investigator on the tape was riding the switching circuit." CR> <RTRUE>)>>

<ROUTINE WT-MESSAGE-LANDING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The carriage can stamp either a message received or a message merely punched for delivery." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "The times are all outgoing. The station never received a reply to the original distress call." CR> <RTRUE>)>>

<ROUTINE WT-CAPSTAN-CROWN-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A small capstan may have swung the antenna before overhead power arrived." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "Its detent points downriver, toward the island. The original emergency signal was meant to pass across water, not along the public wire." CR> <RTRUE>)>>

<ROUTINE WT-INTERLOCK-CAGE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The end of the catch is plated in newer metal than the rest." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "The pawl presses into a recess cut by hand. Whoever fitted the duplicate gate circuit could hold the interlock closed from outside the cage." CR> <RTRUE>)>>

<ROUTINE WT-CALL-REGISTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The face shows a count instead of a volume. The last digit cannot be zeroed by its own switch." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "The station dialled one address twice. The second time it did not even wait for the call to connect." CR> <RTRUE>)>>

<ROUTINE WT-DRAIN-LOOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The loom keeps the terminal ends from touching. A few teeth are free of corrosion." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Two cables lift as one. A listening pair was taped onto Gate Four without opening the building end." CR> <RTRUE>)>>

<ROUTINE WT-LAMP-TEST-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The lamp has a separate test switch with a position marked LOW WATER." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "The supply drops when you throw it. The warning for low water was tied to a live rise from the other side of the island." CR> <RTRUE>)>>

<ROUTINE WT-RECORDER-NICHE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The unmagnetized length of tape serves as a divider. A moving replay cannot copy what is on it." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,WT-RECORDER-NICHE-PROP ,WINNER>>>
        <TELL "An old grease-pencil line reads KEEP ONE INCH SILENT. The third speaker appeared in an intentional silence." CR> <RFALSE>)>>

<ROUTINE WT-COPPER-CISTERN-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The float arm bends almost at a right angle above the top of the basin." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "The contact clicks only on the way up. In the old recording, the third click must have been a rising current alarm, not a closing gate." CR> <RTRUE>)>>

<ROUTINE WT-SILL-CORRIDOR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The broad disc is a warning board on a single pin, with a faded arrow and nothing else obvious." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <COND (T <SETG WT-SAFETY-READ T> <TELL "The reverse reads: ISOLATE THE RETURN BEFORE RELEASING HAND LATCH. A hand operation can be recorded even on a dead circuit." CR>)> <RTRUE>)>>

<ROUTINE WT-BALANCING-PIT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The bottom of the concrete weight is wet, though the whole pit is dry." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "It drips twice, then waits one second and drips once more. The breathing interval on the voice track has a physical source." CR> <RTRUE>)>>

<ROUTINE WT-HAND-LATCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The gate latch is a manual safety release, not a lock. The warning in the sill corridor gives the safe sequence." CR> <RTRUE>)
       (<VERB? MOVE>
        <COND (,WT-RELEASED <TELL "The gate latch is at rest; the duplicate feed remains isolated." CR>) (<NOT <AND ,WT-SAFETY-READ ,WT-ISOLATED>> <TELL "Do not force a manual release against a live return. Read the warning disk and isolate the exchange feed first." CR>) (T <SETG WT-RELEASED T> <TELL "You move the latch against residual pressure. The west guide frees; the duplicate feed is now isolated mechanically as well as electrically." CR>)> <RTRUE>)>>

<ROUTINE WT-RELIEF-CHANNEL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The relief wheel has its slot set against a white register line." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "The seep narrows at the register mark. Someone had trimmed the bypass to leak quietly through the night." CR> <RTRUE>)>>

<ROUTINE WT-GATE-TUNNEL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The collar's brass screws have no heads. They were filed down after the bush was installed." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "Under the collar is a slip of reversed cloth stamped C/4. It was cut from an electrician's roll, not a gate fitter's bushel." CR> <RTRUE>)>>

<ROUTINE WT-BEARING-WALK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The steel slide could move the end of the gate without exposing the whole linkage." CR> <RTRUE>)
       (<VERB? PUSH>
        <TELL "Moved just one notch, it reveals a chalked arrow pointing toward the wet side. Somebody closed the gate from where the cassette says no one stood." CR> <RTRUE>)>>

<ROUTINE WT-WEIR-BRIDGE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The bucket is weighted to reach the base of the weir." CR> <RTRUE>)
       (<VERB? LISTEN>
        <TELL "It touches down at once. Another call comes up a beat later from below what must be the ground." CR> <RTRUE>)>>

<ROUTINE WT-BLIND-OPENING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The stretch of mortar around the one standing brick is soft under a nail." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "The center of the repair is not masonry. Someone hammered a thick rubber patch over the former voice pipe." CR> <RTRUE>)>>

<ROUTINE WT-BAFFLE-YARD-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The movable screen stops large objects but still lets the water by." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Lifted clear, it releases a little sprig with a faded red thread. The dark current turns out to move to the island, not the stranded road." CR> <RTRUE>)>>

<ROUTINE WT-SIGNAL-SHELTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Under the board are scratches made from the side that faces the river." CR> <RTRUE>)
       (<VERB? SEARCH>
        <TELL "One date matches the tape. A line of big crosses follows it, then the small initials E.R." CR> <RTRUE>)>>

<ROUTINE WT-WATCH-WALK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A little pair is stretched tightly between a modern insulator and the original bell." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "One end leads over the wall and inward again. Whoever improvised this watch kept it deliberately off the telephone exchange." CR> <RTRUE>)>>

<ROUTINE WT-NIGHT-HUT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The label inside the cap has been rubbed through, except for one legible line: INFORMATION POINT." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,WT-NIGHT-HUT-PROP ,WINNER>>>
        <TELL "The cap smells of coal smoke and new rain. It belongs to the person who set out the fire at the riverside, not the nineteen-year-old tape." CR> <RFALSE>)>>

<ROUTINE WT-FERRYMAN-S-STEPS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The beam is light enough to drag but lies roughly where it was placed." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Lifting the end exposes a straight steel scrape. Very recently, the gate crew used the staithe instead of the advertised road." CR> <RTRUE>)>>

<ROUTINE WT-BOAT-OFFICE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The docket is filed as a boat with no passengers, but a mark by the weight has been changed." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "The return account says two additional adults. Someone approved two additional lives without entering names." CR> <RTRUE>)>>

<ROUTINE WT-FOG-LOOKOUT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The sill gives a clear sightline to the lost rescue slip." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "Out of the small window the old ferry lamp and the false front of the station line up. You can see exactly why the road lookout did not see the boat." CR> <RTRUE>)>>

<ROUTINE WT-STAITHE-STORE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The support tube is much wider than it needs to be." CR> <RTRUE>)
       (<VERB? RUB>
        <TELL "The grime comes off on your hand. A sheet of copper inside the tube is engraved with a tide chart made before the official river survey." CR> <RTRUE>)>>

<ROUTINE WT-BOATHOUSE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Only the screw on its lid has been polished by use." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "Inside, an old transfer claim is folded around a new one. The boat was relisted as salvage, but never actually left the bank." CR> <RTRUE>)>>

<ROUTINE WT-DISPATCH-ALCOVE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The horn has two routes to the outside world. The cord is not the one running back to Noor." CR> <RTRUE>)
       (<VERB? LISTEN>
        <COND (T <SETG WT-WITNESS-HEARD T> <TELL "A distant woman says not to give your position. This time she says it after a pause and waits for you to answer." CR>)> <RTRUE>)>>

<ROUTINE WT-BILLING-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The pages were numbered only after the flooded gate was reported sealed." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "The active account has no address. All its invoices were sent to Noor's exchange with an ominous note: VOICE ONLY." CR> <RTRUE>)>>

<ROUTINE WT-MAIL-CACHE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The envelope is gone; the keep-dry sleeve preserves the postmark impression." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "The letter went through the post the morning after the last operating night. The official closure did not end the calls." CR> <RTRUE>)>>

<ROUTINE WT-PUBLIC-REPEATER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A service repeater repeats the same pulse in either direction, but this bracket only has one input pair." CR> <RTRUE>)
       (<VERB? LISTEN>
        <TELL "Two voices speak over each other. Neither voice is the repetition of the other." CR> <RTRUE>)>>

<ROUTINE WT-BAND-CHAMBER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The insulated band is a receiving antenna, open under a transformer rather than through the earth." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "The rubber swells as a bell sounds from below. Its receiving end has been pointed at the landing telephone." CR> <RTRUE>)>>

<ROUTINE WT-LINE-SHOP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The cutter has one sharp jaw and a blunt wooden stop." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "The wheel stops before the jaws meet. It was set to strip wire without severing it." CR> <RTRUE>)>>

<ROUTINE WT-PROVING-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The seal was made to exclude the wind without resting its weight on the working conduit." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Behind it is a hollow the width of a coat button. It carries the live echo even with the public line safely isolated." CR> <RTRUE>)>>

<ROUTINE WT-RETURN-VANE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The vane changes the direction in which the return line radiates. Read the emergency instruction before turning a blind transmitter." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <COND (,WT-DIVERTED <TELL "The transmission stays aimed at the signal shelter." CR>) (<NOT ,WT-INSTRUCTIONS> <TELL "Read the emergency instruction on the lead plate by the bypass stair first." CR>)
              (<NOT <AND ,WT-ISOLATED ,WT-PROVEN ,WT-RELEASED>>
               <TELL "The plate calls for three checks first: isolate the exchange, prove the island return, and open the hand latch." CR>)
              (T <SETG WT-DIVERTED T> <TELL "The rod points to the old signal shelter. The gate line can now be reported without saying where you are." CR>)> <RTRUE>)>>

<ROUTINE WT-ANSWER-BENCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A dark cloth will take an impression from the underside of the writing where it was pressed too hard." CR> <RTRUE>)
       (<VERB? RUB>
        <TELL "The only clear line reads NOT THE FIRST CALLER. Whoever was put on the spare track was still trying to warn the next person." CR> <RTRUE>)>>

<ROUTINE WT-BYPASS-STAIR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The plate was etched by somebody who expected the station crew to read it on the way back up." CR> <RTRUE>)
       (<VERB? READ>
        <COND (T <SETG WT-INSTRUCTIONS T> <TELL "It lists three physical operations: isolate the public line, prove the island return, release the gate latch. With all three, Noor can preserve the warning without forwarding the voice." CR>)> <RTRUE>)>>

<ROUTINE WT-DISTRICT-CHOICES ()
 <COND
  (<EQUAL? ,HERE ,WT-SWITCH-BAY>
   <CHOICE "wt-switch-bay.observe" "Examine the wiring chart" "examine wiring chart" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-switch-bay.act" "Read the wiring chart" "read wiring chart" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-switch-bay.east" "Go east to Operator Booth" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-switch-bay.south" "Go south to Meter Bank" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-switch-bay.north" "Go north to Pumping station" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-OPERATOR-BOOTH>
   <CHOICE "wt-operator-booth.observe" "Examine the cracked headset" "examine cracked headset" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-operator-booth.act" "Listen to the cracked headset" "listen to cracked headset" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-operator-booth.west" "Go west to Switch Bay" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-operator-booth.east" "Go east to Clock Gallery" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-operator-booth.south" "Go south to Fuse Room" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-CLOCK-GALLERY>
   <CHOICE "wt-clock-gallery.observe" "Examine the brass clock" "examine brass clock" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-clock-gallery.act" "Turn the brass clock" "turn brass clock" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-clock-gallery.west" "Go west to Operator Booth" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-clock-gallery.south" "Go south to Cable Well" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-METER-BANK>
   <CHOICE "wt-meter-bank.observe" "Examine the spare meter" "examine spare meter" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-meter-bank.act" "Tap the spare meter" "knock on spare meter" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-meter-bank.east" "Go east to Fuse Room" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-meter-bank.north" "Go north to Switch Bay" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-meter-bank.south" "Go south to Patch Balcony" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-FUSE-ROOM>
   <CHOICE "wt-fuse-room.observe" "Examine the bypass fuse" "examine bypass fuse" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-fuse-room.act" "Inspect the fittings of the bypass fuse" "search bypass fuse" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-fuse-room.west" "Go west to Meter Bank" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-fuse-room.east" "Go east to Cable Well" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-fuse-room.north" "Go north to Operator Booth" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-CABLE-WELL>
   <CHOICE "wt-cable-well.observe" "Examine the return duct" "examine return duct" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-cable-well.act" "Listen to the return duct" "listen to return duct" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-cable-well.west" "Go west to Fuse Room" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-cable-well.north" "Go north to Clock Gallery" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-cable-well.south" "Go south to Telephone Walk" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-PATCH-BALCONY>
   <CHOICE "wt-patch-balcony.observe" "Examine the patch lever" "examine patch lever" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-patch-balcony.act" "Pull the patch lever" "pull patch lever" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-patch-balcony.east" "Go east to Counter Relay" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-patch-balcony.north" "Go north to Meter Bank" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-COUNTER-RELAY>
   <COND (<IN? ,WT-COUNTER-RELAY-PROP ,HERE>
   <CHOICE "wt-counter-relay.observe" "Examine the numbered shunt" "examine numbered shunt" ,CHOICE-INVESTIGATE 72>
          )>
   <COND (<IN? ,WT-COUNTER-RELAY-PROP ,HERE>
   <CHOICE "wt-counter-relay.act" "Take the numbered shunt" "take numbered shunt" ,CHOICE-PROGRESS 85>
          )>
   <CHOICE "wt-counter-relay.west" "Go west to Patch Balcony" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-counter-relay.east" "Go east to Telephone Walk" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-TELEPHONE-WALK>
   <CHOICE "wt-telephone-walk.observe" "Examine the inspection plate" "examine inspection plate" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-telephone-walk.act" "Open the inspection plate" "open inspection plate" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-telephone-walk.west" "Go west to Counter Relay" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-telephone-walk.north" "Go north to Cable Well" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-telephone-walk.up" "Go up to Billing Room" "up" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-SURVEY-LANDING>
   <CHOICE "wt-survey-landing.observe" "Examine the raised plan" "examine raised plan" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-survey-landing.act" "Feel the raised plan" "touch raised plan" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-survey-landing.east" "Go east to High Mark" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-survey-landing.south" "Go south to Flood Door" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-survey-landing.up" "Go up to Landing" "up" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-HIGH-MARK>
   <CHOICE "wt-high-mark.observe" "Examine the oak stave" "examine oak stave" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-high-mark.act" "Read the oak stave" "read oak stave" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-high-mark.west" "Go west to Survey Landing" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-high-mark.east" "Go east to Stone Gage" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-STONE-GAGE>
   <CHOICE "wt-stone-gage.observe" "Examine the wall gauge" "examine wall gauge" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-stone-gage.act" "Open the wall gauge" "open wall gauge" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-stone-gage.west" "Go west to High Mark" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-stone-gage.south" "Go south to Crack Room" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-FLOOD-DOOR>
   <CHOICE "wt-flood-door.observe" "Examine the iron tidegate" "examine iron tidegate" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-flood-door.act" "Knock on the iron tidegate" "knock on iron tidegate" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-flood-door.east" "Go east to Survey Bed" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-flood-door.north" "Go north to Survey Landing" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-flood-door.south" "Go south to Outflow Bend" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-SURVEY-BED>
   <CHOICE "wt-survey-bed.observe" "Examine the datum peg" "examine datum peg" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-survey-bed.act" "Turn the datum peg" "turn datum peg" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-survey-bed.west" "Go west to Flood Door" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-survey-bed.east" "Go east to Crack Room" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-survey-bed.south" "Go south to Roost" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-CRACK-ROOM>
   <CHOICE "wt-crack-room.observe" "Examine the travel glass" "examine travel glass" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-crack-room.act" "Feel the travel glass" "touch travel glass" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-crack-room.west" "Go west to Survey Bed" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-crack-room.north" "Go north to Stone Gage" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-crack-room.south" "Go south to Map Cabinet" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-crack-room.up" "Go up to Island Approach" "up" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-OUTFLOW-BEND>
   <CHOICE "wt-outflow-bend.observe" "Examine the test bellows" "examine test bellows" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-outflow-bend.act" "Push the test bellows" "push test bellows" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-outflow-bend.east" "Go east to Roost" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-outflow-bend.north" "Go north to Flood Door" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-ROOST>
   <CHOICE "wt-roost.observe" "Examine the height strip" "examine height strip" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-roost.act" "Read the height strip" "read height strip" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-roost.west" "Go west to Outflow Bend" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-roost.east" "Go east to Map Cabinet" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-roost.north" "Go north to Survey Bed" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-MAP-CABINET>
   <CHOICE "wt-map-cabinet.observe" "Examine the steel cabinet" "examine steel cabinet" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-map-cabinet.act" "Open the steel cabinet" "open steel cabinet" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-map-cabinet.west" "Go west to Roost" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-map-cabinet.north" "Go north to Crack Room" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-map-cabinet.south" "Go south to Instruction Hall" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-INSTRUCTION-HALL>
   <CHOICE "wt-instruction-hall.observe" "Examine the demonstration stand" "examine demonstration stand" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-instruction-hall.act" "Push the demonstration stand" "push demonstration stand" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-instruction-hall.east" "Go east to Hearing Bench" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-instruction-hall.south" "Go south to Lifeline Store" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-instruction-hall.north" "Go north to Map Cabinet" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-HEARING-BENCH>
   <CHOICE "wt-hearing-bench.observe" "Examine the hearing fork" "examine hearing fork" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-hearing-bench.act" "Listen to the hearing fork" "listen to hearing fork" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-hearing-bench.west" "Go west to Instruction Hall" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-hearing-bench.east" "Go east to Rescue Mockup" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-RESCUE-MOCKUP>
   <CHOICE "wt-rescue-mockup.observe" "Examine the rescue harness" "examine rescue harness" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-rescue-mockup.act" "Pull the rescue harness" "pull rescue harness" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-rescue-mockup.west" "Go west to Hearing Bench" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-rescue-mockup.south" "Go south to Breathing Rig" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-LIFELINE-STORE>
   <CHOICE "wt-lifeline-store.observe" "Examine the winding drum" "examine winding drum" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-lifeline-store.act" "Turn the winding drum" "turn winding drum" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-lifeline-store.east" "Go east to Instructor Box" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-lifeline-store.north" "Go north to Instruction Hall" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-lifeline-store.south" "Go south to Launch Gantry" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-INSTRUCTOR-BOX>
   <CHOICE "wt-instructor-box.observe" "Examine the instruction slate" "examine instruction slate" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-instructor-box.act" "Read the instruction slate" "read instruction slate" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-instructor-box.west" "Go west to Lifeline Store" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-instructor-box.east" "Go east to Breathing Rig" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-BREATHING-RIG>
   <CHOICE "wt-breathing-rig.observe" "Examine the canvas hood" "examine canvas hood" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-breathing-rig.act" "Search the canvas hood" "search canvas hood" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-breathing-rig.west" "Go west to Instructor Box" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-breathing-rig.north" "Go north to Rescue Mockup" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-breathing-rig.south" "Go south to Assessment Desk" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-LAUNCH-GANTRY>
   <CHOICE "wt-launch-gantry.observe" "Examine the launch catch" "examine launch catch" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-launch-gantry.act" "Pull the launch catch" "pull launch catch" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-launch-gantry.east" "Go east to Washdown Rack" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-launch-gantry.north" "Go north to Lifeline Store" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-WASHDOWN-RACK>
   <COND (<IN? ,WT-WASHDOWN-RACK-PROP ,HERE>
   <CHOICE "wt-washdown-rack.observe" "Examine the name patch" "examine name patch" ,CHOICE-INVESTIGATE 72>
          )>
   <COND (<IN? ,WT-WASHDOWN-RACK-PROP ,HERE>
   <CHOICE "wt-washdown-rack.act" "Take the name patch" "take name patch" ,CHOICE-PROGRESS 85>
          )>
   <CHOICE "wt-washdown-rack.west" "Go west to Launch Gantry" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-washdown-rack.east" "Go east to Assessment Desk" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-ASSESSMENT-DESK>
   <CHOICE "wt-assessment-desk.observe" "Examine the training register" "examine training register" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-assessment-desk.act" "Read the training register" "read training register" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-assessment-desk.west" "Go west to Washdown Rack" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-assessment-desk.north" "Go north to Breathing Rig" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-ISLAND-APPROACH>
   <CHOICE "wt-island-approach.observe" "Examine the split marker" "examine split marker" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-island-approach.act" "Read the split marker" "read split marker" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-island-approach.east" "Go east to Rubble Slip" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-island-approach.south" "Go south to Reed Bed" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-island-approach.down" "Go down to Crack Room" "down" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-RUBBLE-SLIP>
   <CHOICE "wt-rubble-slip.observe" "Examine the iron cradle" "examine iron cradle" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-rubble-slip.act" "Push the iron cradle" "push iron cradle" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-rubble-slip.west" "Go west to Island Approach" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-rubble-slip.east" "Go east to Samplers' Nook" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-SAMPLERS-NOOK>
   <CHOICE "wt-samplers-nook.observe" "Examine the sampler knob" "examine sampler knob" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-samplers-nook.act" "Turn the sampler knob" "turn sampler knob" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-samplers-nook.west" "Go west to Rubble Slip" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-samplers-nook.south" "Go south to Hide of Bells" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-REED-BED>
   <CHOICE "wt-reed-bed.observe" "Examine the reed screen" "examine reed screen" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-reed-bed.act" "Search the reed screen" "search reed screen" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-reed-bed.east" "Go east to Span Footing" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-reed-bed.north" "Go north to Island Approach" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-reed-bed.south" "Go south to Rescue Slip" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-SPAN-FOOTING>
   <CHOICE "wt-span-footing.observe" "Examine the bearing foot" "examine bearing foot" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-span-footing.act" "Feel the bearing foot" "touch bearing foot" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-span-footing.west" "Go west to Reed Bed" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-span-footing.east" "Go east to Hide of Bells" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-HIDE-OF-BELLS>
   <CHOICE "wt-hide-of-bells.observe" "Examine the glass jar" "examine glass jar" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-hide-of-bells.act" "Lift the glass jar" "pull glass jar" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-hide-of-bells.west" "Go west to Span Footing" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-hide-of-bells.north" "Go north to Samplers' Nook" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-hide-of-bells.south" "Go south to Shingle Perch" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-RESCUE-SLIP>
   <CHOICE "wt-rescue-slip.observe" "Examine the ring buoy" "examine ring buoy" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-rescue-slip.act" "Pull the ring buoy" "pull ring buoy" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-rescue-slip.east" "Go east to Rope Loft" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-rescue-slip.north" "Go north to Reed Bed" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-ROPE-LOFT>
   <CHOICE "wt-rope-loft.observe" "Examine the rolled jacket" "examine rolled jacket" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-rope-loft.act" "Search the rolled jacket" "search rolled jacket" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-rope-loft.west" "Go west to Rescue Slip" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-rope-loft.east" "Go east to Shingle Perch" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-rope-loft.up" "Go up to Fog Lookout" "up" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-SHINGLE-PERCH>
   <CHOICE "wt-shingle-perch.observe" "Examine the parapet vane" "examine parapet vane" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-shingle-perch.act" "Turn the parapet vane" "turn parapet vane" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-shingle-perch.west" "Go west to Rope Loft" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-shingle-perch.north" "Go north to Hide of Bells" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-shingle-perch.east" "Go east to Relay Stair" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-RELAY-STAIR>
   <CHOICE "wt-relay-stair.observe" "Examine the induction coil" "examine induction coil" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-relay-stair.act" "Feel the induction coil" "touch induction coil" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-relay-stair.east" "Go east to Message Landing" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-relay-stair.south" "Go south to Interlock Cage" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-relay-stair.west" "Go west to Shingle Perch" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-MESSAGE-LANDING>
   <CHOICE "wt-message-landing.observe" "Examine the teletype slip" "examine teletype slip" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-message-landing.act" "Read the teletype slip" "read teletype slip" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-message-landing.west" "Go west to Relay Stair" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-message-landing.east" "Go east to Capstan Crown" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-message-landing.south" "Go south to Call Register" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-CAPSTAN-CROWN>
   <CHOICE "wt-capstan-crown.observe" "Examine the roof capstan" "examine roof capstan" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-capstan-crown.act" "Turn the roof capstan" "turn roof capstan" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-capstan-crown.west" "Go west to Message Landing" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-capstan-crown.south" "Go south to Drain Loom" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-INTERLOCK-CAGE>
   <CHOICE "wt-interlock-cage.observe" "Examine the interlock pawl" "examine interlock pawl" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-interlock-cage.act" "Move the interlock pawl" "move interlock pawl" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-interlock-cage.east" "Go east to Call Register" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-interlock-cage.north" "Go north to Relay Stair" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-interlock-cage.south" "Go south to Lamp Test" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-CALL-REGISTER>
   <CHOICE "wt-call-register.observe" "Examine the call counter" "examine call counter" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-call-register.act" "Read the call counter" "read call counter" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-call-register.west" "Go west to Interlock Cage" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-call-register.east" "Go east to Drain Loom" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-call-register.north" "Go north to Message Landing" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-DRAIN-LOOM>
   <CHOICE "wt-drain-loom.observe" "Examine the copper comb" "examine copper comb" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-drain-loom.act" "Feel the copper comb" "touch copper comb" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-drain-loom.west" "Go west to Call Register" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-drain-loom.north" "Go north to Capstan Crown" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-drain-loom.south" "Go south to Copper Cistern" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-LAMP-TEST>
   <CHOICE "wt-lamp-test.observe" "Examine the amber lamp" "examine amber lamp" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-lamp-test.act" "Test the amber lamp" "turn amber lamp" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-lamp-test.east" "Go east to Recorder Niche" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-lamp-test.north" "Go north to Interlock Cage" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-RECORDER-NICHE>
   <COND (<IN? ,WT-RECORDER-NICHE-PROP ,HERE>
   <CHOICE "wt-recorder-niche.observe" "Examine the blue leader" "examine blue leader" ,CHOICE-INVESTIGATE 72>
          )>
   <COND (<IN? ,WT-RECORDER-NICHE-PROP ,HERE>
   <CHOICE "wt-recorder-niche.act" "Take the blue leader" "take blue leader" ,CHOICE-PROGRESS 85>
          )>
   <CHOICE "wt-recorder-niche.west" "Go west to Lamp Test" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-recorder-niche.east" "Go east to Copper Cistern" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-COPPER-CISTERN>
   <CHOICE "wt-copper-cistern.observe" "Examine the float arm" "examine float arm" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-copper-cistern.act" "Lift the float arm" "pull float arm" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-copper-cistern.west" "Go west to Recorder Niche" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-copper-cistern.north" "Go north to Drain Loom" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-copper-cistern.down" "Go down to Sill Corridor" "down" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-SILL-CORRIDOR>
   <CHOICE "wt-sill-corridor.observe" "Examine the wooden disk" "examine wooden disk" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-sill-corridor.act" "Turn the wooden disk" "turn wooden disk" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-sill-corridor.east" "Go east to Balancing Pit" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-sill-corridor.south" "Go south to Relief Channel" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-sill-corridor.up" "Go up to Copper Cistern" "up" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-BALANCING-PIT>
   <CHOICE "wt-balancing-pit.observe" "Examine the suspended weight" "examine suspended weight" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-balancing-pit.act" "Feel the suspended weight" "touch suspended weight" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-balancing-pit.west" "Go west to Sill Corridor" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-balancing-pit.east" "Go east to Hand Latch" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-HAND-LATCH>
   <CHOICE "wt-hand-latch.observe" "Examine the gate latch" "examine gate latch" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-hand-latch.act" "Pull the gate latch" "pull gate latch" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-hand-latch.west" "Go west to Balancing Pit" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-hand-latch.south" "Go south to Bearing Walk" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-RELIEF-CHANNEL>
   <CHOICE "wt-relief-channel.observe" "Examine the relief wheel" "examine relief wheel" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-relief-channel.act" "Turn the relief wheel" "turn relief wheel" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-relief-channel.east" "Go east to Gate Tunnel" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-relief-channel.north" "Go north to Sill Corridor" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-relief-channel.south" "Go south to Weir Bridge" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-GATE-TUNNEL>
   <CHOICE "wt-gate-tunnel.observe" "Examine the bronze collar" "examine bronze collar" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-gate-tunnel.act" "Search the bronze collar" "search bronze collar" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-gate-tunnel.west" "Go west to Relief Channel" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-gate-tunnel.east" "Go east to Bearing Walk" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-gate-tunnel.south" "Go south to Blind Opening" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-BEARING-WALK>
   <CHOICE "wt-bearing-walk.observe" "Examine the bearing slide" "examine bearing slide" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-bearing-walk.act" "Push the bearing slide" "push bearing slide" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-bearing-walk.west" "Go west to Gate Tunnel" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-bearing-walk.north" "Go north to Hand Latch" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-bearing-walk.south" "Go south to Baffle Yard" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-WEIR-BRIDGE>
   <CHOICE "wt-weir-bridge.observe" "Examine the sounding bucket" "examine sounding bucket" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-weir-bridge.act" "Listen to the sounding bucket" "listen to sounding bucket" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-weir-bridge.east" "Go east to Blind Opening" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-weir-bridge.north" "Go north to Relief Channel" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-BLIND-OPENING>
   <CHOICE "wt-blind-opening.observe" "Examine the sample brick" "examine sample brick" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-blind-opening.act" "Feel the sample brick" "touch sample brick" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-blind-opening.west" "Go west to Weir Bridge" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-blind-opening.east" "Go east to Baffle Yard" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-blind-opening.north" "Go north to Gate Tunnel" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-BAFFLE-YARD>
   <CHOICE "wt-baffle-yard.observe" "Examine the mesh baffle" "examine mesh baffle" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-baffle-yard.act" "Move the mesh baffle" "move mesh baffle" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-baffle-yard.west" "Go west to Blind Opening" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-baffle-yard.north" "Go north to Bearing Walk" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-baffle-yard.up" "Go up to Bypass Stair" "up" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-SIGNAL-SHELTER>
   <CHOICE "wt-signal-shelter.observe" "Examine the splintered bench" "examine splintered bench" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-signal-shelter.act" "Search the splintered bench" "search splintered bench" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-signal-shelter.east" "Go east to Watch Walk" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-signal-shelter.south" "Go south to Ferryman's Steps" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-signal-shelter.down" "Go down to Landing" "down" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-WATCH-WALK>
   <CHOICE "wt-watch-walk.observe" "Examine the alarm wire" "examine alarm wire" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-watch-walk.act" "Feel the alarm wire" "touch alarm wire" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-watch-walk.west" "Go west to Signal Shelter" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-watch-walk.east" "Go east to Night Hut" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-NIGHT-HUT>
   <COND (<IN? ,WT-NIGHT-HUT-PROP ,HERE>
   <CHOICE "wt-night-hut.observe" "Examine the railway cap" "examine railway cap" ,CHOICE-INVESTIGATE 72>
          )>
   <COND (<IN? ,WT-NIGHT-HUT-PROP ,HERE>
   <CHOICE "wt-night-hut.act" "Take the railway cap" "take railway cap" ,CHOICE-PROGRESS 85>
          )>
   <CHOICE "wt-night-hut.west" "Go west to Watch Walk" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-night-hut.south" "Go south to Fog Lookout" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-FERRYMAN-S-STEPS>
   <CHOICE "wt-ferryman-s-steps.observe" "Examine the launch beam" "examine launch beam" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-ferryman-s-steps.act" "Move the launch beam" "move launch beam" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-ferryman-s-steps.east" "Go east to Boat Office" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-ferryman-s-steps.north" "Go north to Signal Shelter" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-ferryman-s-steps.south" "Go south to Staithe Store" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-BOAT-OFFICE>
   <CHOICE "wt-boat-office.observe" "Examine the job docket" "examine job docket" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-boat-office.act" "Read the job docket" "read job docket" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-boat-office.west" "Go west to Ferryman's Steps" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-boat-office.east" "Go east to Fog Lookout" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-FOG-LOOKOUT>
   <CHOICE "wt-fog-lookout.observe" "Examine the lookout shutter" "examine lookout shutter" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-fog-lookout.act" "Open the lookout shutter" "open lookout shutter" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-fog-lookout.west" "Go west to Boat Office" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-fog-lookout.north" "Go north to Night Hut" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-fog-lookout.south" "Go south to Dispatch Alcove" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-fog-lookout.down" "Go down to Rope Loft" "down" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-STAITHE-STORE>
   <CHOICE "wt-staithe-store.observe" "Examine the service handrail" "examine service handrail" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-staithe-store.act" "Rub the service handrail" "rub service handrail" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-staithe-store.east" "Go east to Boathouse" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-staithe-store.north" "Go north to Ferryman's Steps" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-BOATHOUSE>
   <CHOICE "wt-boathouse.observe" "Examine the tea tin" "examine tea tin" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-boathouse.act" "Open the tea tin" "open tea tin" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-boathouse.west" "Go west to Staithe Store" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-boathouse.east" "Go east to Dispatch Alcove" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-DISPATCH-ALCOVE>
   <CHOICE "wt-dispatch-alcove.observe" "Examine the emergency horn" "examine emergency horn" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-dispatch-alcove.act" "Listen to the emergency horn" "listen to emergency horn" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-dispatch-alcove.west" "Go west to Boathouse" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-dispatch-alcove.north" "Go north to Fog Lookout" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-dispatch-alcove.up" "Go up to Public Repeater" "up" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-BILLING-ROOM>
   <CHOICE "wt-billing-room.observe" "Examine the account ledger" "examine account ledger" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-billing-room.act" "Read the account ledger" "read account ledger" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-billing-room.east" "Go east to Mail Cache" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-billing-room.south" "Go south to Band Chamber" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-billing-room.down" "Go down to Telephone Walk" "down" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-MAIL-CACHE>
   <CHOICE "wt-mail-cache.observe" "Examine the postmark sleeve" "examine postmark sleeve" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-mail-cache.act" "Read the postmark sleeve" "read postmark sleeve" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-mail-cache.west" "Go west to Billing Room" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-mail-cache.east" "Go east to Public Repeater" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-PUBLIC-REPEATER>
   <CHOICE "wt-public-repeater.observe" "Examine the public repeater" "examine public repeater" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-public-repeater.act" "Listen to the public repeater" "listen to public repeater" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-public-repeater.west" "Go west to Mail Cache" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-public-repeater.south" "Go south to Proving Room" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-public-repeater.down" "Go down to Dispatch Alcove" "down" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-BAND-CHAMBER>
   <CHOICE "wt-band-chamber.observe" "Examine the white loop" "examine white loop" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-band-chamber.act" "Feel the white loop" "touch white loop" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-band-chamber.east" "Go east to Line Shop" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-band-chamber.north" "Go north to Billing Room" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-band-chamber.south" "Go south to Return Vane" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-LINE-SHOP>
   <CHOICE "wt-line-shop.observe" "Examine the service cutter" "examine service cutter" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-line-shop.act" "Turn the service cutter" "turn service cutter" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-line-shop.west" "Go west to Band Chamber" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-line-shop.east" "Go east to Proving Room" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-PROVING-ROOM>
   <CHOICE "wt-proving-room.observe" "Examine the rubber seal" "examine rubber seal" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-proving-room.act" "Pull the rubber seal" "pull rubber seal" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-proving-room.west" "Go west to Line Shop" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-proving-room.north" "Go north to Public Repeater" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-proving-room.south" "Go south to Bypass Stair" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-RETURN-VANE>
   <CHOICE "wt-return-vane.observe" "Examine the return vane" "examine return vane" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-return-vane.act" "Turn the return vane" "turn return vane" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-return-vane.east" "Go east to Answer Bench" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-return-vane.north" "Go north to Band Chamber" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-ANSWER-BENCH>
   <CHOICE "wt-answer-bench.observe" "Examine the clay tablet" "examine clay tablet" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-answer-bench.act" "Rub the clay tablet" "rub clay tablet" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-answer-bench.west" "Go west to Return Vane" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-answer-bench.east" "Go east to Bypass Stair" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,WT-BYPASS-STAIR>
   <CHOICE "wt-bypass-stair.observe" "Examine the lead plate" "examine lead plate" ,CHOICE-INVESTIGATE 72>
   <CHOICE "wt-bypass-stair.act" "Read the lead plate" "read lead plate" ,CHOICE-PROGRESS 85>
   <CHOICE "wt-bypass-stair.west" "Go west to Answer Bench" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-bypass-stair.north" "Go north to Proving Room" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "wt-bypass-stair.down" "Go down to Baffle Yard" "down" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)>>

<GLOBAL DOCTOR-SKILLS <LTABLE 80 40 20 65>>
<GLOBAL REPORTER-SKILLS <LTABLE 25 70 35 55>>
<GLOBAL MECHANIC-SKILLS <LTABLE 35 25 90 60>>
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

<ROUTINE V-VERSION () <TELL "THE WATER THAT ANSWERS" CR>>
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
 <TELL "At 02:13 Noor forwarded a call from the old pumping station. The caller asked for someone to open Gate Four. That gate was bricked up nineteen years ago." CR CR>
 <V-LOOK>>

<ROUTINE PUMP-ROOM-F (RARG)
 <COND (<==? .RARG ,M-LOOK>
        <TELL "Silt has dried in crescents up the pump-room wall. A desk lamp still works. Beside it: a running tape machine and a relay cover bowed around one rusted screw. The passage east leads to the landing and the station telephone. You could call Noor from there, or follow the fresh cable south to the switch bay. The tape is still turning, and whatever is on it may be the only warning you get." CR>
        <COND (<AND ,HEARD-TRACK <NOT ,RESPONSE-LOGGED>>
               <TELL "The second track is still playing." CR>)> <RTRUE>)>>

<ROUTINE LANDING-F (RARG)
 <COND (<==? .RARG ,M-LOOK>
        <TELL "The landing smells of cold iron. A telephone with a waxed cord is bolted to the wall. Through the doorway to the west, the tape reels turn in their circle of yellow light. A survey stair goes down. A service ladder climbs to the signal shelter." CR>
        <COND (,LOUD <TELL "From below the stairs comes a slow scrape, as if someone is locating each step with a pole." CR>)> <RTRUE>)>>

<ROUTINE TAPE-F ()
 <COND (<NOT ,RPG-STARTED> <TELL "Open a case file first." CR>)
       (<VERB? READ LISTEN EXAMINE>
        <COND (<NOT ,HAVE-MARKER>
               <SETG HAVE-MARKER T>
               <TELL "A woman reads a work order in a level voice: 'Gate Four. Counterweight jammed. Isolate circuit C before opening.' You write it down. Her chair scrapes. From much farther away, a second voice gives your name." CR>
               <SETG HEARD-TRACK T>
               <INV-SHOCK ,HERO 2 17>
               <COND (<L? <STAT ,HERO ,A-COMPOSURE> 50>
                      <TELL "You take your fingers off the machine. Either step east to call Noor, or stay and listen; lose 5 Composure." CR>)
                     (T <TELL "You can listen to the second track or carry what you know east to Noor." CR>)>)
              (T <TELL "Your notes still say: Gate Four, circuit C. The work order does not change." CR>)>
        <COND (<0? <GET ,EVIDENCE-CHECK 0>>
               <TELL "You can study the recording for corroboration. It isn't needed to report the work order." CR>)>
        <RTRUE>)
       (<VERB? SEARCH>
        <COND (<NOT ,HAVE-MARKER> <TELL "Listen to the tape once before trying to pull it apart." CR>)
              (<NOT <0? <GET ,EVIDENCE-CHECK 0>>> <TELL "You've already taken what you can from a clean listen." CR>)
              (<==? <INV-ATTEMPT ,EVIDENCE-CHECK ,HERO <FIELD-SKILL> ,INV-HARD <>> 1> <CORROBORATE>)
              (T <TELL "There isn't enough separation between the two voices. You can leave with the work order, or pry the relay cover; a failure will be heard downstairs." CR>)>
        <RTRUE>)
       (<VERB? TAKE REMOVE TOUCH> <TELL "The reels are turning. Better to leave the tape on its spindles." CR>)>>

<ROUTINE FIELD-SKILL ()
 <COND (<==? ,RPG-PRESET-INDEX 1> ,A-MEDICINE)
       (<==? ,RPG-PRESET-INDEX 2> ,A-INTERVIEW)
       (T ,A-REPAIR)>>

<ROUTINE CORROBORATE ()
 <SETG REPORT-DETAIL ,RPG-PRESET-INDEX>
 <COND (<==? ,REPORT-DETAIL 1>
        <TELL "Between the two voices you hear one long inhalation, then none. The first woman was reading an instruction. The second voice speaks without breathing." CR>)
       (<==? ,REPORT-DETAIL 2>
        <TELL "The first woman identifies herself by surname. The second answers before the question has been asked. Someone added a reply to a conversation that never took place." CR>)
       (T <TELL "The pump relay normally clicks twice. The tape has three clicks, exactly one second apart. The spare trigger is wired into the telephone feed." CR>)>>

<ROUTINE COVER-F ()
 <COND (<VERB? EXAMINE SEARCH TOUCH>
        <TELL "The bent cover will come away if you pry it. It will also ring against the pipe if you slip." CR>
        <COND (<==? <GET ,EVIDENCE-CHECK 0> ,INV-FAILED>
               <TELL "Pry the cover; a failure will be heard downstairs." CR>)> <RTRUE>)
       (<VERB? OPEN PUSH PULL TAKE>
        <COND (<==? <GET ,EVIDENCE-CHECK 0> ,INV-FAILED>
               <COND (<==? <INV-ATTEMPT ,EVIDENCE-CHECK ,HERO ,A-REPAIR ,INV-REGULAR T> 1>
                      <TELL "You catch the cover before it hits. Under it, a splice links the recorder to the main line." CR>
                      <SETG REPORT-DETAIL 4>)
                     (T <SETG LOUD T> <TELL "The cover strikes the pipe. Something at the foot of the stairs taps three times in reply." CR>)>)
              (<0? <GET ,EVIDENCE-CHECK 0>>
               <TELL "Leave the cover until you've tried to separate the voices on " THE ,TAPE ,PERIOD>)
              (T <TELL "There's no reason to pry it again. You can take the work order to " THE ,TELEPHONE ,PERIOD>)>
        <RTRUE>)>>

<ROUTINE TRACK-F ()
 <COND (<VERB? EXAMINE LISTEN READ>
        <COND (<NOT ,HEARD-TRACK> <TELL "You need to hear the main recording first." CR>)
              (,RESPONSE-LOGGED <TELL "You have the last words down. Nothing follows them." CR>)
              (T <SETG RESPONSE-LOGGED T>
                 <COND (<AND <NOT ,CALLED-PARTNER> <L? <STAT ,HERO ,A-COMPOSURE> 50>>
                        <LOSE ,HERO ,A-COMPOSURE 5>
                        <TELL "It costs you five Composure to stay. ">)>
                 <TELL "You wind the spare track back. The voice isn't asking to be let out. It says: 'When she calls, don't say where you are.'" CR>)>
        <RTRUE>)
       (<VERB? TAKE TOUCH> <TELL "It is a second recording on the same tape." CR>)>>

<ROUTINE PHONE-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <TELL "Noor rigged the telephone to her desk. Call for support, or use the telephone to report the work order." CR>)
       (<VERB? CALL-PARTNER>
        <COND (<NOT ,HAVE-MARKER>
               <TELL "Noor picks up. 'Listen to the tape first. I'll be here when you need me.'" CR>)
              (<NOT ,CALLED-PARTNER>
               <SETG CALLED-PARTNER T>
               <GAIN ,HERO ,A-COMPOSURE 8>
               <TELL "Noor asks for the time, then for one thing you can see. The wax on the cord is green. You tell her. She stays on the line while you decide whether to go back to the tape or use the telephone to report the work order." CR>)
              (T <TELL "Noor is still on the line. Take the time you need." CR>)>
        <RTRUE>)
       (<VERB? USE>
        <COND (<NOT ,HAVE-MARKER>
               <TELL "'I need the work order,' Noor says. The tape machine is west." CR>)
              (T
               <TELL "You read back the order: Gate Four, circuit C. Noor has enough to shut the line from her end." CR>
               <COND (<G? ,REPORT-DETAIL 0> <TELL "She logs your corroborating detail as a separate piece of evidence, leaving the original work order intact for the crew." CR>
                      <COND (<==? ,REPORT-DETAIL 1> <TELL "She adds: 'second speaker, no breath.' " CR>)
                            (<==? ,REPORT-DETAIL 2> <TELL "She preserves the reply separately from the original call." CR>)
                            (<==? ,REPORT-DETAIL 3> <TELL "She sends a crew to trace the telephone feed once the water falls." CR>)
                            (T <TELL "She tells the first crew to photograph the splice before touching it." CR>)>)>
               <COND (,RESPONSE-LOGGED <TELL "You give her the last warning without telling her where you are." CR>)>
               <COND (,LOUD <TELL "As the scraping reaches the landing, Noor cuts the circuit. The footsteps stop one stair short." CR>)
                     (T <TELL "In the pump room the reels slow to a stop. For the first time tonight, the telephone has a dial tone." CR>)>
               <COND (<AND ,WT-ISOLATED ,WT-PROVEN ,WT-RELEASED ,WT-DIVERTED>
                      <TELL "You give Noor the isolation, the local sampler test and the manual release in that order. She keeps the rescue line open toward the shelter, not the public exchange. A clear voice thanks you once. The warning is still on the tape; it does not have to keep calling." CR>)
                     (,WT-MAP-COPY
                      <TELL "You read her the missing connection on the survey. If the next caller needs to put a boat in, the crew will have an honest chart this time." CR>)>
               <COND (,WT-SIGNED
                      <TELL "Noor repeats Elin Reed's name and spells it back for the log. The report no longer says 'unidentified second worker.'" CR>)>
               <COND (<AND ,WT-BOARD-ASHORE <WT-BOARD-VISIBLE?>>
                      <TELL "You tell Noor about the plain tally at the quay. She writes 'ashore' on a separate line, then leaves a space beside it for a name." CR>)>
               <TELL "CASE CLOSED" CR> <FINISH>)>
        <RTRUE>)
       (<VERB? TAKE TOUCH> <TELL "The telephone is bolted to the landing wall." CR>)>>

<ROUTINE V-USE () <TELL "Use something nearby." CR>>
<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
 <COND (,RPG-STARTED <V-RPG-STATUS>) (T <TELL "Open a case file first." CR>)>>

<ROUTINE RPG-EXPORT-SHEET ("AUX" NAME)
 <COND (<NOT ,RPG-STARTED> <RFALSE>)>
 <COND (<NAMED?> <PRINT-NAME>) (T <TELL "Investigator">)>
 <SET NAME <TAKE-OUTPUT>>
 <RPG-PRESET-TITLE ,RPG-PRESET-INDEX>
 <SHEET-IDENTITY .NAME <TAKE-OUTPUT>>
 <EXPORT-SHEET-RANKS ,HERO>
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
               <COND (<==? <GET ,EVIDENCE-CHECK 0> ,INV-READY>
                      <CHOICE "pump.check" "Separate the two voices for corroboration" "search tape" ,CHOICE-INVESTIGATE 90>)
                     (<==? <GET ,EVIDENCE-CHECK 0> ,INV-FAILED>
                      <CHOICE "pump.push" "Pry the relay cover; a failure will be heard downstairs" "open cover" ,CHOICE-INVESTIGATE 90>)>
               <COND (<NOT ,RESPONSE-LOGGED>
                      <COND (<AND <NOT ,CALLED-PARTNER> <L? <STAT ,HERO ,A-COMPOSURE> 50>>
                             <CHOICE "pump.listen-cost" "Stay and listen to the second track; lose 5 Composure" "listen to track" ,CHOICE-INVESTIGATE 80>)
                            (T <CHOICE "pump.listen" "Listen to the second track" "listen to track" ,CHOICE-INVESTIGATE 80>)>)>)>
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

;"The two sides of the landing. A public status is reversible and never
  supplies evidence. Physical mounting and orientation are separate."
<GLOBAL WT-BOARD-ASHORE <>>

<SYNTAX HANG OBJECT (HELD HAVE) ON OBJECT = V-PUT-ON>

<ROUTINE WT-BOARD-VISIBLE? ()
 <IN? ,WT-TALLY-BOARD ,WT-TALLY-HOOKS>>

<ROUTINE WT-BOARD-READING ()
 <COND (,WT-BOARD-ASHORE <TELL "ASHORE">)
       (T <TELL "WAITING">)>
 <RTRUE>>

<ROUTINE WT-UPDATE-QUAY ()
 <COND (<AND ,WT-BOARD-ASHORE <WT-BOARD-VISIBLE?>>
        <MOVE ,WT-RISA ,WT-CUP-STEP>)
       (T <MOVE ,WT-RISA ,WT-QUAY-TURN>)>
 <RTRUE>>

<ROUTINE WT-QUAY-ROPE-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "The rope was dried in loose coils so it will still bend when someone takes hold of it with cold hands." CR>)
       (<VERB? MOVE PULL TAKE>
        <TELL "The working length still ties off the platform. Leave that loose end for the next person." CR>)>>

<ROUTINE WT-BOARD-SHELF-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE SEARCH>
        <COND (<IN? ,WT-TALLY-BOARD ,WT-PEG-SHELF>
               <TELL "The tally board rests in its own pale mark. Its two faces can be turned without moving that shelf." CR>)
              (T <TELL "The place where the board dried is lighter than the rest of the shelf." CR>)>)
       (<VERB? RUB>
        <TELL "The corner is smoothed just enough to save a fingernail." CR>)>>

<ROUTINE WT-CHALK-STRIP-F ()
 <COND (<VERB? READ EXAMINE>
        <TELL "The careful hand says: TAKE THE BOARD TO THE TWO HOOKS. PUT IT ON THE HOOKS. TURN THE BOARD TO SAY ASHORE. CHECK FROM THE QUAY SIDE." CR>)
       (<VERB? RUB>
        <TELL "Part of the chalk comes up on your finger. The same words are scratched deeper into the stone underneath." CR>)>>

<ROUTINE WT-TALLY-BOARD-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "The painted face reads ">
        <WT-BOARD-READING>
        <TELL ". Peg holes let you mount either face on the tally hooks; you can turn the board where it hangs." CR>
        <RTRUE>)
       (<VERB? TURN-BARE TURN>
        <COND (<OR <HELD? ,WT-TALLY-BOARD> <WT-BOARD-VISIBLE?>>
               <SETG WT-BOARD-ASHORE <NOT ,WT-BOARD-ASHORE>>
               <TELL "You turn the tally board over. The face now reads ">
               <WT-BOARD-READING> <TELL ,PERIOD>
               <WT-UPDATE-QUAY>)
              (T <TELL "Take the board or hang it on the hooks before turning it." CR>)>
        <RTRUE>)
       (<AND <VERB? TAKE> <WT-BOARD-VISIBLE?>>
        <MOVE ,WT-TALLY-BOARD ,WINNER>
        <TELL "The board lifts out of both hooks. From the quay there is no longer a word in the opening." CR>
        <WT-UPDATE-QUAY>
        <RTRUE>)>>

<ROUTINE WT-TALLY-HOOKS-F ()
 <COND (<AND <EQUAL? ,PRSI ,WT-TALLY-HOOKS> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,WT-TALLY-BOARD>>
               <TELL "Only the tally board has the two peg holes. You keep " THE ,PRSO ,PERIOD>)
              (T <MOVE ,PRSO ,PRSI>
                 <TELL "Both pegs catch. From the quay, the word showing is ">
                 <WT-BOARD-READING> <TELL ,PERIOD>
                 <WT-UPDATE-QUAY>)>
        <RTRUE>)
       (<VERB? EXAMINE SEARCH>
        <COND (<WT-BOARD-VISIBLE?>
               <TELL "The board hangs far enough out to turn it without dropping it. The letters face the slit." CR>)
              (T <TELL "The two empty hooks take the board at the same height. There are no wires to check." CR>)>)
       (<VERB? CLOSE OPEN>
        <TELL "The hooks have no door. You can lift something out without opening anything." CR>)>>

<ROUTINE WT-QUAY-SLIT-F ()
 <COND (<VERB? EXAMINE READ LOOK-INSIDE LOOK-THROUGH>
        <COND (<WT-BOARD-VISIBLE?>
               <TELL "From this side of the slit, where a person in a boat could read it, the word is ">
               <WT-BOARD-READING> <TELL ,PERIOD>)
              (T <TELL "Light reaches you through the slit, but no word. There is nothing on the hooks on the far side." CR>)>)
       (<VERB? TAKE MOVE RUB>
        <TELL "You reach stone before you reach the board. The mounting side is west." CR>)>>

<ROUTINE WT-WAITING-CUP-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
        <COND (<IN? ,WT-RISA ,WT-CUP-STEP> <TELL "Risa has put the cup where another hand can reach it without asking which one is hers." CR>)
              (T <TELL "The bottom is dry. Someone left the handle facing away from the wall." CR>)>)
       (<VERB? TAKE>
        <TELL "One day a person will be glad nobody took this cup away." CR>)>>

<ROUTINE WT-RISA-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<EQUAL? ,HERE ,WT-CUP-STEP>
               <TELL "Risa waits at the step with one hand near the empty cup." CR>)
              (T <TELL "Risa watches the part of the quay where boots would come up out of the water." CR>)>
        <RTRUE>)
       (.CONTEXT <RFALSE>)
       (<AND <EQUAL? ,PRSO ,WT-RISA> <VERB? TELL HELLO EXAMINE>>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <COND (<EQUAL? ,HERE ,WT-CUP-STEP>
               <TELL "“Ashore doesn't tell me who's come back,” Risa says. “It tells me where to wait for them.”" CR>)
              (T <TELL "“I don't cross a name out because I haven't seen the person yet. If the tally board is up, I can go put the cup out the minute it reads ASHORE.”" CR>)>
        <RTRUE>)>>
