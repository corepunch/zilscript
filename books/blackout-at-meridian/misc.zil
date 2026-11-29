;"Startup, status and shared story helpers."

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

;"An attribute with a maximum, below NO-LIMIT, is a resource with a ceiling."
<ROUTINE CEILING? (TBL ATTR)
 <AND <G? <MAX-STAT .TBL .ATTR> 0> <L? <MAX-STAT .TBL .ATTR> ,NO-LIMIT>>>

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

;"Story parser vocabulary. Objects can handle each action before these defaults."
<ROUTINE OF-WORD () <TELL " of ">>

;"Health is the sum of the physical ranks and starts full; karma is the sum
  of the mental ranks and has no ceiling."
<ROUTINE DERIVE-CHARACTER (TBL)
 <SET-RESOURCE .TBL ,A-HEALTH
  <+ <+ <STAT .TBL ,A-FIGHTING> <STAT .TBL ,A-AGILITY>> <+ <STAT .TBL ,A-STRENGTH> <STAT .TBL ,A-ENDURANCE>>>>
 <SET-RESOURCE .TBL ,A-KARMA ,NO-LIMIT>
 <SET-STAT .TBL ,A-KARMA
  <+ <+ <STAT .TBL ,A-REASON> <STAT .TBL ,A-INTUITION>> <STAT .TBL ,A-PSYCHE>>>>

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

;"Export only ranks and resources this story tracks."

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

;"Damage from a failed or answered action: the cost, then the Health left,
  then the ending if nothing is left."
<ROUTINE HERO-HURT (AMOUNT)
 <LOSE ,HERO ,A-HEALTH .AMOUNT>
 <MSG-HERO-HURT <STAT ,HERO ,A-HEALTH> <MAX-STAT ,HERO ,A-HEALTH>>
 <HERO-LOSS-CHECK>>

<ROUTINE HERO-LOSS-CHECK ()
 <COND (<0? <STAT ,HERO ,A-HEALTH>>
        <CRLF>
        <COND (<EQUAL? ,HERE ,RELAY> <MSG-LOSS-RELAY>)
              (T <MSG-LOSS-BRIDGE>)>
        <MSG-LOSS-ENDING>
        <FINISH>)>>

;"JUMP with nothing to jump is fatal in the base wherever DOWN is a refusal
  string, as on the bridge; here it is only a thought."
;"Scene observations can supplement the rescue and combat actions."
<ROUTINE SCENE-REACTION () <RFALSE>>

<ROUTINE MD-STRAP-TAUT? () <IN? ,MD-RESCUE-STRAP ,RAILS>>

<ROUTINE MD-DRONE-WATCHING-WALL? ()
 <AND <EQUAL? ,HERE ,RELAY> ,MD-LAMP-AIMED <NOT ,DISABLED>>>

<ROUTINE HERO-CHECK-REASON ()
 <MSG-CHECK-REASON>
 <FASERIP-FEAT ,HERO ,A-REASON ,CONSOLE-INTENSITY>>

<ROUTINE HERO-RESCUE-CHECK ()
 <MSG-CHECK-AGILITY>
 <FASERIP-FEAT ,HERO ,A-AGILITY ,TRAM-INTENSITY>>

<ROUTINE MSG-VERSION () <TELL "Blackout at Meridian|An original superhero adventure, AdventureArena 2026|Release " N ,RELEASEID CR>>

;"What an English reader's world needs besides words: room lists run together
  and the way to each room is a compass word."
<ROUTINE SETUP-ROOM-LISTS () <SETG COMPACT-ROOM-LISTS T>>

<ROUTINE WALK-TO-BRIDGE ()
 <COND (<EQUAL? ,HERE ,DISPATCH> <DO-WALK ,P?NORTH>) (T <DO-WALK ,P?WEST>)>>

<ROUTINE WALK-TO-RELAY () <DO-WALK ,P?EAST>>

<ROUTINE MSG-OPENING ()
 <TELL "At nine o'clock the clocks in Meridian stopped. The only red light in the dispatch window swings over the river: a tram is hanging from one cable. Dispatch reads you two calls, one for the passengers and one for the guard drone at the relay. Start with the bridge. (Type HELP at any time for how to play.)" CR CR>
 <TELL D ,HERE CR>>

<ROUTINE MSG-USE ()
 <TELL "Say what you want to do with " THE ,PRSO "." CR>>

<ROUTINE MSG-HERO-HURT (HEALTH MAX)
 <TELL " (Health " N .HEALTH " of " N .MAX ".)" CR>>

<ROUTINE MSG-LOSS-RELAY ()
 <TELL "Your knees give way on the concrete floor. The rescue crew drags you out into the rain, and behind you the drone keeps its watch over the dark city.">>

<ROUTINE MSG-LOSS-BRIDGE ()
 <TELL "Your grip fails and you fall against the rails. The crew pulls the passengers down without you and carries you off the bridge in their net.">>

<ROUTINE MSG-LOSS-ENDING ()
 <TELL " Meridian will need another hero tonight." CR CR "THE END: CARRIED FROM THE STORM" CR CR>>

<ROUTINE MSG-LEAP-BRIDGE ()
 <TELL "You look down at the river and think better of it. The passengers need you up here." CR>>

<ROUTINE MSG-LEAP-IDLE ()
 <TELL "You bounce on your heels, ready for anything." CR>>

<ROUTINE MSG-CHECK-STRENGTH ()
 <TELL "Strength check. ">>

<ROUTINE MSG-CHECK-AGILITY ()
 <TELL "Agility check. ">>

<ROUTINE MSG-CHECK-POWER ()
 <TELL "Power check. ">>

<ROUTINE MSG-CHECK-REASON ()
 <TELL "Reason check. ">>

<ROUTINE MSG-BRIDGE-SPAN-DISPATCH ()
 <TELL "Meridian Bridge is a short run north through the rain." CR>>

<ROUTINE MSG-BRIDGE-SPAN-BRIDGE ()
 <TELL "An old steel bridge with tram rails down the middle, running out over the river to the relay station." CR>>

<ROUTINE MSG-BRIDGE-SPAN-EXAMINE ()
 <TELL "Through the door, the bridge runs west into the rain." CR>>

<ROUTINE MSG-BRIDGE-SPAN-THROUGH ()
 <TELL "You are standing on it." CR>>

<ROUTINE MSG-DISTANT-TRAM-EXAMINE ()
 <COND (,RESCUED <TELL "The empty tram still sways, but the crew has everyone on the near bank. The bridge is north." CR>)
       (T <TELL "From here it is only a red warning light, swinging over the river. The bridge is to the north." CR>)>>

<ROUTINE MSG-DISTANT-TRAM-RESCUE ()
 <COND (,RESCUED <MSG-TRAM-RESCUE-RESCUED>)
       (T <TELL "It is out on the bridge, to the north." CR>)>>

<ROUTINE SCENE-REACTION ()
 <COND (,PRSI <RFALSE>)
       (<AND <EQUAL? ,PRSO ,DUTY-BOARD> <VERB? SEARCH LOOK-INSIDE>>
        <PERFORM ,V?EXAMINE ,DUTY-BOARD> <RTRUE>)
       (<AND <EQUAL? ,PRSO ,DUTY-BOARD> <VERB? RUB>>
        <TELL "One corner of the board is polished by years of fingertips. People have stood here before, waiting to hear where they are needed." CR>)
       (<AND <EQUAL? ,PRSO ,WINDOW> <VERB? KNOCK>>
        <TELL "Your knuckle gives the glass a little tick. Across the street a signal lamp flashes once as a transformer gives out; for a second it looks like an answer." CR>)
       (<AND <EQUAL? ,PRSO ,WINDOW> <VERB? LISTEN>>
        <TELL "Rain hits the glass in sheets. ">
        <COND (,RESCUED <TELL "A long whistle from the bank announces the last passenger. Then you can hear the rain again." CR>)
              (T <TELL "Between gusts you can hear the rescue crew's whistles from the bridge." CR>)>)
       (<AND <EQUAL? ,PRSO ,TRAM> <VERB? KNOCK>>
        <COND (,RESCUED <TELL "You knock once. The empty tram answers like an enormous tin drum." CR>)
              (T <TELL "A child in a yellow coat taps back twice. Then a grown-up puts a steadying hand on his shoulder." CR>)>)
       (<AND <EQUAL? ,PRSO ,SUPPLIES> <VERB? SMELL>>
        <TELL "The case smells like disinfectant and wet concrete. It isn't an improvement on either." CR>)>>

<ROUTINE GO ()
 <V-VERSION> <CRLF> <SETUP-ROOM-LISTS>
 <SETG HERE ,DISPATCH> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <BECOME ,HERO ,HERO-RANKS>
 <SET-RESOURCE ,DRONE-STATS ,A-HEALTH 40>
 <MSG-OPENING> <V-LOOK>
 <MAIN-LOOP> <AGAIN>>
