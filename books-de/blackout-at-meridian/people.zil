;"Personen, ihre Gespräche und andere Aktionen."

<OBJECT CREW (IN BRIDGE) (FLAGS ACTORBIT) (DESCFCN CREW-F) (ACTION CREW-F)
 (DESC "Rettungsteam")
 (SYNONYM CREW RESCUERS NET CHIEF RETTER NETZ CHEFIN TEAM EINSATZLEITERIN HELFER)
 (ADJECTIVE RESCUE)>

<OBJECT MD-DECKHAND (IN MD-FERRY-LANDING) (DESC "Matrosin")
 (SYNONYM DECKHAND INEZ PASSENGER DECKSFRAU PASSAGIER MATROSIN FRAU) (ADJECTIVE STRANDED FERRY)
 (FLAGS ACTORBIT NDESCBIT) (DESCFCN MD-DECKHAND-F) (ACTION MD-DECKHAND-F)>

<OBJECT MD-PATIENTS (IN MD-CLINIC-WARD) (DESC "Klinikpatienten")
 (SYNONYM PATIENT PATIENTS PEOPLE PATIENTEN PERSONEN LEUTE MARA PATIENTINNEN KRANKE KRANKEN MENSCHEN) (ADJECTIVE CLINIC WARD)
 (FLAGS NDESCBIT) (ACTION MD-PATIENTS-F)>

<OBJECT MD-STALLHOLDERS (IN MD-MARKET-HALL) (DESC "Standbetreiber")
 (SYNONYM STALLHOLDERS VENDORS PEOPLE HAENDLER VERKAEUFER PERSONEN HÄNDLER HÄNDLERN HAENDLERN STANDBETREIBER TOMAS VERKÄUFER LEUTE) (ADJECTIVE MARKET)
 (FLAGS NDESCBIT) (ACTION MD-STALLHOLDERS-F)>

<ROUTINE CREW-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC> <COND (,RESCUED <TELL "Die Retter bringen die Fahrgäste am Ufer in Sicherheit." CR>)
              (<MD-STRAP-TAUT?> <TELL "Das Team hält das Netz unter die Tür. Oben brauchen die Fahrgäste eine helfende Hand." CR>)
              (T <TELL "Unten spannen die Retter ein Netz." CR>)>)
       (.CONTEXT <RFALSE>)
       (<VERB? EXAMINE>
        <COND (,RESCUED <MSG-CREW-EXAMINE-RESCUED>)
              (T <MSG-CREW-EXAMINE>)>)
       (<OR <AND <VERB? TELL> <EQUAL? ,PRSO ,CREW>> <VERB? HELLO ANSWER YELL>>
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
        <COND (,MD-FERRY <TELL "Inez steht längst auf festem Boden." CR>)
              (<NOT ,MD-PLATFORM> <TELL "Die Matrosin kann die Plattform nicht erreichen. Unter dem Anleger staut sich das Wasser." CR>)
              (<NOT ,MD-LINE> <TELL "Die Fähre treibt ab. Eine eiserne Öse tanzt am Ende der Leine." CR>)
              (T <SETG MD-FERRY T>
                 <SCORE-UPD 5>
                 <FCLEAR ,MD-DECKHAND ,NDESCBIT>
                 <MOVE ,MD-DECKHAND ,MD-QUAY>
                 <TELL "Du ziehst die Matrosin auf den Steg. »Inez«, sagt sie und schüttelt dir die Hand. »Meine Leute schaffen nur einen Einsatz. Im Signalhaus im Westen laufen beide Rufe ein.«" CR>)>)
       (<AND <EQUAL? ,PRSI ,MD-DECKHAND> <EQUAL? ,PRSO ,MD-CHALK-TUBE> <VERB? MD-SHOW>>
        <TELL "Inez betrachtet die Kreide. »Damit zeichnen wir die Wege für die nächste Schicht an.«" CR>)
       (<AND <EQUAL? ,PRSO ,MD-DECKHAND> <VERB? EXAMINE TELL TALK LISTEN HELLO>>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <COND (<AND ,MD-CREW <L? ,MD-CREW-PHASE 3>>
               <COND (<EQUAL? ,MD-CREW 1>
                      <TELL "Inez ist schon unterwegs. »Wir übernehmen die Rampe. Du kümmerst dich um die Patienten!«" CR>)
                     (T <TELL "Inez winkt nach links. »Wir räumen den Marktgang. Die Leute oben brauchen dich!«" CR>)>)
              (<EQUAL? ,MD-CREW 1>
               <COND (,MD-CLINIC <TELL "Inez wringt die Ärmel aus. »Mara hat alle gezählt. Im Hof wartet die Leitstelle auf Nachricht.«" CR>)
                     (,MD-RAMP <TELL "Inez hält die Rampe. »Der Wagen rollt noch. Schau nach der Bremse!«" CR>)
                     (T <TELL "Inez stemmt sich gegen die Rampe. »Die Pumpe hilft uns hoch.«" CR>)>)
              (<EQUAL? ,MD-CREW 2>
               <COND (,MD-MARKET <TELL "Inez legt den Arm um die Bäckerin. »Alle oben. Die Bake ist noch dunkel.«" CR>)
                     (,MD-BENCH <TELL "Das Team hält den Gang frei. »Die Bank hält. Hol sie da runter!«" CR>)
                     (T <TELL "Das Team hat den Gang geräumt. »Die Bank reicht bis an die Stände, wenn sie fest sitzt.«" CR>)>)
              (,MD-FERRY <TELL "Inez zeigt zum Signalhaus. »Wir können nur einen Ruf beantworten.«" CR>)
              (<NOT ,MD-PLATFORM>
               <TELL "Die Matrosin klammert sich an die Reling. »Die Pumpe unter dem Steg! Schau nach dem Wasserstand!«" CR>)
              (,MD-LINE <TELL "»Die Leine hält! Hilfst du mir rüber?«" CR>)
              (T <TELL "Die Matrosin zeigt auf die Leine. »Unser langer Haken liegt noch im Pumpengang!«" CR>)>)>>

<ROUTINE MD-INEZ-APPEARANCE ()
 <COND (<EQUAL? ,HERE ,MD-QUAY>
        <TELL "Inez wringt am Kai die Ärmel aus." CR>)
       (<EQUAL? ,HERE ,MD-TRIAGE>
        <TELL "Inez wartet, bis ihr Team aufgeschlossen hat." CR>)
       (<EQUAL? ,HERE ,MD-AMBULANCE-BAY>
        <COND (,MD-RAMP <TELL "Inez hält die Rampe frei." CR>)
              (T <TELL "Inez stemmt sich gegen die abgesackte Rampe." CR>)>)
       (<EQUAL? ,HERE ,MD-MARKET-HALL>
        <COND (,MD-BENCH <TELL "Inez sichert den Weg über die Bank." CR>)
              (T <TELL "Inez räumt den Gang zwischen den Ständen." CR>)>)
       (<EQUAL? ,HERE ,MD-MARKET-ROOF>
        <TELL "Inez behält die Bäckerin im Auge." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE MD-PATIENTS-F ()
 <COND (<VERB? EXAMINE>
        <COND (,MD-CLINIC <TELL "Die Patienten sind in Sicherheit." CR>)
              (,MD-TROLLEY <TELL "Mara legt eine Decke um die Schultern des letzten Patienten. Der Wagen steht fest." CR>)
              (T <TELL "Mara hält den rollenden Wagen mit beiden Händen fest." CR>)>)
       (<VERB? TELL TALK HELLO LISTEN>
        <COND (,MD-CLINIC-REPORT <TELL "»Die Höhenstation hat unsere Meldung bestätigt.«" CR>)
              (,MD-CLINIC <TELL "»Alle sind draußen. Im Hof hängt die Gegensprechanlage für die Meldung.«" CR>)
              (<NOT ,MD-RAMP> <TELL "»Die Rampe im Hof hängt schief. So kommen wir da nie hinunter.«" CR>)
              (<NOT ,MD-TROLLEY> <TELL "»Er rollt immer wieder weg. Unten am Rad ist eine Bremse!«" CR>)
              (<NOT ,MD-MANIFEST-READ> <TELL "»Ich muss erst die Namen mit dem Kaiverzeichnis abgleichen.«" CR>)
              (T <TELL "»Alle Namen stimmen. Wir können los.«" CR>)>)
       (<VERB? RPG-RESCUE PULL MOVE>
        <COND (,MD-CLINIC <TELL "Die Patienten sind schon draußen." CR>)
              (<NOT ,MD-RAMP> <TELL "Der Wagen bleibt oben an der schiefen Rampe hängen. Unten im Hof steht eine Handpumpe." CR>)
              (<NOT ,MD-TROLLEY> <TELL "Der Wagen rutscht seitwärts. Mara zeigt auf die Bremse am Rad." CR>)
              (<NOT ,MD-MANIFEST-READ> <TELL "»Ich lasse niemanden zurück. Im Kaiverzeichnis stehen alle Namen.«" CR>)
              (T <SETG MD-CLINIC T>
                 <SCORE-UPD 5>
                 <COND (<EQUAL? ,MD-CREW 1> <MOVE ,MD-DECKHAND ,MD-MARKET-ROOF>)>
                 <TELL "Mara ruft jeden Namen auf. Du hilfst den Patienten über die Rampe. »Im Hof wartet die Leitstelle auf Entwarnung. Die Verbindung im Regal wird oben am Verstärker gebraucht.«" CR>)>)>>

<ROUTINE MD-STALLHOLDERS-F ()
 <COND (<VERB? EXAMINE>
        <COND (,MD-MARKET <TELL "Tomas blickt vom Dach herab. Alle sind oben." CR>)
              (,MD-BENCH <TELL "Der erste Händler setzt vorsichtig einen Fuß auf die Bank. Sie hält." CR>)
              (T <TELL "Tomas zählt die Händler. Zwischen ihren Ständen und dem trockenen Gang fehlt eine Stufe." CR>)>)
       (<VERB? TELL TALK HELLO LISTEN>
        <COND (,MD-MARKET-REPORT <TELL "»Sogar die Bäckerin hat es geschafft. Die Bake blinkt schon.«" CR>)
              (,MD-MARKET <TELL "»Alle sind oben. Vom Dach aus sieht man die Höhenstation.«" CR>)
              (<NOT ,MD-BENCH> <TELL "»Der Schritt ist zu groß. Wir brauchen eine feste Stufe unter den Ständen.«" CR>)
              (<NOT ,MD-MANIFEST-READ> <TELL "»Ich will die Namen mit dem Kaiverzeichnis abgleichen.«" CR>)
              (T <TELL "Tomas zählt an den Fingern ab. »Alle da. Die Bank hält uns aus.«" CR>)>)
       (<VERB? RPG-RESCUE PULL MOVE>
        <COND (,MD-MARKET <TELL "Die Händler sind schon in Sicherheit." CR>)
              (<NOT ,MD-BENCH> <TELL "Die Bank kippt unter deinem Fuß weg. Auf der Lastentafel ist eine sichere Stellung eingezeichnet." CR>)
              (<NOT ,MD-MANIFEST-READ> <TELL "Tomas will die Namen mit dem Kaiverzeichnis vergleichen, bevor jemand aufbricht." CR>)
              (T <SETG MD-MARKET T>
                 <SCORE-UPD 5>
                 <COND (<EQUAL? ,MD-CREW 2> <MOVE ,MD-DECKHAND ,MD-MARKET-ROOF>)>
                 <TELL "Du hältst die Bank, während die Händler hinabsteigen. Tomas führt alle aufs Dach im Norden. »Die Bake dort oben muss der Höhenstation Entwarnung geben.«" CR>)>)>>

<ROUTINE MSG-CREW-EXAMINE-RESCUED ()
 <TELL "Das Team wickelt die Passagiere in Folienmäntel am Flussufer ein. Die Chefin hebt den Daumen." CR>>

<ROUTINE MSG-CREW-EXAMINE ()
 <TELL "Feuerwehrleute in gelben Mänteln halten ein Netz über den Fluss. Ihre Chefin schaut vom Überkopfkabel zu den zerbrochenen Schienen, dann ruft sie durch den Regen nach oben." CR>>

<ROUTINE MSG-CREW-TELL-RESCUED ()
 <COND (,MD-RELAY
        <TELL "»Hörst du das?« Die Chefin hält mitten beim Falten des Netzes inne. Einen Atemzug lang gibt es nur Regen. »Keine Rotoren. Meine Leute können jetzt die Flusstreppe benutzen.«" CR>)
       (T
        <TELL "»Alle sind draußen«, ruft die Chefin und wringt Flusswasser aus einem Handschuh. »Im Osten bewacht eine Drohne das Relais. Ich zähle hier noch mal alle durch.«" CR>)>>

<ROUTINE MSG-CREW-TELL ()
 <COND (<MD-STRAP-TAUT?> <TELL "»Der Wagen hält!«, ruft die Chefin. »Zum Netz ist es nur ein Schritt. Die Leute brauchen oben eine Hand.«" CR>)
       (T <TELL "»Wir halten das Netz!«, ruft die Chefin. »Aber die Tür schwingt immer wieder weg. Bei dir oben ist das Geländer noch fest.«" CR>)>>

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
              (T <TELL "»Das Kabel hält kaum noch«, ruft die Chefin. »Aber das Geländer da oben sitzt fest im Beton.«" CR>)>)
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
        <TELL "Jude hat hinter jedem Ohr einen Bleistift. Seine Ärmel sind nass. Er geht die Kleiderhaken durch und zählt offenbar die Lücken." CR>)
       (<VERB? TELL HELLO>
        <COND (<EQUAL? ,PRSI ,MD-COAT-CLAIM>
               <COND (,MD-CLAIM-DRY
                      <TELL "Jude hält den Bleistift mitten in der Bewegung an. »Roter Knopf. Das Mädchen an der Luke hat zweimal danach gefragt. Es schaut immer wieder zu den Rückgabeklammern.«" CR>)
                     (T <TELL "Jude hält seine Finger von der nassen Ecke fern. »Nasse Tinte klebt am Daumen. Mein Ärmel war nach der ersten Nacht ganz blau.«" CR>)>)
              (<EQUAL? ,PRSI ,MD-SORTING-HOOKS>
               <TELL "Jude streicht über die leeren Haken. »Die Zettel zählen die Mäntel, die reinkommen. Die Scheine zeigen mir, wer zurückkommt.«" CR>)
              (T
               <TELL "Jude zieht seinen Ärmel unter einem Bügel hervor. »Die Mäntel sind sortiert. Jetzt muss ich die Stimmen an der Luke den Scheinen zuordnen.«" CR>)>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)>>
<OBJECT MD-SALMA (IN MD-INSPECTION-CRADLE) (DESC "Salma")
 (SYNONYM SALMA OPERATOR BEDIENER) (ADJECTIVE HOIST CRADLE)
 (FLAGS ACTORBIT ARTICLEBIT) (DESCFCN MD-SALMA-F) (ACTION MD-SALMA-F)>

<ROUTINE MD-SALMA-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC> <TELL "Salma stemmt sich gegen das Geländer." CR>)
       (.CONTEXT <RFALSE>)
       (<VERB? EXAMINE>
        <TELL "Eine Fettspur zieht sich von Salmas kleinem Finger bis zur Ärmelnaht. Mit einem Stiefel hält sie ein loses Brett fest. Sie sucht einen Griff, ohne aus der Kabine zu greifen." CR>)
       (<VERB? TELL HELLO>
        <COND (<EQUAL? ,PRSI ,MD-CAGE-KEEPER ,MD-CHALK-TUBE>
               <COND (<IN? ,MD-CAGE-PIN ,MD-CAGE-KEEPER>
                      <TELL "Salma schnippt gegen den Haltestift. »Jetzt kann der Träger ruhig ruckeln. Die Kreide bleibt in der Schale.«" CR>)
                     (T <TELL "Salma lässt die lose Sicherung gegen die Schale klappern. »Das Gelenk klappt genau da auf, wo wir unter dem Balken durchfahren.«" CR>)>)
              (<NOT <0? ,MD-CAGE-PHASE>>
               <TELL "»Warte, bis wir auf Höhe der Schwelle sind«, sagt Salma und behält die Führungsschiene im Blick." CR>)
              (,MD-CAGE-HIGH <TELL "Salma peilt über die Schwelle. »Hier sehe ich nur die Unterseite. Die Markierung gehört auf den Balken. Die Prüfbank steht auf der Versorgungsebene.«" CR>)
              (T <TELL "Salma schaut an der Führungsschiene hinauf. »Ich muss oben am Balken eine neue Markierung machen. Die Reservekreide hilft mir hier unten wenig.«" CR>)>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)>>
<OBJECT MD-EDDA (IN MD-BELL-BENCH) (DESC "Edda")
 (SYNONYM EDDA CARPENTER TISCHLER) (ADJECTIVE CLINIC)
 (FLAGS ACTORBIT ARTICLEBIT) (DESCFCN MD-EDDA-F) (ACTION MD-EDDA-F)>

<ROUTINE MD-EDDA-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<IN? ,MD-EDDA ,MD-BELL-BENCH> <TELL "Edda prüft die Backen des Schraubstocks." CR>)
              (T <TELL "Edda steht neben dem Probenvorhang." CR>)>)
       (.CONTEXT <RFALSE>)
       (<AND <EQUAL? ,PRSO ,MD-EDDA> <VERB? EXAMINE>>
        <TELL "Edda prüft die Oberfläche mit der Handkante, damit sie an den Fingern keine Splitter bekommt." CR>)
       (<AND <EQUAL? ,PRSO ,MD-EDDA> <VERB? TELL HELLO>>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <COND (<EQUAL? ,PRSI ,MD-PRACTICE-BELL ,MD-FELT-PAD>
               <TELL "Edda drückt den Filz am Schraubstock zusammen. »In der Klinik sollen sie den Ton hören und danach noch einander verstehen.«" CR>)
              (<EQUAL? ,PRSI ,MD-REHEARSAL-CURTAIN>
               <TELL "»Der Vorhang schluckt das Echo. Sonst hört man nur noch die lauteste Stimme.«" CR>)
              (T
               <TELL "Edda legt die Hand an die Wand. »Wir üben, wie alle aus der Klinik kommen. Beim letzten Alarm sind die Leute einfach am Podest vorbeigerannt.«" CR>)>)
       (<AND <EQUAL? ,PRSI ,MD-EDDA> <VERB? MD-SHOW GIVE>>
        <COND (<NOT <EQUAL? ,PRSO ,MD-PRACTICE-BELL>>
               <TELL "Edda wischt sich die Hände ab und wartet auf eine Erklärung." CR>)
              (<VERB? GIVE>
               <TELL "»Ich erreiche die Glocke sowieso.« Edda zeigt nach unten. »Mina kann selbst prüfen, ob sie drankommt.«" CR>)
              (<AND ,MD-PRACTICE-HEARD <IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>>
               <TELL "Edda wartet, bis Minas Schuhe scharren. »Genau den Ton haben wir gebraucht.«" CR>)
              (<IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>
               <TELL "Edda fährt mit dem Finger knapp über dem Filz entlang. »Der Klöppel hat noch Platz. Wie das wohl am Vorhang klingt?«" CR>)
              (T <TELL "Edda beugt sich zum blanken Rand. »Genau da hat sie das letzte Mal so geschrillt.«" CR>)>)>>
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
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC> <TELL D ,MD-NABIL " beobachtet den Signalausleger." CR>)
       (.CONTEXT <RFALSE>)
       (<AND <EQUAL? ,PRSO ,MD-NABIL> <VERB? EXAMINE>>
        <TELL "An einem Knie von Nabils Hose klebt trockener Staub. Wo immer das Hochwasser hinreicht, hat er noch eine Stelle gefunden, an der er auf Augenhöhe damit war." CR>)
       (<AND <EQUAL? ,PRSO ,MD-NABIL> <VERB? TELL HELLO>>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <COND (,MD-LOW-WALK-OPEN
               <TELL "»Das Tor bleibt offen«, sagt Nabil. »Ich war selbst auf der untersten Stufe. Lass den Wimpel hängen, wenn du kannst. Vom Wasser aus sieht man das Tor kaum.«" CR>)
              (T
               <TELL "Nabil lässt das Wasser nicht aus dem Blick. »Die niedrige Stufe ist für die Leute von der Fähre. Ein weißes Tuch über dem Pfeilerstein sehe ich von hier früher als einen Passagier.«" CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-RIVER-PENNANT> <EQUAL? ,PRSI ,MD-NABIL>
             <VERB? MD-SHOW GIVE>>
        <COND (<VERB? GIVE>
               <TELL "Er hebt die Hände. »So hoch wie möglich. Der Ausleger am Pfeilerstein reicht aus.«" CR>)
              (T
               <TELL "Nabil findet den blauen Faden, ohne das Tuch umzudrehen. »Der Nachtwimpel eurer Fähre. Weiß für Stehplätze, blau für Sitzplätze. Den hat jemand geflickt, seit ich ihn zuletzt hissen durfte.«" CR>)>)>>
<GLOBAL MD-BOY-TAPPED <>>
<ROUTINE MD-BOY-FROM-BRIDGE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-YELLOW-BOY>> <RFALSE>)
       (<VERB? RPG-RESCUE LOWER MOVE PULL> <PERFORM ,V?RPG-RESCUE ,TRAM> <RTRUE>)
       (<VERB? EXAMINE>
        <COND (,RESCUED <TELL "Der Junge ist mit den anderen in Sicherheit." CR>)
              (<MD-STRAP-TAUT?> <TELL "Der Junge streckt die Hand nach dir aus. Unter ihm halten die Retter das Netz." CR>)
              (T <TELL "Ein gelber Ärmel klemmt in der Tür. Der Junge kann erst heraus, wenn der Wagen stillsteht." CR>)>)
       (<AND <VERB? WAVE> <NOT ,RESCUED>>
        <TELL "Ein gelber Ärmel hebt sich zum Gruß." CR>)
       (<AND <VERB? WAVE TELL HELLO YELL> ,RESCUED>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <TELL "Er ist schon unten am Ufer." CR>)
       (<VERB? TELL HELLO YELL>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <TELL "»Kommst du uns holen?« Seine Stimme geht fast im Wind unter." CR>)>>

<OBJECT MD-YELLOW-BOY (IN TRAM) (DESC "Junge im gelben Regenmantel")
 (SYNONYM BOY CHILD PASSENGER JUNGE KIND PASSAGIER JUNGEN JUNGS) (ADJECTIVE YELLOW SMALL)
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
