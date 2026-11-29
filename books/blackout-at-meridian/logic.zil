;"Adventure state and action handlers."
<GLOBAL HERO-CLASS 0>
<GLOBAL RESCUED <>>
<GLOBAL DISABLED <>>
<GLOBAL BOOSTED <>>
<GLOBAL MD-LAMP-AIMED <>>
<GLOBAL MD-BRIDGE-CALL 0>
<CONSTANT TRAM-INTENSITY 20>
<CONSTANT CONSOLE-INTENSITY 20>
<GLOBAL DRONE-STATS <ITABLE 32 0>>

;"Command-only saves from before pre-game setup used a fixed yellow
  console check. Keep it for the resumed session, not just during replay."
<GLOBAL MERIDIAN-LEGACY-CONSOLE <>>
<ROUTINE RPG-RESTORE-LEGACY ()
 <SETG MERIDIAN-LEGACY-CONSOLE T>>

<ROUTINE V-BOOK-HELP ()
 <MSG-HELP-HOW>
 <COND (<0? ,HERO-CLASS> <MSG-HELP-UNREGISTERED>)
       (<NOT ,RESCUED> <MSG-HELP-RESCUE <EQUAL? ,HERE ,BRIDGE>>)
       (,MD-RELAY <MD-CITY-HELP>)
       (T <MSG-HELP-RELAY>)>>

<ROUTINE V-BOOK-LISTEN ()
 <COND (<EQUAL? ,HERE ,DISPATCH> <MSG-LISTEN-DISPATCH>)
       (<EQUAL? ,HERE ,BRIDGE>
        <COND (<MD-BRIDGE-CALL-AVAILABLE?> <MD-NOTICE-BRIDGE-CALL>)
              (T <MSG-LISTEN-BRIDGE>)>)
       (<NOT <EQUAL? ,HERE ,RELAY>> <TELL "Listen to anything nearby that seems worth checking. Across the city, rain is still falling." CR>)
       (,DISABLED <MSG-LISTEN-RELAY-DRONE-DOWN>)
       (<MD-DRONE-WATCHING-WALL?>
        <TELL "The rotors whine against the far wall, not over the lever. The console's hum is close enough to feel" ,PERIOD>)
       (T <MSG-LISTEN-RELAY>)>>

<ROUTINE HERO-PRINT-NAME ()
 <COND (<NAMED?> <PRINT-NAME>) (T <MSG-DEFAULT-NAME>)>>

<ROUTINE HERO-PRINT-CLASS () <RPG-PRESET-TITLE ,HERO-CLASS>>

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

<ROUTINE ROOM-BEG ()
 <COND (<SCENE-REACTION> <RTRUE>) (<AND <VERB? LEAP> <NOT ,PRSO>>
        <COND (<EQUAL? ,HERE ,BRIDGE> <MSG-LEAP-BRIDGE>)
              (T <MSG-LEAP-IDLE>)>)
       (<AND <VERB? SWIM> <NOT ,PRSO>> <PERFORM ,V?SWIM ,RIVER> <RTRUE>)>>

<ROUTINE DISPATCH-F (RARG)
 <COND (<EQUAL? .RARG ,M-BEG> <ROOM-BEG>)
       (<EQUAL? .RARG ,M-LOOK>
        <COND (<0? ,HERO-CLASS>
               <MSG-SETUP>)
              (T
               <MSG-DISPATCH-LOOK-REGISTERED>)>
        <CRLF>)>>

<ROUTINE BRIDGE-F (RARG)
 <COND (<EQUAL? .RARG ,M-BEG> <ROOM-BEG>)
       (<EQUAL? .RARG ,M-ENTER>
        <COND (<AND <MD-BRIDGE-CALL-AVAILABLE?> <0? ,MD-BRIDGE-CALL>>
               <ENABLE <QUEUE I-MD-BRIDGE-CALL 3>>)>
        <RFALSE>)
       (<EQUAL? .RARG ,M-LOOK>
        <MSG-BRIDGE-LOOK-START>
        <COND (,RESCUED <MSG-BRIDGE-LOOK-RESCUED>)
              (T <MSG-BRIDGE-LOOK-HANGING>)>
        <MSG-BRIDGE-STRAP>
        <MSG-BRIDGE-LOOK-END>)>>

<ROUTINE RELAY-F (RARG)
 <COND (<EQUAL? .RARG ,M-BEG> <ROOM-BEG>)
       (<EQUAL? .RARG ,M-LOOK>
        <MSG-RELAY-LOOK-START>
        <COND (,DISABLED <MSG-RELAY-LOOK-DRONE-DOWN>)
              (T <MSG-RELAY-LOOK-DRONE-UP>)>
        <TELL "A hinged inspection lamp juts out beside the door. ">
        <COND (,BOOSTED <MSG-RELAY-LOOK-KIT-EMPTY>)
              (T <MSG-RELAY-LOOK-KIT-FULL>)>)>>

<ROUTINE PROFILE-F ()
 <COND (<VERB? EXAMINE READ>
        <RPG-PRESET-SUMMARY <PROFILE-CLASS ,PRSO>>
        <COND (<==? ,HERO-CLASS <PROFILE-CLASS ,PRSO>> <MSG-PROFILE-IS-YOURS>)
              (<0? ,HERO-CLASS> <MSG-PROFILE-TO-CHOOSE>)>
        <CRLF> <RTRUE>)
       (<VERB? TAKE> <MSG-PROFILE-TAKE>)
       (<VERB? RPG-CHOOSE USE>
        <COND (<NOT <0? ,HERO-CLASS>>
               <MSG-CHOOSE-ALREADY-1> <HERO-PRINT-CLASS>
               <MSG-CHOOSE-ALREADY-2> <RTRUE>)>
        <COND (<NOT <RPG-SELECT-PRESET <PROFILE-CLASS ,PRSO>>> <RFALSE>)>
        <SETG HERO-CLASS ,RPG-PRESET-INDEX>
        <MSG-CHOOSE-REGISTERED-1> <HERO-PRINT-CLASS> <MSG-CHOOSE-REGISTERED-2>
        <PRINT-SHEET ,HERO>
        <RPG-BEGIN ,OPEN-MISSION> <RTRUE>)
       (<VERB? RPG-ATTACK> <MSG-PROFILE-ATTACK>)>>

<ROUTINE PROFILE-CLASS (OBJ)
 <COND (<EQUAL? .OBJ ,VANGUARD> 1) (<EQUAL? .OBJ ,ARC> 2) (T 3)>>

<ROUTINE DUTY-BOARD-F ()
 <COND (<VERB? EXAMINE READ>
        <COND (<0? ,HERO-CLASS> <MSG-BOARD-LOOK-UNREGISTERED>)
              (<==? ,HERO-CLASS 1> <MSG-BOARD-LOOK-BULWARK>)
              (<==? ,HERO-CLASS 2> <MSG-BOARD-LOOK-ARC>)
              (T <MSG-BOARD-LOOK-LENS>)>)
       (<VERB? TAKE MOVE PUSH> <MSG-DUTY-BOARD-TAKE>)
       (<VERB? RPG-ATTACK> <MSG-DUTY-BOARD-ATTACK>)>>

<ROUTINE WINDOW-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
        <MSG-WINDOW-EXAMINE>)
       (<VERB? OPEN> <MSG-WINDOW-OPEN>)
       (<VERB? CLOSE> <MSG-WINDOW-CLOSE>)
       (<VERB? RUB> <MSG-WINDOW-RUB>)
       (<VERB? RPG-ATTACK> <MSG-WINDOW-ATTACK>)>>

<ROUTINE SHEET-F ("AUX" STATUS)
 <COND (<AND <VERB? RPG-ATTACK> <NOT <EQUAL? ,PRSO ,DOSSIER>>> <RFALSE>)
       (<VERB? EXAMINE READ>
        <MSG-SHEET-HERO> <HERO-PRINT-NAME>
        <COND (<0? ,HERO-CLASS> <MSG-SHEET-UNREGISTERED> <RTRUE>)>
        <MSG-SHEET-OPEN-CLASS> <HERO-PRINT-CLASS> <MSG-SHEET-CLOSE-CLASS> <PRINT-SHEET ,HERO> <RTRUE>)
       (<VERB? RPG-NAME>
        <SET STATUS <ASK-NAME>>
        <COND (<0? .STATUS> <MSG-NAME-REFUSED-1> <HERO-PRINT-NAME> <MSG-NAME-REFUSED-2>)
              (<==? .STATUS 1> <MSG-NAME-BLANK-1> <HERO-PRINT-NAME> <MSG-NAME-BLANK-2>)
              (T <MSG-NAME-STORED> <HERO-PRINT-NAME> <CRLF>)>
        <RTRUE>)
       (<VERB? DROP PUT PUT-ON GIVE THROW>
        <MSG-SHEET-DROP>)
       (<VERB? RPG-ATTACK> <MSG-SHEET-ATTACK>)>>

<ROUTINE HERO-RESCUE-ATTR ()
 <COND (<==? ,HERO-CLASS 1> <MSG-CHECK-STRENGTH> ,A-STRENGTH)
       (<==? ,HERO-CLASS 2> <MSG-CHECK-AGILITY> ,A-AGILITY)
       (T <MSG-CHECK-POWER> ,A-POWER)>>

<ROUTINE MD-STRAP-TAUT? () <IN? ,MD-RESCUE-STRAP ,RAILS>>

<ROUTINE MD-RESCUE-STRAP-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-RESCUE-STRAP>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (<MD-STRAP-TAUT?>
               <TELL "The strap holds the tram against the rail. The old cable no longer jerks when the carriage moves" ,PERIOD>)
              (T <TELL "A bright orange strap with a hook at each end. One fits the tram's grab bar; the other could clip around an unbroken rail" ,PERIOD>)>)
       (<AND <MD-STRAP-TAUT?> <VERB? TAKE UNTIE>>
        <COND (,RESCUED <TELL "Leave the strap in place for the repair crew" ,PERIOD>)
              (<ITAKE> <TELL "You unclip the strap. The tram swings again" ,PERIOD>)>
        <RTRUE>)
       (<VERB? TIE PUT-ON>
        <COND (,RESCUED <TELL "The passengers are safe. Leave the tram for the repair crew" ,PERIOD>)
              (<NOT <EQUAL? ,PRSI ,RAILS>>
               <TELL "The strap needs something solid that won't swing along with the tram. Try a rail on the bridge" ,PERIOD>)
              (<MD-STRAP-TAUT?> <TELL "The strap is already holding the tram steady" ,PERIOD>)
              (<NOT <HELD? ,MD-RESCUE-STRAP>> <TELL "Pick up the orange strap first" ,PERIOD>)
              (T <MOVE ,MD-RESCUE-STRAP ,RAILS>
                 <FSET ,MD-RESCUE-STRAP ,NDESCBIT>
                 <TELL "You clip one hook to the tram's grab bar and the other to a solid rail. The carriage stops swinging. Below you, the chief moves the net underneath the children and gives you a thumbs-up" ,PERIOD>)>)
       (<VERB? USE> <TELL "Tie the strap to the rail to steady the carriage" ,PERIOD>)>>

<ROUTINE TRAM-F ()
 <COND (<NOT <EQUAL? ,PRSO ,TRAM>> <RFALSE>)
       (<VERB? EXAMINE LOOK-INSIDE>
        <COND (,RESCUED <MSG-TRAM-EXAMINE-RESCUED>)
              (T <MSG-TRAM-EXAMINE>)>)
       (<VERB? LISTEN>
        <COND (,RESCUED <MSG-TRAM-LISTEN-RESCUED>)
              (T <MSG-TRAM-LISTEN>)>)
       (<VERB? PUSH> <MSG-TRAM-PUSH>)
       (<VERB? RPG-ATTACK> <MSG-TRAM-ATTACK>)
       (<VERB? TAKE CLIMB-ON CLIMB-FOO THROUGH USE>
        <COND (,RESCUED <MSG-TRAM-RESCUE-RESCUED>)
              (T <MSG-TRAM-TRY-RESCUE>)>)
       (<VERB? RPG-RESCUE PULL MOVE RAISE>
        <COND (<0? ,HERO-CLASS> <MSG-TRAM-RESCUE-UNREGISTERED> <RTRUE>)>
        <COND (,RESCUED <MSG-TRAM-RESCUE-RESCUED>)
              (<OR <MD-STRAP-TAUT?> <FASERIP-FEAT ,HERO <HERO-RESCUE-ATTR> ,TRAM-INTENSITY>>
               <SETG RESCUED T> <GAIN ,HERO ,A-KARMA 10>
               <MSG-TRAM-RESCUED-NOW>)
              (T <MSG-TRAM-RESCUE-FAILED> <HERO-HURT 5>)>
        <RTRUE>)>>

<ROUTINE CREW-F ()
 <COND (<VERB? EXAMINE>
        <COND (,RESCUED <MSG-CREW-EXAMINE-RESCUED>)
              (T <MSG-CREW-EXAMINE>)>)
       (<VERB? TELL HELLO ANSWER YELL>
        <COND (<AND <VERB? TELL> ,PRSI> <MSG-CREW-TOPIC ,PRSI>)
              (,RESCUED <MSG-CREW-TELL-RESCUED>)
              (T <MSG-CREW-TELL>)>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)
       (<VERB? RPG-ATTACK> <MSG-CREW-ATTACK>)
       (<VERB? LISTEN>
        <COND (<MD-BRIDGE-CALL-AVAILABLE?> <MD-NOTICE-BRIDGE-CALL>)
              (T <MSG-CREW-LISTEN>)>)>>

<ROUTINE RAILS-F ()
 <COND (<VERB? EXAMINE> <MSG-RAILS-EXAMINE>)
       (<AND <EQUAL? ,PRSO ,RAILS> <VERB? KNOCK>>
        <COND (<MD-BRIDGE-CALL-AVAILABLE?>
               <SETG MD-BRIDGE-CALL 2>
               <TELL "You knock twice on the rail. The boy below knocks twice on the rail post, then lets go of his foil blanket long enough to wave. This time you can see him smile" ,PERIOD>)
              (T <TELL "The steel rings once and the wind takes it" ,PERIOD>)>)
       (<VERB? LEAP> <PERFORM ,V?SWIM ,RIVER> <RTRUE>)
       (<VERB? CLIMB-ON CLIMB-FOO CLIMB-UP> <MSG-RAILS-CLIMB-ON>)
       (<VERB? TAKE PULL MOVE PUSH RAISE> <MSG-RAILS-TAKE>)
       (<VERB? RUB> <MSG-RAILS-RUB>)
       (<VERB? RPG-ATTACK> <MSG-RAILS-ATTACK>)>>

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

<ROUTINE CABLE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,CABLE>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (,RESCUED <MSG-CABLE-EXAMINE-RESCUED>)
              (T <MSG-CABLE-EXAMINE>)>)
       (<VERB? LISTEN> <MSG-CABLE-LISTEN>)
       (<VERB? RUB> <MSG-CABLE-RUB>)
       (<VERB? RPG-ATTACK> <MSG-CABLE-ATTACK>)
       (<VERB? TAKE CLIMB-ON CLIMB-FOO CLIMB-UP>
        <COND (,RESCUED <MSG-CABLE-TAKE-RESCUED>)
              (T <MSG-CABLE-TRY-RESCUE>)>)
       (<VERB? PULL MOVE RAISE RPG-RESCUE>
        <COND (,RESCUED <MSG-CABLE-TAKE-RESCUED>)
              (T <PERFORM ,V?RPG-RESCUE ,TRAM>)>
        <RTRUE>)>>

<ROUTINE MD-DRONE-WATCHING-WALL? ()
 <AND <EQUAL? ,HERE ,RELAY> ,MD-LAMP-AIMED <NOT ,DISABLED>>>

<ROUTINE MD-INSPECTION-LAMP-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-INSPECTION-LAMP>> <RFALSE>)
       (<VERB? EXAMINE LOOK-BEHIND>
        <COND (,MD-LAMP-AIMED
               <TELL "Its bright oval is on the far wall. The hinge can swing back toward the doorway" ,PERIOD>)
              (T <TELL "It throws a sharp oval across the threshold. The drone's red eye flicks to the beam each time rain crosses it. The lamp swivels on a hinge" ,PERIOD>)>)
       (<AND <VERB? MOVE PUSH TURN> <NOT ,PRSI>>
        <COND (,MD-LAMP-AIMED
               <SETG MD-LAMP-AIMED <>>
               <TELL "You swing the lamp back to the doorway.">
               <COND (<NOT ,DISABLED> <TELL " The drone leaves the wall and hangs in front of the lever again.">)>
               <CRLF>)
              (T <SETG MD-LAMP-AIMED T>
                 <TELL "You swing the lamp toward the far wall. The patch of light skates across the concrete.">
                 <COND (<NOT ,DISABLED>
                        <TELL " The red eye follows it, then stays there, searching the wall. The lever is clear.">)>
                 <CRLF>)>
        <RTRUE>)
       (<VERB? TAKE> <TELL "It's fixed to the wall, but the hinge moves" ,PERIOD>)>>

;"The parser dispatches an indirect object's handler first. A drone
  mentioned as an instrument is not an attack target."
;"A failed or answered strike lets the drone counter while it still flies."
<ROUTINE DRONE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,DRONE>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (,DISABLED <MSG-DRONE-EXAMINE-DISABLED>)
              (T <MSG-DRONE-EXAMINE <STAT ,DRONE-STATS ,A-HEALTH> <MAX-STAT ,DRONE-STATS ,A-HEALTH>>)>)
       (<VERB? LISTEN>
        <COND (,DISABLED <MSG-DRONE-LISTEN-DISABLED>) (T <MSG-DRONE-LISTEN>)>)
       (<VERB? TELL HELLO ANSWER YELL>
        <COND (,DISABLED <MSG-DRONE-TELL-DISABLED>)
              (T <MSG-DRONE-TELL>)>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)
       (<VERB? TAKE RUB PUSH PULL MOVE>
        <COND (,DISABLED <MSG-DRONE-TAKE-DISABLED>)
              (T <MSG-DRONE-TAKE>)>)
       (<VERB? RPG-DISABLE>
        <COND (,DISABLED <MSG-DRONE-DISABLE-DISABLED>) (T <PERFORM ,V?RPG-ATTACK ,DRONE>)> <RTRUE>)
       (<VERB? RPG-ATTACK>
        <COND (<0? ,HERO-CLASS> <MSG-DRONE-ATTACK-UNREGISTERED> <RTRUE>)>
        <COND (,DISABLED <MSG-DRONE-ATTACK-DISABLED> <RTRUE>)>
        <MSG-DRONE-CHECK>
        <COND (<CHECK ,HERO ,A-FIGHTING 0 1>
               <LOSE ,DRONE-STATS ,A-HEALTH <STAT ,HERO ,A-POWER>>
               <COND (<0? <STAT ,DRONE-STATS ,A-HEALTH>>
                      <SET-STAT ,DRONE-STATS ,A-HEALTH 0> <SETG DISABLED T> <GAIN ,HERO ,A-KARMA 10>
                      <MSG-DRONE-DOWN>)
                     (T <MSG-DRONE-HIT <STAT ,DRONE-STATS ,A-HEALTH> <MAX-STAT ,DRONE-STATS ,A-HEALTH>>)>)
              (T <MSG-DRONE-MISS>)>
        <COND (<NOT ,DISABLED> <MSG-DRONE-COUNTER> <HERO-HURT 10>)>
        <RTRUE>)>>

<ROUTINE CONSOLE-F ("AUX" DISTRACTED)
 <COND (<NOT <EQUAL? ,PRSO ,CONSOLE>> <RFALSE>)
       (<VERB? EXAMINE OPEN LOOK-INSIDE SEARCH>
        <MSG-CONSOLE-EXAMINE>
        <COND (<MD-DRONE-WATCHING-WALL?>
               <TELL " The drone is watching the light on the far wall. You can reach the lever while it looks away" ,PERIOD>)
              (<NOT ,DISABLED>
               <MSG-CONSOLE-EXAMINE-NOT-DISABLED> <CRLF>
               <FASERIP-CHALLENGE ,CONSOLE-INTENSITY
                <COND (,MERIDIAN-LEGACY-CONSOLE 2)
                      (T <FASERIP-REQUIRED <FASERIP-COLUMN <STAT ,HERO ,A-REASON>> ,CONSOLE-INTENSITY>)>>)
              (T <CRLF>)>)
       (<VERB? RUB LISTEN> <MSG-CONSOLE-RUB>)
       (<VERB? TAKE> <MSG-CONSOLE-TAKE>)
       (<VERB? RPG-ATTACK> <MSG-CONSOLE-ATTACK>)
       (<VERB? RPG-DISABLE PULL MOVE PUSH TURN USE>
        <COND (<0? ,HERO-CLASS> <MSG-CONSOLE-DISABLE-UNREGISTERED> <RTRUE>)>
        <COND (,MD-CLEAR
               <MD-CITY-ENDING>
               <MSG-CONSOLE-WIN-START> <HERO-PRINT-NAME> <MSG-CONSOLE-WIN-END>
               <FINISH>)
              (,MD-RELAY
               <TELL "The relay is waiting for the city's clearance. The river stairs are west from the bridge." CR>
               <MD-CITY-HELP>)
              (<OR ,DISABLED <SET DISTRACTED <MD-DRONE-WATCHING-WALL?>> <HERO-CHECK-REASON>>
               <COND (.DISTRACTED
                      <TELL "You reach the lever while the drone searches the wall. As the bypass takes over, it folds its rotors and settles to the floor without a shot" ,PERIOD>)>
               <SETG DISABLED T> <SET-STAT ,DRONE-STATS ,A-HEALTH 0> <GAIN ,HERO ,A-KARMA 20>
               <SETG MD-RELAY T>
               <TELL "The console wakes. The guard's last order was to hold the relay until the streets were clear. The crews need to clear both district feeds before the city can take power. The rescue crew opens the river stairs west from the bridge. (Karma +20.)" CR>)
              (T <MSG-CONSOLE-COUNTER> <HERO-HURT 10>)>
        <RTRUE>)>>

<ROUTINE HERO-CHECK-REASON ()
 <MSG-CHECK-REASON>
 <COND (,MERIDIAN-LEGACY-CONSOLE <CHECK ,HERO ,A-REASON 0 2>)
       (T <FASERIP-FEAT ,HERO ,A-REASON ,CONSOLE-INTENSITY>)>>

<ROUTINE KIT-F ()
 <COND (<NOT <EQUAL? ,PRSO ,SUPPLIES>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (,BOOSTED <MSG-KIT-EXAMINE-BOOSTED>)
              (T <MSG-KIT-EXAMINE>)>)
       (<VERB? OPEN LOOK-INSIDE SEARCH>
        <COND (,BOOSTED <MSG-KIT-EXAMINE-BOOSTED>)
              (T <MSG-KIT-OPEN>)>)
       (<VERB? TAKE> <MSG-KIT-TAKE>)
       (<VERB? RPG-ATTACK> <MSG-KIT-ATTACK>)
       (<VERB? RPG-POWER USE>
        <COND (<0? ,HERO-CLASS> <MSG-KIT-POWER-UNREGISTERED> <RTRUE>)>
        <COND (,BOOSTED <MSG-KIT-POWER-BOOSTED>)
              (<NOT <L? <STAT ,HERO ,A-HEALTH> <MAX-STAT ,HERO ,A-HEALTH>>> <MSG-KIT-UNHURT>)
              (<SPEND ,HERO ,A-KARMA 10>
               <SETG BOOSTED T>
               <MSG-KIT-USED <GAIN ,HERO ,A-HEALTH 20> <STAT ,HERO ,A-HEALTH> <MAX-STAT ,HERO ,A-HEALTH> <STAT ,HERO ,A-KARMA>>)
              (T <MSG-KIT-NO-KARMA <STAT ,HERO ,A-KARMA>>)>
        <RTRUE>)>>

<ROUTINE RAIN-F ()
 <COND (<VERB? EXAMINE>
        <COND (<EQUAL? ,HERE ,DISPATCH> <MSG-RAIN-DISPATCH>)
              (<EQUAL? ,HERE ,BRIDGE> <MSG-RAIN-BRIDGE>)
              (T <MSG-RAIN-EXAMINE>)>)
       (<VERB? LISTEN> <MSG-RAIN-LISTEN>)
       (<VERB? SMELL> <MSG-RAIN-SMELL>)
       (<VERB? TAKE RUB> <MSG-RAIN-TAKE>)>>

<ROUTINE CITY-F ()
 <COND (<VERB? EXAMINE> <MSG-CITY-EXAMINE>)
       (<VERB? LISTEN> <MSG-CITY-LISTEN>)>>

<ROUTINE RIVER-F ()
 <COND (<VERB? EXAMINE> <MSG-RIVER-EXAMINE>)
       (<VERB? SWIM LEAP THROUGH> <MSG-RIVER-SWIM>)
       (<VERB? DRINK> <MSG-RIVER-DRINK>)
       (<VERB? LISTEN> <MSG-RIVER-LISTEN>)>>

<ROUTINE BRIDGE-SPAN-F ()
 <COND (<VERB? EXAMINE>
        <COND (<EQUAL? ,HERE ,DISPATCH> <MSG-BRIDGE-SPAN-DISPATCH>)
              (<EQUAL? ,HERE ,BRIDGE> <MSG-BRIDGE-SPAN-BRIDGE>)
              (T <MSG-BRIDGE-SPAN-EXAMINE>)>)
       (<VERB? THROUGH CLIMB-ON WALK-TO>
        <COND (<EQUAL? ,HERE ,DISPATCH> <WALK-TO-BRIDGE>)
              (<EQUAL? ,HERE ,RELAY> <WALK-TO-BRIDGE>)
              (T <MSG-BRIDGE-SPAN-THROUGH>)>
        <RTRUE>)
       (<VERB? LEAP> <PERFORM ,V?SWIM ,RIVER> <RTRUE>)>>

<ROUTINE DISTANT-TRAM-F ()
 <COND (<VERB? EXAMINE> <MSG-DISTANT-TRAM-EXAMINE>)
       (<VERB? RPG-RESCUE> <MSG-DISTANT-TRAM-RESCUE>)>>

<ROUTINE STATION-F ()
 <COND (<VERB? EXAMINE>
        <COND (<EQUAL? ,HERE ,RELAY> <MSG-STATION-INSIDE>)
              (T <MSG-STATION-EXAMINE>)>)
       (<VERB? THROUGH WALK-TO>
        <COND (<EQUAL? ,HERE ,RELAY> <MSG-STATION-ALREADY-INSIDE>) (T <WALK-TO-RELAY>)>
        <RTRUE>)
       (<VERB? LISTEN> <MSG-STATION-LISTEN>)>>

<ROUTINE STATION-DOOR-F ()
 <COND (<VERB? EXAMINE> <MSG-STATION-DOOR-EXAMINE>)
       (<VERB? CLOSE LOCK> <MSG-STATION-DOOR-CLOSE>)
       (<VERB? OPEN> <MSG-STATION-DOOR-OPEN>)
       (<VERB? KNOCK> <MSG-STATION-DOOR-KNOCK>)
       (<VERB? THROUGH>
        <COND (<EQUAL? ,HERE ,RELAY> <WALK-TO-BRIDGE>) (T <WALK-TO-RELAY>)>
        <RTRUE>)>>
