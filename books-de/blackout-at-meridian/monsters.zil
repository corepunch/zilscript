;"Die Relaisbewachungsdrohne und ihre Reaktionen."

<OBJECT DRONE (IN RELAY) (FLAGS ACTORBIT) (DESCFCN DRONE-F) (ACTION DRONE-F)
 (DESC "Wachdrohne")
 (SYNONYM DRONE EYE DROHNE AUGE WAECHTER)
 (ADJECTIVE GUARD RED)>

<ROUTINE DRONE-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (,DISABLED <TELL "Die Wachdrohne liegt dunkel auf dem Boden.">)
              (<MD-DRONE-WATCHING-WALL?> <TELL "Die Wachdrohne beobachtet die gegenüberliegende Wand.">)
              (T <TELL "Die Wachdrohne schwebt bei der Konsole.">)>
        <CRLF> <RTRUE>)
       (.CONTEXT <RFALSE>)
       (<NOT <EQUAL? ,PRSO ,DRONE>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (,DISABLED <MSG-DRONE-EXAMINE-DISABLED>)
              (<MD-DRONE-WATCHING-WALL?>
               <TELL "Eine schwarze Wachdrohne in der Größe einer Autotür, die auf vier Rotoren schwebt. Ihr rotes Auge verfolgt das Oval an der Wand, auch wenn du dich bewegst. Der Konsolenhebel ist unbewacht." CR>)
              (T <TELL "Eine schwarze Wachdrohne in der Größe einer Autotür, die auf vier Rotoren schwebt. Ihr rotes Auge verfolgt jede deiner Bewegungen. Sie bewacht den Konsolenhebel." CR>)>)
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
               <TELL "Du schlägst die Drohne an, während sie die gegenüberliegende Wand beobachtet. Sie stürzt zu Boden und ihr rotes Auge erlischt. Die Konsole ist unbewacht." CR>
               <SETG DISABLED T>)
              (T <TELL "Die Drohne weicht aus und ihr Betäubungsstrahl trifft dich. Du taumelst rückwärts durch den Türrahmen." CR>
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
