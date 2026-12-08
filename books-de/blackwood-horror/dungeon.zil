<DIRECTIONS NORTH EAST WEST SOUTH NE NW SE SW UP DOWN IN OUT LAND>
<VERSION ZIP>

; === GLOBALE FLAGS ===

<GLOBAL VALVE-TURNED-FLAG <>>
<GLOBAL STEAM-DOOR-OPEN <>>
<GLOBAL LANTERN-LIT-FLAG <>>
<GLOBAL CHAPEL-UNLOCKED <>>
<GLOBAL DRAWER-UNLOCKED <>>
<GLOBAL SAFE-UNLOCKED <>>
<GLOBAL CHAINS-CUT-FLAG <>>
<GLOBAL GAME-WON <>>
<GLOBAL PATIENT-STATE 0> ;"0=abwesend, 1=aufmerksam, 2=zuckend, 3=befreit"
<GLOBAL PATIENT-LORE 0> ;"Zähler für entdeckte Hinweise und erstmalige Themen"
<GLOBAL PATIENT-FILE-LORE <>>
<GLOBAL WALL-SCRATCHES-LORE <>>
<GLOBAL STRAITJACKET-LORE <>>
<GLOBAL BOILER-LIT <>>
<GLOBAL BOILER-HEAT 0>
<GLOBAL CABINET-THAWED <>>
<GLOBAL HINT-KEY 0>
<GLOBAL HINT-LEVEL 0>
<GLOBAL SCORE-MAX 68>
<GLOBAL RANKINGS
    <LTABLE "Verwirrter Patient"
         "Neugieriger Insasse"
         "Erkundiger der Anstalt"
         "Überlebender des Sanatoriums">>
<GLOBAL WHISPER-TABLE
    <LTABLE 0
        "Eine Stimme, kaum hörbar, krächzt: »hilf... mir...«"
        "Du hörst deinen Namen flüstern -- unmöglich, du hast niemandem gesagt, dass du kommst."
        "Eine Kinderstimme flüstert etwas in einer Sprache, die du nicht kennst."
        "Die Wände scheinen ein einziges Wort zu atmen: »lauf.«">>

; === RÄUME ===

<ROOM SANITARIUM-GATE
 (SOUTH TO BH-TICKET-LODGE)
      (IN ROOMS)
      (DESC "Tor des Sanatoriums")
      (LDESC "Eine Messingtafel hängt schief an den verrosteten Toren des Blackwood-Sanatoriums. Krähen drängen sich lautlos auf der abgestorbenen Eiche. Kies führt unter den schwarzen Fenstern des Gebäudes nach Norden. Der Dienstweg verläuft südlich zu einem Kassenhäuschen.")
      (NORTH TO SANITARIUM-ENTRANCE)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL SANITARIUM-BUILDING DEAD-OAK-TREE)>

<ROOM SANITARIUM-ENTRANCE
      (IN ROOMS)
      (DESC "Eingangshalle")
      (LDESC "Schwarzer Schimmel kriecht die halb eingestürzte Treppe hinauf. Puderstaub zeigt nur deine eigenen Fußabdrücke. Der Empfang liegt westlich, die Station östlich. Eine Tür hängt schief im Norden. Eine schmale Treppe führt hinunter in den Keller, und das Tor liegt zurück im Süden.")
      (SOUTH TO SANITARIUM-GATE)
      (WEST TO RECEPTION-ROOM)
      (NORTH TO OPERATING-THEATER)
      (EAST TO PATIENT-WARD)
      (DOWN TO BASEMENT-STAIRS)
      (UP "Die prächtige Treppe endet an einem eingestürzten Treppenabsatz. Kein Weg nach oben.")
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL SANITARIUM-BUILDING DEAD-OAK-TREE)>

<ROOM RECEPTION-ROOM
      (IN ROOMS)
      (DESC "Empfangszimmer")
      (ACTION RECEPTION-ROOM-FCN)
      (EAST TO SANITARIUM-ENTRANCE)
      (NORTH TO RECORDS-ANNEX)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL FILING-CABINETS)>

<ROOM OPERATING-THEATER
      (IN ROOMS)
      (DESC "Operationssaal")
      (ACTION OPERATING-THEATER-FCN)
      (SOUTH TO SANITARIUM-ENTRANCE)
      (NORTH TO READING-ROOM)
      (FLAGS RLANDBIT ONBIT)>

<ROOM PATIENT-WARD
      (IN ROOMS)
      (DESC "Patientenstation")
      (ACTION PATIENT-WARD-FCN)
      (EAST TO BH-VISIT-APRON)
      (WEST TO SANITARIUM-ENTRANCE)
      (NORTH TO MORGUE IF CHAINS-CUT-FLAG ELSE "Die schwere Tür am anderen Ende ist noch immer mit Ketten verschlossen.")
      (FLAGS RLANDBIT ONBIT)>

<ROOM MORGUE
      (IN ROOMS)
      (DESC "Leichenhalle")
      (ACTION MORGUE-FCN)
      (SOUTH TO PATIENT-WARD)
      (FLAGS RLANDBIT ONBIT)
      (VALUE 10)>

<ROOM BASEMENT-STAIRS
      (IN ROOMS)
      (DESC "Kellertreppe")
      (LDESC "Wasser tropft auf die schmale Steintreppe. Die Eingangshalle liegt oben, und jede Stufe hinunter zum Kellerflur ist kälter als die vorherige.")
      (UP TO SANITARIUM-ENTRANCE)
      (DOWN TO BASEMENT-CORRIDOR)
      (FLAGS RLANDBIT ONBIT)>

<ROOM BASEMENT-CORRIDOR
      (IN ROOMS)
      (DESC "Kellerflur")
      (ACTION BASEMENT-CORRIDOR-FCN)
      (UP TO BASEMENT-STAIRS)
      (EAST TO BOILER-ROOM)
      (WEST TO STORAGE-ROOM)
      (NORTH PER FLOODED-PASSAGE)
      (FLAGS RLANDBIT ONBIT)>

<ROOM BOILER-ROOM
      (IN ROOMS)
      (DESC "Heizungskeller")
      (ACTION BOILER-ROOM-FCN)
      (WEST TO BASEMENT-CORRIDOR)
      (FLAGS RLANDBIT ONBIT)>

<ROOM STORAGE-ROOM
      (IN ROOMS)
      (DESC "Lagerraum")
      (ACTION STORAGE-ROOM-FCN)
      (EAST TO BASEMENT-CORRIDOR)
      (FLAGS RLANDBIT ONBIT)>

<ROOM FLOODING-CHAMBER
      (IN ROOMS)
      (DESC "Überflutete Kammer")
      (ACTION FLOODING-CHAMBER-FCN)
      (SOUTH TO BASEMENT-CORRIDOR)
      (NORTH TO ISOLATION-WARD)
      (EAST TO HYDROTHERAPY-ROOM IF STEAM-DOOR-OPEN ELSE "Die Metalltür im Osten ist durch Korrosion fest verschlossen.")
      (FLAGS RLANDBIT)>

<ROOM HYDROTHERAPY-ROOM
      (IN ROOMS)
      (DESC "Hydrotherapieraum")
      (ACTION HYDROTHERAPY-ROOM-FCN)
      (WEST TO FLOODING-CHAMBER)
      (EAST TO LINEN-LANDING)
      (FLAGS RLANDBIT)>

<ROOM ISOLATION-WARD
      (IN ROOMS)
      (DESC "Isolierstation")
      (LDESC "Fingernagel-Kratzer bedecken die Wände zwischen den vergitterten Zellentüren. Der Flur riecht nördlich Richtung Theater nach Verbranntem. Die überflutete Kammer liegt südlich.")
      (SOUTH TO FLOODING-CHAMBER)
      (NORTH TO ELECTROSHOCK-THEATER)
      (FLAGS RLANDBIT)
      (VALUE 5)>

<ROOM ELECTROSHOCK-THEATER
      (IN ROOMS)
      (DESC "Elektroschocksaal")
      (LDESC "Ein Metallstuhl steht vor einer Bank von Elektroden im verkohlten Saal. Steintreppen führen östlich zur Beobachtungsgalerie. Eine schwere Tür steht westlich zur Polsterzelle offen. Die Station liegt zurück im Süden.")
      (SOUTH TO ISOLATION-WARD)
      (EAST TO OBSERVATION-DECK)
      (WEST TO PADDED-CELL)
      (FLAGS RLANDBIT)
      (VALUE 8)>

<ROOM PADDED-CELL
      (IN ROOMS)
      (DESC "Polsterzelle")
      (LDESC "Schrift schimmert durch Risse in der Wandpolsterung. Die schwere Tür im Osten ist der einzige Weg zurück zum Elektroschocksaal.")
      (EAST TO ELECTROSHOCK-THEATER)
      (FLAGS RLANDBIT)
      (VALUE 5)>

<ROOM OBSERVATION-DECK
 (UP TO BH-EXAMINATION-ANNEX)
      (IN ROOMS)
      (DESC "Beobachtungsraum")
      (LDESC "Ein schmaler Schreibtisch steht unter dem Einwegspiegel. Steintreppen führen westlich hinunter, eine Tür führt nördlich in den Verwaltungsflügel, und eine Leiter steigt zum Untersuchungsanbau hinauf.")
      (WEST PER UNLIT-STAIRWAY)
      (NORTH TO ADMINISTRATIVE-WING)
      (FLAGS RLANDBIT ONBIT)>

<ROOM ADMINISTRATIVE-WING
      (IN ROOMS)
      (DESC "Verwaltungsflügel")
      (LDESC "Feuchte Akten quellen aus umgeworfenen Schränken. Das Direktionsbüro liegt östlich, die Personalunterkünfte nördlich. Papier führt zurück südlich zum Beobachtungsraum.")
      (SOUTH TO OBSERVATION-DECK)
      (EAST TO DIRECTORS-OFFICE)
      (NORTH TO STAFF-QUARTERS)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL FILING-CABINETS)>

<ROOM DIRECTORS-OFFICE
      (IN ROOMS)
      (DESC "Direktionsbüro")
      (ACTION DIRECTORS-OFFICE-FCN)
      (WEST TO ADMINISTRATIVE-WING)
      (FLAGS RLANDBIT ONBIT)>

<ROOM STAFF-QUARTERS
 (UP TO BH-LAUNDRY-PORCH)
      (IN ROOMS)
      (DESC "Personalunterkünfte")
      (LDESC "Abgezogene Eisenbetten stehen einer Reihe Spinde gegenüber. Die Kantine liegt westlich, das Nachtbüro östlich und der Verwaltungsflügel südlich. Ausgetretene Treppen führen zur Waschküchen-Veranda hinauf.")
      (SOUTH TO ADMINISTRATIVE-WING)
      (WEST TO CAFETERIA)
      (EAST TO NIGHT-OFFICE)
      (FLAGS RLANDBIT ONBIT)>

<ROOM CAFETERIA
      (IN ROOMS)
      (DESC "Speisesaal")
      (LDESC "Staub bedeckt die Ausgabetheke, und Stühle sind auf den Tischen gestapelt. Durch eine gesprungene Scheibe in der nördlichen Tür sieht man den Garten. Die Personalunterkünfte liegen östlich.")
      (EAST TO STAFF-QUARTERS)
      (NORTH TO OVERGROWN-GARDEN)
      (FLAGS RLANDBIT ONBIT)>

<ROOM OVERGROWN-GARDEN
 (DOWN TO BH-SUNDIAL-WALK)
      (IN ROOMS)
      (DESC "Verwilderter Garten")
      (ACTION OVERGROWN-GARDEN-FCN)
      (WEST TO BH-VISIT-PORCH)
      (SOUTH TO CAFETERIA)
      (EAST PER BLACKWOOD-GARDEN-PASSAGE)
      (NORTH TO CHAPEL IF CHAPEL-UNLOCKED ELSE "Die Kapellentür ist verschlossen.")
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL SANITARIUM-BUILDING DEAD-OAK-TREE BLACKWOOD-GARDEN-SHUTTER)>

<ROOM CHAPEL
      (IN ROOMS)
      (DESC "Kapelle")
      (ACTION CHAPEL-FCN)
      (SOUTH TO OVERGROWN-GARDEN)
      (FLAGS RLANDBIT ONBIT)
      (VALUE 15)
      (GLOBAL TOPIC-MORDECAI TOPIC-TREATMENT TOPIC-IDENTITY TOPIC-SANITARIUM TOPIC-CHAPEL)>

; === Dienststraße, Werkräume und Gärten ===

<ROOM BH-VISIT-APRON
 (IN ROOMS) (DESC "Besuchsvorplatz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Glas endet an einer Reihe freier Nagelköpfe. Das letzte Bett kann den schmalen Besuchsgang direkt einsehen. Die Station liegt westlich, ein gepflasterter Eingang nördlich und ein kleines Schuhzimmer östlich.")
 (WEST TO PATIENT-WARD) (NORTH TO BH-VISIT-COBBLES) (EAST TO BH-VISIT-SHOES)>

<ROOM BH-VISIT-COBBLES
 (IN ROOMS) (DESC "Gepflasterter Eingang") (FLAGS RLANDBIT ONBIT)
 (LDESC "Kantauf-gestellte Kieselsteine würden unter harten Schuhen raspeln. An einem Ende ist ein Eichenholzstreifen bis zur Tiefe einer Handbreite abgenutzt. Der Vorplatz liegt südlich; die Lauschbank östlich.")
 (SOUTH TO BH-VISIT-APRON) (EAST TO BH-VISIT-BENCH)>

<ROOM BH-VISIT-SHOES
 (IN ROOMS) (DESC "Schuhraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Zwei Schuhregale stehen in Kinderhöhe. Der Vorplatz liegt westlich, die Lauschbank nördlich. Ein schmales Wandblatt hängt quer über dem östlichen Durchgang.")
 (WEST TO BH-VISIT-APRON) (NORTH TO BH-VISIT-BENCH) (EAST TO BH-VISIT-HINGE)>

<ROOM BH-VISIT-BENCH
 (IN ROOMS) (DESC "Lauschbank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Bank sitzt quer zur Wand statt ihr zugewandt. Der Anstrich darunter ist bis auf den Putz abgerieben, wo jemand mit beiden Beinen seitwärts sitzen könnte. Der gepflasterte Eingang liegt westlich, das Schuhzimmer südlich und die Trennwand südöstlich.")
 (WEST TO BH-VISIT-COBBLES) (SOUTH TO BH-VISIT-SHOES) (SE TO BH-VISIT-HINGE)>

<ROOM BH-VISIT-HINGE
 (IN ROOMS) (DESC "Gewichtete Trennwand") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Trennwand hat einen blassen Bogen über den Boden gezogen. Du kannst östlich an ihrem Fuß vorbeigehen zur Stillen Schwelle. Das Schuhzimmer liegt westlich, die Lauschbank nordwestlich.")
 (WEST TO BH-VISIT-SHOES) (NW TO BH-VISIT-BENCH) (EAST TO BH-VISIT-SILL)>

<ROOM BH-VISIT-SILL
 (IN ROOMS) (DESC "Stille Schwelle") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Kiefernschwelle ragt gerade weit genug heraus, damit zwei Handflächen von entgegengesetzten Seiten auf demselben Stück Holz ruhen können. Die gewichtete Trennwand liegt westlich und eine überdachte Veranda östlich.")
 (WEST TO BH-VISIT-HINGE) (EAST TO BH-VISIT-PORCH)>

<ROOM BH-VISIT-PORCH
 (IN ROOMS) (DESC "Regenvorbau") (FLAGS RLANDBIT ONBIT)
 (LDESC "Regen von den offenen Traufen klopft auf den Naturstein in den Umrissen einer Fußmatte, die jemand mitgenommen hat. Die Schwelle liegt westlich und der verwilderte Garten östlich.")
 (WEST TO BH-VISIT-SILL) (EAST TO OVERGROWN-GARDEN)>

<ROOM BH-TICKET-LODGE
 (IN ROOMS) (DESC "Kassenhäuschen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der alte Weg weitet sich unter einem Kassendach. Eine geprägte Messingleiste läuft durch das kleine Schalterfenster. Der Weg gabelt sich östlich zur Fahrzeugwaschanlage und südlich zum Warteschuppen. Das Tor des Sanatoriums steht nördlich.")
 (EAST TO BH-VEHICLE-WASH)
 (SOUTH TO BH-WAITING-SHELTER)
 (NORTH TO SANITARIUM-GATE)>

<ROOM BH-VEHICLE-WASH
 (IN ROOMS) (DESC "Fahrzeugwaschplatz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Abfluss hat Blätter genau in der Form eines Rades gesammelt. Eine Metallrinne ist seitlich angeschweißt. Das Kassenhäuschen liegt westlich, der überdachte Gang östlich. Die Lampennische liegt südlich.")
 (WEST TO BH-TICKET-LODGE)
 (EAST TO BH-COVERED-WALK)
 (SOUTH TO BH-LAMP-NICHE)>

<ROOM BH-COVERED-WALK
 (IN ROOMS) (DESC "Überdachter Gang") (FLAGS RLANDBIT ONBIT)
 (LDESC "Unter dem Vordach hängt ein verrosteter Haken hoch genug für eine Schaffnerhand. Der Fahrzeugwaschplatz liegt westlich, der Stileinhof südlich.")
 (WEST TO BH-VEHICLE-WASH)
 (SOUTH TO BH-STILE-YARD)>

<ROOM BH-WAITING-SHELTER
 (IN ROOMS) (DESC "Warteschuppen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Zwischen den Sitzbänken ist Platz, um einen Rollstuhl zu wenden. Die nähere Eichenbank hat eine handbreite kahle Stelle an einem Ende. Die Lampennische liegt östlich, das Kassenhäuschen nördlich. Die Pförtnerkabine liegt südlich.")
 (EAST TO BH-LAMP-NICHE)
 (NORTH TO BH-TICKET-LODGE)
 (SOUTH TO BH-PORTER-S-BOOTH)>

<ROOM BH-LAMP-NICHE
 (IN ROOMS) (DESC "Lampennische") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ruß zeichnet ein langes Rechteck über einer quadratischen Glaslaterne. Der Warteschuppen liegt westlich, der Stileinhof östlich. Der Fahrzeugwaschplatz liegt nördlich.")
 (WEST TO BH-WAITING-SHELTER)
 (EAST TO BH-STILE-YARD)
 (NORTH TO BH-VEHICLE-WASH)>

<ROOM BH-STILE-YARD
 (IN ROOMS) (DESC "Stileinhof") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Pfosten des Grenzüberstiegs ist glatt bis auf einen eisernen Zähler, der in das Holz eingelassen ist. Die Lampennische liegt westlich, der überdachte Gang nördlich. Die Grenzglocke liegt südlich.")
 (WEST TO BH-LAMP-NICHE)
 (NORTH TO BH-COVERED-WALK)
 (SOUTH TO BH-BOUNDARY-BELL)>

<ROOM BH-PORTER-S-BOOTH
 (IN ROOMS) (DESC "Pförtnerkabine") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein kleines Buch liegt offen unter einem Stein, damit die Seiten nicht aufschlagen. Der Stallspeicher liegt östlich, der Warteschuppen nördlich. Der Holzstoß liegt südlich.")
 (EAST TO BH-STABLE-STORE)
 (NORTH TO BH-WAITING-SHELTER)
 (SOUTH TO BH-WOOD-PILE)>

<ROOM BH-STABLE-STORE
 (IN ROOMS) (DESC "Stallspeicher") (FLAGS RLANDBIT ONBIT)
 (LDESC "Jemand hat eine Garnrolle auf dem Haken gelassen, der darunter eine Delle hat. Die Pförtnerkabine liegt westlich, die Grenzglocke östlich. Die Näherei liegt unten.")
 (WEST TO BH-PORTER-S-BOOTH)
 (EAST TO BH-BOUNDARY-BELL)
 (DOWN TO BH-SEWING-ROOM)>

<ROOM BH-BOUNDARY-BELL
 (IN ROOMS) (DESC "Grenzglocke") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Hecke hängt über die Grenzmauer. Der Stallspeicher liegt westlich, der Stileinhof nördlich und der Holzstoß nordöstlich.")
 (WEST TO BH-STABLE-STORE)
 (NORTH TO BH-STILE-YARD)
 (NE TO BH-WOOD-PILE)>

<ROOM BH-WOOD-PILE
 (IN ROOMS) (DESC "Holzstoß") (FLAGS RLANDBIT ONBIT)
 (LDESC "Regendunkles Holz liegt unter dem schmalen Vordach, von einem Holzklotz freigehalten. Die Pförtnerkabine liegt nördlich, die Grenzglocke südwestlich. Die Hintermauer liegt unten.")
 (NORTH TO BH-PORTER-S-BOOTH)
 (SW TO BH-BOUNDARY-BELL)
 (DOWN TO BH-BACK-WALL)>

<ROOM BH-LAUNDRY-PORCH
 (IN ROOMS) (DESC "Wäschevorbau") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein trockener Hemdfetzen liegt steif über einem verbogenen Haken. Die Färberei liegt östlich, der Pressraum südlich. Die Personalunterkünfte liegen unten.")
 (EAST TO BH-DYE-ROOM)
 (SOUTH TO BH-PRESS-ROOM)
 (DOWN TO STAFF-QUARTERS)>

<ROOM BH-DYE-ROOM
 (IN ROOMS) (DESC "Färberei") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wasser ist weiß um die Öffnung eines grünen Bottichs angetrocknet. Der Wäschevorbau liegt westlich, die Näherei östlich.")
 (WEST TO BH-LAUNDRY-PORCH)
 (EAST TO BH-SEWING-ROOM)>

<ROOM BH-SEWING-ROOM
 (IN ROOMS) (DESC "Näherei") (FLAGS RLANDBIT ONBIT)
 (LDESC "Drei Pedalrillen zeichnen sich im Boden ab. Am nächsten Tisch hält ein Holzrahmen eine einzelne leere Einlage. Die Färberei liegt westlich, der Reparaturalkoven südlich. Der Stallspeicher liegt oben.")
 (WEST TO BH-DYE-ROOM)
 (SOUTH TO BH-REPAIR-ALCOVE)
 (UP TO BH-STABLE-STORE)>

<ROOM BH-PRESS-ROOM
 (IN ROOMS) (DESC "Pressraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Tretwerk einer schmalen Presse wurde halb bis zum Boden gedrückt und hält ihre Backen offen. Der Bügelraum liegt östlich, der Wäschevorbau nördlich. Die Seifenkammer liegt südlich.")
 (EAST TO BH-IRONING-BAY)
 (NORTH TO BH-LAUNDRY-PORCH)
 (SOUTH TO BH-SOAP-VAULT)>

<ROOM BH-IRONING-BAY
 (IN ROOMS) (DESC "Bügelraum") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Falte im weißen Stoff folgt einer geraden Salzlinie. Der Pressraum liegt westlich, der Reparaturalkoven östlich. Die Knopfwerkstatt liegt südlich.")
 (WEST TO BH-PRESS-ROOM)
 (EAST TO BH-REPAIR-ALCOVE)
 (SOUTH TO BH-BUTTON-SHOP)>

<ROOM BH-REPAIR-ALCOVE
 (IN ROOMS) (DESC "Reparaturalkoven") (FLAGS RLANDBIT ONBIT)
 (LDESC "Zwei gerade Nadeln und eine Stickprobe liegen neben einem Handarbeitsschemel. Der Schemel hat ein rotes Kissen. Der Bügelraum liegt westlich, die Näherei nördlich. Das Trockengestell liegt südlich.")
 (WEST TO BH-IRONING-BAY)
 (NORTH TO BH-SEWING-ROOM)
 (SOUTH TO BH-DRYING-RIG)>

<ROOM BH-SOAP-VAULT
 (IN ROOMS) (DESC "Seifenkammer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein leeres Seifengestell wirft einen blassen Leiterschatten auf die Ziegelsteine. Eine verdrehte Eisenform blockiert den Abfluss. Die Knopfwerkstatt liegt östlich, der Pressraum nördlich. Der Spindflur liegt südlich.")
 (EAST TO BH-BUTTON-SHOP)
 (NORTH TO BH-PRESS-ROOM)
 (SOUTH TO BH-LOCKERS-LANDING)>

<ROOM BH-BUTTON-SHOP
 (IN ROOMS) (DESC "Knopfwerkstatt") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein kleiner Rahmen für Abdrücke liegt unter Ringen, nach Größe geordnet. Die Seifenkammer liegt westlich, das Trockengestell östlich. Der Bügelraum liegt nördlich.")
 (WEST TO BH-SOAP-VAULT)
 (EAST TO BH-DRYING-RIG)
 (NORTH TO BH-IRONING-BAY)>

<ROOM BH-DRYING-RIG
 (IN ROOMS) (DESC "Trockengestell") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eiserne Arme öffnen sich wie Rippen von der Wand. Ein Leinwandabzug hängt an ihrem äußersten Haken. Die Knopfwerkstatt liegt westlich, der Reparaturalkoven nördlich. Der Spindflur liegt nordöstlich.")
 (WEST TO BH-BUTTON-SHOP)
 (NORTH TO BH-REPAIR-ALCOVE)
 (NE TO BH-LOCKERS-LANDING)>

<ROOM BH-LOCKERS-LANDING
 (IN ROOMS) (DESC "Spindflur") (FLAGS RLANDBIT ONBIT)
 (LDESC "Warme Luft von den unteren Türen hat eine dünne gebogene Platte nach außen gewölbt. Die Seifenkammer liegt nördlich, das Trockengestell südwestlich. Der Hörkorridor liegt oben.")
 (NORTH TO BH-SOAP-VAULT)
 (SW TO BH-DRYING-RIG)
 (UP TO BH-HEARING-CORRIDOR)>

<ROOM BH-EXAMINATION-ANNEX
 (IN ROOMS) (DESC "Untersuchungsanbau") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die lange Untersuchungsliege hat ein großzügiges Fenster. Trotzdem hat jemand eine Metallhaube angebracht, um das Licht zu bündeln. Der Hörkorridor verläuft östlich, die Prüfkammer südlich. Der Beobachtungsraum liegt unten.")
 (EAST TO BH-HEARING-CORRIDOR)
 (SOUTH TO BH-PROOF-CHAMBER)
 (DOWN TO OBSERVATION-DECK)>

<ROOM BH-HEARING-CORRIDOR
 (IN ROOMS) (DESC "Hörkorridor") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Wand dieses Korridorabschnitts ist mit weißen Putzknöpfen bedeckt und mit einem Sprachrohr ausgestattet. Der Untersuchungsanbau liegt westlich, das Linsenzimmer östlich. Der Spindflur liegt unten.")
 (WEST TO BH-EXAMINATION-ANNEX)
 (EAST TO BH-LENS-ROOM)
 (DOWN TO BH-LOCKERS-LANDING)>

<ROOM BH-LENS-ROOM
 (IN ROOMS) (DESC "Linsenzimmer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein breiter geregelter Rahmen hält eine einzelne Glaslinse, die in keinen anderen Halter passt. Der Hörkorridor verläuft westlich, das Entwicklungsbad südlich.")
 (WEST TO BH-HEARING-CORRIDOR)
 (SOUTH TO BH-FILM-BATH)>

<ROOM BH-PROOF-CHAMBER
 (IN ROOMS) (DESC "Prüfkammer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Kopfklemme steht in Armreichweite neben einer runden weichen Lederauflage. Das Negativlager liegt östlich, der Untersuchungsanbau nördlich. Der Spurenalkoven liegt südlich.")
 (EAST TO BH-NEGATIVE-STORE)
 (NORTH TO BH-EXAMINATION-ANNEX)
 (SOUTH TO BH-TRACE-ALCOVE)>

<ROOM BH-NEGATIVE-STORE
 (IN ROOMS) (DESC "Negativlager") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die schwarze Schublade ist verzogen, wo ihre Zunge den lichtdichten Kasten trifft. Die Prüfkammer liegt westlich, das Entwicklungsbad östlich.")
 (WEST TO BH-PROOF-CHAMBER)
 (EAST TO BH-FILM-BATH)>

<ROOM BH-FILM-BATH
 (IN ROOMS) (DESC "Entwicklungsbad") (FLAGS RLANDBIT ONBIT)
 (LDESC "Trockene gelbe Ringe umkreisen eine schmale Schale auf einem gewölbten Granitfelsvorsprung. Das Negativlager liegt westlich, das Linsenzimmer nördlich. Der Treppenabsatz liegt südlich.")
 (WEST TO BH-NEGATIVE-STORE)
 (NORTH TO BH-LENS-ROOM)
 (SOUTH TO BH-TANG-LANDING)>

<ROOM BH-TRACE-ALCOVE
 (IN ROOMS) (DESC "Spurenalkoven") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Boden gibt vor einer scharnierten, frühlingsgrün gestrichenen grünen Platte leicht nach. Das Destillierzimmer liegt östlich, die Prüfkammer nördlich. Die versiegelten Akten liegen südlich.")
 (EAST TO BH-STILL-ROOM)
 (NORTH TO BH-PROOF-CHAMBER)
 (SOUTH TO BH-SEALED-RECORDS)>

<ROOM BH-STILL-ROOM
 (IN ROOMS) (DESC "Destillierzimmer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Trockene Luft strömt aus dem eng sitzenden Schrank, in dem einst Instrumente kühlten. Jemand hat eine warme Karte an seinen Griff geklemmt. Der Spurenalkoven liegt westlich, der Treppenabsatz östlich.")
 (WEST TO BH-TRACE-ALCOVE)
 (EAST TO BH-TANG-LANDING)>

<ROOM BH-TANG-LANDING
 (IN ROOMS) (DESC "Treppenabsatz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Hier herrscht eine Stille, ungewohnt nach dem Rohrlärm. Eine kleine Klammer hält einen Eisendraht. Das Destillierzimmer liegt westlich, das Entwicklungsbad nördlich. Die versiegelten Akten liegen nordöstlich.")
 (WEST TO BH-STILL-ROOM)
 (NORTH TO BH-FILM-BATH)
 (NE TO BH-SEALED-RECORDS)>

<ROOM BH-SEALED-RECORDS
 (IN ROOMS) (DESC "Versiegelte Akten") (FLAGS RLANDBIT ONBIT)
 (LDESC "Zwei Regale bleiben. Das obere trägt eine dicke, zerrissene Hülle, einmal quer eingedrückt. Der Spurenalkoven liegt nördlich, der Treppenabsatz südwestlich. Das Abendzimmer liegt oben.")
 (NORTH TO BH-TRACE-ALCOVE)
 (SW TO BH-TANG-LANDING)
 (UP TO BH-EVENING-ROOM)>

<ROOM BH-SUNDIAL-WALK
 (IN ROOMS) (DESC "Sonnenuhrweg") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Efeublatt liegt trocken auf einem breiten Stein. Eine gemeißelte Sonnenuhr steht schief daneben. Der Kreuzgangsitz liegt östlich, der Regenhof südlich. Der verwilderte Garten liegt oben.")
 (EAST TO BH-CLOISTER-SEAT)
 (SOUTH TO BH-RAIN-COURT)
 (UP TO OVERGROWN-GARDEN)>

<ROOM BH-CLOISTER-SEAT
 (IN ROOMS) (DESC "Kreuzgangsitz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Dunkle Kreide schimmert unter der Holzsitzfläche. Die Schrift zeigt zur Unterseite hin, vor Regen geschützt. Der Sonnenuhrweg verläuft westlich, das Saathaus östlich.")
 (WEST TO BH-SUNDIAL-WALK)
 (EAST TO BH-SEED-HOUSE)>

<ROOM BH-SEED-HOUSE
 (IN ROOMS) (DESC "Saathaus") (FLAGS RLANDBIT ONBIT)
 (LDESC "Saatgutbehälter stehen in einem grünen Tablett unter der letzten unversehrten Scheibe des Daches. Der Weg gabelt sich westlich zum Kreuzgangsitz und südlich zum Abendzimmer.")
 (WEST TO BH-CLOISTER-SEAT)
 (SOUTH TO BH-EVENING-ROOM)>

<ROOM BH-RAIN-COURT
 (IN ROOMS) (DESC "Regenhof") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Eisenkette hängt vom kurzen Regenrohr, ihr alter Bleimantel über das Mauerwerk gespritzt. Die Briefbank liegt östlich, der Sonnenuhrweg nördlich. Der Nachtunterstand liegt südlich.")
 (EAST TO BH-LETTER-BENCH)
 (NORTH TO BH-SUNDIAL-WALK)
 (SOUTH TO BH-NIGHT-SHELTER)>

<ROOM BH-LETTER-BENCH
 (IN ROOMS) (DESC "Briefbank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Unter dem Schutz einer Latte zieht sich eine schwarze Reihe alter Buchstaben quer über die Rückseite der Bank. Der Regenhof liegt westlich, das Abendzimmer östlich.")
 (WEST TO BH-RAIN-COURT)
 (EAST TO BH-EVENING-ROOM)>

<ROOM BH-EVENING-ROOM
 (IN ROOMS) (DESC "Abendzimmer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Rost steht von den benachbarten kahlen Wänden ab. Eine weiße Halterung ruht auf der warmen Seite davon. Die Briefbank liegt westlich, das Saathaus nördlich. Der Blechschuppen liegt südlich. Die versiegelten Akten liegen unten.")
 (WEST TO BH-LETTER-BENCH)
 (NORTH TO BH-SEED-HOUSE)
 (SOUTH TO BH-TIN-SHED)
 (DOWN TO BH-SEALED-RECORDS)>

<ROOM BH-NIGHT-SHELTER
 (IN ROOMS) (DESC "Nachtunterstand") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Bleistift ist mit einer langen Schnur an ein Holzbrett gebunden, lang genug für ein Kind, um ihn zu erreichen. Der Kapellenweg liegt östlich, der Regenhof nördlich. Die Hintermauer liegt südlich.")
 (EAST TO BH-CHAPEL-PATH)
 (NORTH TO BH-RAIN-COURT)
 (SOUTH TO BH-BACK-WALL)>

<ROOM BH-CHAPEL-PATH
 (IN ROOMS) (DESC "Kapellenweg") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Fleck heller Lichtflächen unterbricht eine Reihe dunklen Efeus. Die Gartenanlegestelle ist hinter ihrem Pfosten leicht zu übersehen. Der Weg gabelt sich westlich zum Nachtunterstand und östlich zum Blechschuppen.")
 (WEST TO BH-NIGHT-SHELTER)
 (EAST TO BH-TIN-SHED)>

<ROOM BH-TIN-SHED
 (IN ROOMS) (DESC "Blechschuppen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Wind zieht einen Rechenstiel über den rostigen Riegel einer niedrigen Tür. Der Kapellenweg liegt westlich, das Abendzimmer nördlich. Die Hintermauer liegt nordöstlich.")
 (WEST TO BH-CHAPEL-PATH)
 (NORTH TO BH-EVENING-ROOM)
 (NE TO BH-BACK-WALL)>

<ROOM BH-BACK-WALL
 (IN ROOMS) (DESC "Hintermauer") (FLAGS RLANDBIT ONBIT)
 (LDESC "Nahe der beeften Grenze ist die Mitte einer Holzstrebe weiß von Handgriffen. Der Nachtunterstand liegt nördlich, der Blechschuppen südwestlich. Der Holzstoß liegt oben.")
 (NORTH TO BH-NIGHT-SHELTER)
 (SW TO BH-TIN-SHED)
 (UP TO BH-WOOD-PILE)>

; === OBJEKTE ===

<OBJECT IRON-GATES
        (IN SANITARIUM-GATE)
        (SYNONYM TOR TORE GITTER RIEGEL)
        (ADJECTIVE EISEN VERROSTET SCHWARZ ALT SANATORIUM)
        (DESC "eisernes Tor")
        (INTERACTIONS "")
        (LDESC "Die verrosteten Eisentore stehen offen. Fetzen alter schwarzer Farbe haften an Stäben, die jahrelanger Witterung verbogen hat.")
        (FLAGS NDESCBIT OPENBIT)
        (ACTION IRON-GATES-F)>

<OBJECT BRASS-PLAQUE
        (IN SANITARIUM-GATE)
        (SYNONYM SCHILD PLAKETTE MESSING TAFEL NAMENSSCHILD)
        (ADJECTIVE MESSING KORRODIERT VERSCHRAUBT)
        (DESC "Messingtafel")
        (INTERACTIONS "")
        (LDESC "Eine Messingtafel hängt schief.")
        (FLAGS READBIT NDESCBIT) ;"Das Tor schildert sie."
        (TEXT "Unter der Korrosion kannst du lesen: »Blackwood-Sanatorium - Gegr. 1898 - Geschlossen auf Anordnung 1952«")
        (SIZE 5)
        (ACTION BRASS-PLAQUE-F)>

<OBJECT THEATER-DOOR
        (IN SANITARIUM-ENTRANCE)
        (SYNONYM TUR TURE TUER)
        (ADJECTIVE HALB-OFFEN THEATER OPERATIONS KLEMMT HAENGEND)
        (DESC "Tür zum Operationssaal")
        (INTERACTIONS "")
        (ACTION THEATER-DOOR-F)
        (FLAGS NDESCBIT) ;"Die Hallenbeschreibung schildert sie."
        (LDESC "Eine Theatertür steht nördlich angelehnt.")>

<OBJECT OAK-DESK
        (IN RECEPTION-ROOM)
        (SYNONYM SCHREIBTISCH TISCH)
        (ADJECTIVE SCHWER EICHE STAUBIG HOLZERN)
        (DESC "Eichenschreibtisch")
        (INTERACTIONS "")
        (DESCFCN OAK-DESK-DESC-F)
        (FLAGS CONTBIT OPENBIT SURFACEBIT)
        (TEXT "Eine dicke Staubschicht bedeckt die Eiche. Der Schreibtisch hat drei Schubladen. Die oberen beiden sind zerbrochen und leer. Die unterste Schublade scheint intakt, ist aber fest verschlossen.")
        (ACTION DESK-F)>

<OBJECT PATIENT-FILE
        (IN BOTTOM-DRAWER)
        (SYNONYM AKTE AKTEN MAPPE UNTERLAGEN)
        (ADJECTIVE PATIENT VERTRAULICH)
        (DESC "Patientenakte")
        (INTERACTIONS "")
        (FDESC "Eine vertrauliche Patientenakte liegt offen in der Schublade, ihr Inhalt beunruhigend.")
        (LDESC "Eine Aktenhülle mit der Aufschrift »Patient 189 - VERTRAULICH« liegt hier.")
        (FLAGS TAKEBIT READBIT)
        (SIZE 3)
        (VALUE 2)
        (ACTION PATIENT-FILE-F)>

<OBJECT BRASS-KEY
        (IN RECEPTION-ROOM)
        (SYNONYM SCHLUSSEL SCHLUESSEL)
        (ADJECTIVE EMPFANG MESSING KLEIN SCHUBLADE 3 DREI)
        (DESC "Empfangsschlüssel")
        (INTERACTIONS "")
        (FDESC "Ein kleiner Messingsschlüssel liegt zwischen den Papieren.")
        (LDESC "Ein kleiner Messingsschlüssel liegt hier.")
        (FLAGS TAKEBIT INVISIBLE)
        (SIZE 2)
        (TEXT "Ein kleiner Messingsschlüssel mit der eingravierten Zahl »3« auf dem Kopf. Er ist eiskalt, obwohl er drinnen lag.")
        (ACTION BRASS-KEY-F)>

<OBJECT RECEPTION-PAPERS
        (IN RECEPTION-ROOM)
        (SYNONYM PAPIERE PAPIER FORMULARE RECHNUNGEN FORMULAR SCHIMMER)
        (ADJECTIVE VERSTREUT AUFNAHME FEUCHT GRAU NASS)
        (DESC "verstreute Papiere")
        (INTERACTIONS "")
        (FLAGS NDESCBIT PLURALBIT)
        (ACTION RECEPTION-PAPERS-F)>

<OBJECT OPERATING-TABLE
        (IN OPERATING-THEATER)
        (SYNONYM TISCH TAFEL)
        (ADJECTIVE OPERATIONS FLECKIG METALL BRAUN ZENTRAL)
        (DESC "Operationstisch")
        (ACTION OPERATING-TABLE-F)
        (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT)
        (TEXT "Eine tote Lampe hängt über den Metalltabletts. Der Tisch selbst ist dunkelbraun gefleckt. Lederriemen baumeln von allen vier Ecken. Tiefe Kratzer entstellen die Metalloberfläche, als hätte sich jemand heftig gegen die Fesseln gewehrt.")>

<OBJECT METAL-CABINET
        (IN OPERATING-THEATER)
        (SYNONYM SCHRANK SCHRANKEN)
        (ADJECTIVE METALL MEDIZINISCH)
        (DESC "Metallschrank")
        (INTERACTIONS "")
        (DESCFCN CABINET-DESC-F)
        (FLAGS CONTBIT)
        (CAPACITY 10)
        (ACTION CABINET-F)>

<OBJECT SCALPEL
        (IN METAL-CABINET)
        (SYNONYM SKALPELL MESSER KLINGE)
        (ADJECTIVE CHIRURGISCH ROSTIG SCHARF VERROSTET GEFLECKT)
        (DESC "rostiges Skalpell")
        (INTERACTIONS "")
        (LDESC "Ein rostiges chirurgisches Skalpell liegt hier.")
        (FLAGS TAKEBIT WEAPONBIT TOOLBIT)
        (SIZE 3)
        (ACTION SCALPEL-F)>

<OBJECT ETHER-BOTTLE
        (IN METAL-CABINET)
        (SYNONYM FLASCHE ATHER CHLOROFORM KOLBEN)
        (ADJECTIVE GLAS VERBLASST)
        (DESC "Ätherflasche")
        (INTERACTIONS "")
        (LDESC "Eine Glasflasche mit der Aufschrift »Äther - Vorsicht« steht hier.")
        (FLAGS TAKEBIT)
        (SIZE 5)
        (ACTION ETHER-F)>

<OBJECT BED-FRAMES
        (IN PATIENT-WARD)
        (SYNONYM BETTEN RAHMEN BETT RAHMEN BETTGESTELL)
        (ADJECTIVE VERROSTET METALL ROSTIG)
        (DESC "Bettgestelle")
        (LDESC "Verrostete Bettgestelle reihen sich entlang des Korridors.")
        (FLAGS NDESCBIT PLURALBIT) ;"Die Stationsbeschreibung schildert sie und die Zeichnung."
        (ACTION BED-FRAMES-F)
        (TEXT "Dutzende von Bettgestellen reihen sich an den Wänden. Die Matratzen sind verrottet und haben nur verrostete Federn und Metallrahmen hinterlassen. Manche haben noch Fesselriemen daran.")>

<OBJECT CHILD-DRAWING
        (IN PATIENT-WARD)
        (SYNONYM ZEICHNUNG BILD KREIDE KUNST SKIZZE)
        (ADJECTIVE KIND KREIDE KINDES BRUCHIG)
        (DESC "Kinderzeichnung")
        (INTERACTIONS "")
        (FLAGS NDESCBIT READBIT)
        (ACTION CHILD-DRAWING-F)>

<OBJECT HEAVY-DOOR
        (IN PATIENT-WARD)
        (SYNONYM TUR TURE TUER)
        (ADJECTIVE SCHWER VERSIEGELT GESPERRT LEICHENHAUS HOLZERN ZERKRATZT)
        (DESC "schwere Tür")
        (INTERACTIONS "")
        (LDESC "Am anderen Ende versperrt eine schwere, kettenverschlossene Tür den Durchgang. Kratzer bedecken die Türoberfläche, als wären sie von verzweifelten Fingern gemacht worden.")
        (FLAGS NDESCBIT)
        (ACTION HEAVYDOOR-F)>

<OBJECT CHAINS
        (IN PATIENT-WARD)
        (SYNONYM KETTEN KETTE VORHANGSCHLOSS RIEMEN BEFESTIGUNG)
        (ADJECTIVE DICK EISEN LOCKER LEDER FIXIERUNG VERROSTET)
        (DESC "Ketten")
        (INTERACTIONS "CUT:SCALPEL,COAL-SHOVEL;ATTACK:SCALPEL,COAL-SHOVEL")
        (LDESC "Dicke Ketten sichern die schwere Tür.")
        (FLAGS NDESCBIT PLURALBIT) ;"Die Stationsbeschreibung schildert sie, solange sie halten."
        (VALUE 4)
        (ACTION CHAINS-F)>

<OBJECT REFRIGERATED-DRAWERS
        (IN MORGUE)
        (SYNONYM SCHUBLADEN SCHUBLADE KUHLSCHRANK EINHEITEN EINHEIT LEUCHTEN)
        (ADJECTIVE GEKUHLT METALL KALT SCHWACH GRUN)
        (DESC "Kühlschubladen")
        (INTERACTIONS "")
        (FLAGS NDESCBIT CONTBIT PLURALBIT)
        (ACTION DRAWERS-F)>

<OBJECT DISSECTION-TABLE
        (IN MORGUE)
        (SYNONYM TISCH)
        (ADJECTIVE SEZIER AUTOPSIE STAHL ROSTFREI METALL)
        (DESC "Seziertisch")
        (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT)
        (ACTION DISTABLE-F)>

<OBJECT STONE-STEPS
	(IN BASEMENT-STAIRS) (DESC "Steintreppe")
	(SYNONYM TREPPE TREPPEN STUFE STUFEN STEIN) (ADJECTIVE SCHMAL STEIN NASS KALT)
	(INTERACTIONS "") (FLAGS NDESCBIT) (ACTION STONE-STEPS-F)
	(TEXT "Wasser perlt auf jeder Stufe. Am Boden läuft es in zwei dünnen Spuren, wo Streckerräder den Stein abgefahren haben.")>

<OBJECT CANVAS-BUNDLE
        (IN DISSECTION-TABLE)
        (SYNONYM BUNDEL LEINWAND KORPER LEICHE)
        (ADJECTIVE GEWICKELT LEINWAND MENSCHENFORMIG GEFLECKT VERROTTET VERFÄRBT)
        (DESC "Leinwandbündel")
        (INTERACTIONS "")
        (LDESC "Ein menschenförmiges, in fleckige Leinwand gewickeltes Bündel liegt hier.")
        (FLAGS NDESCBIT TAKEBIT)
        (SIZE 50)
        (ACTION BUNDLE-F)>

<OBJECT STRANGE-SERUM
        (IN REFRIGERATED-DRAWERS)
        (SYNONYM SERUM VIAL FLUSSIGKEIT VERBINDUNG)
        (ADJECTIVE SELTSAM LEUCHTEND GLAS LUMINESZENT)
        (DESC "Serumphiole")
        (INTERACTIONS "")
        (FDESC "In der offenen Kühlschublade gibt eine Serumphiole ein unheimliches Leuchten ab.")
        (LDESC "Eine leuchtende Serumphiole liegt hier und pulsiert schwach.")
        (FLAGS TAKEBIT)
        (SIZE 4)
        (ACTION SERUM-F)>

<OBJECT MORDECAI-JOURNAL
        (IN MORGUE)
        (SYNONYM TAGEBUCH JOURNAL NOTIZBUCH BUCH)
        (ADJECTIVE DOKTOR MORDECAI PERSONLICH)
        (DESC "Tagebuch des Doktors")
        (INTERACTIONS "")
        (LDESC "Dr. Mordecais Tagebuch liegt hier.")
        (FLAGS NDESCBIT READBIT TAKEBIT)
        (TEXT "Der Patient zeigte bemerkenswertes Durchhaltevermögen. Aber das Serum... es veränderte etwas Grundlegendes. Patient 237 starb auf dem Tisch, doch ich schwöre, ich sah stundenlang danach Bewegungen. Die Augen... die Augen öffneten sich. Ich habe einen schrecklichen Fehler gemacht. Gott vergib mir, ich muss diesen Ort versiegeln.")
        (SIZE 6)
        (ACTION JOURNAL-F)>

<OBJECT PIPES
        (IN BASEMENT-CORRIDOR)
        (SYNONYM ROHRE ROHR DECKE)
        (ADJECTIVE VERROSTET TROPFEND ROSTIG ALT KORRODIERT METALL KELLER KESSEL)
        (DESC "rostige Rohre")
        (ACTION PIPES-F)
        (FLAGS NDESCBIT PLURALBIT)>

<OBJECT VALVE
        (IN BASEMENT-CORRIDOR)
        (SYNONYM VENTIL RAD)
        (ADJECTIVE ROHR METALL RAD GROSS ROSTIG)
        (DESC "Metallventil")
        (INTERACTIONS "")
        (FLAGS NDESCBIT TURNBIT)
        (ACTION VALVE-F)>

<OBJECT IRON-BOILER
        (IN BOILER-ROOM)
        (SYNONYM KESSEL OFEN FEUERKISTE)
        (ADJECTIVE EISEN MASSIV RIESIG RUSSIG)
        (DESC "Eisenkessel")
        (INTERACTIONS "BURN:OIL-LANTERN")
        (FLAGS NDESCBIT CONTBIT OPENBIT LIGHTBIT BURNBIT)
        (CAPACITY 20)
        (ACTION BOILER-F)>

<OBJECT COAL-SHOVEL
        (IN IRON-BOILER)
        (SYNONYM SCHAUFEL SPATEN)
        (ADJECTIVE KOHLE STABIL SCHWER HOLZERN)
        (DESC "Kohleschaufel")
        (INTERACTIONS "")
        (LDESC "Eine stabile Kohleschaufel liegt hier.")
        (FLAGS NDESCBIT TAKEBIT TOOLBIT)
        (SIZE 10)
        (ACTION SHOVEL-F)>

<OBJECT COAL-BIN
        (IN BOILER-ROOM)
        (SYNONYM BEHALTER TRICHTER)
        (ADJECTIVE KOHLE EISEN)
        (DESC "Kohlebehälter")
        (INTERACTIONS "")
        (FLAGS NDESCBIT CONTBIT)
        (ACTION COAL-BIN-F)>

<OBJECT LUMP-OF-COAL
        (IN COAL-BIN)
        (SYNONYM KOHLE KLUMPEN BRENNSTOFF)
        (ADJECTIVE SCHWARZ STAUBIG SOLID DICHT ALT DRECKIG TROCKEN)
        (DESC "Kohlestück")
        (INTERACTIONS "PUT:IRON-BOILER")
        (LDESC "Ein Kohlestück liegt hier.")
        (FLAGS TAKEBIT)
        (SIZE 4)
        (ACTION COAL-F)>

<OBJECT WORKBENCH
        (IN BOILER-ROOM)
        (SYNONYM WERKBANK TISCH WERKZEUG WERKZEUGE)
        (ADJECTIVE WERK ALT VERROSTET)
        (DESC "Werkbank")
        (FLAGS NDESCBIT SURFACEBIT CONTBIT)
        (ACTION WORKBENCH-F)>

<OBJECT FLASHLIGHT
        (IN WORKBENCH)
        (SYNONYM TASCHENLAMPE LICHT FACKEL)
        (ADJECTIVE ELEKTRISCH ALTMODISCH SCHWER METALL TOT)
        (DESC "Taschenlampe")
        (INTERACTIONS "")
        (LDESC "Eine altmodische elektrische Taschenlampe liegt hier.")
        (FLAGS TAKEBIT LIGHTBIT)
        (SIZE 5)
        (ACTION FLASHLIGHT-F)>

<OBJECT SHELVES
        (IN STORAGE-ROOM)
        (SYNONYM REGALE REGAL WÄSCHE)
        (ADJECTIVE DURCHHANGEND FEUCHT)
        (DESC "Regale")
        (INTERACTIONS "")
        (FLAGS NDESCBIT CONTBIT SEARCHBIT SURFACEBIT PLURALBIT)
        (CAPACITY 40)
        (ACTION SHELVES-F)>

<OBJECT MEDICAL-BAG
        (IN SHELVES)
        (SYNONYM TASCHE TASCHCHEN)
        (ADJECTIVE MEDIZINISCH LEDER DOKTOR ALT GEKNACKT GETRAGEN)
        (DESC "Arzttasche")
        (INTERACTIONS "")
        (FDESC "Eine alte Lederarzttasche hängt schlaff in einem unteren Regalfach.")
        (LDESC "Eine alte Lederarzttasche liegt hier.")
        (FLAGS CONTBIT OPENABLEBIT SEARCHBIT TAKEBIT)
        (CAPACITY 15)
        (SIZE 10)
        (ACTION MEDICAL-BAG-F)>

<OBJECT BANDAGES
        (IN MEDICAL-BAG)
        (SYNONYM VERBANDE VERBAND TUCH ROLLE)
        (ADJECTIVE VERGILBT SAUBER TUCH)
        (DESC "Verbandrolle")
        (INTERACTIONS "")
        (LDESC "Eine Rolle sauberer Verbände liegt hier.")
        (FLAGS TAKEBIT)
        (SIZE 3)
        (ACTION BANDAGES-F)>

<OBJECT MORPHINE-VIAL
        (IN MEDICAL-BAG)
        (SYNONYM PHIOLE MORPHIN)
        (ADJECTIVE MORPHIN GLAS KLEIN VERSIEGELT)
        (DESC "Morphinphiole")
        (INTERACTIONS "")
        (LDESC "Eine versiegelte Glasphiole mit Morphin liegt hier.")
        (FLAGS TAKEBIT)
        (SIZE 2)
        (ACTION MORPHINE-VIAL-F)>

<OBJECT OIL-LANTERN
        (IN SHELVES)
        (SYNONYM LATERNE LAMPE)
        (ADJECTIVE OL ALT MESSING)
        (DESC "Messingöllaterne")
        (INTERACTIONS "")
        (FDESC "Eine alte Öllaterne steht auf einem Regalfach, ihr Glas von Staub belegt.")
        (LDESC "Eine alte Öllaterne steht hier.")
        (FLAGS TAKEBIT LIGHTBIT FLAMEBIT)
        (SIZE 8)
        (ACTION LANTERN-F)>

<OBJECT MEDICAL-RECORDS
        (IN SHELVES)
        (SYNONYM UNTERLAGEN AKTEN PAPIERE AKTE MAPPE)
        (ADJECTIVE MEDIZINISCH ALT VERGILBT WASSERBESCHADIGT)
        (DESC "Bündel Krankenakten")
        (INTERACTIONS "")
        (FDESC "Ein Bündel vergilbter Krankenakten ist gegen das Regalrücken gesunken.")
        (LDESC "Ein Bündel vergilbter Krankenakten liegt hier.")
        (FLAGS TAKEBIT READBIT)
        (TEXT "Die meisten Unterlagen sind wasserbeschädigt, doch eine Akte ist noch lesbar: Patient 189 - Proband zeigt ungewöhnliche Resistenz gegen Sedierung. Zur Beobachtung in die Isolierstation verlegt.")
        (SIZE 4)
        (ACTION RECORDS-F)>

<OBJECT STANDING-WATER
        (IN FLOODING-CHAMBER)
        (SYNONYM WASSER UBERSCHWEMMUNG PFUTZE)
        (ADJECTIVE STEHEND KNOCHELHOCH KALT TRUEB FAUL)
        (DESC "stehendes Wasser")
        (ACTION STANDING-WATER-F)
        (FLAGS NDESCBIT)>

<OBJECT SEALED-DOOR
        (IN FLOODING-CHAMBER)
        (SYNONYM TUR TURE TUER)
        (ADJECTIVE VERSIEGELT OST METALL KORRODIERT)
        (DESC "versiegelte Tür")
        (INTERACTIONS "")
        (LDESC "Eine Tür im Osten ist fest verschlossen.")
        (FLAGS NDESCBIT)
        (ACTION SEALED-DOOR-F)>

<OBJECT PORCELAIN-TUBS
        (IN HYDROTHERAPY-ROOM)
        (SYNONYM WANNEN WANNE BAD BADER)
        (ADJECTIVE PORZELLAN GROSS GEFLECKT GESPRUNGEN)
        (DESC "Porzellanwannen")
        (INTERACTIONS "")
        (FLAGS NDESCBIT CONTBIT PLURALBIT)
        (ACTION TUBS-F)>

<OBJECT SOGGY-NOTEBOOK
        (IN PORCELAIN-TUBS)
        (SYNONYM NOTIZBUCH BUCH TAGEBUCH)
        (ADJECTIVE DURCHNASST NASS WASSERBESCHADIGT)
        (DESC "durchnässtes Notizbuch")
        (INTERACTIONS "")
        (FDESC "Ein durchnässtes Notizbuch liegt in einem Zoll rostbraunem Wasser in der letzten Wanne.")
        (LDESC "Ein wasserbeschädigtes Notizbuch liegt hier.")
        (FLAGS TAKEBIT READBIT)
        (TEXT "...Wasserbehandlung...stundenlang untergetaucht...Schreien hörte auf...Dr. M genehmigte verlängerte Sitzungen...")
        (SIZE 3)
        (ACTION SOGGY-NOTEBOOK-F)>

<OBJECT MEDICINE-CABINET
        (IN HYDROTHERAPY-ROOM)
        (SYNONYM SCHRANK SCHRANKEN FROST)
        (ADJECTIVE MEDIZIN MEDIZINISCH VEREIST GEFROREN GLAS AUFGETAUT WEISS DICK)
        (DESC "Medizinschrank")
        (INTERACTIONS "")
        (LDESC "Ein Medizinschrank ist unter einer Schicht weißem Frost versiegelt.")
        ;"Die Raumbeschreibung folgt dem schmelzenden Frost."
        (FLAGS CONTBIT OPENABLEBIT NDESCBIT)
        (ACTION MEDICINE-CABINET-F)>

<OBJECT SYRINGE
        (IN MEDICINE-CABINET)
        (SYNONYM SPRITZE NADEL)
        (ADJECTIVE MEDIZINISCH GLAS STAHL SCHARF LEER)
        (DESC "Spritze")
        (INTERACTIONS "")
        (FDESC "Eine Glasspritze liegt auf dem Regal des offenen Medizinschranks.")
        (LDESC "Eine Glasspritze liegt hier.")
        (FLAGS TAKEBIT)
        (SIZE 2)
        (VALUE 3)
        (ACTION SYRINGE-F)>

<OBJECT CELL-DOORS
        (IN ISOLATION-WARD)
        (SYNONYM TUREN TURE ZELLEN ZELLE)
        (ADJECTIVE ZELLE SCHWER VERGITTERT METALL MASSIV KLEIN)
        (DESC "Zellentüren")
        (ACTION CELL-DOORS-F)
        (FLAGS NDESCBIT PLURALBIT)>

<OBJECT WALL-SCRATCHES
        (IN ISOLATION-WARD)
        (SYNONYM KRATZER MARKIERUNGEN STRICHE SCHRIFT WORTER NACHRICHT KRATZE MARKIERUNG STRICH)
        (ADJECTIVE WAND KRATZER TIEF FINGERNAGEL)
        (DESC "Wandkratzer")
        (INTERACTIONS "")
        (LDESC "Tausende von Kratzern bedecken die Zellenwände.")
        (FLAGS NDESCBIT PLURALBIT) ;"Die Stationsbeschreibung schildert sie."
        (VALUE 2)
        (ACTION WALL-SCRATCHES-F)>

<OBJECT SHOCK-CHAIR
        (IN ELECTROSHOCK-THEATER)
        (SYNONYM STUHL SITZ)
        (ADJECTIVE SCHOCK ELEKTRISCH METALL ELEKTROSCHOCK KALT VERSCHRAUBT)
        (DESC "Elektroschockstuhl")
        (INTERACTIONS "")
        (ACTION SHOCK-CHAIR-F)
        (FLAGS NDESCBIT)>

<OBJECT SHOCK-MACHINE
        (IN ELECTROSHOCK-THEATER)
        (SYNONYM MASCHINE GERAT ELEKTRODEN ELEKTRODE SCHALTER SCHALTER REGLER)
        (ADJECTIVE SCHOCK ELEKTRISCH ELEKTROSCHOCK)
        (DESC "Schockmaschine")
        (INTERACTIONS "")
        (ACTION SHOCK-MACHINE-F)
        (FLAGS NDESCBIT)>

<OBJECT PADCELL-DOOR
        (IN ELECTROSHOCK-THEATER)
        (SYNONYM TUR TURE TUER)
        (ADJECTIVE SCHWER WEST GEPOLSTERT STAHL VERSTÄRKT VERZOGEN)
        (DESC "schwere Tür zur Polsterzelle")
        (INTERACTIONS "")
        (ACTION PADCELL-DOOR-F)
        (FLAGS NDESCBIT)>

<OBJECT PADDING
        (IN PADDED-CELL)
        (SYNONYM POLSTERUNG WANDE SCHRIFT WORTER NACHRICHT WAND)
        (ADJECTIVE VERROTTEND ZERRISSEN BLUT GETROCKNET GEPOLSTERT FEUCHT SCHWAMMIG SCHIMMELND NASS)
        (DESC "gepolsterte Wände")
        (INTERACTIONS "")
        (ACTION PADDING-F)
        (FLAGS NDESCBIT PLURALBIT)>

<OBJECT STRAITJACKET
        (IN PADDED-CELL)
        (SYNONYM ZWANGSJACKE JACKE SCHILD ETIKETT)
        (ADJECTIVE ZWANGS NAME KRAGEN SCHWER LEINWAND GEFLECKT GROB STEIF)
        (DESC "Zwangsjacke")
        (INTERACTIONS "")
        (FDESC "Eine Zwangsjacke liegt ungeschnallt auf dem Boden, als hätte jemand sie gerade abgestreift.")
        (LDESC "Eine Zwangsjacke liegt hier.")
        (FLAGS TAKEBIT READBIT)
        (TEXT "Das Schild zeigt einen Namen, den du kennst. Deinen Namen. Datiert 1947. Fünf Jahre bevor das Sanatorium schloss.")
        (SIZE 15)
        (VALUE 1)
        (ACTION STRAITJACKET-F)>

<OBJECT ESCAPE-DOOR
        (IN PADDED-CELL)
        (SYNONYM TUR TURE TUER)
        (ADJECTIVE OST SCHWER ELEKTROSCHOCK THEATER MASSIV)
        (DESC "Tür zum Elektroschocksaal")
        (INTERACTIONS "")
        (ACTION ESCAPE-DOOR-F)
        (FLAGS NDESCBIT)>

<OBJECT ONE-WAY-MIRROR
        (IN OBSERVATION-DECK)
        (SYNONYM SPIEGEL FENSTER GLAS)
        (ADJECTIVE EINWEG)
        (DESC "Einwegspiegel")
        (ACTION MIRROR-F)
        (FLAGS NDESCBIT)>

<OBJECT OBSERVATION-LOGBOOK
        (IN OBSERVATION-DECK)
        (SYNONYM PROTOKOLLBUCH PROTOKOLL BUCH)
        (ADJECTIVE BEOBACHTUNG KLINISCH)
        (DESC "Beobachtungsprotokoll")
        (INTERACTIONS "")
        (FDESC "Ein klinisches Protokollbuch liegt offen auf dem Schreibtisch, als wäre der letzte Beobachter nur kurz weggegangen.")
        (LDESC "Das Beobachtungsprotokoll liegt hier.")
        (FLAGS TAKEBIT READBIT)
        (TEXT "Sitzung 47 - Patient 189. Proband benötigte maximale Spannung. Anfall dauerte 4 Minuten. Totaler Gedächtnisverlust. Proband behauptet, »jemand anderes« zu sein. Dr. Mordecai zufrieden mit Ergebnissen.")
        (SIZE 7)
        (ACTION OBSERVATION-LOGBOOK-F)>

<OBJECT CORRIDOR-DOOR
        (IN OBSERVATION-DECK)
        (SYNONYM TUR TURE TUER)
        (ADJECTIVE NORD VERWALTUNG SCHWER HOLZERN VERZOGEN)
        (DESC "Tür zum Verwaltungsflügel")
        (INTERACTIONS "")
        (ACTION CORRIDOR-DOOR-F)
        (FLAGS NDESCBIT)>

<OBJECT SCATTERED-PAPERS
        (IN ADMINISTRATIVE-WING)
        (SYNONYM PAPIERE AKTEN DOKUMENTE PAPIER AKTE DOKUMENT BESTELLUNGEN PLANE)
        (ADJECTIVE VERSTREUT GEWOHNLICH)
        (DESC "verstreute Papiere")
        (ACTION SCATTERED-PAPERS-F)
        (FLAGS NDESCBIT PLURALBIT)>

<OBJECT MASSIVE-DESK
        (IN DIRECTORS-OFFICE)
        (SYNONYM SCHREIBTISCH SCHUBLADEN TEXTE BUCHER)
        (ADJECTIVE MASSIV HOLZ HOLZERN DUNKEL POLIERT MEDIZINISCH)
        (DESC "massiver Schreibtisch")
        (FLAGS NDESCBIT CONTBIT OPENBIT SURFACEBIT)
        (ACTION MASSIVE-DESK-F)>

<OBJECT HOLLOW-BOOK
        (IN DIRECTORS-OFFICE)
        (SYNONYM BUCH WÄLZER BAND RIEGEL)
        (ADJECTIVE ROT LEDER HOHL LEER MESSING)
        (DESC "rotes Lederbuch")
        (INTERACTIONS "")
        (LDESC "Ein rotes Lederbuch mit leerem Buchrücken liegt hier.")
        (FLAGS NDESCBIT CONTBIT OPENABLEBIT TAKEBIT)
        (CAPACITY 5)
        (SIZE 6)
        (ACTION HOLLOW-BOOK-F)>

<OBJECT MORDECAI-PORTRAIT
        (IN DIRECTORS-OFFICE)
        (SYNONYM PORTRAT GEMÄLDE BILD)
        (ADJECTIVE MORDECAI DOKTOR DR HEINRICH)
        (DESC "Porträt von Dr. Mordecai")
        (INTERACTIONS "")
        (FLAGS NDESCBIT)
        (ACTION PORTRAIT-F)>

<OBJECT WALL-SAFE
        (IN DIRECTORS-OFFICE)
        (SYNONYM TRESOR)
        (ADJECTIVE WAND METALL GESPERRT)
        (DESC "Wandtresor")
        (INTERACTIONS "OPEN:BRASS-KEY,SAFE-KEY,CHAPEL-KEY;UNLOCK:BRASS-KEY,SAFE-KEY,CHAPEL-KEY")
        (FLAGS NDESCBIT CONTBIT INVISIBLE)
        (ACTION WALL-SAFE-F)>

<OBJECT OFFICE-DOOR
        (IN DIRECTORS-OFFICE)
        (SYNONYM TUR TURE TUER)
        (ADJECTIVE WEST SCHWER BURO VERWALTUNG VERZOGEN)
        (DESC "Tür zum Verwaltungsflügel")
        (INTERACTIONS "")
        (ACTION OFFICE-DOOR-F)
        (FLAGS NDESCBIT)>

<OBJECT SAFE-KEY
        (IN HOLLOW-BOOK)
        (SYNONYM SCHLUSSEL SCHLUESSEL)
        (ADJECTIVE TRESOR NUMMERIERT KLEIN MESSING)
        (DESC "Tresorschlüssel")
        (INTERACTIONS "")
        (LDESC "Ein kleiner Tresorschlüssel mit nummeriertem Anhänger liegt hier.")
        (FLAGS TAKEBIT OPENBIT SEARCHBIT)
        (SIZE 1)
        (VALUE 2)
        (ACTION SAFE-KEY-F)>

<OBJECT MORDECAI-NOTES
        (IN WALL-SAFE)
        (SYNONYM NOTIZEN JOURNAL PAPIERE NOTIZ PAKET)
        (ADJECTIVE PRIVAT MORDECAI DR DOKTOR)
        (DESC "Paket privater Notizen")
        (INTERACTIONS "")
        (FDESC "Private Notizen in einer engen, obsessiven Handschrift schildern Experimente, die niemals hätten durchgeführt werden dürfen.")
        (LDESC "Dr. Mordecais private Notizen liegen hier.")
        (FLAGS TAKEBIT READBIT)
        (TEXT "Das Experiment übertraf alle Erwartungen. Patient 189 hat den Tod selbst überschritten. Aber der Preis... das Schreien hört nie auf. Ich höre es im Schlaf. Die Kapelle muss verschlossen bleiben. Was ich erschaffen habe, darf nie entkommen.")
        (SIZE 5)
        (ACTION MORDECAI-NOTES-F)>

<OBJECT CHAPEL-KEY
        (IN WALL-SAFE)
        (SYNONYM SCHLUSSEL SCHLUESSEL)
        (ADJECTIVE KAPELLE EISEN GROSS SCHWER KALT)
        (DESC "Kapellenschlüssel")
        (INTERACTIONS "")
        (FDESC "Ein schwerer Eisenschlüssel liegt unter den Tresorinhalten, sein Kopf mit einem Kreuz verziert.")
        (LDESC "Ein großer Eisenschlüssel mit eingraviertm Kreuz liegt hier.")
        (FLAGS TAKEBIT)
        (SIZE 6)
        (VALUE 3)
        (ACTION CHAPEL-KEY-F)>

<OBJECT LOCKERS
        (IN STAFF-QUARTERS)
        (SYNONYM SPINDE SPIND REIHE)
        (ADJECTIVE METALL VERBEULT SCHIEF)
        (DESC "Spindreihe")
        (INTERACTIONS "")
        (FLAGS NDESCBIT CONTBIT)
        (ACTION LOCKERS-F)>

<OBJECT PHOTOGRAPH
        (IN LOCKERS)
        (SYNONYM FOTO FOTOGRAFIE BILD)
        (ADJECTIVE ALT VERBLASST PERSONAL)
        (DESC "Foto")
        (INTERACTIONS "")
        (FDESC "Ein Foto steckt hinter einer Pflegeuniform in einem der Spinde.")
        (LDESC "Ein verblasstes Foto des Sanatoriumspersonals liegt hier.")
        (FLAGS TAKEBIT)
        (SIZE 1)
        (ACTION PHOTOGRAPH-F)>

<OBJECT SERVING-COUNTER
        (IN CAFETERIA)
        (SYNONYM THEKE STAUB SPEISEKARTEN SPEISEKARTE KUCHE)
        (ADJECTIVE AUSGABE STAUBIG)
        (DESC "Ausgabetheke")
        (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT)
        (ACTION COUNTER-F)>

<OBJECT BELL
        (IN SERVING-COUNTER)
        (SYNONYM GLOCKE KLINGEL KNOPF)
        (ADJECTIVE SERVICE THEKE KLEIN MESSING)
        (DESC "Serviceklingel")
        (INTERACTIONS "")
        (FDESC "Eine kleine Messingserviceklingel steht auf der Theke.")
        (LDESC "Eine kleine Messingserviceklingel steht hier.")
        (FLAGS TAKEBIT OPENBIT SEARCHBIT)
        (SIZE 2)
        (ACTION BELL-F)>

<OBJECT GARDEN-DOOR
        (IN CAFETERIA)
        (SYNONYM TUR SCHEIBE TUER)
        (ADJECTIVE NORD HOLZERN GARTEN VERZOGEN GESPRUNGEN)
        (DESC "Tür zum Garten")
        (INTERACTIONS "")
        (ACTION GARDEN-DOOR-F)
        (FLAGS NDESCBIT)>

<OBJECT DEAD-GARDEN
        (IN OVERGROWN-GARDEN)
        (SYNONYM GARTEN UNKRAUT PFLANZEN ROSEN ROSE)
        (ADJECTIVE TOT VERWILDERT)
        (DESC "toter Garten")
        (INTERACTIONS "DIG:COAL-SHOVEL")
        (ACTION DEAD-GARDEN-F)
        (FLAGS NDESCBIT)>

<OBJECT CHAPEL-DOOR
        (IN OVERGROWN-GARDEN)
        (SYNONYM TUR SCHLOSS INSCHRIFT WORTER TUER)
        (ADJECTIVE KAPELLE SCHWER GESPERRT EICHE HOLZERN EISEN GESCHNITZT)
        (DESC "Kapellentür")
        (INTERACTIONS "OPEN:BRASS-KEY,SAFE-KEY,CHAPEL-KEY;UNLOCK:BRASS-KEY,SAFE-KEY,CHAPEL-KEY")
        (FLAGS NDESCBIT)
        (ACTION CHAPEL-DOOR-F)>

<OBJECT PEWS
        (IN CHAPEL)
        (SYNONYM BANKE BANK KIRCHBANK)
        (ADJECTIVE HOLZERN ALT VERROTTEND KALT)
        (DESC "Holzbänke")
        (INTERACTIONS "")
        (ACTION PEWS-F)
        (FLAGS NDESCBIT PLURALBIT)>

<OBJECT GREEN-CANDLES
        (IN CHAPEL)
        (SYNONYM KERZEN FLAMMEN KERZE FLAMME)
        (ADJECTIVE GRUN UNNATÜRLICH WACHS KALT DUNKEL)
        (DESC "grüne Kerzen")
        (INTERACTIONS "")
        (FLAGS NDESCBIT PLURALBIT)
        (ACTION GREEN-CANDLES-F)>

<OBJECT WOODEN-BOX
        (IN CHAPEL)
        (SYNONYM KASTEN DOSE SCHATULLCHEN VERSCHLUSS)
        (ADJECTIVE HOLZERN GESPERRT KLEIN GESCHNITZT EISEN VERROSTET)
        (DESC "Holzkästchen")
        (INTERACTIONS "OPEN:SCALPEL,COAL-SHOVEL,BRASS-KEY,SAFE-KEY,CHAPEL-KEY")
        (LDESC "Ein kleines Holzkästchen mit beunruhigenden Symbolen sitzt hier.")
        (FLAGS NDESCBIT CONTBIT OPENABLEBIT TAKEBIT)
        (CAPACITY 10)
        (SIZE 8)
        (ACTION WOODEN-BOX-F)>

<OBJECT ANCIENT-RELIC
        (IN WOODEN-BOX)
        (SYNONYM RELIQUIE KREUZ SILBER AMULETT)
        (ADJECTIVE URALT SILBER ANGELAUFEN SCHWARZ WARM)
        (DESC "Silberreliquie")
        (INTERACTIONS "GIVE:PATIENT-189")
        (FDESC "Im Holzkästchen leuchtet ein uraltes Silberkreuz mit sich windenden Symbolen auf seiner Oberfläche.")
        (LDESC "Ein uraltes Silberkreuz liegt hier, Symbole winden sich über seine Oberfläche.")
        (FLAGS OPENBIT SEARCHBIT TAKEBIT)
        (SIZE 4)
        (VALUE 3)
        (ACTION ANCIENT-RELIC-F)>

<OBJECT PATIENT-189
        (IN CHAPEL)
        (SYNONYM PATIENT GESTALT WESEN MONSTER SEELE GEIST ETWAS)
        (ADJECTIVE PATIENT 189 BLASS STILL GRUN)
        (DESC "Patient 189")
        (INTERACTIONS "INJECT:SYRINGE;GIVE:ANCIENT-RELIC,STRANGE-SERUM,SYRINGE,STRAITJACKET,PHOTOGRAPH,PATIENT-FILE;ATTACK:SCALPEL,COAL-SHOVEL;TELL:MORDECAI-JOURNAL,MORDECAI-NOTES,PHOTOGRAPH,STRANGE-SERUM,OBSERVATION-LOGBOOK,STRAITJACKET,PATIENT-FILE,PATIENT-LEDGER,MEDICAL-RECORDS,SOGGY-NOTEBOOK,CHAPEL-KEY,WOODEN-BOX")
        (FLAGS ACTORBIT NDESCBIT) ;"Kapelle und Garten beschreiben seinen Aufenthaltsort."
        (ACTION PATIENT-189-F)>

; === EHEMALIGE PSEUDO-OBJEKTE (durch echte Objekte ersetzt) ===

<OBJECT NEST
        (IN RECEPTION-ROOM)
        (SYNONYM NEST)
        (ADJECTIVE VOGEL VÖGEL ALT VERLASSEN)
        (DESC "Vogelnest")
        (FLAGS NDESCBIT)
        (ACTION NEST-PSEUDO)>

<OBJECT ASHES
        (IN RECEPTION-ROOM)
        (SYNONYM ASCHE RUSSE RUß KOHLE)
        (ADJECTIVE KALT GRAU)
        (DESC "Asche")
        (FLAGS NDESCBIT PLURALBIT)
        (ACTION ASHES-PSEUDO)>

<OBJECT INSTRUMENTS
        (IN OPERATING-THEATER)
        (SYNONYM INSTRUMENTE INSTRUMENT ZANGEN KLEMMEN KLEMME)
        (ADJECTIVE MEDIZINISCH CHIRURGISCH ROSTIG VERROSTET SCHNEIDEND)
        (DESC "Instrumente")
        (FLAGS NDESCBIT PLURALBIT)
        (ACTION INSTRUMENTS-PSEUDO)>

<OBJECT TRAYS
        (IN OPERATING-THEATER)
        (SYNONYM TABLETTS TABLETT)
        (ADJECTIVE METALL INSTRUMENT KALT)
        (DESC "Tabletts")
        (FLAGS NDESCBIT PLURALBIT)
        (ACTION TRAYS-PSEUDO)>

<OBJECT THEATER-BENCHES
        (IN OPERATING-THEATER)
        (SYNONYM BÄNKE BANK REIHEN REIHE)
        (ADJECTIVE HOLZERN THEATER OPERATIONS DUNKEL)
        (DESC "Holzbänke")
        (FLAGS NDESCBIT PLURALBIT)
        (ACTION BENCHES-PSEUDO)>

<OBJECT COAL-DUST
        (IN BOILER-ROOM)
        (SYNONYM STAUB RUSS)
        (ADJECTIVE KOHLE SCHWARZ FEIN FEUCHT)
        (DESC "Kohlestaub")
        (INTERACTIONS "")
        (FLAGS NDESCBIT)
        (ACTION COAL-DUST-F)>

<OBJECT GARDEN-BENCHES
        (IN OVERGROWN-GARDEN)
        (SYNONYM BÄNKE BANK BRUNNEN)
        (ADJECTIVE ZERBROCHEN STEIN EFEU MOOSIG BRÖCKELIG)
        (DESC "Steinbänke")
        (FLAGS NDESCBIT PLURALBIT)
        (ACTION GARDEN-BENCHES-F)>

<OBJECT GRAND-STAIRCASE
        (IN SANITARIUM-ENTRANCE)
        (SYNONYM TREPPE TREPPEN TREPPENHAUS STUFEN ABSATZ GELANDER)
        (ADJECTIVE PRÄCHTIG ZERBROCHEN EINGESTÜRZT)
        (DESC "prächtige Treppe")
        (FLAGS NDESCBIT)
        (ACTION GRAND-STAIRCASE-F)>

<OBJECT WALLPAPER
        (IN SANITARIUM-ENTRANCE)
        (SYNONYM TAPETE PAPIER PUTZ SCHIMMEL PILZ)
        (ADJECTIVE VIKTORIANISCH ABLATTERNDE VERZERRT SCHIMMELIG)
        (DESC "Tapete")
        (INTERACTIONS "")
        (FLAGS NDESCBIT)
        (ACTION WALLPAPER-F)>

; === LOKALE GLOBALE (Objekte aus mehreren Räumen sichtbar) ===

<OBJECT SANITARIUM-BUILDING
    (IN LOCAL-GLOBALS)
    (SYNONYM GEBAUDE SANATORIUM BAUWERK FASSADE FENSTER SCHEIBEN)
    (ADJECTIVE VERLASSEN VIKTORIANISCH SANATORIUM BLACKWOOD BRÖCKELIG SCHWARZ)
    (DESC "Sanatoriumsgebäude")
    (FLAGS NDESCBIT)
    (ACTION SANITARIUM-BUILDING-F)>

<OBJECT DEAD-OAK-TREE
    (IN LOCAL-GLOBALS)
    (SYNONYM BAUM EICHE KRAHEN)
    (ADJECTIVE TOT KAHL MASSIV BLATTLOS GRAU EICHE)
    (DESC "abgestorbene Eiche")
    (FLAGS NDESCBIT CLIMBBIT)
    (ACTION DEAD-OAK-TREE-F)>

<OBJECT FILING-CABINETS
    (IN LOCAL-GLOBALS)
    (SYNONYM SCHRANKE SCHRANK SCHUBLADEN AKTEN AKTE SCHUBLADE)
    (ADJECTIVE AKTENSCHRANK AKTE UMGESTÜRZT LEER VERBOGEN EMPFANG)
    (DESC "Aktenschränke")
    (INTERACTIONS "")
    (FLAGS NDESCBIT PLURALBIT)
    (ACTION FILING-CABINETS-F)>

; === THEMEN-OBJEKTE (ASK/TELL-Vokabular für NPC-Interaktion) ===

<OBJECT TOPIC-MORDECAI
    (IN LOCAL-GLOBALS)
    (SYNONYM MORDECAI DIREKTOR DOKTOR)
    (ADJECTIVE HEINRICH DR DOKTOR)
    (DESC "Dr. Mordecai")
    (FLAGS NDESCBIT)>

<OBJECT TOPIC-TREATMENT
    (IN LOCAL-GLOBALS)
    (SYNONYM BEHANDLUNG EXPERIMENT SERUM THERAPIE)
    (ADJECTIVE EXPERIMENTELL)
    (DESC "Behandlung")
    (FLAGS NDESCBIT)>

<OBJECT TOPIC-IDENTITY
    (IN LOCAL-GLOBALS)
    (SYNONYM NAME IDENTITAT ERINNERUNG VERGANGENHEIT)
    (DESC "Identität")
    (FLAGS NDESCBIT)>

<OBJECT TOPIC-SANITARIUM
    (IN LOCAL-GLOBALS)
    (SYNONYM SANATORIUM KRANKENHAUS BLACKWOOD)
    (ADJECTIVE BLACKWOOD)
    (DESC "Sanatorium")
    (FLAGS NDESCBIT)>

<OBJECT TOPIC-CHAPEL
    (IN LOCAL-GLOBALS)
    (SYNONYM KAPELLE ALTAR)
    (DESC "Kapelle")
    (FLAGS NDESCBIT) (TEXT "Grünes Wachs hat sich in die Einschnitte des Altarsteins gesammelt. Von hier aus lassen sich dieselben Markierungen entlang der Kirchenbänke zurückverfolgen.") (ACTION TOPIC-CHAPEL-F)>

<OBJECT BOTTOM-DRAWER
        (IN OAK-DESK)
        (SYNONYM SCHUBLADE)
        (ADJECTIVE UNTER STABIL GESPERRT NUMMERIERT)
        (DESC "unterste Schublade")
        (INTERACTIONS "OPEN:BRASS-KEY,SAFE-KEY,CHAPEL-KEY;UNLOCK:BRASS-KEY,SAFE-KEY,CHAPEL-KEY")
        (LDESC "Der Schreibtisch hat eine stabile unterste Schublade.")
        (FLAGS CONTBIT OPENABLEBIT SEARCHBIT NDESCBIT)
        (CAPACITY 10)
        (ACTION DRAWER-F)>

<OBJECT PATIENT-LEDGER
        (IN BOTTOM-DRAWER)
        (SYNONYM BUCH REGISTER UNTERLAGEN)
        (ADJECTIVE PATIENT LEDER LEDERGEBUNDEN GESCHWOLLEN FEUCHT)
        (DESC "Patientenregister")
        (INTERACTIONS "")
        (FDESC "Ein ledergebundenes Register, von Feuchtigkeit aufgequollen, liegt daneben in der Schublade.")
        (LDESC "Ein ledergebundenes Register, von Feuchtigkeit aufgequollen, liegt geschlossen hier.")
        (FLAGS READBIT TAKEBIT)
        (TEXT "Patient 237 - Behandlung abgebrochen. Proband während des Eingriffs verstorben. Dr. Mordecai.")
        (SIZE 8)
        (ACTION LEDGER-F)>

<OBJECT GRAVEL-PATH (IN SANITARIUM-GATE) (DESC "Kiesweg")
    (SYNONYM WEG KIES PFAD) (ADJECTIVE KIES SCHMAL)
    (ACTION GRAVEL-PATH-F) (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Zwei breite Radspuren verlaufen zwischen den Toren. Ein Streifen Gras wächst in der Mitte.")>

<OBJECT BROKEN-GLASS (IN PATIENT-WARD) (DESC "zerbrochenes Glas")
    (SYNONYM GLAS SCHERBEN SPLITTER) (ADJECTIVE ZERBROCHEN FENSTER)
    (ACTION BROKEN-GLASS-F) (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Die Stücke sind an den Rändern grün. Unter einem Bett hält eine ganze Scheibe noch das Drahtgeflecht, das sie zusammenhielt.")>

<OBJECT BASEMENT-SMOKE (IN BASEMENT-CORRIDOR) (DESC "Kohlerauch")
    (SYNONYM RAUCH RUSS) (ADJECTIVE KOHLE SCHWARZ)
    (ACTION BASEMENT-SMOKE-F) (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Ein schwarzer Streifen an der Decke führt zurück zum Heizungskeller. Die Luft riecht am stärksten an diesem Türdurchgang.")>

<OBJECT PIPE-DRIP (IN BASEMENT-CORRIDOR) (DESC "tropfendes Wasser")
    (SYNONYM WASSER TROPFEN TROPFEN PFÜTZE) (ADJECTIVE TROPFEND KALT)
    (ACTION PIPE-DRIP-F) (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Jeder Tropfen läuft nördlich entlang einer seichten Rinne im Boden. Man kann ihn in tieferes Wasser fallen hören.")>

<OBJECT RUBBER-HOSES (IN HYDROTHERAPY-ROOM) (DESC "Gummischläuche")
    (SYNONYM SCHLAUCHE SCHLAUCH) (ADJECTIVE GUMMI GERISSEN)
    (ACTION RUBBER-HOSES-F) (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Eine Düse hängt knapp über jeder Wanne. Der Gummi reißt in kleine Quadrate, wo er über den Rand gebogen wird.")>

<OBJECT SCORCHED-CONCRETE (IN ELECTROSHOCK-THEATER) (DESC "verkohlter Beton")
    (SYNONYM BETON VERKOHLUNGEN MARKIERUNGEN) (ADJECTIVE VERKOHLT SCHWARZ)
    (ACTION SCORCHED-CONCRETE-F) (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Ein schwarzer Fächer breitet sich über den Beton hinter der Maschine aus. Sein schmales Ende liegt direkt unterhalb der Kabeldose.")>

<OBJECT OBSERVATION-DESK (IN OBSERVATION-DECK) (DESC "Beobachtungsschreibtisch")
    (SYNONYM SCHREIBTISCH) (ADJECTIVE BEOBACHTUNG SCHMAL)
    (ACTION OBSERVATION-DESK-F) (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Die Vorderkante ist genau dort glatt abgenutzt, wo ein Beobachter sich anlehnen und schreiben könnte, ohne die Augen vom Glas zu nehmen.")>

<OBJECT STAFF-UNIFORM (IN LOCKERS) (DESC "Uniform")
    (SYNONYM UNIFORM KLEIDUNG KLEIDER KLEID) (ADJECTIVE PFLEGE VERROTTET GESTÄRKT)
    (SIZE 0) (FLAGS NDESCBIT) (INTERACTIONS "") (ACTION STAFF-UNIFORM-F)>

<OBJECT STAFF-BEDS (IN STAFF-QUARTERS) (DESC "Personalbetten")
    (SYNONYM BETTEN BETT FELDBETTEN FEDERN) (ADJECTIVE PERSONAL SCHMAL EISEN)
    (ACTION STAFF-BEDS-F) (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Jedes Bett hat einen Haken für eine Uniform an seinem Fußende. Die Haken zeigen zur Tür, bereit für einen Nachtanruf.")>

<OBJECT CORRIDOR-STEPS (IN BASEMENT-CORRIDOR) (DESC "Steinstufen")
    (SYNONYM TREPPEN STUFEN TREPPE) (ADJECTIVE STEIN ABGENUTZT)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Die unterste Stufe hat zwei abgenutzte Rillen, so weit auseinander wie ein Streckerrad.")
    (ACTION CORRIDOR-STEPS-F)>

<OBJECT THEATER-STEPS (IN ELECTROSHOCK-THEATER) (DESC "Steinstufen")
    (SYNONYM TREPPEN STUFEN TREPPE) (ADJECTIVE STEIN ABGENUTZT)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Die ersten Stufen klettern neben dem Stuhl. Weiter oben drehen sie sich hinter dem Beobachtungsglas.")
    (ACTION THEATER-STEPS-F)>

<OBJECT DECK-STEPS (IN OBSERVATION-DECK) (DESC "Steinstufen")
    (SYNONYM TREPPEN STUFEN TREPPE) (ADJECTIVE STEIN ABGENUTZT)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Die Treppe nimmt eine scharfe Biegung hinter dem Spiegel. Von unten konnte ein Patient Schritte hören, ohne sehen zu können, wer kam.")
    (ACTION DECK-STEPS-F)>

<OBJECT DETAIL-WHEEL-RUTS (IN SANITARIUM-GATE) (DESC "Radspuren")
    (SYNONYM SPUREN SPUR) (ADJECTIVE RAD BREIT)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Die Rillen laufen paarweise. Sie vertiefen sich knapp hinter den Toren, als hätte der Fahrer immer an derselben Stelle gebremst.")>

<OBJECT DETAIL-WIRE-MESH (IN PATIENT-WARD) (DESC "Drahtgeflecht")
    (SYNONYM GEFLECHT DRAHT GITTER) (ADJECTIVE DRAHT GRUN)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Jedes kleine Quadrat hat einen Glassplitter eingefangen. Selbst wo die Scheibe sich gewölbt hat, hält der Draht die Splitter in Reihen.")>

<OBJECT DETAIL-DEAD-LAMP (IN OPERATING-THEATER) (DESC "tote Lampe")
    (SYNONYM LAMPE BIRNE REFLEKTOR) (ADJECTIVE TOT DECKEN)
    (ACTION DEAD-LAMP-F) (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Die Versilberung ist in Schuppen vom Reflektor abgeplatzt. Selbst eine gute Birne würde fleckiges Licht werfen.")>

<OBJECT DETAIL-NOZZLE (IN HYDROTHERAPY-ROOM) (DESC "Düse")
    (SYNONYM DUSE STRAHL) (ADJECTIVE GUMMI GERISSEN)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Weißer Kalk verstopft alle bis auf ein Loch. Das freie Loch zeigt direkt nach unten auf die Wasserlinie.")>

<OBJECT DETAIL-MEMO (IN ADMINISTRATIVE-WING) (DESC "Memo")
    (SYNONYM MEMO MEMORANDUM) (ADJECTIVE PERSONAL GETIPPT)
    (FLAGS NDESCBIT READBIT) (INTERACTIONS "")
    (TEXT "Die Schreibkraft hat das Wort NICHT nachgebessert. Das O hat ein winziges Loch direkt durch das Papier gestanzt.")
    (ACTION DETAIL-MEMO-F)>

<OBJECT DETAIL-NAMEPLATE (IN DIRECTORS-OFFICE) (DESC "Namensschild")
    (SYNONYM NAMENSSCHILD SCHILD) (ADJECTIVE MESSING PORTRAT)
    (FLAGS NDESCBIT READBIT) (INTERACTIONS "")
    (TEXT "Das Schlussdatum ist tiefer eingeritzt als der Rest. Es wurde hinzugefügt, nachdem die Platte bereits am Rahmen verschraubt war.")
    (ACTION DETAIL-NAMEPLATE-F)>

<OBJECT DETAIL-BRASS-DOME (IN BELL) (DESC "Messingdom")
    (SYNONYM DOM RIM) (ADJECTIVE MESSING GLOCKE)
    (SIZE 0) (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Ein heller Kratzer auf der Innenseite zeigt, wo der Hammer auftrifft. Der Rest des Messings ist grün geworden.")
    (ACTION DETAIL-BRASS-DOME-F)>

<OBJECT DETAIL-CARVED-SYMBOLS (IN CHAPEL) (DESC "geschnitzte Symbole")
    (SYNONYM SYMBOLE SCHNITTE MARKIERUNGEN SYMBOL) (ADJECTIVE GESCHNITZT SELTSAM)
    (FLAGS NDESCBIT READBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Derselbe gebogene Strich beginnt jede Markierung. An den Kirchenbänken ist er deutlich zu sehen, wo ein Ärmel das Holz glatt gerieben hat.")
    (ACTION DETAIL-CARVED-SYMBOLS-F)>

<OBJECT BOOK-HOLLOW (IN HOLLOW-BOOK) (DESC "geklebte Seiten")
    (SYNONYM SEITEN HOHLRAUM UMRISS) (ADJECTIVE GEKLEBT ROSTIG)
    (SIZE 0) (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (ACTION BOOK-HOLLOW-F)>

<OBJECT CROSS-LINING (IN WOODEN-BOX) (DESC "Kassettenfutter")
    (SYNONYM FUTTER HOHLRAUM ABDRUCK) (ADJECTIVE KASTEN KREUZFORMIG)
    (SIZE 0) (FLAGS NDESCBIT) (INTERACTIONS "")
    (ACTION CROSS-LINING-F)>

<OBJECT KEY-TAG (IN SAFE-KEY) (DESC "nummerierter Anhänger")
    (SYNONYM ANHANGER NUMMER ETIKETT) (ADJECTIVE NUMMERIERT GESTEMPELT)
    (SIZE 0) (FLAGS NDESCBIT READBIT) (INTERACTIONS "")
    (TEXT "Die Zahl ist direkt durch das dünne Blech gestanzt. Auf der Rückseite kann man die kleinen erhabenen Kurven der beiden Nullen fühlen.")
    (ACTION KEY-TAG-F)>

<OBJECT CROSS-ETCHING (IN ANCIENT-RELIC) (DESC "Silbergravur")
    (SYNONYM GRAVUR LINIEN) (ADJECTIVE SILBER GRAVIERT)
    (SIZE 0) (FLAGS NDESCBIT READBIT) (INTERACTIONS "")
    (TEXT "Neige das Kreuz und eine Linie leuchtet, während die Nachbarlinie schwarz wird. Das Muster scheint sich zu bewegen, selbst wenn deine Hand ruhig ist.")
    (ACTION CROSS-ETCHING-F)>

; === SZENERIE, DIE DIE RAUMBESCHREIBUNGEN BENENNEN ===

<OBJECT HALL-DUST (IN SANITARIUM-ENTRANCE) (DESC "Puderstaub")
    (SYNONYM STAUB FUSSABDRUCKE FUSSABDRUCK ABDRUCKE) (ADJECTIVE PUDER WEISS)
    (FLAGS NDESCBIT) (ACTION HALL-DUST-F)>

<OBJECT RECEPTION-FIREPLACE (IN RECEPTION-ROOM) (DESC "Kamin")
    (SYNONYM KAMIN ROST FEUERSTELLE SCHORNSTEIN) (ADJECTIVE KALT EISEN)
    (FLAGS NDESCBIT) (ACTION RECEPTION-FIREPLACE-F)>

<OBJECT THEATER-EXIT (IN OPERATING-THEATER) (DESC "hängende Tür")
    (SYNONYM TUR TUER) (ADJECTIVE HANGEND SUD KLEMMT)
    (FLAGS NDESCBIT) (ACTION THEATER-EXIT-F)>

<OBJECT WARD-CURTAINS (IN PATIENT-WARD) (DESC "zerfetzte Vorhänge")
    (SYNONYM VORHANGE VORHANG TRENNWÄNDE) (ADJECTIVE ZERISSEN GRAU)
    (FLAGS NDESCBIT PLURALBIT) (ACTION WARD-CURTAINS-F)>

<OBJECT HYDRO-TILES (IN HYDROTHERAPY-ROOM) (DESC "weiße Fliesen")
    (SYNONYM FLIESEN FLIESE) (ADJECTIVE WEISS GERISSEN)
    (FLAGS NDESCBIT PLURALBIT) (ACTION HYDRO-TILES-F)>

<OBJECT OFFICE-RUG (IN DIRECTORS-OFFICE) (DESC "abgenutzter Teppich")
    (SYNONYM TEPPICH LAUFER) (ADJECTIVE ABGENUTZT PERSISCH)
    (FLAGS NDESCBIT) (ACTION OFFICE-RUG-F)>

<OBJECT CAFETERIA-FURNITURE (IN CAFETERIA) (DESC "gestapelte Stühle")
    (SYNONYM STUHLE STUHL TISCHE TISCH) (ADJECTIVE GESTAPELT KANTINE)
    (FLAGS NDESCBIT PLURALBIT) (ACTION CAFETERIA-FURNITURE-F)>

<OBJECT GARDEN-PATH (IN OVERGROWN-GARDEN) (DESC "Steinweg")
    (SYNONYM WEG WEGE PFLASTERSTEINE) (ADJECTIVE STEIN GARTEN)
    (FLAGS NDESCBIT) (ACTION GARDEN-PATH-F)>

<OBJECT CHAPEL-EXTERIOR (IN OVERGROWN-GARDEN) (DESC "steinerne Kapelle")
    (SYNONYM KAPELLE) (ADJECTIVE KLEIN STEIN)
    (FLAGS NDESCBIT) (ACTION CHAPEL-EXTERIOR-F)>

;"Aufnahme, Wirtschaftsflügel und Nachtpersonal führten verschiedene Unterlagen."

<ROOM RECORDS-ANNEX
	(IN ROOMS) (DESC "Aktenbüro") (FLAGS RLANDBIT ONBIT)
	(LDESC "Dies ist das Aktenbüro. Feuchtigkeit hat eine Ecke eines Übergabescheins angehoben. Eine Routingplatine hängt tief genug, um sie von einem Rollstuhl aus zu lesen. Die Aufnahme liegt nördlich, das Lesezimmer östlich und der Empfang südlich.")
	(NORTH TO INTAKE-OFFICE) (EAST TO READING-ROOM) (SOUTH TO RECEPTION-ROOM)>

<ROOM INTAKE-OFFICE
	(IN ROOMS) (DESC "Aufnahmebüro") (FLAGS RLANDBIT ONBIT)
	(LDESC "Dies ist das Aufnahmebüro. Das Aufnahmeregister ist so aufgequollen, dass seine Deckel sich kaum noch schließen. Der Indexraum liegt östlich und das Aktenbüro südlich.")
	(EAST TO INDEX-ROOM) (SOUTH TO RECORDS-ANNEX)>

<ROOM INDEX-ROOM
	(IN ROOMS) (DESC "Indexzimmer") (FLAGS RLANDBIT ONBIT)
	(LDESC "Du bist im Indexzimmer. Der Karteikartenkatalog riecht nach Zeder und feuchter Wolle. Seine Trennkarten sind nach Wörtern statt nach Zahlen oder Namen eingeteilt. Die Aufnahme liegt westlich und das Lesezimmer südlich.")
	(WEST TO INTAKE-OFFICE) (SOUTH TO READING-ROOM)>

<ROOM READING-ROOM
	(IN ROOMS) (DESC "Lesezimmer") (FLAGS RLANDBIT ONBIT)
	(LDESC "Dies ist das Lesezimmer für das Personal. Die Lesunterlage liegt flach bis auf eine erhabene Naht entlang einer Kante. Das Indexzimmer liegt nördlich, das Aktenbüro westlich und der Operationssaal südlich.")
	(NORTH TO INDEX-ROOM) (WEST TO RECORDS-ANNEX) (SOUTH TO OPERATING-THEATER)>

<ROOM LINEN-LANDING
	(IN ROOMS) (DESC "Wäscheflur") (FLAGS RLANDBIT)
	(LDESC "Dies ist der Wäscheflur. Der alte Geruch heißer Baumwolle hängt noch in der Luft. Ein Serviceschild schwingt im Zugwind aus dem Schaltkabinenraum nördlich. Die Hydrotherapie liegt zurück westlich.")
	(NORTH TO SERVICE-SWITCHROOM) (WEST TO HYDROTHERAPY-ROOM)>

<ROOM SERVICE-SWITCHROOM
	(IN ROOMS) (DESC "Schaltkabinenraum") (FLAGS RLANDBIT)
	(ACTION BLACKWOOD-SWITCHROOM-F)
	(SOUTH TO LINEN-LANDING)
	(EAST TO CABLE-GALLERY IF BLACKWOOD-SERVICE-HATCH IS OPEN ELSE "Die Serviceluke in der Ostwand ist geschlossen.")>

<ROOM CABLE-GALLERY
	(IN ROOMS) (DESC "Kabelgang") (FLAGS RLANDBIT)
	(LDESC "Dies ist der Kabelgang. Ein Emailleverbindungsetikett hängt über einem Überwachungshebel. Man kann die Rohre des Krankenhauses hier deutlich hören und fast nichts anderes. Das Abhörzimmer liegt nördlich, und der Schaltkabinenraum liegt durch die Luke westlich.")
	(GLOBAL BLACKWOOD-SERVICE-HATCH)
	(NORTH TO LISTENING-ROOM) (WEST TO SERVICE-SWITCHROOM)>

<ROOM LISTENING-ROOM
	(IN ROOMS) (DESC "Abhörzimmer") (FLAGS RLANDBIT)
	(LDESC "Du bist in einem schmalen Abhörzimmer. Wenn du dein Gewicht verlagern, macht der Boden kein Geräusch. Eine Zeugenspule ist bereit zu drehen. Der Kabelgang liegt zurück südlich.")
	(SOUTH TO CABLE-GALLERY)>

<ROOM NIGHT-OFFICE
	(IN ROOMS) (DESC "Nachtbüro") (FLAGS RLANDBIT ONBIT)
	(LDESC "Dies ist das Nachtbüro. Ein Schichtplan rollt sich auf sich selbst zusammen, und die Ränder eines Dienstnotizbuchs sind von Benutzung dunkel. Das Zeugenzimmer liegt nördlich, und die Personalunterkünfte liegen westlich.")
	(NORTH TO TESTIMONY-ROOM) (WEST TO STAFF-QUARTERS)>

<ROOM TESTIMONY-ROOM
	(IN ROOMS) (DESC "Zeugenzimmer") (FLAGS RLANDBIT ONBIT)
	(ACTION BLACKWOOD-TESTIMONY-ROOM-F)
	(SOUTH TO NIGHT-OFFICE)
	(WEST TO OVERGROWN-GARDEN IF BLACKWOOD-GARDEN-SHUTTER IS OPEN ELSE "Der Gartenladen ist verriegelt.")>

<OBJECT BLACKWOOD-TRANSFER-SLIP
	(IN RECORDS-ANNEX) (DESC "Übergabeschein") (SYNONYM SCHEIN) (ADJECTIVE ÜBERGABE)
	(FLAGS NDESCBIT READBIT) (ACTION BLACKWOOD-TRANSFER-F)>

<OBJECT BLACKWOOD-ROUTING-BOARD
	(IN RECORDS-ANNEX) (DESC "Routingplatine") (SYNONYM PLATINE) (ADJECTIVE ROUTING)
	(FLAGS NDESCBIT READBIT) (ACTION BLACKWOOD-ROUTING-F)>

<OBJECT BLACKWOOD-ADMISSION-LEDGER
	(IN INTAKE-OFFICE) (DESC "Aufnahmeregister") (SYNONYM REGISTER) (ADJECTIVE AUFNAHME)
	(FLAGS NDESCBIT READBIT) (ACTION BLACKWOOD-ADMISSION-F)>

<OBJECT BLACKWOOD-CARD-INDEX
	(IN INDEX-ROOM) (DESC "Karteikartenkatalog") (SYNONYM KATALOG KARTEN) (ADJECTIVE KARTEI)
	(FLAGS NDESCBIT) (ACTION BLACKWOOD-INDEX-F)>

<OBJECT BLACKWOOD-WARD-RECEIPT
	(IN INDEX-ROOM) (DESC "Stationsquittung") (SYNONYM QUITTUNG) (ADJECTIVE STATION)
	(FLAGS INVISIBLE TAKEBIT READBIT) (ACTION BLACKWOOD-RECEIPT-F)>

<OBJECT BLACKWOOD-READING-BLOTTER
	(IN READING-ROOM) (DESC "Lesunterlage") (SYNONYM UNTERLAGE) (ADJECTIVE LES)
	(FLAGS NDESCBIT) (ACTION BLACKWOOD-BLOTTER-F)>

<OBJECT BLACKWOOD-CARBON-ORDER
	(IN READING-ROOM) (DESC "Kohlepapierdurchschlag") (SYNONYM DURCHSCHLAG) (ADJECTIVE KOHLEPAPIER)
	(FLAGS INVISIBLE TAKEBIT READBIT) (ACTION BLACKWOOD-ORDER-F)>

<OBJECT BLACKWOOD-SERVICE-TAG
	(IN LINEN-LANDING) (DESC "Serviceschild") (SYNONYM SCHILD) (ADJECTIVE SERVICE)
	(FLAGS NDESCBIT READBIT) (ACTION BLACKWOOD-SERVICE-TAG-F)>

<OBJECT BLACKWOOD-RETURN-SELECTOR
	(IN SERVICE-SWITCHROOM) (DESC "Rückgabeselektor") (SYNONYM SELEKTOR) (ADJECTIVE RÜCKGABE)
	(FLAGS NDESCBIT TURNBIT) (ACTION BLACKWOOD-SELECTOR-F)>

<OBJECT BLACKWOOD-SERVICE-HATCH
	(IN SERVICE-SWITCHROOM) (DESC "Serviceluke") (SYNONYM LUKE) (ADJECTIVE SERVICE)
	(FLAGS NDESCBIT DOORBIT) (ACTION BLACKWOOD-HATCH-F)>

<OBJECT BLACKWOOD-JUNCTION-LABEL
	(IN CABLE-GALLERY) (DESC "Verbindungsetikett") (SYNONYM ETIKETT) (ADJECTIVE VERBINDUNG EMAILLE)
	(FLAGS NDESCBIT READBIT) (ACTION BLACKWOOD-JUNCTION-F)>

<OBJECT BLACKWOOD-MONITOR-LEVER
	(IN CABLE-GALLERY) (DESC "Überwachungshebel") (SYNONYM HEBEL) (ADJECTIVE ÜBERWACHUNG)
	(FLAGS NDESCBIT TURNBIT) (ACTION BLACKWOOD-MONITOR-F)>

<OBJECT BLACKWOOD-WITNESS-REEL
	(IN LISTENING-ROOM) (DESC "Zeugenspule") (SYNONYM SPULE) (ADJECTIVE ZEUGEN)
	(FLAGS NDESCBIT TURNBIT) (ACTION BLACKWOOD-REEL-F)>

<OBJECT BLACKWOOD-SHIFT-ROSTER
	(IN NIGHT-OFFICE) (DESC "Schichtplan") (SYNONYM PLAN) (ADJECTIVE SCHICHT)
	(FLAGS NDESCBIT READBIT) (ACTION BLACKWOOD-ROSTER-F)>

<OBJECT BLACKWOOD-DUTY-NOTEBOOK
	(IN NIGHT-OFFICE) (DESC "Dienstnotizbuch") (SYNONYM NOTIZBUCH) (ADJECTIVE DIENST)
	(FLAGS NDESCBIT READBIT) (ACTION BLACKWOOD-DUTY-F)>

<OBJECT BLACKWOOD-WITNESS-REGISTER
	(IN TESTIMONY-ROOM) (DESC "Zeugenregister") (SYNONYM REGISTER) (ADJECTIVE ZEUGEN)
	(FLAGS NDESCBIT READBIT) (ACTION BLACKWOOD-REGISTER-F)>

<OBJECT BLACKWOOD-WITNESS-STATEMENT
	(IN TESTIMONY-ROOM) (DESC "Zeugenaussage") (SYNONYM AUSSAGE ZEUGNIS) (ADJECTIVE ZEUGEN)
	(FLAGS INVISIBLE TAKEBIT READBIT) (ACTION BLACKWOOD-STATEMENT-F)>

<OBJECT BLACKWOOD-GARDEN-SHUTTER
	(IN TESTIMONY-ROOM) (DESC "Gartenladen") (SYNONYM LADEN RIEGEL) (ADJECTIVE GARTEN)
	(FLAGS NDESCBIT DOORBIT) (ACTION BLACKWOOD-SHUTTER-F)>

; === Spielbare Erweiterungseinrichtungen ===

; === DIE DIENSTSTRASSE ===

<OBJECT BH-TICKET-LODGE-PROP
 (IN BH-TICKET-LODGE) (DESC "Messingleiste") (SYNONYM LEISTE) (ADJECTIVE MESSING)
 (FLAGS NDESCBIT) (ACTION BH-TICKET-LODGE-PROP-F)>

<OBJECT BH-VEHICLE-WASH-PROP
 (IN BH-VEHICLE-WASH) (DESC "Metallrinne") (SYNONYM RINNE ABFLUSS) (ADJECTIVE METALL)
 (FLAGS NDESCBIT) (ACTION BH-VEHICLE-WASH-PROP-F)>

<OBJECT BH-COVERED-WALK-PROP
 (IN BH-COVERED-WALK) (DESC "Leinwandhaube") (SYNONYM HAUBE STOFF) (ADJECTIVE LEINWAND)
 (FDESC "Eine Leinwandhaube hat sich am rostigen Haken verfangen.") (FLAGS TAKEBIT) (ACTION BH-COVERED-WALK-PROP-F)>

<OBJECT BH-WAITING-SHELTER-PROP
 (IN BH-WAITING-SHELTER) (DESC "Eichenbank") (SYNONYM BANK SITZ SITZE) (ADJECTIVE EICHE)
 (FLAGS NDESCBIT) (ACTION BH-WAITING-SHELTER-PROP-F)>

<OBJECT BH-LAMP-NICHE-PROP
 (IN BH-LAMP-NICHE) (DESC "Glaslaterne") (SYNONYM LATERNE LAMPE) (ADJECTIVE GLAS)
 (FLAGS NDESCBIT) (ACTION BH-LAMP-NICHE-PROP-F)>

<OBJECT BH-STILE-YARD-PROP
 (IN BH-STILE-YARD) (DESC "Eisenzähler") (SYNONYM ZAHLER STREIFEN) (ADJECTIVE EISEN)
 (FLAGS NDESCBIT READBIT) (ACTION BH-STILE-YARD-PROP-F)>

<OBJECT BH-PORTER-S-BOOTH-PROP
 (IN BH-PORTER-S-BOOTH) (DESC "kleines Buch") (SYNONYM BUCH VERSAND) (ADJECTIVE KLEIN)
 (FLAGS NDESCBIT READBIT) (ACTION BH-PORTER-S-BOOTH-PROP-F)>

<OBJECT BH-STABLE-STORE-PROP
 (IN BH-STABLE-STORE) (DESC "Eisenmarke") (SYNONYM MARKE TOKEN) (ADJECTIVE EISEN)
 (FDESC "Du kannst hier eine Eisenmarke greifen.") (FLAGS TAKEBIT) (ACTION BH-STABLE-STORE-PROP-F)>

<OBJECT BH-BOUNDARY-BELL-PROP
 (IN BH-BOUNDARY-BELL) (DESC "Grenzglocke") (SYNONYM GLOCKE BUDDLEIA) (ADJECTIVE GRENZ)
 (FLAGS OPENBIT)
 (DESCFCN BH-BOUNDARY-BELL-DESC)
 (CONTFCN BH-BOUNDARY-BELL-CONT)
 (ACTION BH-BOUNDARY-BELL-PROP-F)>

<OBJECT BH-WOOD-PILE-PROP
 (IN BH-WOOD-PILE) (DESC "Holzklotz") (SYNONYM KLOTZ PFOSTEN) (ADJECTIVE HOLZERN)
 (FLAGS NDESCBIT) (ACTION BH-WOOD-PILE-PROP-F)>

; === WÄSCHEREI UND NÄHEREI ===

<OBJECT BH-LAUNDRY-PORCH-PROP
 (IN BH-LAUNDRY-PORCH) (DESC "verbogener Haken") (SYNONYM HAKEN) (ADJECTIVE VERBOGEN)
 (FLAGS NDESCBIT) (ACTION BH-LAUNDRY-PORCH-PROP-F)>

<OBJECT BH-DYE-ROOM-PROP
 (IN BH-DYE-ROOM) (DESC "grüner Bottich") (SYNONYM BOTTICH TROG) (ADJECTIVE GRUN)
 (FLAGS NDESCBIT) (ACTION BH-DYE-ROOM-PROP-F)>

<OBJECT BH-SEWING-ROOM-PROP
 (IN BH-SEWING-ROOM) (DESC "Holzrahmen") (SYNONYM RAHMEN SCHABLONE EINLAGE) (ADJECTIVE HOLZERN)
 (FLAGS NDESCBIT) (ACTION BH-SEWING-ROOM-PROP-F)>

<OBJECT BH-PRESS-ROOM-PROP
 (IN BH-PRESS-ROOM) (DESC "schmale Presse") (SYNONYM PRESSE TRETWERK) (ADJECTIVE SCHMAL)
 (FLAGS NDESCBIT) (ACTION BH-PRESS-ROOM-PROP-F)>

<OBJECT BH-IRONING-BAY-PROP
 (IN BH-IRONING-BAY) (DESC "weißes Tuch") (SYNONYM TUCH) (ADJECTIVE WEISS)
 (FLAGS NDESCBIT) (ACTION BH-IRONING-BAY-PROP-F)>

<OBJECT BH-REPAIR-ALCOVE-PROP
 (IN BH-REPAIR-ALCOVE) (DESC "rotes Kissen") (SYNONYM KISSEN STICKPROBE) (ADJECTIVE ROT)
 (FLAGS NDESCBIT) (ACTION BH-REPAIR-ALCOVE-PROP-F)>

<OBJECT BH-SOAP-VAULT-PROP
 (IN BH-SOAP-VAULT) (DESC "Eisenform") (SYNONYM FORM) (ADJECTIVE EISEN)
 (FLAGS NDESCBIT) (ACTION BH-SOAP-VAULT-PROP-F)>

<OBJECT BH-BUTTON-SHOP-PROP
 (IN BH-BUTTON-SHOP) (DESC "Messingknopf") (SYNONYM KNOPF) (ADJECTIVE MESSING)
 (FDESC "Du kannst hier einen Messingknopf greifen.") (FLAGS TAKEBIT) (ACTION BH-BUTTON-SHOP-PROP-F)>

<OBJECT BH-DRYING-RIG-PROP
 (IN BH-DRYING-RIG) (DESC "Leinwandabzug") (SYNONYM ABZUG KOPIE) (ADJECTIVE LEINWAND)
 (FLAGS NDESCBIT READBIT) (ACTION BH-DRYING-RIG-PROP-F)>

<OBJECT BH-LOCKERS-LANDING-PROP
 (IN BH-LOCKERS-LANDING) (DESC "gebogene Platte") (SYNONYM PLATTE SPIND) (ADJECTIVE GEBOGEN)
 (FLAGS NDESCBIT) (ACTION BH-LOCKERS-LANDING-PROP-F)>

; === STRITTIGER MESSBEREICH ===

<OBJECT BH-EXAMINATION-ANNEX-PROP
 (IN BH-EXAMINATION-ANNEX) (DESC "Metallhaube") (SYNONYM HAUBE LAMPE) (ADJECTIVE METALL)
 (FLAGS NDESCBIT TURNBIT) (ACTION BH-EXAMINATION-ANNEX-PROP-F)>

<OBJECT BH-HEARING-CORRIDOR-PROP
 (IN BH-HEARING-CORRIDOR) (DESC "Sprachrohr") (SYNONYM ROHR) (ADJECTIVE SPRACH)
 (FLAGS NDESCBIT) (ACTION BH-HEARING-CORRIDOR-PROP-F)>

<OBJECT BH-LENS-ROOM-PROP
 (IN BH-LENS-ROOM) (DESC "Glaslinse") (SYNONYM LINSE) (ADJECTIVE GLAS)
 (FLAGS NDESCBIT TURNBIT) (ACTION BH-LENS-ROOM-PROP-F)>

<OBJECT BH-PROOF-CHAMBER-PROP
 (IN BH-PROOF-CHAMBER) (DESC "Lederauflage") (SYNONYM AUFLAGE KLEMME) (ADJECTIVE LEDER)
 (FLAGS NDESCBIT) (ACTION BH-PROOF-CHAMBER-PROP-F)>

<OBJECT BH-NEGATIVE-STORE-PROP
 (IN BH-NEGATIVE-STORE) (DESC "schwarze Schublade") (SYNONYM SCHUBLADE NEGATIV) (ADJECTIVE SCHWARZ)
 (FLAGS NDESCBIT) (ACTION BH-NEGATIVE-STORE-PROP-F)>

<OBJECT BH-FILM-BATH-PROP
 (IN BH-FILM-BATH) (DESC "schmale Schale") (SYNONYM SCHALE) (ADJECTIVE SCHMAL)
 (FLAGS NDESCBIT) (ACTION BH-FILM-BATH-PROP-F)>

<OBJECT BH-TRACE-ALCOVE-PROP
 (IN BH-TRACE-ALCOVE) (DESC "grüne Platte") (SYNONYM PLATTE) (ADJECTIVE GRUN)
 (FLAGS NDESCBIT) (ACTION BH-TRACE-ALCOVE-PROP-F)>

<OBJECT BH-STILL-ROOM-PROP
 (IN BH-STILL-ROOM) (DESC "warme Karte") (SYNONYM KARTE) (ADJECTIVE WARM)
 (FLAGS NDESCBIT READBIT) (ACTION BH-STILL-ROOM-PROP-F)>

<OBJECT BH-TANG-LANDING-PROP
 (IN BH-TANG-LANDING) (DESC "Eisendraht") (SYNONYM DRAHT SPULE) (ADJECTIVE EISEN)
 (FLAGS NDESCBIT) (ACTION BH-TANG-LANDING-PROP-F)>

<OBJECT BH-SEALED-RECORDS-PROP
 (IN BH-SEALED-RECORDS) (DESC "zerrissene Hülle") (SYNONYM HULLE PERGAMENT) (ADJECTIVE ZERRISSEN)
 (FLAGS NDESCBIT) (ACTION BH-SEALED-RECORDS-PROP-F)>

; === GARTENREFUGIEN ===

<OBJECT BH-SUNDIAL-WALK-PROP
 (IN BH-SUNDIAL-WALK) (DESC "gemeißelte Sonnenuhr") (SYNONYM SONNENUHR ZIFFERBLATT) (ADJECTIVE GEMEISSELT)
 (FLAGS NDESCBIT TURNBIT) (ACTION BH-SUNDIAL-WALK-PROP-F)>

<OBJECT BH-CLOISTER-SEAT-PROP
 (IN BH-CLOISTER-SEAT) (DESC "Holzsitzfläche") (SYNONYM SITZFLACHE KREIDE) (ADJECTIVE HOLZERN)
 (FLAGS NDESCBIT) (ACTION BH-CLOISTER-SEAT-PROP-F)>

<OBJECT BH-SEED-HOUSE-PROP
 (IN BH-SEED-HOUSE) (DESC "grünes Tablett") (SYNONYM TABLETT BEHALTER) (ADJECTIVE GRUN)
 (FLAGS NDESCBIT) (ACTION BH-SEED-HOUSE-PROP-F)>

<OBJECT BH-RAIN-COURT-PROP
 (IN BH-RAIN-COURT) (DESC "Eisenkette") (SYNONYM KETTE) (ADJECTIVE EISEN)
 (FLAGS NDESCBIT) (ACTION BH-RAIN-COURT-PROP-F)>

<OBJECT BH-LETTER-BENCH-PROP
 (IN BH-LETTER-BENCH) (DESC "gelber Umschlag") (SYNONYM UMSCHLAG) (ADJECTIVE GELB)
 (FDESC "Du kannst hier einen gelben Umschlag greifen.") (FLAGS TAKEBIT) (ACTION BH-LETTER-BENCH-PROP-F)>

<OBJECT BH-EVENING-ROOM-PROP
 (IN BH-EVENING-ROOM) (DESC "weiße Halterung") (SYNONYM HALTERUNG) (ADJECTIVE WEISS)
 (FLAGS NDESCBIT) (ACTION BH-EVENING-ROOM-PROP-F)>

<OBJECT BH-NIGHT-SHELTER-PROP
 (IN BH-NIGHT-SHELTER) (DESC "Holzbrett") (SYNONYM BRETT REGISTER) (ADJECTIVE HOLZERN)
 (FLAGS NDESCBIT READBIT) (ACTION BH-NIGHT-SHELTER-PROP-F)>

<OBJECT BH-CHAPEL-PATH-PROP
 (IN BH-CHAPEL-PATH) (DESC "Gartenanlegestelle") (SYNONYM ANLEGESTELLE SEIL) (ADJECTIVE GARTEN)
 (FLAGS NDESCBIT) (ACTION BH-CHAPEL-PATH-PROP-F)>

<OBJECT BH-TIN-SHED-PROP
 (IN BH-TIN-SHED) (DESC "rostiger Riegel") (SYNONYM RIEGEL) (ADJECTIVE ROSTIG)
 (FLAGS NDESCBIT) (ACTION BH-TIN-SHED-PROP-F)>

<OBJECT BH-BACK-WALL-PROP
 (IN BH-BACK-WALL) (DESC "Holzstrebe") (SYNONYM STREBE) (ADJECTIVE HOLZERN)
 (FLAGS NDESCBIT) (ACTION BH-BACK-WALL-PROP-F)>

;"Besuchsgangeinrichtungen. Das Wandblatt hält Materialien; es ist keine Ausgangstür."
<OBJECT BH-VISIT-NAILS (IN BH-VISIT-APRON) (DESC "blanke Nagelköpfe")
 (SYNONYM NAGELKÖPFE NAGEL KOPFE) (ADJECTIVE BLANK)
 (FLAGS NDESCBIT PLURALBIT) (ACTION BH-VISIT-NAILS-F)>

<OBJECT BH-VISIT-OAK (IN BH-VISIT-COBBLES) (DESC "Eichenhandgriff")
 (SYNONYM HANDGRIFF EICHE GRIFF) (ADJECTIVE ABGENUTZT EICHE)
 (FLAGS NDESCBIT) (ACTION BH-VISIT-OAK-F)>

<OBJECT BH-VISIT-SHELF (IN BH-VISIT-SHOES) (DESC "Regale")
 (SYNONYM REGAL REGALE HALTERUNG)
 (FLAGS NDESCBIT PLURALBIT) (ACTION BH-VISIT-SHELF-F)>

<OBJECT BH-VISIT-CLOG (IN BH-VISIT-SHOES) (DESC "Kinderschuh")
 (SYNONYM SCHUH SCHUHWERK KLOTSCHEN) (ADJECTIVE KIND KLEIN)
 (FLAGS TAKEBIT) (SIZE 2)
 (FDESC "Ein Filzklotschen wurde auf die Seite gelegt, damit die harte Sohle vom Regal freikommt.")
 (ACTION BH-VISIT-CLOG-F)>

<OBJECT BH-VISIT-SEAT (IN BH-VISIT-BENCH) (DESC "Bank")
 (SYNONYM BANK SITZ)
 (FLAGS NDESCBIT) (ACTION BH-VISIT-SEAT-F)>

<OBJECT BH-VISIT-LEAF (IN BH-VISIT-HINGE) (DESC "hölzerne Trennwand")
 (SYNONYM TRENNWAND WANDBLATT PLATTE) (ADJECTIVE HOLZERN)
 (FLAGS CONTBIT OPENBIT) (CAPACITY 4)
 (DESCFCN BH-VISIT-LEAF-DESC) (ACTION BH-VISIT-LEAF-F)>

<OBJECT BH-VISIT-PINE (IN BH-VISIT-SILL) (DESC "Kiefernschwelle")
 (SYNONYM SCHWELLE KIEFER SIMS)
 (FLAGS NDESCBIT) (ACTION BH-VISIT-PINE-F)>

<OBJECT BH-VISIT-MAT (IN BH-VISIT-PORCH) (DESC "trockenes Rechteck")
 (SYNONYM RECHTECK MATTE UMRISS STEIN) (ADJECTIVE TROCKEN KAHL)
 (FLAGS NDESCBIT) (ACTION BH-VISIT-MAT-F)>
