;"Die Relaisbewachungsdrohne und ihre Reaktionen."

<OBJECT DRONE (IN RELAY) (FLAGS ACTORBIT) (DESCFCN DRONE-F) (ACTION DRONE-F)
 (DESC "Wachdrohne")
 (SYNONYM DRONE EYE DROHNE WACHDROHNE AUGE WAECHTER WÄCHTER)
 (ADJECTIVE GUARD RED)>

<ROUTINE DRONE-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (,DISABLED <TELL "Die Drohne liegt reglos am Boden." CR>)
              (<MD-DRONE-WATCHING-WALL?> <TELL "Die Drohne starrt auf den Lichtfleck an der Wand. Der Hebel ist frei." CR>)
              (T <TELL "Eine schwarze Drohne bewacht den Hebel. Ihr rotes Auge folgt dem Licht der Prüflampe." CR>)>
        <CRLF> <RTRUE>)
       (.CONTEXT <RFALSE>)
       (<NOT <EQUAL? ,PRSO ,DRONE>> <RFALSE>)
       (<AND <VERB? MD-AIM> <NOT ,PRSI>>
        <COND (,DISABLED <MSG-DRONE-EXAMINE-DISABLED>)
              (<MD-DRONE-WATCHING-WALL?> <TELL "Die Drohne folgt schon dem Licht an der Wand. Der Hebel ist frei." CR>)
              (T <TELL "Das rote Auge folgt dem Lichtstrahl bis zu deiner Hand. Solange das Licht am Hebel bleibt, bewacht sie ihn." CR>)>)
       (<VERB? MD-DISTRACT>
        <COND (,DISABLED <MSG-DRONE-EXAMINE-DISABLED>)
              (<EQUAL? ,PRSI ,MD-INSPECTION-LAMP> <MD-AIM-LAMP>)
              (<MD-DRONE-WATCHING-WALL?> <TELL "Ihr Auge ist schon auf die Wand gerichtet." CR>)
              (T <TELL "Auf deine Stimme reagiert sie nicht. Doch als der Lichtfleck zittert, zuckt ihr Auge mit." CR>)>)
       (<VERB? EXAMINE>
        <COND (,DISABLED <MSG-DRONE-EXAMINE-DISABLED>)
              (<MD-DRONE-WATCHING-WALL?>
               <TELL "Die Drohne hat dir den Rücken zugewandt. Der Hebel ist frei." CR>)
              (T <TELL "Die Drohne schwebt vor dem Hebel. Ihr rotes Auge folgt dem Lichtkegel der schwenkbaren Lampe." CR>)>)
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
               <TELL "Ein Schlag trifft die abgelenkte Drohne. Sie fällt zu Boden." CR>
               <SETG DISABLED T>)
              (T <TELL "Die Drohne weicht aus und versetzt dir einen Stromstoß." CR>
                 <WALK-TO-BRIDGE>)>
        <RTRUE>)>>

<ROUTINE MSG-DRONE-EXAMINE-DISABLED ()
 <TELL "Die Drohne liegt reglos auf dem Boden, die Rotoren stillgestellt. Ihr rotes Auge ist erloschen" ,PERIOD>>

<ROUTINE MSG-DRONE-LISTEN-DISABLED ()
 <TELL "Stille." CR>>

<ROUTINE MSG-DRONE-LISTEN ()
 <TELL "Ihre Rotoren heulen, hoch und gleichmäßig." CR>>

<ROUTINE MSG-DRONE-TELL-DISABLED ()
 <TELL "Sie sagt überhaupt nichts." CR>>

<ROUTINE MSG-DRONE-TELL ()
 <TELL "Die Drohne antwortet mit einem Rauschen: »GESPERRTES GEBIET. VERLASSE ES JETZT.«" CR>>

<ROUTINE MSG-DRONE-TAKE-DISABLED ()
 <TELL "Sie ist schwerer als sie aussieht, und die Polizei wird sie brauchen. Lass sie liegen, wo sie gefallen ist." CR>>

<ROUTINE MSG-DRONE-TAKE ()
 <TELL "Sie weicht zurück und ihr Auge leuchtet rot auf. Du müsstest sie zuerst ablenken." CR>>

<ROUTINE MSG-DRONE-DISABLE-DISABLED ()
 <TELL "Sie ist bereits außer Gefecht gesetzt." CR>>

<ROUTINE MSG-DRONE-ATTACK-DISABLED ()
 <TELL "Die Drohne ist bereits außer Gefecht gesetzt." CR>>
