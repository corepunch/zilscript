<DIRECTIONS NORTH EAST WEST SOUTH NE NW SE SW UP DOWN IN OUT LAND>

<GLOBAL SCALE-SEEN <>>

<GLOBAL CLOCK-SEEN <>>

<GLOBAL LEDGER-READ <>>

<GLOBAL CAB-SEEN <>>

<GLOBAL SEAL-SEEN <>>

<GLOBAL REG-READ <>>

<GLOBAL CASE-READY <>>

<GLOBAL CASE-DONE <>>

<GLOBAL CRATE-INSPECTED <>>

<GLOBAL CRATE-CLOSED <>>

<GLOBAL SCORE-MAX 65>
<GLOBAL RANKINGS
    <LTABLE "Neugieriger Beobachter"
         "Nachtschreiber"
         "Waagenprüfer"
         "Auktionsermittler"
         "Waagenmeister">>

<ROOM VESTIBULE (DESC "Auktionsvorhalle") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (NORTH TO CHAMBER) (EAST TO CLOAKROOM) (WEST TO LDG-QUAY-1) (ACTION VESTIBULE-F)>

<ROOM CHAMBER (DESC "Anhörungskammer") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (SOUTH TO VESTIBULE) (WEST TO SCALEHOUSE) (EAST TO RECORDS) (NORTH TO REGISTRY) (ACTION CHAMBER-F)>

<ROOM CLOAKROOM (DESC "Garderobe") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (WEST TO VESTIBULE) (EAST TO LDG-CREW-1) (ACTION CLOAKROOM-F)>

<ROOM SCALEHOUSE (DESC "Waagenraum") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (EAST TO CHAMBER) (WEST TO LDG-PULSE-1) (ACTION SCALEHOUSE-F)>

<ROOM RECORDS (DESC "Aktenraum") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (WEST TO CHAMBER) (NORTH TO CAGE) (EAST TO LDG-FILE-1) (ACTION RECORDS-F)>

<ROOM CAGE (DESC "Transitkäfig") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (SOUTH TO RECORDS) (NORTH TO LDG-PACK-1) (ACTION CAGE-F)>

<ROOM REGISTRY (DESC "Öffentliche Registratur") (IN ROOMS) (FLAGS RLANDBIT ONBIT)
 (SOUTH TO CHAMBER) (NORTH TO LDG-BID-1) (EAST TO LDG-DAWN-1) (ACTION REGISTRY-F)>

<OBJECT MNOTICE (IN VESTIBULE) (DESC "Auktionsaushang")
 (SYNONYM AUSHANG BEKANNTMACHUNG PLAKAT) (ADJECTIVE AUKTION FEUCHT) (FLAGS NDESCBIT READBIT) (ACTION MNOTICE-F)>

<OBJECT MIVES (IN CLOAKROOM) (DESC "Porter Ives")
 (SYNONYM IVES PORTER MANN) (ADJECTIVE PORTER) (FLAGS NDESCBIT ACTORBIT) (ACTION MIVES-F)>

<OBJECT MVENN (IN CHAMBER) (DESC "Schreiberin Venn")
 (SYNONYM VENN SCHREIBERIN BEAMTIN) (ADJECTIVE SCHREIBERIN) (FLAGS NDESCBIT ACTORBIT) (ACTION MVENN-F)>

<OBJECT MORR (IN REGISTRY) (DESC "Taxator Orr")
 (SYNONYM ORR TAXATOR GUTACHTER MANSCHETTE MANSCHETTEN ANZUG) (ADJECTIVE TAXATOR) (FLAGS NDESCBIT ACTORBIT) (ACTION MORR-F)>

<OBJECT MSCALE (IN SCALEHOUSE) (DESC "Waage")
 (SYNONYM WAAGE WAAGEN GERAET DRUCKER STREIFEN) (ADJECTIVE WIEGEN PLATTFORM) (FLAGS NDESCBIT) (ACTION MSCALE-F)>

<OBJECT MCLOCK (IN SCALEHOUSE) (DESC "Uhr")
 (SYNONYM UHR ZEITMESSER WANDUHR) (ADJECTIVE WAND KAPUTT) (FLAGS NDESCBIT) (ACTION MCLOCK-F)>

<OBJECT MLEDGER (IN RECORDS) (DESC "Mitternachtsregister")
 (SYNONYM BUCH REGISTER HEFT BLAETTER EINTRAG MITTERNACHTSREGISTER) (ADJECTIVE MITTERNACHT) (FLAGS NDESCBIT READBIT) (ACTION MLEDGER-F)>

<OBJECT MCAB (IN RECORDS) (DESC "Schlüsselschrank")
 (SYNONYM SCHRANK KASTEN SCHLUESSELKASTEN SCHLUESSELSCHRANK SCHLÜSSELKASTEN SCHLÜSSELSCHRANK) (ADJECTIVE SCHLUESSEL SCHLÜSSEL) (FLAGS NDESCBIT) (ACTION MCAB-F)>

<OBJECT MSEAL (IN CAGE) (DESC "Syndikatsiegel")
 (SYNONYM SIEGEL WACHS ABDRUCK HAKEN SYNDIKATSIEGEL) (ADJECTIVE SYNDIKAT GERISSEN) (FLAGS NDESCBIT) (ACTION MSEAL-F)>

<OBJECT MCRATE (IN CAGE) (DESC "Transitkiste")
 (SYNONYM KISTE TRANSPORTKISTE VERSCHLUSS DECKEL TRANSITKISTE) (ADJECTIVE TRANSIT LEER) (FLAGS NDESCBIT) (ACTION MCRATE-F)>

<OBJECT MREG (IN REGISTRY) (DESC "Schichtregister")
 (SYNONYM REGISTER UNTERSCHRIFTEN UNTERSCHRIFT BUCH SEITEN SCHICHTREGISTER) (ADJECTIVE SCHICHT OEFFENTLICH) (FLAGS NDESCBIT READBIT) (ACTION MREG-F)>

<OBJECT MPANEL (IN CHAMBER) (DESC "Beweispanel")
 (SYNONYM PANEL BEWEISBOARD BOARD TAFEL) (ADJECTIVE BEWEIS) (FLAGS NDESCBIT TURNBIT) (ACTION MPANEL-F)>

<OBJECT MIVES-TAB (IN CHAMBER) (DESC "Ives-Karte")
 (SYNONYM KARTE ZETTEL) (ADJECTIVE IVES PORTER) (FLAGS NDESCBIT TURNBIT INVISIBLE) (ACTION MIVES-TAB-F)>

<OBJECT MORR-TAB (IN CHAMBER) (DESC "Orr-Karte")
 (SYNONYM KARTE ZETTEL) (ADJECTIVE ORR TAXATOR) (FLAGS NDESCBIT TURNBIT INVISIBLE) (ACTION MORR-TAB-F)>

<OBJECT MURN (IN VESTIBULE) (DESC "Kaffeekessel")
 (SYNONYM KESSEL KAFFEE KAFFEEKESSEL SCHLAMM) (ADJECTIVE KAFFEE STAHL) (FLAGS NDESCBIT) (ACTION MURN-F)>

<OBJECT MCOAT (IN CLOAKROOM) (DESC "nasser Mantel")
 (SYNONYM MANTEL TASCHEN TASCHE) (ADJECTIVE NASS SCHWER) (FLAGS NDESCBIT) (ACTION MCOAT-F)>

<OBJECT MFOOT (IN VESTIBULE) (DESC "Fußspuren")
 (SYNONYM FUSSSPUREN SPUREN FLIESEN) (ADJECTIVE NASS) (FLAGS NDESCBIT PLURALBIT) (ACTION MFOOT-F)>

<OBJECT MTABLE (IN CHAMBER) (DESC "Tisch")
 (SYNONYM TISCH STUEHLE STUHL) (ADJECTIVE LANG EICHE) (FLAGS NDESCBIT) (ACTION MTABLE-F)>

<OBJECT MPEGS (IN CLOAKROOM) (DESC "Haken")
 (SYNONYM HAKEN KLEIDERHAKEN) (ADJECTIVE MESSING LEER MANTEL) (FLAGS NDESCBIT PLURALBIT) (ACTION MPEGS-F)>

<OBJECT MDUST (IN SCALEHOUSE) (DESC "Staub")
 (SYNONYM STAUB VIERECKE) (ADJECTIVE GRAU SAUBER) (FLAGS NDESCBIT) (ACTION MDUST-F)>

<OBJECT MSHELVES (IN RECORDS) (DESC "Regale")
 (SYNONYM REGALE REGAL BUECHER) (ADJECTIVE ALT TUCH) (FLAGS NDESCBIT PLURALBIT) (ACTION MSHELVES-F)>

<OBJECT MCEILING (IN RECORDS) (DESC "Decke")
 (SYNONYM DECKE LECK PUTZ) (ADJECTIVE UNDICHT) (FLAGS NDESCBIT) (ACTION MCEILING-F)>

<OBJECT MGRILLE (IN RECORDS) (DESC "Gitter")
 (SYNONYM GITTER GATTERTOR) (ADJECTIVE EISEN FALTBAR) (FLAGS NDESCBIT) (ACTION MGRILLE-F)>


<OBJECT MKEYS (IN RECORDS) (DESC "Käfigschlüssel")
 (SYNONYM SCHLUESSEL SCHLUESSELTAG HAKENRING SCHLUESSELRING) (ADJECTIVE KAEFIG MESSING ORR TAXATOR) (FLAGS NDESCBIT PLURALBIT) (ACTION MKEYS-F)>

<OBJECT MPOCKETS (IN CLOAKROOM) (DESC "Kreidestummel")
 (SYNONYM KREIDE STUMMEL FAHRKARTE BONBON) (ADJECTIVE VERSAND STRASSENBAHN ZUCKERBONBON) (FLAGS NDESCBIT INVISIBLE) (ACTION MPOCKETS-F)>

<OBJECT MRADIATOR (IN CLOAKROOM) (DESC "Heizkörper")
 (SYNONYM HEIZKOERPER DAMPF HEIZUNG) (ADJECTIVE ZISCHEND HEISS) (FLAGS NDESCBIT) (ACTION MRADIATOR-F)>

<OBJECT MPAPERS (IN CHAMBER) (DESC "Venns Unterlagen")
 (SYNONYM UNTERLAGEN STIFT NOTIZEN) (ADJECTIVE VENN) (FLAGS NDESCBIT READBIT PLURALBIT) (ACTION MPAPERS-F)>

<OBJECT MTUBE (IN SCALEHOUSE) (DESC "Sprachrohr")
 (SYNONYM ROHR SPRACHROHR PULSROHR) (ADJECTIVE SPRECHEND) (FLAGS NDESCBIT) (ACTION MTUBE-F)>

<OBJECT MFELT (IN CAGE) (DESC "Filzecken")
 (SYNONYM FILZ ECKEN ECKE TABLETT) (ADJECTIVE FILZ ZWEI) (FLAGS NDESCBIT PLURALBIT INVISIBLE) (ACTION MFELT-F)>

<OBJECT MOIL (IN CAGE) (DESC "Öl-Halbkreis")
 (SYNONYM OEL HALBKREIS KREIS) (ADJECTIVE ORANGE SCHARNIER) (FLAGS NDESCBIT INVISIBLE) (ACTION MOIL-F)>

<OBJECT MWIRE (IN CAGE) (DESC "Drahtgitterwände")
 (SYNONYM DRAHT WAENDE WAND MASCHE GEFLECHT) (ADJECTIVE DRAHT) (FLAGS NDESCBIT PLURALBIT) (ACTION MWIRE-F)>

<OBJECT MSLEEVE (IN REGISTRY) (DESC "Dokumentenmappe")
 (SYNONYM MAPPE DOKUMENTENMAPPE LEDERMAPPE) (ADJECTIVE DOKUMENT LANG LEDER) (FLAGS NDESCBIT) (ACTION MSLEEVE-F)>

; Öffentlicher Kai und Anlieferung

<ROOM LDG-QUAY-1 (IN ROOMS) (DESC "Fährenpassage") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Luft in der Fährenpassage schmeckt nach Münzen. Hinter dem Glas hängt ein gefalteter Tarif tief genug, dass Passagiere ihn im Sitzen lesen können. Die Kopfsteinrampe liegt westlich, die Auktionsvorhalle östlich.")
 (WEST TO LDG-QUAY-2) (EAST TO VESTIBULE)>
<OBJECT LDG-QUAY-1-FIX (IN LDG-QUAY-1) (DESC "gefalteter Tarif")
 (SYNONYM TARIF BEKANNTMACHUNG) (ADJECTIVE GEFALTET FAEHRE) (FLAGS NDESCBIT CONTBIT)
 (ACTION LDG-QUAY-1-FIX-F)>

<ROOM LDG-QUAY-2 (IN ROOMS) (DESC "Kopfsteinrampe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Kopfsteinrampe hat eine saubere Abfertigungsrinne, in der die Fährenräder noch eine Kiste bergab führen würden. Die Fährenpassage führt östlich, der öffentliche Kran nördlich. Die Treppe zu Liegeplatz Neun geht abwärts.")
 (EAST TO LDG-QUAY-1) (DOWN TO LDG-QUAY-3) (NORTH TO LDG-QUAY-5)>
<OBJECT LDG-QUAY-2-FIX (IN LDG-QUAY-2) (DESC "Abfertigungsrinne")
 (SYNONYM RINNE SPUR) (ADJECTIVE ABFERTIGUNG FAHR) (FLAGS NDESCBIT)
 (ACTION LDG-QUAY-2-FIX-F)>

<ROOM LDG-QUAY-3 (IN ROOMS) (DESC "Treppe zu Liegeplatz Neun") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine nummerierte Vertäuung steht vor der letzten trockenen Stufe, das schwarze Wasser spiegelt sich im nassen Oberteil. Die Kaizollstation liegt südlich. Die Kopfsteinrampe ist oben.")
 (UP TO LDG-QUAY-2) (SOUTH TO LDG-QUAY-4)>
<OBJECT LDG-QUAY-3-FIX (IN LDG-QUAY-3) (DESC "nummerierte Vertäuung")
 (SYNONYM VERTAEUUNG POLLER) (ADJECTIVE NUMMERIERT EISEN) (FLAGS NDESCBIT)
 (ACTION LDG-QUAY-3-FIX-F)>

<ROOM LDG-QUAY-4 (IN ROOMS) (DESC "Kaizollstation") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-QUAY-4-LOOK)
 (NORTH TO LDG-QUAY-3) (WEST TO LDG-QUAY-9 IF LDG-QUAY-8-USED ELSE "Der Verbindungsweg ist noch geschlossen. Nimm den offenen Weg drum herum.")>
<OBJECT LDG-QUAY-4-FIX (IN LDG-QUAY-4) (DESC "Inspektionsflagge")
 (SYNONYM FLAGGE WIMPEL) (ADJECTIVE INSPEKTION WEISS) (FLAGS NDESCBIT)
 (ACTION LDG-QUAY-4-FIX-F)>

<ROOM LDG-QUAY-5 (IN ROOMS) (DESC "Öffentlicher Kran") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Krankupplung hält unter einem staubigen Rand, wo eine Person sie erreichen könnte, ohne die öffentliche Rampe zu verlassen. Die Kopfsteinrampe liegt südlich, der seewärtige Uhrenträger westlich.")
 (SOUTH TO LDG-QUAY-2) (WEST TO LDG-QUAY-6)>
<OBJECT LDG-QUAY-5-FIX (IN LDG-QUAY-5) (DESC "Krankupplung")
 (SYNONYM KUPPLUNG HEBEL) (ADJECTIVE KRAN MESSING) (FLAGS NDESCBIT)
 (ACTION LDG-QUAY-5-FIX-F)>

<ROOM LDG-QUAY-6 (IN ROOMS) (DESC "Seewärtiger Uhrenträger") (FLAGS RLANDBIT ONBIT)
 (LDESC "Auf einem trockenen Träger unter der Treppe liegt ein gestempelter Gezeitenpin, als wäre er kleiner als ein Lineal. Der öffentliche Kran liegt östlich, der Regenunterstand südlich.")
 (EAST TO LDG-QUAY-5) (SOUTH TO LDG-QUAY-7)>
<OBJECT LDG-QUAY-6-FIX (IN LDG-QUAY-6) (DESC "Gezeitenpin")
 (SYNONYM PIN MARKIERUNG) (ADJECTIVE GEZEIT GESTEMPELT) (FLAGS NDESCBIT TURNBIT)
 (ACTION LDG-QUAY-6-FIX-F)>

<ROOM LDG-QUAY-7 (IN ROOMS) (DESC "Regenunterstand") (FLAGS RLANDBIT ONBIT)
 (LDESC "Drei Personen würden hinter dem ausgefransten Öltuchvorhang passen, wenn keine von ihnen sagen wollte, wer zuerst angekommen war. Der seewärtige Uhrenträger liegt nördlich, das Kaigestell westlich.")
 (NORTH TO LDG-QUAY-6) (WEST TO LDG-QUAY-8)>
<OBJECT LDG-QUAY-7-FIX (IN LDG-QUAY-7) (DESC "Öltuchvorhang")
 (SYNONYM VORHANG KLAPPE) (ADJECTIVE OELTUCH AUSGEFRANST) (FLAGS NDESCBIT)
 (ACTION LDG-QUAY-7-FIX-F)>

<ROOM LDG-QUAY-8 (IN ROOMS) (DESC "Kaigestell") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine gespannte Beleghalterung klickt noch im Wind. Vor langer Zeit war es jemandes letzte Arbeit eines Abends. Der Regenunterstand liegt östlich. Der Hafenausgang ist unten.")
 (EAST TO LDG-QUAY-7) (DOWN TO LDG-QUAY-9)>
<OBJECT LDG-QUAY-8-FIX (IN LDG-QUAY-8) (DESC "Beleghalterung")
 (SYNONYM HALTERUNG HALTER) (ADJECTIVE BELEG GESPANNT) (FLAGS NDESCBIT CONTBIT)
 (ACTION LDG-QUAY-8-FIX-F)>

<ROOM LDG-QUAY-9 (IN ROOMS) (DESC "Hafenausgang") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-QUAY-9-LOOK)
 (UP TO LDG-QUAY-8) (EAST TO LDG-QUAY-4 IF LDG-QUAY-8-USED ELSE "Der Verbindungsweg ist noch geschlossen. Nimm den offenen Weg drum herum.")>
<OBJECT LDG-QUAY-9-FIX (IN LDG-QUAY-9) (DESC "abgenutzter Drehteller")
 (SYNONYM DREHTELLER PORTAL) (ADJECTIVE ABGENUTZT AUSGANG) (FLAGS NDESCBIT TURNBIT)
 (ACTION LDG-QUAY-9-FIX-F)>

; Die Arbeiterräume

<ROOM LDG-CREW-1 (IN ROOMS) (DESC "Trockenraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Trockenraum riecht nach Seife, außer einem Stopfring, der mit weißem Faden durchkreuzt ist. Der Vertretungsschalter liegt östlich, die Garderobe westlich.")
 (EAST TO LDG-CREW-2) (WEST TO CLOAKROOM)>
<OBJECT LDG-CREW-1-FIX (IN LDG-CREW-1) (DESC "Stopfring")
 (SYNONYM RING REIF) (ADJECTIVE STOPF HOLZ) (FLAGS NDESCBIT)
 (ACTION LDG-CREW-1-FIX-F)>

<ROOM LDG-CREW-2 (IN ROOMS) (DESC "Vertretungsschalter") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-CREW-2-LOOK)
 (WEST TO LDG-CREW-1) (DOWN TO LDG-CREW-3) (NE TO LDG-CREW-9 IF LDG-CREW-8-USED ELSE "Der Verbindungsweg ist noch geschlossen. Nimm den offenen Weg drum herum.")>
<OBJECT LDG-CREW-2-FIX (IN LDG-CREW-2) (DESC "Lohnkarte")
 (SYNONYM KARTE BELEG LOHNKARTE) (ADJECTIVE LOHN MITGENOMMEN) (FLAGS NDESCBIT TURNBIT)
 (ACTION LDG-CREW-2-FIX-F)>

<ROOM LDG-CREW-3 (IN ROOMS) (DESC "Wäschetreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Auf der äußersten Wäschestufe liegt ein dünner weißer Kreidebalken und auf allen anderen Schuhwichse. Der Pausenraum liegt östlich. Der Vertretungsschalter ist oben.")
 (UP TO LDG-CREW-2) (EAST TO LDG-CREW-4)>
<OBJECT LDG-CREW-3-FIX (IN LDG-CREW-3) (DESC "weißer Kreidebalken")
 (SYNONYM BALKEN KREIDE) (ADJECTIVE WEISS VERSAND KREIDE) (FLAGS NDESCBIT)
 (ACTION LDG-CREW-3-FIX-F)>

<ROOM LDG-CREW-4 (IN ROOMS) (DESC "Pausenraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Akkordeonregal erstreckt sich über die Breite des Pausenraums, sodass niemand ungesehen über eine aufgeschlagene Seite lehnen kann. Die Wäschetreppe liegt westlich, das Fenster bei der Glocke nördlich. Eine schmale Tür führt östlich zum Zeugengang.")
 (WEST TO LDG-CREW-3) (NORTH TO LDG-CREW-5) (EAST TO LDG-WITNESS-DOOR)>
<OBJECT LDG-CREW-4-FIX (IN LDG-CREW-4) (DESC "Akkordeonregal")
 (SYNONYM REGAL AKKORDEON AKKORDEONREGAL) (ADJECTIVE AKKORDEON PAPIER) (FLAGS NDESCBIT CONTBIT)
 (ACTION LDG-CREW-4-FIX-F)>

<ROOM LDG-CREW-5 (IN ROOMS) (DESC "Fenster bei der Glocke") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Emailledeckel zittert, wann immer jemand die Treppe heraufkommt. Der Tee wurde nicht angerührt. Der Pausenraum liegt südlich. Die Pförtnertreppe führt hinauf.")
 (SOUTH TO LDG-CREW-4) (UP TO LDG-CREW-6)>
<OBJECT LDG-CREW-5-FIX (IN LDG-CREW-5) (DESC "Emailledeckel")
 (SYNONYM DECKEL URN) (ADJECTIVE TEE EMAILLE URN) (FLAGS NDESCBIT CONTBIT)
 (ACTION LDG-CREW-5-FIX-F)>

<ROOM LDG-CREW-6 (IN ROOMS) (DESC "Pförtnertreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine lockere Stiefelplatte gibt ein eigenes Klopfen von sich, wenn das Gebäude sich setzt. Die Akkordwerksnische liegt östlich. Das Fenster bei der Glocke ist unten.")
 (DOWN TO LDG-CREW-5) (EAST TO LDG-CREW-7)>
<OBJECT LDG-CREW-6-FIX (IN LDG-CREW-6) (DESC "lockere Stiefelplatte")
 (SYNONYM STIEFELPLATTE PLATTE) (ADJECTIVE LOCKER EISEN) (FLAGS NDESCBIT)
 (ACTION LDG-CREW-6-FIX-F)>

<ROOM LDG-CREW-7 (IN ROOMS) (DESC "Akkordwerksnische") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Überstundenrad rückt einen Klick vor, wenn die Wand zittert, fällt aber immer in dieselbe Einteilung zurück. Die Pförtnertreppe steht westlich, die Personalpoststube südlich.")
 (WEST TO LDG-CREW-6) (SOUTH TO LDG-CREW-8)>
<OBJECT LDG-CREW-7-FIX (IN LDG-CREW-7) (DESC "Überstundenrad")
 (SYNONYM RAD ZIFFERBLATT UEBERSTUNDENRAD) (ADJECTIVE UEBERSTUNDEN MESSING) (FLAGS NDESCBIT TURNBIT)
 (ACTION LDG-CREW-7-FIX-F)>

<ROOM LDG-CREW-8 (IN ROOMS) (DESC "Personalpoststube") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-CREW-8-LOOK)
 (NORTH TO LDG-CREW-7) (UP TO LDG-CREW-9)
 (SW TO LDG-FILE-9 IF LDG-FILE-6-USED ELSE "Nur ein beglaubigter Nachtrag erlaubt dir, diesen Korridor zur Personalpoststube zu nutzen.")>
<OBJECT LDG-CREW-8-FIX (IN LDG-CREW-8) (DESC "Gewerkschaftsrohr")
 (SYNONYM ROHR KAPSEL GEWERKSCHAFTSROHR) (ADJECTIVE GEWERKSCHAFT ZINN) (FLAGS NDESCBIT CONTBIT)
 (ACTION LDG-CREW-8-FIX-F)>

<ROOM LDG-CREW-9 (IN ROOMS) (DESC "Rückkehrabsatz") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-CREW-9-LOOK)
 (DOWN TO LDG-CREW-8) (SW TO LDG-CREW-2 IF LDG-CREW-8-USED ELSE "Der Verbindungsweg ist noch geschlossen. Nimm den offenen Weg drum herum.")>
<OBJECT LDG-CREW-9-FIX (IN LDG-CREW-9) (DESC "Holzpfeife")
 (SYNONYM PFEIFE ROHR HOLZPFEIFE) (ADJECTIVE HOLZ GEKERBT) (FLAGS NDESCBIT)
 (ACTION LDG-CREW-9-FIX-F)>

; Die unabhängigen Uhren

<ROOM LDG-PULSE-1 (IN ROOMS) (DESC "Reglerwerkstatt") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Federhaken glänzt an einem Pendel, das kurz vor dem Gehäuse stehen geblieben ist. Der Uhrschraubstock liegt westlich, der Waagenraum östlich.")
 (WEST TO LDG-PULSE-2) (EAST TO SCALEHOUSE)>
<OBJECT LDG-PULSE-1-FIX (IN LDG-PULSE-1) (DESC "Pendelhaken")
 (SYNONYM HAKEN KLEMME PENDELHAKEN) (ADJECTIVE PENDEL FEDER) (FLAGS NDESCBIT)
 (ACTION LDG-PULSE-1-FIX-F)>

<ROOM LDG-PULSE-2 (IN ROOMS) (DESC "Uhrschraubstock") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine quadratische Minutenbuchse ist locker im Schraubstock eingespannt, völlig sauber vom übrigen Fett der Werkstatt. Die Reglerwerkstatt liegt östlich, die Fliehkrafttreppe nördlich. Das Tonrohr ist oben.")
 (EAST TO LDG-PULSE-1) (NORTH TO LDG-PULSE-3) (UP TO LDG-PULSE-4)>
<OBJECT LDG-PULSE-2-FIX (IN LDG-PULSE-2) (DESC "Minutenbuchse")
 (SYNONYM BUCHSE SPINDEL MINUTENBUCHSE) (ADJECTIVE MINUTE QUADRAT) (FLAGS NDESCBIT)
 (ACTION LDG-PULSE-2-FIX-F)>

<ROOM LDG-PULSE-3 (IN ROOMS) (DESC "Fliehkrafttreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der bernsteinfarbene Rotor kriecht in gutgeregelten Vierteldrehungen. Die großen Stufen drum herum wirken dagegen langsam. Der Uhrschraubstock liegt südlich, der Pulsarbeitsplatz westlich.")
 (SOUTH TO LDG-PULSE-2) (WEST TO LDG-PULSE-5)>
<OBJECT LDG-PULSE-3-FIX (IN LDG-PULSE-3) (DESC "bernsteinfarbener Rotor")
 (SYNONYM ROTOR FLUEGELRAD) (ADJECTIVE BERNSTEIN FLIEHKRAFT) (FLAGS NDESCBIT)
 (ACTION LDG-PULSE-3-FIX-F)>

<ROOM LDG-PULSE-4 (IN ROOMS) (DESC "Tonrohr") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-PULSE-4-LOOK)
 (DOWN TO LDG-PULSE-2) (NORTH TO LDG-PULSE-9 IF LDG-PULSE-7-USED ELSE "Der Verbindungsweg ist noch geschlossen. Nimm den offenen Weg drum herum.")>
<OBJECT LDG-PULSE-4-FIX (IN LDG-PULSE-4) (DESC "Tonhammer")
 (SYNONYM HAMMER SCHLAEGER TONHAMMER) (ADJECTIVE TON DRAHT) (FLAGS NDESCBIT)
 (ACTION LDG-PULSE-4-FIX-F)>

<ROOM LDG-PULSE-5 (IN ROOMS) (DESC "Pulsarbeitsplatz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Druckerkamm balanciert auf einem Messsingzahn am fernen Ende des Arbeitsplatzes. Die Fliehkrafttreppe liegt östlich. Der Kabelrücklauf ist unten.")
 (EAST TO LDG-PULSE-3) (DOWN TO LDG-PULSE-6)>
<OBJECT LDG-PULSE-5-FIX (IN LDG-PULSE-5) (DESC "Druckerkamm")
 (SYNONYM KAMM ZAEHNE DRUCKERKAMM) (ADJECTIVE DRUCKER MESSING) (FLAGS NDESCBIT)
 (ACTION LDG-PULSE-5-FIX-F)>

<ROOM LDG-PULSE-6 (IN ROOMS) (DESC "Kabelrücklauf") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein grüner Flansch wurde mit lebendem Moos abgedichtet, offenbar dem einzigen Material, das bei genau dem richtigen Wetter anschwillt. Das Aufnahmepodest liegt nördlich. Der Pulsarbeitsplatz ist oben.")
 (UP TO LDG-PULSE-5) (NORTH TO LDG-PULSE-7)>
<OBJECT LDG-PULSE-6-FIX (IN LDG-PULSE-6) (DESC "Moosdichtung")
 (SYNONYM DICHTUNG FLANSCH MOOSDICHTUNG) (ADJECTIVE MOOS GRUEN) (FLAGS NDESCBIT)
 (ACTION LDG-PULSE-6-FIX-F)>

<ROOM LDG-PULSE-7 (IN ROOMS) (DESC "Aufnahmepodest") (FLAGS RLANDBIT ONBIT)
 (LDESC "Lochstreifen läuft das Podest hinab und ringelt sich sanft an der Wand wie der Streifen an der Waage. Der Kabelrücklauf liegt südlich, das stille Zifferblatt westlich.")
 (SOUTH TO LDG-PULSE-6) (WEST TO LDG-PULSE-8)>
<OBJECT LDG-PULSE-7-FIX (IN LDG-PULSE-7) (DESC "Lochstreifen")
 (SYNONYM STREIFEN BAND LOCHSTREIFEN) (ADJECTIVE GELOCHT ZEIT) (FLAGS NDESCBIT)
 (ACTION LDG-PULSE-7-FIX-F)>
<OBJECT LDG-PULSE-IMPRESSION (IN LDG-PULSE-7) (DESC "Pulsabdruck")
 (SYNONYM ABDRUCK KOPIE PULSABDRUCK) (ADJECTIVE PULS TINTEN) (FLAGS TAKEBIT READBIT INVISIBLE)
 (SIZE 2) (ACTION LDG-PULSE-IMPRESSION-F)
 (FDESC "Ein getinteter Pulsabdruck steckt am Ende des Lochstreifens.")>


<ROOM LDG-PULSE-8 (IN ROOMS) (DESC "Stilles Zifferblatt") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Stoppzifferblatt sitzt hinter schalldämpfendem Filz, der den Boden nicht ganz erreicht. Das Aufnahmepodest liegt östlich. Das Prüffenster ist oben.")
 (EAST TO LDG-PULSE-7) (UP TO LDG-PULSE-9)>
<OBJECT LDG-PULSE-8-FIX (IN LDG-PULSE-8) (DESC "Stoppzifferblatt")
 (SYNONYM ZIFFERBLATT LÜNETTE STOPPZIFFERBLATT) (ADJECTIVE STOPP TEST) (FLAGS NDESCBIT TURNBIT)
 (ACTION LDG-PULSE-8-FIX-F)>

<ROOM LDG-PULSE-9 (IN ROOMS) (DESC "Prüffenster") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-PULSE-9-LOOK)
 (DOWN TO LDG-PULSE-8) (SOUTH TO LDG-PULSE-4 IF LDG-PULSE-7-USED ELSE "Der Verbindungsweg ist noch geschlossen. Nimm den offenen Weg drum herum.")>
<OBJECT LDG-PULSE-9-FIX (IN LDG-PULSE-9) (DESC "kalibrierter Schieber")
 (SYNONYM SCHIEBER GLAS KALIBRIERSCHIEBER) (ADJECTIVE KALIBRIERT BEWEIS) (FLAGS NDESCBIT)
 (ACTION LDG-PULSE-9-FIX-F)>

; Schiedsgerichtsbüros

<ROOM LDG-FILE-1 (IN ROOMS) (DESC "Akteneingangshalle") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Kassettenschein drückt ein trockenes Rechteck in den Teppich der Akteneingangshalle. Der Kopiersitz liegt östlich, der Aktenraum westlich.")
 (EAST TO LDG-FILE-2) (WEST TO RECORDS)>
<OBJECT LDG-FILE-1-FIX (IN LDG-FILE-1) (DESC "Kassettenschein")
 (SYNONYM SCHEIN BEGLEITZETTEL KASSETTENSCHEIN) (ADJECTIVE KASSETTE ARCHIV) (FLAGS NDESCBIT READBIT)
 (ACTION LDG-FILE-1-FIX-F)>

<ROOM LDG-FILE-2 (IN ROOMS) (DESC "Kopiersitz") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-FILE-2-LOOK)
 (WEST TO LDG-FILE-1) (SOUTH TO LDG-FILE-3) (NORTH TO LDG-FILE-9 IF LDG-FILE-6-USED ELSE "Der Verbindungsweg ist noch geschlossen. Nimm den offenen Weg drum herum.")>
<OBJECT LDG-FILE-2-FIX (IN LDG-FILE-2) (DESC "Doppelkohlepapier")
 (SYNONYM KOHLEPAPIER BLATT DOPPELKOHLEPAPIER) (ADJECTIVE DOPPEL KOPIER) (FLAGS NDESCBIT TURNBIT)
 (ACTION LDG-FILE-2-FIX-F)>

<ROOM LDG-FILE-3 (IN ROOMS) (DESC "Mandatsabsatz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Klausel ist zu einer schmalen Schriftrolle gerollt, in demselben Rot wie der Paneelschirm. Der Kopiersitz liegt nördlich, die Kupferlüftung östlich.")
 (NORTH TO LDG-FILE-2) (EAST TO LDG-FILE-4)>
<OBJECT LDG-FILE-3-FIX (IN LDG-FILE-3) (DESC "Fensterlädenklauel")
 (SYNONYM KLAUSEL SCHRIFTROLLE FENSTERLAEDENKLAUSEL) (ADJECTIVE FENSTERLADEN SCHMAL) (FLAGS NDESCBIT READBIT)
 (ACTION LDG-FILE-3-FIX-F)>

<ROOM LDG-FILE-4 (IN ROOMS) (DESC "Kupferlüftung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Kupfergitter lenkt Luft zu Papieren, die auf Haken in den Schiedsgerichtsräumen trocknen. Der Mandatsabsatz liegt westlich. Das Rotes-Faden-Zimmer ist oben.")
 (WEST TO LDG-FILE-3) (UP TO LDG-FILE-5)>
<OBJECT LDG-FILE-4-FIX (IN LDG-FILE-4) (DESC "Lüftungsgitter")
 (SYNONYM GITTER ROST LUEFTUNGSGITTER) (ADJECTIVE LUEFTUNG KUPFER) (FLAGS NDESCBIT CONTBIT)
 (ACTION LDG-FILE-4-FIX-F)>

<ROOM LDG-FILE-5 (IN ROOMS) (DESC "Rotes-Faden-Zimmer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein rotes Band liegt genau breit genug ungebunden, um eine einseitige Korrektur hineinzulassen. Das Binderregal liegt nordöstlich. Die Kupferlüftung ist unten.")
 (DOWN TO LDG-FILE-4) (NE TO LDG-FILE-6)>
<OBJECT LDG-FILE-5-FIX (IN LDG-FILE-5) (DESC "feines rotes Band")
 (SYNONYM BAND FADEN ROTESBAND) (ADJECTIVE FEIN ROT) (FLAGS NDESCBIT)
 (ACTION LDG-FILE-5-FIX-F)>

<ROOM LDG-FILE-6 (IN ROOMS) (DESC "Binderregal") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Bronzeklammermatrize hat einen polierten Griff und eine Fläche, die von altem roten Wachs rauh ist. Das Rotes-Faden-Zimmer liegt südwestlich. Das Fensterbankarchiv ist unten.")
 (SW TO LDG-FILE-5) (DOWN TO LDG-FILE-7)>
<OBJECT LDG-FILE-6-FIX (IN LDG-FILE-6) (DESC "Klammerstempel")
 (SYNONYM STEMPEL PRAEGE KLAMMERSTEMPEL) (ADJECTIVE KLAMME BRONZE) (FLAGS NDESCBIT)
 (ACTION LDG-FILE-6-FIX-F)>

<ROOM LDG-FILE-7 (IN ROOMS) (DESC "Fensterbankarchiv") (FLAGS RLANDBIT ONBIT)
 (LDESC "Vier private Striche auf dem Schrankkonto enden gegen ein Grinsen fehlenden Furniers. Die verblasste Bank liegt nördlich. Das Binderregal ist oben. Ein niedriger Gang führt östlich zur Kopierluke.")
 (UP TO LDG-FILE-6) (NORTH TO LDG-FILE-8) (EAST TO LDG-COPY-HATCH)>
<OBJECT LDG-FILE-7-FIX (IN LDG-FILE-7) (DESC "Schrankkonto")
 (SYNONYM KONTO STRICHE SCHRANKKONTO) (ADJECTIVE SCHRANK PRIVAT) (FLAGS NDESCBIT)
 (ACTION LDG-FILE-7-FIX-F)>

<ROOM LDG-FILE-8 (IN ROOMS) (DESC "Verblasste Bank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine leere Linie verläuft durch den unbenutzten Ausstellungsstreifen der verblassten Bank. Das Fensterbankarchiv liegt südlich, der Schiedsgerichtsrücklauf westlich.")
 (SOUTH TO LDG-FILE-7) (WEST TO LDG-FILE-9)>
<OBJECT LDG-FILE-8-FIX (IN LDG-FILE-8) (DESC "leere Namenslinie")
 (SYNONYM LINIE LEER NAMENSLINIE) (ADJECTIVE LEER VERSIEGELT NAME) (FLAGS NDESCBIT)
 (ACTION LDG-FILE-8-FIX-F)>

<ROOM LDG-FILE-9 (IN ROOMS) (DESC "Schiedsgerichtsrücklauf") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-FILE-9-LOOK)
 (EAST TO LDG-FILE-8) (SOUTH TO LDG-FILE-2 IF LDG-FILE-6-USED ELSE "Der Verbindungsweg ist noch geschlossen. Nimm den offenen Weg drum herum.")
 (NE TO LDG-CREW-8 IF LDG-FILE-6-USED ELSE "Nur ein beglaubigter Nachtrag erlaubt dir, diesen Korridor zur Personalpoststube zu nutzen.")>
<OBJECT LDG-FILE-9-FIX (IN LDG-FILE-9) (DESC "ausgehängter Nachtrag")
 (SYNONYM NACHTRAG KARTE AUSHANG) (ADJECTIVE AUSGEHAENGT UNTERSCHRIEBEN) (FLAGS NDESCBIT READBIT)
 (ACTION LDG-FILE-9-FIX-F)>

; Packing und das falsche Siegel

<ROOM LDG-PACK-1 (IN ROOMS) (DESC "Probierbank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine gerippte Scharniervorlage zittert auf einer schmalen Probierbank bei jedem Luftzug durch den Transitkäfig. Das Stiftbad liegt nördlich, der Transitkäfig südlich.")
 (NORTH TO LDG-PACK-2) (SOUTH TO CAGE)>
<OBJECT LDG-PACK-1-FIX (IN LDG-PACK-1) (DESC "gerippte Schablone")
 (SYNONYM SCHABLONE MUSTER RIPPENSCHABLONE) (ADJECTIVE GERIPPET SCHARNIER) (FLAGS NDESCBIT TURNBIT)
 (ACTION LDG-PACK-1-FIX-F)>

<ROOM LDG-PACK-2 (IN ROOMS) (DESC "Stiftbad") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der orangefarbene Öltopf trägt einen scharfen Geruch, selbst wenn sein Deckel geschlossen ist. Die Probierbank liegt südlich, das Doppelformular nördlich.")
 (SOUTH TO LDG-PACK-1) (NORTH TO LDG-PACK-3)>
<OBJECT LDG-PACK-2-FIX (IN LDG-PACK-2) (DESC "orangefarbener Öltopf")
 (SYNONYM OELTOPF TOPF OELGLAS) (ADJECTIVE ORANGE GLAS) (FLAGS NDESCBIT CONTBIT)
 (ACTION LDG-PACK-2-FIX-F)>

<ROOM LDG-PACK-3 (IN ROOMS) (DESC "Doppelformular") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-PACK-3-LOOK)
 (SOUTH TO LDG-PACK-2) (WEST TO LDG-PACK-4) (NE TO LDG-PACK-9 IF LDG-PACK-6-USED ELSE "Der Verbindungsweg ist noch geschlossen. Nimm den offenen Weg drum herum.")>
<OBJECT LDG-PACK-3-FIX (IN LDG-PACK-3) (DESC "hölzerne Rückenplatte")
 (SYNONYM RUECKENPLATTE BLOCK HOLZPLATTE) (ADJECTIVE HOLZ PAKET) (FLAGS NDESCBIT)
 (ACTION LDG-PACK-3-FIX-F)>

<ROOM LDG-PACK-4 (IN ROOMS) (DESC "Wachsprobenzimmer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die gelbe Rosette ist an einer Kante scharf, an der anderen flach. Das Doppelformular liegt östlich. Der Verpackungsrahmen ist oben.")
 (EAST TO LDG-PACK-3) (UP TO LDG-PACK-5)>
<OBJECT LDG-PACK-4-FIX (IN LDG-PACK-4) (DESC "gepresste Rosette")
 (SYNONYM ROSETTE WACHS WACHSROSETTE) (ADJECTIVE GEPRESST GELB) (FLAGS NDESCBIT)
 (ACTION LDG-PACK-4-FIX-F)>

<ROOM LDG-PACK-5 (IN ROOMS) (DESC "Verpackungsrahmen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Filzspanner hält ein Materialquadrat in der Größe einer offenen Ärmelmappe. Der Prüftisch liegt nordöstlich. Das Wachsprobenzimmer ist unten.")
 (DOWN TO LDG-PACK-4) (NE TO LDG-PACK-6)>
<OBJECT LDG-PACK-5-FIX (IN LDG-PACK-5) (DESC "Filzspanner")
 (SYNONYM SPANNER RAHMEN FILZSPANNER) (ADJECTIVE FILZ HOLZ) (FLAGS NDESCBIT)
 (ACTION LDG-PACK-5-FIX-F)>

<ROOM LDG-PACK-6 (IN ROOMS) (DESC "Prüftisch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Am Prüftisch steht ein Kreideversuchsbrett so niedrig, dass ein Kratzer von der Tür nicht sichtbar sein muss. Der Verpackungsrahmen liegt südwestlich, die Verpackungstreppe östlich.")
 (SW TO LDG-PACK-5) (EAST TO LDG-PACK-7)>
<OBJECT LDG-PACK-6-FIX (IN LDG-PACK-6) (DESC "Versuchsbrett")
 (SYNONYM BRETT KREIDEBRETT VERSUCHSBRETT) (ADJECTIVE KREIDE VERSUCH) (FLAGS NDESCBIT)
 (ACTION LDG-PACK-6-FIX-F)>

<ROOM LDG-PACK-7 (IN ROOMS) (DESC "Verpackungstreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Verpackungsriemen hält eine Tür auf einer Treppe offen, die kein Wagen erklimmen könnte. Der Prüftisch liegt westlich. Das Probierfenster ist oben.")
 (WEST TO LDG-PACK-6) (UP TO LDG-PACK-8)>
<OBJECT LDG-PACK-7-FIX (IN LDG-PACK-7) (DESC "Verpackungsriemen")
 (SYNONYM RIEMEN BAND VERPACKUNGSRIEMEN) (ADJECTIVE VERPACKUNG SEGELTUCH) (FLAGS NDESCBIT)
 (ACTION LDG-PACK-7-FIX-F)>

<ROOM LDG-PACK-8 (IN ROOMS) (DESC "Probierfenster") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein schmales Mesingprofil wirft einen Schatten genau in der Länge von Orrs Dokumentenmappe auf das Probierfenster. Der Freigabeschalter liegt östlich. Die Verpackungstreppe geht abwärts.")
 (DOWN TO LDG-PACK-7) (EAST TO LDG-PACK-9)>
<OBJECT LDG-PACK-8-FIX (IN LDG-PACK-8) (DESC "Mesingprofil")
 (SYNONYM PROFIL SILHOUETTE MESINGPROFIL) (ADJECTIVE MESSING SCHMAL) (FLAGS NDESCBIT TURNBIT)
 (ACTION LDG-PACK-8-FIX-F)>

<ROOM LDG-PACK-9 (IN ROOMS) (DESC "Freigabeschalter") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-PACK-9-LOOK)
 (WEST TO LDG-PACK-8) (SW TO LDG-PACK-3 IF LDG-PACK-6-USED ELSE "Der Verbindungsweg ist noch geschlossen. Nimm den offenen Weg drum herum.")
 (NW TO LDG-DAWN-9 IF LDG-DAWN-8-USED ELSE "Die Rücklaufspur ist geschlossen, bis strittige Sendungen von angenommenen Ladungen getrennt sind.")>
<OBJECT LDG-PACK-9-FIX (IN LDG-PACK-9) (DESC "eingedelltes Übungsschloss")
 (SYNONYM SCHLOSS RIEGEL UEBUNGSSCHLOSS) (ADJECTIVE EINGEDELLET UEBUNG) (FLAGS NDESCBIT)
 (ACTION LDG-PACK-9-FIX-F)>

; Die Bieterpaläste

<ROOM LDG-BID-1 (IN ROOMS) (DESC "Zählfoyer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein kupfernes Reservierungsschild ist unter der öffentlichen Kopie der Besichtigungszuteilung eingeklemmt. Der Seitensalon liegt nördlich, die öffentliche Registratur südlich.")
 (NORTH TO LDG-BID-2) (SOUTH TO REGISTRY)>
<OBJECT LDG-BID-1-FIX (IN LDG-BID-1) (DESC "kupferne Reservierung")
 (SYNONYM RESERVIERUNG SCHILD KUPFERSCHILD) (ADJECTIVE KUPFER GESTEMPELT) (FLAGS NDESCBIT READBIT)
 (ACTION LDG-BID-1-FIX-F)>

<ROOM LDG-BID-2 (IN ROOMS) (DESC "Seitensalon") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das blaue Emailleopernglas ruht auf einer Untertasse, wo sein Besitzer vergessen hatte, weiterzuschauen. Das Zählfoyer liegt südlich, die Registraturaussicht westlich.")
 (SOUTH TO LDG-BID-1) (WEST TO LDG-BID-3)>
<OBJECT LDG-BID-2-FIX (IN LDG-BID-2) (DESC "blaues Opernglas")
 (SYNONYM OPERNGLAS LORGNETTE FERNGLAS) (ADJECTIVE BLAU EMAILLE OPER) (FLAGS NDESCBIT CONTBIT PLURALBIT)
 (ACTION LDG-BID-2-FIX-F)>

<ROOM LDG-BID-3 (IN ROOMS) (DESC "Registraturaussicht") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein gefalteter Beobachtungsschirm lässt Regenschatten über seinen Rücken wandern, ohne die Papierunterlagen zu beunruhigen. Der Seitensalon liegt östlich. Das Auktionatorsreservezimmer ist oben.")
 (EAST TO LDG-BID-2) (UP TO LDG-BID-4)>
<OBJECT LDG-BID-3-FIX (IN LDG-BID-3) (DESC "Beobachtungsschirm")
 (SYNONYM SCHIRM TRENNWAND BEOBACHTUNGSSCHIRM) (ADJECTIVE BEOBACHTUNG GEFALTET) (FLAGS NDESCBIT)
 (ACTION LDG-BID-3-FIX-F)>

<ROOM LDG-BID-4 (IN ROOMS) (DESC "Auktionatorsreservezimmer") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-BID-4-LOOK)
 (DOWN TO LDG-BID-3) (NORTH TO LDG-BID-5) (SW TO LDG-BID-9 IF LDG-BID-7-USED ELSE "Der Verbindungsweg ist noch geschlossen. Nimm den offenen Weg drum herum.")>
<OBJECT LDG-BID-4-FIX (IN LDG-BID-4) (DESC "Papierredepult")
 (SYNONYM REDEPULT STAENDER PAPIERREDEPULT) (ADJECTIVE PAPIER PODIUM) (FLAGS NDESCBIT CONTBIT)
 (ACTION LDG-BID-4-FIX-F)>

<ROOM LDG-BID-5 (IN ROOMS) (DESC "Prüfabsatz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine gefaltete blaue Garantie liegt im eisernen Rand einer Treppenspalte. Das Auktionatorsreservezimmer liegt südlich, das Schreiberbüro westlich.")
 (SOUTH TO LDG-BID-4) (WEST TO LDG-BID-6)>
<OBJECT LDG-BID-5-FIX (IN LDG-BID-5) (DESC "blaue Garantie")
 (SYNONYM GARANTIE SCHEIN BLAUEGARANTIE) (ADJECTIVE BLAU GEFALTET) (FLAGS NDESCBIT READBIT)
 (ACTION LDG-BID-5-FIX-F)>

<ROOM LDG-BID-6 (IN ROOMS) (DESC "Schreiberbüro") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Aufrufstafel hat zwei Spalten. Im Halbdunkeln sieht die spätere überraschend wie die erste aus. Der Prüfabsatz liegt östlich, das Salonwaschbecken nördlich. Das kleine Vertragszimmer ist unten.")
 (EAST TO LDG-BID-5) (DOWN TO LDG-BID-7) (NORTH TO LDG-BID-8)>
<OBJECT LDG-BID-6-FIX (IN LDG-BID-6) (DESC "Aufrufstafel")
 (SYNONYM STAFEL BRETT AUFRUFSTAFEL) (ADJECTIVE AUFRUF SCHIEFER) (FLAGS NDESCBIT)
 (ACTION LDG-BID-6-FIX-F)>

<ROOM LDG-BID-7 (IN ROOMS) (DESC "Kleines Vertragszimmer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine kleine silberne Händlerklamme verbindet zwei Exemplare eines Vertrags. Das frühere Exemplar ist nicht das oben liegende. Der Weg führt hinauf zum Schreiberbüro.")
 (UP TO LDG-BID-6)>
<OBJECT LDG-BID-7-FIX (IN LDG-BID-7) (DESC "silberne Klamme")
 (SYNONYM KLAMME VERSCHLUSS SILBERKLAMME) (ADJECTIVE HAENDLER SILBER) (FLAGS NDESCBIT CONTBIT)
 (ACTION LDG-BID-7-FIX-F)>

<ROOM LDG-BID-8 (IN ROOMS) (DESC "Salonwaschbecken") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der getrocknete Pinsel wurde gerade genug ausgespült, dass seine Borsten nicht ganz flach liegen. Das Schreiberbüro liegt südlich, die Aussichtsrückkehr westlich.")
 (SOUTH TO LDG-BID-6) (WEST TO LDG-BID-9)>
<OBJECT LDG-BID-8-FIX (IN LDG-BID-8) (DESC "getrockneter Pinsel")
 (SYNONYM PINSEL BORSTEN TROCKENPINSEL) (ADJECTIVE GETROCKNET WEICH) (FLAGS NDESCBIT)
 (ACTION LDG-BID-8-FIX-F)>

<ROOM LDG-BID-9 (IN ROOMS) (DESC "Aussichtsrückkehr") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-BID-9-LOOK)
 (EAST TO LDG-BID-8) (NE TO LDG-BID-4 IF LDG-BID-7-USED ELSE "Der Verbindungsweg ist noch geschlossen. Nimm den offenen Weg drum herum.")>
<OBJECT LDG-BID-9-FIX (IN LDG-BID-9) (DESC "gedämpfter Stundenplan")
 (SYNONYM STUNDENPLAN SCHEMA GEDAEMPFTERSTUNDENPLAN) (ADJECTIVE GEDAEMPFT ZEUGE) (FLAGS NDESCBIT READBIT)
 (ACTION LDG-BID-9-FIX-F)>

; Der Morgenversandannex

<ROOM LDG-DAWN-1 (IN ROOMS) (DESC "Versandkorridor") (FLAGS RLANDBIT ONBIT)
 (LDESC "Grobes Seil schlängelt sich in den Morgenversandkorridor hinab, wo die Versandglocke zu klein ist, damit ein Schiff sie hören könnte. Der Sortiertisch liegt östlich, die öffentliche Registratur westlich.")
 (EAST TO LDG-DAWN-2) (WEST TO REGISTRY)>
<OBJECT LDG-DAWN-1-FIX (IN LDG-DAWN-1) (DESC "Morgenglockenseil")
 (SYNONYM SEIL LEINE GLOCKENSEIL) (ADJECTIVE MORGEN LANG GLOCKE) (FLAGS NDESCBIT)
 (ACTION LDG-DAWN-1-FIX-F)>

<ROOM LDG-DAWN-2 (IN ROOMS) (DESC "Sortiertisch") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-DAWN-2-LOOK)
 (WEST TO LDG-DAWN-1) (SOUTH TO LDG-DAWN-3) (NE TO LDG-DAWN-9 IF LDG-DAWN-8-USED ELSE "Der Verbindungsweg ist noch geschlossen. Nimm den offenen Weg drum herum.")>
<OBJECT LDG-DAWN-2-FIX (IN LDG-DAWN-2) (DESC "geteiltes Tablett")
 (SYNONYM TABLETT FAECHER GETELTTESTABLETT) (ADJECTIVE GETEILT FILZ) (FLAGS NDESCBIT)
 (ACTION LDG-DAWN-2-FIX-F)>

<ROOM LDG-DAWN-3 (IN ROOMS) (DESC "Sacklager") (FLAGS RLANDBIT ONBIT)
 (LDESC "Jedes Trägerband ist im Sacklager flach aufgehängt, außer einem ohne Knoten. Der Sortiertisch liegt nördlich. Die beleuchtete Treppe führt hinauf.")
 (NORTH TO LDG-DAWN-2) (UP TO LDG-DAWN-4)>
<OBJECT LDG-DAWN-3-FIX (IN LDG-DAWN-3) (DESC "Trägerband")
 (SYNONYM BAND TRAEGERBAND) (ADJECTIVE TRAEGER LEINEN) (FLAGS NDESCBIT READBIT)
 (ACTION LDG-DAWN-3-FIX-F)>

<ROOM LDG-DAWN-4 (IN ROOMS) (DESC "Beleuchtete Treppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine abgedeckte Außenlaterne kann die Stufen beleuchten, ohne jemanden im Inneren des Anbaus zu erhellen. Das Podest leerer Haken liegt östlich. Das Sacklager ist unten.")
 (DOWN TO LDG-DAWN-3) (EAST TO LDG-DAWN-5)>
<OBJECT LDG-DAWN-4-FIX (IN LDG-DAWN-4) (DESC "abgedeckte Laterne")
 (SYNONYM LATERNE LAMPE AUSSENLATERNE) (ADJECTIVE ABGEDECKT AUSSEN) (FLAGS NDESCBIT CONTBIT)
 (ACTION LDG-DAWN-4-FIX-F)>

<ROOM LDG-DAWN-5 (IN ROOMS) (DESC "Podest leerer Haken") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein leerer Platz an der Versandschild-Schiene hat die Helligkeit von ungetaner Arbeit. Der Weg teilt sich westlich zur beleuchteten Treppe und südlich zu den Vorausregistern.")
 (WEST TO LDG-DAWN-4) (SOUTH TO LDG-DAWN-6)>
<OBJECT LDG-DAWN-5-FIX (IN LDG-DAWN-5) (DESC "fehlendes Versandschild")
 (SYNONYM SCHILD PLATTE VERSANDSCHILD) (ADJECTIVE FEHLEND VERSAND) (FLAGS NDESCBIT)
 (ACTION LDG-DAWN-5-FIX-F)>

<ROOM LDG-DAWN-6 (IN ROOMS) (DESC "Vorausregister") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein schlichtes Quittungsbuch an einer Schnur ist das einzige Papier hier draußen, das man nicht in einen Mantel stecken kann. Das Podest leerer Haken liegt nördlich. Das Zeugengeländer ist oben.")
 (NORTH TO LDG-DAWN-5) (UP TO LDG-DAWN-7)>
<OBJECT LDG-DAWN-6-FIX (IN LDG-DAWN-6) (DESC "schlichtes Quittungsbuch")
 (SYNONYM BUCH QUITTUNG QUITTUNGSBUCH) (ADJECTIVE SCHLICHT WEITERLEITUNG QUITTUNG) (FLAGS NDESCBIT READBIT)
 (ACTION LDG-DAWN-6-FIX-F)>

<ROOM LDG-DAWN-7 (IN ROOMS) (DESC "Zeugengeländer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Talgstift verhindert, dass ein Mantelfutter in einem kleinen Luftzug über dem Geländer verrutscht. Die Haltekurve liegt westlich. Die Vorausregister sind unten.")
 (DOWN TO LDG-DAWN-6) (WEST TO LDG-DAWN-8)>
<OBJECT LDG-DAWN-7-FIX (IN LDG-DAWN-7) (DESC "Talgstift")
 (SYNONYM STIFT STUMMEL TALGSTIFT) (ADJECTIVE TALG WACHS) (FLAGS NDESCBIT)
 (ACTION LDG-DAWN-7-FIX-F)>

<ROOM LDG-DAWN-8 (IN ROOMS) (DESC "Haltekurve") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Doppelriegel an der Haltekurve ist nur dort glänzend, wo Papier durchläuft. Das Zeugengeländer liegt östlich, der Abfahrtsbogen nördlich.")
 (EAST TO LDG-DAWN-7) (NORTH TO LDG-DAWN-9)>
<OBJECT LDG-DAWN-8-FIX (IN LDG-DAWN-8) (DESC "Doppelriegel")
 (SYNONYM RIEGEL VERSCHLUSS DOPPELRIEGEL) (ADJECTIVE DOPPEL MESSING) (FLAGS NDESCBIT)
 (ACTION LDG-DAWN-8-FIX-F)>

<ROOM LDG-DAWN-9 (IN ROOMS) (DESC "Abfahrtsbogen") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-DAWN-9-LOOK)
 (SOUTH TO LDG-DAWN-8) (SW TO LDG-DAWN-2 IF LDG-DAWN-8-USED ELSE "Der Verbindungsweg ist noch geschlossen. Nimm den offenen Weg drum herum.")
 (SE TO LDG-PACK-9 IF LDG-DAWN-8-USED ELSE "Die Rücklaufspur ist geschlossen, bis strittige Sendungen von angenommenen Ladungen getrennt sind.")>
<OBJECT LDG-DAWN-9-FIX (IN LDG-DAWN-9) (DESC "Morgenrolladen")
 (SYNONYM ROLLADEN TOR MORGENROLLADEN) (ADJECTIVE MORGEN DUENN) (FLAGS NDESCBIT CONTBIT)
 (ACTION LDG-DAWN-9-FIX-F)>

;"Zeugengang. Dieselbe Wand kann von beiden alten Vierteln aus umgangen werden."
<ROOM LDG-WITNESS-DOOR (IN ROOMS) (DESC "Zeugentür") (FLAGS RLANDBIT ONBIT)
 (LDESC "Handabdrücke verdunkeln die Wand auf Schulterhöhe eines Kindes. Ein alter Aushang hängt neben der Tür. Die Spuren führen nördlich zur Ausgucke. Der Pausenraum liegt westlich.")
 (WEST TO LDG-CREW-4) (NORTH TO LDG-WITNESS-LOOKOUT)>
<OBJECT LDG-WITNESS-NOTICE (IN LDG-WITNESS-DOOR) (DESC "Türaushang")
 (SYNONYM AUSHANG STECKNADEL TUERAUSHANG) (ADJECTIVE TUER ANGESTECKT) (FLAGS NDESCBIT READBIT)
 (ACTION LDG-WITNESS-NOTICE-F)>

<ROOM LDG-WITNESS-LOOKOUT (IN ROOMS) (DESC "Zeugenausgucke") (FLAGS RLANDBIT ONBIT) (GLOBAL LDG-WITNESS-SLOT)
 (ACTION LDG-WITNESS-LOOKOUT-F)
 (SOUTH TO LDG-WITNESS-DOOR) (EAST TO LDG-DAMP-TURN)>
<OBJECT LDG-WITNESS-SLOT (IN LOCAL-GLOBALS) (DESC "Sichtschlitz")
 (SYNONYM SCHLITZ OEFFNUNG SICHTSCHLITZ SPALT) (ADJECTIVE SICHT SCHMAL) (FLAGS NDESCBIT)
 (ACTION LDG-WITNESS-SLOT-F)>
<OBJECT LDG-NELL (IN LDG-WITNESS-LOOKOUT) (DESC "Nell")
 (SYNONYM NELL LAEUFER MAEDCHEN) (ADJECTIVE JUNIOR) (FLAGS NDESCBIT ACTORBIT)
 (ACTION LDG-NELL-F)>
<OBJECT LDG-INITIAL-SLIP (IN LDG-WITNESS-LOOKOUT) (DESC "Entwurfserklärung")
 (SYNONYM ENTWURF ERKLAERUNG) (ADJECTIVE UNUNTERSCHRIEBEN ENTWURF) (FLAGS NDESCBIT READBIT)
 (ACTION LDG-INITIAL-SLIP-F)>

<ROOM LDG-DAMP-TURN (IN ROOMS) (DESC "Feuchte Kurve") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Wand biegt hier ab; der Firnis endet, wo zwei feuchte Türrahmen zusammentreffen. Die Ausgucke liegt westlich, und eine Reihe schuhgeschabter Treppenstufen führt hinter der Wand abwärts.")
 (WEST TO LDG-WITNESS-LOOKOUT) (DOWN TO LDG-SHIFT-STAIR)>
<OBJECT LDG-VARNISH (IN LDG-DAMP-TURN) (DESC "Roststreifen")
 (SYNONYM STREIFEN FLECK FIRNIS) (ADJECTIVE ROST ORANGE) (FLAGS NDESCBIT)
 (ACTION LDG-VARNISH-F)>

<ROOM LDG-SHIFT-STAIR (IN ROOMS) (DESC "Schichttreppe") (FLAGS RLANDBIT ONBIT) (GLOBAL LDG-WITNESS-SLOT)
 (LDESC "Zwei Stufen haben einen polierten Streifen entlang der Außenkante. Über dem Streifen hat jemand ein kurzes Geländer angebracht, viel niedriger als ein Erwachsener es braucht. Die Kurve ist oben; die Lüftungsbucht liegt östlich.")
 (UP TO LDG-DAMP-TURN) (EAST TO LDG-AIRING-BAY)>
<OBJECT LDG-WITNESS-RAIL (IN LDG-SHIFT-STAIR) (DESC "niedriges Geländer")
 (SYNONYM GELAENDER SCHIENE STREIFEN) (ADJECTIVE NIEDRIG KURZ) (FLAGS NDESCBIT)
 (ACTION LDG-WITNESS-RAIL-F)>

<ROOM LDG-AIRING-BAY (IN ROOMS) (DESC "Lüftungsbucht") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-AIRING-BAY-F)
 (WEST TO LDG-SHIFT-STAIR) (NORTH TO LDG-COPY-HATCH)>
<OBJECT LDG-AIRING-ARM (IN LDG-AIRING-BAY) (DESC "Schwingständer")
 (SYNONYM STAENDER ARM HAKEN AERMEL ABDECKUNG) (ADJECTIVE SCHWINDEND TROCKNEND GRAU) (FLAGS NDESCBIT)
 (ACTION LDG-AIRING-ARM-F)>

<ROOM LDG-COPY-HATCH (IN ROOMS) (DESC "Kopierluke") (FLAGS RLANDBIT ONBIT)
 (ACTION LDG-COPY-HATCH-F)
 (SOUTH TO LDG-AIRING-BAY) (WEST TO LDG-FILE-7)>
<OBJECT LDG-COPY-LEDGE (IN LDG-COPY-HATCH) (DESC "Kopiersims")
 (SYNONYM SIMS LUKE FENSTERBRETT) (ADJECTIVE KOPIER STEIN) (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT)
 (ACTION LDG-COPY-LEDGE-F)>
<OBJECT LDG-NELL-COPY (IN LDG-COPY-HATCH) (DESC "korrigierte Zeugenkopie")
 (SYNONYM KOPIE BERICHT ZEUGENABSCHRIFT) (ADJECTIVE KORRIGIERT ZEUGE GEFALTET) (FLAGS TAKEBIT READBIT INVISIBLE)
 (ACTION LDG-NELL-COPY-F)>
