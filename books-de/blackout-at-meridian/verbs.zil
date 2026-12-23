;"Allgemeine Parser-Aktionen und ihre Antworten."

;"Objects handle story actions first; these are fallback replies."
<ROUTINE V-RPG-ATTACK () <SAY-NO-TARGET>>

<ROUTINE V-RPG-POWER () <SAY-NO-POWER>>

<ROUTINE V-RPG-RESCUE () <SAY-NO-RESCUE>>

<ROUTINE V-MD-GUIDE ()
 <COND (<AND <EQUAL? ,HERE ,BRIDGE> <EQUAL? ,PRSO ,TRAM ,MD-YELLOW-BOY> <EQUAL? ,PRSI ,CREW>>
        <PERFORM ,V?RPG-RESCUE ,TRAM> <RTRUE>)
       (T <TELL "Dorthin führt kein sicherer Weg." CR>)>>

<ROUTINE V-MD-DETACH ()
 <PERFORM ,V?TAKE ,PRSO ,PRSI>
 <RTRUE>>

<ROUTINE V-MD-AIM () <TELL "Das lässt sich nicht ausrichten." CR>>
<ROUTINE V-MD-DISTRACT () <TELL "Das lässt sich nicht ablenken." CR>>
<ROUTINE V-MD-FIT () <TELL "Dafür gibt es hier keine Halterung." CR>>

<ROUTINE V-MD-REPORT ()
 <COND (,PRSO <TELL "Damit kannst du keine Meldung durchgeben: " D ,PRSO ,PERIOD>)
       (<EQUAL? ,HERE ,MD-AMBULANCE-BAY> <PERFORM ,V?MD-REPORT ,MD-INTERCOM>)
       (<EQUAL? ,HERE ,MD-MARKET-ROOF> <PERFORM ,V?MD-REPORT ,MD-ROOF-BEACON>)
       (<EQUAL? ,HERE ,MD-FEEDER-LANDING> <PERFORM ,V?MD-REPORT ,MD-FEEDER-HANDSET>)
       (<EQUAL? ,HERE ,MD-CLINIC-WARD> <TELL "Die Gegensprechanlage hängt im Krankenwagenhof südlich der Station." CR>)
       (<EQUAL? ,HERE ,MD-MARKET-HALL> <TELL "Die Signalbake steht auf dem Dach nördlich der Marktstände." CR>)
       (T <TELL "Von hier aus erreichst du die Leitstelle nicht." CR>)>>
<ROUTINE MD-FIT-PART ()
 <COND (<NOT <HELD? ,PRSO>> <TELL "Das hast du nicht bei dir." CR>)
       (,PRSI <PERFORM ,V?PUT ,PRSO ,PRSI>)
       (<EQUAL? ,HERE ,MD-BOOSTER-GALLERY> <PERFORM ,V?PUT ,PRSO ,MD-BOOSTER-MOUNT>)
       (<EQUAL? ,HERE ,MD-ACCUMULATOR> <PERFORM ,V?PUT ,PRSO ,MD-BUFFER-SOCKET>)
       (<EQUAL? ,PRSO ,MD-INSULATED-LINK> <TELL "Auf der Hülle steht »Verstärkergalerie«." CR>)
       (T <TELL "Auf dem Gehäuse steht »Akkumulatorhalle«." CR>)>
 <RTRUE>>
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

<ROUTINE SHOW-HINT (KEY ATTENTION DIRECTION CONNECTION INFERENCE)
    <COND (<EQUAL? ,HINT-KEY .KEY>
           <COND (<L? ,HINT-LEVEL 4>
                  <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>)
          (T
           <SETG HINT-KEY .KEY>
           <SETG HINT-LEVEL 1>)>
    <COND (<EQUAL? ,HINT-LEVEL 1> <TELL .ATTENTION CR>)
          (<EQUAL? ,HINT-LEVEL 2> <TELL .DIRECTION CR>)
          (<EQUAL? ,HINT-LEVEL 3> <TELL .CONNECTION CR>)
          (T <TELL .INFERENCE CR>)>
    <RTRUE>>

<ROUTINE V-HINTS ()
 <COND (<MD-OPTIONAL-HINT> <RTRUE>)
       (<AND <NOT ,RESCUED> <MD-STRAP-TAUT?>>
        <SHOW-HINT 18
           "Der Wagen schwingt nicht mehr. Das Netz hängt direkt unter der Tür."
           "Unten steht das Rettungsteam bereit. Von dort aus erreicht niemand die Fahrgäste."
           "Ein Junge streckt dir die Hand entgegen. Der erste Schritt hinunter ist zu weit für ihn."
           "Mit deiner Hilfe können die Fahrgäste von der Tür aus ins Netz steigen.">)
       (<AND <NOT ,RESCUED> <HELD? ,MD-RESCUE-STRAP>>
        <SHOW-HINT 17
           "Der Gurt hat zwei Haken. Einer passt um die Haltestange im Wagen."
           "Das Kabel schwingt mit der Bahn. Die Brücke bleibt stehen."
           "Ein Stück Geländer ist noch fest mit der Brücke verschraubt."
           "Der Gurt könnte den Wagen am festen Geländer halten.">)
       (<NOT ,RESCUED>
        <SHOW-HINT 1
           "Jedes Mal, wenn das Netz unter der Tür liegt, schwingt die Bahn wieder weg."
           "Wenn der Wagen stillhielte, könnten die Fahrgäste hinunter ins Netz."
           "Das Geländer neben dir bewegt sich im Wind kaum."
           "Ein orangefarbener Rettungsgurt liegt in Reichweite. Seine Haken passen um das Geländer.">)
       (<NOT ,MD-RELAY>
        <COND (<EQUAL? ,HERE ,BRIDGE>
               <SHOW-HINT 19
                  "Jenseits der Brücke bewacht eine Drohne den Relaishebel."
                  "Die Relaisstation liegt im Osten. Die Drohne bewacht den Hebel, der Eingang ist frei."
                  "Das rote Auge der Drohne zuckt, sobald sich ein Lichtfleck bewegt."
                  "Der helle Fleck am Eingang stammt von einer schwenkbaren Prüflampe.">)
              (<OR ,DISABLED <MD-DRONE-WATCHING-WALL?>>
               <SHOW-HINT 20
                  "Der Weg zur Konsole ist frei."
                  "Die Bereitschaftsanzeige der Konsole leuchtet."
                  "Der Hebel für die Handsteuerung ist in Reichweite."
                  "Der Griff des Hebels hat zu dir hin Spiel.">)
              (T <SHOW-HINT 2
                    "Die Wachdrohne beobachtet den Relaishebel."
                    "Ihr Auge folgt dem hellsten Licht, das sich im Raum bewegt."
                    "Die Prüflampe sitzt auf einem Gelenk."
                    "Ihr Lichtkegel reicht bis zu einer Wand abseits des Hebels.">)>)
       (<NOT ,MD-MANIFEST-READ> <MD-FERRY-HINT>)
       (<NOT ,MD-ROOFS>
        <COND (<OR ,MD-CLINIC-REPORT
                   <AND <NOT ,MD-MARKET-REPORT>
                        <OR <EQUAL? ,HERE ,MD-MARKET-HALL ,MD-MARKET-ROOF>
                            <AND <EQUAL? ,MD-CREW 2> <NOT <EQUAL? ,HERE ,MD-AMBULANCE-BAY ,MD-CLINIC-WARD>>>>>>
               <MD-MARKET-HINT>)
              (T <MD-CLINIC-HINT>)>)
       (T <MD-HEIGHTS-HINT>)>>

<ROUTINE MD-FERRY-HINT ()
 <COND (<AND <NOT ,MD-FERRY> <EQUAL? ,HERE ,RELAY ,BRIDGE>>
        <SHOW-HINT 21
           "Das Relais hat Strom. Vom Fluss ruft die Fährbesatzung um Hilfe."
           "Auf der anderen Seite der Brücke liegt der Fähranleger."
           "Im Westen ist der Weg zum Fluss jetzt offen."
           "Gleich westlich der Brücke liegt der Fähranleger.">)
       (<NOT ,MD-X-RIVER-READY>
        <SHOW-HINT 3
           "Das Fährdeck liegt zu tief, als dass die Matrosin an Land steigen könnte."
           "Die Plattform sitzt auf Schienen, die bis zum Pumpengang hinabführen."
           "Südlich des Anlegers führt eine Treppe zur Gezeitenarkade. Nördlich davon liegt der alte Lesesaal."
           "Auf der Gezeitentafel im Lesesaal steht, wie die Pumpen bei Hochwasser arbeiten.">)
       (<NOT ,MD-PLATFORM>
        <SHOW-HINT 22
           "Die Plattform steht noch unter Wasser."
           "Der Pumpengang liegt östlich des Lesesaals."
           "Ein Fußriegel hält das Pumpentor geschlossen."
           "Der Riegel kann in seiner Führung nach oben gleiten.">)
       (<AND <NOT ,MD-LINE> <NOT <HELD? ,MD-FERRY-HOOK>>>
        <SHOW-HINT 4
           "Das Deck liegt jetzt auf Höhe des Anlegers. Das Boot treibt aber immer wieder ab."
           "Die lose Leine hat eine Öse, die gerade außer Reichweite liegt."
           "Der Fährhaken hat einen langen Stiel und eine gebogene Spitze."
           "Die Besatzung bewahrt den Fährhaken im Pumpengang östlich des Lesesaals auf.">)
       (<NOT ,MD-LINE>
        <SHOW-HINT 5
           "Die Fähre muss am Anleger liegen bleiben."
           "Von der Gezeitenarkade geht es hinauf zum Anleger."
           "Deine Hand reicht nicht bis zur Leine."
           "Die gebogene Spitze des Fährhakens passt in die Öse am Ende der Leine.">)
       (<NOT ,MD-FERRY>
        <SHOW-HINT 6
           "Die Fähre liegt längsseits am Anleger."
           "Die Leine hält. Die Matrosin steht noch an Bord."
           "Sie streckt dir die Hand über den Spalt entgegen."
           "Mit etwas Halt vom Anleger aus könnte sie hinübersteigen.">)
       (<NOT ,MD-CREW>
        <SHOW-HINT 7
           "Inez hat ein Team für zwei Einsätze."
           "Das Signalhaus liegt westlich des Fähranlegers."
           "Jeder Hebel im Signalhaus gehört zu einem anderen Bezirk."
           "Du kannst in beiden Bezirken auch allein helfen. Der erste Hebel, der sich senkt, ruft das Team dorthin.">)
       (T <SHOW-HINT 8
             "Inez hat am Kai etwas für dich hinterlegt."
             "Südlich des Signalhauses liegt der überdachte Kai."
             "Im Kaiverzeichnis stehen die Namen der Menschen, die in beiden Bezirken auf Hilfe warten."
             "Die Rettungsteams brauchen die Namen, bevor die Evakuierung beginnt.">)>>

<ROUTINE MD-CLINIC-HINT ()
 <COND (<NOT ,MD-RAMP>
        <SHOW-HINT 9
           "Die Klinik braucht einen freien Weg aus der Isolierstation."
           "Der Krankenwagenhof liegt nördlich des Triagepunkts."
           "Die Rampe liegt tiefer als der Boden der Station."
           "Die Handpumpe hebt die Rampe. Ein Team im Hof hört auch die Gegensprechanlage.">)
       (<NOT ,MD-TROLLEY>
        <SHOW-HINT 23
           "Die Rampe liegt auf Höhe des Bodens. Der Transport ist noch unsicher."
           "Der Stationswagen steht auf der Isolierstation nördlich des Krankenwagenhofs."
           "Die Räder rutschen auf den nassen Fliesen."
           "Die Bremse über dem Rad kann den Wagen halten.">)
       (<NOT ,MD-CLINIC>
        <SHOW-HINT 24
           "Der Wagen steht fest und die Rampe liegt bündig."
           "Mara hat die Namensliste für die Station."
           "Die Patientinnen und Patienten warten neben dem Wagen."
           "Sie brauchen noch Hilfe auf dem Weg über die Rampe.">)
       (T <SHOW-HINT 25
             "Die Menschen aus der Klinik sind in Sicherheit. Auf der Höhe wartet man noch auf Nachricht."
             "Der Krankenwagenhof liegt südlich der Station."
             "Die Gegensprechanlage im Hof reicht bis zur Höhe."
             "Sobald die Freimeldung der Klinik ankommt, ändert sich die Anzeige auf der Einsatztafel.">)>>

<ROUTINE MD-MARKET-HINT ()
 <COND (<NOT ,MD-BENCH>
        <SHOW-HINT 10
           "Die Standbetreiber sitzen oberhalb des trockenen Gangs fest."
           "Die Markthalle liegt westlich des Triagepunkts."
           "Eine Kreidezeichnung auf der Lastentafel zeigt, wie breit der Spalt ist."
           "Wenn die Rettungsbank bis an die Stände reicht, kann sie den Spalt überbrücken.">)
       (<NOT ,MD-MARKET>
        <SHOW-HINT 26
           "Die Bank liegt fest. An den hohen Ständen warten noch Menschen."
           "Tomas wartet neben den hohen Ständen."
           "Die erste Person hat schon einen Fuß auf der Bank."
           "Sie brauchen eine Hand, damit sie einzeln hinuntersteigen können.">)
       (T <SHOW-HINT 27
             "Die Stände sind leer. Auf der Höhe weiß es noch niemand."
             "Das Marktdach liegt nördlich der Halle."
             "Die Dachbake ist auf die Höhe gerichtet."
             "Mit ihrem Schalter lässt sich ein Lichtsignal zur Höhenstation schicken.">)>>

<ROUTINE MD-HEIGHTS-HINT ()
 <COND (<NOT ,MD-LEDGER>
        <SHOW-HINT 11
           "Beide Bezirke sind geräumt. Auf der Höhe ist der Stromkreis noch offen."
           "Stufen führen vom Triagepunkt nach oben."
           "Das Schaltungsbuch hängt an den Höhenstufen."
           "Darin steht, welche beiden Teile die Teams beiseitegelegt haben und wo sie hingehören.">)
       (<NOT ,MD-LINK>
        <SHOW-HINT 28
           "Der Stromkreis der Klinik ist dunkel."
           "Die Verstärkergalerie liegt nördlich der Höhenstufen."
           "Die isolierte Verbindung stammt aus der Klinik."
           "Ihre Messingkontakte passen in den leeren Schlitz am Verstärkerhalter.">)
       (<NOT ,MD-BUFFER>
        <SHOW-HINT 29
           "Die Marktseite flackert noch."
           "Die Akkumulatorhalle liegt nördlich der Verstärkergalerie."
           "Die geladene Zelle vom Marktdach kann den Strom puffern."
           "Die breiten Kontakte der Pufferzelle passen in die Ladebuchse.">)
       (<NOT ,MD-HORN>
        <SHOW-HINT 12
           "Beide Stromkreise haben Strom. Zwei Teams müssen sich melden."
           "Der Höhenaussichtspunkt liegt nördlich der Akkumulatorhalle."
           "Aus dem Weichenhorn dringen Stimmen."
           "Nach der zweiten Stimme sollten zwei kurze Töne zu hören sein.">)
       (<NOT ,MD-TRANSFER>
        <SHOW-HINT 13
           "Die Teams sind bereit, die Zuleitung zu prüfen."
           "Das Umspannhaus liegt nördlich des Aussichtspunkts."
           "Die beiden Töne haben die Sperre an der Trommel gelöst."
           "Der Griff der Übertragungstrommel ist entlang eines Kreisbogens glatt gerieben.">)
       (<NOT ,MD-LATCH>
        <SHOW-HINT 14
           "Die Zuleitung hat der Last standgehalten. Der Durchgang ist noch geschlossen."
           "Vom Umspannhaus führt der Leitungsgang nach Osten."
           "Die Anzeige am Prüfriegel leuchtet jetzt grün."
           "Der Sperrstift hat sich zurückgezogen. Der Riegel kann nach oben gleiten.">)
       (<NOT ,MD-CLEAR>
        <SHOW-HINT 15
           "Die Relaisstation wartet auf das Prüfergebnis."
           "Die Versorgungsebene liegt östlich des Leitungsgangs."
           "Am Telefon wartet jemand auf eine Antwort."
           "Wenn die Leute unten wissen, dass die Leitung gehalten hat, können sie die Treppe entriegeln.">)
       (T <SHOW-HINT 16
             "Das Relais ist frei und bereit."
             "Die Treppe hinunter von der Versorgungsebene führt zur Relaisstation."
             "Beide Bezirksanzeigen sind grün."
             "Der Hebel, der die Konsole eingeschaltet hat, kann jetzt die volle Last übernehmen.">)>>

<ROUTINE V-BOOK-LISTEN ()
 <COND (<EQUAL? ,HERE ,MD-LOOKOUT> <PERFORM ,V?LISTEN ,MD-CROSSOVER-HORN>)
       (<EQUAL? ,HERE ,BRIDGE>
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
 <COND (<AND <EQUAL? ,PRSI ,CREW> <EQUAL? ,PRSO ,MD-RESCUE-STRAP>>
        <TELL "Die Chefin zeigt vom Wagen zum Geländer. »Je einen Haken daran. Sobald der Wagen stillhält, ziehen wir das Netz darunter.«" CR>)
       (<AND <EQUAL? ,PRSI ,MD-SALMA> <EQUAL? ,PRSO ,MD-CHALK-TUBE>>
        <TELL "Salma zeigt an der Schiene hinauf. »Die Kreide ist für den oberen Träger. Die Markierung muss von der Kabine aus zu sehen sein.«" CR>)
       (<AND <EQUAL? ,PRSI ,MD-SALMA> <EQUAL? ,PRSO ,MD-CAGE-PIN>>
        <TELL "Salma zeigt auf die Sicherung. »Siehst du die blanken Ringe? Wenn der Stift richtig sitzt, liegen sie genau an den Ösen.«" CR>)
       (T <TELL D ,PRSI " sieht kurz hin, hat aber nichts dazu zu sagen." CR>)>>

<ROUTINE V-MD-SNAG ()
 <COND (,PRSI <TELL "Damit bekommst du keinen Halt." CR>)
       (T <TELL "Womit willst du das heranziehen?" CR>)>>

<ROUTINE V-MD-MOUNT ()
 <PERFORM ,V?BOARD ,PRSO>
 <RTRUE>>
