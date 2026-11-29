;"Character state and rules."

;"Battleworld character mechanics, status and setup.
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

<ROUTINE FASERIP-CUTOFF (COLUMN TIER)
 <FASERIP-RANK-CELL .COLUMN <+ .TIER 1>>>

<ROUTINE FASERIP-TIER (COLUMN ROLL)
 <COND (<OR <L? .ROLL 1> <G? .ROLL 100>> 0)
       (<NOT <L? .ROLL <FASERIP-CUTOFF .COLUMN 3>>> 3)
       (<NOT <L? .ROLL <FASERIP-CUTOFF .COLUMN 2>>> 2)
       (<NOT <L? .ROLL <FASERIP-CUTOFF .COLUMN 1>>> 1)
       (T 0)>>

;"Both risky rescues use a rank-30 challenge. The winch always works
  without dice, so a missed power check never blocks the route."
<ROUTINE BW-RESCUE-CHECK (ATTR "AUX" COLUMN REQUIRED)
 <SET COLUMN <FASERIP-COLUMN <STAT ,HERO .ATTR>>>
 <SET REQUIRED <COND (<G? .COLUMN <FASERIP-COLUMN 30>> 1)
                     (<==? .COLUMN <FASERIP-COLUMN 30>> 2)
                     (T 3)>>
 <SETG LAST-ROLL <RANDOM 100>>
 <SETG LAST-TIER <FASERIP-TIER .COLUMN ,LAST-ROLL>>
 <REPORT-CHECK ,HERO .ATTR 30 ,LAST-ROLL ,LAST-TIER>
 <TELL "Challenge 30; needs "> <TIER-NAME .REQUIRED> <TELL "." CR>
 <NOT <L? ,LAST-TIER .REQUIRED>>>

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

;"Hero setup and encounter logic."

;"Adventure state and action handlers."
<GLOBAL BW-SPIDER <LTABLE 20 40 30 30 20 40 10 30>>
<GLOBAL BW-STORM <LTABLE 10 30 6 30 20 30 40 50>>
<GLOBAL BW-IRON <LTABLE 30 20 50 40 40 20 20 40>>
<SETG RPG-PRESETS <LTABLE <TABLE "spider-man" BW-SPIDER>
                         <TABLE "storm" BW-STORM>
                         <TABLE "iron-man" BW-IRON>>>
<GLOBAL EVACUATED <>>
<GLOBAL BW-RESCUE-TRIED <>>
<GLOBAL BW-ASSISTED <>>
<GLOBAL BW-MIRROR-SEEN <>>
<GLOBAL BW-ALIGNED <>>
<GLOBAL BW-CHARGED <>>
<GLOBAL BW-WON <>>

<ROUTINE BW-SETUP-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <MSG-SETUP> <RTRUE>)>>

<ROUTINE BW-CARD-F ("AUX" INDEX)
 <SET INDEX <COND (<EQUAL? ,PRSO ,CARD-SPIDER> 1) (<EQUAL? ,PRSO ,CARD-STORM> 2) (T 3)>>
 <COND (<VERB? EXAMINE READ TAKE>
        <RPG-PRESET-TITLE .INDEX> <CRLF> <RPG-PRESET-SUMMARY .INDEX> <CRLF> <RTRUE>)
       (<VERB? RPG-CHOOSE> <RPG-SELECT-PRESET .INDEX> <RPG-BEGIN ,BW-START> <RTRUE>)>>

<ROUTINE BW-CAMP-F (RARG) <COND (<EQUAL? .RARG ,M-LOOK> <MSG-CAMP> <RTRUE>)>>
<ROUTINE BW-MARKET-EXIT () <COND (,EVACUATED ,MARKET) (T <MSG-SPAN-BLOCK> <RFALSE>)>>
<ROUTINE BW-SPAN-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,EVACUATED <MSG-SPAN-CLEAR>) (T <MSG-SPAN>)> <RTRUE>)>>
<ROUTINE BW-MARKET-F (RARG) <COND (<EQUAL? .RARG ,M-LOOK> <MSG-MARKET> <RTRUE>)>>
<ROUTINE BW-WORKSHOP-F (RARG) <COND (<EQUAL? .RARG ,M-LOOK> <MSG-WORKSHOP> <RTRUE>)>>
<ROUTINE BW-TOWER-F (RARG) <COND (<EQUAL? .RARG ,M-LOOK> <MSG-TOWER> <MSG-BW-OFFER-PRESENCE> <RTRUE>)>>

<ROUTINE BW-HELPER-F ()
 <COND (<VERB? EXAMINE TALK TELL HELLO ANSWER ASK LISTEN>
        <MSG-HELPER> <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)>>

<ROUTINE BW-BEACON-F ()
 <COND (<EQUAL? ,PRSO ,BEACON>
        <COND (<VERB? EXAMINE READ LISTEN TAKE USE PUSH RPG-POWER>
               <MSG-BEACON> <RTRUE>)>)>>

<ROUTINE BW-SKIFF-F ()
 <COND (<EQUAL? ,PRSO ,SKIFF>
        <COND (<VERB? EXAMINE LISTEN TAKE ENTER CLIMB-ON>
               <MSG-SKIFF> <RTRUE>)
              (<VERB? RPG-POWER RPG-RESCUE USE> <BW-TRY-RESCUE> <RTRUE>)>)>>

<ROUTINE BW-TRY-RESCUE ("AUX" ATTR)
 <COND (,EVACUATED <MSG-RESCUE-ALREADY> <RTRUE>)
       (,BW-RESCUE-TRIED <MSG-WINCH> <RTRUE>)>
 <SETG BW-RESCUE-TRIED T>
 <SET ATTR <COND (<EQUAL? ,RPG-PRESET-INDEX 1> ,A-AGILITY)
                 (<EQUAL? ,RPG-PRESET-INDEX 2> ,A-POWER)
                 (T ,A-REASON)>>
 <COND (<BW-RESCUE-CHECK .ATTR> <BW-SAVE-SKIFF <>>)
       (T <LOSE ,HERO ,A-HEALTH 5> <MSG-RESCUE-FAIL>)>>

<ROUTINE BW-SAVE-SKIFF (ASSISTED)
 <COND (,EVACUATED <MSG-RESCUE-ALREADY> <RTRUE>)>
 <SETG EVACUATED T> <SETG BW-ASSISTED .ASSISTED>
 <GAIN ,HERO ,A-KARMA 10>
 <COND (.ASSISTED <MSG-RESCUE-WINCH>) (T <MSG-RESCUE-SUCCESS>)>>

<ROUTINE BW-WINCH-F ()
 <COND (<EQUAL? ,PRSO ,WINCH>
        <COND (<VERB? EXAMINE LISTEN TAKE> <MSG-WINCH> <RTRUE>)
              (<VERB? MOVE PULL TURN BW-PULL BW-TURN USE RPG-POWER> <BW-SAVE-SKIFF T> <RTRUE>)>)>>

<ROUTINE BW-TAGS-F ()
 <COND (<VERB? EXAMINE READ SEARCH TAKE> <MSG-MARKET-TAGS> <RTRUE>)>>

<ROUTINE BW-MIRROR-F ()
 <COND (<EQUAL? ,PRSO ,MIRROR>
        <COND (<VERB? EXAMINE READ SEARCH>
               <SETG BW-MIRROR-SEEN T> <MSG-MIRROR> <RTRUE>)
              (<VERB? TURN BW-TURN MOVE PUSH USE RPG-POWER>
               <COND (,BW-MIRROR-SEEN <SETG BW-ALIGNED T> <MSG-MIRROR-SET>)
                     (T <MSG-MIRROR-CLUE>)> <RTRUE>)
              (<VERB? TAKE LISTEN> <MSG-MIRROR-CLUE> <RTRUE>)>)>>

<ROUTINE BW-CACHE-F ()
 <COND (<EQUAL? ,PRSO ,CACHE>
        <COND (<VERB? OPEN> <FSET ,CACHE ,OPENBIT> <MSG-CACHE> <RTRUE>)
              (<VERB? EXAMINE TAKE> <MSG-CACHE> <RTRUE>)>)>>

<ROUTINE BW-CELL-F ()
 <COND (<VERB? EXAMINE READ LISTEN> <MSG-CELL> <RTRUE>)>>

<ROUTINE BW-SOCKET-F ()
 <COND (<AND <VERB? PUT PUT-ON BW-FIT> <EQUAL? ,PRSI ,SOCKET> <EQUAL? ,PRSO ,CELL>>
        <BW-INSTALL-CELL> <RTRUE>)
       (<EQUAL? ,PRSO ,SOCKET>
        <COND (<VERB? EXAMINE OPEN LOOK-INSIDE TAKE>
               <COND (,BW-CHARGED <MSG-SOCKET-ALREADY>) (T <MSG-SOCKET>)> <RTRUE>)
              (<VERB? USE RPG-POWER> <BW-INSTALL-CELL> <RTRUE>)>)>>

<ROUTINE BW-INSTALL-CELL ()
 <COND (,BW-CHARGED <MSG-SOCKET-ALREADY>)
       (<IN? ,CELL ,WINNER>
        <SETG BW-CHARGED T> <REMOVE ,CELL> <MSG-SOCKET-SET>)
       (T <MSG-SOCKET>)>>

<ROUTINE BW-DOOM-F ()
 <COND (<EQUAL? ,PRSO ,DOOM>
        <COND (<VERB? RPG-ATTACK RPG-POWER TAKE PUSH> <MSG-DOOM-STRIKE> <RTRUE>)
              (<VERB? EXAMINE ASK TELL TALK LISTEN HELLO ANSWER>
               <MSG-DOOM> <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)>)>>

<ROUTINE BW-HOME-DOOR-F ()
 <COND (<VERB? EXAMINE OPEN LOOK-INSIDE SEARCH TOUCH PUSH THROUGH USE>
        <MSG-HOME-DOOR> <RTRUE>)>>

<ROUTINE BW-LOOM-F ()
 <COND (<EQUAL? ,PRSO ,LOOM>
        <COND (<VERB? EXAMINE LISTEN READ OPEN TAKE> <MSG-LOOM> <RTRUE>)
              (<VERB? RPG-POWER>
               <COND (,BW-CHARGED <BW-FINISH 2>)
                     (,BW-ALIGNED <BW-FINISH 1>)
                     (T <MSG-LOOM-BLOCK>)> <RTRUE>)
              (<VERB? USE TURN RPG-DISABLE BW-STOP>
               <COND (,BW-ALIGNED <BW-FINISH 1>)
                     (,BW-CHARGED <BW-FINISH 2>)
                     (T <MSG-LOOM-BLOCK>)> <RTRUE>)>)>>

<ROUTINE BW-FINISH (METHOD)
 <COND (,BW-WON <RTRUE>)>
 <COND (<NOT ,BW-EVAC-ROUTE> <MSG-BW-EVACUATION-BLOCK> <RTRUE>)>
 <SETG BW-WON .METHOD>
 <GAIN ,HERO ,A-KARMA 20>
 <COND (<EQUAL? .METHOD 1> <MSG-WIN-MIRROR>) (T <MSG-WIN-CELL>)>
 <COND (,BW-BELL-RUNG <MSG-VILLAGE-FAREWELL>)>
 <MSG-BW-EVACUATION-END>
 <BWD-AFTERMATH>
 <COND (,BW-ASSISTED <MSG-END-ASSISTED>) (T <MSG-END-DIRECT>)>
 <FINISH>>

;"Object actions."

;"The first two scenes: a choice of trust and a repair under fire."
<GLOBAL BW-SHIELD <>>
<GLOBAL BW-SHIELD-POWER-TRIED <>>

<ROUTINE BW-LANDING-F (RARG) <COND (<EQUAL? .RARG ,M-LOOK> <MSG-LANDING> <RTRUE>)>>
<ROUTINE BW-RIDGE-F (RARG) <COND (<EQUAL? .RARG ,M-LOOK> <MSG-RIDGE> <RTRUE>)>>
<ROUTINE BW-CAMP-EXIT () <COND (,BW-SHIELD ,CAMP) (T <MSG-ATTACK> <RFALSE>)>>
<ROUTINE BW-MAGNETO-F ()
 <COND (<VERB? EXAMINE TALK TELL HELLO ANSWER ASK LISTEN RPG-ATTACK RPG-POWER>
        <MSG-MAGNETO> <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)>>
<ROUTINE BW-WRECK-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE TOUCH TAKE> <MSG-WRECK> <RTRUE>)>>
<ROUTINE BW-COIL-F () <COND (<VERB? EXAMINE READ SEARCH> <MSG-COIL> <RTRUE>)>>
<ROUTINE BW-RELAY-F ()
 <COND (<AND <VERB? PUT PUT-ON BW-FIT> <EQUAL? ,PRSI ,RELAY> <EQUAL? ,PRSO ,COIL>>
        <BW-FIX-RELAY> <RTRUE>)
       (<EQUAL? ,PRSO ,RELAY>
        <COND (<VERB? EXAMINE READ SEARCH OPEN LOOK-INSIDE> <MSG-RELAY> <RTRUE>)
              (<VERB? RPG-POWER> <BW-POWER-SHIELD> <RTRUE>)
              (<VERB? USE PUSH> <BW-FIX-RELAY> <RTRUE>)>)>>
<ROUTINE BW-FIX-RELAY ()
 <COND (,BW-SHIELD <MSG-RELAY-DONE>)
       (<IN? ,COIL ,WINNER> <SETG BW-SHIELD T> <REMOVE ,COIL> <MSG-RELAY-FIXED>)
       (T <MSG-RELAY>)>>
<ROUTINE BW-ATTACK-F ()
 <COND (<VERB? EXAMINE LISTEN TALK TELL RPG-ATTACK RPG-POWER USE> <COND (,BW-SHIELD <MSG-RELAY-DONE>) (T <MSG-ATTACK>)> <RTRUE>)>>

<ROUTINE BW-POWER-SHIELD ("AUX" ATTR)
 <COND (,BW-SHIELD <MSG-RELAY-DONE> <RTRUE>)
       (,BW-SHIELD-POWER-TRIED <MSG-SHIELD-FAIL> <RTRUE>)>
 <SETG BW-SHIELD-POWER-TRIED T>
 <SET ATTR <COND (<EQUAL? ,RPG-PRESET-INDEX 1> ,A-AGILITY)
                 (<EQUAL? ,RPG-PRESET-INDEX 2> ,A-POWER)
                 (T ,A-REASON)>>
 <COND (<BW-RESCUE-CHECK .ATTR>
        <SETG BW-SHIELD T> <MSG-SHIELD-POWER> <MSG-EARLY-OBJECTIVE>)
       (T <MSG-SHIELD-FAIL>)>>

<GLOBAL BW-WEIGHED <>>
<GLOBAL BW-BELL-RUNG <>>
<GLOBAL BW-HEALED <>>

<ROUTINE BW-VILLAGE-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <MSG-VILLAGE> <RTRUE>)>>

<ROUTINE BW-SCALES-F ()
 <COND (<AND <EQUAL? ,PRSO ,SCALES> <VERB? EXAMINE SEARCH MOVE PUSH LOOK-UNDER USE>>
        <COND (<NOT ,BW-WEIGHED> <SETG BW-WEIGHED T> <MOVE ,CLAPPER ,MARKET> <MSG-FOUND-CLAPPER>)
              (T <MSG-EMPTY-SCALES>)> <RTRUE>)>>

<ROUTINE BW-CLAPPER-F ()
 <COND (<AND <EQUAL? ,PRSO ,CLAPPER> <IN? ,CLAPPER ,BELL> <VERB? TAKE PULL>>
        <MSG-BELL-FITTED> <RTRUE>)
       (<AND <EQUAL? ,PRSO ,CLAPPER> <VERB? EXAMINE READ>>
        <MSG-CLAPPER> <RTRUE>)>>

<ROUTINE BW-BELL-F ()
 <COND (<AND <VERB? PUT PUT-ON BW-FIT> <EQUAL? ,PRSO ,CLAPPER> <EQUAL? ,PRSI ,BELL>>
        <COND (<IN? ,CLAPPER ,WINNER> <MOVE ,CLAPPER ,BELL> <MSG-BELL-FITTED>)
              (T <MSG-BELL>)> <RTRUE>)
       (<EQUAL? ,PRSO ,BELL>
        <COND (<VERB? PULL RING USE MOVE PUSH BW-PULL>
               <COND (,BW-BELL-RUNG <MSG-ALL-HOME>)
                     (<IN? ,CLAPPER ,BELL> <SETG BW-BELL-RUNG T>
                      <GAIN ,HERO ,A-KARMA 5> <MSG-ANSWERING-BELLS>)
                     (T <MSG-BELL>)> <RTRUE>)
              (<VERB? EXAMINE LISTEN LOOK-INSIDE TAKE>
               <COND (,BW-BELL-RUNG <MSG-ALL-HOME>)
                     (<IN? ,CLAPPER ,BELL> <MSG-BELL-FITTED>)
                     (T <MSG-BELL>)> <RTRUE>)>)>>

<ROUTINE BW-HEALER-F ()
 <COND (<VERB? EXAMINE TALK TELL ASK HELLO LISTEN TOUCH>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <COND (<AND ,BW-RESCUE-TRIED ,BW-ASSISTED <NOT ,BW-HEALED>>
               <SETG BW-HEALED T> <GAIN ,HERO ,A-HEALTH 5> <MSG-HEALING>)>
        <MSG-ZSAJI> <RTRUE>)>>

; A visit to Taa II offers a third way to interrupt Doom's machine.
<GLOBAL BW-OFFER-SEEN <>>
<GLOBAL BW-OFFER-REFUSED <>>
<GLOBAL BW-PLAN-READ <>>
<GLOBAL BW-KLAW-FREE <>>

<ROUTINE V-BW-ACCEPT () <MSG-BW-OFFER-FIRST>>
<ROUTINE V-BW-REFUSE () <MSG-BW-OFFER-FIRST>>
<ROUTINE BW-OFFER-F ()
 <COND (<EQUAL? ,PRSO ,BW-OFFER>
  <COND (<VERB? EXAMINE READ LISTEN> <SETG BW-OFFER-SEEN T> <MSG-BW-OFFER> <RTRUE>)
        (<VERB? BW-ACCEPT>
         <COND (<NOT ,BW-OFFER-SEEN> <MSG-BW-OFFER-FIRST>)
               (,BW-OFFER-REFUSED <MSG-BW-ALREADY-REFUSED>)
               (T <SETG BW-WON 4> <MSG-BW-ACCEPT-END> <FINISH>)> <RTRUE>)
        (<VERB? BW-REFUSE>
         <COND (<NOT ,BW-OFFER-SEEN> <MSG-BW-OFFER-FIRST>)
               (,BW-OFFER-REFUSED <MSG-BW-ALREADY-REFUSED>)
               (T <SETG BW-OFFER-REFUSED T> <GAIN ,HERO ,A-KARMA 5> <MSG-BW-REFUSED>)> <RTRUE>)>)>>
<ROUTINE BW-WORLDSHIP-F (RARG) <COND (<EQUAL? .RARG ,M-LOOK> <MSG-BW-WORLDSHIP> <RTRUE>)>>
<ROUTINE BW-CONVERTER-F (RARG) <COND (<EQUAL? .RARG ,M-LOOK> <MSG-BW-CONVERTER> <RTRUE>)>>
<ROUTINE BW-KLAW-F ()
 <COND (<EQUAL? ,PRSO ,BW-KLAW>
  <COND (<VERB? EXAMINE LISTEN TALK TELL ASK HELLO ANSWER>
         <MSG-BW-KLAW> <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)
        (<VERB? RPG-ATTACK PUSH> <MSG-BW-KLAW-STRIKE> <RTRUE>)>)>>
<ROUTINE BW-PRISM-F ()
 <COND (<EQUAL? ,PRSO ,BW-PRISM>
  <COND (<VERB? EXAMINE READ LISTEN TAKE> <MSG-BW-PRISM> <RTRUE>)
        (<VERB? OPEN USE TURN MOVE PUSH RPG-POWER RPG-DISABLE>
         <COND (,BW-KLAW-FREE <MSG-BW-PRISM-OPEN>)
               (T <SETG BW-KLAW-FREE T> <GAIN ,HERO ,A-KARMA 5> <MSG-BW-FREE>)> <RTRUE>)>)>>
<ROUTINE BW-PLANS-F ()
 <COND (<EQUAL? ,PRSO ,BW-PLANS>
  <COND (<VERB? EXAMINE READ SEARCH> <SETG BW-PLAN-READ T> <MSG-BW-PLANS> <RTRUE>)
        (<VERB? TAKE USE LISTEN> <MSG-BW-PLANS-HINT> <RTRUE>)>)>>
<ROUTINE BW-REVERSE-F ()
 <COND (<EQUAL? ,PRSO ,BW-REVERSE>
  <COND (<VERB? EXAMINE READ LISTEN TAKE> <MSG-BW-REVERSE> <RTRUE>)
        (<VERB? USE TURN MOVE PUSH PULL RPG-POWER RPG-DISABLE>
         <COND (<NOT ,BW-PLAN-READ> <MSG-BW-REVERSE-BLOCK>)
               (,BW-WON <RTRUE>)
               (<NOT ,BW-EVAC-ROUTE> <MSG-BW-EVACUATION-BLOCK>)
               (<NOT ,BW-RETURN-READY>
                <TELL "The converter could return power to an empty line. Read the dock slate east of the sound gallery, then set the dial in the return station." CR>)
               (T <SETG BW-WON 3> <GAIN ,HERO ,A-KARMA 20>
                  <COND (,BW-BELL-RUNG <MSG-VILLAGE-FAREWELL>)>
                  <MSG-BW-EVACUATION-END>
                  <BWD-AFTERMATH>
                  <MSG-BW-REVERSE-END> <FINISH>)> <RTRUE>)>)>>

;"Evacuation scenes."

;"A storm divides the evacuation. Signals, supplies and the return circuit
  stay usable independently of the hero's power checks."

<GLOBAL BW-PASSENGERS-READ <>>
<GLOBAL BW-CISTERN-SET <>>
<GLOBAL BW-PLANK-DOWN <>>
<GLOBAL BW-SURVEY-READ <>>
<GLOBAL BW-VANE-READ <>>
<GLOBAL BW-SIGNAL-PINNED <>>
<GLOBAL BW-SIGNAL-ROUTE <>>
<GLOBAL BW-FAMILIES-MATCHED <>>
<GLOBAL BW-SCREEN-SET <>>
<GLOBAL BW-FERRY-SET <>>
<GLOBAL BW-GRAIN-READY <>>
<GLOBAL BW-RATIONS-READY <>>
<GLOBAL BW-MUSTER-ROUTE <>>
<GLOBAL BW-EVAC-ROUTE <>>
<GLOBAL BW-DOCK-READ <>>
<GLOBAL BW-BRAKE-SET <>>
<GLOBAL BW-RETURN-CHART-READ <>>
<GLOBAL BW-ECHO-HEARD <>>
<GLOBAL BW-BALLAST-LINKED <>>
<GLOBAL BW-RETURN-READY <>>

<ROUTINE BWX-PASSENGERS-F ()
 <COND (<VERB? READ EXAMINE>
        <COND (,EVACUATED
               <SETG BW-PASSENGERS-READ T>
               <TELL "The skiff passengers are all on the board. One of them, Ren, has asked to stay beside her grandfather. Copy their names for the village. The ridge is quicker on foot. The canal ferry can carry people who need a rest." CR>)
              (T <TELL "There is space for the people from the skiff. Bring them ashore and their names can be entered here." CR>)>)>>

<ROUTINE BWX-WATER-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The waterwheel feeds the canal. Turn it to raise the waiting ferry to its landing." CR>)
       (<VERB? MOVE PUSH TURN BW-TURN USE>
        <COND (,BW-CISTERN-SET <TELL "The wheel is latched open. Water is still flowing toward the canal." CR>)
              (T <SETG BW-CISTERN-SET T>
                 <TELL "Water climbs above the old tide mark and spills into the canal. Far below, a ferry rises from the mud." CR>)>)>>

<ROUTINE BWX-PLANK-F ()
 <COND (<VERB? EXAMINE>
        <COND (,BW-PLANK-DOWN <TELL "The gangplank lies level across the gap." CR>)
              (T <TELL "Push the gangplank over its balance point to reach the survey station." CR>)>)
       (<VERB? PUSH MOVE BW-PULL BW-TURN USE>
        <COND (,BW-PLANK-DOWN <TELL "The gangplank is already down." CR>)
              (T <SETG BW-PLANK-DOWN T>
                 <TELL "The gangplank tips over and rests on the far stone. The survey station is north." CR>)>)>>

<ROUTINE BWX-SURVEY-F ()
 <COND (<VERB? READ EXAMINE>
        <SETG BW-SURVEY-READ T>
        <TELL "The survey chart has two lines. The blue ridge path serves people who can walk in the wind. The amber canal path lets them ride, but its ferry sits too low until the cistern fills. The gatehouse signal tells the crew which line to work." CR>)>>

<ROUTINE BWX-VANE-F ()
 <COND (<VERB? READ EXAMINE>
        <SETG BW-VANE-READ T>
        <TELL "The vane drops when the gusts come from below. The wind screen at Mill Walk should face the valley to keep the ridge crossing calm." CR>)>>

<ROUTINE BWX-FLARE-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
        <COND (<FSET? ,BWX-FLARE-LOCKER ,OPENBIT>
               <TELL "The locker is open. Look for a flag with a loop to clip to " THE ,BWX-SIGNAL-MAST ,PERIOD>)
              (T <TELL "The flare locker has a loose lid. You can open it by hand." CR>)>)
       (<VERB? OPEN>
        <FSET ,BWX-FLARE-LOCKER ,OPENBIT>
        <COND (<IN? ,BWX-SIGNAL-FLAG ,BWX-FLARE-LOCKER>
               <TELL "Inside the locker is a folded signal flag." CR>)
              (T <TELL "The signal flag is out of the locker." CR>)>)>>

<ROUTINE BWX-FLAG-F ()
 <COND (<VERB? EXAMINE>
        <TELL "One face is blue, the other amber. A sewn loop fits " THE ,BWX-SIGNAL-MAST ,PERIOD>)>>

<ROUTINE BWX-MAST-F ()
 <COND (<AND <VERB? PUT PUT-ON BW-FIT> <EQUAL? ,PRSO ,BWX-SIGNAL-FLAG> <EQUAL? ,PRSI ,BWX-SIGNAL-MAST>>
        <COND (,BW-SIGNAL-PINNED <TELL "The flag is already pinned." CR>)
              (<IN? ,BWX-SIGNAL-FLAG ,WINNER>
               <SETG BW-SIGNAL-PINNED T>
               <REMOVE ,BWX-SIGNAL-FLAG>
               <TELL "The loop catches. From the gatehouse you can lift either face of the same flag." CR>)
              (T <TELL "You need to have the signal flag in hand." CR>)>)
       (<VERB? EXAMINE LOOK-INSIDE>
        <COND (,BW-SIGNAL-PINNED <TELL "The flag is attached. The two levers in the gatehouse decide which face the crew sees." CR>)
              (T <TELL "There is an empty catch. Put the signal flag in " THE ,BWX-SIGNAL-MAST ,PERIOD>)>)>>

<ROUTINE BWX-ROUTE-LEVER-F ("AUX" ROUTE)
 <SET ROUTE <COND (<EQUAL? ,PRSO ,BWX-RIDGE-LEVER> 1) (T 2)>>
 <COND (<VERB? EXAMINE>
        <COND (<EQUAL? .ROUTE 1>
               <TELL "Pull the ridge lever to send the crew to Mill Walk. The walkers will use the wind screen." CR>)
              (T <TELL "Pull the canal lever to send the crew to Reed Path. The ferry needs water from the cistern." CR>)>)
       (<VERB? MOVE PUSH BW-PULL BW-TURN USE>
        <COND (,BW-EVAC-ROUTE <TELL "The receiving gate is open. People are already on the route they agreed to." CR>)
              (<NOT ,BW-SURVEY-READ> <TELL "The lever sends a crew to a path below. Read the survey chart so you know whom that path will serve." CR>)
              (<NOT ,BW-PASSENGERS-READ> <TELL "The crew needs to know who is coming. Read the passenger board in the dispatch yard after rescuing the skiff." CR>)
              (<NOT ,BW-SIGNAL-PINNED> <TELL "The lever tugs an empty line. Fit the flag to the mast in the signal loft." CR>)
              (<EQUAL? .ROUTE ,BW-SIGNAL-ROUTE> <TELL "That route is already showing." CR>)
              (T <SETG BW-SIGNAL-ROUTE .ROUTE>
                 <COND (<EQUAL? .ROUTE 1>
                        <TELL "The flag shows blue. The dispatch crew heads for Mill Walk beyond the village commons. The camp steps are open below you." CR>)
                       (T <TELL "The flag shows amber. The dispatch crew takes the canal path at the village commons. The camp steps are open below you." CR>)>)>)>>

<ROUTINE BW-RIDGE-PATH ()
 <COND (<EQUAL? ,BW-SIGNAL-ROUTE 1> ,BWX-MILL-WALK)
       (T <TELL "There is no crew on Mill Walk. Send the blue ridge signal from the gatehouse to use that path." CR> <RFALSE>)>>

<ROUTINE BW-CANAL-PATH ()
 <COND (<EQUAL? ,BW-SIGNAL-ROUTE 2> ,BWX-REED-PATH)
       (T <TELL "There is no crew on Reed Path. Send the amber canal signal from the gatehouse to use that path." CR> <RFALSE>)>>

<ROUTINE BWX-FAMILY-F ()
 <COND (<VERB? READ EXAMINE>
        <COND (,BW-PASSENGERS-READ
               <SETG BW-FAMILIES-MATCHED T>
               <TELL "You match the families to the names from the passenger board. Ren has drawn a loop around herself and her grandfather. You leave their names together for " THE ,BWX-MUSTER-ROLL ,PERIOD>)
              (T <TELL "The family board has spaces beside several names. The passenger board in the dispatch yard will tell you who came off the skiff." CR>)>)>>

<ROUTINE BWX-SCREEN-F ()
 <COND (<VERB? EXAMINE> <TELL "The wind screen swivels on its foot. The weather vane on the bluff can tell you which way to set it." CR>)
       (<VERB? PUSH MOVE BW-TURN USE>
        <COND (<NOT ,BW-VANE-READ>
               <TELL "The wind could catch either face. Check the weather vane on Beacon Bluff before setting the screen." CR>)
              (,BW-SCREEN-SET <TELL "The screen is already shielding the walk." CR>)
              (T <SETG BW-SCREEN-SET T>
                 <TELL "You set the screen toward the valley. In the quiet behind it, Ren takes her grandfather's arm and the two walk through." CR>)>)>>

<ROUTINE BWX-FERRY-F ()
 <COND (<VERB? EXAMINE> <TELL "The ferry chain can bring the ferry to the landing, once the cistern has raised the water." CR>)
       (<VERB? PUSH MOVE BW-PULL USE>
        <COND (<NOT ,BW-CISTERN-SET>
               <TELL "The ferry digs into the mud. Turn the waterwheel at the rain cistern to lift it." CR>)
              (,BW-FERRY-SET <TELL "The ferry is already tied to the landing." CR>)
              (T <SETG BW-FERRY-SET T>
                 <TELL "The ferry noses up against the landing. Ren's grandfather sits down in the bow and holds a place at his side." CR>)>)>>

<ROUTINE BWX-GRAIN-F ()
 <COND (<VERB? EXAMINE> <TELL "There is enough dry grain for the walk or the boat. Pull the scoop through it and fill the meal sacks." CR>)
       (<VERB? MOVE PUSH BW-PULL USE>
        <COND (,BW-GRAIN-READY <TELL "The sacks for the journey are already full." CR>)
              (T <SETG BW-GRAIN-READY T>
                 <TELL "You fill enough sacks for everyone on the family board. The granary runner takes them into the assembly room." CR>)>)>>

<ROUTINE BWX-RATIONS-F ()
 <COND (<VERB? EXAMINE> <TELL "The ration chest has separate bundles for families traveling together." CR>)
       (<VERB? OPEN USE>
        <COND (<NOT ,BW-GRAIN-READY> <TELL "The chest is empty. Fill the meal sacks with the grain scoop in the granary." CR>)
              (<NOT ,BW-FAMILIES-MATCHED> <TELL "The grain is here. Check the family board in the commons so each bundle goes to the right people." CR>)
              (,BW-RATIONS-READY <TELL "The bundles have already gone to the families." CR>)
              (T <SETG BW-RATIONS-READY T>
                 <FSET ,BWX-RATION-CHEST ,OPENBIT>
                 <TELL "You open the chest and divide the bundles by household. Everyone going to the receiving gate has food for the crossing." CR>)>)>>

<ROUTINE BWX-MUSTER-F ()
 <COND (<VERB? READ EXAMINE>
        <COND (<NOT ,BW-RATIONS-READY> <TELL "The roll has names, but the travelers still need their bundles from " THE ,BWX-RATION-CHEST ,PERIOD>)
              (<EQUAL? ,BW-SIGNAL-ROUTE 1>
               <COND (,BW-SCREEN-SET <SETG BW-MUSTER-ROUTE 1>
                      <TELL "Everyone is accounted for on the ridge list. The receiving gate can open." CR>)
                     (T <TELL "The ridge walkers are waiting for the wind screen at Mill Walk." CR>)>)
              (<EQUAL? ,BW-SIGNAL-ROUTE 2>
               <COND (,BW-FERRY-SET <SETG BW-MUSTER-ROUTE 2>
                      <TELL "Everyone is accounted for on the ferry list. The receiving gate can open." CR>)
                     (T <TELL "The canal group is waiting for the ferry at Reed Path." CR>)>)
              (T <TELL "The muster room is waiting for the gatehouse signal." CR>)>)>>

<ROUTINE BWX-RECEIVE-F ()
 <COND (<VERB? EXAMINE> <TELL "Open this gate after the muster roll confirms everybody is here." CR>)
       (<VERB? CLOSE>
        <COND (,BW-EVAC-ROUTE <TELL "A catch holds it open for the families." CR>)
              (T <TELL "The receiving gate is already closed." CR>)>)
       (<VERB? OPEN MOVE PUSH USE>
        <COND (,BW-EVAC-ROUTE <TELL "The receiving gate is open. The families are waiting under cover." CR>)
              (<OR <NOT ,BW-MUSTER-ROUTE> <NOT <EQUAL? ,BW-MUSTER-ROUTE ,BW-SIGNAL-ROUTE>>>
               <TELL "Check the muster roll for the route currently showing. Everyone needs to be accounted for before the gate opens." CR>)
              (T <SETG BW-EVAC-ROUTE ,BW-MUSTER-ROUTE>
                 <FSET ,BWX-RECEIVING-GATE ,OPENBIT>
                 <COND (<EQUAL? ,BW-EVAC-ROUTE 1>
                        <TELL "The ridge crew brings the last walkers under cover. Ren taps her grandfather's boot to show him they made it." CR>)
                       (T <TELL "The ferry crew brings its passengers under cover. Ren makes her grandfather laugh by calling him captain." CR>)>
                 <TELL "The people are ready for a way home. Take the stair down to the market for the Loom or the Worldship." CR>)>)>>

<ROUTINE BWX-DOCK-F ()
 <COND (<VERB? READ EXAMINE>
        <SETG BW-DOCK-READ T>
        <TELL "The slate warns that the converter rocks the deck once each cycle. Push the bridge brake when the deck dips on your side. A return chart in the map vault shows where power can go." CR>)>>

<ROUTINE BWX-BRAKE-F ()
 <COND (<VERB? EXAMINE> <TELL "The bridge brake has a tooth that must take the deck's weight. Check the dock slate for when to push it." CR>)
       (<VERB? PUSH MOVE BW-TURN USE>
        <COND (<NOT ,BW-DOCK-READ> <TELL "The deck is rising under the brake. Read the dock slate so you know when to set it." CR>)
              (,BW-BRAKE-SET <TELL "The brake is holding the deck level." CR>)
              (T <SETG BW-BRAKE-SET T>
                 <TELL "You wait for the dip. The brake takes the deck's weight, and the way north to the cargo hold comes level." CR>)>)>>

<ROUTINE BWX-DRAWER-F ()
 <COND (<VERB? EXAMINE> <TELL "A diagram on the cargo drawer shows a shunt bridging two contacts. The drawer can be opened the rest of the way." CR>)
       (<VERB? OPEN>
        <FSET ,BWX-CARGO-DRAWER ,OPENBIT>
        <COND (<IN? ,BWX-BRASS-SHUNT ,BWX-CARGO-DRAWER>
               <TELL "A brass shunt sits in a cutout in the drawer." CR>)
              (T <TELL "The shunt's cutout is empty." CR>)>)>>

<ROUTINE BWX-SHUNT-F ()
 <COND (<VERB? EXAMINE> <TELL "The shunt joins two contacts exactly the width of the gap in " THE ,BWX-BALLAST-SOCKET ,PERIOD>)>>

<ROUTINE BWX-CHART-F ()
 <COND (<VERB? READ EXAMINE>
        <SETG BW-RETURN-CHART-READ T>
        <TELL "Two lines lead back toward Battleworld. Either can return power, but only the one receiving a live answer is safe. Listen at the echo grille to hear which route the people are using." CR>)>>

<ROUTINE BWX-GRILLE-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (<NOT ,BW-EVAC-ROUTE> <TELL "The grille repeats your steps. It will relay an answer when the receiving gate is open and the people are in shelter." CR>)
              (T <SETG BW-ECHO-HEARD T>
                 <COND (,BW-KLAW-FREE <TELL "Klaw taps a note beside the open prism. An answer comes through the grille. ">)>
                 <COND (<EQUAL? ,BW-EVAC-ROUTE 1>
                        <TELL "Three brisk footfalls answer from the ridge. That is the line carrying the live signal." CR>)
                       (T <TELL "Two deliberate knocks answer from the canal ferry. That is the line carrying the live signal." CR>)>)>)>>

<ROUTINE BWX-BALLAST-F ()
 <COND (<AND <VERB? PUT PUT-ON BW-FIT> <EQUAL? ,PRSO ,BWX-BRASS-SHUNT> <EQUAL? ,PRSI ,BWX-BALLAST-SOCKET>>
        <COND (,BW-BALLAST-LINKED <TELL "The ballast circuit is already joined." CR>)
              (<IN? ,BWX-BRASS-SHUNT ,WINNER>
               <SETG BW-BALLAST-LINKED T>
               <REMOVE ,BWX-BRASS-SHUNT>
               <TELL "The shunt bridges the gap. The bright line continues north to the return station." CR>)
              (T <TELL "Have the brass shunt in hand before fitting it." CR>)>)
       (<VERB? EXAMINE LOOK-INSIDE>
        <COND (,BW-BALLAST-LINKED <TELL "There is a steady light in the joined socket." CR>)
              (T <TELL "Fit the brass shunt into the ballast socket to join the return circuit." CR>)>)>>

<ROUTINE BWX-DIAL-F ()
 <COND (<VERB? EXAMINE> <TELL "The dial can connect the converter to the line where the receiving crew answers." CR>)
       (<VERB? TURN BW-TURN MOVE USE>
        <COND (,BW-RETURN-READY <TELL "The dial is already set to the live line." CR>)
              (<NOT ,BW-RETURN-CHART-READ> <TELL "Read the return chart in the map vault to learn what the two positions mean." CR>)
              (<NOT ,BW-BALLAST-LINKED> <TELL "The dial has no power. Fit the brass shunt in " THE ,BWX-BALLAST-SOCKET ,PERIOD>)
              (<NOT ,BW-ECHO-HEARD> <TELL "You need an answer from the people. Listen to the echo grille after opening " THE ,BWX-RECEIVING-GATE ,PERIOD>)
              (T <SETG BW-RETURN-READY T>
                 <COND (<EQUAL? ,BW-EVAC-ROUTE 1> <TELL "You connect the converter to the live ridge line." CR>)
                       (T <TELL "You connect the converter to the live canal line." CR>)>
                 <TELL "The converter is through the west passage." CR>)>)>>

<ROUTINE MSG-BW-EVACUATION-BLOCK ()
 <COND (<NOT ,BW-SIGNAL-ROUTE>
        <TELL "Opening the door now would scatter the families. Start with the passenger board north of the repair shop and send a route from the gatehouse." CR>)
       (T <TELL "The dispatch crew is working, but the families are still out on the paths. Go north from the village and open the receiving gate after the muster." CR>)>>

<ROUTINE MSG-BW-EVACUATION-END ()
 <COND (<EQUAL? ,BW-EVAC-ROUTE 1>
        <TELL "The ridge walkers go through in pairs. Ren waits until her grandfather steps over, then follows him with their two packs." CR>)
       (<EQUAL? ,BW-EVAC-ROUTE 2>
        <TELL "The ferry crew comes through together. Ren carries the chain hook back to its owner before she joins her grandfather at the door." CR>)>>

<ROUTINE BWX-CHOICES ()
 <COND (<AND ,BW-SIGNAL-ROUTE <EQUAL? ,HERE ,CAMP>>
        <CHOICE "bw.camp.gatehouse" "Climb the gatehouse steps" "up" ,CHOICE-INVESTIGATE 88>)
       (<EQUAL? ,HERE ,MARKET>
        <CHOICE "bw.market.receiving" "Climb to the receiving house" "up" ,CHOICE-INVESTIGATE 80>)
       (<EQUAL? ,HERE ,WORKSHOP>
        <CHOICE "bw.shop.dispatch" "Go to the dispatch yard" "north" ,CHOICE-PROGRESS 97>)
       (<EQUAL? ,HERE ,VILLAGE>
        <CHOICE "bw.village.commons" "Go to the village commons" "north" ,CHOICE-PROGRESS 96>)
       (<EQUAL? ,HERE ,BW-WORLDSHIP>
        <CHOICE "bw.ship.dock" "Explore the return circuit from the dock" "east" ,CHOICE-PROGRESS 92>)
       (<EQUAL? ,HERE ,BW-CONVERTER>
        <CHOICE "bw.converter.station" "Check the return station" "east" ,CHOICE-INVESTIGATE 90>)
       (<EQUAL? ,HERE ,BWX-DISPATCH-YARD>
        <COND (<NOT ,BW-PASSENGERS-READ>
               <CHOICE "bw.dispatch.names" "Copy the rescued passengers' names" "read passenger board" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.dispatch.cistern" "Go to the rain cistern" "north" ,CHOICE-PROGRESS 91>
        <CHOICE "bw.dispatch.shop" "Return to the repair shop" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-RAIN-CISTERN>
        <COND (<NOT ,BW-CISTERN-SET>
               <CHOICE "bw.cistern.water" "Raise the water for the ferry" "turn waterwheel" ,CHOICE-INTERACT 100>)>
        <CHOICE "bw.cistern.crossing" "Walk to the dry crossing" "north" ,CHOICE-PROGRESS 91>
        <CHOICE "bw.cistern.dispatch" "Go back to dispatch" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-DRY-CROSSING>
        <COND (,BW-PLANK-DOWN <CHOICE "bw.crossing.survey" "Cross to the survey station" "north" ,CHOICE-PROGRESS 100>)
              (T <CHOICE "bw.crossing.plank" "Push the gangplank down" "push gangplank" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.crossing.cistern" "Go back to the cistern" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-SURVEY-STATION>
        <COND (<NOT ,BW-SURVEY-READ>
               <CHOICE "bw.survey.chart" "Read how the two routes differ" "read survey chart" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.survey.bluff" "Climb to Beacon Bluff" "north" ,CHOICE-PROGRESS 91>
        <CHOICE "bw.survey.crossing" "Go back to the crossing" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-BEACON-BLUFF>
        <COND (<NOT ,BW-VANE-READ>
               <CHOICE "bw.bluff.wind" "Find which way the gusts strike" "examine weather vane" ,CHOICE-INVESTIGATE 100>)>
        <CHOICE "bw.bluff.flare" "Climb to Flare Court" "north" ,CHOICE-PROGRESS 91>
        <CHOICE "bw.bluff.survey" "Go back to the survey station" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-FLARE-COURT>
        <COND (<NOT <FSET? ,BWX-FLARE-LOCKER ,OPENBIT>>
               <CHOICE "bw.flare.open" "Open the flare locker" "open flare locker" ,CHOICE-PROGRESS 100>)
              (<IN? ,BWX-SIGNAL-FLAG ,BWX-FLARE-LOCKER>
               <CHOICE "bw.flare.take" "Take the two-sided flag" "take signal flag" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.flare.loft" "Go to the signal loft" "north" ,CHOICE-PROGRESS 91>
        <CHOICE "bw.flare.bluff" "Go back to Beacon Bluff" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-SIGNAL-LOFT>
        <COND (<AND <NOT ,BW-SIGNAL-PINNED> <IN? ,BWX-SIGNAL-FLAG ,WINNER>>
               <CHOICE "bw.loft.fit" "Clip the flag to the mast" "put signal flag in signal mast" ,CHOICE-PROGRESS 100>)
              (<NOT ,BW-SIGNAL-PINNED>
               <CHOICE "bw.loft.mast" "Find what fits the mast" "examine signal mast" ,CHOICE-INVESTIGATE 99>)>
        <CHOICE "bw.loft.gatehouse" "Go to the gatehouse levers" "north" ,CHOICE-PROGRESS 91>
        <CHOICE "bw.loft.flare" "Go back to Flare Court" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-GATEHOUSE>
        <COND (<AND <NOT ,BW-EVAC-ROUTE> ,BW-PASSENGERS-READ ,BW-SURVEY-READ ,BW-SIGNAL-PINNED>
               <COND (<NOT <EQUAL? ,BW-SIGNAL-ROUTE 1>>
                      <CHOICE "bw.gatehouse.ridge" "Send the crew to the ridge for a walk" "pull ridge lever" ,CHOICE-PROGRESS 98>)>
               <COND (<NOT <EQUAL? ,BW-SIGNAL-ROUTE 2>>
                      <CHOICE "bw.gatehouse.canal" "Send the crew to the canal for a ferry" "pull canal lever" ,CHOICE-PROGRESS 97>)>)>
        <COND (,BW-SIGNAL-ROUTE
               <CHOICE "bw.gatehouse.camp" "Take the steps down to camp" "down" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.gatehouse.loft" "Go back to the signal loft" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-COMMONS>
        <COND (<NOT ,BW-FAMILIES-MATCHED>
               <CHOICE "bw.commons.names" "Match the families to the passenger list" "read family board" ,CHOICE-PROGRESS 100>)>
        <COND (<EQUAL? ,BW-SIGNAL-ROUTE 1>
               <CHOICE "bw.commons.ridge" "Follow the blue signal to Mill Walk" "north" ,CHOICE-PROGRESS 98>)
              (<EQUAL? ,BW-SIGNAL-ROUTE 2>
               <CHOICE "bw.commons.canal" "Follow the amber signal to Reed Path" "east" ,CHOICE-PROGRESS 98>)>
        <CHOICE "bw.commons.village" "Go back to the village" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-MILL-WALK>
        <COND (<NOT ,BW-SCREEN-SET>
               <CHOICE "bw.walk.screen" "Try setting the wind screen" "push wind screen" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.walk.granary" "Go east to the granary" "east" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.walk.commons" "Go back to the commons" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-REED-PATH>
        <COND (<NOT ,BW-FERRY-SET>
               <CHOICE "bw.reeds.chain" "Bring the ferry in by its chain" "pull ferry chain" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.reeds.granary" "Go north to the granary" "north" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.reeds.commons" "Go back to the commons" "west" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-GRANARY>
        <COND (<NOT ,BW-GRAIN-READY>
               <CHOICE "bw.granary.sacks" "Fill meal sacks for the crossing" "pull grain scoop" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.granary.assembly" "Go north to the assembly room" "north" ,CHOICE-PROGRESS 93>
        <COND (<EQUAL? ,BW-SIGNAL-ROUTE 1>
               <CHOICE "bw.granary.walk" "Go back to Mill Walk" "west" ,CHOICE-RETURN 82>)
              (<EQUAL? ,BW-SIGNAL-ROUTE 2>
               <CHOICE "bw.granary.reeds" "Go back to Reed Path" "south" ,CHOICE-RETURN 82>)>)
       (<EQUAL? ,HERE ,BWX-ASSEMBLY-ROOM>
        <COND (<NOT ,BW-RATIONS-READY>
               <CHOICE "bw.assembly.rations" "Try handing out the families' rations" "open ration chest" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.assembly.muster" "Go to Muster Court" "north" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.assembly.granary" "Go back to the granary" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-MUSTER-COURT>
        <COND (<NOT ,BW-EVAC-ROUTE>
               <CHOICE "bw.muster.roll" "Check who has made it to shelter" "read muster roll" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.muster.receiving" "Go to the receiving house" "east" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.muster.assembly" "Go back to the assembly room" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-RECEIVING-HOUSE>
        <COND (<NOT ,BW-EVAC-ROUTE>
               <CHOICE "bw.receiving.gate" "Try opening the receiving gate" "open receiving gate" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.receiving.market" "Take the stair down to the market" "down" ,CHOICE-PROGRESS 94>
        <CHOICE "bw.receiving.muster" "Go back to Muster Court" "west" ,CHOICE-RETURN 92>)
       (<EQUAL? ,HERE ,BWX-DOCK-LANDING>
        <COND (<NOT ,BW-DOCK-READ>
               <CHOICE "bw.dock.slate" "Read the warning on the dock slate" "read dock slate" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.dock.walk" "Go to the counterweight walk" "north" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.dock.gallery" "Return to the sound gallery" "west" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-COUNTERWEIGHT-WALK>
        <COND (,BW-BRAKE-SET <CHOICE "bw.counterweight.hold" "Cross to the cargo hold" "north" ,CHOICE-PROGRESS 100>)
              (T <CHOICE "bw.counterweight.brake" "Try bracing the moving deck" "push bridge brake" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.counterweight.dock" "Go back to the dock landing" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-CARGO-HOLD>
        <COND (<NOT <FSET? ,BWX-CARGO-DRAWER ,OPENBIT>>
               <CHOICE "bw.cargo.drawer" "Open the cargo drawer" "open cargo drawer" ,CHOICE-PROGRESS 100>)
              (<IN? ,BWX-BRASS-SHUNT ,BWX-CARGO-DRAWER>
               <CHOICE "bw.cargo.shunt" "Take the brass connector" "take brass shunt" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.cargo.maps" "Go to the map vault" "north" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.cargo.walk" "Go back to the counterweight walk" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-MAP-VAULT>
        <COND (<NOT ,BW-RETURN-CHART-READ>
               <CHOICE "bw.maps.chart" "Read how the power can return to the planet" "read return chart" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.maps.echo" "Go to the echo hall" "north" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.maps.cargo" "Go back to the cargo hold" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-ECHO-HALL>
        <COND (<NOT ,BW-ECHO-HEARD>
               <CHOICE "bw.echo.listen" "Listen for a reply from the receiving crew" "listen to echo grille" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.echo.ballast" "Go to the ballast walk" "north" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.echo.maps" "Go back to the map vault" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-BALLAST-WALK>
        <COND (<AND <NOT ,BW-BALLAST-LINKED> <IN? ,BWX-BRASS-SHUNT ,WINNER>>
               <CHOICE "bw.ballast.fit" "Join the two contacts with the shunt" "fit brass shunt in ballast socket" ,CHOICE-PROGRESS 100>)
              (<NOT ,BW-BALLAST-LINKED>
               <CHOICE "bw.ballast.socket" "Inspect the gap in the return circuit" "examine ballast socket" ,CHOICE-INVESTIGATE 98>)>
        <CHOICE "bw.ballast.station" "Go to the return station" "north" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.ballast.echo" "Go back to the echo hall" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-RETURN-STATION>
        <COND (<NOT ,BW-RETURN-READY>
               <CHOICE "bw.station.dial" "Try setting the dial to the live return line" "turn return dial" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.station.converter" "Go west to the converter room" "west" ,CHOICE-PROGRESS 93>
        <COND (,BW-BRAKE-SET
               <CHOICE "bw.station.ballast" "Go back to the ballast walk" "south" ,CHOICE-RETURN 82>)>)>
 <COND (<AND <NOT ,BW-SIGNAL-PINNED> <IN? ,BWX-SIGNAL-FLAG ,HERE>>
        <CHOICE "bw.flag.retake" "Pick the signal flag back up" "take signal flag" ,CHOICE-PROGRESS 100>)>
 <COND (<AND <NOT ,BW-BALLAST-LINKED> <IN? ,BWX-BRASS-SHUNT ,HERE>>
        <CHOICE "bw.shunt.retake" "Pick the brass shunt back up" "take brass shunt" ,CHOICE-PROGRESS 100>)>>

;"District scenes."

;"Local relief work: ridge warning, village bedding, and the live witness.
  The three optional discoveries change the return epilogue but never block
  the original finale. Rooms and object declarations live in dungeon.zil."

<GLOBAL BWD-DRAIN-LOW <>>
<GLOBAL BWD-RIDGE-SENT <>>
<GLOBAL BWD-MATCHED <>>
<GLOBAL BWD-WRAPPED <>>
<GLOBAL BWD-BEDDING-SENT <>>
<GLOBAL BWD-REPEAT-HEARD <>>
<GLOBAL BWD-SAMPLE-PRINTED <>>
<GLOBAL BWD-WITNESS-SENT <>>

<ROUTINE BWD-HINGE-F ()
 <COND (<VERB? EXAMINE> <TELL "The lower pin has worn to a bright half-moon. The door is gone; its hinge still moves when the shelters breathe." CR>)
       (<VERB? PUSH MOVE> <TELL "The hinge turns half an inch. Somewhere underneath, water answers the click." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-NAILS-F ()
 <COND (<VERB? EXAMINE> <TELL "The top nail is green; the water must have stood that high for a long while. The north passage was built higher than this one." CR>)
       (<VERB? RUB> <TELL "The highest nail has a wire around it. Someone measured a child against this wall well after the flood." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-SLUICE-F ()
 <COND (<VERB? EXAMINE RUB KNOCK>
        <COND (,BWD-DRAIN-LOW
               <TELL "The blue notch marks a safe depth. The float has dropped below it; the treads on the crossing are clear." CR>)
              (<VERB? RUB KNOCK>
               <TELL "The float shivers without dropping. Water must actually leave the drain." CR>)
              (T <TELL "A blue notch marks a safe depth. The brass float is above the notch. Pumping the drain would clear the crossing." CR>)>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-COUNTER-F ()
 <COND (<VERB? EXAMINE> <TELL "There is a shallow circle cut into the felt. Someone set a hot cup here often enough to burn its shape into the stone." CR>)
       (<VERB? RUB> <TELL "The felt is only damp at the edges. This would still be a good place to rest." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-DRAIN-F ()
 <COND (<VERB? EXAMINE> <TELL "A bent tube leads to a channel farther down the slope. Push the piston to send water out of the shelter." CR>)
       (<VERB? PUSH MOVE USE RPG-POWER>
        <COND (,BWD-DRAIN-LOW <TELL "Only a trickle remains in the drain." CR>)
              (T <SETG BWD-DRAIN-LOW T>
                 <TELL "The piston coughs. Water slips under the blue mark and you hear the boards at the crossing settle." CR>)>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-BENCH-F ()
 <COND (<VERB? EXAMINE> <TELL "The groove takes one fine strand. A warning signal needs a note fine enough to pass through the slotted rotor." CR>)
       (<VERB? RUB> <TELL "A thumbnail catches in the groove. Whoever did this had to hear the note again and again." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-MEASURE-F ()
 <COND (<VERB? EXAMINE> <TELL "Above the blue line is safe footing. Below it the crossing is too deep to see the next tread. The drain pit controls this water." CR>)
       (<VERB? RUB> <TELL "Your finger traces a set of small grooves: people tested the water here, not from the dry end." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-CABINET-F ()
 <COND (<VERB? EXAMINE> <TELL "The cupboard has a spring catch, not a lock. Open it to look for a part small enough to fit the ridge rotor." CR>)
       (<VERB? OPEN> <COND (<FSET? ,BWD-CABINET-PROP ,OPENBIT>
               <TELL "It is already open." CR>)
              (T <FSET ,BWD-CABINET-PROP ,OPENBIT>
                 <COND (<IN? ,BWD-REED ,BWD-CABINET-PROP> <TELL "You catch the spring with your thumb. Inside, a small ceramic reed lies in a felt groove." CR>)
                       (T <TELL "You open it. It is empty." CR>)>)>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-TELLTALE-F ()
 <COND (<VERB? EXAMINE> <TELL "The strip lifts twice. Two short notes meant shelter, not an order to run. The rotor was cut to make that warning." CR>)
       (<VERB? LISTEN> <TELL "Click, click. It is the same interval as two footsteps, with plenty of room for a slower third." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-RAG-F ()
 <COND (<VERB? EXAMINE> <TELL "The bars protect a drainage channel, not a doorway. Past the grating the duct comes up against the old rotor." CR>)
       (<VERB? PULL BW-PULL MOVE> <TELL "The grating is pinned from below. You straighten one sodden strip instead of sending it down the drain." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-ROTOR-F ()
 <COND (<AND <VERB? PUT PUT-ON BW-FIT> <EQUAL? ,PRSI ,BWD-ROTOR-PROP>>
        <COND (<NOT <EQUAL? ,PRSO ,BWD-REED>> <TELL "That will not fit. A reed would fit in the near slot. That slot speaks at the end of a pulse; a bare rotor just rattles." CR>)
              (<NOT <IN? ,BWD-REED ,WINNER>> <TELL "Hold it in your hand before fitting it." CR>)

              (T <MOVE ,BWD-REED ,BWD-ROTOR-PROP> <TELL "The reed touches both walls of the slot. The next gust sets it humming." CR>)>)
       (<AND <EQUAL? ,PRSO ,BWD-ROTOR-PROP> <VERB? EXAMINE LOOK-INSIDE>> <TELL "A reed would fit in the near slot. That slot speaks at the end of a pulse; a bare rotor just rattles." CR>)
       (<AND <EQUAL? ,PRSO ,BWD-ROTOR-PROP> <VERB? OPEN USE>> <TELL "A reed would fit in the near slot. That slot speaks at the end of a pulse; a bare rotor just rattles." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-WIND-F ()
 <COND (<VERB? EXAMINE> <TELL "Two layers of paper fold the echoes inward. You can hear the rotor from this recess without the storm drowning it out." CR>)
       (<VERB? LISTEN> <TELL "The sound in the folds is the rotor, separated from the rush of wind." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-LOOKOUT-F ()
 <COND (<VERB? EXAMINE> <TELL "The crank lets wind into the rotor. With a fitted reed and the duct drained, turning it sends a two-note warning down to camp." CR>)
       (<VERB? TURN BW-TURN MOVE PUSH USE>
        <COND (,BWD-RIDGE-SENT <TELL "The shelters below know the signal now. They answer with two knocks." CR>)
              (<NOT <IN? ,BWD-REED ,BWD-ROTOR-PROP>>
               <TELL "The bare rotor clatters. Fit the ceramic reed in the wind rotor first." CR>)
              (<NOT ,BWD-DRAIN-LOW>
               <TELL "The rotor hums, but the flooded duct swallows it. Lower the water at " THE ,BWD-DRAIN-PROP ,PERIOD>)
              (T <SETG BWD-RIDGE-SENT T>
                 <TELL "Two short notes carry down the ridge. For a second there is no reply. Then they come back, the second knock made by a smaller hand." CR>)>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-CHALK-F ()
 <COND (<VERB? EXAMINE> <TELL "The people collecting bedding wrote down names, not numbers. Ren put her name and her grandfather’s on one line." CR>)
       (<VERB? READ> <TELL "The first names have a red string across them. Follow the bedding tally to learn where those households meant to wait." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-WARM-F ()
 <COND (<VERB? EXAMINE> <TELL "The top is too hot, the sides just right. The marks at knee height are from children warming their hands." CR>)
       (<VERB? RUB> <TELL "The heat travels under your fingernails. Outside, the rain does not seem quite so loud." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-TALLY-F ()
 <COND (<VERB? READ EXAMINE> <TELL "The tally reads REN + GRANDFATHER: RED BIRD. The tag they need is on the nest cord in the rookery. Match it to the bedding basket when you take it out." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-SLEEP-F ()
 <COND (<AND <VERB? PUT PUT-ON BW-FIT> <EQUAL? ,PRSI ,BWD-SLEEP-PROP>>
        <COND (<NOT <EQUAL? ,PRSO ,BWD-TAG>> <TELL "That will not fit. The lid closes over a neat shallow notch. A red-bird tag would catch there without ripping the linen." CR>)
              (<NOT <IN? ,BWD-TAG ,WINNER>> <TELL "Hold it in your hand before fitting it." CR>)
              (,BWD-MATCHED <TELL "That household’s bedding is already matched." CR>)
              (T <SETG BWD-MATCHED T> <MOVE ,BWD-TAG ,BWD-SLEEP-PROP> <TELL "The tag catches. Under the basket’s handle you find a blanket stitched to a smaller one. In the mending room, the quilt frame can hold them together." CR>)>)
       (<AND <EQUAL? ,PRSO ,BWD-SLEEP-PROP> <VERB? EXAMINE LOOK-INSIDE>> <TELL "The lid closes over a neat shallow notch. A red-bird tag would catch there without ripping the linen." CR>)
       (<AND <EQUAL? ,PRSO ,BWD-SLEEP-PROP> <VERB? OPEN USE>> <TELL "The lid closes over a neat shallow notch. A red-bird tag would catch there without ripping the linen." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-SILL-F ()
 <COND (<VERB? EXAMINE> <TELL "The marks stop at Ren’s chin. The last one was added while her grandfather was sitting close enough to hold the ribbon taut." CR>)
       (<VERB? RUB> <TELL "Someone left the last knot loose. There can be another mark if they make it home." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-BREAD-F ()
 <COND (<VERB? EXAMINE> <TELL "The clamp can hold bread with one hand, the way a neighbor might hold a door. The bite marks are small." CR>)
       (<VERB? PUSH MOVE> <TELL "The clamp opens. You leave the bread where the next person can get at it." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-ROOK-F ()
 <COND (<VERB? EXAMINE> <TELL "The cord is worn at the red-bird loop. Families hung their bedding tags here so they could carry a basket with both hands." CR>)
       (<VERB? PULL BW-PULL MOVE> <TELL "The cord springs back. Only the tag clipped to it should come away." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-APRON-F ()
 <COND (<VERB? EXAMINE> <TELL "The bottom link hangs in the gutter so water doesn’t drum on the windows. A loop above it was repaired with a crooked bit of wire." CR>)
       (<VERB? LISTEN> <TELL "Between the drops you hear someone counting only the people who have actually arrived." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-QUEUE-F ()
 <COND (<VERB? EXAMINE> <TELL "The rail is worn at the corner where families wait. Marks for the next place are carved in chalk, easy to rub out." CR>)
       (<VERB? RUB> <TELL "A low notch is deep enough for a child to curl three fingers into it." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-CHAPEL-F ()
 <COND (<VERB? EXAMINE> <TELL "The point is blunt so it won’t split thick linen. A tag on a loose blanket can be mended without unpicking the whole thing." CR>)
       (<VERB? RUB> <TELL "The needle rocks in the cork. Whoever left it set it where the next worker couldn’t prick a finger." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-QUILT-F ()
 <COND (<VERB? EXAMINE> <TELL "Tightening this frame will hold a whole household’s blankets together. First match the tag to its bedding basket so the right patch will show." CR>)
       (<VERB? PULL BW-PULL MOVE USE>
        <COND (,BWD-WRAPPED <TELL "The right bundles are tied. The crew hook at the river window will call the carriers." CR>)
              (<NOT ,BWD-MATCHED> <TELL "You could tie any two blankets here. Match the red bird tag to its basket in the blanket store before tightening the frame." CR>)
              (T <SETG BWD-WRAPPED T>
                 <TELL "You pull out the slack. A bigger quilt folds around a smaller one without hiding its corner. They can carry both without letting go of each other." CR>)>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-PLAY-F ()
 <COND (<VERB? EXAMINE> <TELL "The crowded square has an extra footprint in it. They must have given someone a turn who showed up late." CR>)
       (<VERB? RUB> <TELL "Chalk comes away on your palm. You put your own small dash next to the added square." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-RIVER-F ()
 <COND (<VERB? EXAMINE> <TELL "Pull the hook to tell the bedding crew that the packets are ready. They should stay where there is shelter until the blankets are identified and tied." CR>)
       (<VERB? PULL BW-PULL MOVE USE>
        <COND (,BWD-BEDDING-SENT <TELL "You hear the carriers on the sheltered path. They have what they came for." CR>)
              (<NOT ,BWD-WRAPPED> <TELL "No one should come out in this rain for loose blankets. Draw the quilt frame tight first." CR>)
              (T <SETG BWD-BEDDING-SENT T>
                 <TELL "A hook answers yours from downriver. Someone takes up the bedding. Ren holds the smaller corner while her grandfather takes the weight." CR>)>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-WAKE-F ()
 <COND (<VERB? EXAMINE> <TELL "The handrail is doubled where a place on the deck used to move. A crew that had to run here wanted one thing that would stay put." CR>)
       (<VERB? RUB> <TELL "The next tremor holds itself to the deck. The handrail keeps your fingers steady." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-LENS-F ()
 <COND (<VERB? EXAMINE> <TELL "The pupil is a tiny clock. It records one change after another, whether or not anyone has agreed to it." CR>)
       (<VERB? LISTEN> <TELL "The pupil rocks three times and resets. The sound might be a memory, except that it never breathes." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-CHEST-F ()
 <COND (<VERB? EXAMINE> <TELL "The envelope keeps a blank strip from curling in dry air. There is a thumb tab to open it." CR>)
       (<VERB? OPEN> <COND (<FSET? ,BWD-CHEST-PROP ,OPENBIT>
               <TELL "It is already open." CR>)
              (T <FSET ,BWD-CHEST-PROP ,OPENBIT>
                 <COND (<IN? ,BWD-SAMPLE ,BWD-CHEST-PROP> <TELL "The sleeve opens along its seam. A blank strip lies flat inside." CR>)
                       (T <TELL "You open it. It is empty." CR>)>)>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-HALL-F ()
 <COND (<VERB? EXAMINE> <TELL "One long shadow appears at the same point every time. It is the length of a single press, not the length of a voice." CR>)
       (<VERB? RUB> <TELL "A series of identical hills presses back. A hand at the other end would not make exactly the same mark twice." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-PRINT-F ()
 <COND (<VERB? EXAMINE> <TELL "The rack loads a recording one strip at a time. An empty strip goes through the printing bed farther in, not here." CR>)
       (<VERB? PUSH MOVE> <TELL "One empty clip advances. Its click is much louder than the paper it has not carried." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-WHISPER-F ()
 <COND (<VERB? EXAMINE> <TELL "The horn curls toward its source instead of out to a room. Listen through it to compare a live answer with a playback." CR>)
       (<VERB? LISTEN>
        <SETG BWD-REPEAT-HEARD T>
        <TELL "You hold your breath through two pulses. The same crowd answers each time, on exactly the same beat. Nobody is taking a breath on the far end." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-CLOAK-F ()
 <COND (<VERB? EXAMINE> <TELL "Inside the turned cuff there is a repaired seam, and a small thumb mark in the dust. It belonged to someone who expected to come back." CR>)
       (<VERB? RUB> <TELL "Your fingers find the place an elbow used to be. No printed answer could tell you that." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-CUSTODY-F ()
 <COND (<VERB? EXAMINE READ> <TELL "The plate says HOLD THE ORIGINAL. In smaller type: leave the duplicate in circulation. The record was built to keep the two apart." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-REGISTER-F ()
 <COND (<VERB? EXAMINE> <TELL "The original was a command to stay; the repeat was stored as an answer. Nothing here proves anybody spoke back." CR>)
       (<VERB? READ> <TELL "The same mark appears for every household. A copy can prove the repetition without destroying the original." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-REDACTOR-F ()
 <COND (<AND <VERB? PUT PUT-ON BW-FIT> <EQUAL? ,PRSI ,BWD-REDACTOR-PROP>>
        <COND (<NOT <EQUAL? ,PRSO ,BWD-SAMPLE>> <TELL "That will not fit. The bed holds a strip tight to record a sample. Compare the recording through the ear trumpet before choosing what to print." CR>)
              (<NOT <IN? ,BWD-SAMPLE ,WINNER>> <TELL "Hold it in your hand before fitting it." CR>)
              (,BWD-SAMPLE-PRINTED <TELL "No need to print it twice. Carry the sample to " THE ,BWD-SERVICE-PROP ,PERIOD>)
              (<NOT ,BWD-REPEAT-HEARD> <TELL "The bed cannot tell one impression from another. Listen through the copper ear trumpet before selecting the repeat." CR>)
              (T <SETG BWD-SAMPLE-PRINTED T>
                 <PUTP ,BWD-SAMPLE ,P?DESC "printed strip">
                 <TELL "You press the repeat into the strip and lift it out again. The marks are identical. The original remains in custody." CR>)>)
       (<AND <EQUAL? ,PRSO ,BWD-REDACTOR-PROP> <VERB? EXAMINE LOOK-INSIDE>> <TELL "The bed holds a strip tight to record a sample. Compare the recording through the ear trumpet before choosing what to print." CR>)
       (<AND <EQUAL? ,PRSO ,BWD-REDACTOR-PROP> <VERB? OPEN USE>> <TELL "The bed holds a strip tight to record a sample. Compare the recording through the ear trumpet before choosing what to print." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-COUNTERFOIL-F ()
 <COND (<VERB? EXAMINE> <TELL "One notch per loop makes the repeat length visible. You could count the intervals without understanding a single word." CR>)
       (<VERB? LISTEN> <TELL "After three clicks the spool pauses, then makes exactly the same three. Nobody waits for a turn to speak." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-SERVICE-F ()
 <COND (<AND <VERB? PUT PUT-ON BW-FIT> <EQUAL? ,PRSI ,BWD-SERVICE-PROP>>
        <COND (<EQUAL? ,PRSO ,BWD-SAMPLE> <BWD-SEND-SAMPLE>)
              (T <TELL "Only a printed strip will pass through the speaker’s slot." CR>)>)
       (<VERB? EXAMINE> <TELL "A printed strip can travel down the slot to the crew. They can hear the repeated answer beside their own live call." CR>)
       (<VERB? USE PUSH MOVE> <BWD-SEND-SAMPLE>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-SEND-SAMPLE ()
 <COND (,BWD-WITNESS-SENT <TELL "The service speaker is quiet. The crew has kept your copy." CR>)
       (<NOT ,BWD-SAMPLE-PRINTED> <TELL "The speaker has nothing to relay. Print a sample of the repeated answer first." CR>)
       (<NOT <IN? ,BWD-SAMPLE ,WINNER>> <TELL "Bring the printed strip to the speaker; a memory of it will not fit in the slot." CR>)
       (T <SETG BWD-WITNESS-SENT T>
          <MOVE ,BWD-SAMPLE ,BWD-SERVICE-PROP>
          <TELL "A repeated chant goes down the speaker. A woman on the deck below interrupts it with one plain sentence: 'I am here, and I haven't answered yet.'" CR>)>>

<ROUTINE BWD-REED-F ()
 <COND (<VERB? EXAMINE> <TELL "A spot of enamel marks the root. The narrow end will touch both walls of the rotor slot." CR>)
       (<AND <VERB? TAKE> ,BWD-RIDGE-SENT <IN? ,BWD-REED ,BWD-ROTOR-PROP>>
        <TELL "Leave the reed in place while people are using the signal." CR>)>>

<ROUTINE BWD-TAG-F ()
 <COND (<VERB? EXAMINE READ> <TELL "This tag shows a red bird with one crooked wing. The bedding tally names the household that drew it." CR>)
       (<AND <VERB? TAKE> ,BWD-MATCHED <IN? ,BWD-TAG ,BWD-SLEEP-PROP>>
        <TELL "The basket is spoken for. Leave its tag where the crew can see it." CR>)>>

<ROUTINE BWD-SAMPLE-DESC ()
 <COND (,BWD-SAMPLE-PRINTED <TELL "A printed strip is lying here." CR>)
       (T <TELL "A blank strip is lying here." CR>)>>

<ROUTINE BWD-SAMPLE-F ()
 <COND (<VERB? EXAMINE READ>
        <COND (,BWD-SAMPLE-PRINTED
               <TELL "The strip preserves three identical impressions. There is no space for a different reply." CR>)
              (T <TELL "The blank strip is not ink paper. Pressure instead of ink will lift a mark on it." CR>)>)
       (<AND <VERB? TAKE> ,BWD-WITNESS-SENT <IN? ,BWD-SAMPLE ,BWD-SERVICE-PROP>>
        <TELL "The crew still needs the copy. Leave it in the speaker." CR>)>>

<ROUTINE BWD-SLUICE-ROOM (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL <GETP ,HERE ,P?LDESC> CR>
        <COND (,BWD-DRAIN-LOW
               <TELL "The float makes a light knock below the blue mark." CR>)
              (T <TELL "The float keeps knocking against its stop." CR>)>)>>

<ROUTINE BWD-CROSSING-ROOM (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL <GETP ,HERE ,P?LDESC> CR>
        <COND (,BWD-DRAIN-LOW
               <TELL "Water has fallen below the treads. You can cross without getting your feet wet." CR>)
              (T <TELL "Water covers the crossing treads. The piston pump can lower it." CR>)>)>>

<ROUTINE BWD-LOOKOUT-ROOM (RARG)
 <COND (<AND <EQUAL? .RARG ,M-LOOK> ,BWD-RIDGE-SENT>
        <TELL "The camp is answering from under cover." CR>)> <RFALSE>>
<ROUTINE BWD-SLEEP-ROOM (RARG)
 <COND (<AND <EQUAL? .RARG ,M-LOOK> ,BWD-MATCHED>
        <TELL "The red bird faces outward on the basket." CR>)> <RFALSE>>
<ROUTINE BWD-QUILT-ROOM (RARG)
 <COND (<AND <EQUAL? .RARG ,M-LOOK> ,BWD-BEDDING-SENT>
        <TELL "The padded table is empty now. The workers have taken the bedding." CR>)> <RFALSE>>
<ROUTINE BWD-RIVER-ROOM (RARG)
 <COND (<AND <EQUAL? .RARG ,M-LOOK> ,BWD-BEDDING-SENT>
        <TELL "There is no more movement on the crossing; the carriers are sheltered." CR>)> <RFALSE>>
<ROUTINE BWD-REGISTER-ROOM (RARG)
 <COND (<AND <EQUAL? .RARG ,M-LOOK> ,BWD-WITNESS-SENT>
        <TELL "Fresh marks after the old impressions are no longer all the same length." CR>)> <RFALSE>>
<ROUTINE BWD-SERVICE-ROOM (RARG)
 <COND (<AND <EQUAL? .RARG ,M-LOOK> ,BWD-WITNESS-SENT>
        <TELL "A live voice checks for a reply and waits long enough to get one." CR>)> <RFALSE>>

<ROUTINE BWD-AFTERMATH ()
 <COND (,BWD-RIDGE-SENT <TELL "The people from the ridge shelters use two knocks to find each other at the door." CR>)>
 <COND (,BWD-BEDDING-SENT <TELL "Ren and her grandfather step across carrying one bundle by its two corners." CR>)>
 <COND (,BWD-WITNESS-SENT <TELL "The Worldship no longer answers for the people. It has left enough silence after each call for someone to say no." CR>)>
 <COND (<IN? ,BW-TIN-HORSE ,BW-TAVI-BENCH>
        <TELL "Before he crosses, Tavi sets the horse on the threshold and lets Lina push it through first." CR>)>>

<ROUTINE BWD-CHOICES ()
 <COND (<AND <EQUAL? ,HERE ,RIDGE> ,BW-SHIELD> <CHOICE "bwd.ridge.east" "Visit the shelter passages" "east" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,VILLAGE> <CHOICE "bwd.village.west" "Visit Chalk Court and the bedding crew" "west" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BW-WORLDSHIP> <CHOICE "bwd.gallery.up" "Climb to the records deck" "up" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-HINGE>
        <CHOICE "bwd.hinge.inspect" "Examine the iron hinge" "examine iron hinge" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.hinge.test" "Ease the hinge forward" "push iron hinge" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.hinge.east" "Go east to Nail Hall" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.hinge.down" "Go down to Drain Pit" "down" ,CHOICE-RETURN 66>
        <CHOICE "bwd.hinge.west" "Go west to the ridge" "west" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-NAILS>
        <CHOICE "bwd.nails.inspect" "Examine the flood nails" "examine flood nails" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.nails.test" "Feel the flood marks" "touch flood nails" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.nails.west" "Go west to Hinge Mouth" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.nails.north" "Go north to Sluice Shelf" "north" ,CHOICE-RETURN 66>
        <CHOICE "bwd.nails.east" "Go east to Wire Bench" "east" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-SLUICE>
        <CHOICE "bwd.sluice.inspect" "Examine the sluice gauge" "examine sluice gauge" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.sluice.test" "Check the water level by touch" "touch sluice gauge" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.sluice.south" "Go south to Nail Hall" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.sluice.east" "Go east to Measuring Alcove" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.sluice.west" "Go west to Intake Counter" "west" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-COUNTER>
        <CHOICE "bwd.counter.inspect" "Examine the intake counter" "examine intake counter" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.counter.test" "Feel the dry edge of the counter" "touch intake counter" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.counter.east" "Go east to Sluice Shelf" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.counter.south" "Go south to Drain Pit" "south" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-DRAIN>
        <CHOICE "bwd.drain.inspect" "Examine the piston pump" "examine piston pump" ,CHOICE-INVESTIGATE 84>
        <COND (<NOT ,BWD-DRAIN-LOW> <CHOICE "bwd.drain.test" "Work the drain pump" "push piston pump" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.drain.up" "Go up to Hinge Mouth" "up" ,CHOICE-RETURN 66>
        <CHOICE "bwd.drain.north" "Go north to Intake Counter" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-BENCH>
        <CHOICE "bwd.bench.inspect" "Examine the wire bench" "examine wire bench" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.bench.test" "Feel where the wire ran" "touch wire bench" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.bench.west" "Go west to Nail Hall" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.bench.north" "Go north to Measuring Alcove" "north" ,CHOICE-RETURN 66>
        <CHOICE "bwd.bench.east" "Go east to Reed Cupboard" "east" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-MEASURE>
        <CHOICE "bwd.measure.inspect" "Examine the depth peg" "examine depth peg" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.measure.test" "Feel the wear on the depth peg" "touch depth peg" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.measure.west" "Go west to Sluice Shelf" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.measure.south" "Go south to Wire Bench" "south" ,CHOICE-RETURN 66>
        <COND (,BWD-DRAIN-LOW <CHOICE "bwd.measure.north" "Go north to Rag Grating" "north" ,CHOICE-RETURN 66>)>)
       (<EQUAL? ,HERE ,BWD-CABINET>
        <CHOICE "bwd.cabinet.inspect" "Examine the reed cupboard" "examine reed cupboard" ,CHOICE-INVESTIGATE 84>
        <COND (<NOT <FSET? ,BWD-CABINET-PROP ,OPENBIT>> <CHOICE "bwd.cabinet.test" "Open the spring catch" "open reed cupboard" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.cabinet.west" "Go west to Wire Bench" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.cabinet.north" "Go north to Pressure Telltale" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-TELLTALE>
        <CHOICE "bwd.telltale.inspect" "Examine the pressure strip" "examine pressure strip" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.telltale.test" "Listen for the old warning" "listen to pressure strip" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.telltale.south" "Go south to Reed Cupboard" "south" ,CHOICE-RETURN 66>
        <COND (,BWD-DRAIN-LOW <CHOICE "bwd.telltale.west" "Go west to Rag Grating" "west" ,CHOICE-RETURN 66>)>
        <CHOICE "bwd.telltale.north" "Go north to Wind Rotor" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-RAG>
        <CHOICE "bwd.rag.inspect" "Examine the rag grating" "examine rag grating" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.rag.test" "Try to clear the grating" "pull rag grating" ,CHOICE-INTERACT 95>
        <COND (,BWD-DRAIN-LOW <CHOICE "bwd.rag.south" "Go south to Measuring Alcove" "south" ,CHOICE-RETURN 66>)>
        <COND (,BWD-DRAIN-LOW <CHOICE "bwd.rag.east" "Go east to Pressure Telltale" "east" ,CHOICE-RETURN 66>)>
        <CHOICE "bwd.rag.north" "Go north to Still-Air Recess" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-ROTOR>
        <CHOICE "bwd.rotor.inspect" "Examine the wind rotor" "examine wind rotor" ,CHOICE-INVESTIGATE 84>
        <COND (<IN? ,BWD-REED ,WINNER> <CHOICE "bwd.rotor.test" "Fit the reed in the wind rotor" "fit ceramic reed in wind rotor" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.rotor.south" "Go south to Pressure Telltale" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.rotor.west" "Go west to Still-Air Recess" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.rotor.north" "Go north to Line Lookout" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-WIND>
        <CHOICE "bwd.wind.inspect" "Examine the paper wind sock" "examine paper wind sock" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.wind.test" "Listen from beside the wind sock" "listen to paper wind sock" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.wind.south" "Go south to Rag Grating" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.wind.east" "Go east to Wind Rotor" "east" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-LOOKOUT>
        <CHOICE "bwd.lookout.inspect" "Examine the shelter crank" "examine shelter crank" ,CHOICE-INVESTIGATE 84>
        <COND (<AND <NOT ,BWD-RIDGE-SENT> ,BWD-DRAIN-LOW <IN? ,BWD-REED ,BWD-ROTOR-PROP>> <CHOICE "bwd.lookout.test" "Send the warning down the ridge" "turn shelter crank" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.lookout.south" "Go south to Wind Rotor" "south" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-CHALK>
        <CHOICE "bwd.chalk.inspect" "Examine the chalk slate" "examine chalk slate" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.chalk.test" "Read the chalk slate" "read chalk slate" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.chalk.west" "Go west to Warming Bench" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.chalk.north" "Go north to Bedding Ward" "north" ,CHOICE-RETURN 66>
        <CHOICE "bwd.chalk.east" "Go east to the village" "east" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-WARM>
        <CHOICE "bwd.warm.inspect" "Examine the stone warmer" "examine stone warmer" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.warm.test" "Warm your hands" "touch stone warmer" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.warm.east" "Go east to Chalk Court" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.warm.north" "Go north to Bread Steps" "north" ,CHOICE-RETURN 66>
        <CHOICE "bwd.warm.west" "Go west to The Rookery" "west" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-TALLY>
        <CHOICE "bwd.tally.inspect" "Examine the bedding tally" "examine bedding tally" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.tally.test" "Read the household bedding tally" "read bedding tally" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.tally.south" "Go south to Chalk Court" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.tally.east" "Go east to Blanket Store" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.tally.west" "Go west to Bread Steps" "west" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-SLEEP>
        <CHOICE "bwd.sleep.inspect" "Examine the bedding basket" "examine bedding basket" ,CHOICE-INVESTIGATE 84>
        <COND (<AND <NOT ,BWD-MATCHED> <IN? ,BWD-TAG ,WINNER>> <CHOICE "bwd.sleep.test" "Match the tag to the bedding basket" "fit red bird tag in bedding basket" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.sleep.west" "Go west to Bedding Ward" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.sleep.north" "Go north to Child’s Sill" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-SILL>
        <CHOICE "bwd.sill.inspect" "Examine the measuring ribbon" "examine measuring ribbon" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.sill.test" "Feel the knot on the measuring ribbon" "touch measuring ribbon" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.sill.south" "Go south to Blanket Store" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.sill.sw" "Go down the steps to Play Court" "down" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-BREAD>
        <CHOICE "bwd.bread.inspect" "Examine the bread clamp" "examine bread clamp" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.bread.test" "Try the one-handed bread clamp" "push bread clamp" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.bread.south" "Go south to Warming Bench" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.bread.east" "Go east to Bedding Ward" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.bread.north" "Go north to Queue Shelter" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-ROOK>
        <CHOICE "bwd.rook.inspect" "Examine the nest cord" "examine nest cord" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.rook.test" "Test how the nest cord is held" "pull nest cord" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.rook.east" "Go east to Warming Bench" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.rook.north" "Go north to Rain Apron" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-APRON>
        <CHOICE "bwd.apron.inspect" "Examine the apron chain" "examine apron chain" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.apron.test" "Listen beyond the rain" "listen to apron chain" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.apron.south" "Go south to The Rookery" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.apron.east" "Go east to Queue Shelter" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.apron.north" "Go north to River Window" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-QUEUE>
        <CHOICE "bwd.queue.inspect" "Examine the queue rail" "examine queue rail" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.queue.test" "Feel the child-sized grip" "touch queue rail" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.queue.south" "Go south to Bread Steps" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.queue.west" "Go west to Rain Apron" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.queue.east" "Go east to Mending Chapel" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.queue.north" "Go north to Play Court" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-CHAPEL>
        <CHOICE "bwd.chapel.inspect" "Examine the mending needle" "examine mending needle" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.chapel.test" "Touch the handle of the mending needle" "touch mending needle" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.chapel.west" "Go west to Queue Shelter" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.chapel.north" "Go north to Quilt Table" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-QUILT>
        <CHOICE "bwd.quilt.inspect" "Examine the quilt frame" "examine quilt frame" ,CHOICE-INVESTIGATE 84>
        <COND (<AND ,BWD-MATCHED <NOT ,BWD-WRAPPED>> <CHOICE "bwd.quilt.test" "Fold the blankets together" "pull quilt frame" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.quilt.south" "Go south to Mending Chapel" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.quilt.west" "Go west to Play Court" "west" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-PLAY>
        <CHOICE "bwd.play.inspect" "Examine the hopscotch line" "examine hopscotch line" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.play.test" "Touch the chalk at the added square" "touch hopscotch line" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.play.ne" "Climb the steps to the child’s sill" "up" ,CHOICE-RETURN 66>
        <CHOICE "bwd.play.south" "Go south to Queue Shelter" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.play.east" "Go east to Quilt Table" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.play.west" "Go west to River Window" "west" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-RIVER>
        <CHOICE "bwd.river.inspect" "Examine the crew hook" "examine crew hook" ,CHOICE-INVESTIGATE 84>
        <COND (<AND ,BWD-WRAPPED <NOT ,BWD-BEDDING-SENT>> <CHOICE "bwd.river.test" "Call the carriers to shelter" "pull crew hook" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.river.south" "Go south to Rain Apron" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.river.east" "Go east to Play Court" "east" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-WAKE>
        <CHOICE "bwd.wake.inspect" "Examine the wake handrail" "examine wake handrail" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.wake.test" "Steady yourself against the handrail" "touch wake handrail" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.wake.north" "Go north to Lens Stair" "north" ,CHOICE-RETURN 66>
        <CHOICE "bwd.wake.east" "Go east to Supply Cradle" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.wake.down" "Go down to the sound gallery" "down" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-LENS>
        <CHOICE "bwd.lens.inspect" "Examine the glass eye" "examine glass eye" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.lens.test" "Listen to the little clock" "listen to glass eye" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.lens.south" "Go south to Wake Walk" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.lens.north" "Go north to Inkless Hall" "north" ,CHOICE-RETURN 66>
        <CHOICE "bwd.lens.east" "Go east to Print Queue" "east" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-CHEST>
        <CHOICE "bwd.chest.inspect" "Examine the paper sleeve" "examine paper sleeve" ,CHOICE-INVESTIGATE 84>
        <COND (<NOT <FSET? ,BWD-CHEST-PROP ,OPENBIT>> <CHOICE "bwd.chest.test" "Open the sleeve at its seam" "open paper sleeve" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.chest.west" "Go west to Wake Walk" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.chest.north" "Go north to Print Queue" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-HALL>
        <CHOICE "bwd.hall.inspect" "Examine the pressure ruler" "examine pressure ruler" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.hall.test" "Feel the impressions on the ruler" "touch pressure ruler" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.hall.south" "Go south to Lens Stair" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.hall.east" "Go east to Listening Booth" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.hall.north" "Go north to Custody Drawer" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-PRINT>
        <CHOICE "bwd.print.inspect" "Examine the printing rack" "examine printing rack" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.print.test" "See what an empty clip does" "push printing rack" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.print.west" "Go west to Lens Stair" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.print.south" "Go south to Supply Cradle" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.print.north" "Go north to Listening Booth" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-WHISPER>
        <CHOICE "bwd.whisper.inspect" "Examine the copper ear trumpet" "examine copper ear trumpet" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.whisper.test" "Listen through the bent horn" "listen to copper ear trumpet" ,CHOICE-PROGRESS 95>
        <CHOICE "bwd.whisper.west" "Go west to Inkless Hall" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.whisper.south" "Go south to Print Queue" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.whisper.north" "Go north to Voice Register" "north" ,CHOICE-RETURN 66>
        <CHOICE "bwd.whisper.east" "Go east to Cloak Pocket" "east" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-CLOAK>
        <CHOICE "bwd.cloak.inspect" "Examine the conductor sleeve" "examine conductor sleeve" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.cloak.test" "Feel the repaired cuff" "touch conductor sleeve" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.cloak.west" "Go west to Listening Booth" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.cloak.north" "Go north to Printing Bed" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-CUSTODY>
        <CHOICE "bwd.custody.inspect" "Examine the custody plate" "examine custody plate" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.custody.test" "Read the original’s custody rules" "read custody plate" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.custody.south" "Go south to Inkless Hall" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.custody.east" "Go east to Voice Register" "east" ,CHOICE-RETURN 66>
        <CHOICE "bwd.custody.north" "Go north to Counterfoil Cage" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-REGISTER>
        <CHOICE "bwd.register.inspect" "Examine the voice register" "examine voice register" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.register.test" "Read the marks in the voice register" "read voice register" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.register.south" "Go south to Listening Booth" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.register.west" "Go west to Custody Drawer" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.register.east" "Go east to Printing Bed" "east" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-REDACTOR>
        <CHOICE "bwd.redactor.inspect" "Examine the printing bed" "examine printing bed" ,CHOICE-INVESTIGATE 84>
        <COND (<AND ,BWD-REPEAT-HEARD <NOT ,BWD-SAMPLE-PRINTED> <IN? ,BWD-SAMPLE ,WINNER>> <CHOICE "bwd.redactor.test" "Print a sample of the identical marks" "fit blank strip in printing bed" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.redactor.south" "Go south to Cloak Pocket" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.redactor.west" "Go west to Voice Register" "west" ,CHOICE-RETURN 66>
        <CHOICE "bwd.redactor.north" "Go north to Service Hatch" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-COUNTERFOIL>
        <CHOICE "bwd.counterfoil.inspect" "Examine the counterfoil spool" "examine counterfoil spool" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.counterfoil.test" "Listen for the repeated interval" "listen to counterfoil spool" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.counterfoil.south" "Go south to Custody Drawer" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.counterfoil.east" "Go east to Service Hatch" "east" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-SERVICE>
        <CHOICE "bwd.service.inspect" "Examine the service speaker" "examine service speaker" ,CHOICE-INVESTIGATE 84>
        <COND (<AND ,BWD-SAMPLE-PRINTED <NOT ,BWD-WITNESS-SENT> <IN? ,BWD-SAMPLE ,WINNER>> <CHOICE "bwd.service.test" "Send the proof to the crew below" "use service speaker" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.service.south" "Go south to Printing Bed" "south" ,CHOICE-RETURN 66>
        <CHOICE "bwd.service.west" "Go west to Counterfoil Cage" "west" ,CHOICE-RETURN 66>)
       (T <RFALSE>)>
<COND (<OR <IN? ,BWD-REED ,HERE>
            <AND <EQUAL? ,HERE ,BWD-CABINET> <FSET? ,BWD-CABINET-PROP ,OPENBIT> <IN? ,BWD-REED ,BWD-CABINET-PROP>>>
        <CHOICE "bwd.reed.take" "Pick up the ceramic reed" "take ceramic reed" ,CHOICE-PROGRESS 100>)>
 <COND (<OR <IN? ,BWD-TAG ,HERE> <AND <EQUAL? ,HERE ,BWD-ROOK> <IN? ,BWD-TAG ,BWD-ROOK-PROP>>>
        <CHOICE "bwd.tag.take" "Unclip the red bird tag" "take red bird tag" ,CHOICE-PROGRESS 100>)>
 <COND (<OR <IN? ,BWD-SAMPLE ,HERE>
            <AND <EQUAL? ,HERE ,BWD-CHEST> <FSET? ,BWD-CHEST-PROP ,OPENBIT> <IN? ,BWD-SAMPLE ,BWD-CHEST-PROP>>>
        <COND (,BWD-SAMPLE-PRINTED
               <CHOICE "bwd.sample.retake" "Pick up the printed strip" "take printed strip" ,CHOICE-PROGRESS 100>)
              (T <CHOICE "bwd.sample.take" "Pick up the blank strip" "take blank strip" ,CHOICE-PROGRESS 100>)>)>>

;"Descriptions and dialogue."

;"Book messages, description routines and companion choices."

<SYNTAX USE OBJECT = V-USE>
<SYNTAX STOP OBJECT = V-BW-STOP>
<ROUTINE V-BW-STOP () <MSG-THEME>>
<SYNTAX USE OBJECT ON OBJECT = V-BW-FIT>
<SYNTAX FIT OBJECT IN OBJECT = V-BW-FIT>
<SYNONYM FIT INSERT>
<ROUTINE V-BW-FIT () <TELL "Those pieces don't fit together. Try examining them for a mark or a matching shape." CR>>
<SYNTAX ALIGN OBJECT = V-BW-TURN>
<SYNTAX TURN OBJECT = V-MOVE>

<ROUTINE RPG-PRESET-TITLE (INDEX)
 <COND (<==? .INDEX 1> <TELL "Spider-Man">)
       (<==? .INDEX 2> <TELL "Storm">)
       (T <TELL "Iron Man">)>>

<ROUTINE RPG-PRESET-SUMMARY (INDEX)
 <COND (<==? .INDEX 1> <TELL "Catch a falling skiff with web lines. Quick hands and quicker replies.">)
       (<==? .INDEX 2> <TELL "Carry people to safety on a current of air. Calm enough to hear the wind change.">)
       (T <TELL "Put armored flight and precision thrusters to work. There's a tool for almost everything.">)>>

<ROUTINE MSG-SETUP ()
 <TELL "Pick your hero: Spider-Man, Storm or Iron Man. Type 'choose spider-man' or pick a name from the menu." CR>>

<ROUTINE MSG-CAMP ()
 <TELL "Ms. Marvel runs camp in half a schoolyard. A brass beacon crackles beside her. The bridge is north and the sheltered ridge is south." CR>
 <COND (,BW-SIGNAL-ROUTE <TELL "The steps up to the gatehouse are open." CR>)>
 <COND (,BWD-RIDGE-SENT <TELL "Two small knocks come from under the ridge shelter and Ms. Marvel answers from the yard." CR>)>>

<ROUTINE MSG-SPAN ()
 <TELL "A small boat hangs below the broken bridge. Its passengers sit very still. A hand winch grips the rope. The boat blocks the way north to market. Camp is south." CR>>

<ROUTINE MSG-SPAN-BLOCK ()
 <TELL "The boat blocks the bridge. Try ">
 <COND (<NOT ,BW-RESCUE-TRIED> <TELL "'rescue boat' or ">)>
 <TELL "'pull winch'." CR>>

<ROUTINE MSG-SPAN-CLEAR ()
 <TELL "The empty boat taps against the bridge. A red mitten hangs from the rail. The market is now open to the north. Camp is south." CR>>

<ROUTINE MSG-MARKET ()
 <TELL "The market tilts downhill. Tags flap above a mirror and supply chest. The repair shop is east, Doom's tower north, and the bridge south. A stair leads up to the receiving house." CR>
 <MSG-MARKET-SCALES>>

<ROUTINE MSG-MARKET-TAGS ()
 <TELL "One tag says LEFT SOCK. Another says ECHO, BARELY USED. The apples have all rolled into the same corner." CR>>

<ROUTINE MSG-WORKSHOP ()
 <TELL "Chalk outlines show where the tools hang. By the bench, a cable runs from the power socket up to the tower. The market is west and the dispatch yard north." CR>>

<ROUTINE MSG-TOWER ()
 <TELL "The Loom tugs a bright thread from a half-open door. Doctor Doom flickers beside it. The stairs south lead to market. A bridge north leads to Galactus's ship." CR>>

<ROUTINE MSG-HOME-DOOR ()
 <TELL "Through the crack, you see a kitchen table back on Earth. The Loom's thread holds the door fast." CR>>

<ROUTINE MSG-HELPER ()
 <COND (,EVACUATED
        <TELL "Ms. Marvel pours soup for the passengers. 'Doom ran a cable from the repair shop to the tower. Before you open the door, read the passenger board north of the shop and let the village know who's coming.'" CR>)
       (T <TELL "'The rope is holding for now,' says Ms. Marvel. 'Use your power to rescue the boat, or pull the winch. I'll get the soup ready.'" CR>
          <TELL "At the bridge, try 'rescue boat' or 'pull winch'." CR>)>>

<ROUTINE MSG-BEACON ()
 <TELL "Someone has penciled RESCUE ONLY on the brass. The speaker hisses. 'This is Doom. I offer one simple choice: agree now or agree later.' You turn the volume down to a much more useful crackle." CR>>

<ROUTINE MSG-SKIFF ()
 <COND (,EVACUATED
        <TELL "The passengers are safe. Someone tied a red mitten to the empty boat's rail." CR>)
       (T <TELL "The boat tips when anyone moves. 'Boats can't be afraid of heights,' says a girl. 'They don't have knees.' Try 'rescue boat' or 'pull winch'." CR>)>>

<ROUTINE MSG-RESCUE-SUCCESS ()
 <COND (<==? ,RPG-PRESET-INDEX 1>
        <TELL "Two web lines catch the bow. You stretch a third into a handrail, and the passengers cross one by one. 'Please keep your arms inside the ride until it has come to a complete stop.' The girl steps off and asks if she can go again." CR>)
       (<==? ,RPG-PRESET-INDEX 2>
        <TELL "You lift a pocket of air under the hull. The skiff rises on it, steady as a leaf cupped in a hand, until the passengers step onto the stone. Only then do you let the wind out, one soft breath at a time." CR>)
       (T <TELL "You match the skiff's swing and take its weight on both gauntlets. A little sideways thrust sets it down at the edge of the road. 'Arrival at Platform One,' you tell the passengers. One of them claps the way people do when a plane lands." CR>)>>

<ROUTINE MSG-RESCUE-FAIL ()
 <TELL "The boat tips. The rope hits your shoulder. You lose 5 Health, but everyone stays aboard. Try 'pull winch'." CR>>

<ROUTINE MSG-RESCUE-WINCH ()
 <TELL "You lean into the handle. It gives an indignant squeak, then winds the skiff up to the road. The girl puts both boots on the stone. 'It didn't even scream.' Behind her the winch squeaks louder, as if it objects to the record." CR>>

<ROUTINE MSG-RESCUE-ALREADY ()
 <TELL "Everyone is already walking toward the soup pot. Let the boat rock." CR>>

<ROUTINE MSG-WINCH ()
 <COND (,EVACUATED
        <TELL "The winch holds the empty boat in place." CR>)
       (T <TELL "The winch reels in the boat's rope. Try 'pull winch' or 'pull handle'." CR>)>>

<ROUTINE MSG-MIRROR ()
 <TELL "A sun and a tower are painted on the frame. Turn the mirror to line them up and send daylight into the tower." CR>>

<ROUTINE MSG-MIRROR-CLUE ()
 <TELL "The swivel turns, but you have no idea where to aim it. Two painted marks are almost hidden under its lip. Examine the mirror first." CR>>

<ROUTINE MSG-MIRROR-SET ()
 <TELL "Sun meets tower with a little click. A bar of yellow light springs across the square and holds steady on the teeth at the top of the tower. Way up above, something gives a bright and very definite chime." CR>>

<ROUTINE MSG-CACHE ()
 <TELL "One corner of the chest is stenciled EMERGENCY POWER. ">
 <COND (<NOT <FSET? ,CACHE ,OPENBIT>>
        <TELL "Open its lid for a better look." CR>)
       (<IN? ,CELL ,CACHE>
        <TELL "A power cell about the size of a lunchbox fits snugly in its padding." CR>)
       (T <TELL "The padding inside still has a lunchbox-sized dent." CR>)>>

<ROUTINE MSG-CELL ()
 <TELL "The power cell warms the palms. Three brass ribs fit only one way. A strip of tape says REPAIR SHOP, and underneath, in smaller and more emphatic letters: NOT FOR THE KETTLE." CR>>

<ROUTINE MSG-SOCKET ()
 <TELL "Three grooves run into the emergency socket under a crossed-out picture of a kettle. It needs a charged power cell; the matching connector will slot straight in." CR>>

<ROUTINE MSG-SOCKET-SET ()
 <TELL "All three ribs slide home. The cable jumps overhead and the bench's little service light glows green. Someone long ago painted a cheerful OK beside it. For once, it is right." CR>>

<ROUTINE MSG-SOCKET-ALREADY ()
 <TELL "The service light is still green. Unplugging the backup would only make you walk this alley twice." CR>>

<ROUTINE MSG-DOOM ()
 <TELL "'When every doorway leads to the same place, nobody gets lost,' says Doom. Behind him the last door offers you a glimpse of a kitchen table, somewhere with ordinary weather. Doom doesn't turn around. 'I fail to see why you object.'" CR>>

<ROUTINE MSG-DOOM-STRIKE ()
 <TELL "Your blow cuts across Doom's cape and hits nothing. Green light knits back together, button by button. 'If I intended to be punched, I would have attended in person.' The real work is still happening at the Loom." CR>>

<ROUTINE MSG-LOOM ()
 <TELL "Two drawings show how to free the door:" CR "• Turn the market mirror to send sunlight into the tower." CR "• Put a battery in the repair shop socket." CR>
 <COND (<NOT ,BW-EVAC-ROUTE> <MSG-BW-EVACUATION-BLOCK>)>>

<ROUTINE MSG-LOOM-BLOCK ()
 <TELL "The thread is too tight. Try the mirror at the market or the power socket in the repair shop. The stairs south are clear." CR>>

<ROUTINE MSG-WIN-MIRROR ()
 <TELL "You feed the bar of daylight into the Loom's eye. Its needles start walking backward. The last stitch slips loose, then the next, and the doorway swings wide without tearing a single edge. On the far side, a kettle begins to whistle. Doom reaches to mute it, but his green fingers go straight through." CR CR
       "The Loom goes quiet with its thread still on the spool. Whoever eventually repairs these seams will have something to work with." CR>>

<ROUTINE MSG-WIN-CELL ()
 <TELL "You give the backup line one firm pulse. The Loom cuts its own stitch, and the trapped doorway flies open. A shower of loose thread drifts down like gold party streamers. Doom's image tries to finish a sentence and gets as far as 'I alw—' before a tiny spark puts it out." CR CR
       "The old thread burns out as the doorway settles. This time nobody will be able to close it by simply flipping a switch." CR>>

<ROUTINE MSG-END-DIRECT ()
 <TELL "At the doorway Ms. Marvel hands you the red mitten. 'A thank-you gift. Apparently she wants you to keep it in case you have to rescue a cold hand.' Beyond her the skiff passengers are already finding their way home." CR CR
       "THE END: THE LAST DOOR STAYS OPEN" CR>>

<ROUTINE MSG-END-ASSISTED ()
 <TELL "At the doorway Ms. Marvel shows you the chalkboard. Under HEROES, a child's hand has written your name and, underneath it, WINCH. 'I gave it a cup of soup,' says Ms. Marvel. 'It made no promises.'" CR CR
       "THE END: THE LAST DOOR STAYS OPEN" CR>>

<ROUTINE MSG-THEME ()
 <TELL "At a seam between worlds, a loose blue thread trembles as if someone on the other side has just drawn a breath." CR>>

<ROUTINE SUGGEST-ACTIONS ()
 <BW-EARLY-CHOICES>
 <BW-VILLAGE-CHOICES>
 <BW-LATE-CHOICES>
 <BWX-CHOICES>
 <BWD-CHOICES>
 <COND (<AND <NOT ,BW-CHARGED> <IN? ,CELL ,HERE>>
        <CHOICE "bw.cell.retake" "Pick the power cell back up" "take cell" ,CHOICE-PROGRESS 98>)>
 <COND (<==? ,HERE ,SETUP-DESK>
        <CHOICE "bw.profile.spider" "Start as Spider-Man" "choose spider-man" ,CHOICE-PROGRESS 100>
        <CHOICE "bw.profile.storm" "Start as Storm" "choose storm" ,CHOICE-PROGRESS 99>
        <CHOICE "bw.profile.iron" "Start as Iron Man" "choose iron man" ,CHOICE-PROGRESS 98>)
       (<==? ,HERE ,CAMP>
        <CHOICE "bw.camp.ridge" "Return to the sheltered ridge" "south" ,CHOICE-RETURN 60>
        <CHOICE "bw.camp.span" "Go to the bridge" "north" ,CHOICE-PROGRESS 100>
        <CHOICE "bw.camp.helper" "Check in with Ms. Marvel" "examine marvel" ,CHOICE-INVESTIGATE 90>
        <CHOICE "bw.camp.beacon" "Listen to the brass beacon" "examine beacon" ,CHOICE-INVESTIGATE 80>)
       (<==? ,HERE ,SPAN>
        <COND (,EVACUATED
               <CHOICE "bw.span.market" "Cross to the tilted market" "north" ,CHOICE-PROGRESS 100>)
              (T <COND (<NOT ,BW-RESCUE-TRIED>
                          <CHOICE "bw.span.power" "Rescue the boat with your power" "rescue boat" ,CHOICE-PROGRESS 100>)>
                 <CHOICE "bw.span.skiff" "Check the passengers and the rescue line" "examine skiff" ,CHOICE-INVESTIGATE 95>
                 <CHOICE "bw.span.winch" "Haul the skiff in with the winch" "pull winch" ,CHOICE-PROGRESS 90>)>
        <CHOICE "bw.span.camp" "Head back to the rescue camp" "south" ,CHOICE-RETURN 60>)
       (<==? ,HERE ,MARKET>
        <COND (<NOT ,BW-ALIGNED>
               <COND (,BW-MIRROR-SEEN
                      <CHOICE "bw.market.align" "Align the mirror with the tower mark" "turn mirror" ,CHOICE-PROGRESS 100>)
                     (T <CHOICE "bw.market.mirror" "Study the marks on the swiveling mirror" "examine mirror" ,CHOICE-INVESTIGATE 97>)>)>
        <COND (<NOT ,BW-CHARGED>
               <COND (<NOT <FSET? ,CACHE ,OPENBIT>>
                      <CHOICE "bw.market.cache" "Open the emergency supply chest" "open cache" ,CHOICE-INVESTIGATE 96>)
                     (<IN? ,CELL ,CACHE>
                      <CHOICE "bw.market.cell" "Take the power cell" "take cell" ,CHOICE-PROGRESS 98>)>)>
        <CHOICE "bw.market.shop" "Duck into the repair shop" "east" ,CHOICE-INVESTIGATE 90>
        <CHOICE "bw.market.tower" "Climb the stairs to Doom's Loom" "north" ,CHOICE-PROGRESS 92>
        <CHOICE "bw.market.span" "Return to the span" "south" ,CHOICE-RETURN 60>)
       (<==? ,HERE ,WORKSHOP>
        <COND (<AND <NOT ,BW-CHARGED> <IN? ,CELL ,WINNER>>
               <CHOICE "bw.shop.charge" "Power the cable to the tower" "use socket" ,CHOICE-PROGRESS 100>)
              (T <CHOICE "bw.shop.socket" "Check where the emergency cable goes" "examine socket" ,CHOICE-INVESTIGATE 90>)>
        <CHOICE "bw.shop.market" "Go back to the market square" "west" ,CHOICE-RETURN 95>)
       (<==? ,HERE ,TOWER>
        <COND (<AND ,BW-EVAC-ROUTE ,BW-ALIGNED>
               <CHOICE "bw.tower.light" "Use the daylight to unwind the last stitch" "use loom" ,CHOICE-PROGRESS 100>)>
        <COND (<AND ,BW-EVAC-ROUTE ,BW-CHARGED>
               <CHOICE "bw.tower.charge" "Send emergency power through the Loom" "focus loom" ,CHOICE-PROGRESS 99>)>
        <CHOICE "bw.tower.loom" "Read the diagrams on the Loom" "examine loom" ,CHOICE-INVESTIGATE 95>
        <CHOICE "bw.tower.doom" "Hear Doom's argument for closing the exits" "examine doom" ,CHOICE-INVESTIGATE 80>
        <CHOICE "bw.tower.market" "Take the stairs back to the market" "south" ,CHOICE-RETURN 90>)>>

;"Landing and ridge."
<ROUTINE MSG-EARLY-OPENING ()
 <TELL "A machine in Central Park snatched you from Earth. Now you're on Battleworld, and you hear cries for help." CR>>
<ROUTINE MSG-LANDING ()
 <TELL "Grass gives way to red stone on this wide plain. Magneto stands by the wreck. The cries come from beyond the ridge to the north." CR>>
<ROUTINE MSG-MAGNETO ()
 <TELL "'The Beyonder put me on your side,' says Magneto. 'He promised a prize if we beat our enemies. I say we help those people instead.' He points north." CR>>
<ROUTINE MSG-WRECK ()
 <TELL "It's the ring that brought you here. From it you saw two things: pieces of other worlds forming Battleworld, and a blast hurling Doom and Galactus away when they challenged the Beyonder." CR>>
<ROUTINE MSG-COIL ()
 <TELL "It's wire wound in a tight spiral. A tiny shield is stamped on one end." CR>>
<ROUTINE MSG-RIDGE ()
 <TELL "A shield relay stands on the ridge. ">
 <COND (,BW-SHIELD <TELL "A shield covers the path north to camp. ">)
       (T <TELL "Kang's shots hit the rocks on the path north to camp. ">)>
 <TELL "The plain lies south. ">
 <COND (,BW-SHIELD <TELL "The shelter passages are east under the shield." CR>)
       (T <TELL "The exposed way east is unsafe until the relay is fixed." CR>)>>
<ROUTINE MSG-RELAY ()
 <COND (,BW-SHIELD <MSG-RELAY-DONE>)
       (T <TELL "The relay makes a shield when it has power. Its empty slot is just the size of a small coil and has a shield mark." CR>)>>
<ROUTINE MSG-RELAY-FIXED ()
 <TELL "Click! A shield catches Kang's next shot. Magneto lifts a slab out of the way, and people run north to camp." CR> <MSG-EARLY-OBJECTIVE>>
<ROUTINE MSG-RELAY-DONE () <TELL "The shield hums steadily over the path. The camp is open to the north." CR>>
<ROUTINE MSG-ATTACK ()
 <TELL "Kang's shots block the path to camp. Fix the shield relay">
 <COND (<NOT ,BW-SHIELD-POWER-TRIED> <TELL " or type 'focus relay' to use your power">)>
 <TELL "." CR>>
<ROUTINE BW-EARLY-CHOICES ()
 <COND (<EQUAL? ,HERE ,LANDING>
        <CHOICE "bw.landing.magneto" "Talk with Magneto" "examine magneto" ,CHOICE-INVESTIGATE 95>
        <CHOICE "bw.landing.wreck" "Inspect the wreck" "examine wreck" ,CHOICE-INVESTIGATE 85>
        <COND (<IN? ,COIL ,LANDING> <CHOICE "bw.landing.coil" "Pick up the copper coil" "take coil" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.landing.ridge" "Go to the ridge" "north" ,CHOICE-PROGRESS 90>)
       (<EQUAL? ,HERE ,RIDGE> <COND (<NOT ,BW-SHIELD>
                 <COND (<NOT ,BW-SHIELD-POWER-TRIED> <CHOICE "bw.ridge.power" "Protect the path with your power" "focus relay" ,CHOICE-PROGRESS 98>)>
                 <COND (<IN? ,COIL ,RIDGE> <CHOICE "bw.ridge.coil" "Pick up the coil" "take coil" ,CHOICE-PROGRESS 99>)>
                 <CHOICE "bw.ridge.relay" "Inspect the damaged relay" "examine relay" ,CHOICE-INVESTIGATE 95>
                 <COND (<IN? ,COIL ,WINNER> <CHOICE "bw.ridge.fix" "Fit the coil into the relay" "put coil in relay" ,CHOICE-PROGRESS 100>)>)
                (T <CHOICE "bw.ridge.camp" "Follow the sheltered path to camp" "north" ,CHOICE-PROGRESS 100>)>
          <CHOICE "bw.ridge.plain" "Return to the plain" "south" ,CHOICE-RETURN 60>)>>

<ROUTINE MSG-EARLY-OBJECTIVE () <TELL "Doom's face flashes above camp. 'My Loom will stitch shut your last door home!' The path north is safe now." CR>>
<ROUTINE MSG-SHIELD-POWER ()
 <COND (<EQUAL? ,RPG-PRESET-INDEX 1> <TELL "You spin a web canopy between the rocks, catching the incoming shots before they can reach the path." CR>)
       (<EQUAL? ,RPG-PRESET-INDEX 2> <TELL "You summon a circling wind that bends the shots harmlessly into the sky and shelters the path." CR>)
       (T <TELL "You redirect your armor's field into a broad barrier; Kang's shots flare against it and fade." CR>)>>
<ROUTINE MSG-SHIELD-FAIL () <TELL "Kang's shots break through. Try fitting the copper coil from the plain into the relay. There's time." CR>>

;"Village."
<ROUTINE MSG-MARKET-SCALES ()
 <COND (<NOT ,BW-WEIGHED> <TELL "One pan of the market scales hangs crooked. ">)
       (T <TELL "The market scales hang level. ">)>
 <TELL "The village lies west." CR>>
<ROUTINE MSG-FOUND-CLAPPER ()
 <TELL "You lift the crooked pan. A brass clapper rolls out from underneath, wobbling in smaller and smaller circles. Its worn loop is much too big for a grocer's weight." CR>>
<ROUTINE MSG-EMPTY-SCALES () <TELL "The pans hang level now. A single apple sends the needle bobbing." CR>>
<ROUTINE MSG-CLAPPER () <TELL "A loop at one end, a polished spot on either cheek. This little tongue has spent years swinging inside something." CR>>
<ROUTINE MSG-VILLAGE ()
 <TELL "Red dust sweeps through the village. Zsaji stands by a bell. The market is east, the commons north, and Chalk Court west." CR>
 <COND (<EQUAL? ,BW-SIGNAL-ROUTE 1> <TELL "A blue flag is up. People are gathering for Mill Walk." CR>)
       (<EQUAL? ,BW-SIGNAL-ROUTE 2> <TELL "An amber flag is up. People are gathering for the ferry." CR>)>>
<ROUTINE MSG-BELL ()
 <TELL "The bell hangs silent. Inside is an empty hook where its clapper should hang." CR>>
<ROUTINE MSG-BELL-FITTED () <TELL "The brass loop sits snug on the hook. The bell is ready for someone to pull its rope." CR>>
<ROUTINE MSG-ZSAJI ()
 <COND (,BW-BELL-RUNG <TELL "Zsaji shows you how to say welcome in her language. She makes room on the step. That part needs no translation." CR>)
       (T <TELL "Zsaji draws two shepherds in the dust. A faint whistle comes from the hill. She points to the bell: they're lost and need a sound to follow." CR>)>>
<ROUTINE MSG-HEALING () <TELL "Zsaji sees you rubbing the bruise from the skiff line. She offers her hand. Warmth slips under your sleeve and the ache eases. You regain 5 Health." CR>>
<ROUTINE MSG-ANSWERING-BELLS () <TELL "One pull sends a low note rolling out into the dust. Two high whistles answer. A pair of shepherds appear with their sleeves tied together so they can't lose each other. Zsaji ladles supper into both bowls." CR>>
<ROUTINE MSG-ALL-HOME () <TELL "The two shepherds tap their spoons against their empty bowls in time with the bell. Everyone is accounted for." CR>>
<ROUTINE MSG-VILLAGE-FAREWELL () <TELL "From the village, one low bell rings you safely through." CR>>
<ROUTINE BW-VILLAGE-CHOICES ()
 <COND (<==? ,HERE ,MARKET>
        <COND (<NOT ,BW-WEIGHED>
               <CHOICE "bw.market.scales" "See what's tipping the scales" "examine scales" ,CHOICE-INVESTIGATE 89>)>
        <CHOICE "bw.market.village" "Visit the healer's village" "west" ,CHOICE-INVESTIGATE 88>)
       (<==? ,HERE ,VILLAGE>
        <CHOICE "bw.village.healer" "Sit with Zsaji" "examine zsaji" ,CHOICE-INVESTIGATE 93>
        <COND (<IN? ,CLAPPER ,WINNER>
               <CHOICE "bw.village.fit" "Hook the clapper inside the bell" "put clapper in bell" ,CHOICE-PROGRESS 99>)
              (<AND <IN? ,CLAPPER ,BELL> <NOT ,BW-BELL-RUNG>>
               <CHOICE "bw.village.ring" "Ring the shepherds home" "pull bell" ,CHOICE-PROGRESS 100>)
              (T <CHOICE "bw.village.bell" "Inspect the meeting-house bell" "examine bell" ,CHOICE-INVESTIGATE 92>)>
        <CHOICE "bw.village.market" "Follow the lane to the market" "east" ,CHOICE-RETURN 90>)>
 <COND (<IN? ,CLAPPER ,HERE>
        <CHOICE "bw.clapper.take" "Pick up the brass clapper" "take clapper" ,CHOICE-INVESTIGATE 99>)>>

;"Taa II."
<SYNTAX ACCEPT OBJECT = V-BW-ACCEPT>
<SYNTAX REFUSE OBJECT = V-BW-REFUSE>
<SYNONYM TURN REVERSE>

<ROUTINE MSG-BW-OFFER-PRESENCE ()
 <COND (,BW-OFFER-REFUSED <TELL "Doom's rejected offer still glows." CR>)
       (T <TELL "Doom's offer glows on a sign." CR>)>>
<ROUTINE MSG-BW-OFFER ()
 <TELL "'I can send you all home,' says Doom. 'In return, you must always obey me.'" CR "Type 'accept offer' to take the deal and end the story, or 'refuse offer' to keep looking for your own way." CR>>
<ROUTINE MSG-BW-OFFER-FIRST ()
 <TELL "Read Doom's offer before you decide. Try READ INSCRIPTION." CR>>
<ROUTINE MSG-BW-ALREADY-REFUSED () <TELL "You have already refused to surrender your freedom. Doom has heard your answer." CR>>
<ROUTINE MSG-BW-REFUSED () <TELL "'Home isn't a gift if you own the people who live there,' you tell him. Doom's image stiffens. 'Then find your own way.' You intend to do just that." CR>>
<ROUTINE MSG-BW-ACCEPT-END ()
 <TELL "Doom sends everyone home. The passengers run to their families. Then his voice crackles in your ear. 'I have your first orders.'" CR CR "THE END: DOOM'S BARGAIN" CR>>
<ROUTINE MSG-BW-WORLDSHIP ()
 <TELL "Galactus's ship hums like a singing glass. ">
 <COND (,BW-KLAW-FREE <TELL "Klaw stands beside the open prism. ">)
       (T <TELL "Klaw is trapped in a clear prism. ">)>
 <TELL "The converter room is north, the dock landing east, and the tower south. A ladder rises to the records deck." CR>>
<ROUTINE MSG-BW-CONVERTER ()
 <TELL "Huge pipes hum in the converter room. Doom's plans lie beside a lever. The sound gallery is south and the return station east." CR>>
<ROUTINE MSG-BW-KLAW ()
 <COND (,BW-KLAW-FREE <TELL "'Galactus built the converter to drain the planet,' says Klaw. 'Doom meant to steal that power. You can send it back.'" CR>)
       (T <TELL "Klaw is made of sound. In the prism he can barely squeak. 'Doom locked me in. Please open the catch!'" CR>)>>
<ROUTINE MSG-BW-KLAW-STRIKE () <TELL "The prism rings like a struck glass. 'Please don't do that again,' says Klaw. There is a catch on the prism." CR>>
<ROUTINE MSG-BW-PRISM ()
 <TELL "The prism traps every sound Klaw makes. Push the catch marked RELEASE to open it." CR>>
<ROUTINE MSG-BW-PRISM-OPEN () <TELL "The catch is open and Klaw is free. The empty prism gives a tiny, satisfied ping." CR>>
<ROUTINE MSG-BW-FREE ()
 <TELL "The prism opens like a flower. Klaw steps out and plays a thank-you tune. 'Read Doom's plans in the next room. You can give the power back to Battleworld.'" CR>>
<ROUTINE MSG-BW-PLANS ()
 <TELL "Doom planned to steal the power that Galactus drained from Battleworld. The drawing shows a way to send it back: turn the lever to RETURN." CR>>
<ROUTINE MSG-BW-PLANS-HINT () <TELL "The plans are fixed under glass. You can read the diagram without taking them." CR>>
<ROUTINE MSG-BW-REVERSE ()
 <TELL "One marking points toward the planet, the other away. Read Doom's plans to find the right setting." CR>>
<ROUTINE MSG-BW-REVERSE-BLOCK ()
 <TELL "The lever could send the power either way. Read Doom's plans first." CR>>
<ROUTINE MSG-BW-REVERSE-END ()
 <TELL "You turn the control to RETURN. The pipes sing in reverse; the Loom releases its thread and the last door swings open. Across Battleworld, dark windows glow again as the stolen energy returns to homes and shelters." CR CR>
 <COND (,BW-OFFER-REFUSED <TELL "You kept your answer to Doom, and found a way to help without giving up your freedom. ">)>
 <COND (,BW-KLAW-FREE <TELL "Klaw sends a clear note down the docking bridge. Ms. Marvel answers with a cheer. " >)>
 <TELL "The passengers cross home, while the Worldship's lamps settle to a quiet glow. Doom's promise of wishes has lost its power over them: they have chosen their own way home." CR CR "THE END: THE LAST DOOR STAYS OPEN" CR>>
<ROUTINE BW-LATE-CHOICES ()
 <COND (<EQUAL? ,HERE ,TOWER>
        <COND (<NOT ,BW-OFFER-SEEN> <CHOICE "bw.offer.hear" "Read Doom's offer" "read offer" ,CHOICE-INVESTIGATE 98>)
              (<NOT ,BW-OFFER-REFUSED>
               <CHOICE "bw.offer.accept" "Take the deal and end the story" "accept offer" ,CHOICE-PROGRESS 70>
               <CHOICE "bw.offer.refuse" "Refuse Doom's deal" "refuse offer" ,CHOICE-PROGRESS 90>)>
        <CHOICE "bw.tower.ship" "Cross to Galactus's Worldship" "north" ,CHOICE-INVESTIGATE 85>)
       (<EQUAL? ,HERE ,BW-WORLDSHIP>
        <CHOICE "bw.ship.klaw" "Listen to Klaw" "examine klaw" ,CHOICE-INVESTIGATE 90>
        <COND (<NOT ,BW-KLAW-FREE> <CHOICE "bw.ship.prism" "Open the sound prism" "open prism" ,CHOICE-PROGRESS 98>)>
        <CHOICE "bw.ship.converter" "Visit the converter chamber" "north" ,CHOICE-PROGRESS 95>
        <CHOICE "bw.ship.tower" "Return to the tower" "south" ,CHOICE-RETURN 80>)
       (<EQUAL? ,HERE ,BW-CONVERTER>
        <COND (<NOT ,BW-PLAN-READ> <CHOICE "bw.converter.plans" "Read Doom's plans" "read plans" ,CHOICE-INVESTIGATE 99>)
              (,BW-RETURN-READY <CHOICE "bw.converter.reverse" "Return the stolen energy" "turn lever" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.converter.gallery" "Return to the sound gallery" "south" ,CHOICE-RETURN 80>)>>

;"Opening and rule overrides."

;"Session entry, status, and live sheet export."
<ROUTINE GO ()
 <SETG HERE ,SETUP-DESK> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <RPG-PREPARE>
 <COND (<0? ,RPG-PRESET-INDEX> <V-LOOK>)
       (T <RPG-BEGIN ,BW-START> <SETG CLOCK-WAIT <>>)>
 <MAIN-LOOP> <AGAIN>>

<ROUTINE BW-START ()
 <SETG HERE ,LANDING> <MOVE ,WINNER ,HERE>
 <MSG-EARLY-OPENING> <CRLF> <V-LOOK>>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T)) <V-RPG-STATUS>>
<ROUTINE V-USE () <MSG-THEME>>
<ROUTINE V-BW-TURN () <MSG-THEME>>
<ROUTINE V-BW-PULL () <MSG-THEME>>

<ROUTINE RPG-EXPORT-SHEET ("AUX" NAME)
 <COND (<NOT ,RPG-STARTED> <RFALSE>)>
 <COND (<NAMED?> <PRINT-NAME>) (T <RPG-PRESET-TITLE ,RPG-PRESET-INDEX>)>
 <SET NAME <TAKE-OUTPUT>>
 <RPG-PRESET-TITLE ,RPG-PRESET-INDEX>
 <SHEET-IDENTITY .NAME <TAKE-OUTPUT>>
 <EXPORT-SHEET-RANKS ,HERO>
 <RTRUE>>

;"The old parcel shelf: a high hatch and a lower return, with one real toy."

<SYNTAX ROLL OBJECT (HELD CARRIED ON-GROUND IN-ROOM) = V-BW-ROLL>
<ROUTINE V-BW-ROLL () <COND (<NOT <PRE-MOVE>> <V-MOVE>)>>


<ROUTINE BW-COUNTER-SHELF-F (R)
 <COND (<AND <EQUAL? .R ,M-BEG> <VERB? TAKE>
             <EQUAL? ,PRSO ,BW-TIN-HORSE> <IN? ,BW-TIN-HORSE ,BW-PARCEL-HATCH>
             <NOT <FSET? ,BW-PARCEL-HATCH ,OPENBIT>>>
        <TELL "The bars are too close. Balance the hatch with the dish or head down to the return tray." CR>)
       (<EQUAL? .R ,M-LOOK>
        <TELL "A barred parcel hatch is built into the height of the old counter. Its hinge is linked to a shallow dish on a sliding arm.">
        <COND (<FSET? ,BW-PARCEL-HATCH ,OPENBIT> <TELL " The hatch stands open.">)>
        <COND (<IN? ,BW-TIN-HORSE ,BW-PARCEL-HATCH>
               <TELL " A tin horse has rolled in far enough that one wheel still catches the light.">)>
        <TELL " The parcel arch is west. A passage lined with claim tags is east. A short stair goes down to the return tray." CR>)>>

<ROUTINE BW-SHORT-BENCH-F (R)
 <COND (<AND <EQUAL? .R ,M-BEG> <VERB? TAKE> <EQUAL? ,PRSO ,BW-TIN-HORSE>
             <IN? ,BW-TIN-HORSE ,BW-TAVI-BENCH>>
        <TELL "He's on his way to give it back. No need to take it away again." CR>)
       (<EQUAL? .R ,M-LOOK>
        <TELL "The short bench was meant for two people and a parcel. Tavi ">
        <COND (<IN? ,BW-TIN-HORSE ,BW-TAVI-BENCH>
               <TELL "has left the other half clear for his neighbor. He keeps one hand on the tin horse where it stands on the bench.">)
              (T <TELL "sits at one end with his coat folded on his lap. He won't put it on yet.">)>
        <TELL " The village commons is east, the old tags north, and the return tray west." CR>)>>

<ROUTINE BW-PARCEL-SCALE-F ()
 <COND (<VERB? EXAMINE LOOK-ON SEARCH>
        <COND (<IN? ,BW-PARCEL-WEIGHT ,BW-PARCEL-SCALE>
               <TELL "The little iron weight and the brass counter balance. Nobody thought to take the weight when they closed the station." CR>)
              (T <TELL "With the square weight gone, the pan is too light to touch its stop." CR>)>)
       (<VERB? TOUCH FIDDLE RUB> <TELL "The edges are cold except where a thumb used to steady the pan." CR>)>>

<ROUTINE BW-PARCEL-WEIGHT-F ()
 <COND (<VERB? EXAMINE> <TELL "There is a raised square on the bottom, the size of the seat on the hatch's balance dish." CR>)
       (<AND <EQUAL? ,PRSO ,BW-PARCEL-WEIGHT> <VERB? TAKE>
             <IN? ,BW-PARCEL-WEIGHT ,BW-HATCH-DISH> <FSET? ,BW-PARCEL-HATCH ,OPENBIT>>
        <TELL "Close the hatch first. It will drop hard if you lift the weight now." CR>)>>

<ROUTINE BW-PARCEL-HATCH-F ()
 <COND (<EQUAL? ,PRSI ,BW-PARCEL-HATCH>
        <COND (<VERB? PUT PUT-ON> <TELL "The shelf narrows behind the hatch. Better not send any more parcels in after the horse." CR>)>)
       (<VERB? EXAMINE LOOK-INSIDE SEARCH>
        <COND (<IN? ,BW-TIN-HORSE ,BW-PARCEL-HATCH>
               <TELL "The tin horse has rolled onto the sloping bed. Its near wheel is too far back to touch through the bars." CR>)
              (T <TELL "There is nothing left on the sloping bed." CR>)>
        <COND (<FSET? ,BW-PARCEL-HATCH ,OPENBIT> <TELL "The weight on the dish is holding the hatch open." CR>)
              (T <TELL "The hatch is heavy. The dish's arm lifts it when a weight pulls the far end down." CR>)>)
       (<VERB? OPEN PULL RAISE>
        <COND (<FSET? ,BW-PARCEL-HATCH ,OPENBIT> <TELL "It is already open." CR>)
              (<NOT <IN? ,BW-PARCEL-WEIGHT ,BW-HATCH-DISH>>
               <TELL "You lift a corner, but the full weight of the shutter comes back at you. Fit the iron parcel weight into the dish to counter it." CR>)
              (T <FSET ,BW-PARCEL-HATCH ,OPENBIT>
                 <TELL "The dish sinks and the hatch lifts clear. The opening is wide enough for both hands." CR>)>)
       (<VERB? CLOSE LOWER>
        <COND (<NOT <FSET? ,BW-PARCEL-HATCH ,OPENBIT>> <TELL "The hatch is closed already." CR>)
              (T <FCLEAR ,BW-PARCEL-HATCH ,OPENBIT> <TELL "You guide the hatch onto its ledge. The shallow dish comes free." CR>)>)>>

<ROUTINE BW-HATCH-DISH-F ()
 <COND (<EQUAL? ,PRSI ,BW-HATCH-DISH>
        <COND (<VERB? PUT PUT-ON BW-FIT>
               <COND (<EQUAL? ,PRSO ,BW-PARCEL-WEIGHT>
                      <MOVE ,PRSO ,BW-HATCH-DISH>
                      <TELL "The raised square fits the dish. It lowers a little, taking up the slack in the hatch arm." CR>)
                     (T <TELL "That won't sit flat in the square recess. You keep it in your hand." CR>)>)>)
       (<VERB? EXAMINE TOUCH FIDDLE RUB SEARCH>
        <TELL "The dish has a square recess, polished in exactly the shape of the old parcel weight." CR>)>>

<ROUTINE BW-TIN-HORSE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "One wheel was mended with a loop of wire. Two different hands painted the mane: one neat streak and three little dabs over the edge." CR>)
       (<VERB? WIND TURN BW-TURN MOVE BW-ROLL TOUCH FIDDLE RUB>
        <COND (<IN? ,BW-TIN-HORSE ,BW-PARCEL-HATCH>
               <COND (<FSET? ,BW-PARCEL-HATCH ,OPENBIT>
                      <TELL "One light touch turns its wheels. Better pick it up before it rolls again." CR>)
                     (T <TELL "You can see the small wire wheel, but your fingers can't pass the bars." CR>)>)
              (<IN? ,BW-TIN-HORSE ,BW-TAVI-BENCH> <TELL "Tavi moves his hand to the far side of the horse so it won't roll off the bench." CR>)
              (T <TELL "One wheel clicks on every turn. You know when its bad side comes round without having to watch." CR>)>)>>

<ROUTINE BW-PARCEL-TRAY-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE LOOK-ON>
        <COND (<IN? ,BW-TIN-HORSE ,BW-PARCEL-TRAY>
               <TELL "The tin horse rests on the felt, facing the wrong end of the tray." CR>)
              (T <TELL "A parcel landing here would travel just far enough to meet the roll of felt, not fall over the far edge." CR>)>)
       (<VERB? TOUCH FIDDLE RUB KNOCK> <TELL "You hear the brush of felt where you'd expect a wooden knock." CR>)>>

<ROUTINE BW-PARCEL-SLIDER-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "The slider runs the length of the shelf. Pulling it toward you tips the high parcel bed into the return tray." CR>)
       (<VERB? PULL MOVE>
        <COND (<IN? ,BW-TIN-HORSE ,BW-PARCEL-HATCH>
               <MOVE ,BW-TIN-HORSE ,BW-PARCEL-TRAY>
               <TELL "The board comes toward you with a dry scrape. Click, click, click: the little horse rolls down the empty parcel bed and stops on the felt." CR>)
              (T <TELL "The board dips and returns. There is nothing left on the parcel bed to tip out." CR>)>)
       (<VERB? PUSH>
        <TELL "It goes flush with the wall. The handle stays out so you can pull the board toward you." CR>)>>

<ROUTINE BW-LOAN-ARROW-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "The arrow is painted on the underside of each tread so a person coming down with a parcel can read it. Under the point: RETURNS." CR>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "The white edges feel like salt on a coat cuff." CR>)>>

<ROUTINE BW-CLAIM-CLIPS-F ()
 <COND (<VERB? EXAMINE READ SEARCH>
        <TELL "Below one place in the list, someone has added a little horse with four uneven legs. The name beside it is TAVI. An arrow points down the passage toward the bench." CR>)
       (<VERB? TOUCH FIDDLE RUB PULL>
        <TELL "An empty clip springs shut. People took the tags with them this time instead of leaving them for the next train." CR>)>>

<ROUTINE BW-TAVI-RETURN ()
 <MOVE ,BW-TIN-HORSE ,BW-TAVI-BENCH>
 <TELL "Tavi turns the horse round so it faces him on its own wheels. “Lina only lent it to me till dinner. She'll know why I'm late when she sees the wheel.” He puts on his coat at last." CR>>

<ROUTINE BW-TAVI-F ()
 <COND (<AND <EQUAL? ,PRSI ,BW-TAVI> <VERB? GIVE>>
        <COND (<EQUAL? ,PRSO ,BW-TIN-HORSE> <BW-TAVI-RETURN>)
              (T <TELL "Tavi checks your hand, then the floor behind you. “Not mine. I'm waiting for something I borrowed.”" CR>)>)
       (<VERB? OPEN CLOSE SEARCH>
        <TELL "Tavi moves his hands closer together. “What are you doing?”" CR>)
       (<VERB? EXAMINE TALK TELL ASK HELLO ANSWER LISTEN>
        <COND (<IN? ,BW-TIN-HORSE ,BW-TAVI-BENCH>
               <TELL "“Do you think she'll want to race it before dinner?” Tavi rolls the horse across one knee and stops it before it reaches the edge." CR>)
              (T <TELL "“Lina let me take her horse while she packed. It went down the old parcel shelf.” Tavi squeezes the corners of his coat. “I don't want her to think I stopped looking.”" CR>)>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)>>

<ROUTINE BW-TAVI-BENCH-F ()
 <COND (<AND <EQUAL? ,PRSI ,BW-TAVI-BENCH> <EQUAL? ,PRSO ,BW-TIN-HORSE>
             <VERB? PUT PUT-ON BW-FIT>> <BW-TAVI-RETURN>)
       (<VERB? EXAMINE>
        <TELL "Old felt in the seat keeps small round things from rolling. There's room at the other end." CR>)
       (<VERB? SIT ENTER BOARD CLIMB-ON>
        <COND (<IN? ,BW-TIN-HORSE ,BW-TAVI-BENCH>
               <TELL "Tavi slides over to leave one clear spot in the felt, a handspan from the horse." CR>)
              (T <TELL "The boy shifts his feet so that you can sit. For a moment you both watch the passage in case somebody comes looking." CR>)>)>>
