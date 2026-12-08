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
       (T <TELL "Wähle zuerst einen Charakter." CR>)>>

<ROUTINE V-RPG-DIAGNOSE ()
 <COND (<NOT ,CLOCK-PAUSED> <SETG CLOCK-WAIT T>)>
 <V-RPG-STATUS>>

<SYNTAX STATUS = V-RPG-CHARACTER>
<SYNONYM STATUS STAT STATS>

<ROUTINE V-RPG-CHARACTER ()
 <COND (<NOT ,CLOCK-PAUSED> <SETG CLOCK-WAIT T>)>
 <COND (<NOT <BECAME? ,HERO>> <TELL "Wähle zuerst einen Charakter." CR>)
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

<ROUTINE NAME-PROMPT () <TELL "Gib deinen Heldennamen ein (bis zu 32 einfache Buchstaben, Ziffern oder Satzzeichen)." CR>>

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
<SYNONYM CHOOSE SELECT WÄHLE WAEHLE>
<SYNTAX FOCUS OBJECT = V-RPG-POWER>

<SYNTAX NAME OBJECT = V-RPG-NAME>
<SYNTAX DIAGNOSE = V-RPG-DIAGNOSE>
<SYNONYM DIAGNOSE CHECKUP>
<SYNTAX HINT = V-HINTS>
<SYNONYM HINT HINTS HELP TIPP TIPPS HILFE>

<GLOBAL HINT-KEY 0>
<GLOBAL HINT-LEVEL 0>

<ROUTINE SHOW-HINT (KEY ATTENTION DIRECTION ACTION COMMAND)
    <COND (<EQUAL? ,HINT-KEY .KEY>
           <COND (<L? ,HINT-LEVEL 4>
                  <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>)
          (T
           <SETG HINT-KEY .KEY>
           <SETG HINT-LEVEL 1>)>
    <COND (<EQUAL? ,HINT-LEVEL 1> <TELL .ATTENTION CR>)
          (<EQUAL? ,HINT-LEVEL 2> <TELL .DIRECTION CR>)
          (<EQUAL? ,HINT-LEVEL 3> <TELL .ACTION CR>)
          (T <TELL .COMMAND CR>)>
    <RTRUE>>

<ROUTINE V-HINTS ()
    <COND (<NOT ,BW-SHIELD>
           <SHOW-HINT 1
              "Der Weg ins Lager wird beschossen."
              "Auf dem Plateau fiel etwas aus dem Wrack."
              "Nimm die Kupferspule und stecke sie in das Schildrelais am Kamm."
              "NIMM SPULE dann LEG SPULE IN RELAIS">)
          (<NOT ,EVACUATED>
           <SHOW-HINT 2
              "Menschen sitzen in einem Boot fest, das von der Brücke hängt."
              "Neben dem Seil gibt es eine Handwinde."
              "Zieh die Winde, um das Boot sicher heraufzuziehen."
              "ZIEH WINDE">)
          (<NOT ,BW-EVAC-ROUTE>
           <COND (<NOT ,BW-PASSENGERS-READ>
                  <SHOW-HINT 3
                     "Die geretteten Passagiere brauchen einen Ort, wohin sie gehen können."
                     "Der Versandhof liegt nördlich der Reparaturwerkstatt."
                     "Lies die Fahrgasttafel, um Namen für das Dorf zu registrieren."
                     "LIES FAHRGASTTAFEL">)
                 (<NOT ,BW-SURVEY-READ>
                  <SHOW-HINT 4
                     "Zwei Routen führen vom Dorf weg, aber du kennst den Unterschied nicht."
                     "Die Vermessungsstation liegt nördlich jenseits der trockenen Kreuzung."
                     "Lege die Gangway nieder und lies die Vermessungskarte."
                     "SCHIEB GANGWAY dann LIES VERMESSUNGSKARTE">)
                 (<NOT ,BW-SIGNAL-PINNED>
                  <SHOW-HINT 5
                     "Die Torhauslever haben nichts anzuzeigen."
                     "Eine Signalflagge ist im Leuchtraketen-Spind auf der Klippe gespeichert."
                     "Nimm die Flagge nördlich durch die Klippe und den Signalboden, dann befestige sie am Mast."
                     "ÖFFNE LEUCHTRAKETEN-SPIND; NIMM SIGNALFLAGGE; LEG SIGNALFLAGGE IN SIGNALMAST">)
                 (<NOT ,BW-SIGNAL-ROUTE>
                  <SHOW-HINT 6
                     "Die Besatzung wartet auf eine Richtungsanweisung."
                     "Das Torhaus hat zwei Hebel: Kamm und Kanal."
                     "Zieh den Hebel für welche Route du bevorzugst."
                     "ZIEH KAMMHEBEL oder ZIEH KANALHEBEL">)
                 (<NOT ,BW-RATIONS-READY>
                  <SHOW-HINT 7
                     "Die Familien brauchen Essen für den Übergang."
                     "Die Dorfgemeinschaft, Kornkammer und der Versammlungsraum liegen nördlich des Dorfes."
                     "Ordne Familien auf der Tafel zu, fülle Getreidesäcke, dann öffne die Rationentruhe."
                     "LIES FAMILIENTAFEL; ZIEH GETREIDESCHAUFEL; ÖFFNE RATIONENTRUHE">)
                 (T <SHOW-HINT 8
                     "Alle müssen erfasst sein."
                     "Der Musterungshof und das Empfangshaus liegen am nördlichen Ende der Route."
                     "Lies die Musterungsrolle, dann öffne das Empfangstor."
                     "LIES MUSTERUNGSROLLE dann ÖFFNE EMPFANGSTOR">)>)
          (<AND <NOT ,BW-ALIGNED> <NOT ,BW-CHARGED>>
           <SHOW-HINT 9
              "Dooms Webstuhl hält die letzte Tür geschlossen."
              "Zwei Zeichnungen am Webstuhl zeigen, wie man ihn befreit."
              "Richte entweder den Marktspiegel aus oder steck die Energiezelle in die Notsteckdose."
              "UNTERSUCHE SPIEGEL dann DREH SPIEGEL, oder LEG ZELLE IN STECKDOSE">)
          (<NOT ,BW-WON>
           <SHOW-HINT 10
              "Der Webstuhl ist bereit angehalten zu werden."
              "Die Turmtreppe führt vom Markt zum Webstuhl."
              "Benutze den Webstuhl mit deiner Kraft oder der vorbereiteten Methode."
              "BENUTZ WEBSTUHL oder FOKUSSIERE WEBSTUHL">)
          (T <TELL "Es gibt nichts mehr herauszufinden." CR>)>>

<ROUTINE STATUS-PROFILE () <TELL "Profil: ">>

<ROUTINE SAY-NO-TARGET () <TELL "Das ist kein Ziel." CR>>
<ROUTINE SAY-NO-RESCUE () <TELL "Niemand braucht dort Rettung." CR>>
<ROUTINE SAY-NO-CONTROL () <TELL "Das ist kein Steuerungssystem." CR>>
<ROUTINE SAY-NO-PROFILE () <TELL "Das ist kein Profil." CR>>
<ROUTINE SAY-NO-POWER () <TELL "Das hilft nicht." CR>>
<ROUTINE SAY-NO-NAME () <TELL "Das hat keinen Namen zu vergeben." CR>>

;"Adventure state and action handlers."
<GLOBAL BW-SPIDER <LTABLE 0>>
<GLOBAL BW-STORM <LTABLE 0>>
<GLOBAL BW-IRON <LTABLE 0>>
<SETG RPG-PRESETS <LTABLE <TABLE "spider-man" BW-SPIDER>
                         <TABLE "storm" BW-STORM>
                         <TABLE "iron-man" BW-IRON>>>
<GLOBAL SCORE-MAX 100>
<GLOBAL RANKINGS
    <LTABLE "Verlorener Wanderer"
         "Überlebender der Arena"
         "Schildträger"
         "Kriegsmarschall"
         "Hüter der letzten Tür">>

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
               <COND (,BW-MIRROR-SEEN <SETG BW-ALIGNED T> <SCORE-UPD 3> <MSG-MIRROR-SET>)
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
        <SETG BW-CHARGED T> <SCORE-UPD 3> <REMOVE ,CELL> <MSG-SOCKET-SET>)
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
        (<VERB? BW-REFUSE>
         <COND (<NOT ,BW-OFFER-SEEN> <MSG-BW-OFFER-FIRST>)
               (,BW-OFFER-REFUSED <MSG-BW-ALREADY-REFUSED>)
               (T <SETG BW-OFFER-REFUSED T> <MSG-BW-REFUSED>)> <RTRUE>)>)>>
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
               (<NOT ,BW-RETURN-READY>
                <TELL "Der Konverter könnte Energie zurückschicken, aber der Rückführkreis ist noch nicht bereit." CR>)
               (T <SETG BW-WON 3>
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
               <COND (<NOT ,BW-PASSENGERS-READ> <SCORE-UPD 2>)>
               <SETG BW-PASSENGERS-READ T>
               <TELL "Alle Ruderbootpassagiere stehen auf der Tafel. Eine von ihnen, Ren, hat darum gebeten, bei ihrem Großvater zu bleiben. Schreib ihre Namen für das Dorf ab. Der Kamm ist zu Fuß schneller. Die Kanalfähre kann Menschen befördern, die Rast brauchen." CR>)
              (T <TELL "Hier ist Platz für die Leute vom Rettungsboot. Bring sie ans Ufer und ihre Namen können hier eingetragen werden." CR>)>)>>

<ROUTINE BWX-WATER-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Das Wasserrad speist den Kanal. Seine Schaufeln sind trocken oberhalb einer Niedrigwassermarke." CR>)
       (<VERB? MOVE PUSH TURN BW-TURN USE>
        <COND (,BW-CISTERN-SET <TELL "Das Rad ist geöffnet verriegelt. Wasser fließt noch zum Kanal." CR>)
              (T <SETG BW-CISTERN-SET T>
                 <SCORE-UPD 3>
                 <TELL "Wasser steigt über die alte Gezeitenmarke und ergießt sich in den Kanal. Weit unten erhebt sich eine Fähre aus dem Schlamm." CR>)>)>>

<ROUTINE BWX-PLANK-F ()
 <COND (<VERB? EXAMINE>
        <COND (,BW-PLANK-DOWN <TELL "Die Gangway liegt eben über der Lücke." CR>)
              (T <TELL "Die Gangway ruht auf einem Drehpunkt, ihr fernes Ende hängt über der Lücke." CR>)>)
       (<VERB? PUSH MOVE BW-PULL BW-TURN USE>
        <COND (,BW-PLANK-DOWN <TELL "Die Gangway liegt bereits unten." CR>)
              (T <SETG BW-PLANK-DOWN T>
                 <SCORE-UPD 3>
                 <TELL "Die Gangway kippt und liegt auf dem fernen Stein auf. Die Vermessungsstation liegt nördlich." CR>)>)>>

<ROUTINE BWX-SURVEY-F ()
 <COND (<VERB? READ EXAMINE>
        <COND (<NOT ,BW-SURVEY-READ> <SCORE-UPD 2>)>
        <SETG BW-SURVEY-READ T>
        <TELL "Die Vermessungskarte hat zwei Linien. Der blaue Kammpfad dient Menschen, die im Wind gehen können. Der bernsteinfarbene Kanalpfad erlaubt ihnen zu fahren, aber seine Fähre liegt zu tief, bis die Zisterne sich füllt. Das Torhaussignal sagt der Besatzung, welche Linie sie bedienen soll." CR>)>>

<ROUTINE BWX-VANE-F ()
 <COND (<VERB? READ EXAMINE>
        <COND (<NOT ,BW-VANE-READ> <SCORE-UPD 2>)>
        <SETG BW-VANE-READ T>
        <TELL "Die Wetterfahne senkt sich, wenn die Böen von unten kommen. Der Windschutz am Mühlenweg sollte ins Tal zeigen, damit die Kammüberquerung ruhig bleibt." CR>)>>

<ROUTINE BWX-FLARE-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
        <COND (<FSET? ,BWX-FLARE-LOCKER ,OPENBIT>
               <TELL "Der Spind ist offen. Suche nach einer Flagge mit einer Schlaufe zum Befestigen an " THE ,BWX-SIGNAL-MAST ,PERIOD>)
              (T <TELL "Der Leuchtraketen-Spind hat einen losen Deckel. Du kannst ihn von Hand öffnen." CR>)>)
       (<VERB? OPEN>
        <FSET ,BWX-FLARE-LOCKER ,OPENBIT>
        <COND (<IN? ,BWX-SIGNAL-FLAG ,BWX-FLARE-LOCKER>
               <TELL "Im Spind liegt eine gefaltete Signalflagge." CR>)
              (T <TELL "Die Signalflagge ist nicht im Spind." CR>)>)>>

<ROUTINE BWX-FLAG-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Eine Seite ist blau, die andere bernsteinfarben. Eine genähte Schlaufe passt an " THE ,BWX-SIGNAL-MAST ,PERIOD>)>>

<ROUTINE BWX-MAST-F ()
 <COND (<AND <VERB? PUT PUT-ON BW-FIT> <EQUAL? ,PRSO ,BWX-SIGNAL-FLAG> <EQUAL? ,PRSI ,BWX-SIGNAL-MAST>>
        <COND (,BW-SIGNAL-PINNED <TELL "Die Flagge ist bereits befestigt." CR>)
              (<IN? ,BWX-SIGNAL-FLAG ,WINNER>
               <SETG BW-SIGNAL-PINNED T>
               <SCORE-UPD 3>
               <REMOVE ,BWX-SIGNAL-FLAG>
               <TELL "Die Schlaufe greift ein. Vom Torhaus aus kannst du jede Seite derselben Flagge hochklappen." CR>)
              (T <TELL "Du musst die Signalflagge in der Hand haben." CR>)>)
       (<VERB? EXAMINE LOOK-INSIDE>
        <COND (,BW-SIGNAL-PINNED <TELL "Die Flagge ist befestigt. Die beiden Hebel im Torhaus entscheiden, welche Seite die Besatzung sieht." CR>)
              (T <TELL "Es gibt eine leere Halterung. Leg die Signalflagge in " THE ,BWX-SIGNAL-MAST ,PERIOD>)>)>>

<ROUTINE BWX-ROUTE-LEVER-F ("AUX" ROUTE)
 <SET ROUTE <COND (<EQUAL? ,PRSO ,BWX-RIDGE-LEVER> 1) (T 2)>>
 <COND (<VERB? EXAMINE>
        <COND (<EQUAL? .ROUTE 1>
               <TELL "Der Kammhebel ist mit MÜHLENWEG in blauen Buchstaben gestempelt." CR>)
              (T <TELL "Der Kanalhebel ist mit SCHILFPFAD in bernsteinfarbenen Buchstaben gestempelt." CR>)>)
       (<VERB? MOVE PUSH BW-PULL BW-TURN USE>
        <COND (,BW-EVAC-ROUTE <TELL "Das Empfangstor ist offen. Die Leute sind bereits auf der Route, der sie zugestimmt haben." CR>)
              (<NOT ,BW-SURVEY-READ> <TELL "Der Hebel verbindet sich mit einem Pfad unten, aber du weißt nicht, welchen er bedient." CR>)
              (<NOT ,BW-PASSENGERS-READ> <TELL "Die Besatzung hat keinen Ort, wohin sie Leute schicken kann. Noch sind keine Namen auf der Tafel." CR>)
              (<NOT ,BW-SIGNAL-PINNED> <TELL "Der Hebel zieht an einem leeren Kabel. Es ist keine Flagge am Mast." CR>)
              (<EQUAL? .ROUTE ,BW-SIGNAL-ROUTE> <TELL "Diese Route wird bereits angezeigt." CR>)
              (T <SETG BW-SIGNAL-ROUTE .ROUTE>
                 <COND (<EQUAL? .ROUTE 1>
                        <TELL "Die Flagge zeigt Blau. Die Versandbesatzung macht sich auf den Weg zum Mühlenweg jenseits der Dorfgemeinschaft. Die Lagerstufen sind unter dir offen." CR>)
                       (T <TELL "Die Flagge zeigt Bernstein. Die Versandbesatzung nimmt den Kanalpfad bei der Dorfgemeinschaft. Die Lagerstufen sind unter dir offen." CR>)>)>)>>

<ROUTINE BW-RIDGE-PATH ()
 <COND (<EQUAL? ,BW-SIGNAL-ROUTE 1> ,BWX-MILL-WALK)
       (T <TELL "Der Mühlenweg ist leer. Es wurde keine Besatzung auf diesen Weg geschickt." CR> <RFALSE>)>>

<ROUTINE BW-CANAL-PATH ()
 <COND (<EQUAL? ,BW-SIGNAL-ROUTE 2> ,BWX-REED-PATH)
       (T <TELL "Der Schilfpfad ist leer. Es wurde keine Besatzung auf diesen Weg geschickt." CR> <RFALSE>)>>

<ROUTINE BWX-FAMILY-F ()
 <COND (<VERB? READ EXAMINE>
        <COND (,BW-PASSENGERS-READ
               <SETG BW-FAMILIES-MATCHED T>
               <SCORE-UPD 3>
               <TELL "Du ordnest die Familien den Namen auf der Fahrgasttafel zu. Ren hat einen Kreis um sich und ihren Großvater gezeichnet. Du lässt ihre Namen zusammen für " THE ,BWX-MUSTER-ROLL ,PERIOD>)
              (T <TELL "Die Familientafel hat Lücken neben mehreren Namen. Die Fahrgasttafel im Versandhof sagt dir, wer vom Rettungsboot gekommen ist." CR>)>)>>

<ROUTINE BWX-SCREEN-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Windschutz dreht sich auf seinem Fuß. Eine Seite ist glatt, die andere fängt die Böen." CR>)
       (<VERB? PUSH MOVE BW-TURN USE>
        <COND (<NOT ,BW-VANE-READ>
               <TELL "Der Wind könnte jede Seite treffen. Du hast keine Ahnung, woher die Böen kommen." CR>)
              (,BW-SCREEN-SET <TELL "Der Schutz schirmt den Weg bereits ab." CR>)
              (T <SETG BW-SCREEN-SET T>
                 <SCORE-UPD 3>
                 <TELL "Du stellst den Schutz zum Tal hin. In der Stille dahinter nimmt Ren ihren Großvater beim Arm und die beiden gehen durch." CR>)>)>>

<ROUTINE BWX-FERRY-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Fährenkette läuft zu einer Anlegestelle hinunter. Ihre Glieder sind schlaff." CR>)
       (<VERB? PUSH MOVE BW-PULL USE>
        <COND (<NOT ,BW-CISTERN-SET>
               <TELL "Die Fähre gräbt sich in den Schlamm. Das Wasser ist zu niedrig, um sie zu heben." CR>)
              (,BW-FERRY-SET <TELL "Die Fähre ist bereits an der Anlegestelle vertäut." CR>)
              (T <SETG BW-FERRY-SET T>
                 <SCORE-UPD 3>
                 <TELL "Die Fähre drückt sich an die Anlegestelle. Rens Großvater setzt sich in den Bug und hält einen Platz an seiner Seite frei." CR>)>)>>

<ROUTINE BWX-GRAIN-F ()
 <COND (<VERB? EXAMINE> <TELL "Trockenes Getreide füllt einen langen Trog. Eine Schaufel liegt an einem Ende, neben einer Reihe leerer Mehlsäcke." CR>)
       (<VERB? MOVE PUSH BW-PULL USE>
        <COND (,BW-GRAIN-READY <TELL "Die Säcke für die Reise sind bereits voll." CR>)
              (T <SETG BW-GRAIN-READY T>
                 <SCORE-UPD 3>
                 <TELL "Du füllst genug Säcke für alle auf der Familientafel. Der Kornkammer-Läufer trägt sie in den Versammlungsraum." CR>)>)>>

<ROUTINE BWX-RATIONS-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Rationentruhe hat separate Päckchen für gemeinsam reisende Familien." CR>)
       (<VERB? OPEN USE>
        <COND (<NOT ,BW-GRAIN-READY> <TELL "Die Truhe ist leer. Es gibt keine Mehlsäcke zu verteilen." CR>)
              (<NOT ,BW-FAMILIES-MATCHED> <TELL "Das Getreide ist da, aber du weißt nicht, welche Familie welches Päckchen braucht." CR>)
              (,BW-RATIONS-READY <TELL "Die Päckchen sind bereits zu den Familien gegangen." CR>)
              (T <SETG BW-RATIONS-READY T>
                 <SCORE-UPD 3>
                 <FSET ,BWX-RATION-CHEST ,OPENBIT>
                 <TELL "Du öffnest die Truhe und teilst die Päckchen nach Haushalten auf. Alle, die zum Empfangstor gehen, haben Essen für den Übergang." CR>)>)>>

<ROUTINE BWX-MUSTER-F ()
 <COND (<VERB? READ EXAMINE>
        <COND (<NOT ,BW-RATIONS-READY> <TELL "Die Rolle hat Namen, aber die Reisenden haben noch kein Essen für den Übergang." CR>)
              (<EQUAL? ,BW-SIGNAL-ROUTE 1>
               <COND (,BW-SCREEN-SET <SETG BW-MUSTER-ROUTE 1>
                      <TELL "Alle sind auf der Kammliste erfasst. Das Empfangstor kann öffnen." CR>)
                     (T <TELL "Die Kammläufer warten auf den Windschutz am Mühlenweg." CR>)>)
              (<EQUAL? ,BW-SIGNAL-ROUTE 2>
               <COND (,BW-FERRY-SET <SETG BW-MUSTER-ROUTE 2>
                      <TELL "Alle sind auf der Fährliste erfasst. Das Empfangstor kann öffnen." CR>)
                     (T <TELL "Die Kanalgruppe wartet auf die Fähre am Schilfpfad." CR>)>)
              (T <TELL "Der Musterungsraum wartet auf das Torhaussignal." CR>)>)>>

<ROUTINE BWX-RECEIVE-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Empfangstor ist schweres Eisen, von dieser Seite gesichert." CR>)
       (<VERB? CLOSE>
        <COND (,BW-EVAC-ROUTE <TELL "Eine Sperre hält es für die Familien offen." CR>)
              (T <TELL "Das Empfangstor ist bereits geschlossen." CR>)>)
       (<VERB? OPEN MOVE PUSH USE>
        <COND (,BW-EVAC-ROUTE <TELL "Das Empfangstor ist offen. Die Familien warten unter Dach." CR>)
              (<NOT ,BW-MUSTER-ROUTE>
               <TELL "Das Tor ist schwer und kalt. Noch nicht alle sind erfasst." CR>)
              (<NOT <EQUAL? ,BW-MUSTER-ROUTE ,BW-SIGNAL-ROUTE>>
               <TELL "Das Tor bleibt geschlossen. Die Namen auf der Musterungsrolle gehören zu einer anderen Route als der, die das Torhaus signalisiert." CR>)
              (T <SETG BW-EVAC-ROUTE ,BW-MUSTER-ROUTE>
                 <FSET ,BWX-RECEIVING-GATE ,OPENBIT>
                 <COND (<EQUAL? ,BW-EVAC-ROUTE 1>
                        <TELL "Die Kammbesatzung bringt die letzten Läufer unter Dach. Ren tippt auf den Stiefel ihres Großvaters, um ihm zu zeigen, dass sie es geschafft haben." CR>)
                       (T <TELL "Die Fährbesatzung bringt ihre Passagiere unter Dach. Ren bringt ihren Großvater zum Lachen, indem sie ihn Kapitän nennt." CR>)>
                 <TELL "Die Leute sind bereit für einen Weg nach Hause. Nimm die Treppe hinunter zum Markt zum Webstuhl oder zum Weltschiff." CR>)>)>>

<ROUTINE BWX-DOCK-F ()
 <COND (<VERB? READ EXAMINE>
        <COND (<NOT ,BW-DOCK-READ> <SCORE-UPD 2>)>
        <SETG BW-DOCK-READ T>
        <TELL "Die Tafel warnt, dass der Konverter das Deck einmal pro Zyklus schaukelt. Drück die Brückenbremse, wenn das Deck auf deiner Seite sinkt. Eine Rückkehrkarte im Kartengewölbe zeigt, wohin Energie gehen kann." CR>)>>

<ROUTINE BWX-BRAKE-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Brückenbremse hat einen Zahn, der das Gewicht des Decks tragen muss. Das Deck hebt und senkt sich in einem langsamen Zyklus." CR>)
       (<VERB? PUSH MOVE BW-TURN USE>
        <COND (<NOT ,BW-DOCK-READ> <TELL "Das Deck hebt sich unter der Bremse. Du weißt nicht, wann es sinkt." CR>)
              (,BW-BRAKE-SET <TELL "Die Bremse hält das Deck eben." CR>)
              (T <SETG BW-BRAKE-SET T>
                 <SCORE-UPD 3>
                 <TELL "Du wartest auf das Senken. Die Bremse nimmt das Gewicht des Decks auf, und der Weg nördlich zum Frachtraum kommt auf gleiches Niveau." CR>)>)>>

<ROUTINE BWX-DRAWER-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Diagramm auf der Frachtschublade zeigt einen Schunt, der zwei Kontakte überbrückt. Die Schublade kann ganz herausgezogen werden." CR>)
       (<VERB? OPEN>
        <FSET ,BWX-CARGO-DRAWER ,OPENBIT>
        <COND (<IN? ,BWX-BRASS-SHUNT ,BWX-CARGO-DRAWER>
               <TELL "Ein Messing-Schunt sitzt in einem Ausschnitt der Schublade." CR>)
              (T <TELL "Der Ausschnitt des Schunts ist leer." CR>)>)>>

<ROUTINE BWX-SHUNT-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Schunt verbindet zwei Kontakte genau in der Breite der Lücke in " THE ,BWX-BALLAST-SOCKET ,PERIOD>)>>

<ROUTINE BWX-CHART-F ()
 <COND (<VERB? READ EXAMINE>
        <SETG BW-RETURN-CHART-READ T>
        <TELL "Zwei Leitungen führen zurück nach Kampfwelt. Beide können Energie zurücksenden, aber nur die, die eine aktive Antwort empfängt, ist sicher. Horch am Echogitter, um zu hören, welche Route die Menschen benutzen." CR>)>>

<ROUTINE BWX-GRILLE-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (<NOT ,BW-EVAC-ROUTE> <TELL "Das Gitter wiederholt deine Schritte. Es wird eine Antwort weiterleiten, wenn das Empfangstor offen ist und die Leute in Sicherheit sind." CR>)
              (T <SETG BW-ECHO-HEARD T>
                 <SCORE-UPD 3>
                 <COND (,BW-KLAW-FREE <TELL "Klaw tippt eine Note neben dem offenen Prisma. Eine Antwort kommt durch das Gitter. ">)>
                 <COND (<EQUAL? ,BW-EVAC-ROUTE 1>
                        <TELL "Drei lebhafte Schritte antworten vom Kamm. Das ist die Leitung, die das aktive Signal trägt." CR>)
                       (T <TELL "Zwei bedächtige Schläge antworten von der Kanalfähre. Das ist die Leitung, die das aktive Signal trägt." CR>)>)>)>>

<ROUTINE BWX-BALLAST-F ()
 <COND (<AND <VERB? PUT PUT-ON BW-FIT> <EQUAL? ,PRSO ,BWX-BRASS-SHUNT> <EQUAL? ,PRSI ,BWX-BALLAST-SOCKET>>
        <COND (,BW-BALLAST-LINKED <TELL "Der Ballastkreis ist bereits verbunden." CR>)
              (<IN? ,BWX-BRASS-SHUNT ,WINNER>
               <SETG BW-BALLAST-LINKED T>
               <SCORE-UPD 3>
               <REMOVE ,BWX-BRASS-SHUNT>
               <TELL "Der Schunt überbrückt die Lücke. Die helle Linie führt weiter nördlich zur Rückkehrstation." CR>)
              (T <TELL "Halte den Messing-Schunt in der Hand, bevor du ihn einsteckst." CR>)>)
       (<VERB? EXAMINE LOOK-INSIDE>
        <COND (,BW-BALLAST-LINKED <TELL "Im verbundenen Anschluss leuchtet ein gleichmäßiges Licht." CR>)
              (T <TELL "Eine Lücke unterbricht den Rückführkreis. Zwei Kontakte warten auf eine Brücke." CR>)>)>>

<ROUTINE BWX-DIAL-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Zifferblatt hat zwei Positionen. Ein verblasstes Etikett steht VERBINDE MIT AKTIVER LEITUNG." CR>)
       (<VERB? TURN BW-TURN MOVE USE>
        <COND (,BW-RETURN-READY <TELL "Das Zifferblatt ist bereits auf die aktive Leitung eingestellt." CR>)
              (<NOT ,BW-RETURN-CHART-READ> <TELL "Das Zifferblatt klickt zwischen zwei Positionen, aber du weißt nicht, welche Leitung sicher ist." CR>)
              (<NOT ,BW-BALLAST-LINKED> <TELL "Das Zifferblatt hat keinen Strom. Der Rückführkreis ist irgendwo hinter dir unterbrochen." CR>)
              (<NOT ,BW-ECHO-HEARD> <TELL "Das Zifferblatt ist aktiv, aber du weißt nicht, welche Leitung die Menschen benutzen." CR>)
              (T <SETG BW-RETURN-READY T>
                 <COND (<EQUAL? ,BW-EVAC-ROUTE 1> <TELL "Du verbindest den Konverter mit der aktiven Kammleitung." CR>)
                       (T <TELL "Du verbindest den Konverter mit der aktiven Kanalleitung." CR>)>
                 <TELL "Der Konverter liegt durch den westlichen Durchgang." CR>)>)>>

<ROUTINE MSG-BW-EVACUATION-BLOCK ()
 <COND (<NOT ,BW-SIGNAL-ROUTE>
        <TELL "Die Tür jetzt zu öffnen würde die Familien zerstreuen. Sie brauchen zuerst eine Route und eine Besatzung." CR>)
       (T <TELL "Die Versandbesatzung arbeitet, aber die Familien sind noch auf den Wegen. Sie sind noch nicht in Sicherheit." CR>)>>

<ROUTINE MSG-BW-EVACUATION-END ()
 <COND (<EQUAL? ,BW-EVAC-ROUTE 1>
        <TELL "Die Kammläufer gehen paarweise durch. Ren wartet, bis ihr Großvater übertritt, dann folgt sie ihm mit ihren zwei Rucksäcken." CR>)
       (<EQUAL? ,BW-EVAC-ROUTE 2>
        <TELL "Die Fährbesatzung kommt gemeinsam durch. Ren bringt den Kettenhaken zu seinem Besitzer zurück, bevor sie ihren Großvater an der Tür trifft." CR>)>>

<ROUTINE BWX-CHOICES ()
 <COND (<AND ,BW-SIGNAL-ROUTE <EQUAL? ,HERE ,CAMP>>
        <CHOICE "bw.camp.gatehouse" "Erklimme die Torhausstufen" "up" ,CHOICE-INVESTIGATE 88>)
       (<EQUAL? ,HERE ,MARKET>
        <CHOICE "bw.market.receiving" "Steige zum Empfangshaus hinauf" "up" ,CHOICE-INVESTIGATE 80>)
       (<EQUAL? ,HERE ,WORKSHOP>
        <CHOICE "bw.shop.dispatch" "Geh zum Versandhof" "north" ,CHOICE-PROGRESS 97>)
       (<EQUAL? ,HERE ,VILLAGE>
        <CHOICE "bw.village.commons" "Geh zur Dorfgemeinschaft" "north" ,CHOICE-PROGRESS 96>)
       (<EQUAL? ,HERE ,BW-WORLDSHIP>
        <CHOICE "bw.ship.dock" "Erforsche den Rückführkreis vom Kai" "east" ,CHOICE-PROGRESS 92>)
       (<EQUAL? ,HERE ,BW-CONVERTER>
        <CHOICE "bw.converter.station" "Überprüfe die Rückkehrstation" "east" ,CHOICE-INVESTIGATE 90>)
       (<EQUAL? ,HERE ,BWX-DISPATCH-YARD>
        <COND (<NOT ,BW-PASSENGERS-READ>
               <CHOICE "bw.dispatch.names" "Schreib die Namen der geretteten Passagiere ab" "lies fahrgasttafel" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.dispatch.cistern" "Geh zur Regenzisterne" "north" ,CHOICE-PROGRESS 91>
        <CHOICE "bw.dispatch.shop" "Kehre zur Reparaturwerkstatt zurück" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-RAIN-CISTERN>
        <COND (<NOT ,BW-CISTERN-SET>
               <CHOICE "bw.cistern.water" "Hebe das Wasser für die Fähre an" "dreh wasserrad" ,CHOICE-INTERACT 100>)>
        <CHOICE "bw.cistern.crossing" "Geh zur trockenen Kreuzung" "north" ,CHOICE-PROGRESS 91>
        <CHOICE "bw.cistern.dispatch" "Geh zurück zum Versand" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-DRY-CROSSING>
        <COND (,BW-PLANK-DOWN <CHOICE "bw.crossing.survey" "Überquere zur Vermessungsstation" "north" ,CHOICE-PROGRESS 100>)
              (T <CHOICE "bw.crossing.plank" "Lege die Gangway nieder" "schieb gangway" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.crossing.cistern" "Geh zurück zur Zisterne" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-SURVEY-STATION>
        <COND (<NOT ,BW-SURVEY-READ>
               <CHOICE "bw.survey.chart" "Lies, wie sich die zwei Routen unterscheiden" "lies vermessungskarte" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.survey.bluff" "Erklimme die Leuchtfeuer-Klippe" "north" ,CHOICE-PROGRESS 91>
        <CHOICE "bw.survey.crossing" "Geh zurück zur Kreuzung" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-BEACON-BLUFF>
        <COND (<NOT ,BW-VANE-READ>
               <CHOICE "bw.bluff.wind" "Finde heraus, woher die Böen kommen" "untersuche wetterfahne" ,CHOICE-INVESTIGATE 100>)>
        <CHOICE "bw.bluff.flare" "Erklimme den Leuchtraketen-Hof" "north" ,CHOICE-PROGRESS 91>
        <CHOICE "bw.bluff.survey" "Geh zurück zur Vermessungsstation" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-FLARE-COURT>
        <COND (<NOT <FSET? ,BWX-FLARE-LOCKER ,OPENBIT>>
               <CHOICE "bw.flare.open" "Öffne den Leuchtraketen-Spind" "öffne leuchtraketen-spind" ,CHOICE-PROGRESS 100>)
              (<IN? ,BWX-SIGNAL-FLAG ,BWX-FLARE-LOCKER>
               <CHOICE "bw.flare.take" "Nimm die zweiseitige Flagge" "nimm signalflagge" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.flare.loft" "Geh zum Signalboden" "north" ,CHOICE-PROGRESS 91>
        <CHOICE "bw.flare.bluff" "Geh zurück zur Leuchtfeuer-Klippe" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-SIGNAL-LOFT>
        <COND (<AND <NOT ,BW-SIGNAL-PINNED> <IN? ,BWX-SIGNAL-FLAG ,WINNER>>
               <CHOICE "bw.loft.fit" "Befestige die Flagge am Mast" "leg signalflagge in signalmast" ,CHOICE-PROGRESS 100>)
              (<NOT ,BW-SIGNAL-PINNED>
               <CHOICE "bw.loft.mast" "Finde heraus, was zum Mast passt" "untersuche signalmast" ,CHOICE-INVESTIGATE 99>)>
        <CHOICE "bw.loft.gatehouse" "Geh zu den Torhauslever" "north" ,CHOICE-PROGRESS 91>
        <CHOICE "bw.loft.flare" "Geh zurück zum Leuchtraketen-Hof" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-GATEHOUSE>
        <COND (<AND <NOT ,BW-EVAC-ROUTE> ,BW-PASSENGERS-READ ,BW-SURVEY-READ ,BW-SIGNAL-PINNED>
               <COND (<NOT <EQUAL? ,BW-SIGNAL-ROUTE 1>>
                      <CHOICE "bw.gatehouse.ridge" "Schick die Besatzung zum Kamm zum Wandern" "zieh kammhebel" ,CHOICE-PROGRESS 98>)>
               <COND (<NOT <EQUAL? ,BW-SIGNAL-ROUTE 2>>
                      <CHOICE "bw.gatehouse.canal" "Schick die Besatzung zum Kanal für eine Fähre" "zieh kanalhebel" ,CHOICE-PROGRESS 97>)>)>
        <COND (,BW-SIGNAL-ROUTE
               <CHOICE "bw.gatehouse.camp" "Nimm die Stufen hinunter ins Lager" "down" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.gatehouse.loft" "Geh zurück zum Signalboden" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-COMMONS>
        <COND (<NOT ,BW-FAMILIES-MATCHED>
               <CHOICE "bw.commons.names" "Ordne die Familien der Passagierliste zu" "lies familientafel" ,CHOICE-PROGRESS 100>)>
        <COND (<EQUAL? ,BW-SIGNAL-ROUTE 1>
               <CHOICE "bw.commons.ridge" "Folge dem blauen Signal zum Mühlenweg" "north" ,CHOICE-PROGRESS 98>)
              (<EQUAL? ,BW-SIGNAL-ROUTE 2>
               <CHOICE "bw.commons.canal" "Folge dem bernsteinfarbenen Signal zum Schilfpfad" "east" ,CHOICE-PROGRESS 98>)>
        <CHOICE "bw.commons.village" "Geh zurück zum Dorf" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-MILL-WALK>
        <COND (<NOT ,BW-SCREEN-SET>
               <CHOICE "bw.walk.screen" "Versuche, den Windschutz einzustellen" "schieb windschutz" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.walk.granary" "Geh östlich zur Kornkammer" "east" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.walk.commons" "Geh zurück zur Dorfgemeinschaft" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-REED-PATH>
        <COND (<NOT ,BW-FERRY-SET>
               <CHOICE "bw.reeds.chain" "Bring die Fähre durch ihre Kette heran" "zieh faehrenkette" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.reeds.granary" "Geh nördlich zur Kornkammer" "north" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.reeds.commons" "Geh zurück zur Dorfgemeinschaft" "west" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-GRANARY>
        <COND (<NOT ,BW-GRAIN-READY>
               <CHOICE "bw.granary.sacks" "Fülle Mehlsäcke für den Übergang" "zieh getreideschaufel" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.granary.assembly" "Geh nördlich zum Versammlungsraum" "north" ,CHOICE-PROGRESS 93>
        <COND (<EQUAL? ,BW-SIGNAL-ROUTE 1>
               <CHOICE "bw.granary.walk" "Geh zurück zum Mühlenweg" "west" ,CHOICE-RETURN 82>)
              (<EQUAL? ,BW-SIGNAL-ROUTE 2>
               <CHOICE "bw.granary.reeds" "Geh zurück zum Schilfpfad" "south" ,CHOICE-RETURN 82>)>)
       (<EQUAL? ,HERE ,BWX-ASSEMBLY-ROOM>
        <COND (<NOT ,BW-RATIONS-READY>
               <CHOICE "bw.assembly.rations" "Versuche, die Rationen der Familien auszuteilen" "öffne rationentruhe" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.assembly.muster" "Geh zum Musterungshof" "north" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.assembly.granary" "Geh zurück zur Kornkammer" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-MUSTER-COURT>
        <COND (<NOT ,BW-EVAC-ROUTE>
               <CHOICE "bw.muster.roll" "Prüfe, wer es in Sicherheit geschafft hat" "lies musterungsrolle" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.muster.receiving" "Geh zum Empfangshaus" "east" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.muster.assembly" "Geh zurück zum Versammlungsraum" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-RECEIVING-HOUSE>
        <COND (<NOT ,BW-EVAC-ROUTE>
               <CHOICE "bw.receiving.gate" "Versuche, das Empfangstor zu öffnen" "öffne empfangstor" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.receiving.market" "Nimm die Treppe hinunter zum Markt" "down" ,CHOICE-PROGRESS 94>
        <CHOICE "bw.receiving.muster" "Geh zurück zum Musterungshof" "west" ,CHOICE-RETURN 92>)
       (<EQUAL? ,HERE ,BWX-DOCK-LANDING>
        <COND (<NOT ,BW-DOCK-READ>
               <CHOICE "bw.dock.slate" "Lies die Warnung auf der Kai-Tafel" "lies kai-tafel" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.dock.walk" "Geh zum Gegengewichtsweg" "north" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.dock.gallery" "Kehre zur Klangkammer zurück" "west" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-COUNTERWEIGHT-WALK>
        <COND (,BW-BRAKE-SET <CHOICE "bw.counterweight.hold" "Überquere zum Frachtraum" "north" ,CHOICE-PROGRESS 100>)
              (T <CHOICE "bw.counterweight.brake" "Versuche, das bewegliche Deck zu sichern" "schieb brueckenbremse" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.counterweight.dock" "Geh zurück zur Kai-Anlegestelle" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-CARGO-HOLD>
        <COND (<NOT <FSET? ,BWX-CARGO-DRAWER ,OPENBIT>>
               <CHOICE "bw.cargo.drawer" "Öffne die Frachtschublade" "öffne frachtschublade" ,CHOICE-PROGRESS 100>)
              (<IN? ,BWX-BRASS-SHUNT ,BWX-CARGO-DRAWER>
               <CHOICE "bw.cargo.shunt" "Nimm den Messing-Verbinder" "nimm messing-schunt" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.cargo.maps" "Geh zum Kartengewölbe" "north" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.cargo.walk" "Geh zurück zum Gegengewichtsweg" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-MAP-VAULT>
        <COND (<NOT ,BW-RETURN-CHART-READ>
               <CHOICE "bw.maps.chart" "Lies, wie Energie zum Planeten zurückkehren kann" "lies rueckkehrkarte" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.maps.echo" "Geh zur Echohalle" "north" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.maps.cargo" "Geh zurück zum Frachtraum" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-ECHO-HALL>
        <COND (<NOT ,BW-ECHO-HEARD>
               <CHOICE "bw.echo.listen" "Horch auf eine Antwort von der Empfangsbesatzung" "horch auf echogitter" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.echo.ballast" "Geh zum Ballastgang" "north" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.echo.maps" "Geh zurück zum Kartengewölbe" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-BALLAST-WALK>
        <COND (<AND <NOT ,BW-BALLAST-LINKED> <IN? ,BWX-BRASS-SHUNT ,WINNER>>
               <CHOICE "bw.ballast.fit" "Verbinde die zwei Kontakte mit dem Schunt" "steck messing-schunt in ballast-steckdose" ,CHOICE-PROGRESS 100>)
              (<NOT ,BW-BALLAST-LINKED>
               <CHOICE "bw.ballast.socket" "Untersuche die Lücke im Rückführkreis" "untersuche ballast-steckdose" ,CHOICE-INVESTIGATE 98>)>
        <CHOICE "bw.ballast.station" "Geh zur Rückkehrstation" "north" ,CHOICE-PROGRESS 93>
        <CHOICE "bw.ballast.echo" "Geh zurück zur Echohalle" "south" ,CHOICE-RETURN 82>)
       (<EQUAL? ,HERE ,BWX-RETURN-STATION>
        <COND (<NOT ,BW-RETURN-READY>
               <CHOICE "bw.station.dial" "Versuche, das Zifferblatt auf die aktive Rückführleitung einzustellen" "dreh rueckkehrzifferblatt" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.station.converter" "Geh westlich zum Konverterraum" "west" ,CHOICE-PROGRESS 93>
        <COND (,BW-BRAKE-SET
               <CHOICE "bw.station.ballast" "Geh zurück zum Ballastgang" "south" ,CHOICE-RETURN 82>)>)>
 <COND (<AND <NOT ,BW-SIGNAL-PINNED> <IN? ,BWX-SIGNAL-FLAG ,HERE>>
        <CHOICE "bw.flag.retake" "Heb die Signalflagge wieder auf" "nimm signalflagge" ,CHOICE-PROGRESS 100>)>
 <COND (<AND <NOT ,BW-BALLAST-LINKED> <IN? ,BWX-BRASS-SHUNT ,HERE>>
        <CHOICE "bw.shunt.retake" "Heb den Messing-Schunt wieder auf" "nimm messing-schunt" ,CHOICE-PROGRESS 100>)>>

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
 <COND (<VERB? EXAMINE> <TELL "Der untere Stift ist zu einem hellen Halbmond abgenutzt. Die Tür ist weg; ihr Scharnier bewegt sich noch, wenn die Unterkünfte atmen." CR>)
       (<VERB? PUSH MOVE> <TELL "Das Scharnier dreht sich einen halben Zoll. Irgendwo darunter antwortet Wasser auf das Klicken." CR>)
       (<VERB? TAKE> <TELL "Es ist fest an Ort und Stelle." CR>)>>

<ROUTINE BWD-NAILS-F ()
 <COND (<VERB? EXAMINE> <TELL "Der oberste Nagel ist grün; das Wasser muss lange so hoch gestanden haben. Der nördliche Gang wurde höher gebaut als dieser." CR>)
       (<VERB? RUB> <TELL "Der höchste Nagel hat einen Draht darum. Jemand hat ein Kind lang nach der Flut an dieser Wand gemessen." CR>)
       (<VERB? TAKE> <TELL "Es ist fest an Ort und Stelle." CR>)>>

<ROUTINE BWD-SLUICE-F ()
 <COND (<VERB? EXAMINE RUB KNOCK>
        <COND (,BWD-DRAIN-LOW
               <TELL "Die blaue Kerbe markiert eine sichere Tiefe. Der Schwimmer ist darunter gefallen; die Tritte an der Überquerung sind frei." CR>)
              (<VERB? RUB KNOCK>
               <TELL "Der Schwimmer zittert, ohne zu fallen. Wasser muss tatsächlich den Entwässerungsschacht verlassen." CR>)
              (T <TELL "Eine blaue Kerbe markiert eine sichere Tiefe. Der Messingschwimmer liegt über der Kerbe. Das Pumpen des Entwässerungsschachts würde die Überquerung freimachen." CR>)>)
       (<VERB? TAKE> <TELL "Es ist fest an Ort und Stelle." CR>)>>

<ROUTINE BWD-COUNTER-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein flacher Kreis ist in den Filz geschnitten. Jemand hat hier oft genug eine heiße Tasse gestellt, um ihre Form in den Stein zu brennen." CR>)
       (<VERB? RUB> <TELL "Der Filz ist nur an den Rändern feucht. Dies wäre immer noch ein guter Ort zum Ausruhen." CR>)
       (<VERB? TAKE> <TELL "Es ist fest an Ort und Stelle." CR>)>>

<ROUTINE BWD-DRAIN-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein gebogenes Rohr führt zu einem Kanal weiter den Hang hinunter. Der Kolben ist steif vor Nichtbenutzung." CR>)
       (<VERB? PUSH MOVE USE RPG-POWER>
        <COND (,BWD-DRAIN-LOW <TELL "Im Entwässerungsschacht fließt nur noch ein Rinnsal." CR>)
              (T <SETG BWD-DRAIN-LOW T>
                 <SCORE-UPD 3>
                 <TELL "Der Kolben hustet. Wasser gleitet unter die blaue Marke und du hörst die Bretter an der Überquerung sich setzen." CR>)>)
       (<VERB? TAKE> <TELL "Es ist fest an Ort und Stelle." CR>)>>

<ROUTINE BWD-BENCH-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Rille nimmt einen feinen Faden auf. Ein Warnsignal braucht eine Note, die fein genug ist, um durch den geschlitzten Rotor zu gehen." CR>)
       (<VERB? RUB> <TELL "Ein Daumennagel greift in die Rille. Wer auch immer das getan hat, musste die Note wieder und wieder hören." CR>)
       (<VERB? TAKE> <TELL "Es ist fest an Ort und Stelle." CR>)>>

<ROUTINE BWD-MEASURE-F ()
 <COND (<VERB? EXAMINE> <TELL "Über der blauen Linie ist sicherer Tritt. Darunter ist die Überquerung zu tief, um den nächsten Tritt zu sehen. Der Entwässerungsschacht steuert dieses Wasser." CR>)
       (<VERB? RUB> <TELL "Dein Finger zeichnet eine Reihe kleiner Rillen nach: Menschen haben das Wasser hier getestet, nicht vom trockenen Ende." CR>)
       (<VERB? TAKE> <TELL "Es ist fest an Ort und Stelle." CR>)>>

<ROUTINE BWD-CABINET-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Schrank hat einen Federverschluss, kein Schloss. Etwas Kleines rasselt darin." CR>)
       (<VERB? OPEN> <COND (<FSET? ,BWD-CABINET-PROP ,OPENBIT>
               <TELL "Es ist bereits offen." CR>)
              (T <FSET ,BWD-CABINET-PROP ,OPENBIT>
                 <COND (<IN? ,BWD-REED ,BWD-CABINET-PROP> <TELL "Du fängst die Feder mit deinem Daumen. Drinnen liegt ein kleines Keramik-Schilfrohr in einer Filzrille." CR>)
                       (T <TELL "Du öffnest es. Es ist leer." CR>)>)>)
       (<VERB? TAKE> <TELL "Es ist fest an Ort und Stelle." CR>)>>

<ROUTINE BWD-TELLTALE-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Streifen hebt sich zweimal. Zwei kurze Töne bedeuteten Zuflucht, kein Befehl zu laufen. Der Rotor wurde geschnitten, um diese Warnung zu machen." CR>)
       (<VERB? LISTEN> <TELL "Klick, Klick. Es ist dasselbe Intervall wie zwei Schritte, mit reichlich Platz für einen langsameren dritten." CR>)
       (<VERB? TAKE> <TELL "Es ist fest an Ort und Stelle." CR>)>>

<ROUTINE BWD-RAG-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Stäbe schützen einen Entwässerungskanal, keine Tür. Hinter dem Gitter stößt der Kanal auf den alten Rotor." CR>)
       (<VERB? PULL BW-PULL MOVE> <TELL "Das Gitter ist von unten festgesteckt. Du richtest einen durchnässten Streifen auf, anstatt ihn den Entwässerungsschacht hinunterzuschicken." CR>)
       (<VERB? TAKE> <TELL "Es ist fest an Ort und Stelle." CR>)>>
<ROUTINE BWD-ROTOR-F ()
 <COND (<AND <VERB? PUT PUT-ON BW-FIT> <EQUAL? ,PRSI ,BWD-ROTOR-PROP>>
        <COND (<NOT <EQUAL? ,PRSO ,BWD-REED>> <TELL "Das passt nicht. Ein Rohrblatt würde in den nahen Schlitz passen. Dieser Schlitz ertönt am Ende eines Impulses; ein nackter Rotor rasselt nur." CR>)
              (<NOT <IN? ,BWD-REED ,WINNER>> <TELL "Halte es in der Hand, bevor du es einsetzt." CR>)

              (T <MOVE ,BWD-REED ,BWD-ROTOR-PROP> <TELL "Das Rohrblatt berührt beide Wände des Schlitzes. Der nächste Windstoß lässt es summen." CR>)>)
       (<AND <EQUAL? ,PRSO ,BWD-ROTOR-PROP> <VERB? EXAMINE LOOK-INSIDE>> <TELL "Ein Rohrblatt würde in den nahen Schlitz passen. Dieser Schlitz ertönt am Ende eines Impulses; ein nackter Rotor rasselt nur." CR>)
       (<AND <EQUAL? ,PRSO ,BWD-ROTOR-PROP> <VERB? OPEN USE>> <TELL "Ein Rohrblatt würde in den nahen Schlitz passen. Dieser Schlitz ertönt am Ende eines Impulses; ein nackter Rotor rasselt nur." CR>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-WIND-F ()
 <COND (<VERB? EXAMINE> <TELL "Zwei Papierlagen falten die Echos nach innen. Du kannst den Rotor von dieser Nische aus hören, ohne dass der Sturm ihn übertönt." CR>)
       (<VERB? LISTEN> <TELL "Das Geräusch in den Falten ist der Rotor, getrennt vom Rauschen des Windes." CR>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-LOOKOUT-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Kurbel lässt Wind in den Rotor. Ein Etikett lautet KAMMWARNUNG." CR>)
       (<VERB? TURN BW-TURN MOVE PUSH USE>
        <COND (,BWD-RIDGE-SENT <TELL "Die Unterkünfte unten kennen das Signal jetzt. Sie antworten mit zwei Klopfzeichen." CR>)
              (<NOT <IN? ,BWD-REED ,BWD-ROTOR-PROP>>
               <TELL "Der nackte Rotor klappert. Ohne ein Rohrblatt erzeugt er Lärm, kein Signal." CR>)
              (<NOT ,BWD-DRAIN-LOW>
               <TELL "Der Rotor summt, aber der überflutete Kanal verschluckt den Klang, bevor er irgendwo ankommt." CR>)
              (T <SETG BWD-RIDGE-SENT T>
                 <SCORE-UPD 3>
                 <TELL "Zwei kurze Töne tragen den Kamm hinunter. Für einen Moment bleibt die Antwort aus. Dann kommen sie zurück, der zweite Schlag von einer kleineren Hand gemacht." CR>)>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-CHALK-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Menschen, die Bettwäsche sammelten, schrieben Namen auf, keine Zahlen. Ren schrieb ihren Namen und den ihres Großvaters in eine Zeile." CR>)
       (<VERB? READ> <TELL "Die ersten Namen haben einen roten Faden über sich. Die Markierungen sind nach Haushalt sortiert." CR>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-WARM-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Oberseite ist zu heiß, die Seiten genau richtig. Die Markierungen in Kniehöhe stammen von Kindern, die ihre Hände wärmen." CR>)
       (<VERB? RUB> <TELL "Die Wärme dringt unter deine Fingernägel. Draußen scheint der Regen nicht ganz so laut." CR>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-TALLY-F ()
 <COND (<VERB? READ EXAMINE> <TELL "Der Zähler lautet REN + GROSSVATER: ROTER VOGEL. Jeder Haushalt hat ein Symbol neben seinem Namen." CR>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-SLEEP-F ()
 <COND (<AND <VERB? PUT PUT-ON BW-FIT> <EQUAL? ,PRSI ,BWD-SLEEP-PROP>>
        <COND (<NOT <EQUAL? ,PRSO ,BWD-TAG>> <TELL "Das passt nicht. Der Deckel schließt sich über einer ordentlichen flachen Kerbe. Ein Roter-Vogel-Etikett würde dort einrasten, ohne das Leinen zu zerreißen." CR>)
              (<NOT <IN? ,BWD-TAG ,WINNER>> <TELL "Halte es in der Hand, bevor du es einsetzt." CR>)
              (,BWD-MATCHED <TELL "Das Bettzeug dieses Haushalts ist bereits zugeordnet." CR>)
              (T <SETG BWD-MATCHED T> <SCORE-UPD 3> <MOVE ,BWD-TAG ,BWD-SLEEP-PROP> <TELL "Das Etikett rastet ein. Unter dem Griff des Korbs findest du eine Decke, die an eine kleinere genäht ist. In der Flickkapelle kann der Quiltrahmen sie zusammenhalten." CR>)>)
       (<AND <EQUAL? ,PRSO ,BWD-SLEEP-PROP> <VERB? EXAMINE LOOK-INSIDE>> <TELL "Der Deckel schließt sich über einer ordentlichen flachen Kerbe. Ein Roter-Vogel-Etikett würde dort einrasten, ohne das Leinen zu zerreißen." CR>)
       (<AND <EQUAL? ,PRSO ,BWD-SLEEP-PROP> <VERB? OPEN USE>> <TELL "Der Deckel schließt sich über einer ordentlichen flachen Kerbe. Ein Roter-Vogel-Etikett würde dort einrasten, ohne das Leinen zu zerreißen." CR>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-SILL-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Markierungen enden an Rens Kinn. Die letzte wurde hinzugefügt, während ihr Großvater nah genug saß, um das Band straff zu halten." CR>)
       (<VERB? RUB> <TELL "Jemand hat den letzten Knoten locker gelassen. Es kann noch eine weitere Markierung geben, wenn sie nach Hause kommen." CR>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-BREAD-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Klammer kann Brot mit einer Hand halten, so wie ein Nachbar eine Tür halten würde. Die Bissspuren sind klein." CR>)
       (<VERB? PUSH MOVE> <TELL "Die Klammer öffnet sich. Du lässt das Brot dort, wo die nächste Person es erreichen kann." CR>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-ROOK-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Schnur ist an der Roter-Vogel-Schlaufe abgenutzt. Familien hängten ihre Bettzeugetiketten hier auf, damit sie einen Korb mit beiden Händen tragen konnten." CR>)
       (<VERB? PULL BW-PULL MOVE> <TELL "Die Schnur springt zurück. Nur das daran befestigte Etikett sollte sich lösen." CR>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-APRON-F ()
 <COND (<VERB? EXAMINE> <TELL "Das unterste Glied hängt in der Regenrinne, damit Wasser nicht auf die Fenster trommelt. Eine Schlaufe darüber wurde mit einem krummen Drahtstück repariert." CR>)
       (<VERB? LISTEN> <TELL "Zwischen den Tropfen hörst du jemanden, der nur die Menschen zählt, die tatsächlich angekommen sind." CR>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-QUEUE-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Geländer ist an der Ecke abgenutzt, wo Familien warten. Markierungen für den nächsten Platz sind in Kreide eingeritzt, leicht zu verwischen." CR>)
       (<VERB? RUB> <TELL "Eine niedrige Kerbe ist tief genug, damit ein Kind drei Finger hineinbeugen kann." CR>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-CHAPEL-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Spitze ist stumpf, damit sie dickes Leinen nicht aufreißt. Ein Etikett auf einer losen Decke kann genäht werden, ohne das Ganze aufzutrennen." CR>)
       (<VERB? RUB> <TELL "Die Nadel wippt im Korken. Wer sie dort ließ, stellte sie dahin, wo der nächste Arbeiter sich keinen Finger stechen konnte." CR>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-QUILT-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Quiltrahmen kann die Decken eines Haushalts zusammenhalten. Er ist locker und wartet." CR>)
       (<VERB? PULL BW-PULL MOVE USE>
        <COND (,BWD-WRAPPED <TELL "Die richtigen Bündel sind gebunden. Der Raum riecht nach sauberem Leinen." CR>)
              (<NOT ,BWD-MATCHED> <TELL "Du könntest hier zwei beliebige Decken zusammenbinden, aber welche gehören zusammen?" CR>)
              (T <SETG BWD-WRAPPED T>
                 <SCORE-UPD 3>
                 <TELL "Du ziehst den losen Teil heraus. Eine größere Steppdecke faltet sich um eine kleinere, ohne deren Ecke zu verdecken. Sie können beide tragen, ohne voneinander loszulassen." CR>)>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-PLAY-F ()
 <COND (<VERB? EXAMINE> <TELL "Das überfüllte Quadrat hat einen zusätzlichen Fußabdruck. Sie müssen jemandem einen Zug gegeben haben, der zu spät erschien." CR>)
       (<VERB? RUB> <TELL "Kreide löst sich auf deiner Handfläche. Du setzt deinen eigenen kleinen Strich neben das hinzugefügte Quadrat." CR>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-RIVER-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein eiserner Haken hängt an einem Seil, das durch die Wand zur Flussüberquerung führt." CR>)
       (<VERB? PULL BW-PULL MOVE USE>
        <COND (,BWD-BEDDING-SENT <TELL "Du hörst die Träger auf dem geschützten Weg. Sie haben, was sie gekommen sind zu holen." CR>)
              (<NOT ,BWD-WRAPPED> <TELL "Niemand sollte bei diesem Regen für lose Decken herauskommen. Die Bündel sind noch nicht gebunden." CR>)
              (T <SETG BWD-BEDDING-SENT T>
                 <SCORE-UPD 3>
                 <TELL "Ein Haken antwortet deinem von flussabwärts. Jemand nimmt das Bettzeug auf. Ren hält die kleinere Ecke, während ihr Großvater das Gewicht trägt." CR>)>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-WAKE-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Geländer ist verdoppelt, wo sich eine Stelle auf dem Deck früher bewegte. Eine Besatzung, die hierher laufen musste, wollte etwas, das stehen bleibt." CR>)
       (<VERB? RUB> <TELL "Das nächste Zittern hält sich ans Deck. Das Geländer hält deine Finger ruhig." CR>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-LENS-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Pupille ist eine winzige Uhr. Sie zeichnet eine Veränderung nach der anderen auf, ob jemand zugestimmt hat oder nicht." CR>)
       (<VERB? LISTEN> <TELL "Die Pupille wippt dreimal und setzt sich zurück. Das Geräusch könnte eine Erinnerung sein, außer dass es nie atmet." CR>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-CHEST-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Umschlag hält einen leeren Streifen davon ab, sich in trockener Luft zu wölben. Es gibt eine Daumenlasche zum Öffnen." CR>)
       (<VERB? OPEN> <COND (<FSET? ,BWD-CHEST-PROP ,OPENBIT>
               <TELL "Es ist bereits geöffnet." CR>)
              (T <FSET ,BWD-CHEST-PROP ,OPENBIT>
                 <COND (<IN? ,BWD-SAMPLE ,BWD-CHEST-PROP> <TELL "Die Hülle öffnet sich entlang ihrer Naht. Ein leerer Streifen liegt flach darin." CR>)
                       (T <TELL "Du öffnest es. Es ist leer." CR>)>)>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-HALL-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein langer Schatten erscheint jedes Mal an derselben Stelle. Es ist die Länge eines einzelnen Drucks, nicht die Länge einer Stimme." CR>)
       (<VERB? RUB> <TELL "Eine Reihe identischer Hügel drückt zurück. Eine Hand am anderen Ende würde nicht genau dieselbe Markierung zweimal hinterlassen." CR>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-PRINT-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Gestell lädt eine Aufnahme einen Streifen nach dem anderen. Ein leerer Streifen geht durch das Druckbett weiter hinten, nicht hier." CR>)
       (<VERB? PUSH MOVE> <TELL "Eine leere Klammer rückt vor. Ihr Klicken ist viel lauter als das Papier, das sie nicht getragen hat." CR>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-WHISPER-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Horn dreht sich zu seiner Quelle hin, nicht in einen Raum hinaus. Seine Messinglippe ist glatt von vielen Ohren." CR>)
       (<VERB? LISTEN>
        <SETG BWD-REPEAT-HEARD T>
        <TELL "Du hältst den Atem durch zwei Impulse. Dieselbe Menge antwortet jedes Mal, genau im gleichen Takt. Niemand holt Atem am anderen Ende." CR>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-CLOAK-F ()
 <COND (<VERB? EXAMINE> <TELL "Im umgeschlagenen Aufschlag befindet sich eine reparierte Naht und ein kleiner Daumenabdruck im Staub. Es gehörte jemandem, der zurückzukommen erwartete." CR>)
       (<VERB? RUB> <TELL "Deine Finger finden die Stelle, an der ein Ellbogen war. Keine gedruckte Antwort könnte dir das sagen." CR>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-CUSTODY-F ()
 <COND (<VERB? EXAMINE READ> <TELL "Das Schild sagt ORIGINAL FESTHALTEN. In kleinerer Schrift: das Duplikat im Umlauf lassen. Die Aufzeichnung wurde gebaut, um die beiden auseinanderzuhalten." CR>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-REGISTER-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Original war ein Befehl zu bleiben; die Wiederholung wurde als Antwort gespeichert. Nichts hier beweist, dass jemand zurückgesprochen hat." CR>)
       (<VERB? READ> <TELL "Dieselbe Markierung erscheint für jeden Haushalt. Eine Kopie kann die Wiederholung beweisen, ohne das Original zu zerstören." CR>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-REDACTOR-F ()
 <COND (<AND <VERB? PUT PUT-ON BW-FIT> <EQUAL? ,PRSI ,BWD-REDACTOR-PROP>>
        <COND (<NOT <EQUAL? ,PRSO ,BWD-SAMPLE>> <TELL "Das passt nicht. Das Bett hält einen Streifen fest, um eine Aufnahme zu machen. Vergleiche die Aufnahme durch das Hörrohr, bevor du entscheidest, was gedruckt werden soll." CR>)
              (<NOT <IN? ,BWD-SAMPLE ,WINNER>> <TELL "Halte es in der Hand, bevor du es einsetzt." CR>)
              (,BWD-SAMPLE-PRINTED <TELL "Es muss nicht zweimal gedruckt werden. Trage die Probe zu " THE ,BWD-SERVICE-PROP ,PERIOD>)
              (<NOT ,BWD-REPEAT-HEARD> <TELL "Das Bett kann einen Abdruck nicht von einem anderen unterscheiden. Du hast den Unterschied selbst noch nicht gehört." CR>)
              (T <SETG BWD-SAMPLE-PRINTED T>
                 <SCORE-UPD 3>
                 <PUTP ,BWD-SAMPLE ,P?DESC "bedruckter Streifen">
                 <TELL "Du drückst die Wiederholung in den Streifen und hebst ihn wieder heraus. Die Markierungen sind identisch. Das Original verbleibt in Verwahrung." CR>)>)
       (<AND <EQUAL? ,PRSO ,BWD-REDACTOR-PROP> <VERB? EXAMINE LOOK-INSIDE>> <TELL "Das Druckbett hält einen Streifen fest genug, um einen Druckabdruck aufzuzeichnen." CR>)
       (<AND <EQUAL? ,PRSO ,BWD-REDACTOR-PROP> <VERB? OPEN USE>> <TELL "Das Druckbett hält einen Streifen fest genug, um einen Druckabdruck aufzuzeichnen." CR>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-COUNTERFOIL-F ()
 <COND (<VERB? EXAMINE> <TELL "Eine Kerbe pro Schleife macht die Wiederholungslänge sichtbar. Du könntest die Abstände zählen, ohne ein einziges Wort zu verstehen." CR>)
       (<VERB? LISTEN> <TELL "Nach drei Klicks pausiert die Spule, dann macht sie genau dieselben drei. Niemand wartet auf eine Gelegenheit zu sprechen." CR>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-SERVICE-F ()
 <COND (<AND <VERB? PUT PUT-ON BW-FIT> <EQUAL? ,PRSI ,BWD-SERVICE-PROP>>
        <COND (<EQUAL? ,PRSO ,BWD-SAMPLE> <BWD-SEND-SAMPLE>)
              (T <TELL "Nur ein bedruckter Streifen kann durch den Schlitz des Lautsprechers gehen." CR>)>)
       (<VERB? EXAMINE> <TELL "Ein bedruckter Streifen kann den Schlitz zur Besatzung hinuntergleiten. Sie können die wiederholte Antwort neben ihrem eigenen Live-Ruf hören." CR>)
       (<VERB? USE PUSH MOVE> <BWD-SEND-SAMPLE>)
       (<VERB? TAKE> <TELL "Es ist fest verankert." CR>)>>

<ROUTINE BWD-SEND-SAMPLE ()
 <COND (,BWD-WITNESS-SENT <TELL "Der Dienstlautsprecher ist still. Die Besatzung hat deine Kopie behalten." CR>)
       (<NOT ,BWD-SAMPLE-PRINTED> <TELL "Der Lautsprecher hat nichts weiterzuleiten. Der Schlitz ist leer." CR>)
       (<NOT <IN? ,BWD-SAMPLE ,WINNER>> <TELL "Bringe den bedruckten Streifen zum Lautsprecher; eine Erinnerung daran passt nicht in den Schlitz." CR>)
       (T <SETG BWD-WITNESS-SENT T>
          <SCORE-UPD 3>
          <MOVE ,BWD-SAMPLE ,BWD-SERVICE-PROP>
          <TELL "Ein wiederholter Gesang geht den Lautsprecher hinunter. Eine Frau auf dem Deck unten unterbricht ihn mit einem schlichten Satz: »Ich bin hier, und ich habe noch nicht geantwortet.«" CR>)>>

<ROUTINE BWD-REED-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Emaillefleck markiert die Wurzel. Das schmale Ende wird beide Wände des Rotorschlitzes berühren." CR>)
       (<AND <VERB? TAKE> ,BWD-RIDGE-SENT <IN? ,BWD-REED ,BWD-ROTOR-PROP>>
        <TELL "Lass das Rohrblatt an Ort und Stelle, solange die Leute das Signal benutzen." CR>)>>

<ROUTINE BWD-TAG-F ()
 <COND (<VERB? EXAMINE READ> <TELL "Dieses Etikett zeigt einen roten Vogel mit einem krummen Flügel. Die Bettzeugliste nennt den Haushalt, der es gezeichnet hat." CR>)
       (<AND <VERB? TAKE> ,BWD-MATCHED <IN? ,BWD-TAG ,BWD-SLEEP-PROP>>
        <TELL "Der Korb ist vergeben. Lass sein Etikett dort, wo die Besatzung es sehen kann." CR>)>>

<ROUTINE BWD-SAMPLE-DESC ()
 <COND (,BWD-SAMPLE-PRINTED <TELL "Ein bedruckter Streifen liegt hier." CR>)
       (T <TELL "Ein leerer Streifen liegt hier." CR>)>>

<ROUTINE BWD-SAMPLE-F ()
 <COND (<VERB? EXAMINE READ>
        <COND (,BWD-SAMPLE-PRINTED
               <TELL "Der Streifen bewahrt drei identische Abdrücke. Es gibt keinen Raum für eine andere Antwort." CR>)
              (T <TELL "Der leere Streifen ist kein Tintenpapier. Druck statt Tinte hinterlässt eine Markierung darauf." CR>)>)
       (<AND <VERB? TAKE> ,BWD-WITNESS-SENT <IN? ,BWD-SAMPLE ,BWD-SERVICE-PROP>>
        <TELL "Die Besatzung braucht die Kopie noch. Lass sie im Lautsprecher." CR>)>>

<ROUTINE BWD-SLUICE-ROOM (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL <GETP ,HERE ,P?LDESC> CR>
        <COND (,BWD-DRAIN-LOW
               <TELL "Der Schwimmer macht ein leises Klopfen unter der blauen Markierung." CR>)
              (T <TELL "Der Schwimmer klopft weiterhin gegen seinen Anschlag." CR>)>)>>

<ROUTINE BWD-CROSSING-ROOM (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL <GETP ,HERE ,P?LDESC> CR>
        <COND (,BWD-DRAIN-LOW
               <TELL "Das Wasser ist unter die Trittstufen gefallen. Du kannst überqueren, ohne nasse Füße zu bekommen." CR>)
              (T <TELL "Wasser bedeckt die Übergangsstufen. Die Kolbenpumpe kann es senken." CR>)>)>>

<ROUTINE BWD-LOOKOUT-ROOM (RARG)
 <COND (<AND <EQUAL? .RARG ,M-LOOK> ,BWD-RIDGE-SENT>
        <TELL "Das Lager antwortet von unter dem Schutz." CR>)> <RFALSE>>
<ROUTINE BWD-SLEEP-ROOM (RARG)
 <COND (<AND <EQUAL? .RARG ,M-LOOK> ,BWD-MATCHED>
        <TELL "Der rote Vogel zeigt nach außen auf dem Korb." CR>)> <RFALSE>>
<ROUTINE BWD-QUILT-ROOM (RARG)
 <COND (<AND <EQUAL? .RARG ,M-LOOK> ,BWD-BEDDING-SENT>
        <TELL "Der gepolsterte Tisch ist jetzt leer. Die Arbeiter haben das Bettzeug mitgenommen." CR>)> <RFALSE>>
<ROUTINE BWD-RIVER-ROOM (RARG)
 <COND (<AND <EQUAL? .RARG ,M-LOOK> ,BWD-BEDDING-SENT>
        <TELL "Es gibt keine Bewegung mehr auf der Überquerung; die Träger sind in Sicherheit." CR>)> <RFALSE>>
<ROUTINE BWD-REGISTER-ROOM (RARG)
 <COND (<AND <EQUAL? .RARG ,M-LOOK> ,BWD-WITNESS-SENT>
        <TELL "Frische Markierungen nach den alten Abdrücken sind nicht mehr alle gleich lang." CR>)> <RFALSE>>
<ROUTINE BWD-SERVICE-ROOM (RARG)
 <COND (<AND <EQUAL? .RARG ,M-LOOK> ,BWD-WITNESS-SENT>
        <TELL "Eine lebendige Stimme sucht nach einer Antwort und wartet lange genug, um eine zu bekommen." CR>)> <RFALSE>>

<ROUTINE BWD-AFTERMATH ()
 <COND (,BWD-RIDGE-SENT <TELL "Die Menschen aus den Kamm-Schutzhütten benutzen zwei Klopfzeichen, um sich an der Tür zu finden." CR>)>
 <COND (,BWD-BEDDING-SENT <TELL "Ren und ihr Großvater treten hinüber und tragen ein Bündel an seinen zwei Ecken." CR>)>
 <COND (,BWD-WITNESS-SENT <TELL "Das Weltschiff antwortet nicht mehr für die Menschen. Es hat nach jedem Ruf genug Stille gelassen, damit jemand nein sagen kann." CR>)>
 <COND (<IN? ,BW-TIN-HORSE ,BW-TAVI-BENCH>
        <TELL "Bevor er hinübergeht, stellt Tavi das Pferd auf die Schwelle und lässt Lina es zuerst hindurchschieben." CR>)>>

<ROUTINE BWD-CHOICES ()
 <COND (<AND <EQUAL? ,HERE ,RIDGE> ,BW-SHIELD> <CHOICE "bwd.ridge.east" "Die Schutzdurchgänge besuchen" "osten" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,VILLAGE> <CHOICE "bwd.village.west" "Kreidehof und die Bettzeugtruppe besuchen" "westen" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BW-WORLDSHIP> <CHOICE "bwd.gallery.up" "Zum Aufzeichnungsdeck hinaufklettern" "oben" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-HINGE>
        <CHOICE "bwd.hinge.inspect" "Das eiserne Scharnier untersuchen" "untersuche eisernes scharnier" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.hinge.test" "Das Scharnier vorsichtig vorwärts bewegen" "drücke eisernes scharnier" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.hinge.east" "Gehe nach Osten zur Nagelflur" "osten" ,CHOICE-RETURN 66>
        <CHOICE "bwd.hinge.down" "Gehe nach unten zur Ablaufgrube" "unten" ,CHOICE-RETURN 66>
        <CHOICE "bwd.hinge.west" "Gehe nach Westen zum Kamm" "westen" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-NAILS>
        <CHOICE "bwd.nails.inspect" "Die Flutmarkierungen untersuchen" "untersuche flutmarkierungen" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.nails.test" "Die Flutmarkierungen ertasten" "berühre flutmarkierungen" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.nails.west" "Gehe nach Westen zur Scharniermündung" "westen" ,CHOICE-RETURN 66>
        <CHOICE "bwd.nails.north" "Gehe nach Norden zum Schleusensims" "norden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.nails.east" "Gehe nach Osten zur Drahtbank" "osten" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-SLUICE>
        <CHOICE "bwd.sluice.inspect" "Die Schleusenanzeige untersuchen" "untersuche schleusenanzeige" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.sluice.test" "Den Wasserstand ertasten" "berühre schleusenanzeige" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.sluice.south" "Gehe nach Süden zur Nagelflur" "süden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.sluice.east" "Gehe nach Osten zur Messnische" "osten" ,CHOICE-RETURN 66>
        <CHOICE "bwd.sluice.west" "Gehe nach Westen zum Einlasstresen" "westen" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-COUNTER>
        <CHOICE "bwd.counter.inspect" "Den Einlasstresen untersuchen" "untersuche einlasstresen" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.counter.test" "Die trockene Kante des Tresens ertasten" "berühre einlasstresen" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.counter.east" "Gehe nach Osten zum Schleusensims" "osten" ,CHOICE-RETURN 66>
        <CHOICE "bwd.counter.south" "Gehe nach Süden zur Ablaufgrube" "süden" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-DRAIN>
        <CHOICE "bwd.drain.inspect" "Die Kolbenpumpe untersuchen" "untersuche kolbenpumpe" ,CHOICE-INVESTIGATE 84>
        <COND (<NOT ,BWD-DRAIN-LOW> <CHOICE "bwd.drain.test" "Die Ablaufpumpe betätigen" "drücke kolbenpumpe" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.drain.up" "Gehe nach oben zur Scharniermündung" "oben" ,CHOICE-RETURN 66>
        <CHOICE "bwd.drain.north" "Gehe nach Norden zum Einlasstresen" "norden" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-BENCH>
        <CHOICE "bwd.bench.inspect" "Die Drahtbank untersuchen" "untersuche drahtbank" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.bench.test" "Ertaste, wo der Draht verlief" "berühre drahtbank" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.bench.west" "Gehe nach Westen zur Nagelflur" "westen" ,CHOICE-RETURN 66>
        <CHOICE "bwd.bench.north" "Gehe nach Norden zur Messnische" "norden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.bench.east" "Gehe nach Osten zum Rohrblattschrank" "osten" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-MEASURE>
        <CHOICE "bwd.measure.inspect" "Den Tiefenpflock untersuchen" "untersuche tiefenpflock" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.measure.test" "Den Verschleiß des Tiefenpflocks ertasten" "berühre tiefenpflock" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.measure.west" "Gehe nach Westen zum Schleusensims" "westen" ,CHOICE-RETURN 66>
        <CHOICE "bwd.measure.south" "Gehe nach Süden zur Drahtbank" "süden" ,CHOICE-RETURN 66>
        <COND (,BWD-DRAIN-LOW <CHOICE "bwd.measure.north" "Gehe nach Norden zum Lumpengitter" "norden" ,CHOICE-RETURN 66>)>)
       (<EQUAL? ,HERE ,BWD-CABINET>
        <CHOICE "bwd.cabinet.inspect" "Den Rohrblattschrank untersuchen" "untersuche rohrblattschrank" ,CHOICE-INVESTIGATE 84>
        <COND (<NOT <FSET? ,BWD-CABINET-PROP ,OPENBIT>> <CHOICE "bwd.cabinet.test" "Den Federriegel öffnen" "öffne rohrblattschrank" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.cabinet.west" "Gehe nach Westen zur Drahtbank" "westen" ,CHOICE-RETURN 66>
        <CHOICE "bwd.cabinet.north" "Gehe nach Norden zum Druckanzeiger" "norden" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-TELLTALE>
        <CHOICE "bwd.telltale.inspect" "Den Druckstreifen untersuchen" "untersuche druckstreifen" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.telltale.test" "Nach der alten Warnung lauschen" "lausche druckstreifen" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.telltale.south" "Gehe nach Süden zum Rohrblattschrank" "süden" ,CHOICE-RETURN 66>
        <COND (,BWD-DRAIN-LOW <CHOICE "bwd.telltale.west" "Gehe nach Westen zum Lumpengitter" "westen" ,CHOICE-RETURN 66>)>
        <CHOICE "bwd.telltale.north" "Gehe nach Norden zum Windrotor" "norden" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-RAG>
        <CHOICE "bwd.rag.inspect" "Das Lumpengitter untersuchen" "untersuche lumpengitter" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.rag.test" "Versuche, das Gitter freizumachen" "ziehe lumpengitter" ,CHOICE-INTERACT 95>
        <COND (,BWD-DRAIN-LOW <CHOICE "bwd.rag.south" "Gehe nach Süden zur Messnische" "süden" ,CHOICE-RETURN 66>)>
        <COND (,BWD-DRAIN-LOW <CHOICE "bwd.rag.east" "Gehe nach Osten zum Druckanzeiger" "osten" ,CHOICE-RETURN 66>)>
        <CHOICE "bwd.rag.north" "Gehe nach Norden zur Windstillen Ausbuchtung" "norden" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-ROTOR>
        <CHOICE "bwd.rotor.inspect" "Den Windrotor untersuchen" "untersuche windrotor" ,CHOICE-INVESTIGATE 84>
        <COND (<IN? ,BWD-REED ,WINNER> <CHOICE "bwd.rotor.test" "Das Rohrblatt in den Windrotor einsetzen" "setze keramisches rohrblatt in windrotor ein" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.rotor.south" "Gehe nach Süden zum Druckanzeiger" "süden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.rotor.west" "Gehe nach Westen zur Windstillen Ausbuchtung" "westen" ,CHOICE-RETURN 66>
        <CHOICE "bwd.rotor.north" "Gehe nach Norden zum Linienausguck" "norden" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-WIND>
        <CHOICE "bwd.wind.inspect" "Den Papierwindsack untersuchen" "untersuche papierwindsack" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.wind.test" "Neben dem Windsack lauschen" "lausche papierwindsack" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.wind.south" "Gehe nach Süden zum Lumpengitter" "süden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.wind.east" "Gehe nach Osten zum Windrotor" "osten" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-LOOKOUT>
        <CHOICE "bwd.lookout.inspect" "Die Schutzkurbel untersuchen" "untersuche schutzkurbel" ,CHOICE-INVESTIGATE 84>
        <COND (<AND <NOT ,BWD-RIDGE-SENT> ,BWD-DRAIN-LOW <IN? ,BWD-REED ,BWD-ROTOR-PROP>> <CHOICE "bwd.lookout.test" "Die Warnung den Kamm hinunterschicken" "drehe schutzkurbel" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.lookout.south" "Gehe nach Süden zum Windrotor" "süden" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-CHALK>
        <CHOICE "bwd.chalk.inspect" "Die Kreidetafel untersuchen" "untersuche kreidetafel" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.chalk.test" "Die Kreidetafel lesen" "lies kreidetafel" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.chalk.west" "Gehe nach Westen zur Wärmebank" "westen" ,CHOICE-RETURN 66>
        <CHOICE "bwd.chalk.north" "Gehe nach Norden zum Bettenkorb" "norden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.chalk.east" "Gehe nach Osten zum Dorf" "osten" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-WARM>
        <CHOICE "bwd.warm.inspect" "Den Wärmstein untersuchen" "examine stone warmer" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.warm.test" "Die Hände wärmen" "touch stone warmer" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.warm.east" "Nach Osten zum Kreidehof gehen" "osten" ,CHOICE-RETURN 66>
        <CHOICE "bwd.warm.north" "Nach Norden zu den Brotstufen gehen" "norden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.warm.west" "Nach Westen zur Vogelkolonie gehen" "westen" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-TALLY>
        <CHOICE "bwd.tally.inspect" "Die Bettenregistratur untersuchen" "examine bedding tally" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.tally.test" "Die Haushaltsbettenregistratur lesen" "read bedding tally" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.tally.south" "Nach Süden zum Kreidehof gehen" "süden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.tally.east" "Nach Osten zum Bettenkorb gehen" "osten" ,CHOICE-RETURN 66>
        <CHOICE "bwd.tally.west" "Nach Westen zu den Brotstufen gehen" "westen" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-SLEEP>
        <CHOICE "bwd.sleep.inspect" "Den Bettenkorb untersuchen" "examine bedding basket" ,CHOICE-INVESTIGATE 84>
        <COND (<AND <NOT ,BWD-MATCHED> <IN? ,BWD-TAG ,WINNER>> <CHOICE "bwd.sleep.test" "Das Etikett dem Bettenkorb zuordnen" "fit red bird tag in bedding basket" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.sleep.west" "Nach Westen zur Bettenregistratur gehen" "westen" ,CHOICE-RETURN 66>
        <CHOICE "bwd.sleep.north" "Nach Norden zum Kindersims gehen" "norden" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-SILL>
        <CHOICE "bwd.sill.inspect" "Das Messband untersuchen" "examine measuring ribbon" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.sill.test" "Den Knoten am Messband ertasten" "touch measuring ribbon" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.sill.south" "Nach Süden zum Bettenkorb gehen" "süden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.sill.sw" "Die Stufen hinunter zum Spielhof gehen" "unten" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-BREAD>
        <CHOICE "bwd.bread.inspect" "Die Brotklammer untersuchen" "examine bread clamp" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.bread.test" "Die einhändige Brotklammer ausprobieren" "push bread clamp" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.bread.south" "Nach Süden zur Wärmebank gehen" "süden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.bread.east" "Nach Osten zur Bettenregistratur gehen" "osten" ,CHOICE-RETURN 66>
        <CHOICE "bwd.bread.north" "Nach Norden zum Warteschlangen-Unterstand gehen" "norden" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-ROOK>
        <CHOICE "bwd.rook.inspect" "Die Nestschnur untersuchen" "examine nest cord" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.rook.test" "Prüfen, wie die Nestschnur befestigt ist" "pull nest cord" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.rook.east" "Nach Osten zur Wärmebank gehen" "osten" ,CHOICE-RETURN 66>
        <CHOICE "bwd.rook.north" "Nach Norden zur Regenschürze gehen" "norden" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-APRON>
        <CHOICE "bwd.apron.inspect" "Die Schürzenkette untersuchen" "examine apron chain" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.apron.test" "Jenseits des Regens lauschen" "listen to apron chain" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.apron.south" "Nach Süden zur Vogelkolonie gehen" "süden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.apron.east" "Nach Osten zum Warteschlangen-Unterstand gehen" "osten" ,CHOICE-RETURN 66>
        <CHOICE "bwd.apron.north" "Nach Norden zum Flussfenster gehen" "norden" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-QUEUE>
        <CHOICE "bwd.queue.inspect" "Das Warteschlangengeländer untersuchen" "examine queue rail" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.queue.test" "Den kindergroßen Griff ertasten" "touch queue rail" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.queue.south" "Nach Süden zu den Brotstufen gehen" "süden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.queue.west" "Nach Westen zur Regenschürze gehen" "westen" ,CHOICE-RETURN 66>
        <CHOICE "bwd.queue.east" "Nach Osten zur Flickkapelle gehen" "osten" ,CHOICE-RETURN 66>
        <CHOICE "bwd.queue.north" "Nach Norden zum Spielhof gehen" "norden" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-CHAPEL>
        <CHOICE "bwd.chapel.inspect" "Die Flicknadel untersuchen" "examine mending needle" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.chapel.test" "Den Griff der Flicknadel berühren" "touch mending needle" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.chapel.west" "Nach Westen zum Warteschlangen-Unterstand gehen" "westen" ,CHOICE-RETURN 66>
        <CHOICE "bwd.chapel.north" "Nach Norden zum Quilttisch gehen" "norden" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-QUILT>
        <CHOICE "bwd.quilt.inspect" "Den Quiltrahmen untersuchen" "examine quilt frame" ,CHOICE-INVESTIGATE 84>
        <COND (<AND ,BWD-MATCHED <NOT ,BWD-WRAPPED>> <CHOICE "bwd.quilt.test" "Die Decken zusammenfalten" "pull quilt frame" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.quilt.south" "Nach Süden zur Flickkapelle gehen" "süden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.quilt.west" "Nach Westen zum Spielhof gehen" "westen" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-PLAY>
        <CHOICE "bwd.play.inspect" "Die Hüpfkästchenlinie untersuchen" "examine hopscotch line" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.play.test" "Die Kreide am hinzugefügten Feld berühren" "touch hopscotch line" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.play.ne" "Die Stufen zum Kindersims hochsteigen" "oben" ,CHOICE-RETURN 66>
        <CHOICE "bwd.play.south" "Nach Süden zum Warteschlangen-Unterstand gehen" "süden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.play.east" "Nach Osten zum Quilttisch gehen" "osten" ,CHOICE-RETURN 66>
        <CHOICE "bwd.play.west" "Nach Westen zum Flussfenster gehen" "westen" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-RIVER>
        <CHOICE "bwd.river.inspect" "Den Mannschaftshaken untersuchen" "examine crew hook" ,CHOICE-INVESTIGATE 84>
        <COND (<AND ,BWD-WRAPPED <NOT ,BWD-BEDDING-SENT>> <CHOICE "bwd.river.test" "Die Träger in Sicherheit rufen" "pull crew hook" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.river.south" "Nach Süden zur Regenschürze gehen" "süden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.river.east" "Nach Osten zum Spielhof gehen" "osten" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-WAKE>
        <CHOICE "bwd.wake.inspect" "Das Wachweg-Geländer untersuchen" "examine wake handrail" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.wake.test" "Sich am Geländer festhalten" "touch wake handrail" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.wake.north" "Nach Norden zur Linsentreppe gehen" "norden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.wake.east" "Nach Osten zur Vorratswiege gehen" "osten" ,CHOICE-RETURN 66>
        <CHOICE "bwd.wake.down" "Hinunter zur Klangangalerie gehen" "unten" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-LENS>
        <CHOICE "bwd.lens.inspect" "Das Glasauge untersuchen" "examine glass eye" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.lens.test" "Der kleinen Uhr lauschen" "listen to glass eye" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.lens.south" "Nach Süden zum Wachweg gehen" "süden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.lens.north" "Nach Norden zur Tintenlosen Halle gehen" "norden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.lens.east" "Nach Osten zur Druckwarteschlange gehen" "osten" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-CHEST>
        <CHOICE "bwd.chest.inspect" "Die Papierhülle untersuchen" "examine paper sleeve" ,CHOICE-INVESTIGATE 84>
        <COND (<NOT <FSET? ,BWD-CHEST-PROP ,OPENBIT>> <CHOICE "bwd.chest.test" "Die Hülle an ihrer Naht öffnen" "open paper sleeve" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.chest.west" "Nach Westen zum Wachweg gehen" "westen" ,CHOICE-RETURN 66>
        <CHOICE "bwd.chest.north" "Nach Norden zur Druckwarteschlange gehen" "norden" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-HALL>
        <CHOICE "bwd.hall.inspect" "Das Drucklineal untersuchen" "examine pressure ruler" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.hall.test" "Die Eindrücke auf dem Lineal ertasten" "touch pressure ruler" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.hall.south" "Nach Süden zur Linsentreppe gehen" "süden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.hall.east" "Nach Osten zum Horchstand gehen" "osten" ,CHOICE-RETURN 66>
        <CHOICE "bwd.hall.north" "Nach Norden zur Verwahrschublade gehen" "norden" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-PRINT>
        <CHOICE "bwd.print.inspect" "Das Druckgestell untersuchen" "examine printing rack" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.print.test" "Sehen, was eine leere Klammer bewirkt" "push printing rack" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.print.west" "Nach Westen zur Linsentreppe gehen" "westen" ,CHOICE-RETURN 66>
        <CHOICE "bwd.print.south" "Nach Süden zur Vorratswiege gehen" "süden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.print.north" "Nach Norden zum Horchstand gehen" "norden" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-WHISPER>
        <CHOICE "bwd.whisper.inspect" "Das kupferne Hörrohr untersuchen" "examine copper ear trumpet" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.whisper.test" "Durch das gebogene Horn lauschen" "listen to copper ear trumpet" ,CHOICE-PROGRESS 95>
        <CHOICE "bwd.whisper.west" "Nach Westen zur Tintenlosen Halle gehen" "westen" ,CHOICE-RETURN 66>
        <CHOICE "bwd.whisper.south" "Nach Süden zur Druckwarteschlange gehen" "süden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.whisper.north" "Nach Norden zum Stimmregister gehen" "norden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.whisper.east" "Nach Osten zur Manteltasche gehen" "osten" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-CLOAK>
        <CHOICE "bwd.cloak.inspect" "Den Dirigentenkragen untersuchen" "examine conductor sleeve" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.cloak.test" "Den reparierten Ärmel ertasten" "touch conductor sleeve" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.cloak.west" "Nach Westen zum Horchstand gehen" "westen" ,CHOICE-RETURN 66>
        <CHOICE "bwd.cloak.north" "Nach Norden zum Druckbett gehen" "norden" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-CUSTODY>
        <CHOICE "bwd.custody.inspect" "Die Verwahrplatte untersuchen" "examine custody plate" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.custody.test" "Die Verwahrregeln des Originals lesen" "read custody plate" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.custody.south" "Nach Süden zur Tintenlosen Halle gehen" "süden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.custody.east" "Nach Osten zum Stimmregister gehen" "osten" ,CHOICE-RETURN 66>
        <CHOICE "bwd.custody.north" "Nach Norden zum Kontrollabschnittskäfig gehen" "norden" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-REGISTER>
        <CHOICE "bwd.register.inspect" "Das Stimmregister untersuchen" "examine voice register" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.register.test" "Die Markierungen im Stimmregister lesen" "read voice register" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.register.south" "Nach Süden zum Horchstand gehen" "süden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.register.west" "Nach Westen zur Verwahrschublade gehen" "westen" ,CHOICE-RETURN 66>
        <CHOICE "bwd.register.east" "Nach Osten zum Druckbett gehen" "osten" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-REDACTOR>
        <CHOICE "bwd.redactor.inspect" "Das Druckbett untersuchen" "examine printing bed" ,CHOICE-INVESTIGATE 84>
        <COND (<AND ,BWD-REPEAT-HEARD <NOT ,BWD-SAMPLE-PRINTED> <IN? ,BWD-SAMPLE ,WINNER>> <CHOICE "bwd.redactor.test" "Eine Probe der identischen Markierungen drucken" "fit blank strip in printing bed" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.redactor.south" "Nach Süden zur Manteltasche gehen" "süden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.redactor.west" "Nach Westen zum Stimmregister gehen" "westen" ,CHOICE-RETURN 66>
        <CHOICE "bwd.redactor.north" "Nach Norden zur Serviceklappe gehen" "norden" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-COUNTERFOIL>
        <CHOICE "bwd.counterfoil.inspect" "Die Kontrollabschnittsrolle untersuchen" "examine counterfoil spool" ,CHOICE-INVESTIGATE 84>
        <CHOICE "bwd.counterfoil.test" "Auf das wiederholte Intervall lauschen" "listen to counterfoil spool" ,CHOICE-INTERACT 95>
        <CHOICE "bwd.counterfoil.south" "Nach Süden zur Verwahrschublade gehen" "süden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.counterfoil.east" "Nach Osten zur Serviceklappe gehen" "osten" ,CHOICE-RETURN 66>)
       (<EQUAL? ,HERE ,BWD-SERVICE>
        <CHOICE "bwd.service.inspect" "Den Servicerufer untersuchen" "examine service speaker" ,CHOICE-INVESTIGATE 84>
        <COND (<AND ,BWD-SAMPLE-PRINTED <NOT ,BWD-WITNESS-SENT> <IN? ,BWD-SAMPLE ,WINNER>> <CHOICE "bwd.service.test" "Den Beweis an die Mannschaft unten senden" "use service speaker" ,CHOICE-PROGRESS 95>)>
        <CHOICE "bwd.service.south" "Nach Süden zum Druckbett gehen" "süden" ,CHOICE-RETURN 66>
        <CHOICE "bwd.service.west" "Nach Westen zum Kontrollabschnittskäfig gehen" "westen" ,CHOICE-RETURN 66>)
       (T <RFALSE>)>
<COND (<OR <IN? ,BWD-REED ,HERE>
            <AND <EQUAL? ,HERE ,BWD-CABINET> <FSET? ,BWD-CABINET-PROP ,OPENBIT> <IN? ,BWD-REED ,BWD-CABINET-PROP>>>
        <CHOICE "bwd.reed.take" "Das Keramikrohr aufheben" "take ceramic reed" ,CHOICE-PROGRESS 100>)>
 <COND (<OR <IN? ,BWD-TAG ,HERE> <AND <EQUAL? ,HERE ,BWD-ROOK> <IN? ,BWD-TAG ,BWD-ROOK-PROP>>>
        <CHOICE "bwd.tag.take" "Das Rotvogelschild ablösen" "take red bird tag" ,CHOICE-PROGRESS 100>)>
 <COND (<OR <IN? ,BWD-SAMPLE ,HERE>
            <AND <EQUAL? ,HERE ,BWD-CHEST> <FSET? ,BWD-CHEST-PROP ,OPENBIT> <IN? ,BWD-SAMPLE ,BWD-CHEST-PROP>>>
        <COND (,BWD-SAMPLE-PRINTED
               <CHOICE "bwd.sample.retake" "Den bedruckten Streifen aufheben" "take printed strip" ,CHOICE-PROGRESS 100>)
              (T <CHOICE "bwd.sample.take" "Den leeren Streifen aufheben" "take blank strip" ,CHOICE-PROGRESS 100>)>)>>

;"Descriptions and dialogue."

;"Book messages, description routines and companion choices."

<SYNTAX USE OBJECT = V-USE>
<SYNTAX STOP OBJECT = V-BW-STOP>
<ROUTINE V-BW-STOP () <MSG-THEME>>
<SYNTAX USE OBJECT ON OBJECT = V-BW-FIT>
<SYNTAX FIT OBJECT IN OBJECT = V-BW-FIT>
<SYNONYM FIT INSERT>
<ROUTINE V-BW-FIT () <TELL "Diese Teile passen nicht zusammen." CR>>
<SYNTAX ALIGN OBJECT = V-BW-TURN>
<SYNTAX TURN OBJECT = V-MOVE>

<ROUTINE RPG-PRESET-TITLE (INDEX)
 <COND (<==? .INDEX 1> <TELL "Spider-Man">)
       (<==? .INDEX 2> <TELL "Storm">)
       (T <TELL "Iron Man">)>>

<ROUTINE RPG-PRESET-SUMMARY (INDEX)
 <COND (<==? .INDEX 1> <TELL "Fange ein fallendes Beiboot mit Netzlinien ab. Flinke Hände und noch flinkere Antworten.">)
       (<==? .INDEX 2> <TELL "Trage Menschen auf einem Luftstrom in Sicherheit. Ruhig genug, um zu hören, wie der Wind sich dreht.">)
       (T <TELL "Setze Rüstungsflug und Präzisionsschubdüsen ein. Für fast alles gibt es ein Werkzeug.">)>>

<ROUTINE MSG-SETUP ()
 <TELL "Wähle deinen Helden: Spider-Man, Storm oder Iron Man. Gib 'wähle spider-man' ein oder wähle einen Namen aus dem Menü." CR>>

<ROUTINE MSG-CAMP ()
 <TELL "Ms. Marvel leitet das Lager auf einer halben Schulhoffläche. Ein Messingfunkfeuer knistert neben ihr. Die Brücke liegt im Norden und der geschützte Kamm im Süden." CR>
 <COND (,BW-SIGNAL-ROUTE <TELL "Die Stufen zum Torhaus sind offen." CR>)>
 <COND (,BWD-RIDGE-SENT <TELL "Zwei leise Klopfzeichen kommen unter dem Kammunterstand hervor, und Ms. Marvel antwortet vom Hof." CR>)>>

<ROUTINE MSG-SPAN ()
 <TELL "Ein kleines Boot hängt unterhalb der zerstörten Brücke. Seine Passagiere sitzen sehr still. Eine Handwinde hält das Seil. Das Boot versperrt den Weg nach Norden zum Markt. Das Lager liegt im Süden." CR>>

<ROUTINE MSG-SPAN-BLOCK ()
 <TELL "Das Boot versperrt die Brücke. Ihr Seil knarrt unter dem Gewicht." CR>>

<ROUTINE MSG-SPAN-CLEAR ()
 <TELL "Das leere Boot klopft gegen die Brücke. Ein roter Fäustling hängt am Geländer. Der Markt ist nun nach Norden offen. Das Lager liegt im Süden." CR>>

<ROUTINE MSG-MARKET ()
 <TELL "Der Markt neigt sich bergab. Etiketten flattern über einem Spiegel und einer Vorratskiste. Die Reparaturwerkstatt liegt im Osten, Dooms Turm im Norden und die Brücke im Süden. Eine Treppe führt hinauf zum Empfangshaus." CR>
 <MSG-MARKET-SCALES>>

<ROUTINE MSG-MARKET-TAGS ()
 <TELL "Ein Etikett sagt LINKER SOCKEN. Ein anderes sagt ECHO, KAUM BENUTZT. Die Äpfel sind alle in dieselbe Ecke gerollt." CR>>

<ROUTINE MSG-WORKSHOP ()
 <TELL "Kreideumrisse zeigen, wo die Werkzeuge hängen. An der Werkbank führt ein Kabel von der Steckdose hinauf zum Turm. Der Markt liegt im Westen und der Versandhof im Norden." CR>>

<ROUTINE MSG-TOWER ()
 <TELL "Der Webstuhl zieht einen hellen Faden aus einer halb geöffneten Tür. Doktor Doom flackert daneben. Die Treppe im Süden führt zum Markt. Eine Brücke im Norden führt zu Galactus' Schiff." CR>>

<ROUTINE MSG-HOME-DOOR ()
 <TELL "Durch den Spalt siehst du einen Küchentisch zurück auf der Erde. Der Faden des Webstuhls hält die Tür fest geschlossen." CR>>

<ROUTINE MSG-HELPER ()
 <COND (,EVACUATED
        <TELL "Ms. Marvel schöpft Suppe für die Passagiere. »Doom hat ein Kabel von der Reparaturwerkstatt zum Turm gelegt. Bevor du die Tür öffnest, lies die Passagiertafel nördlich des Ladens und lass das Dorf wissen, wer kommt.«" CR>)
       (T <TELL "»Das Seil hält vorläufig«, sagt Ms. Marvel. »Nutze deine Kraft, um das Boot zu retten, oder ziehe die Winde. Ich mache die Suppe fertig.«" CR>
)>>

<ROUTINE MSG-BEACON ()
 <TELL "Jemand hat NUR RETTUNG auf das Messing geschrieben. Der Lautsprecher zischt. »Hier spricht Doom. Ich biete eine einfache Wahl: jetzt zustimmen oder später.« Du drehst die Lautstärke auf ein nützlicheres Knistern herunter." CR>>

<ROUTINE MSG-SKIFF ()
 <COND (,EVACUATED
        <TELL "Die Passagiere sind in Sicherheit. Jemand hat einen roten Fäustling an das Geländer des leeren Bootes gebunden." CR>)
       (T <TELL "Das Boot kippt, wenn jemand sich bewegt. »Boote können keine Höhenangst haben«, sagt ein Mädchen. »Sie haben keine Knie.« Eine Handwinde hält das Seil straff." CR>)>>

<ROUTINE MSG-RESCUE-SUCCESS ()
 <COND (<==? ,RPG-PRESET-INDEX 1>
        <TELL "Zwei Netzlinien erfassen den Bug. Du spannst eine dritte zu einem Handlauf, und die Passagiere überqueren einen nach dem anderen. »Bitte halten Sie die Arme während der Fahrt im Fahrzeug, bis es vollständig zum Stillstand gekommen ist.« Das Mädchen steigt aus und fragt, ob sie nochmal darf." CR>)
       (<==? ,RPG-PRESET-INDEX 2>
        <TELL "Du hebst eine Lufttasche unter den Rumpf. Das Beiboot steigt darauf, ruhig wie ein Blatt in einer hohlen Hand, bis die Passagiere auf den Stein treten. Erst dann lässt du den Wind ab, einen sanften Atemzug nach dem anderen." CR>)
       (T <TELL "Du passt dich dem Schwingen des Beiboots an und nimmst sein Gewicht auf beide Handschuhe. Ein kleiner Seitwärtsschub setzt es am Straßenrand ab. »Ankunft an Bahnsteig Eins«, teilst du den Passagieren mit. Einer von ihnen klatscht, so wie Menschen es tun, wenn ein Flugzeug landet." CR>)>>

<ROUTINE MSG-RESCUE-FAIL ()
 <TELL "Das Boot kippt. Das Seil trifft deine Schulter, aber alle bleiben an Bord. Der Windengriff schwingt frei." CR>>

<ROUTINE MSG-RESCUE-WINCH ()
 <TELL "Du lehnst dich gegen den Griff. Er gibt ein empörtes Quietschen von sich und zieht das Beiboot dann die Straße hinauf. Das Mädchen stellt beide Stiefel auf den Stein. »Es hat nicht mal geschrien.« Hinter ihr quietscht die Winde lauter, als wollte sie dem Protokoll widersprechen." CR>>

<ROUTINE MSG-RESCUE-ALREADY ()
 <TELL "Alle gehen bereits auf den Suppentopf zu. Lass das Boot schaukeln." CR>>

<ROUTINE MSG-WINCH ()
 <COND (,EVACUATED
        <TELL "Die Winde hält das leere Boot an Ort und Stelle." CR>)
       (T <TELL "Die Winde rollt das Seil des Bootes auf. Ihr Griff wartet auf Armhöhe." CR>)>>

<ROUTINE MSG-MIRROR ()
 <TELL "Auf dem Rahmen sind Sonne und Turm gemalt. Der Drehkopf sitzt lose auf seinem Stift zwischen ihnen." CR>>

<ROUTINE MSG-MIRROR-CLUE ()
 <TELL "Der Drehkopf dreht sich, aber du weißt nicht, wohin du ihn richten sollst. Zwei gemalte Markierungen sind fast unter seiner Lippe verborgen. Untersuche zuerst den Spiegel." CR>>

<ROUTINE MSG-MIRROR-SET ()
 <TELL "Sonne trifft mit einem kleinen Klicken auf den Turm. Ein Lichtstrahl schießt über den Platz und hält sich beständig an den Zähnen oben am Turm. Weit oben gibt etwas ein helles und sehr bestimmtes Läuten von sich." CR>>

<ROUTINE MSG-CACHE ()
 <TELL "Eine Ecke der Kiste ist mit NOTFALLENERGIE beschriftet. ">
 <COND (<NOT <FSET? ,CACHE ,OPENBIT>>
        <TELL "Öffne seinen Deckel für einen besseren Blick." CR>)
       (<IN? ,CELL ,CACHE>
        <TELL "Eine Stromzelle etwa in der Größe einer Lunchbox liegt fest in ihrer Polsterung." CR>)
       (T <TELL "Die Innenpolsterung hat noch eine lunchboxgroße Delle." CR>)>>

<ROUTINE MSG-CELL ()
 <TELL "Die Stromzelle wärmt die Handflächen. Drei Messingrippen passen nur auf eine Art. Ein Klebestreifen sagt REPARATURWERKSTATT, und darunter in kleineren und eindringlicheren Buchstaben: NICHT FÜR DEN WASSERKESSEL." CR>>

<ROUTINE MSG-SOCKET ()
 <TELL "Drei Rillen führen in die Notfallsteckdose unter einem durchgestrichenen Bild eines Wasserkessels. Sie braucht eine geladene Stromzelle; der passende Stecker wird gerade hineingeführt." CR>>

<ROUTINE MSG-SOCKET-SET ()
 <TELL "Alle drei Rippen gleiten hinein. Das Kabel springt in die Höhe und das kleine Wartungslicht der Werkbank leuchtet grün. Jemand hat vor langer Zeit ein fröhliches OK daneben gemalt. Ausnahmsweise hat er recht." CR>>

<ROUTINE MSG-SOCKET-ALREADY ()
 <TELL "Das Wartungslicht ist noch grün. Die Sicherung herauszuziehen würde dich nur dazu bringen, diese Gasse zweimal zu gehen." CR>>

<ROUTINE MSG-DOOM ()
 <TELL "»Wenn jeder Eingang zum selben Ort führt, verirrt sich niemand«, sagt Doom. Hinter ihm bietet die letzte Tür einen Blick auf einen Küchentisch, irgendwo mit normalem Wetter. Doom dreht sich nicht um. »Ich verstehe nicht, warum du widersprichst.«" CR>>

<ROUTINE MSG-DOOM-STRIKE ()
 <TELL "Dein Schlag schneidet durch Dooms Umhang und trifft nichts. Grünes Licht fügt sich Knopf für Knopf wieder zusammen. »Wenn ich beabsichtigt hätte, geschlagen zu werden, wäre ich persönlich erschienen.« Die eigentliche Arbeit geschieht noch am Webstuhl." CR>>

<ROUTINE MSG-LOOM ()
 <TELL "Zwei Zeichnungen zeigen, wie man die Tür befreit:" CR "• Drehe den Marktplatz-Spiegel, um Sonnenlicht in den Turm zu senden." CR "• Lege eine Batterie in die Steckdose der Reparaturwerkstatt." CR>
 <COND (<NOT ,BW-EVAC-ROUTE> <MSG-BW-EVACUATION-BLOCK>)>>

<ROUTINE MSG-LOOM-BLOCK ()
 <TELL "Der Faden ist zu straff. Er summt in der Lücke zwischen Tür und Rahmen. Die Treppe im Süden ist frei." CR>>

<ROUTINE MSG-WIN-MIRROR ()
 <TELL "Du führst den Lichtstrahl in das Auge des Webstuhls. Seine Nadeln beginnen rückwärts zu gehen. Die letzte Masche löst sich, dann die nächste, und der Türdurchgang schwingt weit auf, ohne eine einzige Kante zu reißen. Auf der anderen Seite beginnt ein Wasserkessel zu pfeifen. Doom greift nach ihm, um ihn zum Schweigen zu bringen, aber seine grünen Finger fahren glatt hindurch." CR CR
       "Der Webstuhl verstummt, sein Faden noch auf der Spule. Wer auch immer diese Nähte schließlich repariert, wird etwas zum Arbeiten haben." CR>>

<ROUTINE MSG-WIN-CELL ()
 <TELL "Du gibst der Reserveleitung einen festen Impuls. Der Webstuhl schneidet seine eigene Masche, und der eingeklemmte Türdurchgang fliegt auf. Ein Schauer loser Fäden driftet wie goldene Luftschlangen herab. Dooms Abbild versucht einen Satz zu beenden und kommt so weit wie »Ich imm—«, bevor ein kleiner Funke ihn auslöscht." CR CR
       "Der alte Faden brennt durch, während sich der Türdurchgang beruhigt. Diesmal wird niemand ihn durch einfaches Umlegen eines Schalters schließen können." CR>>

<ROUTINE MSG-END-DIRECT ()
 <TELL "Am Türdurchgang überreicht dir Ms. Marvel den roten Fäustling. »Ein Dankeschön-Geschenk. Anscheinend will sie, dass du ihn behältst, falls du eine kalte Hand retten musst.« Hinter ihr finden die Beiboot-Passagiere bereits ihren Weg nach Hause." CR CR
       "ENDE: DIE LETZTE TÜR BLEIBT OFFEN" CR>>

<ROUTINE MSG-END-ASSISTED ()
 <TELL "Am Türdurchgang zeigt dir Ms. Marvel die Kreidetafel. Unter HELDEN hat eine Kinderhand deinen Namen geschrieben und darunter WINDE. »Ich habe ihr eine Tasse Suppe gegeben«, sagt Ms. Marvel. »Sie hat keine Versprechen gemacht.«" CR CR
       "ENDE: DIE LETZTE TÜR BLEIBT OFFEN" CR>>

<ROUTINE MSG-THEME ()
 <TELL "An einer Naht zwischen den Welten zittert ein loser blauer Faden, als hätte jemand auf der anderen Seite gerade Atem geholt." CR>>

<ROUTINE SUGGEST-ACTIONS ()
 <BW-EARLY-CHOICES>
 <BW-VILLAGE-CHOICES>
 <BW-LATE-CHOICES>
 <BWX-CHOICES>
 <BWD-CHOICES>
 <COND (<AND <NOT ,BW-CHARGED> <IN? ,CELL ,HERE>>
        <CHOICE "bw.cell.retake" "Stromzelle wieder aufheben" "nimm zelle" ,CHOICE-PROGRESS 98>)>
 <COND (<==? ,HERE ,SETUP-DESK>
        <CHOICE "bw.profile.spider" "Als Spider-Man beginnen" "wähle spider-man" ,CHOICE-PROGRESS 100>
        <CHOICE "bw.profile.storm" "Als Storm beginnen" "wähle storm" ,CHOICE-PROGRESS 99>
        <CHOICE "bw.profile.iron" "Als Iron Man beginnen" "wähle iron man" ,CHOICE-PROGRESS 98>)
       (<==? ,HERE ,CAMP>
        <CHOICE "bw.camp.ridge" "Zum geschützten Kamm zurückkehren" "süd" ,CHOICE-RETURN 60>
        <CHOICE "bw.camp.span" "Zur Brücke gehen" "nord" ,CHOICE-PROGRESS 100>
        <CHOICE "bw.camp.helper" "Bei Ms. Marvel nachfragen" "untersuche marvel" ,CHOICE-INVESTIGATE 90>
        <CHOICE "bw.camp.beacon" "Dem Messingfunkfeuer zuhören" "untersuche funkfeuer" ,CHOICE-INVESTIGATE 80>)
       (<==? ,HERE ,SPAN>
        <COND (,EVACUATED
               <CHOICE "bw.span.market" "Zum schrägen Markt überqueren" "nord" ,CHOICE-PROGRESS 100>)
              (T <COND (<NOT ,BW-RESCUE-TRIED>
                          <CHOICE "bw.span.power" "Boot mit deiner Kraft retten" "rette boot" ,CHOICE-PROGRESS 100>)>
                 <CHOICE "bw.span.skiff" "Passagiere und Rettungsleine prüfen" "untersuche beiboot" ,CHOICE-INVESTIGATE 95>
                 <CHOICE "bw.span.winch" "Beiboot mit der Winde einziehen" "ziehe winde" ,CHOICE-PROGRESS 90>)>
        <CHOICE "bw.span.camp" "Zum Rettungslager zurückkehren" "süd" ,CHOICE-RETURN 60>)
       (<==? ,HERE ,MARKET>
        <COND (<NOT ,BW-ALIGNED>
               <COND (,BW-MIRROR-SEEN
                      <CHOICE "bw.market.align" "Spiegel mit der Turmmarkierung ausrichten" "drehe spiegel" ,CHOICE-PROGRESS 100>)
                     (T <CHOICE "bw.market.mirror" "Markierungen auf dem Drehmechanismus-Spiegel studieren" "untersuche spiegel" ,CHOICE-INVESTIGATE 97>)>)>
        <COND (<NOT ,BW-CHARGED>
               <COND (<NOT <FSET? ,CACHE ,OPENBIT>>
                      <CHOICE "bw.market.cache" "Notfall-Vorratskiste öffnen" "öffne kiste" ,CHOICE-INVESTIGATE 96>)
                     (<IN? ,CELL ,CACHE>
                      <CHOICE "bw.market.cell" "Stromzelle nehmen" "nimm zelle" ,CHOICE-PROGRESS 98>)>)>
        <CHOICE "bw.market.shop" "In die Reparaturwerkstatt schlüpfen" "ost" ,CHOICE-INVESTIGATE 90>
        <CHOICE "bw.market.tower" "Treppe zu Dooms Webstuhl hinaufsteigen" "nord" ,CHOICE-PROGRESS 92>
        <CHOICE "bw.market.span" "Zur Brücke zurückkehren" "süd" ,CHOICE-RETURN 60>)
       (<==? ,HERE ,WORKSHOP>
        <COND (<AND <NOT ,BW-CHARGED> <IN? ,CELL ,WINNER>>
               <CHOICE "bw.shop.charge" "Kabel zum Turm mit Strom versorgen" "benutze steckdose" ,CHOICE-PROGRESS 100>)
              (T <CHOICE "bw.shop.socket" "Prüfen, wohin das Notfallkabel führt" "untersuche steckdose" ,CHOICE-INVESTIGATE 90>)>
        <CHOICE "bw.shop.market" "Zum Marktplatz zurückkehren" "west" ,CHOICE-RETURN 95>)
       (<==? ,HERE ,TOWER>
        <COND (<AND ,BW-EVAC-ROUTE ,BW-ALIGNED>
               <CHOICE "bw.tower.light" "Tageslicht nutzen, um die letzte Masche zu lösen" "benutze webstuhl" ,CHOICE-PROGRESS 100>)>
        <COND (<AND ,BW-EVAC-ROUTE ,BW-CHARGED>
               <CHOICE "bw.tower.charge" "Notfallenergie durch den Webstuhl senden" "fokussiere webstuhl" ,CHOICE-PROGRESS 99>)>
        <CHOICE "bw.tower.loom" "Diagramme am Webstuhl lesen" "untersuche webstuhl" ,CHOICE-INVESTIGATE 95>
        <CHOICE "bw.tower.doom" "Dooms Argument für das Schließen der Ausgänge anhören" "examine doom" ,CHOICE-INVESTIGATE 80>
        <CHOICE "bw.tower.market" "Die Treppe zurück zum Markt nehmen" "süden" ,CHOICE-RETURN 90>)>>

;"Landing and ridge."
<ROUTINE MSG-EARLY-OPENING ()
 <TELL "Eine Maschine im Central Park hat euch von der Erde gerissen. Jetzt seid ihr auf Battleworld und hört Hilferufe." CR>>
<ROUTINE MSG-LANDING ()
 <TELL "Gras weicht rotem Stein auf dieser weiten Ebene. Magneto steht am Wrack. Die Rufe kommen von jenseits des Kamms im Norden." CR>>
<ROUTINE MSG-MAGNETO ()
 <TELL "»Der Beyonder hat mich auf eure Seite gestellt«, sagt Magneto. »Er hat einen Preis versprochen, wenn wir unsere Feinde besiegen. Ich sage, wir helfen stattdessen diesen Menschen.« Er zeigt nach Norden." CR>>
<ROUTINE MSG-WRECK ()
 <TELL "Es ist der Ring, der euch hierher gebracht hat. Darin habt ihr zwei Dinge gesehen: Bruchstücke anderer Welten, die Battleworld formen, und eine Explosion, die Doom und Galactus wegschleuderte, als sie den Beyonder herausforderten." CR>>
<ROUTINE MSG-COIL ()
 <TELL "Es ist Draht, der zu einer engen Spirale gewickelt ist. An einem Ende ist ein winziges Schild eingeprägt." CR>>
<ROUTINE MSG-RIDGE ()
 <TELL "Ein Schildrelais steht auf dem Kamm. ">
 <COND (,BW-SHIELD <TELL "Ein Schild bedeckt den Weg nach Norden zum Lager. ">)
       (T <TELL "Kangs Schüsse treffen die Felsen auf dem Weg nach Norden zum Lager. ">)>
 <TELL "Die Ebene liegt im Süden. ">
 <COND (,BW-SHIELD <TELL "Die Schutzdurchgänge liegen im Osten unter dem Schild." CR>)
       (T <TELL "Der ungeschützte Weg nach Osten ist unsicher, bis das Relais repariert ist." CR>)>>
<ROUTINE MSG-RELAY ()
 <COND (,BW-SHIELD <MSG-RELAY-DONE>)
       (T <TELL "Das Relais erzeugt ein Schild, wenn es Strom hat. Sein leerer Schlitz hat genau die Größe einer kleinen Spule und trägt ein Schildzeichen." CR>)>>
<ROUTINE MSG-RELAY-FIXED ()
 <TELL "Klick! Ein Schild fängt Kangs nächsten Schuss ab. Magneto hebt eine Platte aus dem Weg, und Menschen laufen nach Norden zum Lager." CR> <MSG-EARLY-OBJECTIVE>>
<ROUTINE MSG-RELAY-DONE () <TELL "Das Schild summt gleichmäßig über dem Weg. Das Lager ist nach Norden offen." CR>>
<ROUTINE MSG-ATTACK ()
 <TELL "Kangs Schüsse blockieren den Weg zum Lager. Das Schildrelais steht auf dem Kamm, sein Schlitz dunkel und leer." CR>>
<ROUTINE BW-EARLY-CHOICES ()
 <COND (<EQUAL? ,HERE ,LANDING>
        <CHOICE "bw.landing.magneto" "Mit Magneto sprechen" "examine magneto" ,CHOICE-INVESTIGATE 95>
        <CHOICE "bw.landing.wreck" "Das Wrack untersuchen" "examine wreck" ,CHOICE-INVESTIGATE 85>
        <COND (<IN? ,COIL ,LANDING> <CHOICE "bw.landing.coil" "Die Kupferspule aufheben" "take coil" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.landing.ridge" "Zum Kamm gehen" "norden" ,CHOICE-PROGRESS 90>)
       (<EQUAL? ,HERE ,RIDGE> <COND (<NOT ,BW-SHIELD>
                 <COND (<NOT ,BW-SHIELD-POWER-TRIED> <CHOICE "bw.ridge.power" "Den Weg mit eurer Kraft schützen" "focus relay" ,CHOICE-PROGRESS 98>)>
                 <COND (<IN? ,COIL ,RIDGE> <CHOICE "bw.ridge.coil" "Die Spule aufheben" "take coil" ,CHOICE-PROGRESS 99>)>
                 <CHOICE "bw.ridge.relay" "Das beschädigte Relais untersuchen" "examine relay" ,CHOICE-INVESTIGATE 95>
                 <COND (<IN? ,COIL ,WINNER> <CHOICE "bw.ridge.fix" "Die Spule in das Relais einsetzen" "put coil in relay" ,CHOICE-PROGRESS 100>)>)
                (T <CHOICE "bw.ridge.camp" "Den geschützten Weg zum Lager folgen" "norden" ,CHOICE-PROGRESS 100>)>
          <CHOICE "bw.ridge.plain" "Zur Ebene zurückkehren" "süden" ,CHOICE-RETURN 60>)>>

<ROUTINE MSG-EARLY-OBJECTIVE () <TELL "Dooms Gesicht erscheint über dem Lager. »Mein Webstuhl wird eure letzte Heimtür zunähen!« Der Weg nach Norden ist jetzt sicher." CR>>
<ROUTINE MSG-SHIELD-POWER ()
 <COND (<EQUAL? ,RPG-PRESET-INDEX 1> <TELL "Ihr spinnt ein Netzdach zwischen den Felsen und fängt die eintreffenden Schüsse ab, bevor sie den Weg erreichen." CR>)
       (<EQUAL? ,RPG-PRESET-INDEX 2> <TELL "Ihr beschwört einen kreisenden Wind, der die Schüsse harmlos in den Himmel lenkt und den Weg schützt." CR>)
       (T <TELL "Ihr leitet das Feld eurer Rüstung in eine breite Barriere um; Kangs Schüsse flackern dagegen auf und erlöschen." CR>)>>
<ROUTINE MSG-SHIELD-FAIL () <TELL "Kangs Schüsse brechen durch. Das Relais flackert und wird wieder dunkel." CR>>

;"Village."
<ROUTINE MSG-MARKET-SCALES ()
 <COND (<NOT ,BW-WEIGHED> <TELL "Eine Waagschale der Marktwaage hängt schief. ">)
       (T <TELL "Die Marktwaage hängt waagerecht. ">)>
 <TELL "Das Dorf liegt im Westen." CR>>
<ROUTINE MSG-FOUND-CLAPPER ()
 <TELL "Ihr hebt die schiefe Schale an. Ein Messing-Klöppel rollt darunter hervor, schwankend in immer kleineren Kreisen. Seine abgegriffene Schlaufe ist viel zu groß für ein Händlergewicht." CR>>
<ROUTINE MSG-EMPTY-SCALES () <TELL "Die Waagschalen hängen jetzt waagerecht. Ein einziger Apfel lässt die Nadel schwingen." CR>>
<ROUTINE MSG-CLAPPER () <TELL "Eine Schlaufe an einem Ende, eine polierte Stelle auf jeder Seite. Dieser kleine Klöppel hat Jahre damit verbracht, in etwas zu schwingen." CR>>
<ROUTINE MSG-VILLAGE ()
 <TELL "Roter Staub fegt durch das Dorf. Zsaji steht bei einer Glocke. Der Markt liegt im Osten, der Dorfplatz im Norden und der Kreidehof im Westen." CR>
 <COND (<EQUAL? ,BW-SIGNAL-ROUTE 1> <TELL "Eine blaue Flagge ist gehisst. Die Menschen versammeln sich für den Mühlenweg." CR>)
       (<EQUAL? ,BW-SIGNAL-ROUTE 2> <TELL "Eine bernsteinfarbene Flagge ist gehisst. Die Menschen versammeln sich für die Fähre." CR>)>>
<ROUTINE MSG-BELL ()
 <TELL "Die Glocke hängt still. Innen ist ein leerer Haken, wo ihr Klöppel hängen sollte." CR>>
<ROUTINE MSG-BELL-FITTED () <TELL "Die Messingsschlaufe sitzt fest auf dem Haken. Die Glocke ist bereit, damit jemand an ihrem Seil zieht." CR>>
<ROUTINE MSG-ZSAJI ()
 <COND (,BW-BELL-RUNG <TELL "Zsaji zeigt euch, wie man in ihrer Sprache Willkommen sagt. Sie macht Platz auf der Treppe. Dieser Teil braucht keine Übersetzung." CR>)
       (T <TELL "Zsaji zeichnet zwei Hirten in den Staub. Ein leises Pfeifen kommt vom Hügel. Sie zeigt auf die Glocke: Sie haben sich verlaufen und brauchen ein Geräusch, dem sie folgen können." CR>)>>
<ROUTINE MSG-HEALING () <TELL "Zsaji sieht euch, wie ihr den Bluterguss vom Seilabdruck reibt. Sie bietet euch ihre Hand an. Wärme gleitet unter euren Ärmel und der Schmerz lässt nach." CR>>
<ROUTINE MSG-ANSWERING-BELLS () <TELL "Ein Zug schickt einen tiefen Ton in den Staub hinaus. Zwei hohe Pfiffe antworten. Ein Paar Hirten erscheinen mit zusammengebundenen Ärmeln, damit sie sich nicht verlieren. Zsaji schöpft das Abendessen in beide Schüsseln." CR>>
<ROUTINE MSG-ALL-HOME () <TELL "Die beiden Hirten klopfen ihre Löffel im Takt der Glocke gegen ihre leeren Schüsseln. Alle sind wohlbehalten." CR>>
<ROUTINE MSG-VILLAGE-FAREWELL () <TELL "Vom Dorf aus läutet euch eine tiefe Glocke sicher hindurch." CR>>
<ROUTINE BW-VILLAGE-CHOICES ()
 <COND (<==? ,HERE ,MARKET>
        <COND (<NOT ,BW-WEIGHED>
               <CHOICE "bw.market.scales" "Sehen, was die Waage aus dem Gleichgewicht bringt" "examine scales" ,CHOICE-INVESTIGATE 89>)>
        <CHOICE "bw.market.village" "Das Dorf der Heilerin besuchen" "westen" ,CHOICE-INVESTIGATE 88>)
       (<==? ,HERE ,VILLAGE>
        <CHOICE "bw.village.healer" "Bei Zsaji sitzen" "examine zsaji" ,CHOICE-INVESTIGATE 93>
        <COND (<IN? ,CLAPPER ,WINNER>
               <CHOICE "bw.village.fit" "Den Klöppel in die Glocke einhängen" "put clapper in bell" ,CHOICE-PROGRESS 99>)
              (<AND <IN? ,CLAPPER ,BELL> <NOT ,BW-BELL-RUNG>>
               <CHOICE "bw.village.ring" "Die Hirten nach Hause läuten" "pull bell" ,CHOICE-PROGRESS 100>)
              (T <CHOICE "bw.village.bell" "Die Versammlungshaus-Glocke untersuchen" "examine bell" ,CHOICE-INVESTIGATE 92>)>
        <CHOICE "bw.village.market" "Der Gasse zum Markt folgen" "osten" ,CHOICE-RETURN 90>)>
 <COND (<IN? ,CLAPPER ,HERE>
        <CHOICE "bw.clapper.take" "Den Messing-Klöppel aufheben" "take clapper" ,CHOICE-INVESTIGATE 99>)>>

;"Taa II."
<SYNTAX ACCEPT OBJECT = V-BW-ACCEPT>
<SYNTAX REFUSE OBJECT = V-BW-REFUSE>
<SYNONYM TURN REVERSE>

<ROUTINE MSG-BW-OFFER-PRESENCE ()
 <COND (,BW-OFFER-REFUSED <TELL "Dooms abgelehntes Angebot leuchtet noch." CR>)
       (T <TELL "Dooms Angebot leuchtet auf einem Schild." CR>)>>
<ROUTINE MSG-BW-OFFER ()
 <TELL "»Ich kann euch alle nach Hause schicken«, sagt Doom. »Im Gegenzug müsst ihr mir stets gehorchen.«" CR "Schreibt »accept offer«, um das Angebot anzunehmen und die Geschichte zu beenden, oder »refuse offer«, um weiter nach eurem eigenen Weg zu suchen." CR>>
<ROUTINE MSG-BW-OFFER-FIRST ()
 <TELL "Ihr habt die Bedingungen noch nicht gelesen." CR>>
<ROUTINE MSG-BW-ALREADY-REFUSED () <TELL "Ihr habt bereits abgelehnt, eure Freiheit aufzugeben. Doom hat eure Antwort gehört." CR>>
<ROUTINE MSG-BW-REFUSED () <TELL "»Heimat ist kein Geschenk, wenn man die Menschen besitzt, die dort leben«, sagt ihr zu ihm. Dooms Abbild versteinert. »Dann findet euren eigenen Weg.« Das habt ihr vor." CR>>
<ROUTINE MSG-BW-ACCEPT-END ()
 <TELL "Doom schickt alle nach Hause. Die Passagiere laufen zu ihren Familien. Dann knistert seine Stimme in eurem Ohr. »Ich habe eure ersten Befehle.«" CR CR "DAS ENDE: DOOMS HANDEL" CR>>
<ROUTINE MSG-BW-WORLDSHIP ()
 <TELL "Galactus' Schiff summt wie ein singendes Glas. ">
 <COND (,BW-KLAW-FREE <TELL "Klaw steht neben dem offenen Prisma. ">)
       (T <TELL "Klaw ist in einem klaren Prisma gefangen. ">)>
 <TELL "Die Konverterkammer liegt im Norden, der Dock-Anlegesteg im Osten und der Turm im Süden. Eine Leiter führt hinauf zum Aktendeck." CR>>
<ROUTINE MSG-BW-CONVERTER ()
 <TELL "Riesige Rohre summen in der Konverterkammer. Dooms Pläne liegen neben einem Hebel. Die Klangkammer liegt im Süden und die Rückkehrstation im Osten." CR>>
<ROUTINE MSG-BW-KLAW ()
 <COND (,BW-KLAW-FREE <TELL "»Galactus hat den Konverter gebaut, um den Planeten auszusaugen«, sagt Klaw. »Doom wollte diese Kraft stehlen. Ihr könnt sie zurückschicken.«" CR>)
       (T <TELL "Klaw besteht aus Klang. Im Prisma kann er kaum piepsen. »Doom hat mich eingesperrt. Bitte öffnet die Verriegelung!«" CR>)>>
<ROUTINE MSG-BW-KLAW-STRIKE () <TELL "Das Prisma klingt wie ein angeschlagenes Glas. »Bitte tut das nicht noch einmal«, sagt Klaw. Es gibt eine Verriegelung am Prisma." CR>>
<ROUTINE MSG-BW-PRISM ()
 <TELL "Das Prisma fängt jeden Klang, den Klaw macht. Eine Verriegelung an seiner Seite ist mit FREIGABE markiert." CR>>
<ROUTINE MSG-BW-PRISM-OPEN () <TELL "Die Verriegelung ist offen und Klaw ist frei. Das leere Prisma gibt ein winziges, zufriedenes Ping von sich." CR>>
<ROUTINE MSG-BW-FREE ()
 <TELL "Das Prisma öffnet sich wie eine Blume. Klaw tritt heraus und spielt eine Dankmelodie. »Lest Dooms Pläne im nächsten Raum. Ihr könnt die Kraft an Battleworld zurückgeben.«" CR>>
<ROUTINE MSG-BW-PLANS ()
 <TELL "Doom plante, die Kraft zu stehlen, die Galactus aus Battleworld gesogen hat. Die Zeichnung zeigt einen Weg, sie zurückzuschicken: dreht den Hebel auf RÜCKKEHR." CR>>
<ROUTINE MSG-BW-PLANS-HINT () <TELL "Die Pläne sind unter Glas befestigt. Ihr könnt das Diagramm lesen, ohne sie mitzunehmen." CR>>
<ROUTINE MSG-BW-REVERSE ()
 <TELL "Eine Markierung zeigt zum Planeten, die andere weg. Lest Dooms Pläne, um die richtige Einstellung zu finden." CR>>
<ROUTINE MSG-BW-REVERSE-BLOCK ()
 <TELL "Der Hebel könnte die Kraft in beide Richtungen schicken. Lest zuerst Dooms Pläne." CR>>
<ROUTINE MSG-BW-REVERSE-END ()
 <TELL "Ihr dreht die Steuerung auf RÜCKKEHR. Die Rohre singen rückwärts; der Webstuhl gibt seinen Faden frei und die letzte Tür schwingt auf. Überall auf Battleworld leuchten dunkle Fenster wieder auf, als die gestohlene Energie in Häuser und Unterkünfte zurückkehrt." CR CR>
 <COND (,BW-OFFER-REFUSED <TELL "Ihr habt Doom eure Antwort gegeben und einen Weg gefunden zu helfen, ohne eure Freiheit aufzugeben. ">)>
 <COND (,BW-KLAW-FREE <TELL "Klaw schickt einen klaren Ton die Dockbrücke hinunter. Ms. Marvel antwortet mit einem Jubel. " >)>
 <TELL "Die Passagiere überqueren den Heimweg, während die Lampen des Weltenschiffs in ein ruhiges Leuchten übergehen. Dooms Versprechen von Wünschen hat seine Macht über sie verloren: Sie haben ihren eigenen Weg nach Hause gewählt." CR CR "DAS ENDE: DIE LETZTE TÜR BLEIBT OFFEN" CR>>
<ROUTINE BW-LATE-CHOICES ()
 <COND (<EQUAL? ,HERE ,TOWER>
        <COND (<NOT ,BW-OFFER-SEEN> <CHOICE "bw.offer.hear" "Dooms Angebot lesen" "read offer" ,CHOICE-INVESTIGATE 98>)
              (<NOT ,BW-OFFER-REFUSED>
               <CHOICE "bw.offer.accept" "Das Angebot annehmen und die Geschichte beenden" "accept offer" ,CHOICE-PROGRESS 70>
               <CHOICE "bw.offer.refuse" "Dooms Handel ablehnen" "refuse offer" ,CHOICE-PROGRESS 90>)>
        <CHOICE "bw.tower.ship" "Zu Galactus' Weltenschiff übersetzen" "norden" ,CHOICE-INVESTIGATE 85>)
       (<EQUAL? ,HERE ,BW-WORLDSHIP>
        <CHOICE "bw.ship.klaw" "Klaw zuhören" "examine klaw" ,CHOICE-INVESTIGATE 90>
        <COND (<NOT ,BW-KLAW-FREE> <CHOICE "bw.ship.prism" "Das Klangprisma öffnen" "open prism" ,CHOICE-PROGRESS 98>)>
        <CHOICE "bw.ship.converter" "Die Konverterkammer besuchen" "norden" ,CHOICE-PROGRESS 95>
        <CHOICE "bw.ship.tower" "Zum Turm zurückkehren" "süden" ,CHOICE-RETURN 80>)
       (<EQUAL? ,HERE ,BW-CONVERTER>
        <COND (<NOT ,BW-PLAN-READ> <CHOICE "bw.converter.plans" "Dooms Pläne lesen" "read plans" ,CHOICE-INVESTIGATE 99>)
              (,BW-RETURN-READY <CHOICE "bw.converter.reverse" "Die gestohlene Energie zurückgeben" "turn lever" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.converter.gallery" "Zur Klangkammer zurückkehren" "süden" ,CHOICE-RETURN 80>)>>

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
 <TELL "Ergebnis: " N ,SCORE " von " N ,SCORE-MAX " Punkten, in " N ,MOVES>
 <COND (<1? ,MOVES> <TELL " Zug.">) (T <TELL " Zügen.">)>
 <CRLF>
 <TELL "Rang: " <GET ,RANKINGS <+ </ ,SCORE 25> 1>> "." CR>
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

;"The old parcel shelf: a high hatch and a lower return, with one real toy."

<SYNTAX ROLL OBJECT (HELD CARRIED ON-GROUND IN-ROOM) = V-BW-ROLL>
<ROUTINE V-BW-ROLL () <COND (<NOT <PRE-MOVE>> <V-MOVE>)>>


<ROUTINE BW-COUNTER-SHELF-F (R)
 <COND (<AND <EQUAL? .R ,M-BEG> <VERB? TAKE>
             <EQUAL? ,PRSO ,BW-TIN-HORSE> <IN? ,BW-TIN-HORSE ,BW-PARCEL-HATCH>
             <NOT <FSET? ,BW-PARCEL-HATCH ,OPENBIT>>>
        <TELL "Die Stäbe stehen zu eng beieinander. Das Pferd ist außer Reichweite." CR>)
       (<EQUAL? .R ,M-LOOK>
        <TELL "Eine Paketluke ist mit einer Schale auf einem Schiebearm verbunden.">
        <COND (<FSET? ,BW-PARCEL-HATCH ,OPENBIT> <TELL " Die Luke steht offen.">)>
        <COND (<IN? ,BW-TIN-HORSE ,BW-PARCEL-HATCH>
               <TELL " Ein Blechpferd ist darin.">)>
        <TELL " Der Paketbogen liegt im Westen. Marken säumen einen Durchgang im Osten, und Treppen führen hinunter zur Rückgabeschale." CR>)>>

<ROUTINE BW-SHORT-BENCH-F (R)
 <COND (<AND <EQUAL? .R ,M-BEG> <VERB? TAKE> <EQUAL? ,PRSO ,BW-TIN-HORSE>
             <IN? ,BW-TIN-HORSE ,BW-TAVI-BENCH>>
        <TELL "Er ist auf dem Weg, es zurückzugeben. Kein Grund, es wieder mitzunehmen." CR>)
       (<EQUAL? .R ,M-LOOK>
        <TELL "Die kurze Bank war für zwei Personen und ein Paket gedacht. Tavi ">
        <COND (<IN? ,BW-TIN-HORSE ,BW-TAVI-BENCH>
               <TELL "hat die andere Hälfte für seinen Nachbarn freigelassen. Er hält eine Hand auf dem Blechpferd, wo es auf der Bank steht.">)
              (T <TELL "sitzt an einem Ende mit seinem zusammengefalteten Mantel auf dem Schoß. Er wird ihn noch nicht anziehen.">)>
        <TELL " Der Dorfplatz liegt im Osten, die alten Marken im Norden und die Rückgabeschale im Westen." CR>)>>

<ROUTINE BW-PARCEL-SCALE-F ()
 <COND (<VERB? EXAMINE LOOK-ON SEARCH>
        <COND (<IN? ,BW-PARCEL-WEIGHT ,BW-PARCEL-SCALE>
               <TELL "Das kleine Eisengewicht und die Messing-Gegenwaage gleichen sich aus. Niemand dachte daran, das Gewicht mitzunehmen, als sie die Station schlossen." CR>)
              (T <TELL "Ohne das quadratische Gewicht ist die Schale zu leicht, um ihren Anschlag zu berühren." CR>)>)
       (<VERB? TOUCH FIDDLE RUB> <TELL "Die Kanten sind kalt, außer dort, wo ein Daumen die Schale festgehalten hat." CR>)>>

<ROUTINE BW-PARCEL-WEIGHT-F ()
 <COND (<VERB? EXAMINE> <TELL "Auf der Unterseite befindet sich ein erhabenes Quadrat von der Größe des Sitzes in der Waagschale der Luke." CR>)
       (<AND <EQUAL? ,PRSO ,BW-PARCEL-WEIGHT> <VERB? TAKE>
             <IN? ,BW-PARCEL-WEIGHT ,BW-HATCH-DISH> <FSET? ,BW-PARCEL-HATCH ,OPENBIT>>
        <TELL "Schließt zuerst die Luke. Sie wird hart fallen, wenn ihr das Gewicht jetzt hebt." CR>)>>

<ROUTINE BW-PARCEL-HATCH-F ()
 <COND (<EQUAL? ,PRSI ,BW-PARCEL-HATCH>
        <COND (<VERB? PUT PUT-ON> <TELL "Das Regal wird hinter der Luke schmaler. Besser keine weiteren Pakete nach dem Pferd hineinschicken." CR>)>)
       (<VERB? EXAMINE LOOK-INSIDE SEARCH>
        <COND (<IN? ,BW-TIN-HORSE ,BW-PARCEL-HATCH>
               <TELL "Das Blechpferd ist auf das schräge Bett gerollt. Sein nahes Rad fängt das Licht auf, zu weit hinten, um es durch die Stäbe zu berühren." CR>)
              (T <TELL "Auf dem schrägen Bett ist nichts mehr." CR>)>
        <COND (<FSET? ,BW-PARCEL-HATCH ,OPENBIT> <TELL "Das Gewicht auf der Schale hält die Luke offen." CR>)
              (T <TELL "Die Luke ist schwer. Der Arm der Schale hebt sie, wenn ein Gewicht das ferne Ende nach unten zieht." CR>)>)
       (<VERB? OPEN PULL RAISE>
        <COND (<FSET? ,BW-PARCEL-HATCH ,OPENBIT> <TELL "Sie ist bereits offen." CR>)
              (<NOT <IN? ,BW-PARCEL-WEIGHT ,BW-HATCH-DISH>>
               <TELL "Ihr hebt eine Ecke an, aber das volle Gewicht des Verschlusses drückt zurück. Die Waagschale auf ihrem Arm steigt leer auf." CR>)
              (T <FSET ,BW-PARCEL-HATCH ,OPENBIT>
                 <TELL "Die Schale sinkt und die Luke hebt sich frei. Die Öffnung ist breit genug für beide Hände." CR>)>)
       (<VERB? CLOSE LOWER>
        <COND (<NOT <FSET? ,BW-PARCEL-HATCH ,OPENBIT>> <TELL "Die Luke ist bereits geschlossen." CR>)
              (T <FCLEAR ,BW-PARCEL-HATCH ,OPENBIT> <TELL "Ihr führt die Luke auf ihr Lager. Die flache Schale kommt frei." CR>)>)>>

<ROUTINE BW-HATCH-DISH-F ()
 <COND (<EQUAL? ,PRSI ,BW-HATCH-DISH>
        <COND (<VERB? PUT PUT-ON BW-FIT>
               <COND (<EQUAL? ,PRSO ,BW-PARCEL-WEIGHT>
                      <MOVE ,PRSO ,BW-HATCH-DISH>
                      <TELL "Das erhabene Quadrat passt in die Schale. Es senkt sich ein wenig und nimmt das Spiel im Lukenarm auf." CR>)
                     (T <TELL "Das wird nicht flach in der quadratischen Vertiefung sitzen. Ihr behaltet es in der Hand." CR>)>)>)
       (<VERB? EXAMINE TOUCH FIDDLE RUB SEARCH>
        <TELL "Die Schale hat eine quadratische Vertiefung, die genau in der Form des alten Paketgewichts poliert ist." CR>)>>

<ROUTINE BW-TIN-HORSE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Ein Rad wurde mit einer Drahtschlaufe repariert. Zwei verschiedene Hände haben die Mähne bemalt: ein ordentlicher Strich und drei kleine Tupfer über die Kante." CR>)
       (<VERB? WIND TURN BW-TURN MOVE BW-ROLL TOUCH FIDDLE RUB>
        <COND (<IN? ,BW-TIN-HORSE ,BW-PARCEL-HATCH>
               <COND (<FSET? ,BW-PARCEL-HATCH ,OPENBIT>
                      <TELL "Eine leichte Berührung dreht seine Räder. Besser aufheben, bevor es wieder rollt." CR>)
                     (T <TELL "Ihr könnt das kleine Drahtrad sehen, aber eure Finger kommen nicht durch die Stäbe." CR>)>)
              (<IN? ,BW-TIN-HORSE ,BW-TAVI-BENCH> <TELL "Tavi bewegt seine Hand auf die andere Seite des Pferdes, damit es nicht von der Bank rollt." CR>)
              (T <TELL "Ein Rad klickt bei jeder Umdrehung. Ihr wisst, wann seine schlechte Seite kommt, ohne hinschauen zu müssen." CR>)>)>>

<ROUTINE BW-PARCEL-TRAY-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE LOOK-ON>
        <COND (<IN? ,BW-TIN-HORSE ,BW-PARCEL-TRAY>
               <TELL "Das Blechpferd ruht auf dem Filz und zeigt zum falschen Ende der Schale." CR>)
              (T <TELL "Ein Paket, das hier landet, würde gerade weit genug laufen, um auf die Filzrolle zu treffen, und nicht über die ferne Kante fallen." CR>)>)
       (<VERB? TOUCH FIDDLE RUB KNOCK> <TELL "Ihr hört das Rauschen des Filzes, wo ihr einen Holzknall erwarten würdet." CR>)>>

<ROUTINE BW-PARCEL-SLIDER-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "Der Schieber läuft die Länge des Regals. Wenn ihr ihn zu euch zieht, kippt das hohe Paketbett in die Rückgabeschale." CR>)
       (<VERB? PULL MOVE>
        <COND (<IN? ,BW-TIN-HORSE ,BW-PARCEL-HATCH>
               <MOVE ,BW-TIN-HORSE ,BW-PARCEL-TRAY>
               <TELL "Das Brett kommt mit einem trockenen Schaben auf euch zu. Klick, klick, klick: Das kleine Pferd rollt das leere Paketbett hinunter und stoppt auf dem Filz." CR>)
              (T <TELL "Das Brett senkt sich und kehrt zurück. Auf dem Paketbett ist nichts mehr, das herausgekippt werden könnte." CR>)>)
       (<VERB? PUSH>
        <TELL "Es geht bündig mit der Wand. Der Griff bleibt heraus, damit ihr das Brett zu euch ziehen könnt." CR>)>>

<ROUTINE BW-LOAN-ARROW-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "Der Pfeil ist auf der Unterseite jeder Stufe aufgemalt, damit eine Person, die mit einem Paket hinunterkommt, ihn lesen kann. Unter der Spitze: RÜCKGABEN." CR>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Die weißen Kanten fühlen sich an wie Salz auf einem Mantelärmel." CR>)>>

<ROUTINE BW-CLAIM-CLIPS-F ()
 <COND (<VERB? EXAMINE READ SEARCH>
        <TELL "Unter einem Eintrag in der Liste hat jemand ein kleines Pferd mit vier ungleichmäßigen Beinen hinzugefügt. Der Name daneben ist TAVI. Ein Pfeil zeigt den Durchgang zur Bank hinunter." CR>)
       (<VERB? TOUCH FIDDLE RUB PULL>
        <TELL "Eine leere Klammer schnappt zu. Die Menschen nahmen die Marken diesmal mit, anstatt sie für den nächsten Zug zurückzulassen." CR>)>>

<ROUTINE BW-TAVI-RETURN ()
 <MOVE ,BW-TIN-HORSE ,BW-TAVI-BENCH>
 <TELL "Tavi dreht das Pferd um, damit es auf eigenen Rädern vor ihm steht. »Lina hat es mir nur bis zum Abendessen geliehen. Sie wird wissen, warum ich zu spät bin, wenn sie das Rad sieht.« Er zieht endlich seinen Mantel an." CR>>

<ROUTINE BW-TAVI-F ()
 <COND (<AND <EQUAL? ,PRSI ,BW-TAVI> <VERB? GIVE>>
        <COND (<EQUAL? ,PRSO ,BW-TIN-HORSE> <BW-TAVI-RETURN>)
              (T <TELL "Tavi prüft eure Hand, dann den Boden hinter euch. »Nicht meins. Ich warte auf etwas, das ich geliehen habe.«" CR>)>)
       (<VERB? OPEN CLOSE SEARCH>
        <TELL "Tavi bewegt seine Hände näher zusammen. »Was macht ihr da?«" CR>)
       (<VERB? EXAMINE TALK TELL ASK HELLO ANSWER LISTEN>
        <COND (<IN? ,BW-TIN-HORSE ,BW-TAVI-BENCH>
               <TELL "»Glaubt ihr, sie wird es vor dem Abendessen rennen lassen wollen?« Tavi rollt das Pferd über ein Knie und stoppt es, bevor es die Kante erreicht." CR>)
              (T <TELL "»Lina hat mich ihr Pferd nehmen lassen, während sie gepackt hat. Es ist das alte Paketregal hinuntergegangen.« Tavi drückt die Ecken seines Mantels zusammen. »Ich möchte nicht, dass sie denkt, ich habe aufgehört zu suchen.«" CR>)>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)>>

<ROUTINE BW-TAVI-BENCH-F ()
 <COND (<AND <EQUAL? ,PRSI ,BW-TAVI-BENCH> <EQUAL? ,PRSO ,BW-TIN-HORSE>
             <VERB? PUT PUT-ON BW-FIT>> <BW-TAVI-RETURN>)
       (<VERB? EXAMINE>
        <TELL "Alter Filz auf dem Sitz hält kleine runde Dinge am Rollen. Am anderen Ende ist noch Platz." CR>)
       (<VERB? SIT ENTER BOARD CLIMB-ON>
        <COND (<IN? ,BW-TIN-HORSE ,BW-TAVI-BENCH>
               <TELL "Tavi rückt beiseite, um eine freie Stelle im Filz zu lassen, eine Handbreit vom Pferd entfernt." CR>)
              (T <TELL "Der Junge rückt seine Füße, damit ihr euch setzen könnt. Einen Moment lang beobachtet ihr beide den Durchgang, falls jemand suchen kommt." CR>)>)>>
