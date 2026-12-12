;"Allgemeine Parser-Aktionen und ihre Antworten."

;"Objects handle story actions first; these are fallback replies."
<ROUTINE V-RPG-ATTACK () <SAY-NO-TARGET>>

<ROUTINE V-RPG-POWER () <SAY-NO-POWER>>

<ROUTINE V-RPG-RESCUE () <SAY-NO-RESCUE>>

<ROUTINE V-RPG-DISABLE () <SAY-NO-CONTROL>>

<ROUTINE V-RPG-STATUS ()
 <COND (,RESCUED <TELL "Die Passagiere sind in Sicherheit.">)
       (T <TELL "Die Straßenbahn hängt noch immer über dem Fluss.">)>
 <COND (,DISABLED <TELL " Die Relaisdrohne ist ausgefallen.">)
       (,MD-RELAY <TELL " Das Relais ist aktiv.">)>
 <CRLF>>

<ROUTINE V-RPG-DIAGNOSE ()
 <COND (<NOT ,CLOCK-PAUSED> <SETG CLOCK-WAIT T>)>
 <V-RPG-STATUS>>

<ROUTINE SAY-NO-TARGET () <TELL "Das ist kein Ziel." CR>>

<ROUTINE SAY-NO-RESCUE () <TELL "Dort muss niemand gerettet werden." CR>>

<ROUTINE SAY-NO-CONTROL () <TELL "Das ist kein Steuersystem." CR>>

<ROUTINE SAY-NO-POWER () <TELL "Das hilft nicht weiter." CR>>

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
 <COND (<NOT ,RESCUED>
        <SHOW-HINT 1
           "Die Straßenbahn hängt an einem Kabel über dem Fluss."
           "Etwas auf der Brücke könnte die Straßenbahn gegen die Schienen stabilisieren."
           "Binde den orangefarbenen Rettungsgurt an die Schienen und rette dann die Passagiere."
           "NIMM GURT. BINDE GURT AN SCHIENEN. RETTE PASSAGIERE.">)
       (<NOT ,DISABLED>
        <SHOW-HINT 2
           "Die Wachdrohne beobachtet den Relaishebel."
           "Die Prüflampe erregt die Aufmerksamkeit der Drohne."
           "Drehe die Lampe vom Hebel weg, damit die Drohne ihr folgt, und ziehe dann den Hebel."
           "DREHE LAMPE. ZIEHE HEBEL.">)
       (<NOT ,MD-PLATFORM>
        <SHOW-HINT 3
           "Die Fähranlegestelle ist zu niedrig, um sie zu erreichen."
           "Der Pumpengang liegt unterhalb der Gezeitenarkade am Fluss."
           "Lies die Pegelschiefer im Versunkenen Lesesaal, dann hebe den roten Fußriegel."
           "LIES PEGELSCHIEFER. HEBE FUSSRIEGEL.">)
       (<NOT ,MD-LINE>
        <SHOW-HINT 4
           "Die Fähre braucht eine Leine, um längsseits zu liegen."
           "Im Pumpengang beim Fußriegel liegt ein Haken."
           "Stecke den Fährhaken in die Fährleine an der Anlegestelle."
           "NIMM FÄHRHAKEN. STECKE FÄHRHAKEN IN FÄHRLEINE.">)
       (<NOT ,MD-FERRY>
        <SHOW-HINT 6
           "Die Fähre liegt längsseits der Anlegestelle."
           "Der Decksmann versucht, die Anlegestelle zu erreichen."
           "Hilf dem Decksmann, auf die Anlegestelle zu gelangen."
           "RETTE DECKSMANN.">)
       (<NOT ,MD-CREW>
        <SHOW-HINT 7
           "Das Rettungsteam braucht einen Ruf, bevor es sich bewegen kann."
           "Die Signalkabine hat Hebel für die Klinik und den Markt."
           "Ziehe einen der Hebel, um das Team zu schicken. Lies danach das Kaimanifest."
           "ZIEHE KLINIKLHEBEL oder ZIEHE MARKTHEBEL.">)
       (<NOT ,MD-MANIFEST-READ>
        <SHOW-HINT 8
           "Inez muss wissen, wohin sie gehen soll."
           "Das Kaimanifest liegt südlich der Signalkabine."
           "Lies das Kaimanifest und gehe vom Unterstand nach Osten zum Triagepunkt."
           "LIES KAIMANIFEST.">)
       (<NOT ,MD-CLINIC-REPORT>
        <SHOW-HINT 9
           "Ein Bezirk muss noch freigegeben werden."
           "Die Klinik liegt nördlich vom Triage-Kreuzpunkt."
           "Hebe die Rampe, sichere den Wagen, rette die Patienten und melde die Klinik über die Buchtsprechanlage frei."
           "HEBE RAMPE. SICHERE WAGEN. RETTE PATIENTEN. BENUTZE SPRECHANLAGE.">)
       (<NOT ,MD-MARKET-REPORT>
        <SHOW-HINT 10
           "Ein Bezirk muss noch freigegeben werden."
           "Der Markt liegt westlich vom Triage-Kreuzpunkt."
           "Lies die Ladetafel, richte die Rettungsbank auf, rette die Standbetreiber und melde vom Marktdach."
           "LIES LADETAFEL. RICHTE RETTUNGSBANK AUF. RETTE STANDBETREIBER. BENUTZE DACHBAKE.">)
       (<AND ,MD-ROOFS <NOT <AND ,MD-LINK ,MD-BUFFER>>>
        <SHOW-HINT 11
           "Der Höhenübergang braucht zwei Teile, um den Stromkreis zu schließen."
           "Gehe am Triagepunkt hoch. Das Schaltungsbuch liegt auf den Höhenstufen."
           "Setze die isolierte Verbindung aus der Klinik und die Pufferzelle vom Markt ein."
           "LIES SCHALTUNGSBUCH. STECKE VERBINDUNG IN VERSTÄRKERHALTER. STECKE PUFFER IN PUFFERBUCHSE.">)
       (<AND ,MD-ROOFS <NOT ,MD-HORN>>
        <SHOW-HINT 12
           "Der Übergang braucht die Meldung beider Teams."
           "Der Höhenaussichtspunkt hat ein Überganghorn."
           "Höre das Horn ab, um zu prüfen, ob beide Teams gemeldet haben."
           "HÖRE AUF ÜBERGANGHORN.">)
       (<AND ,MD-ROOFS <NOT ,MD-TRANSFER>>
        <SHOW-HINT 13
           "Die Übergabe wurde noch nicht getestet."
           "Das Übergabehaus liegt nördlich des Höhenaussichtspunkts."
           "Drehe die Übergabetrommel, um den Stromkreis zu testen."
           "DREHE ÜBERGABETROMMEL.">)
       (<AND ,MD-ROOFS <NOT ,MD-LATCH>>
        <SHOW-HINT 14
           "Der Prüfweg zur Einspeisung ist noch geschlossen."
           "Der Leitungsweg hat einen Prüfriegel."
           "Ziehe den Prüfriegel, um den Weg zur Einspeisungsanlegestelle zu öffnen."
           "ZIEHE PRÜFRIEGEL.">)
       (<NOT ,MD-CLEAR>
        <SHOW-HINT 15
           "Das Relais ist fast bereit für den letzten Schaltvorgang."
           "Die Einspeisungsanlegestelle hat ein Handgerät."
           "Benutze das Einspeisungshandgerät, um das Relais freizugeben."
           "BENUTZE EINSPEISUNGSHANDGERÄT.">)
       (T
        <SHOW-HINT 16
           "Das Relais ist frei und bereit."
           "Kehre zur Relaisstation zurück."
           "Deaktiviere die Konsole, um der Stadt den Strom wiederherzustellen."
           "DEAKTIVIERE KONSOLE.">)>>

<ROUTINE V-BOOK-LISTEN ()
 <COND (<EQUAL? ,HERE ,BRIDGE>
        <COND (<MD-BRIDGE-CALL-AVAILABLE?> <MD-NOTICE-BRIDGE-CALL>)
              (T <MSG-LISTEN-BRIDGE>)>)
       (<EQUAL? ,HERE ,MD-SORTING-LOFT>
        <TELL "Kleiderbügel klappern in Judes Händen. Als er aufhört, hörst du von der anderen Seite des Tisches ein Bleistiftkratzen." CR>)
       (<NOT <EQUAL? ,HERE ,RELAY>> <TELL "Höre auf alles in der Nähe, das es wert scheint zu prüfen. Über der Stadt fällt noch immer Regen." CR>)
       (,DISABLED <MSG-LISTEN-RELAY-DRONE-DOWN>)
       (<MD-DRONE-WATCHING-WALL?>
        <TELL "Die Rotoren heulen zur gegenüberliegenden Wand hin, nicht über dem Hebel. Das Brummen der Konsole ist nah genug zu spüren" ,PERIOD>)
       (T <MSG-LISTEN-RELAY>)>>

<ROUTINE MSG-LISTEN-BRIDGE ()
 <TELL "Regen, Wind und das Knarren des Kabels über dem Fluss." CR>>

<ROUTINE MSG-LISTEN-RELAY-DRONE-DOWN ()
 <TELL "Das tiefe Brummen der Konsole, und sonst nichts." CR>>

<ROUTINE MSG-LISTEN-RELAY ()
 <TELL "Das tiefe Brummen der Konsole und das hohe Heulen der Drohnenrotoren." CR>>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
 <TELL "Punkte: " N ,SCORE " von " N ,SCORE-MAX " Punkten, in " N ,MOVES>
 <COND (<1? ,MOVES> <TELL " Zug.">) (T <TELL " Zügen.">)>
 <CRLF>
 <TELL "Rang: " <GET ,RANKINGS <+ </ ,SCORE 25> 1>> "." CR>
 ,SCORE>

<ROUTINE V-USE () <MSG-USE>>

<ROUTINE V-MD-SHOW ()
 <TELL CTHE ,PRSI " weiß nicht, was du über " THE ,PRSO " zeigen möchtest" ,PERIOD>>

<ROUTINE V-MD-SNAG ()
 <TELL "Du kannst " THE ,PRSO " mit " THE ,PRSI " nicht sinnvoll greifen" ,PERIOD>>

<ROUTINE V-MD-MOUNT ()
 <PERFORM ,V?BOARD ,PRSO>
 <RTRUE>>
