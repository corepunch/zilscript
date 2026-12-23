;"The relay guard and its reactions."

<OBJECT DRONE (IN RELAY) (FLAGS ACTORBIT) (DESCFCN DRONE-F) (ACTION DRONE-F)
 (DESC "guard drone")
 (SYNONYM DRONE EYE GUARD ROBOT)
 (ADJECTIVE GUARD RED)>

<ROUTINE DRONE-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (,DISABLED <TELL CTHE ,DRONE " lies dark on the floor.">)
              (<MD-DRONE-WATCHING-WALL?> <TELL CTHE ,DRONE " watches the far wall. The lever is clear.">)
              (T <TELL CA ,DRONE " blocks the lever. Its eye follows the light.">)>
        <CRLF> <RTRUE>)
       (.CONTEXT <RFALSE>)
       (<NOT <EQUAL? ,PRSO ,DRONE>> <RFALSE>)
       (<VERB? MD-DISTRACT>
        <COND (,DISABLED <MSG-DRONE-EXAMINE-DISABLED>)
              (<EQUAL? ,PRSI ,MD-INSPECTION-LAMP> <MD-AIM-LAMP>)
              (<MD-DRONE-WATCHING-WALL?> <TELL "Its eye is fixed on the wall. The lever is clear." CR>)
              (T <TELL "It ignores your voice. A glint from the lamp makes its red eye twitch." CR>)>)
       (<VERB? EXAMINE>
        <COND (,DISABLED <MSG-DRONE-EXAMINE-DISABLED>)
              (<MD-DRONE-WATCHING-WALL?>
               <TELL "A black guard drone the size of a car door, hovering on four rotors. Its red eye tracks the oval on the wall, even when you move. The console lever is unguarded." CR>)
              (T <TELL "A black guard drone the size of a car door, hovering on four rotors. Its red eye tracks every move you make. It guards the console lever." CR>)>)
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
        <COND (,DISABLED <MSG-DRONE-ATTACK-DISABLED> <RTRUE>)>
        <COND (<MD-DRONE-WATCHING-WALL?>
               <TELL "You strike the drone while it watches the far wall. It crashes to the floor and its red eye goes dark. The console is unguarded." CR>
               <SETG DISABLED T>)
              (T <TELL "The drone slides aside and its stun beam catches you. You stagger back onto the bridge. Through the doorway its eye follows the light." CR>
                 <WALK-TO-BRIDGE>)>
        <RTRUE>)>>

<ROUTINE MSG-DRONE-EXAMINE-DISABLED ()
 <TELL "The drone rests motionless on the floor, rotors still. Its red eye has gone dark" ,PERIOD>>

<ROUTINE MSG-DRONE-LISTEN-DISABLED ()
 <TELL "Silence." CR>>

<ROUTINE MSG-DRONE-LISTEN ()
 <TELL "Its rotors whine, high and steady." CR>>

<ROUTINE MSG-DRONE-TELL-DISABLED ()
 <TELL "It says nothing at all." CR>>

<ROUTINE MSG-DRONE-TELL ()
 <TELL "The drone answers with a burst of static: \"RESTRICTED AREA. LEAVE NOW.\"" CR>>

<ROUTINE MSG-DRONE-TAKE-DISABLED ()
 <TELL "It is heavier than it looks, and the police will want it. Leave it where it fell." CR>>

<ROUTINE MSG-DRONE-TAKE ()
 <TELL "It slides out of reach and its eye flares red. You would have to distract it first." CR>>

<ROUTINE MSG-DRONE-DISABLE-DISABLED ()
 <TELL "It is already out of action." CR>>

<ROUTINE MSG-DRONE-ATTACK-DISABLED ()
 <TELL "The drone is already out of action." CR>>
