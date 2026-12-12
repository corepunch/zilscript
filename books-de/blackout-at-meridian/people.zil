;"Personen, ihre Gespräche und andere Aktionen."

<OBJECT CREW (IN BRIDGE) (FLAGS ACTORBIT) (DESCFCN CREW-F) (ACTION CREW-F)
 (DESC "Rettungsteam")
 (SYNONYM CREW RESCUERS NET CHIEF RETTER NETZ CHEFIN)
 (ADJECTIVE RESCUE)>

<OBJECT MD-DECKHAND (IN MD-FERRY-LANDING) (DESC "Decksfrau")
 (SYNONYM DECKHAND INEZ PASSENGER DECKSFRAU PASSAGIER) (ADJECTIVE STRANDED FERRY)
 (FLAGS ACTORBIT NDESCBIT) (DESCFCN MD-DECKHAND-F) (ACTION MD-DECKHAND-F)>

<OBJECT MD-PATIENTS (IN MD-CLINIC-WARD) (DESC "Klinikpatienten")
 (SYNONYM PATIENT PATIENTS PEOPLE PATIENTEN PERSONEN LEUTE) (ADJECTIVE CLINIC WARD)
 (FLAGS NDESCBIT) (ACTION MD-PATIENTS-F)>

<OBJECT MD-STALLHOLDERS (IN MD-MARKET-HALL) (DESC "Standbetreiber")
 (SYNONYM STALLHOLDERS VENDORS PEOPLE HAENDLER VERKAEUFER PERSONEN) (ADJECTIVE MARKET)
 (FLAGS NDESCBIT) (ACTION MD-STALLHOLDERS-F)>

<ROUTINE CREW-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC> <COND (,RESCUED <TELL "Das Rettungsteam ist unter der Brücke." CR>)
              (T <TELL "Das Rettungsteam hält ein Netz unter der Straßenbahn." CR>)>)
       (.CONTEXT <RFALSE>)
       (<VERB? EXAMINE>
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

<ROUTINE MD-DECKHAND-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC> <MD-INEZ-APPEARANCE>)
       (.CONTEXT <RFALSE>)
       (<AND <VERB? RPG-RESCUE PULL MOVE> <EQUAL? ,PRSO ,MD-DECKHAND>>
        <COND (,MD-FERRY <TELL "Inez ist bereits an Land. Ihr Team kann auf eines der Signale in der Kabine reagieren." CR>)
              (<NOT ,MD-PLATFORM> <TELL "Das Boot liegt noch unterhalb der Anlegestelle. Nutze den Pumpengang, um die Fährplattform zuerst anzuheben." CR>)
              (<NOT ,MD-LINE> <TELL "Die Fähre gleitet außer Reichweite. Sichere die Leine erst mit dem Haken aus dem Pumpenhaus." CR>)
              (T <SETG MD-FERRY T>
                 <SCORE-UPD 5>
                 <FCLEAR ,MD-DECKHAND ,NDESCBIT>
                 <MOVE ,MD-DECKHAND ,MD-QUAY>
                 <TELL "Du hilfst der Decksfrau über den letzten Streifen bewegten Wassers. »Inez«, sagt sie, während sie klettert. »Mein Team kann einen Bezirk in Bewegung bringen. Signal aus der Kabine. Ich schaue zuerst am Kaiunterststand vorbei.«" CR>)>)
       (<AND <EQUAL? ,PRSI ,MD-DECKHAND> <EQUAL? ,PRSO ,MD-CHALK-TUBE> <VERB? MD-SHOW>>
        <TELL "Inez schaut zu, wie sich der Kreidestaub in der Fuge ihres Daumens sammelt. »Die alten Markierungen haben uns von der falschen Stufe ferngehalten, bevor sie Lampen entlang des Kais aufstellten.« Sie drückt ihre saubere Hand auf deinen Ärmel. »Halte sie trocken.«" CR>)
       (<AND <EQUAL? ,PRSO ,MD-DECKHAND> <VERB? EXAMINE TELL TALK LISTEN HELLO>>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <COND (<AND ,MD-CREW <L? ,MD-CREW-PHASE 3>>
               <COND (<EQUAL? ,MD-CREW 1>
                      <TELL "Inez geht zügig genug, um die anderen zusammenzuhalten. »Klinik«, sagt sie, ohne den Schritt zu unterbrechen. »Maras Straßenbahn ist ein Trolley und braucht eine Rampe.«" CR>)
                     (T <TELL "Inez signalisiert mit einem nassen Fäustling nach links. »Wir werden die Last am Markt übernehmen. Wenn du zuerst dort ankommst, lies die Ladetafel, bevor du die Bremse anfasst.«" CR>)>)
              (<EQUAL? ,MD-CREW 1>
               <COND (,MD-CLINIC <TELL "Inez schüttelt Wasser aus den Stationsdecken und faltet die trockenen Seiten nach innen. »Mara hat alle gezählt. Ich warte darauf, dass Tomas dasselbe tut.«" CR>)
                     (,MD-RAMP <TELL "Inez stützt eine Hand auf die hochgefahrene Rampe. »Sie hält. Mara wird dich drinnen brauchen, wo die Einschnitte im Handlauf sind.«" CR>)
                     (T <TELL "Inez ist beim Klinikruf. Ihr Team ist über die Station verteilt." CR>)>)
              (<EQUAL? ,MD-CREW 2>
               <COND (,MD-MARKET <TELL "Inez steckt die Papiertüte der Bäckerin in ihre Jacke. »Ich halte den Sauerteig nur warm, bis Tomas die Öfen anschmeißt.«" CR>)
                     (,MD-CART <TELL "Inez' Team hat den Lagerweg geöffnet. Tomas wartet in der Markthalle auf dich." CR>)
                     (T <TELL "Inez' Team hat den Karren gesichert. Zieh seine Bremse, wenn du " THE ,MD-LOAD-BOARD " gelesen hast" ,PERIOD>)>)
              (,MD-FERRY <TELL "Inez ist in Sicherheit. Ihr Team kann einen Ruf aus der Signalkabine entgegennehmen." CR>)
              (,MD-LINE <TELL "»Die Leine hält«, sagt die Decksfrau. »Kannst du mir auf die Anlegestelle helfen?«" CR>)
              (T <TELL "Die Decksfrau hält einen Fuß gegen das Fährengeländer gestemmt. Das Boot gleitet jedes Mal weg, wenn sie nach der Anlegestelle greift." CR>)>)>>

<ROUTINE MD-INEZ-APPEARANCE ()
 <COND (<EQUAL? ,HERE ,MD-QUAY>
        <TELL "Inez wringt den Fluss aus einem Fäustling und wartet auf einen Ruf aus der Kabine." CR>)
       (<EQUAL? ,HERE ,MD-TRIAGE>
        <TELL "Inez wartet beim Einsatzschild, bis die letzte Person die Kreuzung erreicht hat." CR>)
       (<EQUAL? ,HERE ,MD-AMBULANCE-BAY>
        <COND (,MD-RAMP <TELL "Inez hält Abstand von der hochgefahrenen Rampe, damit Mara ihre volle Breite hat." CR>)
              (T <TELL "Inez schiebt eine Schulter unter die Hebelschiene der Rampe und wartet auf eine Stimme auf der Gegensprechanlage." CR>)>)
       (<EQUAL? ,HERE ,MD-MARKET-HALL>
        <COND (,MD-CART <TELL "Inez hat jetzt beide Hände vom Karren. Sie prüft den Lagerdurchgang mit einem Stiefel." CR>)
              (T <TELL "Inez stellt ihre Absätze gegen die Straße, während die anderen das Gewicht des Karrens übernehmen." CR>)>)
       (<EQUAL? ,HERE ,MD-MARKET-ROOF>
        <TELL "Inez hält ihre Jacke um die Papiertüte der Bäckerin geschlossen, als würde das Brot darin bereits gehen." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE MD-PATIENTS-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (,MD-CLINIC <TELL "Mara nimmt oben Namen auf. Alle haben es aus der Station geschafft." CR>)
              (T <TELL "Mara hält eine Hand am Wagen. Sie braucht einen freien Weg nach oben und Inez' Namen vom Kaiverzeichnis." CR>)>)
       (<VERB? RPG-RESCUE PULL MOVE>
        <COND (,MD-CLINIC <TELL "Die Patienten sind bereits in Sicherheit." CR>)
              (<NOT ,MD-MANIFEST-READ> <TELL "Mara lässt niemanden zurück. Lies Inez' Kaiverzeichnis am Kai." CR>)
              (<NOT ,MD-RAMP> <TELL "Die Rampe muss zuerst oben sein. Nutze die Gegensprechanlage oder die Handpumpe im Hof." CR>)
              (<NOT ,MD-TROLLEY> <TELL "Der Trolley könnte rutschen. Stell seine Sperre ein, bevor du jemanden bewegst." CR>)
              (T <SETG MD-CLINIC T>
                 <SCORE-UPD 5>
                 <COND (<EQUAL? ,MD-CREW 1> <MOVE ,MD-DECKHAND ,MD-MARKET-ROOF>)>
                 <TELL "Mara ruft jeden Namen, während du den Patienten nach oben hilfst. Auf dem letzten Absatz fragt ein Junge, ob er für die Decken zuständig sein kann. Mara gibt ihm zwei und kehrt für mehr zurück. Der Schrank im Wäschelager hat jetzt eine isolierte Verbindung abzugeben." CR>)>)>>

<ROUTINE MD-STALLHOLDERS-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (,MD-MARKET <TELL "Tomas hat die Standbetreiber nach oben geführt und ist zurückgekehrt, um leere Stände zu zählen." CR>)
              (T <TELL "Tomas nimmt Namen von Personen auf, die über dem Wasser warten. Er braucht einen Weg nach unten und eine freie Route hinaus." CR>)>)
       (<VERB? RPG-RESCUE PULL MOVE>
        <COND (,MD-MARKET <TELL "Die Standbetreiber sind oben und trocken." CR>)
              (<NOT ,MD-MANIFEST-READ> <TELL "Tomas möchte seine Namen mit Inez' Manifest im Kaiuntestand abgleichen." CR>)
              (<NOT ,MD-BENCH> <TELL "Die Standbetreiber brauchen einen Abstieg. Die Rettungsbank ist in der Nähe." CR>)
              (T <SETG MD-MARKET T>
                 <SCORE-UPD 5>
                 <COND (<EQUAL? ,MD-CREW 2> <MOVE ,MD-DECKHAND ,MD-MARKET-ROOF>)>
                 <TELL "Du stützt die Bank, während Tomas den ersten Namen aufruft. Die Leute kommen paarweise herunter. Eine Bäckerin kommt zuletzt, eine Papiertüte über dem Kopf. »Sauerteig für morgen«, sagt sie. »Damit können wir die Leute versorgen.« Im Kühlraum ist jetzt eine Pufferzelle abzugeben." CR>)>)>>

<ROUTINE MSG-CREW-EXAMINE-RESCUED ()
 <TELL "Das Team wickelt die Passagiere in Folienmäntel am Flussufer ein. Die Chefin hebt den Daumen." CR>>

<ROUTINE MSG-CREW-EXAMINE ()
 <TELL "Feuerwehrleute in gelben Mänteln halten ein Netz über den Fluss. Ihre Chefin schaut vom Überkopfkabel zu den zerbrochenen Schienen, dann ruft sie durch den Regen nach oben." CR>>

<ROUTINE MSG-CREW-TELL-RESCUED ()
 <COND (,MD-RELAY
        <TELL "»Hörst du das?« Die Chefin hält mitten beim Falten des Netzes inne. Einen Atemzug lang gibt es nur Regen. »Keine Rotoren. Meine Leute können jetzt die Flusstreppe benutzen.«" CR>)
       (T
        <TELL "»Alle sind draußen«, ruft die Chefin und wringt Flusswasser aus einem Handschuh. »Die Drohne kam von der Relaisstation. Geh und schalte sie ab. Ich zähle sie noch einmal.«" CR>)>>

<ROUTINE MSG-CREW-TELL ()
 <TELL "»Wir haben das Netz«, ruft die Chefin. Sie wickelt ein Stück nasses Seil um ihr Handgelenk. »Das Kabel hält nicht mehr lange. Bring die Leute raus; überlass die Straßenbahn dem Fluss.«" CR>>

<ROUTINE MSG-CREW-TOPIC (TOPIC)
 <COND (<EQUAL? .TOPIC ,TRAM>
        <COND (,RESCUED
               <TELL "»Lass die Straßenbahn, wo sie ist.« Die Chefin hält eine Ecke der Decke über die Stiefel eines Jungen. »Wenn er aufschaut, soll er dich sehen, nicht das Ding, das wieder schwingt.«" CR>)
              (T <MSG-CREW-TELL>)>)
       (<EQUAL? .TOPIC ,MD-YELLOW-BOY>
        <COND (,RESCUED <TELL "Die Chefin steckt die letzte Decke in den Netzkorb. »Er ist die Treppe runter. Er wollte wissen, wohin du gehst.«" CR>)
              (T <TELL "Die Chefin hört beim letzten Fenster auf zu zählen. »Ich sehe seinen gelben Ärmel. Wenn du die Kabine stabilisiert hast, streck eine leere Hand aus, damit er weiß, welche er nehmen soll.«" CR>)>)
       (<EQUAL? .TOPIC ,CABLE ,RAILS ,MD-RESCUE-STRAP>
        <COND (,RESCUED
               <TELL "Die Chefin prüft die Netzleine, dann nimmt sie sie vom Handgelenk. »Niemand mehr am Kabel. Wir können eine Hand nach der anderen loslassen.«" CR>)
              (<MD-STRAP-TAUT?>
               <TELL "»Das hält es«, ruft die Chefin, als das Netz gerade hochkommt. »Lass den Gurt dort. Reiche sie einzeln herunter.«" CR>)
              (T <TELL "»Zieh nicht am Kabel«, sagt die Chefin. Sie zeigt daran vorbei, zur nächsten Schiene. »Klipp den orangefarbenen Gurt daran. Die Straßenbahn muss aufhören zu schwingen, bevor kleine Füße die Stufe finden können.«" CR>)>)
       (<EQUAL? .TOPIC ,STATION ,STATION-DOOR>
        <COND (,MD-RELAY <MSG-CREW-TELL-RESCUED>)
              (,RESCUED
               <TELL "»Ich sah die Drohne nach Osten hinauskommen«, sagt die Chefin und schüttelt eine zweite Decke aus. »Sie können hier mit mir warten. Nimm die Tür, solange sie offen ist.«" CR>)
              (T <TELL "Die Chefin hält ihre Hände am Netz. »Frag mich wegen der Station, wenn ich trockene Füße zum Zählen habe.«" CR>)>)
       (T <TELL "Die Chefin schaut auf, aber lockert ihren Griff nicht. »Frag mich über die Straßenbahn, das Kabel oder die Relaisstation. Ich habe heute Nacht nirgendwo anders hingesehen.«" CR>)>>

<ROUTINE MSG-CREW-ATTACK ()
 <TELL "Sie sind auf deiner Seite." CR>>

<ROUTINE MSG-CREW-LISTEN ()
 <COND (,RESCUED
        <TELL "Die Chefin ruft den Namensaufruf von unten. Eine Stimme ist so klein, dass sie zweimal darauf wartet, bevor sie den nächsten Namen liest." CR>)
       (T <TELL "Funks knistern, und jemand zählt die verbleibenden Stränge am Kabel herunter." CR>)>>

<OBJECT MD-JUDE (IN MD-SORTING-LOFT) (DESC "Jude")
 (SYNONYM JUDE CLERK SORTER SCHREIBER SORTIERER) (ADJECTIVE COAT LAUNDRY)
 (FLAGS ACTORBIT ARTICLEBIT) (DESCFCN MD-JUDE-F) (ACTION MD-JUDE-F)>

<ROUTINE MD-JUDE-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC> <TELL D ,MD-JUDE " sortiert Mäntel." CR>)
       (.CONTEXT <RFALSE>)
       (<VERB? EXAMINE>
        <TELL "Jude hat einen Bleistift hinter jedem Ohr und nirgendwo, um seine Ärmel zu trocknen. Er schaut über die Kleiderhaken, als ob er die Lücken zählen würde." CR>)
       (<VERB? TELL HELLO>
        <COND (<EQUAL? ,PRSI ,MD-COAT-CLAIM>
               <COND (,MD-CLAIM-DRY
                      <TELL "Jude drückt seinen Bleistift, bis die Spitze abbricht. »Roter Knopf. Ich weiß, wessen das ist. Leg das Ticket auf die Rückgabeklammern; jemand sollte sagen dürfen, dass der Mantel ihm gehört.«" CR>)
                     (T <TELL "Jude fängt die aufgeweichte Ecke auf, bevor sie reißt. »Nicht über dem Kessel. Unter dem Tropfteppich gibt es trockene Wärme. Gib dem Papier Zeit, bevor du es wieder anfasst.«" CR>)>)
              (<EQUAL? ,PRSI ,MD-SORTING-HOOKS>
               <TELL "Jude fährt mit dem Finger die leeren Haken entlang. »Die Etiketten zählen Mäntel beim Eingang. Die Scheine sagen mir, wer zurückgekommen ist.«" CR>)
              (T
               <TELL "Jude zieht seinen Ärmel unter einem Bügel hervor. »Versuch die Haken oder den nassen Schein auf der Brücke. Ich halte den leeren Haken für sie frei.«" CR>)>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)>>

<OBJECT MD-SALMA (IN MD-INSPECTION-CRADLE) (DESC "Salma")
 (SYNONYM SALMA OPERATOR BEDIENER) (ADJECTIVE HOIST CRADLE)
 (FLAGS ACTORBIT ARTICLEBIT) (DESCFCN MD-SALMA-F) (ACTION MD-SALMA-F)>

<ROUTINE MD-SALMA-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC> <TELL "Salma steht neben dem Werkzeugbecher." CR>)
       (.CONTEXT <RFALSE>)
       (<VERB? EXAMINE>
        <TELL "Eine Fettlinie zieht sich von Salmas kleinem Finger bis zur Naht ihres Ärmels. Sie hält einen Stiefel auf einer losen Diele und sucht nach etwas, woran sie sich festhalten kann, ohne die Hand nach außen zu strecken." CR>)
       (<VERB? TELL HELLO>
        <COND (<EQUAL? ,PRSI ,MD-CAGE-KEEPER ,MD-CHALK-TUBE>
               <COND (<IN? ,MD-CAGE-PIN ,MD-CAGE-KEEPER>
                      <TELL "Salma schnippt den Stift mit einem Finger an. »Jetzt kann der Träger klopfen. Er kann die Kreide nicht mitnehmen.«" CR>)
                     (T <TELL "Salma hält zwei Finger hoch, so weit auseinander wie die Stiftlöcher. »Wir haben einen Haltestift im Fach. Ohne ihn macht alles in diesem Becher die Reise ohne uns.«" CR>)>)
              (<NOT <0? ,MD-CAGE-PHASE>>
               <TELL "»Warte, bis du auf gleicher Höhe bist«, sagt Salma. Sie hält die Augen auf die Stützen gerichtet, nicht auf dich." CR>)
              (T <TELL "Salma probiert eine Kreideflake gegen ihren Daumennagel; sie pulvert weiß. »Ich brauche eine frische Markierung am oberen Träger, keine im Dunkeln geratene.«" CR>)>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)>>

<OBJECT MD-EDDA (IN MD-BELL-BENCH) (DESC "Edda")
 (SYNONYM EDDA CARPENTER TISCHLER) (ADJECTIVE CLINIC)
 (FLAGS ACTORBIT ARTICLEBIT) (DESCFCN MD-EDDA-F) (ACTION MD-EDDA-F)>

<ROUTINE MD-EDDA-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC> <TELL D ,MD-EDDA " ist an der Glockenbank." CR>)
       (.CONTEXT <RFALSE>)
       (<AND <EQUAL? ,PRSO ,MD-EDDA> <VERB? EXAMINE>>
        <TELL "Edda benutzt die Seite ihrer Hand, um eine Fläche zu prüfen, wie jemand, der gelernt hat, keine Splitter dorthin zu bringen, wo sie ein Werkzeug greifen." CR>)
       (<AND <EQUAL? ,PRSO ,MD-EDDA> <VERB? TELL HELLO>>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <COND (<EQUAL? ,PRSI ,MD-PRACTICE-BELL ,MD-FELT-PAD>
               <TELL "»Es ist nicht der Klang, den wir verlieren wollen«, sagt Edda. »Nur der Biss am Ende davon. Versuch ein Halbmond aus Filz innen in der Glocke.«" CR>)
              (<EQUAL? ,PRSI ,MD-REHEARSAL-CURTAIN>
               <TELL "»Der Vorhang ist keine Tür. Er ist eine Absicherung dagegen, dass eine laute Stimme die einzige ist, die du hörst.«" CR>)
              (T
               <TELL "Edda legt ihre Handfläche gegen die Wand. »Versuch die kleine Glocke, nicht eine Alarmglocke. Wir bringen der Klinik bei, wie man hinausgeht, nicht wie man flieht.«" CR>)>)
       (<AND <EQUAL? ,PRSI ,MD-EDDA> <VERB? MD-SHOW GIVE>>
        <COND (<NOT <EQUAL? ,PRSO ,MD-PRACTICE-BELL>>
               <TELL "Edda wischt ihre Hände ab und wartet, was du mit dem Gegenstand vorhast." CR>)
              (<VERB? GIVE>
               <TELL "»Gib sie mir nicht. Ich habe eine Erwachsenenreichweite.« Edda zeigt nach unten. »Lass Mina entscheiden, was sie selbst läuten kann.«" CR>)
              (<IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>
               <TELL "Edda fährt mit einem Finger knapp neben dem Halbmond entlang, ohne ihn zu berühren. »Versuch jetzt ein Läuten hier. Hörst du danach noch etwas?«" CR>)
              (T <TELL "Edda lehnt sich gerade weit genug vor, um den blanken Rand zu sehen. »Diese Kante wird schreien. Steck den Filzstreifen zuerst rein.«" CR>)>)>>

<OBJECT MD-MINA (IN MD-COMMON-LANDING) (DESC "Mina")
 (SYNONYM MINA GIRL MAEDCHEN) (ADJECTIVE PATIENT)
 (FLAGS ACTORBIT ARTICLEBIT) (DESCFCN MD-MINA-F) (ACTION MD-MINA-F)>

<ROUTINE MD-MINA-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC> <TELL D ,MD-MINA " wartet beim grünen Streifen." CR>)
       (.CONTEXT <RFALSE>)
       (<AND <EQUAL? ,PRSO ,MD-MINA> <VERB? EXAMINE>>
        <TELL "Mina hat einen Fuß auf den grünen Streifen gestellt und einen daneben. Sie scheint auszuprobieren, wie weit zwei Personen auseinanderstehen sollten." CR>)
       (<AND <EQUAL? ,PRSO ,MD-MINA> <VERB? TELL HELLO>>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <COND (<IN? ,MD-PRACTICE-BELL ,MD-REHEARSAL-HOOK>
               <TELL "Mina schaut zum Glockenhaken hoch. »Wenn sie es hören, warte ich hier. Sonst folgen sie dem, der am lautesten ist.«" CR>)
              (,MD-PRACTICE-HEARD
               <TELL "»Ich konnte danach wieder meine eigenen Füße hören.« Mina stellt beide Füße auf die Linie. »Das ist die Art, die ich läuten kann.«" CR>)
              (T <TELL "»Die letzte Glocke hat alle rennen lassen.« Sie lehnt sich in den grünen Streifen. »Ich wusste nicht, welchen Füßen ich folgen sollte.«" CR>)>)
       (<AND <EQUAL? ,PRSI ,MD-MINA> <VERB? MD-SHOW GIVE>>
        <COND (<NOT <EQUAL? ,PRSO ,MD-PRACTICE-BELL>>
               <TELL "Mina begutachtet es von ihrer Seite des Streifens. »Gehört es dazu, wie wir hinausgehen?«" CR>)
              (<VERB? MD-SHOW>
               <TELL "Mina misst den Griff gegen ihre Faust, ohne ihn zu nehmen. »Werden sie mich noch hören, wenn ich sage: Wartet?«" CR>)
              (T <MD-HANG-PRACTICE-BELL>)>)>>

<OBJECT MD-NABIL (IN MD-TURN-ARCH) (DESC "Nabil")
 (SYNONYM NABIL WARDEN WACHT WACHMANN) (ADJECTIVE RIVER)
 (FLAGS ACTORBIT ARTICLEBIT) (DESCFCN MD-NABIL-F) (ACTION MD-NABIL-F)>

<ROUTINE MD-NABIL-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC> <TELL D ,MD-NABIL " beobachtet den Signalarm." CR>)
       (.CONTEXT <RFALSE>)
       (<AND <EQUAL? ,PRSO ,MD-NABIL> <VERB? EXAMINE>>
        <TELL "Am Knie von Nabils Hose ist ein Fleck trockenen Staubs. Wo immer die Flut gereicht hat, hat er einen Platz gefunden, um zu knien und ihr in die Augen zu sehen." CR>)
       (<AND <EQUAL? ,PRSO ,MD-NABIL> <VERB? TELL HELLO>>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <COND (,MD-LOW-WALK-OPEN
               <TELL "»Er bleibt offen«, sagt Nabil. »Ich habe die letzte Stufe selbst geprüft. Lass die Wimpel, wenn du kannst; vom Wasser aus sieht man kein Tor.«" CR>)
              (T
               <TELL "Er zeigt auf den weißen Pfeilerkstein. »Ich sehe eine Wimpel am Signalarm von hier. Wenn ich sehe, dass jemand den Weg braucht, prüfe ich die Stufe und öffne ihn.«" CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-RIVER-PENNANT> <EQUAL? ,PRSI ,MD-NABIL>
             <VERB? MD-SHOW GIVE>>
        <COND (<VERB? GIVE>
               <TELL "Er hält die Handflächen hoch. »Halte sie so hoch wie möglich. Der Arm am Pfeilerstein ist hoch genug.«" CR>)
              (T
               <TELL "Nabil findet den verblichenen blauen Faden, ohne das Tuch umzudrehen. »Deine Nachtwimpel der Fähre. Weiß für Stehplätze; blau für Sitzplätze. Sie wurde ausgebessert, seit ich derjenige war, dem erlaubt war, sie zu binden.«" CR>)>)>>

<GLOBAL MD-BOY-TAPPED <>>
<ROUTINE MD-BOY-FROM-BRIDGE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-YELLOW-BOY>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (,RESCUED <TELL "Der Junge ist mit dem Team hinuntergegangen. Von hier oben siehst du nicht unter die Brücke." CR>)
              (T <TELL "Ein nasser gelber Ärmel ist über das hohe Fenster der Straßenbahn gefaltet. Manchmal siehst du, wie sich die Hand bewegt." CR>)>)
       (<AND <VERB? WAVE> <NOT ,RESCUED>>
        <TELL "Ein gelber Ärmel hebt sich vom Fensterbrett. Der Junge beobachtet deine Hände." CR>)
       (<AND <VERB? WAVE TELL HELLO YELL> ,RESCUED>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <TELL "Er ist jetzt unter dem Brückendeck, außer Sicht. Neben dem Netz führt eine Treppe hinunter." CR>)
       (<VERB? TELL HELLO YELL>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <TELL "Der Wind trägt eine sprechende Stimme hier oben weg. Die Chefin neben dem Netz hält eine Hand ans Ohr." CR>)>>

<OBJECT MD-YELLOW-BOY (IN TRAM) (DESC "Junge im gelben Regenmantel")
 (SYNONYM BOY CHILD PASSENGER JUNGE KIND PASSAGIER) (ADJECTIVE YELLOW SMALL)
 (FLAGS ACTORBIT) (DESCFCN MD-YELLOW-BOY-F) (ACTION MD-YELLOW-BOY-F)>
<ROUTINE MD-YELLOW-BOY-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (,MD-UNDERBRIDGE-OPEN
               <TELL "Der Junge hält einen Fuß auf jeder Seite des offenen Türrahmens. Er übt, eine Hand anzubieten, ohne aus dem Weg zu treten." CR>)
              (T <TELL "Der Junge versucht, seinen nassen Ärmel zurückzurollen, ohne das Geländer loszulassen." CR>)>
        <RTRUE>)
       (.CONTEXT <RFALSE>)
       (<AND <EQUAL? ,HERE ,BRIDGE> <EQUAL? ,PRSO ,MD-YELLOW-BOY>>
        <MD-BOY-FROM-BRIDGE-F>)
       (<AND <EQUAL? ,PRSO ,MD-YELLOW-BOY> <VERB? WAVE HELLO> ,MD-BOY-TAPPED>
        <TELL "Er klopft zweimal auf deinen Handschuh. „Du hast mich durch die Scheibe gehört. Ich weiß es, weil du aufgehört hast zu klopfen, um zuzuhören.“" CR>)
       (<AND <EQUAL? ,PRSI ,MD-YELLOW-BOY> <EQUAL? ,PRSO ,MD-ESCAPE-WHEEL> <VERB? MD-SHOW>>
        <TELL "Er schaut durch den roten Kreis. »Ist das das, was die niedere Tür öffnet? Die erste Stufe dort ist fast auf meiner Höhe. Ich kann jemandem helfen, darüber zu sehen.«" CR>)
       (<AND <EQUAL? ,PRSO ,MD-YELLOW-BOY> <VERB? EXAMINE>>
        <TELL "Die nassen Ärmel des Regenmantels reichen weit über seine Finger hinaus. Es ist derselbe Junge, der gewartet hat, bis beide Stiefel auf dem Boden waren, bevor er losließ." CR>)
       (<AND <EQUAL? ,PRSO ,MD-YELLOW-BOY> <VERB? TELL HELLO LISTEN>>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <COND (<AND <EQUAL? ,PRSI ,TRAM> <NOT ,MD-UNDERBRIDGE-OPEN>>
               <TELL "Er schaut auf den Boden statt auf das Brückendeck über ihm. »Als es aufgehört hatte zu schwingen, konnte ich deinen Handschuh sehen. Davor sah ich nur, worauf ich fallen könnte.«" CR>)
              (,MD-UNDERBRIDGE-OPEN
               <TELL "Er lehnt im Türrahmen und schaut nach drüben statt nach unten. »Jemand muss ihnen den unteren Handlauf zeigen. Ich bleibe, bis die letzte Person es weiß.«" CR>)
              (T <TELL "Er findet das Ende eines Ärmels und schiebt seine Hand durch. »Alle sagen immer 'nimm meine Hand'. Kann ich sie bitten, meine zu nehmen?«" CR>)>)>>
