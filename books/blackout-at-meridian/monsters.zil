;"The relay guard and its reactions."

<OBJECT DRONE (IN RELAY) (FLAGS ACTORBIT) (DESCFCN DRONE-F) (ACTION DRONE-F)
 (DESC "guard drone")
 (SYNONYM DRONE EYE)
 (ADJECTIVE GUARD RED)>

;"The parser dispatches an indirect object's handler first. A drone
  mentioned as an instrument is not an attack target."
;"A failed or answered strike lets the drone counter while it still flies."
<ROUTINE DRONE-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (,DISABLED <TELL CTHE ,DRONE " lies dark on the floor.">)
              (<MD-DRONE-WATCHING-WALL?> <TELL CTHE ,DRONE " watches the far wall.">)
              (T <TELL CA ,DRONE " hovers by the console.">)>
        <CRLF> <RTRUE>)
       (.CONTEXT <RFALSE>)
       (<NOT <EQUAL? ,PRSO ,DRONE>> <RFALSE>)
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

<ROUTINE MSG-DRONE-EXAMINE-DISABLED ()
 <TELL "The drone rests motionless on the floor, rotors still. Its red eye has gone dark" ,PERIOD>>

<ROUTINE MSG-DRONE-EXAMINE (INTEGRITY MAX)
 <TELL "A black guard drone the size of a car door, hovering on four rotors. ">
 <COND (<MD-DRONE-WATCHING-WALL?>
        <TELL "Its red eye tracks the oval on the wall, even when you move. ">)
       (T <TELL "Its red eye tracks every move you make. ">)>
 <TELL "Integrity " N .INTEGRITY " of " N .MAX "." CR>>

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
 <TELL "It slides out of reach and its eye flares red. You would have to fight it." CR>>

<ROUTINE MSG-DRONE-DISABLE-DISABLED ()
 <TELL "It is already out of action." CR>>

<ROUTINE MSG-DRONE-ATTACK-DISABLED ()
 <TELL "The drone is already out of action." CR>>

<ROUTINE MSG-DRONE-CHECK ()
 <TELL "Fighting check. ">>

<ROUTINE MSG-DRONE-DOWN ()
 <TELL "The drone crashes to the floor and its red eye goes dark. (Karma +10.) The console is unguarded." CR>>

<ROUTINE MSG-DRONE-HIT (INTEGRITY MAX)
 <TELL "Your blow lands and the drone staggers, sparks pouring from one rotor. Integrity " N .INTEGRITY " of " N .MAX "." CR>>

<ROUTINE MSG-DRONE-MISS ()
 <TELL "The drone slides aside, and your blow meets only air." CR>>

<ROUTINE MSG-DRONE-COUNTER ()
 <TELL "Its stun beam catches you.">>
