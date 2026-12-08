<DIRECTIONS NORTH EAST WEST SOUTH NE NW SE SW UP DOWN IN OUT LAND>

<GLOBAL SCORE-MAX 60>
<GLOBAL RANKINGS
    <LTABLE "Nachtportier"
         "Signalleser"
         "Fahrplanhüter"
         "Bahnhofsaufseher"
         "Stationsvorstand">>

<ROOM TICKET-HALL (IN ROOMS) (DESC "Schalterhalle") (FLAGS RLANDBIT ONBIT)
 (UP TO SN-NOTICE)
 (WEST TO STAFF-ROOM) (EAST TO GAUGE-ROOM) (NORTH TO LOWER-PLATFORM) (DOWN TO LOWER-PLATFORM)
 (LDESC "Grüne Leuchtstreifen beleuchten deinen Atem unter den Fahrkartenspuren. Die Bahnhofsuhr schleicht auf Mitternacht zu. Der Personalraum liegt im Westen, der Messraum im Osten. Stufen führen nördlich zum unteren Bahnsteig. Der geschlossene Eingang liegt oben.")>
<ROOM STAFF-ROOM (IN ROOMS) (DESC "Personalraum") (FLAGS RLANDBIT ONBIT)
 (NORTH TO SN-WINDOW)
 (EAST TO TICKET-HALL)
 (LDESC "Der Raum riecht nach aufgebrühtem Tee. Zwei abgespülte Tassen stehen umgekehrt am Abtropfständer, und das Betriebsbuch liegt offen. Die Schalterhalle ist östlich. Das Spätschichtfenster liegt nördlich.")>
<ROOM GAUGE-ROOM (IN ROOMS) (DESC "Messraum") (FLAGS RLANDBIT ONBIT)
 (EAST TO SN-GRATE)
 (WEST TO TICKET-HALL)
 (LDESC "Reif überzieht die Instrumente rund um eine Aufnehmerschale und einen Kalibrierknopf. Der Boden summt. Die Schalterhalle liegt westlich, und der Klanggang geht östlich weiter.")>
<ROOM LOWER-PLATFORM (IN ROOMS) (DESC "Unterer Bahnsteig") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-COATWIRE)
 (SOUTH TO TICKET-HALL) (UP TO TICKET-HALL)
 (LDESC "Wärme steigt aus leeren Schienen. Ein roter Rettungsschalter und ein grauer Quarantäneriegel stehen an der Bahnsteigkante. Stufen im Süden führen zur Schalterhalle, und die Eisbrücke führt nach Westen.")>

<OBJECT STATION-CLOCK (IN TICKET-HALL) (DESC "Bahnhofsuhr") (SYNONYM UHR BAHNHOFSUHR ZEIGER KABEL) (ADJECTIVE BAHNHOFS ZWEITE DICK GRAU)
 (FLAGS NDESCBIT) (ACTION STATION-CLOCK-F)>

<OBJECT SHIFT-LOG (IN STAFF-ROOM) (DESC "Betriebsbuch") (SYNONYM BETRIEBSBUCH BUCH LOGBUCH SCHICHTBUCH HEFT EINTRAG SEITE BLEISTIFT) (ADJECTIVE SCHICHT LETZT BETREIBER NACHT)
 (FLAGS NDESCBIT) (ACTION SHIFT-LOG-F)>

<OBJECT TEST-PUCK (IN STAFF-ROOM) (DESC "Keramikscheibe") (SYNONYM SCHEIBE PUCK GEWICHT KERAMIK KERAMIKSCHEIBE) (ADJECTIVE KERAMIK TEST WEISS WEISSE STANDARD)
 (FLAGS TAKEBIT READBIT) (FDESC "Eine weiße Keramikscheibe liegt auf dem Tisch neben dem Betriebsbuch.")
 (LDESC "Die Keramikscheibe liegt hier.") (ACTION TEST-PUCK-F)>

<OBJECT RECEIVER-CRADLE (IN GAUGE-ROOM) (DESC "Aufnehmerschale") (SYNONYM SCHALE AUFNEHMER AUFNEHMERSCHALE MULDE) (ADJECTIVE AUFNEHMER RUND)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (CAPACITY 15) (ACTION RECEIVER-CRADLE-F)>

<OBJECT CALIBRATION-STUD (IN GAUGE-ROOM) (DESC "Kalibrierknopf") (SYNONYM KNOPF KALIBRIERKNOPF TASTE FENSTER NADEL ZIFFERN) (ADJECTIVE KALIBRIER QUADRATISCH MESSING KLEIN)
 (FLAGS NDESCBIT) (ACTION CALIBRATION-STUD-F)>

<OBJECT RESCUE-SWITCH (IN LOWER-PLATFORM) (DESC "Rettungsschalter") (SYNONYM SCHALTER RETTUNGSSCHALTER) (ADJECTIVE RETTUNGS ROT NOTFALL)
 (FLAGS NDESCBIT) (ACTION RESCUE-SWITCH-F)>

<OBJECT QUARANTINE-LATCH (IN LOWER-PLATFORM) (DESC "Quarantäneriegel") (SYNONYM RIEGEL QUARANTÄNERIEGEL VERSCHLUSS) (ADJECTIVE QUARANTÄNE GRAU)
 (FLAGS NDESCBIT) (ACTION QUARANTINE-LATCH-F)>

<OBJECT TICKET-WICKETS (IN TICKET-HALL) (DESC "Fahrkartenspuren") (SYNONYM SPUREN SPUR TORE TOR SCHRANKEN SCHRANKE GITTER) (ADJECTIVE FAHRKARTEN STAHL KLEIN)
 (FLAGS NDESCBIT PLURALBIT) (ACTION TICKET-WICKETS-F)>

<OBJECT STAFF-TABLE (IN STAFF-ROOM) (DESC "Tisch") (SYNONYM TISCH) (ADJECTIVE ABGENUTZT PERSONAL)
 (FLAGS NDESCBIT) (ACTION STAFF-TABLE-F)>

<OBJECT RINSED-CUPS (IN STAFF-ROOM) (DESC "Tassen") (SYNONYM TASSEN TASSE TEE) (ADJECTIVE ABGESPÜLT BAHNHOFS SCHLICHT AUFGEBRÜHT)
 (FLAGS NDESCBIT PLURALBIT) (ACTION RINSED-CUPS-F)>

<OBJECT GAUGE-FROST (IN GAUGE-ROOM) (DESC "Reif") (SYNONYM REIF EIS FROST) (ADJECTIVE WEISS)
 (FLAGS NDESCBIT) (ACTION GAUGE-FROST-F)>

<OBJECT PLATFORM-TRACK (IN LOWER-PLATFORM) (DESC "Gleis") (SYNONYM GLEIS SCHIENEN SCHIENE SCHWELLEN FROST) (ADJECTIVE WARM LEER STAHL)
 (FLAGS NDESCBIT) (ACTION PLATFORM-TRACK-F)>

<OBJECT HALL-LIGHTS (IN TICKET-HALL) (DESC "Leuchtstreifen") (SYNONYM STREIFEN LAMPEN LICHTER LEUCHTSTREIFEN) (ADJECTIVE LEUCHT DECKE)
 (FLAGS NDESCBIT PLURALBIT) (ACTION HALL-LIGHTS-F)>

<OBJECT HALL-STEPS (IN TICKET-HALL) (DESC "Stufen") (SYNONYM STUFEN TREPPE TREPPENSTUFEN) (ADJECTIVE BAHNSTEIG)
 (FLAGS NDESCBIT PLURALBIT) (ACTION STATION-STEPS-F)>

<OBJECT STAFF-SINK (IN STAFF-ROOM) (DESC "Spüle") (SYNONYM SPÜLE ABFLUSS HAHN WASSERHAHN) (ADJECTIVE KLEIN)
 (FLAGS NDESCBIT) (ACTION STAFF-SINK-F)>

<OBJECT GAUGE-DIALS (IN GAUGE-ROOM) (DESC "Messgeräte") (SYNONYM MESSGERÄTE MESSGERÄT ZIFFERBLÄTTER ZIFFERBLATT ROHRE ROHR INSTRUMENTE INSTRUMENT) (ADJECTIVE ALT)
 (FLAGS NDESCBIT PLURALBIT) (ACTION GAUGE-DIALS-F)>

<OBJECT GAUGE-CONSOLE (IN GAUGE-ROOM) (DESC "Konsole") (SYNONYM KONSOLE PULT SCHREIBTISCH) (ADJECTIVE MESS)
 (FLAGS NDESCBIT) (ACTION GAUGE-CONSOLE-F)>

<OBJECT PLATFORM-TUNNEL (IN LOWER-PLATFORM) (DESC "Tunnel") (SYNONYM TUNNEL DUNKEL) (ADJECTIVE SCHWARZ)
 (FLAGS NDESCBIT) (ACTION PLATFORM-TUNNEL-F)>

<OBJECT PLATFORM-POST (IN LOWER-PLATFORM) (DESC "Steuerpfosten") (SYNONYM PFOSTEN STEUERPFOSTEN STEUERUNG GLOCKE BAHNSTEIGPFOSTEN) (ADJECTIVE STEUER STAHL BAHNSTEIG GEDRUNGEN)
 (FLAGS NDESCBIT) (ACTION PLATFORM-POST-F)>

<OBJECT PLATFORM-STEPS (IN LOWER-PLATFORM) (DESC "Steinstufen") (SYNONYM STUFEN TREPPE STEINSTUFEN) (ADJECTIVE STEIN)
 (FLAGS NDESCBIT PLURALBIT) (ACTION STATION-STEPS-F)>

<OBJECT ARRIVALS-BOARD (IN TICKET-HALL) (DESC "Ankunftstafel") (SYNONYM TAFEL ANKUNFTSTAFEL FAHRPLAN) (ADJECTIVE ANKUNFT)
 (FLAGS NDESCBIT READBIT) (ACTION ARRIVALS-BOARD-F)>

<OBJECT STAFF-CHAIR (IN STAFF-ROOM) (DESC "Stuhl") (SYNONYM STUHL SITZ SESSEL) (ADJECTIVE PERSONAL)
 (FLAGS NDESCBIT) (ACTION STAFF-CHAIR-F)>

<OBJECT UNSEEN-TRAIN (IN LOWER-PLATFORM) (DESC "Zug") (SYNONYM ZUG WAGGONS FAHRER FAHRGÄSTE PASSAGIERE) (ADJECTIVE GESTRIG GESTRIGER)
 (FLAGS NDESCBIT ACTORBIT) (ACTION UNSEEN-TRAIN-F)>

<OBJECT PLATFORM-EDGE (IN LOWER-PLATFORM) (DESC "Bahnsteig") (SYNONYM BAHNSTEIG KANTE BETON RAND) (ADJECTIVE UNTER BAHN)
 (FLAGS NDESCBIT) (ACTION PLATFORM-EDGE-F)>

;"End of world inventory."

;"===== Additional authored districts ====="

;"Arrival Annex"

<ROOM SN-NOTICE (IN ROOMS) (DESC "Geschlossener Eingang") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wind drückt den äußeren Laden in kleinen Stößen nach innen. Ein Kabel auf der Prüftrommel verschwindet in seinem steinernen Rahmen. Die Versandkabine liegt im Osten, die Trockenkammer im Süden. Die Schalterhalle liegt unten.")
 (DOWN TO TICKET-HALL)
 (EAST TO SN-SIGNAL-SLIP)
 (SOUTH TO SN-LAUNDER)>

<OBJECT SN-NOTICE-PROP (IN SN-NOTICE) (DESC "Prüftrommel")
 (SYNONYM TROMMEL SPULE ROLLE PRÜFTROMMEL) (ADJECTIVE PRÜF)
 (FLAGS NDESCBIT) (ACTION SN-NOTICE-PROP-F)>

<OBJECT SN-OUTER-SHUTTER (IN SN-NOTICE) (DESC "äußerer Laden")
 (SYNONYM LADEN TÜREN RAHMEN SCHIEBLADEN) (ADJECTIVE ÄUSSERE ÄUSSERER)
 (FLAGS NDESCBIT DOORBIT) (ACTION SN-OUTER-SHUTTER-F)>

<ROOM SN-SIGNAL-SLIP (IN ROOMS) (DESC "Versandkabine") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das kleine Zimmer ist warm genug, um einen Ärmel zu trocknen. Ein gefalteter Versandzettel liegt zwischen den Walzen eines Fahrkartendruckers. Der geschlossene Eingang liegt westlich, die Mantelgalerie südlich.")
 (WEST TO SN-NOTICE)
 (SOUTH TO SN-COAT)>

<OBJECT SN-SIGNAL-SLIP-PROP (IN SN-SIGNAL-SLIP) (DESC "Versandzettel")
 (SYNONYM ZETTEL VERSANDZETTEL PAPIER SCHEIN) (ADJECTIVE VERSAND)
 (FLAGS NDESCBIT READBIT) (ACTION SN-SIGNAL-SLIP-PROP-F)>

<ROOM SN-COAT (IN ROOMS) (DESC "Mantelgalerie") (FLAGS RLANDBIT ONBIT)
 (LDESC "Haken sind direkt in die Wand eingelassen. Ein steifer Bahnsteigmantel hängt an einem Arm in einem warmen Luftzug. Der Weg gabelt sich nördlich zur Versandkabine und westlich zur Trockenkammer. Die Klingeldrahtablage liegt im Nordosten.")
 (NORTH TO SN-SIGNAL-SLIP)
 (WEST TO SN-LAUNDER)
 (NE TO SN-LENGTH)>

<OBJECT SN-COAT-PROP (IN SN-COAT) (DESC "Bahnsteigmantel")
 (SYNONYM MANTEL ÄRMEL JACKE BAHNSTEIGMANTEL) (ADJECTIVE BAHNSTEIG)
 (FLAGS NDESCBIT) (ACTION SN-COAT-PROP-F)>

<ROOM SN-LAUNDER (IN ROOMS) (DESC "Trockenkammer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Segeltuch schlägt gegen die hintere Wand, wenn ein Luftzug den Schacht hochkommt. Ein Dochtkorb sitzt im untersten Fach. Die Mantelgalerie liegt östlich, das alte Fliesenpodest südlich. Der geschlossene Eingang liegt nördlich.")
 (EAST TO SN-COAT)
 (SOUTH TO SN-TILE)
 (NORTH TO SN-NOTICE)>

<OBJECT SN-LAUNDER-PROP (IN SN-LAUNDER) (DESC "Dochtkorb")
 (SYNONYM KORB DOCHT FACH DOCHTKORB) (ADJECTIVE DOCHT)
 (FLAGS NDESCBIT) (ACTION SN-LAUNDER-PROP-F)>

<ROOM SN-TILE (IN ROOMS) (DESC "Altes Fliesenpodest") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die originalen blauen Fliesen sind unter Schichten weißem Emaille gerissen. Eine Diagrammfliese überlebt mit einer fehlenden Ecke. Die Trockenkammer liegt nördlich, der Ladenfuß östlich. Die Trägerecke liegt südlich.")
 (NORTH TO SN-LAUNDER)
 (EAST TO SN-HINGE)
 (SOUTH TO SN-TEACARD)>

<OBJECT SN-TILE-PROP (IN SN-TILE) (DESC "Diagrammfliese")
 (SYNONYM FLIESE DIAGRAMM EMAILLE DIAGRAMMFLIESE) (ADJECTIVE DIAGRAMM)
 (FLAGS NDESCBIT) (ACTION SN-TILE-PROP-F)>

<ROOM SN-HINGE (IN ROOMS) (DESC "Ladenfuß") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der große Laden reicht auf dieser Seite nur bis zur Hüfte. Sein eisernes Scharnier schlägt bei jedem Beben gegen den Rahmen. Das alte Fliesenpodest liegt westlich, das Fundstückkästchen südlich.")
 (WEST TO SN-TILE)
 (SOUTH TO SN-GLOVE)>

<OBJECT SN-HINGE-PROP (IN SN-HINGE) (DESC "Eisenscharnier")
 (SYNONYM SCHARNIER RAHMEN LADEN EISENSCHARNIER) (ADJECTIVE EISEN)
 (FLAGS NDESCBIT) (ACTION SN-HINGE-PROP-F)>

<ROOM SN-GLOVE (IN ROOMS) (DESC "Fundstückkästchen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Im offenen Gitter glänzt noch alles mit einer Sauberkeit wie im Dienstbüro. Ein ungemusterter Stoffhandschuh liegt auf dem Sortierbrett. Der Ladenfuß liegt nördlich, die Trägerecke westlich.")
 (NORTH TO SN-HINGE)
 (WEST TO SN-TEACARD)>

<OBJECT SN-GLOVE-PROP (IN SN-GLOVE) (DESC "Stoffhandschuh")
 (SYNONYM HANDSCHUH FÄUSTLING STOFF STOFFHANDSCHUH) (ADJECTIVE STOFF)
 (FLAGS NDESCBIT) (ACTION SN-GLOVE-PROP-F)>

<ROOM SN-TEACARD (IN ROOMS) (DESC "Trägerecke") (FLAGS RLANDBIT ONBIT)
 (LDESC "Zwei Dellen im Holz markieren, wo ein Wasserkocher stand. Ein Porzellanmarke ist unter dem Ende der Theke eingeklemmt. Das Fundstückkästchen liegt östlich, das alte Fliesenpodest nördlich. Das Streugutlager liegt westlich.")
 (EAST TO SN-GLOVE)
 (NORTH TO SN-TILE)
 (WEST TO SN-GRIT)>

<OBJECT SN-TEACARD-PROP (IN SN-TEACARD) (DESC "Porzellanmarke")
 (SYNONYM MARKE ZÄHLER PORZELLAN PORZELLANMARKE CHIP) (ADJECTIVE PORZELLAN)
 (FLAGS NDESCBIT) (ACTION SN-TEACARD-PROP-F)>


;"The bypass and acoustic circuit"

<ROOM SN-GRATE (IN ROOMS) (DESC "Klanggang") (FLAGS RLANDBIT ONBIT)
 (ACTION SN-GRATE-F)
 (WEST TO GAUGE-ROOM)
 (EAST TO SN-LENGTH)>

<OBJECT SN-GRATE-PROP (IN SN-GRATE) (DESC "Bodenrost")
 (SYNONYM ROST GITTER BODENROST) (ADJECTIVE BODEN)
 (FLAGS NDESCBIT) (ACTION SN-GRATE-PROP-F)>

<ROOM SN-LENGTH (IN ROOMS) (DESC "Klingeldrahtablage") (FLAGS RLANDBIT ONBIT)
 (LDESC "Drei abgemessene Bögen sind um die Drahtklammer am Pult geritzt. Der Klanggang liegt westlich, die schallgedämpfte Treppe nördlich, die Mantelgalerie südwestlich und das Signalventil östlich.")
 (WEST TO SN-GRATE)
 (NORTH TO SN-PROOFTAP)
 (SW TO SN-COAT)
 (EAST TO SN-CONTACT)>

<OBJECT SN-LENGTH-PROP (IN SN-LENGTH) (DESC "Drahtklammer")
 (SYNONYM KLAMMER DRAHTKLAMMER DRAHT) (ADJECTIVE DRAHT)
 (FLAGS NDESCBIT) (ACTION SN-LENGTH-PROP-F)>

<ROOM SN-PROOFTAP (IN ROOMS) (DESC "Schallgedämpfte Treppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Filz wurde über den Treppenschacht genagelt. Eine Prüfglocke, klein genug, um beim Hinuntergehen übersehen zu werden, ist in die Schienengabelung eingelassen. Der Weg gabelt sich südlich zur Klingeldrahtablage und östlich zum Rohrkabinett.")
 (SOUTH TO SN-LENGTH)
 (EAST TO SN-REED)>

<OBJECT SN-PROOFTAP-PROP (IN SN-PROOFTAP) (DESC "Prüfglocke")
 (SYNONYM GLOCKE KLINGEL PRÜFGLOCKE) (ADJECTIVE PRÜF)
 (FLAGS NDESCBIT) (ACTION SN-PROOFTAP-PROP-F)>

<ROOM SN-REED (IN ROOMS) (DESC "Rohrkabinett") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Raum ist schmal genug, um mit dem Mantel beide Seiten zu berühren. Ein gebogenes Rohr schwingt lautlos hinter einem Glimmerfenster. Die schallgedämpfte Treppe liegt westlich, das Signalventil südlich.")
 (WEST TO SN-PROOFTAP)
 (SOUTH TO SN-CONTACT)>

<OBJECT SN-REED-PROP (IN SN-REED) (DESC "gebogenes Rohr")
 (SYNONYM ROHR GLIMMER FENSTER REEDPFEIFE) (ADJECTIVE GEBOGEN)
 (FLAGS NDESCBIT) (ACTION SN-REED-PROP-F)>

<ROOM SN-CONTACT (IN ROOMS) (DESC "Signalventil") (FLAGS RLANDBIT ONBIT)
 (LDESC "Grüner Mineralstaub sammelt sich um die Kontaktschraube. Bei jedem Zucken der Leitung fällt ein neuer kleiner Ring davon. Das Rohrkabinett liegt nördlich, die Lärmblende östlich. Die Klingeldrahtablage liegt westlich.")
 (NORTH TO SN-REED)
 (EAST TO SN-BAFFLE)
 (WEST TO SN-LENGTH)>

<OBJECT SN-CONTACT-PROP (IN SN-CONTACT) (DESC "Kontaktschraube")
 (SYNONYM SCHRAUBE KONTAKT KONTAKTSCHRAUBE ANSCHLUSS) (ADJECTIVE KONTAKT)
 (FLAGS NDESCBIT) (ACTION SN-CONTACT-PROP-F)>

<ROOM SN-BAFFLE (IN ROOMS) (DESC "Lärmblende") (FLAGS RLANDBIT ONBIT)
 (LDESC "Schwerer Filz teilt sich um einen Durchgang in dieser Wand. Eine angelenkte Blende lässt eine Handbreite Tageslicht über dem Steuerschlitz. Das Signalventil liegt westlich, der Kalibrierungsablauf südlich. Das Überführungsarchiv liegt nördlich.")
 (WEST TO SN-CONTACT)
 (SOUTH TO SN-DRIP)
 (NORTH TO SN-LEDGER)>

<OBJECT SN-BAFFLE-PROP (IN SN-BAFFLE) (DESC "angelenkte Blende")
 (SYNONYM BLENDE PANEL FILZ LAERMBLENDE) (ADJECTIVE ANGELENKT)
 (FLAGS NDESCBIT) (ACTION SN-BAFFLE-PROP-F)>

<ROOM SN-DRIP (IN ROOMS) (DESC "Kalibrierungsablauf") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wasser gefriert so schnell, wie es von der Decke tropft. Das Ende eines kalibrierten Tropfrohrs klingelt, wenn die Tropfen darauf treffen. Die Lärmblende liegt nördlich, der Rückleitungsbus westlich. Der Frachtrücklauf liegt östlich.")
 (NORTH TO SN-BAFFLE)
 (WEST TO SN-OUTLET)
 (EAST TO SN-RUNNER)>

<OBJECT SN-DRIP-PROP (IN SN-DRIP) (DESC "Tropfrohr")
 (SYNONYM ROHR ABFLUSS TROPFROHR) (ADJECTIVE TROPF)
 (FLAGS NDESCBIT) (ACTION SN-DRIP-PROP-F)>

<ROOM SN-OUTLET (IN ROOMS) (DESC "Rückleitungsbus") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine trockene Reihe von Keramikabstandshaltern läuft hinter dem Pult. Du kannst den isolierten Busschalter durch einen handgroßen Spalt erreichen. Der Kalibrierungsablauf liegt östlich, die Frachtrampe westlich.")
 (EAST TO SN-DRIP)
 (WEST TO SN-RAMP)>

<OBJECT SN-OUTLET-PROP (IN SN-OUTLET) (DESC "Busschalter")
 (SYNONYM SCHALTER BUSSCHALTER TRENNSCHALTER) (ADJECTIVE BUS)
 (FLAGS NDESCBIT) (ACTION SN-OUTLET-PROP-F)>


;"The suspended rail walk"

<ROOM SN-GRIT (IN ROOMS) (DESC "Streugutlager") (FLAGS RLANDBIT ONBIT)
 (LDESC "Alte körnige Sandhaufen fallen vom Schaufellöffel weg. Der eiserne Streugutbehälter ist viel zu schwer, um von hier zu kippen. Der Gleislampenraum liegt nördlich, die Trägerecke östlich. Die Frachtrampe liegt im Nordosten.")
 (NORTH TO SN-LAMP)
 (EAST TO SN-TEACARD)
 (NE TO SN-RAMP)>

<OBJECT SN-GRIT-PROP (IN SN-GRIT) (DESC "Streugutbehälter")
 (SYNONYM BEHÄLTER RUTSCHE SAND STREUGUTBEHÄLTER) (ADJECTIVE STREUGUT)
 (FLAGS NDESCBIT) (ACTION SN-GRIT-PROP-F)>

<ROOM SN-LAMP (IN ROOMS) (DESC "Gleislampenraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Es riecht faint nach Lampenöl und es gibt kein eigenes Licht. Ein Lampenladen schirmt den nächsten gelben Streifen der Kreuzung ab. Das Streugutlager liegt südlich, der Dehnungsspalt westlich.")
 (SOUTH TO SN-GRIT)
 (WEST TO SN-JOINT)>

<OBJECT SN-LAMP-PROP (IN SN-LAMP) (DESC "Lampenladen")
 (SYNONYM LADEN SCHIRM LAMPE LAMPENLADEN) (ADJECTIVE LAMPE)
 (FLAGS NDESCBIT) (ACTION SN-LAMP-PROP-F)>

<ROOM SN-JOINT (IN ROOMS) (DESC "Dehnungsspalt") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die angrenzenden Schienen bilden zwei fast berührende Enden. Eine stählerne Dehnungsplatte über der Verbindung ist kalt genug zum Stechen. Der Gleislampenraum liegt östlich, die Testneigung südlich. Die Graupellüftung liegt im Nordosten.")
 (EAST TO SN-LAMP)
 (SOUTH TO SN-BRAKE)
 (NE TO SN-SLEET)>

<OBJECT SN-JOINT-PROP (IN SN-JOINT) (DESC "Dehnungsplatte")
 (SYNONYM PLATTE SPALT SCHIENE DEHNUNGSPLATTE) (ADJECTIVE DEHNUNGS)
 (FLAGS NDESCBIT) (ACTION SN-JOINT-PROP-F)>

<ROOM SN-BRAKE (IN ROOMS) (DESC "Testneigung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine hüfthohe Handbremse sitzt am Kopf eines steilen, kurzen Schienensporns. Ihre Zähne wurden mit etwas eingefettet, das nach Nelken riecht. Der Weg gabelt sich nördlich zum Dehnungsspalt und westlich zur Graupellüftung. Die Eisbrücke liegt südlich.")
 (NORTH TO SN-JOINT)
 (WEST TO SN-SLEET)
 (SOUTH TO SN-COATWIRE)>

<OBJECT SN-BRAKE-PROP (IN SN-BRAKE) (DESC "Handbremse")
 (SYNONYM BREMSE HEBEL RATSCHE HANDBREMSE) (ADJECTIVE HAND)
 (FLAGS NDESCBIT) (ACTION SN-BRAKE-PROP-F)>

<ROOM SN-SLEET (IN ROOMS) (DESC "Graupellüftung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Pfütze weichen weißen Schneeregen breitet sich unter dem Lüftungsrahmen aus. Winzige Flocken drehen sich aufwärts, wenn du nahst. Die Testneigung liegt östlich, die Schwellenbank südlich. Der Dehnungsspalt liegt im Südwesten.")
 (EAST TO SN-BRAKE)
 (SOUTH TO SN-SLEEPER)
 (SW TO SN-JOINT)>

<OBJECT SN-SLEET-PROP (IN SN-SLEET) (DESC "Lüftungsrahmen")
 (SYNONYM RAHMEN LÜFTUNG GITTER LÜFTUNGSRAHMEN) (ADJECTIVE LÜFTUNGS)
 (FLAGS NDESCBIT) (ACTION SN-SLEET-PROP-F)>

<ROOM SN-SLEEPER (IN ROOMS) (DESC "Schwellenbank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Klang deiner Stiefel ändert sich, Holz statt Stein. Eine gespaltene Prüfschwelle zeigt Ringe, die fast so fein wie Papier sind. Die Graupellüftung liegt nördlich, die Eisbrücke östlich.")
 (NORTH TO SN-SLEET)
 (EAST TO SN-COATWIRE)>

<OBJECT SN-SLEEPER-PROP (IN SN-SLEEPER) (DESC "Prüfschwelle")
 (SYNONYM SCHWELLE HOLZ PRÜFSCHWELLE BALKEN) (ADJECTIVE PRÜF)
 (FLAGS NDESCBIT) (ACTION SN-SLEEPER-PROP-F)>

<ROOM SN-COATWIRE (IN ROOMS) (DESC "Eisbrücke") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Eismaß hängt an dem Kabelgeländer der Brücke. Die Brücke verläuft östlich zum Bahnsteig und westlich zur Schwellenbank. Der Heizsumpf liegt südlich, die Testneigung nördlich.")
 (EAST TO LOWER-PLATFORM)
 (WEST TO SN-SLEEPER)
 (SOUTH TO SN-DRAINPLUG)
 (NORTH TO SN-BRAKE)>

<OBJECT SN-COATWIRE-PROP (IN SN-COATWIRE) (DESC "Eismaß")
 (SYNONYM MASS SKALA LINEAL EISMASS) (ADJECTIVE EIS)
 (FLAGS NDESCBIT READBIT) (ACTION SN-COATWIRE-PROP-F)>

<ROOM SN-DRAINPLUG (IN ROOMS) (DESC "Heizsumpf") (FLAGS RLANDBIT ONBIT)
 (LDESC "Unter der Kreuzung fängt eine flache Eisenpfanne einen Fächer aus Schmelzwasser auf. Der Sumpfstopfen ist ein schwerer Griff mit einer weichen Lederdichtung. Die Eisbrücke liegt nördlich, der Heizungsverteiler südlich. Eine trockene Leiter führt hinunter zu den Auftauzisternen.")
 (NORTH TO SN-COATWIRE)
 (SOUTH TO SN-RADIANT)
 (DOWN TO SN-CISTERN-LANDING)>

<OBJECT SN-DRAINPLUG-PROP (IN SN-DRAINPLUG) (DESC "Sumpfstopfen")
 (SYNONYM STOPFEN DICHTUNG GRIFF SUMPFSTOPFEN) (ADJECTIVE SUMPF)
 (FLAGS NDESCBIT) (ACTION SN-DRAINPLUG-PROP-F)>


;"Freight decisions"

<ROOM SN-RAMP (IN ROOMS) (DESC "Frachtrampe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Kette hält einen eisernen Keil auf der gerillten Rampe. Der Kistenkorb liegt nördlich, der Rückleitungsbus östlich. Die Rampe fällt ab zum Streugut im Südwesten und zu niedrigem Wasser im Südosten.")
 (NORTH TO SN-CAGE)
 (EAST TO SN-OUTLET)
 (SW TO SN-GRIT)
 (SE TO SN-BYPASS IF SN-BYPASS-OPEN ELSE "Die Bypassklappe ist noch geschlossen. Du kannst sie vom Niederwasserkanal aus anheben.")>

<OBJECT SN-RAMP-PROP (IN SN-RAMP) (DESC "Eisenkeil")
 (SYNONYM KEIL QUADER KETTE EISENKEIL) (ADJECTIVE EISEN)
 (FLAGS NDESCBIT) (ACTION SN-RAMP-PROP-F)>

<ROOM SN-CAGE (IN ROOMS) (DESC "Kistenkorb") (FLAGS RLANDBIT ONBIT)
 (LDESC "Paletten versperren fast den Weg zur Rampe. Ein nummerierter Frachtverschluss steht deutlich von der Wand ab. Die Frachtrampe liegt südlich, der Ladebereich östlich.")
 (SOUTH TO SN-RAMP)
 (EAST TO SN-BUNK)>

<OBJECT SN-CAGE-PROP (IN SN-CAGE) (DESC "Frachtverschluss")
 (SYNONYM VERSCHLUSS FRACHT DICHTUNG FRACHTVERSCHLUSS CLIP) (ADJECTIVE FRACHT)
 (FLAGS NDESCBIT) (ACTION SN-CAGE-PROP-F)>

<ROOM SN-BUNK (IN ROOMS) (DESC "Tragebereich") (FLAGS RLANDBIT ONBIT)
 (ACTION SN-BUNK-F)
 (WEST TO SN-CAGE)
 (NORTH TO SN-DOCKET)
 (EAST TO SN-TRAY)
 (SOUTH TO SN-SERVICE-LAUNCH)>

<OBJECT SN-BUNK-PROP (IN SN-BUNK) (DESC "Ledertrage")
 (SYNONYM TRAGE HAKEN LEDER LEDERTRAGE SCHLINGE) (ADJECTIVE LEDER)
 (FLAGS TAKEBIT) (FDESC "Eine Ledertrage hängt außermittig am niedrigen Wandhaken.") (ACTION SN-BUNK-PROP-F)>

<ROOM SN-DOCKET (IN ROOMS) (DESC "Frachtbüro") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Glasgewicht hält ein verspätetes Frachtpapier flach. Die Frachttreppe steigt zu den Ausgaberäumen. Der Tragebereich liegt südlich, das Kabellager westlich, die Datumspresse östlich.")
 (SOUTH TO SN-BUNK)
 (WEST TO SN-PULLEY)
 (EAST TO SN-STAMP)
 (UP TO SN-CLAIM-SCALE)>

<OBJECT SN-DOCKET-PROP (IN SN-DOCKET) (DESC "Frachtpapier")
 (SYNONYM PAPIER FRACHTPAPIER MANIFEST BESTELLUNG) (ADJECTIVE VERSPÄTET)
 (FLAGS NDESCBIT READBIT) (ACTION SN-DOCKET-PROP-F)>

<ROOM SN-PULLEY (IN ROOMS) (DESC "Kabellager") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein kleines Lager unter dem hintersten Frachtdach. Die trockene Laufrille einer Seilrolle ist das einzige Polierte hier. Der Weg gabelt sich östlich zum Frachtbüro und nördlich zu den Drehgestellen auf Böcken.")
 (EAST TO SN-DOCKET)
 (NORTH TO SN-BOGIE)>

<OBJECT SN-PULLEY-PROP (IN SN-PULLEY) (DESC "Seilrolle")
 (SYNONYM ROLLE RILLE RAD SEILROLLE) (ADJECTIVE SEIL)
 (FLAGS NDESCBIT) (ACTION SN-PULLEY-PROP-F)>

<ROOM SN-BOGIE (IN ROOMS) (DESC "Drehgestelle auf Böcken") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das genietete Schild des Drehgestells zittert über den Böcken. Das Kabellager liegt südlich, der Frachtrücklauf westlich und das Archiv im Nordosten.")
 (SOUTH TO SN-PULLEY)
 (WEST TO SN-RUNNER)
 (NE TO SN-LEDGER)>

<OBJECT SN-BOGIE-PROP (IN SN-BOGIE) (DESC "Achsschildchen")
 (SYNONYM SCHILDCHEN SCHILD PLATTE ACHSSCHILDCHEN) (ADJECTIVE ACHS)
 (FLAGS NDESCBIT READBIT) (ACTION SN-BOGIE-PROP-F)>

<ROOM SN-RUNNER (IN ROOMS) (DESC "Frachtrücklauf") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Messingspurmarkierer ragt aus dem Ende einer langen Schienennische. Er leuchtet blau im scharfen Licht. Der Weg gabelt sich östlich zu den Drehgestellen auf Böcken und südlich zur Trägeröffnung. Der Kalibrierungsablauf liegt westlich.")
 (EAST TO SN-BOGIE)
 (SOUTH TO SN-TRAY)
 (WEST TO SN-DRIP)>

<OBJECT SN-RUNNER-PROP (IN SN-RUNNER) (DESC "Messingmarkierer")
 (SYNONYM MARKIERER SCHILD SPUR MESSINGMARKIERER) (ADJECTIVE MESSING)
 (FLAGS NDESCBIT) (ACTION SN-RUNNER-PROP-F)>

<ROOM SN-TRAY (IN ROOMS) (DESC "Trägeröffnung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine abgenutzte Kerbe markiert die Mitte der Öffnungsschale. Der Frachtrücklauf liegt nördlich, der Tragebereich westlich, das Einspruchspult östlich und der warme Empfangsbereich südlich.")
 (NORTH TO SN-RUNNER)
 (WEST TO SN-BUNK)
 (EAST TO SN-REGISTER)
 (SOUTH TO SN-SERVICE-RECEIVE)>

<OBJECT SN-TRAY-PROP (IN SN-TRAY) (DESC "Übergabeschale")
 (SYNONYM SCHALE ÖFFNUNG KERBE ÜBERGABESCHALE) (ADJECTIVE ÜBERGABE)
 (FLAGS NDESCBIT) (ACTION SN-TRAY-PROP-F)>


;"The relief line: people could move a parcel without requesting a train."

<ROOM SN-SERVICE-LAUNCH (IN ROOMS) (DESC "Betriebsbremsgalerie") (FLAGS RLANDBIT ONBIT)
 (NORTH TO SN-BUNK) (WEST TO SN-SERVICE-WARM) (EAST TO SN-SERVICE-TRENCH)
 (ACTION SN-SERVICE-LAUNCH-F)>

<ROOM SN-SERVICE-WARM (IN ROOMS) (DESC "Wäsche- und Wärmstube") (FLAGS RLANDBIT ONBIT)
 (EAST TO SN-SERVICE-LAUNCH)
 (LDESC "Ein Dampfrohr weitet sich zu einem Wärmeherd. Die Galerie liegt östlich.")>

<ROOM SN-SERVICE-TRENCH (IN ROOMS) (DESC "Echograben") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-SERVICE-LAUNCH) (EAST TO SN-SERVICE-RECEIVE)
 (LDESC "Die niedrige Schiene passiert einen Schlitz in der Wand, so gerade, dass du das andere Zimmer am Ende eines Bleistifts zeichnen könntest. Eine Feder zieht einen Zeiger über eine Fahrttafel. Die Galerie liegt westlich und der warme Empfangsbereich östlich.")>

<ROOM SN-SERVICE-RECEIVE (IN ROOMS) (DESC "Warmer Empfangsbereich") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-SERVICE-TRENCH) (NORTH TO SN-TRAY)
 (ACTION SN-SERVICE-RECEIVE-F)>

<OBJECT SN-SERVICE-SLED (IN SN-SERVICE-LAUNCH) (DESC "Erleichterungsschlitten")
 (SYNONYM SCHLITTEN WAGEN KARREN ERLEICHTERUNGSSCHLITTEN) (ADJECTIVE ERLEICHTERUNGS NIEDER)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT)
 (ACTION SN-SERVICE-SLED-F)>

<OBJECT SN-SERVICE-LEVER (IN SN-SERVICE-LAUNCH) (DESC "Betriebsbremshebel")
 (SYNONYM HEBEL BREMSE FREIGABE BETRIEBSBREMSHEBEL) (ADJECTIVE BETRIEBS BREMS)
 (FLAGS NDESCBIT) (ACTION SN-SERVICE-LEVER-F)>

<OBJECT SN-WARM-HOB (IN SN-SERVICE-WARM) (DESC "Wärmeherd")
 (SYNONYM HERD ROHR REGAL WÄRMEHERD) (ADJECTIVE WÄRME DAMPF HEISS)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION SN-WARM-HOB-F)>

<OBJECT SN-WARM-BRICK (IN SN-SERVICE-WARM) (DESC "Ziegelstein mit Weidenkorbbeinchen")
 (SYNONYM ZIEGEL WÄRMER ZIEGELSTEIN) (ADJECTIVE KORBFÜSSIG WARM HEIZ)
 (FLAGS TAKEBIT) (FDESC "Ein Ziegel mit Korbfüßen liegt auf der Regaleinlage.")
 (ACTION SN-WARM-BRICK-F)>

<OBJECT SN-WARM-SLEEVE (IN SN-SERVICE-WARM) (DESC "Flanellhülle")
 (SYNONYM HÜLLE FLANELL BEUTEL FLANELLHÜLLE FLANELLÄRMEL) (ADJECTIVE FLANELL ROT)
 (FLAGS TAKEBIT CONTBIT OPENBIT SEARCHBIT)
 (FDESC "Eine rote Flanellhülle hängt an einem Nagel.")
 (ACTION SN-WARM-SLEEVE-F)>

<OBJECT SN-SERVICE-BOARD (IN SN-SERVICE-TRENCH) (DESC "Fahrttafel")
 (SYNONYM TAFEL ZEIGER ANZEIGER FAHRTTAFEL) (ADJECTIVE FAHRT)
 (FLAGS NDESCBIT READBIT) (ACTION SN-SERVICE-BOARD-F)>

<OBJECT SN-SERVICE-BUFFER (IN SN-SERVICE-RECEIVE) (DESC "Lederpuffer")
 (SYNONYM PUFFER FANG POLSTER LEDERPUFFER) (ADJECTIVE LEDER)
 (FLAGS NDESCBIT) (ACTION SN-SERVICE-BUFFER-F)>

<OBJECT SN-SERVICE-CHAIN (IN SN-SERVICE-RECEIVE) (DESC "Rücklaufkette")
 (SYNONYM KETTE SCHNUR SCHLAUFE RÜCKLAUFKETTE) (ADJECTIVE RÜCKLAUF)
 (FLAGS NDESCBIT) (ACTION SN-SERVICE-CHAIN-F)>

<OBJECT SN-SERVICE-BENCH (IN SN-SERVICE-RECEIVE) (DESC "Empfangsbank")
 (SYNONYM BANK SITZ EMPFANGSBANK) (ADJECTIVE EMPFANGS NIEDER)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION SN-SERVICE-BENCH-F)>


;"Records and witnesses"

<ROOM SN-LEDGER (IN ROOMS) (DESC "Überführungsarchiv") (FLAGS RLANDBIT ONBIT)
 (LDESC "Laminierte Blätter klicken im Doppelregister. Die Datumspresse liegt westlich, die Lärmblende südlich, die Drehgestelle südwestlich und die Schreibernische östlich.")
 (WEST TO SN-STAMP)
 (SOUTH TO SN-BAFFLE)
 (SW TO SN-BOGIE)
 (EAST TO SN-MIC)>

<OBJECT SN-LEDGER-PROP (IN SN-LEDGER) (DESC "Doppelregister")
 (SYNONYM REGISTER BUCH DOPPELREGISTER) (ADJECTIVE DOPPEL)
 (FLAGS NDESCBIT READBIT CONTBIT OPENBIT SEARCHBIT) (ACTION SN-LEDGER-PROP-F)>

<ROOM SN-STAMP (IN ROOMS) (DESC "Datumspresse") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der gelbe Boden ist mit verblasster Tinte gestreift. Ein Datumsstempel ragt über einer kartenweit Vertiefung im Pressbett. Das Überführungsarchiv liegt östlich, das Regal der abgesagten Haltestellen nördlich. Das Frachtbüro liegt westlich.")
 (EAST TO SN-LEDGER)
 (NORTH TO SN-DRAWER)
 (WEST TO SN-DOCKET)>

<OBJECT SN-STAMP-PROP (IN SN-STAMP) (DESC "Datumsstempel")
 (SYNONYM STEMPEL PRESSE TINTE BETT DATUMSSTEMPEL) (ADJECTIVE DATUM SCHWENK PRESS)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION SN-STAMP-PROP-F)>

<ROOM SN-DRAWER (IN ROOMS) (DESC "Regal der abgesagten Haltestellen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Reihen aufgerollter Karten drängen sich in einem mit GESCHLOSSEN markierten Fach. Der Messingleser hat einen eingravierten Daumenabdruck. Die Datumspresse liegt südlich, das Gleismodell östlich.")
 (SOUTH TO SN-STAMP)
 (EAST TO SN-RAILMAP)>

<OBJECT SN-DRAWER-PROP (IN SN-DRAWER) (DESC "Ruffahrkarte")
 (SYNONYM FAHRKARTE RUF KARTE RUFFAHRKARTE) (ADJECTIVE RUF BLAU ABGESAGT)
 (FLAGS READBIT TAKEBIT TRYTAKEBIT) (FDESC "Eine unfertige blaue Ruffahrkarte ist an ihrer Lasche festgeklemmt.")
 (ACTION SN-DRAWER-PROP-F)>

<ROOM SN-RAILMAP (IN ROOMS) (DESC "Gleismodell") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine maßstabsgerechte Gleiskarte schwenkt wie ein Fluss über den Schrank. Die einzige gerade Linie kreuzt den Ankunftsbereich. Der Weg gabelt sich westlich zum Regal der abgesagten Haltestellen und östlich zum Einspruchstisch. Der Heizungsverteiler liegt nördlich.")
 (WEST TO SN-DRAWER)
 (EAST TO SN-CHAIRS)
 (NORTH TO SN-RADIANT)>

<OBJECT SN-RAILMAP-PROP (IN SN-RAILMAP) (DESC "Gleiskarte")
 (SYNONYM KARTE MODELL DIAGRAMM GLEISKARTE) (ADJECTIVE GLEIS)
 (FLAGS NDESCBIT) (ACTION SN-RAILMAP-PROP-F)>

<ROOM SN-CHAIRS (IN ROOMS) (DESC "Einspruchstisch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Zwei ungleiche Löcher wurden in die Rückseite einer Anhörungsbank gebohrt. Das nahe Ende biegt sich, wo früher ein Namensschild befestigt war. Das Gleismodell liegt westlich, die Schreibernische südlich.")
 (WEST TO SN-RAILMAP)
 (SOUTH TO SN-MIC)>

<OBJECT SN-CHAIRS-PROP (IN SN-CHAIRS) (DESC "Anhörungsbank")
 (SYNONYM BANK SITZ ANHÖRUNG ANHÖRUNGSBANK) (ADJECTIVE EINSPRUCH)
 (FLAGS NDESCBIT) (ACTION SN-CHAIRS-PROP-F)>

<ROOM SN-MIC (IN ROOMS) (DESC "Schreibernische") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine gepolsterte Nische dämpft das restliche Archiv. Ein Sprachrohr biegt sich zu einer Wachsauffangschale. Der Einspruchstisch liegt nördlich, das Beweisstückregal östlich. Das Überführungsarchiv liegt westlich.")
 (NORTH TO SN-CHAIRS)
 (EAST TO SN-TAGS)
 (WEST TO SN-LEDGER)>

<OBJECT SN-MIC-PROP (IN SN-MIC) (DESC "Sprachrohr")
 (SYNONYM ROHR SPRACHROHR AUFZEICHNUNG STIMME) (ADJECTIVE STIMM)
 (FLAGS NDESCBIT) (ACTION SN-MIC-PROP-F)>

<ROOM SN-TAGS (IN ROOMS) (DESC "Beweisstückregal") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Regale bestehen aus einem warmen Verbundwerkstoff, der Bleistiftspuren behält. Ein blaues Beweisstücketikett hängt verkehrt herum von der höchsten Kiste. Die Schreibernische liegt westlich, das Einspruchspult südlich.")
 (WEST TO SN-MIC)
 (SOUTH TO SN-REGISTER)>

<OBJECT SN-TAGS-PROP (IN SN-TAGS) (DESC "Beweisstücketikett")
 (SYNONYM ETIKETT FAHRKARTE BEWEISSTÜCKETIKETT) (ADJECTIVE BEWEISSTÜCK)
 (FLAGS NDESCBIT READBIT) (ACTION SN-TAGS-PROP-F)>

<ROOM SN-REGISTER (IN ROOMS) (DESC "Einspruchspult") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein messingenes Identitätsrad sitzt über dem alten Registrierfach. Das Beweisstückregal liegt nördlich, die Trägeröffnung westlich, die Rufbox östlich. Die Rücktreppe führt hinunter zum Schrittgang.")
 (NORTH TO SN-TAGS)
 (WEST TO SN-TRAY)
 (EAST TO SN-RING)
 (DOWN TO SN-CLAIM-FOOT)>

<OBJECT SN-REGISTER-PROP (IN SN-REGISTER) (DESC "Identitätsrad")
 (SYNONYM RAD IDENTITÄTSRAD REGISTER IDENTITÄT) (ADJECTIVE IDENTITÄTS)
 (FLAGS NDESCBIT) (ACTION SN-REGISTER-PROP-F)>


;"The claim rooms: keep the ticket and keep the names."

<ROOM SN-CLAIM-SCALE (IN ROOMS) (DESC "Zweischalenvorraum") (FLAGS RLANDBIT ONBIT)
 (DOWN TO SN-DOCKET) (NORTH TO SN-CLAIM-GALLERY) (EAST TO SN-CLAIM-BENCH)
 (LDESC "Zwei flache Schalen hängen über Kreisen, die der Reif noch nicht ganz ausgefüllt hat. Die linke Schale ist groß genug für Knieschalen. Eine Treppe geht hinunter zum Frachtbüro. Die Quittungsgalerie liegt nördlich und eine Ölbank östlich.")>

<OBJECT SN-CLAIM-PAN (IN SN-CLAIM-SCALE) (DESC "niedrige Waagschale")
 (SYNONYM SCHALE WAAGE KREIS WAAGSCHALE) (ADJECTIVE NIEDER WAAG LINK)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION SN-CLAIM-PAN-F)>

<ROOM SN-CLAIM-BENCH (IN ROOMS) (DESC "Ölbank") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-CLAIM-SCALE) (EAST TO SN-CLAIM-HOOK) (NORTH TO SN-CLAIM-OFFICE)
 (LDESC "Ein Filzlöscher liegt auf einer Bank, die wie das Innere einer Werkzeugtasche riecht. Die weiße Seite des Filzes ist fast schwarz bis auf ein kleines Rechteck. Der Vorraum liegt westlich, die Messinguakebucht östlich und das Ausgabefenster nördlich.")>

<OBJECT SN-CLAIM-BLOTTER (IN SN-CLAIM-BENCH) (DESC "Filzlöscher")
 (SYNONYM LÖSCHER POLSTER FILZ RECHTECK FILZLÖSCHER) (ADJECTIVE FILZ WEISS ÖL)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION SN-CLAIM-BLOTTER-F)>

<ROOM SN-CLAIM-HOOK (IN ROOMS) (DESC "Messinguakebucht") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-CLAIM-BENCH) (NORTH TO SN-CLAIM-FOOT)
 (LDESC "Eine Schiene hängt leer bis auf einen Messinghaken. Die Wand dahinter wurde fast sauber gerieben in der Form einer Tasche. Die Ölbank liegt westlich; der Schrittgang liegt nördlich.")>

<OBJECT SN-CLAIM-HOOK-PROP (IN SN-CLAIM-HOOK) (DESC "Messinghaken")
 (SYNONYM HAKEN SCHIENE MESSINGHAKEN) (ADJECTIVE MESSING)
 (FLAGS NDESCBIT) (ACTION SN-CLAIM-HOOK-PROP-F)>

<OBJECT SN-CLAIM-TAG (IN SN-CLAIM-HOOK) (DESC "Fersenmarke")
 (SYNONYM MARKE TOKEN FERSENMARKE) (ADJECTIVE FERSEN MESSING)
 (FLAGS TAKEBIT READBIT INVISIBLE) (ACTION SN-CLAIM-TAG-F)>

<ROOM SN-CLAIM-GALLERY (IN ROOMS) (DESC "Quittungsgalerie") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO SN-CLAIM-SCALE) (EAST TO SN-CLAIM-OFFICE)
 (LDESC "Nur die Rückseiten der Quittungsrahmen schauen dich an. Es sieht aus, als hätte jemand sie umgedreht, um die Schrift durch das Papier zu lesen. Der Vorraum liegt südlich und das Ausgabefenster östlich.")>

<OBJECT SN-CLAIM-RECEIPT (IN SN-CLAIM-GALLERY) (DESC "geteilte Quittung")
 (SYNONYM QUITTUNG RAHMEN PAPIER GETEILTE) (ADJECTIVE GETEILT)
 (FLAGS NDESCBIT READBIT) (ACTION SN-CLAIM-RECEIPT-F)>

<ROOM SN-CLAIM-OFFICE (IN ROOMS) (DESC "Ausgabefenster") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-CLAIM-GALLERY) (SOUTH TO SN-CLAIM-BENCH) (EAST TO SN-CLAIM-FOOT)
 (ACTION SN-CLAIM-OFFICE-F)>

<OBJECT SN-CLAIM-PORTER (IN SN-CLAIM-OFFICE) (DESC "Venn")
 (SYNONYM VENN TRÄGER HÜTER SCHREIBER) (ADJECTIVE NACHT AUSGABE)
 (FLAGS ACTORBIT INVISIBLE) (DESCFCN SN-VENN-DESC) (ACTION SN-CLAIM-PORTER-F)>

<OBJECT SN-CLAIM-CUBBY (IN SN-CLAIM-OFFICE) (DESC "Ausgabefach")
 (SYNONYM FACH KARTEI TASCHE AUSGABEFACH) (ADJECTIVE AUSGABE NIEDER)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION SN-CLAIM-CUBBY-F)>

<ROOM SN-CLAIM-FOOT (IN ROOMS) (DESC "Schrittgang") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-CLAIM-OFFICE) (SOUTH TO SN-CLAIM-HOOK) (UP TO SN-REGISTER)
 (LDESC "Eine Fußplatte überquert die von schweren Schritten ausgehöhlte Stelle. Das Ausgabefenster liegt westlich, die Messinguakebucht südlich, und eine Treppe steigt zum Einspruchspult.")>

<OBJECT SN-CLAIM-STEP (IN SN-CLAIM-FOOT) (DESC "Holzfußplatte")
 (SYNONYM FUSSPLATTE STUFE BRETT HOLZFUSSPLATTE) (ADJECTIVE HOLZ)
 (FLAGS NDESCBIT) (ACTION SN-CLAIM-STEP-F)>


;"Water, heat, and the practical cost of a stop"

<ROOM SN-RADIANT (IN ROOMS) (DESC "Heizungsverteiler") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wärme erreicht dich in ungleichmäßigen Wellen. Der schmale Heizungsverteiler hat eine Kerbe für ein älteres, größeres Versorgungsrohr. Der Abflussgang liegt östlich, der Heizsumpf nördlich. Das Gleismodell liegt südlich.")
 (EAST TO SN-SALT)
 (NORTH TO SN-DRAINPLUG)
 (SOUTH TO SN-RAILMAP)>

<OBJECT SN-RADIANT-PROP (IN SN-RADIANT) (DESC "Heizungsverteiler")
 (SYNONYM VERTEILER HEIZUNG ROHR HEIZUNGSVERTEILER) (ADJECTIVE HEIZUNGS)
 (FLAGS NDESCBIT) (ACTION SN-RADIANT-PROP-F)>

<ROOM SN-SALT (IN ROOMS) (DESC "Abflussgang") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eis stapelt sich an der Stützwand. Ein blauer Streugutlöffel liegt auf ihrer Lippe. Wärme kommt vom Heizungsverteiler westlich, und die Wärmeschutzblende liegt südlich. Eine untere Platte führt hinunter, wenn das Wasser weicht.")
 (WEST TO SN-RADIANT)
 (SOUTH TO SN-LOUVER)
 (DOWN TO SN-CISTERN-BRIDGE IF SN-CISTERN-DRAINED ELSE "Wasser bedeckt die untere Platte. Versuche die trockene Leiter vom Heizsumpf.")>

<OBJECT SN-SALT-PROP (IN SN-SALT) (DESC "blauer Streugutlöffel")
 (SYNONYM LÖFFEL SALZ STREUGUT STREUGUTLÖFFEL) (ADJECTIVE BLAU)
 (FLAGS NDESCBIT) (ACTION SN-SALT-PROP-F)>

<ROOM SN-LOUVER (IN ROOMS) (DESC "Wärmeschutzblende") (FLAGS RLANDBIT ONBIT)
 (LDESC "Flache horizontale Lamellen lassen den ganzen Raum atmen. Eine Raumjalousie ist noch mit Plastikpolsterung zugebunden. Der Abflussgang liegt nördlich, der thermische Prüfbereich westlich.")
 (NORTH TO SN-SALT)
 (WEST TO SN-HEAT)>

<OBJECT SN-LOUVER-PROP (IN SN-LOUVER) (DESC "Raumjalousie")
 (SYNONYM JALOUSIE LÜFTUNG LAMELLE RAUMJALOUSIE) (ADJECTIVE RAUM)
 (FLAGS NDESCBIT) (ACTION SN-LOUVER-PROP-F)>

<ROOM SN-HEAT (IN ROOMS) (DESC "Thermischer Prüfbereich") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Temperatur fühlt sich an, als würde man vom Regen in die Sonne treten. Ein Wärmespiegel zeigt zur Wand statt zum Weg. Der Weg gabelt sich östlich zur Wärmeschutzblende und südlich zum Notbettwäschelager. Der Niedrigwasserkanal liegt westlich.")
 (EAST TO SN-LOUVER)
 (SOUTH TO SN-ROLL)
 (WEST TO SN-BYPASS)>

<OBJECT SN-HEAT-PROP (IN SN-HEAT) (DESC "Wärmespiegel")
 (SYNONYM SPIEGEL REFLEKTOR GLAS WÄRMESPIEGEL) (ADJECTIVE WÄRME)
 (FLAGS NDESCBIT) (ACTION SN-HEAT-PROP-F)>

<ROOM SN-ROLL (IN ROOMS) (DESC "Notbettwäschelager") (FLAGS RLANDBIT ONBIT)
 (LDESC "Grobe Decken lehnen im Winkel gegen einen schmalen Schrank. Eine Deckenrolle hat ein Ende in einer leuchtend roten Naht eingenäht. Der thermische Prüfbereich liegt nördlich, der Waschklosett östlich.")
 (NORTH TO SN-HEAT)
 (EAST TO SN-SOCKS)>

<OBJECT SN-ROLL-PROP (IN SN-ROLL) (DESC "Deckenrolle")
 (SYNONYM ROLLE DECKE BETTWÄSCHE DECKENROLLE) (ADJECTIVE DECKEN)
 (FLAGS NDESCBIT) (ACTION SN-ROLL-PROP-F)>

<ROOM SN-SOCKS (IN ROOMS) (DESC "Waschklosett") (FLAGS RLANDBIT ONBIT)
 (LDESC "Kaltes Wasser zischt eine dünne Steigleitung hoch. Ein genetzter Trockensocken wurde ordentlich über der Tropfrinne festgesteckt. Das Notbettwäschelager liegt westlich, der Erste-Hilfe-Waschraum östlich.")
 (WEST TO SN-ROLL)
 (EAST TO SN-BASIN)>

<OBJECT SN-SOCKS-PROP (IN SN-SOCKS) (DESC "Trockensocken")
 (SYNONYM SOCKEN NETZ WOLLE TROCKENSOCKEN) (ADJECTIVE TROCKEN)
 (FLAGS NDESCBIT) (ACTION SN-SOCKS-PROP-F)>

<ROOM SN-BASIN (IN ROOMS) (DESC "Erste-Hilfe-Waschraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein kleines Waschbecken ist in einem Metallrahmen arretiert. Der Griff dreht sich, ohne den stillen Inhalt des Beckens zu stören. Das Waschklosett liegt westlich, der Niedrigwasserkanal südlich. Die alte Rufbox liegt nördlich.")
 (WEST TO SN-SOCKS)
 (SOUTH TO SN-BYPASS)
 (NORTH TO SN-RING)>

<OBJECT SN-BASIN-PROP (IN SN-BASIN) (DESC "Waschbecken")
 (SYNONYM BECKEN SCHÜSSEL SPÜLE WASCHBECKEN) (ADJECTIVE WASCH)
 (FLAGS NDESCBIT) (ACTION SN-BASIN-PROP-F)>

<ROOM SN-BYPASS (IN ROOMS) (DESC "Niedrigwasserkanal") (FLAGS RLANDBIT ONBIT)
 (LDESC "Du kannst hier kreuzen ohne auf Metall zu treten. Eine niedrige Bypassklappe zittert sanft über dem Schmelzwasserkanal. Der Erste-Hilfe-Waschraum liegt nördlich, der thermische Prüfbereich östlich. Die Frachtrampe liegt im Nordwesten.")
 (NORTH TO SN-BASIN)
 (EAST TO SN-HEAT)
 (NW TO SN-RAMP IF SN-BYPASS-OPEN ELSE "Die Bypassklappe ist noch geschlossen. Du kannst sie vom Niedrigwasserkanal aus anheben.")>

<OBJECT SN-BYPASS-PROP (IN SN-BYPASS) (DESC "Bypassklappe")
 (SYNONYM KLAPPE BYPASSKLAPPE FALLE TÜR) (ADJECTIVE BYPASS)
 (FLAGS NDESCBIT) (ACTION SN-BYPASS-PROP-F)>


;"Messages past the fault"

<ROOM SN-RING (IN ROOMS) (DESC "Alte Rufbox") (FLAGS RLANDBIT ONBIT)
 (LDESC "Tropfenförmige Lötablagerungen sitzen über dem alten Fenster. Der Signalgriff zeigt zum Tunnel statt zum Raum. Die Doppelroutenpult liegt nördlich, das Einspruchspult westlich. Der Erste-Hilfe-Waschraum liegt südlich.")
 (NORTH TO SN-PANEL)
 (WEST TO SN-REGISTER)
 (SOUTH TO SN-BASIN) (GLOBAL SN-CALL-STOP SN-CALL-PASSENGERS)
 (ACTION SN-RING-F)>

<OBJECT SN-RING-PROP (IN SN-RING) (DESC "Signalgriff")
 (SYNONYM GRIFF RUF SCHALTER SIGNALGRIFF) (ADJECTIVE SIGNAL)
 (FLAGS NDESCBIT) (ACTION SN-RING-PROP-F)>

;"A voice on the live wire, not a body standing beside the player."
<OBJECT SN-NELLA-VOICE (IN SN-RING) (DESC "Nellas Stimme")
 (SYNONYM NELLA FAHRER STIMME) (ADJECTIVE NELLA VALE)
 (FLAGS NDESCBIT ACTORBIT INVISIBLE) (ACTION SN-NELLA-VOICE-F)>

<OBJECT SN-CALL-STOP (IN LOCAL-GLOBALS) (DESC "abgesagte Haltestelle")
 (SYNONYM HALTESTELLE LIEGEBEREICH) (ADJECTIVE ABGESAGT) (FLAGS NDESCBIT)>

<OBJECT SN-CALL-PASSENGERS (IN LOCAL-GLOBALS) (DESC "Fahrgäste")
 (SYNONYM FAHRGÄSTE KIND) (FLAGS NDESCBIT)>

<ROOM SN-PANEL (IN ROOMS) (DESC "Doppelroutenpult") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Reihe Bleistiftkorrekturen überquert ein Panel, das groß genug ist, um von der Türöffnung gelesen zu werden. Ein blauer Stecker passt in die falsche Buchse. Die alte Rufbox liegt südlich, das Schrägglas östlich. Das Spätschichtfenster liegt westlich.")
 (SOUTH TO SN-RING)
 (EAST TO SN-CRYSTAL)
 (WEST TO SN-WINDOW)>

<OBJECT SN-PANEL-PROP (IN SN-PANEL) (DESC "blauer Stecker")
 (SYNONYM STECKER BLAU VERBINDER BLAUSTECKER) (ADJECTIVE BLAU)
 (FLAGS NDESCBIT) (ACTION SN-PANEL-PROP-F)>

<ROOM SN-CRYSTAL (IN ROOMS) (DESC "Schrägglas") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Reihe Dachglas hat eine andere Farbe als der Rest. Ein kleiner Glasresonator rasselt in seinem Kupferrahmen. Das Doppelroutenpult liegt westlich, der Aufzeichnungsgang südlich. Die Markierschiene liegt östlich.")
 (WEST TO SN-PANEL)
 (SOUTH TO SN-REWIND)
 (EAST TO SN-CODING)>

<OBJECT SN-CRYSTAL-PROP (IN SN-CRYSTAL) (DESC "Glasresonator")
 (SYNONYM RESONATOR GLAS KRISTALL GLASRESONATOR) (ADJECTIVE GLAS)
 (FLAGS NDESCBIT) (ACTION SN-CRYSTAL-PROP-F)>

<ROOM SN-REWIND (IN ROOMS) (DESC "Aufzeichnungsgang") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein dünner Motor dreht sich gerade genug, um einen anderen Motor zu drehen, ohne etwas voranzutreiben. Seine Schleifenrolle hat ein glänzendes Band in der Mitte. Das Schrägglas liegt nördlich, das Stimmrohr östlich.")
 (NORTH TO SN-CRYSTAL)
 (EAST TO SN-DUCK)>

<OBJECT SN-REWIND-PROP (IN SN-REWIND) (DESC "Schleifenrolle")
 (SYNONYM ROLLE SPINDEL SCHLAUFE SCHLEIFENROLLE) (ADJECTIVE SCHLAUFEN)
 (FLAGS NDESCBIT) (ACTION SN-REWIND-PROP-F)>

<ROOM SN-DUCK (IN ROOMS) (DESC "Stimmrohr") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Biegung im Stimmkanal ist zu flach, um ein Husten zu dämpfen. Ein Mundstück hält ein Band aus grobem roten Tuch. Der Aufzeichnungsgang liegt westlich, die Markierschiene nördlich.")
 (WEST TO SN-REWIND)
 (NORTH TO SN-CODING)>

<OBJECT SN-DUCK-PROP (IN SN-DUCK) (DESC "rotes Mundstück")
 (SYNONYM MUNDSTÜCK MUND ROHR ROTESMUNDSTÜCK) (ADJECTIVE ROT)
 (FLAGS NDESCBIT) (ACTION SN-DUCK-PROP-F)>

<ROOM SN-CODING (IN ROOMS) (DESC "Markierschiene") (FLAGS RLANDBIT ONBIT)
 (LDESC "Drei kurze Stahlstreifen steigen zur fernen Wand hinauf. Ein kodierter Markierer zittert und summt nur, wenn etwas anderes es tut. Das Stimmrohr liegt südlich, das Münzfach östlich. Das Schrägglas liegt westlich.")
 (SOUTH TO SN-DUCK)
 (EAST TO SN-BOXED)
 (WEST TO SN-CRYSTAL)>

<OBJECT SN-CODING-PROP (IN SN-CODING) (DESC "kodierter Markierer")
 (SYNONYM MARKIERER STREIFEN CODE KODIERTERMARKIERER) (ADJECTIVE KODIERT)
 (FLAGS NDESCBIT READBIT) (ACTION SN-CODING-PROP-F)>

<ROOM SN-BOXED (IN ROOMS) (DESC "Münzfach") (FLAGS RLANDBIT ONBIT)
 (LDESC "Münzspuren sprenkeln ein dunkles Regal. Eine Bahnhofsmünze ist in einer Leiteröse unter dem Registrierfach verkeilt. Die Markierschiene liegt westlich, der alte Signalraum südlich.")
 (WEST TO SN-CODING)
 (SOUTH TO SN-CURRENT)>

<OBJECT SN-BOXED-PROP (IN SN-BOXED) (DESC "Bahnhofsmünze")
 (SYNONYM MÜNZE WECHSEL METALL BAHNHOFSMÜNZE) (ADJECTIVE BAHNHOFS)
 (FLAGS NDESCBIT) (ACTION SN-BOXED-PROP-F)>

<ROOM SN-CURRENT (IN ROOMS) (DESC "Alter Signalraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das große Zifferblatt bewegt sich jedes Mal, wenn die Glocke ertönt. Ein isolierter Antwortschlüssel steht deutlich davon entfernt. Das Münzfach liegt nördlich, der obere Rücklauf südlich und der alte Liegebereich östlich. Eine Treppe steigt zur oberen Scheibe.")
 (NORTH TO SN-BOXED)
 (SOUTH TO SN-BOOTMARKS)
 (EAST TO SN-VIEW)
 (UP TO SN-GOODBYE-PANE)>

<OBJECT SN-CURRENT-PROP (IN SN-CURRENT) (DESC "Antwortschlüssel")
 (SYNONYM SCHLÜSSEL ANTWORT KONTAKT ANTWORTSCHLÜSSEL) (ADJECTIVE ANTWORT)
 (FLAGS NDESCBIT) (ACTION SN-CURRENT-PROP-F)>


;"The staff half of the station"

<ROOM SN-WINDOW (IN ROOMS) (DESC "Spätschichtfenster") (FLAGS RLANDBIT ONBIT)
 (ACTION SN-WINDOW-F)
 (LDESC "Eine Jalousie lässt einen schmalen Schlitz. Der Verschluss ist fettig. Der Personalraum liegt südlich, die Ablösenische nördlich. Das Routenpult steht östlich und der Ablösepult westlich. Stufen gehen hinauf zur Manteltreppe.")
 (SOUTH TO STAFF-ROOM)
 (NORTH TO SN-STOOL)
 (EAST TO SN-PANEL)
 (WEST TO SN-DRAWER2)
 (UP TO SN-GOODBYE-LANDING)>

<OBJECT SN-WINDOW-PROP (IN SN-WINDOW) (DESC "Fensterverschluss")
 (SYNONYM VERSCHLUSS FENSTER JALOUSIE FENSTERVERSCHLUSS) (ADJECTIVE FENSTER)
 (FLAGS NDESCBIT) (ACTION SN-WINDOW-PROP-F)>

<ROOM SN-STOOL (IN ROOMS) (DESC "Ablösenische") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein in den Boden abgetragener Kreis umkreist einen niedrigen Buchhalter. Das Spätschichtfenster liegt südlich und der Uniformschrank westlich. Eine Stegbank liegt im Nordosten.")
 (SOUTH TO SN-WINDOW)
 (WEST TO SN-BADGE)
 (NE TO SN-STEPSLIP)>

<OBJECT SN-STOOL-PROP (IN SN-STOOL) (DESC "Drehhocker")
 (SYNONYM HOCKER STUHL SITZ DREHHOCKER) (ADJECTIVE DREH)
 (FLAGS NDESCBIT) (ACTION SN-STOOL-PROP-F)>

<ROOM SN-BADGE (IN ROOMS) (DESC "Uniformschrank") (FLAGS RLANDBIT ONBIT)
 (LDESC "In der abgestandenen Luft riecht altes Tuch nach einem warmen Bus. Ein Ablöseabzeichen ist an dem linken Träger eines Kleiderbügels angesteckt. Die Ablösenische liegt östlich, die Ruhenische nördlich.")
 (EAST TO SN-STOOL)
 (NORTH TO SN-BED)>

<OBJECT SN-BADGE-PROP (IN SN-BADGE) (DESC "Ablöseabzeichen")
 (SYNONYM ABZEICHEN NADEL ABLÖSE ABLÖSEABZEICHEN) (ADJECTIVE ABLÖSE)
 (FLAGS NDESCBIT READBIT) (ACTION SN-BADGE-PROP-F)>

<ROOM SN-BED (IN ROOMS) (DESC "Ruhenische") (FLAGS RLANDBIT ONBIT)
 (LDESC "Es gibt ein gefaltetes Bett, das fast die ganze Wand einnimmt. Ein Leinen-Riemen hält es davon ab, ganz herunterzuklappen. Der Uniformschrank liegt südlich, der Ablösepult östlich. Der obere Rücklauf liegt nördlich.")
 (SOUTH TO SN-BADGE)
 (EAST TO SN-DRAWER2)
 (NORTH TO SN-BOOTMARKS)>

<OBJECT SN-BED-PROP (IN SN-BED) (DESC "Leinen-Riemen")
 (SYNONYM RIEMEN LEINEN GÜRTEL LEINENRIEMEN) (ADJECTIVE LEINEN)
 (FLAGS NDESCBIT) (ACTION SN-BED-PROP-F)>

<ROOM SN-DRAWER2 (IN ROOMS) (DESC "Ablösepult") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Glaskante ragt über ein Pult mit einer ausgehöhlten Ecke. Das Glas bedeckt eine Schichttabelle. Die Ruhenische liegt westlich, die Hinterbüroküche nördlich. Das Spätschichtfenster liegt östlich.")
 (WEST TO SN-BED)
 (NORTH TO SN-TRAY2)
 (EAST TO SN-WINDOW)>

<OBJECT SN-DRAWER2-PROP (IN SN-DRAWER2) (DESC "Schichttabelle")
 (SYNONYM TABELLE DIENSTPLAN STUNDENPLAN SCHICHTTABELLE) (ADJECTIVE SCHICHT)
 (FLAGS NDESCBIT READBIT) (ACTION SN-DRAWER2-PROP-F)>

<ROOM SN-TRAY2 (IN ROOMS) (DESC "Hinterbüroküche") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Raum riecht nach einer seit Langem nicht mehr eingesteckten Herdplatte. Ein kleiner Milchkrug ist umgekehrt über einem Emailletablett zum Trocknen gestellt. Der Ablösepult liegt südlich, das obere Waschklosett westlich. Eine bemalte Treppe führt hinauf zu den Glasierräumen.")
 (SOUTH TO SN-DRAWER2)
 (WEST TO SN-WATERCASE)
 (UP TO SN-GLASS-LANDING)>

<OBJECT SN-TRAY2-PROP (IN SN-TRAY2) (DESC "Milchkrug")
 (SYNONYM KRUG MILCH KANNE MILCHKRUG) (ADJECTIVE MILCH)
 (FLAGS NDESCBIT) (ACTION SN-TRAY2-PROP-F)>

<ROOM SN-WATERCASE (IN ROOMS) (DESC "Obere Waschgelegenheit") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein langes, niedriges Regal stützt eine alte isolierte Flasche mit einem blanken Kupferdeckel. Wasser perlt darauf ohne je herunterzulaufen. Die Hinterbüroküche liegt östlich, die Stegbank nördlich.")
 (EAST TO SN-TRAY2)
 (NORTH TO SN-STEPSLIP)>

<OBJECT SN-WATERCASE-PROP (IN SN-WATERCASE) (DESC "isolierte Flasche")
 (SYNONYM FLASCHE THERMOS DECKEL ISOLIERFLASCHE) (ADJECTIVE ISOLIERT)
 (FLAGS NDESCBIT) (ACTION SN-WATERCASE-PROP-F)>

<ROOM SN-STEPSLIP (IN ROOMS) (DESC "Stegbank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Absatz hat eine niedrige Holzbank, wo die Treppe die Richtung ändert. Ein messingenes Fußbrett hält sie vom Stein frei. Die obere Waschgelegenheit liegt südlich, die Warteplattform westlich. Die Ablösenische liegt im Südwesten.")
 (SOUTH TO SN-WATERCASE)
 (WEST TO SN-CHECKCOAT)
 (SW TO SN-STOOL)>

<OBJECT SN-STEPSLIP-PROP (IN SN-STEPSLIP) (DESC "messingenes Fußbrett")
 (SYNONYM FUSSbrett SITZ STUFE MESSINGFUSSBRETT) (ADJECTIVE MESSING)
 (FLAGS NDESCBIT) (ACTION SN-STEPSLIP-PROP-F)>

<ROOM SN-CHECKCOAT (IN ROOMS) (DESC "Warteplattform") (FLAGS RLANDBIT ONBIT)
 (LDESC "Dampf walzt sich in den Steg unter einem unbeleuchteten bernsteinfarbenen Wachschild. Ein Tor südwestlich öffnet zu den Glasierräumen. Die Stegbank liegt östlich, der alte Liegebereich südlich und der Überweisungspult westlich.")
 (EAST TO SN-STEPSLIP)
 (SOUTH TO SN-VIEW)
 (WEST TO SN-SLIPKEEPER)
 (SW TO SN-GLASS-TURN IF SN-WEDGE-SEATED ELSE "Das Seitentor wird von seiner Feder gehalten. Es gibt eine andere Treppe vom der Küche aus.")>

<OBJECT SN-CHECKCOAT-PROP (IN SN-CHECKCOAT) (DESC "Wachschild")
 (SYNONYM SCHILD LAMPE WACHT WACHSCHILD) (ADJECTIVE WACHT)
 (FLAGS NDESCBIT) (ACTION SN-CHECKCOAT-PROP-F)>


;"Calder's glass round. Her side of each pane is a minute behind yours."

<ROOM SN-GLASS-LANDING (IN ROOMS) (DESC "Glazierersabsatz") (FLAGS RLANDBIT ONBIT)
 (DOWN TO SN-TRAY2) (EAST TO SN-GLASS-LOCKER) (NORTH TO SN-GLASS-WATCH)
 (ACTION SN-GLASS-LANDING-F)>

<OBJECT SN-ROUND-CALL (IN SN-GLASS-LANDING) (DESC "Arbeitsglocke")
 (SYNONYM GLOCKE RUF HAMMER ARBEITSGLOCKE) (ADJECTIVE ARBEIT)
 (FLAGS NDESCBIT) (ACTION SN-ROUND-CALL-F)>

<OBJECT SN-CALDER (IN SN-GLASS-LANDING) (DESC "Calder")
 (SYNONYM CALDER FACHMANN ARBEITER) (ADJECTIVE ABLÖSE GLASIER)
 (FLAGS ACTORBIT NDESCBIT INVISIBLE) (ACTION SN-CALDER-F)>

<ROOM SN-GLASS-LOCKER (IN ROOMS) (DESC "Filzschrank") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-GLASS-LANDING) (NORTH TO SN-GLASS-CABINET)
 (LDESC "Graue Filzrollen lehnen an einer niedrigen Blechdose. Weiße Drähte waren einst in die Streifen genäht, wo der Wind sie anheben würde. Der Absatz liegt westlich und ein Glockenschrank liegt nördlich.")>

<OBJECT SN-DRAUGHT-TAPE (IN SN-GLASS-LOCKER) (DESC "gegabeltes Band")
 (SYNONYM BAND KLEBEBAND FADEN GEGABELTES) (ADJECTIVE GEGABELT FILZ)
 (FLAGS TAKEBIT) (FDESC "Ein graues gegabeltes Band wurde auf der Dose liegen gelassen.") (ACTION SN-DRAUGHT-TAPE-F)>

<OBJECT SN-GLASS-FELT (IN SN-GLASS-LOCKER) (DESC "Filzrollen")
 (SYNONYM FILZ ROLLEN FILZROLLEN) (ADJECTIVE GRAU FILZ)
 (FLAGS NDESCBIT PLURALBIT) (ACTION SN-GLASS-FELT-F)>

<ROOM SN-GLASS-CABINET (IN ROOMS) (DESC "Glockenschrank") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO SN-GLASS-LOCKER) (WEST TO SN-GLASS-WATCH) (NORTH TO SN-GLASS-BRIDGE)
 (LDESC "Die Glockendrähte enden hier an einem Porzellankamm. Zwei der Schrauben wurden durch Milchflaschenverschlüsse ersetzt. Westlich liegt der Zugluftgang, südlich der Filzschrank und nördlich der Filzsteg.")>

<OBJECT SN-BELL-COMB (IN SN-GLASS-CABINET) (DESC "Porzellankamm")
 (SYNONYM KAMM DRÄHTE SCHRAUBEN DECKEL PORZELLANKAMM) (ADJECTIVE PORZELLAN GLOCKEN)
 (FLAGS NDESCBIT) (ACTION SN-BELL-COMB-F)>

<ROOM SN-GLASS-WATCH (IN ROOMS) (DESC "Zugluftgang") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO SN-GLASS-LANDING) (EAST TO SN-GLASS-CABINET) (NORTH TO SN-GLASS-PAINT)
 (ACTION SN-GLASS-WATCH-F)>

<OBJECT SN-DRAUGHT-GRILLE (IN SN-GLASS-WATCH) (DESC "Prüfgitter")
 (SYNONYM GITTER RAHMEN CLIPS PRÜFGITTER) (ADJECTIVE PRÜF ZUGLUFT)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION SN-DRAUGHT-GRILLE-F)>

<ROOM SN-GLASS-PAINT (IN ROOMS) (DESC "Bemalte Markierungen") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO SN-GLASS-WATCH) (EAST TO SN-GLASS-BRIDGE) (NE TO SN-GLASS-TURN)
 (LDESC "Die Leute, die den Boden bemalten, markierten die Höhe eines Gehstocks und bemalten dann eine zweite Reihe Markierungen für jemanden viel Kleineren. Südlich liegt der Zugluftgang, östlich der Steg, nordöstlich der ruhige Übergang.")>

<OBJECT SN-GLASS-PRINT (IN SN-GLASS-PAINT) (DESC "bemalte Linie")
 (SYNONYM MARKIERUNG LINIE FARBE STRICH BEMALTELINIE) (ADJECTIVE BEMALT NIEDER)
 (FLAGS NDESCBIT READBIT) (ACTION SN-GLASS-PRINT-F)>

<ROOM SN-GLASS-BRIDGE (IN ROOMS) (DESC "Filzsteg") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-GLASS-PAINT) (SOUTH TO SN-GLASS-CABINET) (NORTH TO SN-GLASS-TURN)
 (LDESC "Sogar die Schiene hat Filz darum gewickelt, die Naht unten genäht wo eine kleine Hand sie finden würde. Bemalte Markierungen liegen westlich, der Glockenschrank südlich und der ruhige Übergang nördlich.")>

<OBJECT SN-GLASS-HANDRAIL (IN SN-GLASS-BRIDGE) (DESC "Filzhandlauf")
 (SYNONYM HANDLAUF SCHIENE NAHT FILZHANDLAUF) (ADJECTIVE FILZ GEWICKELT)
 (FLAGS NDESCBIT) (ACTION SN-GLASS-HANDRAIL-F)>

<OBJECT SN-GLASS-WEDGE (IN SN-GLASS-BRIDGE) (DESC "Gummikeil")
 (SYNONYM KEIL UNTERLAGE STOPP GUMMIKEIL) (ADJECTIVE GUMMI SCHWARZ)
 (FLAGS TAKEBIT) (FDESC "Ein kleiner Gummikeil liegt am Ende des Handlaufs.") (ACTION SN-GLASS-WEDGE-F)>

<ROOM SN-GLASS-TURN (IN ROOMS) (DESC "Ruhiger Übergang") (FLAGS RLANDBIT ONBIT)
 (SW TO SN-GLASS-PAINT) (SOUTH TO SN-GLASS-BRIDGE)
 (NE TO SN-CHECKCOAT IF SN-WEDGE-SEATED ELSE "Das hohe Blatt kann über die Trittstufe zurückfliegen. Setze die untere Sicherheitskerbe, bevor du jemanden so führst.")
 (ACTION SN-GLASS-TURN-F)>

<OBJECT SN-GLASS-GATE (IN SN-GLASS-TURN) (DESC "Schwingtor")
 (SYNONYM TOR BLATT TÜR SCHWINGTOR) (ADJECTIVE SCHWING FEDERN HOCH)
 (FLAGS NDESCBIT DOORBIT) (ACTION SN-GLASS-GATE-F)>

<OBJECT SN-GLASS-NOTCH (IN SN-GLASS-TURN) (DESC "Sicherheitskerbe")
 (SYNONYM KERBE SCHLITZ VERTIEFUNG SICHERHEITSKERBE) (ADJECTIVE SICHERHEITS NIEDER)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION SN-GLASS-NOTCH-F)>

;"What today's timetable doesn't contain"

<ROOM SN-BOOTMARKS (IN ROOMS) (DESC "Oberer Rücklauf") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Trittstufenmatte fängt Schnee und den Abdruck deiner Sohle auf. Ungesendete Post liegt östlich, der alte Signalraum nördlich, die Ruhenische südlich.")
 (EAST TO SN-MAIL)
 (NORTH TO SN-CURRENT)
 (SOUTH TO SN-BED)>


<ROOM SN-MAIL (IN ROOMS) (DESC "Ungesendete Post") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Rückumschlag ist bei der Briefwaage eingeklemmt. Der obere Rücklauf liegt westlich, die Genehmigungs-Zweigstelle östlich und das Eisfenster nördlich.")
 (WEST TO SN-BOOTMARKS)
 (EAST TO SN-SLOT)
 (NORTH TO SN-RISERVIEW)>


<ROOM SN-SLOT (IN ROOMS) (DESC "Genehmigungs-Zweigstelle") (FLAGS RLANDBIT ONBIT)
 (LDESC "Es gibt frische weiße Farbe, wo ein Genehmigungsschlitz das Rückgabefenster ersetzt hat. Der Schlitz ist etwas zu breit für eine normale Fahrkarte geschnitten. Die ungesendete Post liegt westlich, der Glasfahrplan nördlich.")
 (WEST TO SN-MAIL)
 (NORTH TO SN-FILM)>

<OBJECT SN-SLOT-PROP (IN SN-SLOT) (DESC "Genehmigungsschlitz")
 (SYNONYM SCHLITZ GENEHMIGUNG FENSTER GENEHMIGUNGSSCHLITZ) (ADJECTIVE GENEHMIGUNGS)
 (FLAGS NDESCBIT) (ACTION SN-SLOT-PROP-F)>

<ROOM SN-FILM (IN ROOMS) (DESC "Glasfahrplan") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine durchscheinende Glasscheibe lehnt direkt an der Wand, an einer Ecke abgelöst. Du kannst einen Finger zwischen sie und das Papier bekommen. Die Genehmigungs-Zweigstelle liegt südlich, die alte Bahnsteigkerbe westlich.")
 (SOUTH TO SN-SLOT)
 (WEST TO SN-RIM)>

<OBJECT SN-FILM-PROP (IN SN-FILM) (DESC "Fahrplanglas")
 (SYNONYM GLAS FAHRPLAN PANEL FAHRPLANGLAS) (ADJECTIVE FAHRPLAN)
 (FLAGS NDESCBIT) (ACTION SN-FILM-PROP-F)>

<ROOM SN-RIM (IN ROOMS) (DESC "Alte Bahnsteigkerbe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein messingener Rand fasst den letzten Stein vor dem Schacht. Der Glasfahrplan liegt östlich, die Gegengewichtsprüfung nördlich und der alte Liegebereich im Nordosten.")
 (EAST TO SN-FILM)
 (NORTH TO SN-CHAINRISE)
 (NE TO SN-VIEW)>


<ROOM SN-CHAINRISE (IN ROOMS) (DESC "Gegengewichtsprüfung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Lose Kabelstränge hängen über einer stählernen Prüfbox. Ihre Kettengabel ist das einzige Teil, das sich unter deiner Hand bewegt. Die alte Bahnsteigkerbe liegt südlich, das Eisfenster östlich.")
 (SOUTH TO SN-RIM)
 (EAST TO SN-RISERVIEW)>


<ROOM SN-RISERVIEW (IN ROOMS) (DESC "Eisfenster") (FLAGS RLANDBIT ONBIT)
 (LDESC "Du stehst neben klarem Eis und einem Streifen polierten Bords. Eine leuchtende Kondensationslinse biegt die kleinsten Lichter zu Bögen. Die Gegengewichtsprüfung liegt westlich, der Überweisungspult nördlich. Die ungesendete Post liegt südlich.")
 (WEST TO SN-CHAINRISE)
 (NORTH TO SN-SLIPKEEPER)
 (SOUTH TO SN-MAIL)>


<ROOM SN-SLIPKEEPER (IN ROOMS) (DESC "Überweisungspult") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein schwerer Holzschuh stützt das Pult von der Wand ab. Ein Kohledrücker trägt eine zweite Rücksendequittung unter der ersten. Das Eisfenster liegt südlich, der Blick über den alten Liegebereich westlich. Die Warteplattform liegt östlich.")
 (SOUTH TO SN-RISERVIEW)
 (WEST TO SN-VIEW)
 (EAST TO SN-CHECKCOAT)>


<ROOM SN-VIEW (IN ROOMS) (DESC "Über dem alten Liegebereich") (FLAGS RLANDBIT ONBIT)
 (LDESC "Kein Zuggeräusch kommt aus dem Abstellgleis unter der Handlauftafel. Der Überweisungspult liegt östlich, der Signalraum westlich, die Warteplattform nördlich und die alte Bahnsteigkerbe südwestlich.")
 (EAST TO SN-SLIPKEEPER)
 (WEST TO SN-CURRENT)
 (NORTH TO SN-CHECKCOAT)
 (SW TO SN-RIM)>


;"Ordinary meltwater keeps its own time."
; Keep new exit destinations before their fixtures: the Zork I exit format stores room IDs in one byte.

<ROOM SN-CISTERN-LANDING (IN ROOMS) (DESC "Warmrohrabsatz") (FLAGS RLANDBIT ONBIT)
 (UP TO SN-DRAINPLUG) (NORTH TO SN-CISTERN-INLET) (EAST TO SN-CISTERN-MARKS)
 (LDESC "Eine dicke Kupfertrommel nimmt die unterste Sprosse der Leiter aus der Kälte. In der Nähe deines Schuhs neigt sich eine dünne Schiene in dieselbe Richtung wie das fließende Wasser. Die Leiter geht hoch zum Heizsumpf; der Zulaufgang liegt nördlich und die Zählhöhle östlich.")>

<ROOM SN-CISTERN-INLET (IN ROOMS) (DESC "Zulaufgang") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO SN-CISTERN-LANDING) (NORTH TO SN-CISTERN-LIP) (EAST TO SN-CISTERN-GAUGE)
 (ACTION SN-CISTERN-INLET-F)>

<ROOM SN-CISTERN-LIP (IN ROOMS) (DESC "Überlauflippe") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO SN-CISTERN-INLET) (EAST TO SN-CISTERN-NET-ROOM)
 (ACTION SN-CISTERN-LIP-F)>

<ROOM SN-CISTERN-MARKS (IN ROOMS) (DESC "Zählhöhle") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-CISTERN-LANDING) (NORTH TO SN-CISTERN-GAUGE) (EAST TO SN-CISTERN-BRIDGE)
 (LDESC "Der kleine Tunnel läuft hinter einem alten Zählschild entlang. Nur die Hälfte der Schrift zeigt zur Person, die sie erreichen kann. Der Absatz liegt westlich, die Messkehle nördlich und die Hautbrücke östlich.")>

<ROOM SN-CISTERN-GAUGE (IN ROOMS) (DESC "Messkehle") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-CISTERN-INLET) (SOUTH TO SN-CISTERN-MARKS) (EAST TO SN-CISTERN-STEPS) (NORTH TO SN-CISTERN-NET-ROOM)
 (LDESC "Ein Prüfhahn ragt aus einem runden braunen Ring an der Wand. Wer auch immer den Ring gezeichnet hat, hat seinen Boden offen gelassen. Der Zulaufgang liegt westlich, die Zählhöhle südlich, die Gezeitenstufen östlich und das Bergungsnetz nördlich.")>

<ROOM SN-CISTERN-BRIDGE (IN ROOMS) (DESC "Hautbrücke") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-CISTERN-MARKS) (NORTH TO SN-CISTERN-STEPS)
 (UP TO SN-SALT IF SN-CISTERN-DRAINED ELSE "Graues Wasser bedeckt den oberen Rand der Platte. Lass es, bis der Abfluss läuft.")
 (ACTION SN-CISTERN-BRIDGE-F)>

<ROOM SN-CISTERN-STEPS (IN ROOMS) (DESC "Gezeitenstufen") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-CISTERN-GAUGE) (SOUTH TO SN-CISTERN-BRIDGE) (NORTH TO SN-CISTERN-TRAP)
 (LDESC "Die Steinstufen gehen an einer Reihe Pflöcke vorbei. Der unterste Pflock wurde zweimal eingebunden, als ob jemand eine kleine Hand daran ziehen erwartet hatte. Die Messkehle liegt westlich, die Hautbrücke südlich und der Fallenraum nördlich.")>

<ROOM SN-CISTERN-NET-ROOM (IN ROOMS) (DESC "Bergungsnetz") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-CISTERN-LIP) (SOUTH TO SN-CISTERN-GAUGE) (EAST TO SN-CISTERN-TRAP)
 (ACTION SN-CISTERN-NET-ROOM-F)>

<ROOM SN-CISTERN-TRAP (IN ROOMS) (DESC "Fallenraum") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-CISTERN-NET-ROOM) (SOUTH TO SN-CISTERN-STEPS)
 (LDESC "Eine eiserne Abflussspindel zeigt zurück in den Hügel, statt nach unten. Daneben hält eine Gabelung im Bodenkanal das Heizwasser vom unteren Gang fern. Das Bergungsnetz liegt westlich und die Gezeitenstufen südlich.")>


;"The upper panes connect places that were never a train route."
<ROOM SN-GOODBYE-LANDING (IN ROOMS) (DESC "Manteltreppe") (FLAGS RLANDBIT ONBIT)
 (DOWN TO SN-WINDOW) (NORTH TO SN-GOODBYE-PASSAGE) (EAST TO SN-GOODBYE-SEAT)
 (LDESC "Ein Kinderhandschuh hängt an einem der beiden niedrigen Kleiderhaken. Der andere Haken wurde von einer Tasche blank gerieben. Drei Stufen gehen hinunter zum Spätschichtfenster. Der schmale Gummigang liegt nördlich; die Fenstersitze liegen östlich.")>

<ROOM SN-GOODBYE-PASSAGE (IN ROOMS) (DESC "Gummigang") (FLAGS RLANDBIT ONBIT)
 (SOUTH TO SN-GOODBYE-LANDING) (EAST TO SN-GOODBYE-GALLERY)
 (LDESC "Ein Streifen schwarzes Tritt ist neben der Wand festgedrückt. Darüber lässt ein Riss die Bahnsteigklingel durch, aber der Gummi nimmt deine Schritte aus ihrem Weg. Die Manteltreppe liegt südlich und die Galerie östlich.")>

<ROOM SN-GOODBYE-SEAT (IN ROOMS) (DESC "Fenstersitze") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-GOODBYE-LANDING) (NORTH TO SN-GOODBYE-GALLERY)
 (LDESC "Ein Klappsitz hängt auf halbem Weg zwischen dem hohen Sims und einer viel niedrigeren Scheibe. Ein kleiner Spiegel wurde unter den hohen Sims geklebt. Der Absatz liegt westlich und die Galerie nördlich.")>

<ROOM SN-GOODBYE-GALLERY (IN ROOMS) (DESC "Handballensgalerie") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-GOODBYE-PASSAGE) (SOUTH TO SN-GOODBYE-SEAT) (EAST TO SN-GOODBYE-PANE)
 (LDESC "Du kannst zwei Handballenabdrücke im Staub sehen, einen knapp über dem anderen. Niemand hat die ferne Hälfte ihrer Finger berührt. Westlich liegt der Gummigang, südlich die Sitze und östlich die geteilte Scheibe.")>

<ROOM SN-GOODBYE-PANE (IN ROOMS) (DESC "Geteilte Scheibe") (FLAGS RLANDBIT ONBIT)
 (WEST TO SN-GOODBYE-GALLERY) (DOWN TO SN-CURRENT)
 (ACTION SN-GOODBYE-PANE-F)>

<OBJECT SN-CISTERN-DRUM (IN SN-CISTERN-LANDING) (DESC "warme Trommel")
 (SYNONYM TROMMEL ROHR SPROSSE WARMTROMMEL) (ADJECTIVE WARM KUPFER)
 (FLAGS NDESCBIT) (ACTION SN-CISTERN-DRUM-F)>

<OBJECT SN-CISTERN-EDDY (IN SN-CISTERN-INLET) (DESC "Zulaufsog")
 (SYNONYM SOG STRÖMUNG WASSER SCHAUM ZULAUFSOG) (ADJECTIVE ZULAUF LANGSAM)
 (FLAGS NDESCBIT) (ACTION SN-CISTERN-EDDY-F)>

<OBJECT SN-CISTERN-FLOAT (IN SN-CISTERN-INLET) (DESC "Birkenschwimmer")
 (SYNONYM SCHWIMMER SPULE SCHLÜSSEL GABEL BIRKENSCHWIMMER) (ADJECTIVE BIRKE MESSING ABFLUSS GABEL)
 (FLAGS NDESCBIT TAKEBIT TRYTAKEBIT) (ACTION SN-CISTERN-FLOAT-F)>

<OBJECT SN-CISTERN-SCREEN (IN SN-CISTERN-LIP) (DESC "Überlaufsieb")
 (SYNONYM SIEB STÄBE NETZ ÜBERLAUFSIEB) (ADJECTIVE ÜBERLAUF FEST)
 (FLAGS NDESCBIT) (ACTION SN-CISTERN-SCREEN-F)>

<OBJECT SN-CISTERN-TALLY (IN SN-CISTERN-MARKS) (DESC "Zählschild")
 (SYNONYM SCHILD PLATTE HINWEIS ZÄHLSCHILD) (ADJECTIVE ZÄHL ALT)
 (FLAGS NDESCBIT READBIT) (ACTION SN-CISTERN-TALLY-F)>

<OBJECT SN-CISTERN-PETCOCK (IN SN-CISTERN-GAUGE) (DESC "Prüfhahn")
 (SYNONYM HAHN ABSPERRHAHN VENTIL RING PRÜFHAHN) (ADJECTIVE PRÜF MESS)
 (FLAGS NDESCBIT TURNBIT) (ACTION SN-CISTERN-PETCOCK-F)>

<OBJECT SN-CISTERN-BOARD (IN SN-CISTERN-BRIDGE) (DESC "obere Platte")
 (SYNONYM PLATTE BRETT TRITTFLÄCHE OBERE) (ADJECTIVE OBER TRITT)
 (FLAGS NDESCBIT) (ACTION SN-CISTERN-BOARD-F)>

<OBJECT SN-CISTERN-PEGS (IN SN-CISTERN-STEPS) (DESC "Höhenpflöcke")
 (SYNONYM PFLÖCKE MARKIERUNGEN KNOTEN HÖHENPFLÖCKE) (ADJECTIVE HÖHEN WASSER)
 (FLAGS NDESCBIT PLURALBIT) (ACTION SN-CISTERN-PEGS-F)>

<OBJECT SN-CISTERN-NET (IN SN-CISTERN-NET-ROOM) (DESC "gebogenes Weidennetz")
 (SYNONYM NETZ TASCHE WEIDE WEIDENNETZ) (ADJECTIVE GEBOGEN WEIDEN)
 (FLAGS NDESCBIT CONTBIT OPENBIT SEARCHBIT) (ACTION SN-CISTERN-NET-F)>

<OBJECT SN-CISTERN-SPINDLE (IN SN-CISTERN-TRAP) (DESC "Abflussspindel")
 (SYNONYM SPINDEL ABFLUSS STECKDOSE ABFLUSSSPINDEL) (ADJECTIVE ABFLUSS EISEN)
 (FLAGS NDESCBIT TURNBIT) (ACTION SN-CISTERN-SPINDLE-F)>

<OBJECT SN-CISTERN-CHANNEL (IN SN-CISTERN-TRAP) (DESC "gegabelter Kanal")
 (SYNONYM KANAL RINNE GEGABELTER) (ADJECTIVE GEGABELT BODEN)
 (FLAGS NDESCBIT) (ACTION SN-CISTERN-CHANNEL-F)>

;"The walk's fittings follow every exit destination in the byte-addressed map."
<OBJECT SN-GOODBYE-MITTEN (IN SN-GOODBYE-LANDING) (DESC "abgetragener Handschuh")
 (SYNONYM HANDSCHUH HAKEN HAKEN FÄUSTLING) (ADJECTIVE ABGETRAGEN MANTEL)
 (FLAGS NDESCBIT) (ACTION SN-GOODBYE-MITTEN-F)>

<OBJECT SN-GOODBYE-TREAD (IN SN-GOODBYE-PASSAGE) (DESC "Gummitritt")
 (SYNONYM TRITT STREIFEN GUMMI GUMMITRITT) (ADJECTIVE GUMMI SCHWARZ)
 (FLAGS NDESCBIT) (ACTION SN-GOODBYE-TREAD-F)>

<OBJECT SN-GOODBYE-CHAIR (IN SN-GOODBYE-SEAT) (DESC "Klappsitz")
 (SYNONYM SITZ SIMS SPIEGEL KLAPPSITZ) (ADJECTIVE KLAPP HOCH)
 (FLAGS NDESCBIT VEHBIT) (ACTION SN-GOODBYE-CHAIR-F)>

<OBJECT SN-GOODBYE-PALMS (IN SN-GOODBYE-GALLERY) (DESC "Handballenabdrücke")
 (SYNONYM ABDRÜCKE ABDRUCK HANDBALLEN HANDBALLENABDRÜCKE ABDRÜCKE) (ADJECTIVE HANDBALLEN KLEIN)
 (FLAGS NDESCBIT PLURALBIT) (ACTION SN-GOODBYE-PALMS-F)>

<OBJECT SN-GOODBYE-SASH (IN SN-GOODBYE-PANE) (DESC "unteres Schiebladen")
 (SYNONYM SCHIEBLADEN SCHEIBE GLAS FENSTER UNTERSCHIEBLADEN) (ADJECTIVE UNTER GETEILT)
 (FLAGS NDESCBIT DOORBIT) (ACTION SN-GOODBYE-SASH-F)>

<OBJECT SN-GOODBYE-CARD (IN SN-GOODBYE-PANE) (DESC "Abschiedskarte")
 (SYNONYM ABSCHIED LEBEWOHL KARTE ABSCHIEDSKARTE) (ADJECTIVE KLEIN ABSCHIEDS)
 (FLAGS NDESCBIT READBIT) (ACTION SN-GOODBYE-CARD-F)>

<OBJECT SN-GOODBYE-NELLA (IN SN-GOODBYE-PANE) (DESC "Nella")
 (SYNONYM NELLA FAHRER VALE) (ADJECTIVE NELLA ABLÖSE)
 (FLAGS ACTORBIT INVISIBLE) (DESCFCN SN-NELLA-PANE-DESC) (ACTION SN-GOODBYE-NELLA-F)>

;"These station fittings are paired with their rooms by IN. Moving the
  ordinary fixtures below the rooms keeps every exit target at or below 255."
<OBJECT SN-BOOTMARKS-PROP (IN SN-BOOTMARKS) (DESC "Trittmatte")
 (SYNONYM MATTE SCHUHFUSSMATTE TRITT TRITTMATTE) (ADJECTIVE TRITT)
 (FLAGS NDESCBIT READBIT) (ACTION SN-BOOTMARKS-PROP-F)>

<OBJECT SN-MAIL-PROP (IN SN-MAIL) (DESC "Rückumschlag")
 (SYNONYM UMSCHLAG POST BRIEF RÜCKUMSCHLAG) (ADJECTIVE RÜCK)
 (FLAGS NDESCBIT) (ACTION SN-MAIL-PROP-F)>

<OBJECT SN-RIM-PROP (IN SN-RIM) (DESC "Kantenrand")
 (SYNONYM RAND KANTE KANTENRAND) (ADJECTIVE KANTE)
 (FLAGS NDESCBIT) (ACTION SN-RIM-PROP-F)>

<OBJECT SN-CHAINRISE-PROP (IN SN-CHAINRISE) (DESC "Kettengabel")
 (SYNONYM GABEL KETTE JOCH KETTENGABEL) (ADJECTIVE KETTE)
 (FLAGS NDESCBIT) (ACTION SN-CHAINRISE-PROP-F)>

<OBJECT SN-RISERVIEW-PROP (IN SN-RISERVIEW) (DESC "Kondensationslinse")
 (SYNONYM LINSE GLAS KONDENSATIONSLINSE) (ADJECTIVE KONDENSATION)
 (FLAGS NDESCBIT) (ACTION SN-RISERVIEW-PROP-F)>

<OBJECT SN-SLIPKEEPER-PROP (IN SN-SLIPKEEPER) (DESC "Kohledrücker")
 (SYNONYM DRÜCKER KOHLE QUITTUNG KOHLEDRÜCKER) (ADJECTIVE KOHLE)
 (FLAGS NDESCBIT) (ACTION SN-SLIPKEEPER-PROP-F)>

<OBJECT SN-VIEW-PROP (IN SN-VIEW) (DESC "Handlauftafel")
 (SYNONYM TAFEL HINWEIS PLATTE HANDLAUFTAFEL) (ADJECTIVE HANDLAUF)
 (FLAGS NDESCBIT READBIT) (ACTION SN-VIEW-PROP-F)>

<OBJECT SN-GOODBYE-BAG (IN SN-GOODBYE-PANE) (DESC "Schultasche")
 (SYNONYM TASCHE SCHULTASCHE SCHNALLE REISSVERSCHLUSS) (ADJECTIVE SCHUL LOSE)
 (FLAGS NDESCBIT INVISIBLE) (ACTION SN-GOODBYE-BAG-F)>

;"These late declarations are ordinary nouns, not byte-packed exit/global IDs."
<OBJECT SN-BOGIE-FRAME (IN SN-BOGIE) (DESC "Güterdrehgestell")
 (SYNONYM DREHGESTELL WAGEN RAHMEN SCHALE GÜTERDREHGESTELL) (ADJECTIVE GÜTER LEER)
 (FLAGS NDESCBIT CONTBIT OPENBIT) (CAPACITY 3)
 (ACTION SN-BOGIE-FRAME-F) (CONTFCN SN-BOGIE-CONT-F)>

<OBJECT SN-BOGIE-DRAWBAR (IN SN-BOGIE) (DESC "hängende Deichsel")
 (SYNONYM DEICHSEL STANGE KLINKE HÄNGENDEDEICHSEL) (ADJECTIVE HÄNGEND EISEN)
 (FLAGS CONTBIT OPENBIT SURFACEBIT) (DESCFCN SN-DRAWBAR-DESC) (ACTION SN-BOGIE-DRAWBAR-F)>

<OBJECT SN-BOGIE-TWILL (IN SN-BOGIE-FRAME) (DESC "Streifen blauer Köper")
 (SYNONYM KÖPER STREIFEN TUCH STOFF BLAUKÖPER) (ADJECTIVE BLAU ERSATZ)
 (FLAGS TAKEBIT) (SIZE 1) (ACTION SN-BOGIE-TWILL-F)>
