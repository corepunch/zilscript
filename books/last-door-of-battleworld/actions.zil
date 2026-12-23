;"Showing a possession brings it into the conversation. Only GIVE offers it."
<SYNTAX SHOW OBJECT (HAVE) TO OBJECT (FIND ACTORBIT) (IN-ROOM) = V-SHOW>
<ROUTINE V-SHOW ()
 <COND (<AND <EQUAL? ,PRSI ,MAGNETO> <EQUAL? ,PRSO ,COIL>>
        <PERFORM ,V?TELL ,PRSI ,PRSO>)
       (<FSET? ,PRSI ,ACTORBIT> <TELL "That draws little interest." CR>)
       (T <TELL "Who do you want to show it to?" CR>)>
 <RTRUE>>

;"Character state and rules."

;"Battleworld character identity and setup.
   No stats, no dice — pure puzzle-solving."

<CONSTANT CHARACTER-SIZE 32>
<GLOBAL HERO <ITABLE 32 0>>
<GLOBAL HERO-NAME <ITABLE 33 (BYTE) 0>>

<ROUTINE BECOME (TBL KIND)
 <PUT .TBL 0 .KIND>
 .TBL>

<ROUTINE BECAME? (TBL) <NOT <0? <GET .TBL 0>>>>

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
 <COND (<BECAME? ,HERO>
        <COND (<NAMED?> <PRINT-NAME> <TELL ", ">)>
        <RPG-PRESET-TITLE ,RPG-PRESET-INDEX> <TELL "." CR>)
       (T <TELL "Choose a character first." CR>)>>

<ROUTINE V-RPG-DIAGNOSE ()
 <COND (<NOT ,CLOCK-PAUSED> <SETG CLOCK-WAIT T>)>
 <V-RPG-STATUS>>

<SYNTAX STATUS = V-RPG-CHARACTER>
<SYNONYM STATUS STAT STATS>

<ROUTINE V-RPG-CHARACTER ()
 <COND (<NOT ,CLOCK-PAUSED> <SETG CLOCK-WAIT T>)>
 <COND (<NOT <BECAME? ,HERO>> <TELL "Choose a character first." CR>)
       (T <COND (<NAMED?> <PRINT-NAME> <CRLF>)>
          <COND (<G? ,RPG-PRESET-INDEX 0>
                 <STATUS-PROFILE> <RPG-PRESET-TITLE ,RPG-PRESET-INDEX> <CRLF>)>)>>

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

;"Optional pre-game contract. Books define stable IDs and archetype tables,
  plus display title/summary callbacks."
<GLOBAL RPG-PRESETS 0>
<GLOBAL RPG-PRESET-INDEX 0>
<GLOBAL RPG-PRESET-NAME <>>

<ROUTINE RPG-PRESET-COUNT ()
 <COND (<0? ,RPG-PRESETS> 0) (T <GET ,RPG-PRESETS 0>)>>

<ROUTINE RPG-PRESET-AT (INDEX)
 <COND (<OR <L? .INDEX 1> <G? .INDEX <RPG-PRESET-COUNT>>> <RFALSE>)
       (T <GET ,RPG-PRESETS .INDEX>)>>

<ROUTINE RPG-EXPORT-PRESETS ("AUX" (I 1) ENTRY ID TITLE DESC)
 <REPEAT ()
  <SET ENTRY <RPG-PRESET-AT .I>>
  <COND (<NOT .ENTRY> <RETURN>)>
  <TELL <GET .ENTRY 0>> <SET ID <TAKE-OUTPUT>>
  <RPG-PRESET-TITLE .I> <SET TITLE <TAKE-OUTPUT>>
  <RPG-PRESET-SUMMARY .I> <SET DESC <TAKE-OUTPUT>>
  <SETUP-PRESET .ID .TITLE .DESC>
  <SET I <+ .I 1>>>>

<ROUTINE RPG-SELECT-PRESET (INDEX "OPTIONAL" NAME "AUX" ENTRY)
 <SET ENTRY <RPG-PRESET-AT .INDEX>>
 <COND (<OR <NOT .ENTRY> ,RPG-STARTED <BECAME? ,HERO>> <RFALSE>)>
 <BECOME ,HERO <GET .ENTRY 1>>
 <SETG RPG-PRESET-INDEX .INDEX>
 <SETG RPG-PRESET-NAME .NAME>
 <RTRUE>>

;"Story parser vocabulary. Objects can handle each action before these defaults."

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
<SYNTAX SPIDER-MAN = V-BW-PICK-SPIDER>
<SYNONYM SPIDER-MAN SPIDERMAN SPIDER>
<SYNTAX STORM = V-BW-PICK-STORM>
<SYNTAX IRON = V-BW-PICK-IRONMAN>
<SYNTAX IRONMAN = V-BW-PICK-IRONMAN>

<ROUTINE BW-PICK-CARD (CARD)
 <COND (<EQUAL? ,HERE ,SETUP-DESK> <PERFORM ,V?RPG-CHOOSE .CARD> <RTRUE>)
       (T <TELL "You've already chosen your hero." CR>)>>
<ROUTINE V-BW-PICK-SPIDER () <BW-PICK-CARD ,CARD-SPIDER>>
<ROUTINE V-BW-PICK-STORM () <BW-PICK-CARD ,CARD-STORM>>
<ROUTINE V-BW-PICK-IRONMAN () <BW-PICK-CARD ,CARD-IRON>>
<SYNTAX FOCUS OBJECT = V-RPG-POWER>

<SYNTAX NAME OBJECT = V-RPG-NAME>
<SYNTAX DIAGNOSE = V-RPG-DIAGNOSE>
<SYNONYM DIAGNOSE CHECKUP>
<SYNTAX HINT = V-HINTS>
<SYNONYM HINT HINTS HELP>

<GLOBAL HINT-KEY 0>
<GLOBAL HINT-LEVEL 0>

<ROUTINE SHOW-HINT (KEY ATTENTION DIRECTION INFERENCE)
    <COND (<EQUAL? ,HINT-KEY .KEY>
           <COND (<L? ,HINT-LEVEL 3>
                  <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>)
          (T <SETG HINT-KEY .KEY> <SETG HINT-LEVEL 1>)>
    <COND (<EQUAL? ,HINT-LEVEL 1> <TELL .ATTENTION CR>)
          (<EQUAL? ,HINT-LEVEL 2> <TELL .DIRECTION CR>)
          (T <TELL .INFERENCE CR>)>
    <RTRUE>>

<ROUTINE V-HINTS ()
    <COND (<EQUAL? ,HERE ,SETUP-DESK> <TELL "Spider-Man catches people with webs. Storm can carry them on the wind, and Iron Man can lift them in flight." CR>)
          (<AND <NOT ,BW-SHIELD> <HELD? ,COIL>>
           <SHOW-HINT 7
              "The shield mark on the coil matches the equipment on the ridge."
              "The shield relay stands on the ridge north of the plain."
              "The empty slot on the relay is shaped like the coil.">)
          (<NOT ,BW-SHIELD>
           <SHOW-HINT 1
              "The calls for help come from beyond the ridge. Whoever is stranded there needs cover."
              "On the plain, something fell from the wreck."
              "The plug on the coil carries the same shield mark as the relay.">)
          (<NOT ,EVACUATED>
           <SHOW-HINT 2
              "People are trapped in a boat hanging from the bridge."
              "There is a winch beside the rope."
              "The winch bears the weight of the boat. Your power could lift it too.">)
          (<NOT ,BW-EVAC-ROUTE>
           <COND (<NOT ,BW-PASSENGERS-READ>
                  <SHOW-HINT 3
                     "The rescued passengers need somewhere to go."
                     "The dispatch yard is north of the repair shop."
                     "The passenger board records the names of the rescued for the village.">)
                 (<NOT ,BW-SIGNAL-ROUTE>
                  <SHOW-HINT 4
                     "The crew is waiting for a direction."
                     "The gatehouse has two levers: ridge and canal."
                     "The two levers bear the names of the routes.">)
                 (<NOT ,BW-FAMILIES-MATCHED>
                  <SHOW-HINT 5
                     "The passenger names are recorded. Some households are still unaccounted for."
                     "The family board is north of the village."
                     "Relatives can group their names on the board.">)
                 (<NOT ,BW-GRAIN-READY>
                  <SHOW-HINT 11
                     "The households are known. Their sacks are still empty."
                     "The granary is north of the family board."
                     "A scoop stands by the grain trough beside the empty sacks.">)
                 (<NOT ,BW-RATIONS-READY>
                  <SHOW-HINT 12
                     "The sacks are full. The families are waiting for their packets."
                     "The assembly room is north of the granary."
                     "Each packet in the chest belongs to one household.">)
                 (<NOT <EQUAL? ,BW-MUSTER-ROUTE ,BW-SIGNAL-ROUTE>>
                  <SHOW-HINT 6
                     "The list of names has to match the gatehouse signal."
                     "The muster court is north of the assembly room."
                     "The muster roll records who is traveling on the route currently signaled.">)
                 (T
                  <SHOW-HINT 13
                     "Everyone is accounted for on the right route."
                     "The receiving house is east of the muster court."
                     "Beyond the iron gate the families will finally have shelter.">)>)
          (<AND <NOT ,BW-ALIGNED> <NOT ,BW-CHARGED>>
           <SHOW-HINT 9
              "Doom's Loom holds the last door shut."
              "Two drawings on the Loom show how to free it."
              "One drawing shows the market mirror deflecting the thread. The other shows a backup line from the workshop.">)
          (<NOT ,BW-WON>
           <SHOW-HINT 10
              "The Loom is ready to be stopped."
              "The tower stairs lead to the Loom from the market."
              "The thread is under tension. From here your power or the prepared equipment can reach it.">)
          (T <TELL "There is nothing more to figure out." CR>)>>

<ROUTINE STATUS-PROFILE () <TELL "Profile: ">>

<ROUTINE SAY-NO-TARGET () <TELL "That is not a target." CR>>
<ROUTINE SAY-NO-RESCUE () <TELL "Nobody needs rescuing there." CR>>
<ROUTINE SAY-NO-CONTROL () <TELL "That is not a control system." CR>>
<ROUTINE SAY-NO-PROFILE () <TELL "That is not a profile." CR>>
<ROUTINE SAY-NO-POWER () <TELL "That does not help." CR>>
<ROUTINE SAY-NO-NAME () <TELL "That has no name to give." CR>>

;"Adventure state and action handlers."
<GLOBAL BW-SPIDER <LTABLE 0>>
<GLOBAL BW-STORM <LTABLE 0>>
<GLOBAL BW-IRON <LTABLE 0>>
<SETG RPG-PRESETS <LTABLE <TABLE "spider-man" BW-SPIDER>
                         <TABLE "storm" BW-STORM>
                         <TABLE "iron-man" BW-IRON>>>
<GLOBAL SCORE-MAX 100>
<GLOBAL RANKINGS
    <LTABLE "Lost Traveler"
         "Arena Survivor"
         "Shield Bearer"
         "War Marshal"
         "Keeper of the Last Door">>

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
<ROUTINE BW-SPAN-BRIDGE-F ()
 <COND (<VERB? EXAMINE>
        <COND (,EVACUATED <MSG-SPAN-CLEAR>) (T <MSG-SPAN>)> <RTRUE>)>>

<ROUTINE BW-SPAN-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,EVACUATED <MSG-SPAN-CLEAR>) (T <MSG-SPAN>)> <RTRUE>)>>
<ROUTINE BW-MARKET-F (RARG) <COND (<EQUAL? .RARG ,M-LOOK> <MSG-MARKET> <RTRUE>)>>
<ROUTINE BW-WORKSHOP-F (RARG) <COND (<EQUAL? .RARG ,M-LOOK> <MSG-WORKSHOP> <RTRUE>)>>
<ROUTINE BW-TOWER-F (RARG) <COND (<EQUAL? .RARG ,M-LOOK> <MSG-TOWER> <MSG-BW-OFFER-PRESENCE> <RTRUE>)>>

<ROUTINE BW-HELPER-F ()
 <COND (<VERB? EXAMINE TALK TELL HELLO ANSWER ASK LISTEN>
        <COND
              (<EQUAL? ,PRSI ,DOOM ,LOOM> <TELL "“Doom wants to decide who goes home,” Ms. Marvel says. “His Loom is already pulling the door shut.”" CR>)
              (<EQUAL? ,PRSI ,BEACON> <TELL "“The beacon is for rescue calls,” Ms. Marvel says. “Doom’s been cutting in on the frequency.”" CR>)
              (<EQUAL? ,PRSI ,BW-DISPATCH-CREW ,BWX-CAMP-STEPS> <TELL "“The crew needs the names on the passenger board,” Ms. Marvel says. “You’ll find it in the yard north of the repair shop.”" CR>)
              (T <MSG-HELPER>)>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)>>

<ROUTINE BW-DISPATCH-CREW-F ()
 <COND (<AND <VERB? EXAMINE TALK TELL HELLO ANSWER ASK LISTEN>
              <OR <EQUAL? ,PRSO ,BW-DISPATCH-CREW> <EQUAL? ,WINNER ,BW-DISPATCH-CREW>>>
        <COND (,BW-PASSENGERS-READ <TELL "“The names are on record. The steps are open.”" CR>)
              (T <TELL "“Read the passenger board in the yard north of the repair shop first. We need the names before we send anybody out.”" CR>)>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)>>

<ROUTINE BW-CRIES-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (,BW-SHIELD <TELL "You hear voices from the camp beyond the ridge now." CR>)
              (T <TELL "Someone beyond the ridge calls for help." CR>)>)>>

<ROUTINE BW-BEACON-F ()
 <COND (<EQUAL? ,PRSO ,BEACON>
        <COND (<VERB? EXAMINE READ LISTEN TAKE USE PUSH RPG-POWER>
               <MSG-BEACON> <RTRUE>)>)>>

<ROUTINE BW-SKIFF-F ()
 <COND (<EQUAL? ,PRSO ,SKIFF>
        <COND (<VERB? EXAMINE LISTEN TAKE ENTER CLIMB-ON>
               <MSG-SKIFF> <RTRUE>)
              (<VERB? RPG-POWER RPG-RESCUE USE> <BW-TRY-RESCUE> <RTRUE>)>)>>

<ROUTINE BW-TRY-RESCUE ()
 <COND (,EVACUATED <MSG-RESCUE-ALREADY> <RTRUE>)
       (,BW-RESCUE-TRIED <MSG-WINCH> <RTRUE>)>
 <SETG BW-RESCUE-TRIED T>
 <BW-SAVE-SKIFF <>>>

<ROUTINE BW-SAVE-SKIFF (ASSISTED)
 <COND (,EVACUATED <MSG-RESCUE-ALREADY> <RTRUE>)>
 <SETG EVACUATED T> <SETG BW-ASSISTED .ASSISTED>
 <SCORE-UPD 5>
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
               <COND (<NOT ,BW-MIRROR-SEEN> <SCORE-UPD 1>)>
               <SETG BW-MIRROR-SEEN T> <MSG-MIRROR> <RTRUE>)
              (<VERB? TURN BW-TURN MOVE PUSH USE RPG-POWER>
               <COND (,BW-ALIGNED <MSG-MIRROR-SET>)
                     (,BW-MIRROR-SEEN <SETG BW-ALIGNED T> <SCORE-UPD 3> <MSG-MIRROR-SET>)
                     (T <MSG-MIRROR-CLUE>)> <RTRUE>)
              (<VERB? TAKE LISTEN> <MSG-MIRROR-CLUE> <RTRUE>)>)>>

<ROUTINE BW-CACHE-F ()
 <COND (<EQUAL? ,PRSO ,CACHE>
        <COND (<VERB? OPEN> <FSET ,CACHE ,OPENBIT> <MSG-CACHE> <RTRUE>)
              (<VERB? EXAMINE TAKE> <MSG-CACHE> <RTRUE>)>)>>

<ROUTINE BW-CELL-F ()
 <COND (<VERB? EXAMINE READ LISTEN> <MSG-CELL> <RTRUE>)>>

<ROUTINE BW-BENCH-F ()
 <COND (<VERB? EXAMINE> <TELL "Tools hang over the bench. A small service light sits beside the emergency socket." CR> <RTRUE>)>>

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
        <SETG BW-CHARGED T> <SCORE-UPD 3> <REMOVE ,CELL> <MSG-SOCKET-SET>)
       (T <MSG-SOCKET>)>>

<ROUTINE BW-DOOM-F ()
 <COND (<EQUAL? ,PRSO ,DOOM>
        <COND (<VERB? BW-REFUSE> <BW-REFUSE-OFFER> <RTRUE>)
              (<VERB? RPG-ATTACK RPG-POWER TAKE PUSH> <MSG-DOOM-STRIKE> <RTRUE>)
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
        <COND
              (<EQUAL? ,PRSI ,BW-CRIES> <TELL "“Listen to the voices,” Magneto says. “They’re coming from the far side of the ridge.”" CR>)
              (<EQUAL? ,PRSI ,BW-WRECK> <TELL "“The ring brought us here,” Magneto says. “The copper coil fell out when it broke.”" CR>)
              (<EQUAL? ,PRSI ,RIDGE-ATTACK> <TELL "“Kang has the path to camp under fire. A shield would give people time to cross.”" CR>)
              (<EQUAL? ,PRSI ,COIL ,RELAY> <TELL "“See the shield stamped on the plug? The relay on the ridge has the same mark.”" CR>)
              (T <MSG-MAGNETO>)>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)>>
<ROUTINE BW-WRECK-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE TOUCH TAKE> <MSG-WRECK> <RTRUE>)>>
<ROUTINE BW-COIL-F ()
 <COND (<VERB? TAKE>
        <COND (<ITAKE> <TELL "You pick up the copper coil. A tiny shield is stamped on its plug." CR>)> <RTRUE>)
       (<VERB? EXAMINE READ SEARCH> <MSG-COIL> <RTRUE>)>>
<ROUTINE BW-RELAY-F ()
 <COND (<AND <VERB? PUT PUT-ON BW-FIT> <EQUAL? ,PRSI ,RELAY> <EQUAL? ,PRSO ,COIL>>
        <BW-FIX-RELAY> <RTRUE>)
       (<EQUAL? ,PRSO ,RELAY>
        <COND (<VERB? EXAMINE READ SEARCH OPEN LOOK-INSIDE> <MSG-RELAY> <RTRUE>)
              (<VERB? RPG-POWER> <BW-POWER-SHIELD> <RTRUE>)
              (<VERB? USE PUSH> <BW-FIX-RELAY> <RTRUE>)>)>>
<ROUTINE BW-FIX-RELAY ()
 <COND (,BW-SHIELD <MSG-RELAY-DONE>)
       (<IN? ,COIL ,WINNER> <SETG BW-SHIELD T> <SCORE-UPD 5> <REMOVE ,COIL> <MSG-RELAY-FIXED>)
       (T <MSG-RELAY>)>>
<ROUTINE BW-ATTACK-F ()
 <COND (<VERB? EXAMINE LISTEN TALK TELL RPG-ATTACK RPG-POWER USE> <COND (,BW-SHIELD <MSG-RELAY-DONE>) (T <MSG-ATTACK>)> <RTRUE>)>>

<ROUTINE BW-POWER-SHIELD ()
 <COND (,BW-SHIELD <MSG-RELAY-DONE> <RTRUE>)
       (,BW-SHIELD-POWER-TRIED <MSG-SHIELD-FAIL> <RTRUE>)>
 <SETG BW-SHIELD-POWER-TRIED T>
 <SETG BW-SHIELD T> <SCORE-UPD 5> <MSG-SHIELD-POWER> <MSG-EARLY-OBJECTIVE>>

<GLOBAL BW-WEIGHED <>>
<GLOBAL BW-BELL-RUNG <>>
<GLOBAL BW-HEALED <>>

<ROUTINE BW-VILLAGE-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <MSG-VILLAGE> <RTRUE>)>>

<ROUTINE BW-SCALES-F ()
 <COND (<AND <EQUAL? ,PRSO ,SCALES> <VERB? EXAMINE SEARCH MOVE PUSH LOOK-UNDER USE>>
        <COND (<NOT ,BW-WEIGHED> <SETG BW-WEIGHED T> <SCORE-UPD 2> <MOVE ,CLAPPER ,MARKET> <MSG-FOUND-CLAPPER>)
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
                     (<IN? ,CLAPPER ,BELL> <SETG BW-BELL-RUNG T> <SCORE-UPD 5>
                      <MSG-ANSWERING-BELLS>)
                     (T <MSG-BELL>)> <RTRUE>)
              (<VERB? EXAMINE LISTEN LOOK-INSIDE TAKE>
               <COND (,BW-BELL-RUNG <MSG-ALL-HOME>)
                     (<IN? ,CLAPPER ,BELL> <MSG-BELL-FITTED>)
                     (T <MSG-BELL>)> <RTRUE>)>)>>

<ROUTINE BW-HEALER-F ()
 <COND (<VERB? EXAMINE TALK TELL ASK HELLO LISTEN TOUCH>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <COND (<AND ,BW-RESCUE-TRIED ,BW-ASSISTED <NOT ,BW-HEALED>>
               <SETG BW-HEALED T> <SCORE-UPD 5> <MSG-HEALING>)>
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
  <COND (<VERB? EXAMINE READ LISTEN> <COND (<NOT ,BW-OFFER-SEEN> <SCORE-UPD 2>)> <SETG BW-OFFER-SEEN T> <MSG-BW-OFFER> <RTRUE>)
        (<VERB? BW-ACCEPT>
         <COND (<NOT ,BW-OFFER-SEEN> <MSG-BW-OFFER-FIRST>)
               (,BW-OFFER-REFUSED <MSG-BW-ALREADY-REFUSED>)
               (T <SETG BW-WON 4> <MSG-BW-ACCEPT-END> <FINISH>)> <RTRUE>)
        (<VERB? BW-REFUSE> <BW-REFUSE-OFFER> <RTRUE>)>)>>

<ROUTINE BW-REFUSE-OFFER ()
 <COND (<NOT ,BW-OFFER-SEEN> <MSG-BW-OFFER-FIRST>)
       (,BW-OFFER-REFUSED <MSG-BW-ALREADY-REFUSED>)
       (T <SETG BW-OFFER-REFUSED T> <MSG-BW-REFUSED>)>>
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
               (T <SETG BW-KLAW-FREE T> <SCORE-UPD 5> <MSG-BW-FREE>)> <RTRUE>)>)>>
<ROUTINE BW-PLANS-F ()
 <COND (<EQUAL? ,PRSO ,BW-PLANS>
  <COND (<VERB? EXAMINE READ SEARCH> <COND (<NOT ,BW-PLAN-READ> <SCORE-UPD 2>)> <SETG BW-PLAN-READ T> <MSG-BW-PLANS> <RTRUE>)
        (<VERB? TAKE USE LISTEN> <MSG-BW-PLANS-HINT> <RTRUE>)>)>>
<ROUTINE BW-REVERSE-F ()
 <COND (<EQUAL? ,PRSO ,BW-REVERSE>
  <COND (<VERB? EXAMINE READ LISTEN TAKE> <MSG-BW-REVERSE> <RTRUE>)
        (<VERB? USE TURN MOVE PUSH PULL RPG-POWER RPG-DISABLE>
         <COND (<NOT ,BW-PLAN-READ> <MSG-BW-REVERSE-BLOCK>)
               (,BW-WON <RTRUE>)
               (<NOT ,BW-EVAC-ROUTE> <MSG-BW-EVACUATION-BLOCK>)
               (T <SETG BW-WON 3>
                  <COND (,BW-BELL-RUNG <MSG-VILLAGE-FAREWELL>)>
                  <MSG-BW-EVACUATION-END>
                  <BWD-AFTERMATH>
                  <MSG-BW-REVERSE-END> <FINISH>)> <RTRUE>)>)>>

;"Evacuation scenes."

;"A storm divides the evacuation. Signals, supplies and the return circuit
  stay usable independently of the hero's power checks."

<GLOBAL BW-PASSENGERS-READ <>>
<GLOBAL BW-SIGNAL-ROUTE <>>
<GLOBAL BW-FAMILIES-MATCHED <>>
<GLOBAL BW-GRAIN-READY <>>
<GLOBAL BW-RATIONS-READY <>>
<GLOBAL BW-MUSTER-ROUTE <>>
<GLOBAL BW-EVAC-ROUTE <>>

<ROUTINE BWX-CAMP-STEPS-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <COND (,BW-PASSENGERS-READ <TELL "The way up is clear. Two painted lever handles stick out above the top step." CR>)
              (T <TELL "The crew bars the stairs. They need the names from the passenger board in the dispatch yard, north of the repair shop." CR>)>)
       (<VERB? CLIMB-FOO CLIMB-UP CLIMB-ON THROUGH ENTER>
        <DO-WALK ,P?UP> <RTRUE>)>>

<ROUTINE BWX-PASSENGERS-F ()
 <COND (<VERB? READ EXAMINE USE>
        <COND (,EVACUATED
               <COND (<NOT ,BW-PASSENGERS-READ> <SCORE-UPD 2>)>
               <SETG BW-PASSENGERS-READ T>
               <TELL "The skiff passengers are all on the board. One of them, Ren, has asked to stay beside her grandfather. The ridge is quicker on foot. The canal ferry can carry people who need a rest." CR>
               <COND (<NOT ,BW-SIGNAL-ROUTE>
                      <TELL "A runner takes the names across the bridge to camp. The crew clears the steps to the gatehouse above the schoolyard. Both signal flags still hang limp." CR>)>)
              (T <TELL "There is space for the people from the skiff. Bring them ashore and their names can be entered here." CR>)>)>>


<ROUTINE BWX-ROUTE-LEVER-F ("AUX" ROUTE)
 <SET ROUTE <COND (<EQUAL? ,PRSO ,BWX-RIDGE-LEVER> 1) (T 2)>>
 <COND (<VERB? EXAMINE>
        <COND (<EQUAL? .ROUTE 1>
               <TELL "The ridge lever is stamped RIDGE in blue letters." CR>)
              (T <TELL "The canal lever is stamped CANAL in amber letters." CR>)>)
       (<VERB? MOVE PUSH BW-PULL BW-TURN USE>
        <COND (,BW-EVAC-ROUTE <TELL "The receiving gate is open. People are already on the route they agreed to." CR>)
              (<NOT ,BW-PASSENGERS-READ> <TELL "The crew has nowhere to send people. Nobody's names are on the board yet." CR>)
              (<EQUAL? .ROUTE ,BW-SIGNAL-ROUTE> <TELL "That route is already showing." CR>)
              (T <SETG BW-SIGNAL-ROUTE .ROUTE>
                 <COND (<EQUAL? .ROUTE 1>
                        <TELL "The flag shows blue. The steps lead down to camp. Beyond the bridge, the village crew can mark the route on the muster roll." CR>)
                       (T <TELL "The flag shows amber. The steps lead down to camp. Beyond the bridge, the village crew can mark the route on the muster roll." CR>)>)>)>>


<ROUTINE BWX-FAMILY-F ()
 <COND (<VERB? READ EXAMINE USE>
        <COND (,BW-PASSENGERS-READ
               <COND (<NOT ,BW-FAMILIES-MATCHED>
                      <SETG BW-FAMILIES-MATCHED T> <SCORE-UPD 3>)>
               <TELL "You match the families to the names from the passenger board. Ren has drawn a loop around herself and her grandfather. You leave their names together for " THE ,BWX-MUSTER-ROLL ,PERIOD>)
              (T <TELL "The family board has spaces beside several names. The passenger board in the dispatch yard will tell you who came off the skiff." CR>)>)>>


<ROUTINE BWX-GRAIN-F ()
 <COND (<VERB? EXAMINE> <TELL "Dry grain fills a long trough. A scoop rests at one end, beside a row of empty meal sacks." CR>)
       (<VERB? MOVE PUSH BW-PULL USE>
        <COND (,BW-GRAIN-READY <TELL "The sacks for the journey are already full." CR>)
              (T <SETG BW-GRAIN-READY T>
                 <SCORE-UPD 3>
                 <TELL "You fill enough sacks for everyone on the family board. The granary runner takes them into the assembly room." CR>)>)>>

<ROUTINE BWX-RATIONS-F ()
 <COND (<VERB? EXAMINE> <TELL "The ration chest has separate bundles for families traveling together." CR>)
       (<VERB? OPEN USE>
        <COND (<NOT ,BW-GRAIN-READY> <TELL "The chest is empty. There are no meal sacks to divide." CR>)
              (<NOT ,BW-FAMILIES-MATCHED> <TELL "The grain is here, but you don't know which families need which bundles." CR>)
              (,BW-RATIONS-READY <TELL "The bundles have already gone to the families." CR>)
              (T <SETG BW-RATIONS-READY T>
                 <SCORE-UPD 3>
                 <FSET ,BWX-RATION-CHEST ,OPENBIT>
                 <TELL "You open the chest and divide the bundles by household. Everyone going to the receiving gate has food for the crossing." CR>)>)>>

<ROUTINE BWX-MUSTER-F ()
 <COND (<VERB? READ EXAMINE USE>
        <COND (<NOT ,BW-RATIONS-READY> <TELL "The roll has names, but the travelers have no food for the crossing yet." CR>)
              (<EQUAL? ,BW-SIGNAL-ROUTE 1>
               <SETG BW-MUSTER-ROUTE 1>
               <TELL "Everyone is accounted for on the ridge list. The receiving gate can open." CR>)
              (<EQUAL? ,BW-SIGNAL-ROUTE 2>
               <SETG BW-MUSTER-ROUTE 2>
               <TELL "Everyone is accounted for on the ferry list. The receiving gate can open." CR>)
              (T <TELL "The names are here. The route column is blank. Across the bridge, the signal flags hang limp above camp. The gatehouse steps start in the schoolyard." CR>)>)>>

<ROUTINE BWX-RECEIVE-F ()
 <COND (<VERB? EXAMINE> <TELL "The receiving gate is heavy iron, latched from this side." CR>)
       (<VERB? CLOSE>
        <COND (,BW-EVAC-ROUTE <TELL "A catch holds it open for the families." CR>)
              (T <TELL "The receiving gate is already closed." CR>)>)
       (<VERB? OPEN MOVE PUSH USE>
        <COND (,BW-EVAC-ROUTE <TELL "The receiving gate is open. The families are waiting under cover." CR>)
              (<NOT ,BW-MUSTER-ROUTE>
               <COND (<AND ,BW-RATIONS-READY <NOT ,BW-SIGNAL-ROUTE>>
                      <TELL "The gate crew waits for a flag above camp. From here the stair leads down to the market. The bridge south of the market leads back to camp." CR>)
                     (T <TELL "The gate is heavy and cold. Not everyone is accounted for yet. The crew checks names against the muster roll just west of here." CR>)>)
              (<NOT <EQUAL? ,BW-MUSTER-ROUTE ,BW-SIGNAL-ROUTE>>
               <TELL "The gate stays shut. The names on the muster roll are for a different route than the one the gatehouse is signaling." CR>)
              (T <SETG BW-EVAC-ROUTE ,BW-MUSTER-ROUTE>
                 <FSET ,BWX-RECEIVING-GATE ,OPENBIT>
                 <COND (<EQUAL? ,BW-EVAC-ROUTE 1>
                        <TELL "The ridge crew brings the last walkers under cover. Ren taps her grandfather's boot to show him they made it." CR>)
                       (T <TELL "The ferry crew brings its passengers under cover. Ren makes her grandfather laugh by calling him captain." CR>)>
                 <TELL "The people are ready for a way home. Take the stair down to the market for the Loom or the Worldship." CR>)>)>>


<ROUTINE MSG-BW-EVACUATION-BLOCK ()
 <COND (<NOT ,BW-PASSENGERS-READ>
        <TELL "Opening the door now would scatter the families. The crew needs the skiff passengers' names. Their board is in the yard north of the repair shop." CR>)
       (<NOT ,BW-SIGNAL-ROUTE>
        <TELL "Opening the door now would scatter the families. The crew is watching the gatehouse above camp, south across the bridge. Neither signal flag has risen." CR>)
       (<NOT ,BW-FAMILIES-MATCHED>
        <TELL "The crew has a route. Ren still needs to find her grandfather. The family board stands just north of the village." CR>)
       (<NOT ,BW-RATIONS-READY>
        <TELL "The families have a route but no food for the crossing. The granary stands north of the family board." CR>)
       (T <TELL "The families are still out on the paths. The stair up from the market leads to the receiving gate. The muster roll is just west of it." CR>)>>

<ROUTINE MSG-BW-EVACUATION-END ()
 <COND (<EQUAL? ,BW-EVAC-ROUTE 1>
        <TELL "The ridge walkers go through in pairs. Ren waits until her grandfather steps over, then follows him with their two packs." CR>)
       (<EQUAL? ,BW-EVAC-ROUTE 2>
        <TELL "The ferry crew comes through together. Ren carries the chain hook back to its owner before she joins her grandfather at the door." CR>)>>

<ROUTINE BWX-CHOICES ()
 <COND (<AND ,BW-PASSENGERS-READ <EQUAL? ,HERE ,CAMP>>
        <CHOICE "bw.camp.gatehouse" "Climb the gatehouse steps" "up" ,CHOICE-INVESTIGATE 88>)
       (<EQUAL? ,HERE ,MARKET>
        <CHOICE "bw.market.receiving" "Climb to the receiving house" "up" ,CHOICE-INVESTIGATE 80>)
       (<EQUAL? ,HERE ,WORKSHOP>
        <CHOICE "bw.shop.dispatch" "Go to the dispatch yard" "north" ,CHOICE-PROGRESS 97>)
       (<EQUAL? ,HERE ,VILLAGE>
        <CHOICE "bw.village.commons" "Go to the village commons" "north" ,CHOICE-PROGRESS 96>)
       (<EQUAL? ,HERE ,BWX-DISPATCH-YARD>
        <COND (<NOT ,BW-PASSENGERS-READ>
               <CHOICE "bw.dispatch.names" "Copy the rescued passengers' names" "read passenger board" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.dispatch.shop" "Return to the repair shop" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-GATEHOUSE>
        <COND (<AND <NOT ,BW-EVAC-ROUTE> ,BW-PASSENGERS-READ>
               <COND (<NOT <EQUAL? ,BW-SIGNAL-ROUTE 1>>
                      <CHOICE "bw.gatehouse.ridge" "Send the crew to the ridge for a walk" "pull ridge lever" ,CHOICE-PROGRESS 98>)>
               <COND (<NOT <EQUAL? ,BW-SIGNAL-ROUTE 2>>
                      <CHOICE "bw.gatehouse.canal" "Send the crew to the canal for a ferry" "pull canal lever" ,CHOICE-PROGRESS 97>)>)>
        <COND (,BW-SIGNAL-ROUTE
               <CHOICE "bw.gatehouse.camp" "Take the steps down to camp" "down" ,CHOICE-PROGRESS 100>)>)
       (<EQUAL? ,HERE ,BWX-COMMONS>
        <COND (<NOT ,BW-FAMILIES-MATCHED>
               <CHOICE "bw.commons.names" "Match the families to the passenger list" "read family board" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.commons.village" "Go back to the village" "south" ,CHOICE-RETURN 82>
        <CHOICE "bw.commons.granary" "Go north to the granary" "north" ,CHOICE-PROGRESS 93>)
       (<EQUAL? ,HERE ,BWX-GRANARY>
        <COND (<NOT ,BW-GRAIN-READY>
               <CHOICE "bw.granary.sacks" "Fill meal sacks for the crossing" "pull grain scoop" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.granary.assembly" "Go north to the assembly room" "north" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.granary.commons" "Go back to the commons" "south" ,CHOICE-RETURN 82>)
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
       (T <RFALSE>)>>

;"District scenes."

;"Local relief work: ridge shelter and the records deck.
  Rooms and object declarations live in dungeon.zil."

<ROUTINE BWD-HINGE-F ()
 <COND (<VERB? EXAMINE> <TELL "The lower pin has worn to a bright half-moon. The door is gone; its hinge still moves when the shelters breathe." CR>)
       (<VERB? PUSH MOVE> <TELL "The hinge turns half an inch. Somewhere underneath, water answers the click." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-NAILS-F ()
 <COND (<VERB? EXAMINE> <TELL "The top nail is green; the water must have stood that high for a long while. The north passage was built higher than this one." CR>)
       (<VERB? RUB> <TELL "The highest nail has a wire around it. Someone measured a child against this wall well after the flood." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>


<ROUTINE BWD-DRAIN-F ()
 <COND (<VERB? EXAMINE> <TELL "A bent tube leads to a channel farther down the slope. The piston is stiff with disuse." CR>)
       (<VERB? PUSH MOVE USE RPG-POWER>
        <TELL "The piston coughs. Water slips under the blue mark and you hear the channel clear below." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>


<ROUTINE BWD-ROTOR-F ()
 <COND (<AND <EQUAL? ,PRSO ,BWD-ROTOR-PROP> <VERB? EXAMINE LOOK-INSIDE USE>> <TELL "Tiny slots cut in the rotor pick out the storm's noise. Each pulse comes in a measured beat." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>


<ROUTINE BWD-CHALK-F ()
 <COND (<VERB? EXAMINE> <TELL "The people collecting bedding wrote down names, not numbers. Ren put her name and her grandfather’s on one line." CR>)
       (<VERB? READ> <TELL "The first names have a red string across them. The marks are sorted by household." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-TALLY-F ()
 <COND (<VERB? READ EXAMINE> <TELL "The tally reads REN + GRANDFATHER: RED BIRD. Each household has a symbol beside its name." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>


<ROUTINE BWD-HALL-F ()
 <COND (<VERB? EXAMINE> <TELL "One long shadow appears at the same point every time. It is the length of a single press, not the length of a voice." CR>)
       (<VERB? RUB> <TELL "A series of identical hills presses back. A hand at the other end would not make exactly the same mark twice." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>

<ROUTINE BWD-CUSTODY-F ()
 <COND (<VERB? EXAMINE READ> <TELL "The plate says HOLD THE ORIGINAL. In smaller type: leave the duplicate in circulation. The record was built to keep the two apart." CR>)
       (<VERB? TAKE> <TELL "It is fixed in place." CR>)>>



<ROUTINE BWD-AFTERMATH ()
 <RFALSE>>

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
        <CHOICE "bwd.nails.north" "Go north to Wind Rotor" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-DRAIN>
        <CHOICE "bwd.drain.inspect" "Examine the piston pump" "examine piston pump" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.drain.test" "Work the drain pump" "push piston pump" ,CHOICE-PROGRESS 95>
        <CHOICE "bwd.drain.up" "Go up to Hinge Mouth" "up" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-ROTOR>
        <CHOICE "bwd.rotor.inspect" "Examine the wind rotor" "examine wind rotor" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.rotor.south" "Go south to Nail Hall" "south" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-CHALK>
        <CHOICE "bwd.chalk.inspect" "Examine the chalk slate" "examine chalk slate" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.chalk.test" "Read the chalk slate" "read chalk slate" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.chalk.north" "Go north to Bedding Ward" "north" ,CHOICE-RETURN 66>
        <CHOICE "bwd.chalk.east" "Go east to the village" "east" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-TALLY>
        <CHOICE "bwd.tally.inspect" "Examine the bedding tally" "examine bedding tally" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.tally.test" "Read the household bedding tally" "read bedding tally" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.tally.south" "Go south to Chalk Court" "south" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-HALL>
        <CHOICE "bwd.hall.inspect" "Examine the pressure ruler" "examine pressure ruler" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.hall.test" "Feel the impressions on the ruler" "touch pressure ruler" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.hall.down" "Go down to the sound gallery" "down" ,CHOICE-RETURN 66>
        <CHOICE "bwd.hall.north" "Go north to Custody Drawer" "north" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-CUSTODY>
        <CHOICE "bwd.custody.inspect" "Examine the custody plate" "examine custody plate" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.custody.test" "Read the original’s custody rules" "read custody plate" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.custody.south" "Go south to Inkless Hall" "south" ,CHOICE-RETURN 66>)
       (T <RFALSE>)>>

;"Descriptions and dialogue."

;"Book messages, description routines and companion choices."

<SYNTAX USE OBJECT = V-USE>
<SYNTAX STOP OBJECT = V-BW-STOP>
<ROUTINE V-BW-STOP () <MSG-THEME>>
<SYNTAX USE OBJECT ON OBJECT = V-BW-FIT>
<SYNTAX FIT OBJECT IN OBJECT = V-BW-FIT>
<SYNONYM FIT INSERT>
<ROUTINE V-BW-FIT () <TELL "Those pieces don't fit together." CR>>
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
 <TELL "Pick your hero: Spider-Man, Storm or Iron Man. Use CHOOSE followed by the name." CR>>

<ROUTINE MSG-CAMP ()
 <TELL "Ms. Marvel runs camp in half a schoolyard. A brass beacon crackles beside her. The bridge is north and the sheltered ridge is south." CR>
 <COND (,BW-PASSENGERS-READ <TELL "The steps up to the gatehouse are open." CR>)
       (T <TELL "The dispatch crew guards the gatehouse steps." CR>)>>

<ROUTINE MSG-SPAN ()
 <TELL "A small boat hangs below the broken bridge. Its passengers sit very still. A hand winch grips the rope. The boat blocks the way north to market. Camp is south." CR>>

<ROUTINE MSG-SPAN-BLOCK ()
 <TELL "The boat blocks the bridge. Its rope creaks under the weight." CR>>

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
 <TELL "Through the crack, you see a kitchen table back on Earth. The Loom's thread keeps the door from opening any farther." CR>>

<ROUTINE MSG-HELPER ()
 <COND (,EVACUATED
        <TELL "Ms. Marvel pours soup for the passengers. 'Doom ran a cable from the repair shop to the tower. Before you open the door, read the passenger board north of the shop and let the village know who's coming.'" CR>)
       (T <TELL "'The rope is holding for now,' says Ms. Marvel. 'Use your power to rescue the boat, or pull the winch. I'll get the soup ready.'" CR>
)>>

<ROUTINE MSG-BEACON ()
 <TELL "Someone has penciled RESCUE ONLY on the brass. The speaker hisses. 'This is Doom. I offer one simple choice: agree now or agree later.' You turn the volume down to a much more useful crackle." CR>>

<ROUTINE MSG-SKIFF ()
 <COND (,EVACUATED
        <TELL "The passengers are safe. Someone tied a red mitten to the empty boat's rail." CR>)
       (T <TELL "The boat tips when anyone moves. 'Boats can't be afraid of heights,' says a girl. 'They don't have knees.' A hand winch holds the rope taut." CR>)>>

<ROUTINE MSG-RESCUE-SUCCESS ()
 <COND (<==? ,RPG-PRESET-INDEX 1>
        <TELL "Two web lines catch the bow. You stretch a third into a handrail, and the passengers cross one by one. 'Please keep your arms inside the ride until it has come to a complete stop.' The girl steps off and asks if she can go again." CR>)
       (<==? ,RPG-PRESET-INDEX 2>
        <TELL "You lift a pocket of air under the hull. The skiff rises on it, steady as a leaf cupped in a hand, until the passengers step onto the stone. Only then do you let the wind out, one soft breath at a time." CR>)
       (T <TELL "You match the skiff's swing and take its weight on both gauntlets. A little sideways thrust sets it down at the edge of the road. 'Arrival at Platform One,' you tell the passengers. One of them claps the way people do when a plane lands." CR>)>>

<ROUTINE MSG-RESCUE-FAIL ()
 <TELL "The boat tips. The rope hits your shoulder, but everyone stays aboard. The winch handle swings free." CR>>

<ROUTINE MSG-RESCUE-WINCH ()
 <TELL "You lean into the handle. It gives an indignant squeak, then winds the skiff up to the road. The girl puts both boots on the stone. 'It didn't even scream.' Behind her the winch squeaks louder, as if it objects to the record." CR>>

<ROUTINE MSG-RESCUE-ALREADY ()
 <TELL "Everyone is already walking toward the soup pot. Let the boat rock." CR>>

<ROUTINE MSG-WINCH ()
 <COND (,EVACUATED
        <TELL "The winch holds the empty boat in place." CR>)
       (T <TELL "The winch reels in the boat's rope. Its handle waits at arm's height." CR>)>>

<ROUTINE MSG-MIRROR ()
 <TELL "A sun and a tower are painted on the frame. The swivel sits between them, loose on its pin." CR>>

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
 <TELL "The thread is too tight. It hums in the gap between the door and the frame. The stairs south are clear." CR>>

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
 <TELL "A machine in Central Park snatched you from Earth. Now you're on Battleworld, and you hear cries for help. Find the people beyond the ridge and get them to safety." CR>>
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
 <TELL "Kang's shots block the path to camp. The shield relay stands on the ridge, its slot dark and empty." CR>>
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
<ROUTINE MSG-SHIELD-FAIL () <TELL "Kang's shots break through. The relay flickers and goes dark again." CR>>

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
<ROUTINE MSG-HEALING () <TELL "Zsaji sees you rubbing the bruise from the skiff line. She offers her hand. Warmth slips under your sleeve and the ache eases." CR>>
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
 <TELL "'I can send you all home,' says Doom. 'In return, you must always obey me.'" CR "Doom waits for your answer to his offer. If you refuse, you'll have to find your own way home." CR>>
<ROUTINE MSG-BW-OFFER-FIRST ()
 <TELL "You haven't read the terms yet." CR>>
<ROUTINE MSG-BW-ALREADY-REFUSED () <TELL "You have already refused to surrender your freedom. Doom has heard your answer." CR>>
<ROUTINE MSG-BW-REFUSED () <TELL "'Home isn't a gift if you own the people who live there,' you tell him. Doom's image stiffens. 'Then find your own way.' You intend to do just that." CR>>
<ROUTINE MSG-BW-ACCEPT-END ()
 <TELL "Doom sends everyone home. The passengers run to their families. Then his voice crackles in your ear. 'I have your first orders.'" CR CR "THE END: DOOM'S BARGAIN" CR>>
<ROUTINE MSG-BW-WORLDSHIP ()
 <TELL "Galactus's ship hums like a singing glass. ">
 <COND (,BW-KLAW-FREE <TELL "Klaw stands beside the open prism. ">)
       (T <TELL "Klaw is trapped in a clear prism. ">)>
 <TELL "The converter room is north, the tower is south. A ladder rises to the records deck." CR>>
<ROUTINE MSG-BW-CONVERTER ()
 <TELL "Huge pipes hum in the converter room. Doom's plans lie beside a lever. The sound gallery is south." CR>>
<ROUTINE MSG-BW-KLAW ()
 <COND (,BW-KLAW-FREE <TELL "'Galactus built the converter to drain the planet,' says Klaw. 'Doom meant to steal that power. You can send it back.'" CR>)
       (T <TELL "Klaw is made of sound. In the prism he can barely squeak. 'Doom locked me in. Please open the catch!'" CR>)>>
<ROUTINE MSG-BW-KLAW-STRIKE () <TELL "The prism rings like a struck glass. 'Please don't do that again,' says Klaw. There is a catch on the prism." CR>>
<ROUTINE MSG-BW-PRISM ()
 <TELL "The prism traps every sound Klaw makes. A catch on its side is marked RELEASE." CR>>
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
              (T <CHOICE "bw.converter.reverse" "Return the stolen energy" "turn lever" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.converter.gallery" "Return to the sound gallery" "south" ,CHOICE-RETURN 80>)>>

;"Opening and rule overrides."

;"Session entry, status, and live sheet export."
<ROUTINE GO ()
 <V-VERSION> <CRLF>
 <SETG HERE ,SETUP-DESK> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <RPG-PREPARE>
 <COND (<0? ,RPG-PRESET-INDEX> <V-LOOK>)
       (T <RPG-BEGIN ,BW-START> <SETG CLOCK-WAIT <>>)>
 <MAIN-LOOP> <AGAIN>>

<ROUTINE BW-START ()
 <SETG HERE ,LANDING> <MOVE ,WINNER ,HERE>
 <MSG-EARLY-OPENING> <CRLF>
 <TELL D ,HERE CR> <V-LOOK>>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
 <TELL "Score: " N ,SCORE " of " N ,SCORE-MAX " points, in " N ,MOVES>
 <COND (<1? ,MOVES> <TELL " move.">) (T <TELL " moves.">)>
 <CRLF>
 <TELL "Rank: " <GET ,RANKINGS <+ </ ,SCORE 25> 1>> "." CR>
 ,SCORE>
<ROUTINE V-USE () <MSG-THEME>>
<ROUTINE V-BW-TURN () <MSG-THEME>>
<ROUTINE V-BW-PULL () <MSG-THEME>>

<ROUTINE RPG-EXPORT-SHEET ("AUX" NAME)
 <COND (<NOT ,RPG-STARTED> <RFALSE>)>
 <COND (<NAMED?> <PRINT-NAME>) (T <RPG-PRESET-TITLE ,RPG-PRESET-INDEX>)>
 <SET NAME <TAKE-OUTPUT>>
 <RPG-PRESET-TITLE ,RPG-PRESET-INDEX>
 <SHEET-IDENTITY .NAME <TAKE-OUTPUT>>
 <RTRUE>>
