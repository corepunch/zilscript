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
