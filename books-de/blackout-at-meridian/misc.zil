;"Spielstart, Status und gemeinsame Hilfsfunktionen."

<ROUTINE MD-STRAP-TAUT? () <IN? ,MD-RESCUE-STRAP ,RAILS>>

<ROUTINE MD-DRONE-WATCHING-WALL? ()
 <AND <EQUAL? ,HERE ,RELAY> ,MD-LAMP-AIMED <NOT ,DISABLED>>>

;"What an English reader's world needs besides words: room lists run together
  and the way to each room is a compass word."
<ROUTINE SETUP-ROOM-LISTS () <SETG COMPACT-ROOM-LISTS T>>

<ROUTINE WALK-TO-BRIDGE ()
 <DO-WALK ,P?WEST>>

<ROUTINE WALK-TO-RELAY () <DO-WALK ,P?EAST>>

<ROUTINE MSG-OPENING ()
 <TELL "Dein Funk knistert. »Die Stadt liegt im Dunkeln. Hol die Passagiere raus.«" CR CR>
 <TELL D ,HERE CR>>

<ROUTINE MSG-USE ()
 <TELL "Was genau hast du damit vor?" CR>>

<ROUTINE MSG-LOSS-RELAY ()
 <TELL "Der Drohnenstrahl drückt dich zu Boden. Das Rettungsteam zieht dich in den Regen hinaus, und hinter dir hält die Drohne weiterhin Wacht über die dunkle Stadt.">>

<ROUTINE MSG-LOSS-BRIDGE ()
 <TELL "Dein Griff versagt und du fällst gegen die Schienen. Das Team zieht die Passagiere ohne dich herunter und trägt dich in ihrem Netz von der Brücke.">>

<ROUTINE MSG-LOSS-ENDING ()
 <TELL " Meridian wird heute Nacht einen anderen Helden brauchen." CR CR "DAS ENDE: AUS DEM STURM GETRAGEN" CR CR>>

<ROUTINE MSG-LEAP-BRIDGE ()
 <TELL "Du schaust auf den Fluss hinunter und verwirfst den Gedanken. Die Passagiere brauchen dich hier oben." CR>>

<ROUTINE MSG-LEAP-IDLE ()
 <TELL "Du wippst auf den Absätzen, bereit für alles." CR>>

<ROUTINE MSG-BRIDGE-SPAN-BRIDGE ()
 <TELL "Eine alte Stahlbrücke mit Straßenbahnschienen in der Mitte, die über den Fluss zur Relaisstation führen." CR>>

<ROUTINE MSG-BRIDGE-SPAN-EXAMINE ()
 <TELL "Durch die Tür führt die Brücke westwärts in den Regen." CR>>

<ROUTINE MSG-BRIDGE-SPAN-THROUGH ()
 <TELL "Du stehst gerade darauf." CR>>

<ROUTINE SCENE-REACTION ()
 <COND (,PRSI <RFALSE>)
       (<AND <EQUAL? ,HERE ,BRIDGE> <EQUAL? ,PRSO ,TRAM> <VERB? KNOCK>>
        <COND (,RESCUED <TELL "Du klopfst einmal. Die leere Straßenbahn antwortet wie eine riesige Blechtrommel." CR>)
              (T <SETG MD-BOY-TAPPED T> <TELL "Ein Kind im gelben Mantel klopft zweimal zurück. Dann legt ein Erwachsener eine beruhigende Hand auf seine Schulter." CR>)>)
       (<AND <EQUAL? ,PRSO ,SUPPLIES> <VERB? SMELL>>
        <TELL "Das Behältnis riecht nach Desinfektionsmittel und nassem Beton. Das ist keine Verbesserung gegenüber beiden." CR>)>>

<ROUTINE GO ()
 <V-VERSION> <CRLF> <SETUP-ROOM-LISTS>
 <SETG HERE ,BRIDGE> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <BRIDGE-F ,M-ENTER>
 <MSG-OPENING> <V-LOOK>
 <MAIN-LOOP> <AGAIN>>

<ROUTINE MD-OPTIONAL-HINT ()
 <COND (<EQUAL? ,HERE ,MD-INSPECTION-CRADLE> <MD-CRADLE-HINT>)
       (<EQUAL? ,HERE ,MD-SORTING-LOFT> <MD-SORTING-HINT>)
       (<EQUAL? ,HERE ,MD-BELL-BENCH ,MD-COMMON-LANDING> <MD-REHEARSAL-HINT>)
       (<EQUAL? ,HERE ,MD-TURN-ARCH> <MD-TURN-ARCH-HINT>)
       (<EQUAL? ,HERE ,MD-HANDOVER-PORCH ,MD-HANDWHEEL-ARCH> <MD-HANDWHEEL-HINT>)>>

<ROUTINE V-MD-SHOW-TO ()
 <PERFORM ,V?MD-SHOW ,PRSI ,PRSO>
 <RTRUE>>

<ROUTINE MD-CRADLE-HINT ()
 <COND (<NOT <0? ,MD-CAGE-PHASE>>
        <SHOW-HINT 60 "Die Inspektionskabine ist zwischen den Schwellen."
          "Salma beobachtet den Spalt."
          "Solange die Kabine fährt, bleibt der Griff im Schlitz."
          "Erst wenn die Kabine bündig mit der Schwelle steht, hebt die Feder den Griff an.">)
       (<IN? ,MD-CHALK-TUBE ,MD-HOIST-NET>
        <SHOW-HINT 61 "Das Kreiderohr ist nicht in den Fluss gefallen."
          "Das Sicherheitsnetz hängt in Reichweite."
          "Der Deckel des Rohrs hat sich im Netz verfangen."
          "Ein Knoten hält den Deckel fest. Das Rohr ragt aus dem Netz.">)
       (<OR <HELD? ,MD-CHALK-TUBE> ,MD-CAGE-HIGH>
        <SHOW-HINT 62 "Salma braucht eine Markierung auf der Oberseite des Balkens."
          "An der oberen Schwelle siehst du die Unterseite. Die Prüfbank steht auf der Versorgungsebene."
          "Der Rückweg führt nach Norden durch die Relaisstation. Die Mannschaft auf den Höhen gibt die Treppe zur Versorgungsebene frei."
          "Das Kreiderohr hat eine flache Seite, die auf einer Werkbank aufliegt.">)
       (<NOT <IN? ,MD-CAGE-PIN ,MD-CAGE-KEEPER>>
        <SHOW-HINT 63 "Im Messing ist eine Warnung eingeprägt."
          "Zwischen den beiden Ösen der Sicherung ist ein Spalt."
          "Die Sicherung kann im Bogen unter dem Träger aufschwingen."
          "Zwei blanke Stellen am Stift liegen genau so weit auseinander wie die Ösen.">)
       (T <SHOW-HINT 64 "Die Messingsicherung hält die Schale zu."
          "Der Fahrgriff steht aus der Führung hervor."
          "Die Feder hält den Griff so, dass deine Finger darunterpassen."
          "Ein Pfeil zeigt entlang des Schlitzes. Die Kabine ist bereit, zur anderen Schwelle zu fahren.">)>>


<ROUTINE MD-SORTING-HINT ()
 <COND (<IN? ,MD-COAT-CLAIM ,MD-RETURN-CLIPS>
        <SHOW-HINT 65 "Das Mädchen sieht den Schein mit dem roten Knopf."
          "Die Rückgabeklammern hängen zur Schlange hin."
          "Jude und das Mädchen können den Schein lesen."
          "Am leeren Haken bleibt der blaue Faden, bis das Mädchen den Mantel abholt.">)
       (,MD-CLAIM-DRY
        <SHOW-HINT 66 "Auf dem trockenen Schein steht, wer welchen Mantel sucht."
          "Von Judes Seite der Luke aus sieht die Schlange den Schein nicht."
          "In den Rückgabeklammern bleibt genug vom Papier sichtbar, um es von beiden Seiten zu lesen."
          "Die letzte Federklammer ist frei und lässt sich von beiden Seiten der Luke sehen.">)
       (<HELD? ,MD-COAT-CLAIM>
        <SHOW-HINT 67 "Auf dem feuchten Schein sind Tintenspuren."
          "Beim Abtupfen bleibt die Schrift erhalten."
          "Dein trockener Ärmel kann etwas Wasser aufnehmen."
          "In der trockenen Ecke sind schon die ersten Buchstaben zu erkennen.">)
       (T <SHOW-HINT 68 "Jude hat einen Mantel, den niemand abholen kann."
          "Ein nasser Ärmel tropft auf die Dielen."
          "Der blaue Schein klebt an einem Brett."
          "Eine Ecke des blauen Papiers hat sich schon vom Brett gelöst.">)>>


<ROUTINE MD-REHEARSAL-HINT ()
 <COND (<AND <IN? ,MD-PRACTICE-BELL ,MD-REHEARSAL-HOOK>
             <IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>>
        <SHOW-HINT 69 "Mina erreicht die leise Glocke."
          "Sie hat den Ton am Vorhang gehört."
          "Die Glocke bleibt am Haken, bis die Klinik sie braucht."
          "Mina findet den niedrigen Haken auch im Dunkeln mit der Hand.">)
       (<NOT <IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>>
        <SHOW-HINT 70 "Mina muss nach dem Glockenton noch ihre Schritte hören."
          "Der scharfe Ton entsteht am blanken Rand."
          "Edda hat da Filz angebracht, wo am Schraubstock Metall auf Metall trifft."
          "Die Rille am Glockenrand hat die Form des Filzhalbmonds.">)
       (<NOT <EQUAL? ,HERE ,MD-COMMON-LANDING>>
        <SHOW-HINT 71 "Mina wartet am Probenvorhang."
          "Eine gedämpfte Glocke hört sie von der Werkstatt aus kaum."
          "Von der Glockenbank führt eine Rampe nach Norden."
          "Auf dem Podest dämpft der Vorhang das Echo. Dort wartet Mina.">)
       (<NOT ,MD-PRACTICE-HEARD>
        <SHOW-HINT 72 "Mina wartet darauf, den Ton zu hören."
          "Der Vorhang hält das Echo ab."
          "Der Filz lässt dem Klöppel Platz."
          "An einem einzelnen Glockenton hört Mina, ob ihre Schritte danach noch zu hören sind.">)
       (T <SHOW-HINT 73 "Nach dem Ton hört Mina ihre Schritte."
          "Mina erreicht den niedrigen Haken."
          "Sie hält beide Hände hin."
          "Am Haken neben dem Geländer ist Platz für den Glockengriff und Minas Finger.">)>>


<ROUTINE MD-TURN-ARCH-HINT ()
 <COND (,MD-LOW-WALK-OPEN
        <SHOW-HINT 74 "Nabil hat die niedrige Stufe geprüft."
          "Das festgebundene Tor steht für die Leute offen, die an Land kommen."
          "Der überdachte Weg zum Gezeitengang ist ein eigener Durchgang."
          "Der Wimpel zeigt den Leuten auf dem Wasser immer noch die Stufe.">)
       (<IN? ,MD-RIVER-PENNANT ,MD-SIGNAL-ARM>
        <SHOW-HINT 75 "Das weiße Tuch ist über dem Pfeilerstein zu sehen."
          "Nabil hat es bemerkt. Er muss die Stufe prüfen."
          "Das Tor bleibt verriegelt, solange die Stufe überspült wird und Nabil sie prüft."
          "Nabil braucht Zeit, um die Stufe zu belasten, solange der Wimpel oben hängt.">)
       (<HELD? ,MD-RIVER-PENNANT>
        <SHOW-HINT 76 "Das weiße Tuch hebt sich über dem Wasser ab."
          "Der Wimpel hat eine Schlaufe, der Ausleger einen Schlitz."
          "Nabil sieht das Ende des Auslegers über dem Pfeilerstein."
          "Der Schlitz ist genau auf der Breite der nassen Schlaufe blank gerieben.">)
       (T <SHOW-HINT 77 "Nabil beobachtet den oberen Rand des Pfeilersteins."
          "Am Ausleger ist Platz für die Schlaufe eines Fährwimpels."
          "Die Fährleute ließen ihre alten Signale in den Räumen am Gezeitengang."
          "Der alte Lesesaal war lange der letzte trockene Platz für die Fährflaggen.">)>>


<ROUTINE MD-HANDWHEEL-HINT ()
 <COND (,MD-UNDERBRIDGE-OPEN
        <SHOW-HINT 78 "Der Sperrbalken der Diensttür ist oben eingerastet."
          "Die Mannschaft kann Leute von der Flusstreppe herüberführen."
          "Der Weg zur Brücke führt über den Übergabeplatz."
          "Von der Diensttreppe hörst du die Mannschaft. Die Passagiere werden unter der Brücke am Übergabeplatz übernommen.">)
       (<EQUAL? ,HERE ,MD-HANDOVER-PORCH>
        <SHOW-HINT 79 "Die Mannschaft hat auf der Übergabetafel eine Nachricht hinterlassen."
          "Sie wartet am anderen Ende des Handradbogens auf der Diensttreppe."
          "Das fehlende Handrad liegt bei der Rettungsausrüstung."
          "Unter der Passagierliste auf der Tafel steht die Nachricht der Mannschaft.">)
       (<IN? ,MD-ESCAPE-WHEEL ,MD-DOOR-STEM>
        <COND (,MD-RELAY
               <SHOW-HINT 80 "Das Handrad sitzt auf dem Vierkantdorn."
                 "Mit dem Handrad hast du einen Griff für das Gestänge."
                 "Hinter dem Dorn verbindet eine Kurbel die Achse mit dem Sperrbalken."
                 "Die Speichen geben dir Hebelkraft. Über dem Balken ist Platz für die obere Rastung.">)
              (T <SHOW-HINT 81 "Der Balken bewegt sich bis zur Sicherung."
                   "Die Relaismannschaft hat die Diensttreppe noch nicht freigegeben."
                   "Die Freigabeleuchte bleibt dunkel."
                   "Die Relaisstation liegt östlich der Brücke. Ihre Mannschaft gibt die Sicherung frei.">)>)
       (<HELD? ,MD-ESCAPE-WHEEL>
        <SHOW-HINT 82 "Das rote Handrad hat eine Vierkantaufnahme."
          "Der Dorn an der Tür hat vier flache Seiten."
          "Mit den Fingern findest du an den flachen Seiten keinen Halt."
          "Die vier blanken Flächen in der Aufnahme passen zum Vierkantdorn.">)
       (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
        <COND (<FSET? ,MD-COT-BRAKE ,OPENBIT>
               <SHOW-HINT 83 "Das Bremspedal ist vom Rad abgehoben."
                 "Die Rollen stehen in Rillen in den Dielen."
                 "Die Rillen führen von der Geräteluke weg."
                 "Ohne den Druck des Pedals können die Rollen in den Rillen laufen.">)
              (T <SHOW-HINT 84 "Eine rote Speiche ist unter der Rettungstrage zu sehen."
                   "Die Fußbremse hält die Trage fest."
                   "An der vorderen Kante des Pedals ist Platz für eine Schuhspitze."
                   "Nur der Klotz unter dem Pedal drückt gegen die Rolle.">)>)
       (T <SHOW-HINT 85 "Die Rettungstrage gibt die Luke frei."
          "Das Handrad liegt in der Vertiefung."
          "Die roten Speichen sind in Reichweite."
          "Das Fach ist so flach, dass der Radkranz auf Höhe der Dielen liegt.">)>>
