;"Meridian character mechanics, status and setup.
   The reader only consumes the exported character cards and sheet."

<CONSTANT CHARACTER-SIZE 32>
<CONSTANT MAX-OFFSET 16>
;"A resource with this maximum has no ceiling and is shown without one."
<CONSTANT NO-LIMIT 9999>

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
<ROUTINE SPEND (TBL ATTR N)
 <COND (<OR <L? .N 1> <L? <STAT .TBL .ATTR> .N>> <RFALSE>)
       (T <SET-STAT .TBL .ATTR <- <STAT .TBL .ATTR> .N>> <RTRUE>)>>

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
 <SET TIER <RANK-TIER <STAT .TBL .ATTR> .ROLL>>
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
;"An attribute with a maximum, below NO-LIMIT, is a resource with a ceiling."
<ROUTINE CEILING? (TBL ATTR)
 <AND <G? <MAX-STAT .TBL .ATTR> 0> <L? <MAX-STAT .TBL .ATTR> ,NO-LIMIT>>>

<ROUTINE PRINT-SHEET-ENTRY (TBL ATTR)
 <ATTR-NAME .ATTR>
 <TELL ": " N <STAT .TBL .ATTR>>
 <COND (<CEILING? .TBL .ATTR> <TELL "/" N <MAX-STAT .TBL .ATTR>>)>>

<ROUTINE PRINT-SHEET (TBL "AUX" (I 1) N)
 <SET N <GET ,SHEET-LAYOUT 0>>
 <REPEAT ()
  <COND (<G? .I .N> <RETURN>)>
  <PRINT-SHEET-ENTRY .TBL <GET ,SHEET-LAYOUT .I>>
  <COND (<NOT <G? <+ .I 1> .N>> <TELL ", "> <PRINT-SHEET-ENTRY .TBL <GET ,SHEET-LAYOUT <+ .I 1>>>)>
  <CRLF>
  <SET I <+ .I 2>>>>

;"The status line shows STATUS-LAYOUT's attributes: 'Health 3 of 10, Karma 7'."
<ROUTINE PRINT-STATUS (TBL "AUX" (I 1) COUNT A)
 <SET COUNT <GET ,STATUS-LAYOUT 0>>
 <REPEAT ()
  <COND (<G? .I .COUNT> <RETURN>)>
  <SET A <GET ,STATUS-LAYOUT .I>>
  <COND (<G? .I 1> <TELL ", ">)>
  <ATTR-NAME .A>
  <TELL " " N <STAT .TBL .A>>
  <COND (<CEILING? .TBL .A> <OF-WORD> <TELL N <MAX-STAT .TBL .A>>)>
  <SET I <+ .I 1>>>
 <TELL ".">>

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
<ROUTINE V-RPG-ATTACK () <SAY-NO-TARGET>>
<ROUTINE V-RPG-POWER () <SAY-NO-POWER>>
<ROUTINE V-RPG-RESCUE () <SAY-NO-RESCUE>>
<ROUTINE V-RPG-DISABLE () <SAY-NO-CONTROL>>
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
  <FASERIP-SHEET-ROW .TBL .A>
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

<ROUTINE OF-WORD () <TELL " of ">>
<ROUTINE NAME-PROMPT () <TELL "Type your hero name (up to 32 plain letters, digits or punctuation)." CR>>

<SYNTAX STRIKE OBJECT = V-RPG-ATTACK>
<SYNTAX STRIKE OBJECT WITH OBJECT = V-RPG-ATTACK>
<VOC-EXACT-FIRST "attack" "strike">
<VOC-EXACT-FIRST "hit" "strike">
<VOC-EXACT-FIRST "punch" "strike">
<VOC-EXACT-FIRST "fight" "strike">
<VOC-EXACT-FIRST "kill" "strike">
;"In this story, breaking scenery uses the hero attack action."
<SYNTAX DESTROY OBJECT = V-RPG-ATTACK>
<SYNTAX RESCUE OBJECT = V-RPG-RESCUE>
<SYNTAX DISABLE OBJECT = V-RPG-DISABLE>
<SYNONYM DISABLE BYPASS HACK>
<SYNTAX CHOOSE OBJECT = V-RPG-CHOOSE>
<SYNONYM CHOOSE SELECT>
<SYNTAX FOCUS OBJECT = V-RPG-POWER>

<SYNTAX NAME OBJECT = V-RPG-NAME>
<SYNTAX DIAGNOSE = V-RPG-DIAGNOSE>
<SYNONYM DIAGNOSE HEALTH>

<ROUTINE STATUS-PROFILE () <TELL "Profile: ">>

<ROUTINE SAY-NO-TARGET () <TELL "That is not a target." CR>>
<ROUTINE SAY-NO-RESCUE () <TELL "Nobody needs rescuing there." CR>>
<ROUTINE SAY-NO-CONTROL () <TELL "That is not a control system." CR>>
<ROUTINE SAY-NO-PROFILE () <TELL "That is not a profile." CR>>
<ROUTINE SAY-NO-POWER () <TELL "That does not help." CR>>
<ROUTINE SAY-NO-NAME () <TELL "That has no name to give." CR>>
<ROUTINE SAY-NO-STATUS () <TELL "You have no ranks yet, so there is no Health or Karma to count." CR>>
<ROUTINE SAY-NO-CHARACTER () <TELL "Choose a character first." CR>>

;"Seven rank attributes and power, health from the physical ranks,
  and karma from the mental ones."

<CONSTANT A-FIGHTING 1>
<CONSTANT A-AGILITY 2>
<CONSTANT A-STRENGTH 3>
<CONSTANT A-ENDURANCE 4>
<CONSTANT A-REASON 5>
<CONSTANT A-INTUITION 6>
<CONSTANT A-PSYCHE 7>
<CONSTANT A-POWER 8>
<CONSTANT A-HEALTH 9>
<CONSTANT A-KARMA 10>

<GLOBAL SHEET-LAYOUT <LTABLE A-FIGHTING A-AGILITY A-STRENGTH A-ENDURANCE A-REASON A-INTUITION A-PSYCHE A-POWER A-HEALTH A-KARMA>>
<GLOBAL STATUS-LAYOUT <LTABLE A-HEALTH A-KARMA>>

;"Health is the sum of the physical ranks and starts full; karma is the sum
  of the mental ranks and has no ceiling."
<ROUTINE DERIVE-CHARACTER (TBL)
 <SET-RESOURCE .TBL ,A-HEALTH
  <+ <+ <STAT .TBL ,A-FIGHTING> <STAT .TBL ,A-AGILITY>> <+ <STAT .TBL ,A-STRENGTH> <STAT .TBL ,A-ENDURANCE>>>>
 <SET-RESOURCE .TBL ,A-KARMA ,NO-LIMIT>
 <SET-STAT .TBL ,A-KARMA
  <+ <+ <STAT .TBL ,A-REASON> <STAT .TBL ,A-INTUITION>> <STAT .TBL ,A-PSYCHE>>>>

;"Minimum and nominal rank, then cumulative green, yellow and red
  thresholds. The mortal rank ranges and odds come from the Advanced
  Players' Book; the cosmic entries are explicit, unshiftable bands.
  Rows are ordered from Shift 0 to Beyond. The original chart is not an
  asset of this project."
<CONSTANT FASERIP-ROW-SIZE 5>
<CONSTANT FASERIP-LAST-SHIFTABLE 13>
<CONSTANT FASERIP-LAST-COLUMN 17>
<CONSTANT FASERIP-BEYOND 10000>
<GLOBAL FASERIP-RANKS <TABLE
  0       0     66  95 100
  1       2     61  91 100
  3       4     56  86 100
  5       6     51  81  98
  8      10     46  76  98
  16     20     41  71  95
  26     30     36  66  95
  37     40     31  61  91
  46     50     26  56  91
  63     75     21  51  86
  88    100     16  46  86
  126   150     11  41  81
  176   200      7  41  81
  351   500      4  36  76
  1000 1000      2  36  76
  3000 3000      2  31  71
  5000 5000      2  26  66
  FASERIP-BEYOND FASERIP-BEYOND 2 21 61>>

<ROUTINE FASERIP-RANK-CELL (COLUMN FIELD)
 <GET ,FASERIP-RANKS <+ <* .COLUMN ,FASERIP-ROW-SIZE> .FIELD>>>

<ROUTINE FASERIP-COLUMN (RANK "AUX" (COLUMN ,FASERIP-LAST-COLUMN))
 <REPEAT ()
  <COND (<OR <0? .COLUMN> <NOT <L? .RANK <FASERIP-RANK-CELL .COLUMN 0>>>> <RETURN>)>
  <SET COLUMN <- .COLUMN 1>>>
 .COLUMN>

<ROUTINE FASERIP-SHIFT (COLUMN SHIFT "AUX" NEXT)
 <COND (<G? .COLUMN ,FASERIP-LAST-SHIFTABLE> .COLUMN)
       (T <SET NEXT <+ .COLUMN .SHIFT>>
          <COND (<L? .NEXT 0> 0)
                (<G? .NEXT ,FASERIP-LAST-SHIFTABLE> ,FASERIP-LAST-SHIFTABLE)
                (T .NEXT)>)>>

<ROUTINE FASERIP-CUTOFF (COLUMN TIER)
 <FASERIP-RANK-CELL .COLUMN <+ .TIER 1>>>

<ROUTINE FASERIP-TIER (COLUMN ROLL)
 <COND (<OR <L? .ROLL 1> <G? .ROLL 100>> 0)
       (<NOT <L? .ROLL <FASERIP-CUTOFF .COLUMN 3>>> 3)
       (<NOT <L? .ROLL <FASERIP-CUTOFF .COLUMN 2>>> 2)
       (<NOT <L? .ROLL <FASERIP-CUTOFF .COLUMN 1>>> 1)
       (T 0)>>

<ROUTINE RANK-TIER (RANK ROLL)
 <FASERIP-TIER <FASERIP-COLUMN .RANK> .ROLL>>

;"Compare intensity to the effective column: 1/2/3 for green/yellow/red.
  If the scene opts in, a routine check may be automatic (0) or an
  extreme check impossible (4). High-stakes scenes can always roll."
<ROUTINE FASERIP-REQUIRED (COLUMN INTENSITY "OPTIONAL" AUTO? STRICT? "AUX" GAP)
 <SET GAP <- <FASERIP-COLUMN .INTENSITY> .COLUMN>>
 <COND (<AND .AUTO? <L? .GAP -3>> 0)
       (<AND .STRICT? <G? .GAP 1>> 4)
       (<G? .GAP 0> 3)
       (<0? .GAP> 2)
       (T 1)>>

;"The player opted in before rolling. The fixed solo policy spends the least
  possible to reach the target, with a minimum commitment of 10 (or the
  remaining pool). It never spends more than the pool or changes the RNG."
<ROUTINE FASERIP-KARMA-COST (HAVE ROLL CUTOFF "AUX" (COST 10))
 <COND (<L? .HAVE 1> <RETURN 0>)>
 <COND (<G? <- .CUTOFF .ROLL> .COST> <SET COST <- .CUTOFF .ROLL>>)>
 <COND (<G? .COST .HAVE> .HAVE) (T .COST)>>

<GLOBAL LAST-FEAT-RAW 0>
<GLOBAL LAST-FEAT-KARMA 0>
<GLOBAL LAST-FEAT-REQUIRED 0>
<GLOBAL LAST-FEAT-RANK 0>

;"An opposed feat is still one ordinary RPG roll. A book chooses where
  automatic/impossible outcomes and Karma are permitted; combat or other
  explicitly color-gated rolls may continue to use CHECK."
<ROUTINE FASERIP-FEAT (TBL ATTR INTENSITY "OPTIONAL" (SHIFT 0) AUTO? STRICT? KARMA? "AUX" COLUMN REQUIRED RAW SPENT TOTAL)
 <SET COLUMN <FASERIP-SHIFT <FASERIP-COLUMN <STAT .TBL .ATTR>> .SHIFT>>
 <SET REQUIRED <FASERIP-REQUIRED .COLUMN .INTENSITY .AUTO? .STRICT?>>
 <SETG LAST-FEAT-REQUIRED .REQUIRED>
 <SETG LAST-FEAT-RANK <FASERIP-RANK-CELL .COLUMN 1>>
 <SETG LAST-FEAT-RAW 0>
 <SETG LAST-FEAT-KARMA 0>
 <COND (<EQUAL? .REQUIRED 0 4>
        <SETG LAST-ROLL 0>
        <SETG LAST-TIER 0>
        <REPORT-FEAT-GATE .REQUIRED>
        <COND (<0? .REQUIRED> <RTRUE>) (T <RFALSE>)>)>
 <SET RAW <RANDOM 100>>
 <SET SPENT 0>
 <COND (.KARMA?
        <SET SPENT <FASERIP-KARMA-COST <STAT .TBL ,A-KARMA> .RAW <FASERIP-CUTOFF .COLUMN .REQUIRED>>>
        <COND (<NOT <0? .SPENT>> <SPEND .TBL ,A-KARMA .SPENT>)>)>
 <SET TOTAL <+ .RAW .SPENT>>
 <COND (<G? .TOTAL 100> <SET TOTAL 100>)>
 <SETG LAST-FEAT-RAW .RAW>
 <SETG LAST-FEAT-KARMA .SPENT>
 <SETG LAST-ROLL .TOTAL>
 <SETG LAST-TIER <FASERIP-TIER .COLUMN .TOTAL>>
 <REPORT-FEAT .TBL .ATTR .INTENSITY .SHIFT .REQUIRED .RAW .SPENT .TOTAL ,LAST-TIER>
 <COND (<L? ,LAST-TIER .REQUIRED> <RFALSE>) (T <RTRUE>)>>

<ROUTINE FASERIP-RANK-NAME (COLUMN)
 <TELL <GET ,FASERIP-RANK-NAMES .COLUMN>>
 <TAKE-OUTPUT>>

;"Export only ranks and resources this story tracks."
<ROUTINE FASERIP-SHEET-ROW (TBL ATTR "AUX" LABEL VALUE)
 <ATTR-NAME .ATTR>
 <SET LABEL <TAKE-OUTPUT>>
 <SET VALUE <STAT .TBL .ATTR>>
 <COND (<L? .ATTR ,A-POWER>
        <SHEET-ROW .LABEL .VALUE 0 "abilities" <FASERIP-RANK-NAME <FASERIP-COLUMN .VALUE>>>)
       (<==? .ATTR ,A-POWER>
        <SHEET-ROW .LABEL .VALUE 0 "powers" <FASERIP-RANK-NAME <FASERIP-COLUMN .VALUE>>>)
       (T <SHEET-ROW .LABEL .VALUE
                  <COND (<CEILING? .TBL .ATTR> <MAX-STAT .TBL .ATTR>) (T 0)>
                  "resources">)>>

<ROUTINE ATTR-NAME (ATTR)
 <COND (<==? .ATTR ,A-FIGHTING> <TELL "Fighting">)
       (<==? .ATTR ,A-AGILITY> <TELL "Agility">)
       (<==? .ATTR ,A-STRENGTH> <TELL "Strength">)
       (<==? .ATTR ,A-ENDURANCE> <TELL "Endurance">)
       (<==? .ATTR ,A-REASON> <TELL "Reason">)
       (<==? .ATTR ,A-INTUITION> <TELL "Intuition">)
       (<==? .ATTR ,A-PSYCHE> <TELL "Psyche">)
       (<==? .ATTR ,A-POWER> <TELL "Power">)
       (<==? .ATTR ,A-HEALTH> <TELL "Health">)
       (T <TELL "Karma">)>>

<ROUTINE TIER-NAME (TIER)
 <COND (<==? .TIER 0> <TELL "failure">)
       (<==? .TIER 1> <TELL "success">)
       (<==? .TIER 2> <TELL "strong success">)
       (T <TELL "exceptional success">)>>

<ROUTINE CHECK-TERMS (TBL ATTR DIFFICULTY)
 <TELL "Rank " N <STAT .TBL .ATTR> "; d100">>

<GLOBAL FASERIP-RANK-NAMES <TABLE
 "Shift 0" "Feeble" "Poor" "Typical" "Good" "Excellent"
 "Remarkable" "Incredible" "Amazing" "Monstrous" "Unearthly" "Shift X"
 "Shift Y" "Shift Z" "Class 1000" "Class 3000" "Class 5000" "Beyond">>

<ROUTINE FASERIP-CHALLENGE (INTENSITY REQUIRED)
 <TELL "Challenge " N .INTENSITY "; needs ">
 <TIER-NAME .REQUIRED>
 <TELL "." CR>>

<ROUTINE REPORT-FEAT (TBL ATTR INTENSITY SHIFT REQUIRED RAW SPENT TOTAL TIER)
 <REPORT-CHECK .TBL .ATTR .INTENSITY .TOTAL .TIER>
 <FASERIP-CHALLENGE .INTENSITY .REQUIRED>
 <COND (<NOT <0? .SHIFT>> <TELL "Effective rank " N ,LAST-FEAT-RANK "." CR>)>
 <COND (<NOT <0? .SPENT>>
        <TELL "Raw d100 " N .RAW " + Karma " N .SPENT " = " N .TOTAL "." CR>)>>

<ROUTINE REPORT-FEAT-GATE (REQUIRED)
 <COND (<0? .REQUIRED> <TELL "The feat succeeds without a roll." CR>)
       (T <TELL "This feat is out of reach without another approach." CR>)>>
