<ROOM WORKSHOP-FLOOR
      (IN ROOMS)
      (DESC "Werkstattboden")
      (ACTION WORKSHOP-FLOOR-FCN)
      (EAST TO TOOL-BENCH)
      (NORTH TO SNOWY-ALLEY)
      (UP TO STORAGE-LOFT IF LADDER-OILED)
      (IN TO TOLLIVER-STUDY IF STUDY-ACCESS)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL WORKSHOP-BUILDING TOPIC-TOLLIVER TOPIC-KEY)>

<ROOM WORKBENCH-TOP
      (IN ROOMS)
      (DESC "Werkbankoberfläche")
      (ACTION WORKBENCH-TOP-FCN)
      (DOWN PER WORKBENCH-DOWN-EXIT)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL WORKBENCH TOPIC-TOLLIVER)
      (UP PER WT-BENCH-ROUNDS)>

<ROOM TOOL-BENCH
      (IN ROOMS)
      (DESC "Werkzeugbank")
      (LDESC "Pip riecht den Lack. Neben einer provisorischen Treppe zur Arbeitsplatte hängt ein Regal mit winzigen Werkzeugen. Der Werkstattboden liegt im Westen.")
      (WEST TO WORKSHOP-FLOOR)
      (UP TO COUNTERTOP IF BERTRAND-WOUND)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL TOPIC-TOLLIVER TOPIC-KEY)>

<ROOM COUNTERTOP
      (IN ROOMS)
      (DESC "Arbeitsplatte")
      (LDESC "Mondlicht glitzert auf der Spielzeugvitrine am Fenster. Der Werkstattboden scheint weit entfernt. Die provisorischen Stufen führen hinunter zur Werkzeugbank.")
      (DOWN TO TOOL-BENCH)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL WORKSHOP-BUILDING TOPIC-TOLLIVER TOPIC-KEY TOPIC-FOX)>

<ROOM STORAGE-LOFT
      (IN ROOMS) (ACTION STORAGE-LOFT-LOOK)
      (DESC "Lagerboden")
      (LDESC "Auf dem Dachboden steht ein Pappkarton. Ein roter Vorhang markiert den Weg hinauf zum Spielzeugtheater. Die Leiter führt zurück auf den Werkstattboden.")
      (DOWN TO WORKSHOP-FLOOR)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL TOPIC-TOLLIVER)
      (UP TO WT-RAFTER-NOOK)>

<ROOM SNOWY-ALLEY
      (IN ROOMS)
      (DESC "Schneegasse")
      (LDESC "Winzige Fußspuren durchqueren den Schnee der engen Gasse und führen nach Osten zum Uhrenplatz. Im Süden geht es durch die Tierklappe zurück zur Werkstatt.")
      (SOUTH TO WORKSHOP-FLOOR)
      (EAST TO CLOCK-SQUARE)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL WORKSHOP-BUILDING MOON TOWN TOPIC-FOX)>

<ROOM CLOCK-SQUARE
      (IN ROOMS)
      (DESC "Uhrenplatz")
      (LDESC "Zinnlaternen flackern auf dem Uhrenplatz. Eine Leiter führt hinauf in ihr bernsteinfarbenes Licht. Die verschneite Gasse liegt im Westen, die Briefkastenecke im Osten und der Schrottplatz im Süden.")
      (WEST TO SNOWY-ALLEY)
      (EAST TO MAILBOX-CORNER)
      (SOUTH TO SCRAP-YARD)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MOON TOWN TOPIC-FOX TOPIC-TOLLIVER BAKERY)
      (UP TO WT-LADDER-OF-AMBER)>

<ROOM MAILBOX-CORNER
      (IN ROOMS)
      (DESC "Briefkastenecke")
      (LDESC "Fuchsspuren führen von dieser stillen Ecke zurück zum Uhrenplatz im Westen. Schmelzwasser läuft hinunter zum Sortierplatz. Auf einer Ladentür im Norden ist neben dem Riegel eine Pfote abgebildet.")
      (WEST TO CLOCK-SQUARE)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MOON TOWN TOPIC-FOX TOPIC-TOLLIVER FOOTPRINTS CLOCK-TOWER)
      (DOWN TO WT-WARM-POST-STEP)
      (NORTH TO WT-PORTER-WINDOW)>

<ROOM SCRAP-YARD
      (IN ROOMS)
      (DESC "Schrottplatz")
      (ACTION SCRAP-YARD-FCN)
      (NORTH TO CLOCK-SQUARE)
      (EAST TO FOX-DEN IF CART-MOVED)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MOON TOPIC-FOX)
      (DOWN TO WT-SWARF-STOOP)
      (WEST TO WT-TILTING-STAIR)>

<ROOM FOX-DEN
      (IN ROOMS)
      (DESC "Fuchsbau")
      (LDESC "Eine Spielzeugkerze beleuchtet die kleine Höhle zwischen den Kisten. Durch die Öffnung im Westen liegt der Schrottplatz.")
      (WEST TO SCRAP-YARD)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL TOPIC-TOLLIVER TOPIC-KEY TOPIC-FOX)>

<ROOM TOLLIVER-STUDY
      (IN ROOMS)
      (DESC "Tollivers Arbeitszimmer")
      (LDESC "Tollivers Holzstuhl ist leer. Der Schreibtisch riecht nach Lampenöl und Pfefferminze. Von der schmalen Treppe hinunter zum Herzen der Werkstatt kommt ein schwaches Ticken. Die Tür führt zurück auf den Werkstattboden.")
      (OUT TO WORKSHOP-FLOOR)
      (DOWN TO WORKSHOP-HEART)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL TOPIC-TOLLIVER TOPIC-KEY)>

<ROOM WORKSHOP-HEART
      (IN ROOMS)
      (DESC "Herz der Werkstatt")
      (ACTION WORKSHOP-HEART-FCN)
      (UP TO TOLLIVER-STUDY)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL TOPIC-TOLLIVER)>

; === OBJECTS: WORKSHOP-FLOOR ===

<OBJECT KEY-HOOK
        (IN WORKSHOP-FLOOR)
        (SYNONYM HOOK HAKEN SCHLÜSSELHAKEN SCHLUESSELHAKEN)
        (ADJECTIVE KEY BRASS EMPTY COLD)
        (DESC "Schlüsselhaken")
        (LDESC "Ein Schlüsselhaken hängt an der Wand.")
        (FLAGS NDESCBIT)
        (ACTION KEY-HOOK-F)>

<OBJECT WORKBENCH
        (IN WORKSHOP-FLOOR)
        (SYNONYM BENCH WORKBENCH TABLE GLINT GLINTS SHADOWS WERKBANK)
        (ADJECTIVE ENORM ENORME)
        (DESC "enorme Werkbank")
        (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT SEARCHBIT CLIMBBIT)
        (ACTION WORKBENCH-F)>

<OBJECT OIL-CAN
        (IN WORKSHOP-FLOOR)
        (SYNONYM CAN OILCAN OIL-CAN ÖLKANNE OELKANNE)
        (ADJECTIVE TINY COPPER OIL SMALL HALF-FULL)
        (DESC "winziges Ölkännchen aus Kupfer")
        (LDESC "Ein winziges Ölkännchen aus Kupfer liegt hier.")
        (FLAGS NDESCBIT TAKEBIT INVISIBLE)
        (SIZE 3)
        (ACTION OIL-CAN-F)>

<OBJECT SAWDUST
        (IN WORKSHOP-FLOOR)
        (SYNONYM SAWDUST DUST FLOOR BOARDS SÄGEMEHL SAEGEMEHL)
        (ADJECTIVE SOFT GOLDEN CEDAR WEICH WEICHES)
        (DESC "weiches Sägemehl")
        (LDESC "Weiches Sägemehl bedeckt die Dielen wie eine goldene Decke.")
        (FLAGS NDESCBIT)
        (ACTION SAWDUST-F)>

<OBJECT PET-DOOR
        (IN WORKSHOP-FLOOR)
        (SYNONYM DOOR PET FLAP TIERKLAPPE KLAPPE)
        (ADJECTIVE PET SMALL WOODEN WORKSHOP KLEIN KLEINE)
        (DESC "kleine Tierklappe")
        (INTERACTIONS "")
        (LDESC "In den unteren Teil der Werkstatttür ist eine kleine Tierklappe geschnitten.")
        (FLAGS NDESCBIT)
        (ACTION PET-DOOR-F)>

<OBJECT SWEEP-BROOM
        (IN WORKSHOP-FLOOR)
        (SYNONYM BROOM BRUSH BESEN)
        (ADJECTIVE TINY SWEEP WORN PIP WINZIG WINZIGER)
        (DESC "winziger Besen")
        (LDESC "Dein Besen liegt hier.")
        (FLAGS TAKEBIT NDESCBIT)
        (SIZE 4)
        (ACTION SWEEP-BROOM-F)>

<OBJECT CLOCK-FACE
        (IN WORKSHOP-FLOOR)
        (SYNONYM CLOCK CUCKOO STAIRS STAIRCASE WALL UHR KUCKUCKSUHR)
        (ADJECTIVE ALT ALTE)
        (DESC "alte Kuckucksuhr")
        (LDESC "Eine alte Kuckucksuhr hängt an der Wand und tickt sanft.")
        (FLAGS NDESCBIT)
        (ACTION CLOCK-FACE-F)>

<OBJECT KEY-STRING
        (IN WORKSHOP-FLOOR)
        (SYNONYM STRING CORD THREAD TWINE SCHNUR FADEN)
        (ADJECTIVE FRAYED DANGLING CHEWED AUSGEFRANST AUSGEFRANSTE)
        (DESC "ausgefranste Schnur")
        (LDESC "Hier liegt eine ausgefranste Schnur.")
        (FLAGS TAKEBIT NDESCBIT)
        (SIZE 1)
        (ACTION KEY-STRING-F)>

<OBJECT LOFT-LADDER
        (IN WORKSHOP-FLOOR)
        (SYNONYM LADDER LEITER KLAPPLEITER LOFTLEITER)
        (ADJECTIVE FOLDING LOFT WOODEN BROAD OILED)
        (DESC "Klappleiter")
        (INTERACTIONS "")
        (LDESC "Eine klappbare Holzleiter führt zum Dachboden. Ihr eiserner Hebemechanismus ist völlig verrostet.")
        (FLAGS NDESCBIT)
        (ACTION LOFT-LADDER-F)>

<OBJECT LADDER-MECH
        (IN WORKSHOP-FLOOR)
        (SYNONYM MECHANISM LIFT WINCH MECHANISMUS HEBEWERK)
        (ADJECTIVE ROSTIG ROSTIGER)
        (DESC "rostiger Leitermechanismus")
        (INTERACTIONS "")
        (LDESC "Der eiserne Hebemechanismus der Klappleiter sitzt vor Rost fest.")
        (FLAGS TURNBIT NDESCBIT)
        (ACTION LADDER-MECH-F)>

; === OBJECTS: TOOL-BENCH ===

<OBJECT BERTRAND
        (IN TOOL-BENCH)
        (SYNONYM NUTCRACKER BERTRAND SOLDIER CAPTAIN NUSSKNACKER)
        (ADJECTIVE BEMALT BEMALTER)
        (DESC "bemalter Nussknacker aus Holz")
        (INTERACTIONS "TELL:BERTRAND-KEY,KEY-HOOK,KEY-STRING,WORKSHOP-KEY,TOLLIVER-JOURNAL,LETTER,TOLLIVER-COAT,STUDY-JOURNAL")
        (LDESC "Ein bemalter hölzerner Nussknacker steht stramm, mitten im Schritt erstarrt.")
        (DESCFCN BERTRAND-DESC-F)
        (FLAGS ACTORBIT)
        (ACTION BERTRAND-F)>

<OBJECT BERTRAND-KEY
        (IN TOOL-BENCH)
        (SYNONYM KEY SCHLÜSSEL SCHLUESSEL AUFZIEHSCHLÜSSEL)
        (ADJECTIVE WINDING TINY BRASS NUTCRACKER LITTLE)
        (DESC "winziger Aufziehschlüssel")
        (LDESC "Auf dem Rücken des Nussknackers befindet sich ein winziger Messingschlüssel.")
        (FLAGS TAKEBIT NDESCBIT)
        (SIZE 2)
        (ACTION BERTRAND-KEY-F)>

<OBJECT VARNISH-POT
        (IN TOOL-BENCH)
        (SYNONYM POT VARNISH CAN TOPF LACK LACKTOPF)
        (ADJECTIVE STICKY VARNISH UNSETTLED THICK TACKY OPEN)
        (DESC "Lacktopf")
        (FLAGS NDESCBIT CONTBIT OPENBIT SURFACEBIT)
        (ACTION VARNISH-POT-F)>

<OBJECT TOOL-RACK
        (IN TOOL-BENCH)
        (SYNONYM RACK TOOLS WALL WERKZEUGSTÄNDER WERKZEUGSTAENDER)
        (ADJECTIVE WOODEN TOOL TINY)
        (DESC "Werkzeugständer")
        (LDESC "Ein hölzernes Werkzeugregal hängt an der Wand: Meißel, Feilen und winzige Hämmer.")
        (FLAGS NDESCBIT)
        (ACTION TOOL-RACK-F)>

<OBJECT MAKESHIFT-STEPS
        (IN TOOL-BENCH)
        (SYNONYM STEPS STAIRCASE CRATE CHAIR BOOK BOOKS STACK ROUTE SEAT PILE STUFEN TREPPE STEIGSTUFEN)
        (ADJECTIVE BEHELFSMÄSSIG BEHELFSMÄSSIGE)
        (DESC "behelfsmäßige Steigstufen")
        (LDESC "Eine niedrige Kiste führt zu einem alten Stuhl; drei breite Reparaturbücher bilden die letzten Stufen zur Arbeitsplatte.")
        (FLAGS NDESCBIT CLIMBBIT PLURALBIT)
        (ACTION MAKESHIFT-STEPS-F)>
; === OBJECTS: WORKBENCH TOP ===

<OBJECT REPAIR-BOOK
        (IN WORKBENCH-TOP)
        (SYNONYM BOOK MANUAL GUIDE ALBUM BUCH REPARATURBUCH)
        (ADJECTIVE ILLUSTRIERT ILLUSTRIERTES)
        (DESC "illustriertes Reparaturbuch")
        (INTERACTIONS "")
        (FLAGS CONTBIT OPENABLEBIT READBIT NDESCBIT)
        (ACTION REPAIR-BOOK-F)>

<OBJECT HALF-FINISHED-TOYS
        (IN WORKBENCH-TOP)
        (SYNONYM TOYS INVENTIONS SPIELZEUG)
        (ADJECTIVE HALBFERTIG HALBFERTIGES)
        (DESC "halbfertiges Spielzeug")
        (LDESC "Ein halb aufgetakeltes Segelboot, ein Holzzug und eine Ente mit nur einem Rad warten unter der Arbeitslampe.")
        (FLAGS NDESCBIT PLURALBIT)
        (ACTION HALF-FINISHED-TOYS-F)>
; === OBJECTS: COUNTERTOP ===

<OBJECT MARZIPAN
        (IN COUNTERTOP)
        (SYNONYM DOLL RAGDOLL MARZIPAN EYE EYES PUPPE LAPPENPUPPE)
        (ADJECTIVE EINÄUGIG EINÄUGIGE)
        (DESC "einäugige Lappenpuppe")
        (INTERACTIONS "TELL:NUTMEG,FOOTPRINTS,WORKSHOP-KEY,KEY-HOOK,KEY-STRING")
        (LDESC "Eine Lappenpuppe mit einem Knopfauge lehnt am Fenster und summt leise.")
        (DESCFCN MARZIPAN-DESC-F)
        (FLAGS ACTORBIT)
        (ACTION MARZIPAN-F)>

<OBJECT DISPLAY-CASE
        (IN COUNTERTOP)
        (SYNONYM CASE DISPLAY CABINET TOYS DUST VITRINE GLASVITRINE)
        (ADJECTIVE STAUBIG STAUBIGE)
        (DESC "staubige Glasvitrine")
        (INTERACTIONS "")
        (FLAGS NDESCBIT CONTBIT OPENABLEBIT TRANSBIT)
        (CAPACITY 20)
        (ACTION DISPLAY-CASE-F)>

<OBJECT TIN-SOLDIER
        (IN DISPLAY-CASE)
        (SYNONYM SOLDIER TIN-FIGURE FIGURE ZINNSOLDAT SOLDAT)
        (ADJECTIVE TIN BRAVE RUSTED PAINTED RED BLUE)
        (DESC "Zinnsoldat")
        (LDESC "Ein tapferer Zinnsoldat, leicht verrostet, aber noch auf den Beinen.")
        (FLAGS NDESCBIT TAKEBIT)
        (SIZE 5)
        (ACTION TIN-SOLDIER-F)>

<OBJECT MUSIC-BOX
        (IN DISPLAY-CASE)
        (SYNONYM BOX CRANK SPIELDOSE)
        (ADJECTIVE SILBERNE SILBERN)
        (DESC "silberne Spieldose")
        (INTERACTIONS "PUT:DISPLAY-CASE")
        (LDESC "Eine silberne Spieldose mit einer winzigen Kurbel.")
        (FLAGS NDESCBIT TAKEBIT TURNBIT)
        (SIZE 4)
        (ACTION MUSIC-BOX-F)>

<OBJECT SHOP-WINDOW
        (IN COUNTERTOP)
        (SYNONYM WINDOW MOONLIGHT FROST SCHAUFENSTER)
        (ADJECTIVE GEFROREN GEFRORENES)
        (DESC "gefrorenes Schaufenster")
        (LDESC "Durch das vereiste Fenster siehst du die verschneite Straße draußen.")
        (FLAGS NDESCBIT)
        (ACTION SHOP-WINDOW-F)>

<OBJECT BUTTON
        (IN COUNTERTOP)
        (SYNONYM BUTTON EYE KNOPF ERSATZKNOPF)
        (ADJECTIVE SPARE BLACK SMOOTH WARM)
        (DESC "Ersatzknopf")
        (INTERACTIONS "GIVE-TO:MARZIPAN;GIVE:MARZIPAN")
        (LDESC "Ein Ersatzknopf liegt in der Nähe der Lappenpuppe.")
        (FLAGS NDESCBIT TAKEBIT)
        (SIZE 1)
        (ACTION TOY-BUTTON-F)>

; === OBJECTS: STORAGE-LOFT ===

<OBJECT OLD-TICK
        (IN STORAGE-LOFT)
        (SYNONYM CLOCK CUCKOO TICK BIRD LATCH WALL UHR KUCKUCKSUHR)
        (ADJECTIVE ALT ALTE)
        (DESC "alte Kuckucksuhr")
        (INTERACTIONS "TELL:TOLLIVER-JOURNAL,LETTER,TOLLIVER-COAT,STUDY-JOURNAL")
        (LDESC "Eine alte Kuckucksuhr, staubig und still. Ihre Zeiger stehen auf fünf vor Mitternacht.")
        (DESCFCN OLD-TICK-DESC-F)
        (FLAGS ACTORBIT)
        (ACTION OLD-TICK-F)>

<OBJECT TOY-BOX
        (IN STORAGE-LOFT)
        (SYNONYM BOX CARTON WHEEL SPRINGS PARTS PIECES KARTON KISTE)
        (ADJECTIVE STAUBIG STAUBIGER)
        (DESC "staubiger Karton")
        (INTERACTIONS "")
        (FLAGS NDESCBIT CONTBIT OPENABLEBIT)
        (CAPACITY 20)
        (ACTION TOY-BOX-F)>

<OBJECT DOLL-ARM
        (IN TOY-BOX)
        (SYNONYM ARM DOLL-ARM LIMB)
        (ADJECTIVE PORCELAIN DOLL DELICATE BROKEN)
        (DESC "Porzellanpuppenarm")
        (FDESC "Ein zarter Porzellanpuppenarm ruht im offenen Karton, getrennt von seiner Besitzerin.")
        (LDESC "Ein zarter Porzellanpuppenarm liegt hier.")
        (FLAGS TAKEBIT)
        (SIZE 2)
        (ACTION DOLL-ARM-F)>

<OBJECT TOLLIVER-JOURNAL
        (IN STORAGE-LOFT)
        (SYNONYM JOURNAL DIARY NOTEBOOK LEDERTAGEBUCH TAGEBUCH)
        (ADJECTIVE LEATHER OLD TOLLIVER LEDER)
        (DESC "Ledertagebuch")
        (INTERACTIONS "")
        (LDESC "Ein Ledertagebuch liegt hier.")
        (FLAGS NDESCBIT TAKEBIT READBIT)
        (SIZE 5)
        (TEXT "14. Oktober – Der Werkstattschlüssel wird schwächer. Ich muss ihn jetzt öfter aufziehen. Die Magie dieser Stadt hängt von ihm ab. 20. Oktober – Old Tick sagt mir, dass das Herz der Werkstatt Aufmerksamkeit braucht. Ich werde mich heute Abend darum kümmern. 21. Oktober – Ich konnte das Herz nicht allein erreichen. Etwas versperrt den Weg. Ich muss einen anderen finden. Die Spielzeuge brauchen mich. Pip braucht mich.")
        (ACTION TOLLIVER-JOURNAL-F)>

<OBJECT COBWEBS
        (IN STORAGE-LOFT)
        (SYNONYM COBWEBS WEBS DUST COBWEB WEB RAFTERS BEAMS ROOF SPINNWEBEN SPINNWEBE)
        (ADJECTIVE STAUBIG STAUBIGE)
        (DESC "staubige Spinnweben")
        (LDESC "Staubige Spinnweben hängen wie graue Vorhänge an den Dachsparren.")
        (FLAGS NDESCBIT PLURALBIT)
        (ACTION COBWEBS-F)>

; === OBJECTS: SNOWY-ALLEY ===

<OBJECT FOOTPRINTS
        (IN SNOWY-ALLEY)
        (SYNONYM FOOTPRINTS PRINTS TRACKS PAWPRINTS FOOTPRINT PRINT TRACK PAWPRINT FUCHSSPUREN SPUREN)
        (ADJECTIVE FOX TINY MUDDY TOY-SIZED WINZIG WINZIGE)
        (DESC "winzige Fuchsspuren")
        (LDESC "Winzige Fuchsspuren führen nach Osten durch den frischen Schnee. Sie sind unverkennbar spielzeuggroß.")
        (FLAGS NDESCBIT PLURALBIT)
        (ACTION FOOTPRINTS-F)>

<OBJECT STREETLAMP
        (IN SNOWY-ALLEY)
        (SYNONYM STREETLAMP LAMP LIGHT LANTERN STRASSENLAMPE STRAẞENLAMPE)
        (ADJECTIVE FLICKERING TOY REPURPOSED LIT)
        (DESC "Straßenlampe für Spielzeug")
        (INTERACTIONS "")
        (LDESC "Eine Straßenlaterne – eigentlich eine umfunktionierte Spielzeuglaterne – flackert über dir an einem Pfosten.")
        (FLAGS LIGHTBIT NDESCBIT)
        (ACTION STREETLAMP-F)>

<OBJECT SNOW
        (IN SNOWY-ALLEY)
        (SYNONYM SNOW BLANKET ALLEY COBBLESTONES SCHNEE)
        (ADJECTIVE FRISCH FRISCHER)
        (DESC "frischer Schnee")
        (LDESC "Frischer Schnee bedeckt das Kopfsteinpflaster. Er funkelt im Mondlicht.")
        (FLAGS NDESCBIT)
        (ACTION SNOW-F)>

; === OBJECTS: CLOCK-SQUARE ===

<OBJECT CLOCK-TOWER
        (IN CLOCK-SQUARE)
        (SYNONYM TOWER CLOCK BUILDING FACE UHRENTURM TURM)
        (ADJECTIVE GIANT STONE CLOCK GREAT TICKING RIESIG RIESIGER)
        (DESC "riesiger Uhrenturm")
        (ACTION CLOCK-TOWER-F)
        (FLAGS NDESCBIT)>

<OBJECT CLOCK-WINDING
        (IN CLOCK-SQUARE)
        (SYNONYM MECHANISM WINDING KEYHOLE MECHANISMUS UHRWERK AUFZIEHMECHANISMUS)
        (ADJECTIVE BRASS WINDING TINY MESSING)
        (DESC "Aufziehmechanismus aus Messing")
        (INTERACTIONS "")
        (LDESC "Am Fuß des Uhrenturms sitzt ein Aufziehmechanismus aus Messing.")
        (DESCFCN CLOCK-WINDING-DESC-F)
        (FLAGS TURNBIT)
        (ACTION CLOCK-WINDING-F)>

<OBJECT BAKER-TOY
        (IN CLOCK-SQUARE)
        (SYNONYM BAKER TOY FIGURE BÄCKERSPIELZEUG BAECKERSPIELZEUG)
        (ADJECTIVE WOODEN BAKER PAINTED FROZEN HÖLZERN HÖLZERNES)
        (DESC "hölzernes Bäckerspielzeug")
        (LDESC "Ein hölzernes Bäckerspielzeug steht im Bäckereifenster, mitten beim Kneten erstarrt.")
        (FLAGS NDESCBIT)
        (ACTION BAKER-TOY-F)>

<OBJECT TOY-LAMPS
        (IN CLOCK-SQUARE)
        (SYNONYM LAMPS LIGHTS LAMP LIGHT SPIELZEUGLATERNEN LATERNEN)
        (ADJECTIVE TIN TOY DIM WEAK FLICKERING ZINN)
        (DESC "Spielzeuglaternen aus Zinn")
        (LDESC "Spielzeuglaternen aus Zinn stehen verteilt auf dem Kopfsteinpflaster; ihr Licht flackert schwach.")
        (FLAGS LIGHTBIT NDESCBIT PLURALBIT)
        (ACTION TOY-LAMPS-F)>

; === OBJECTS: MAILBOX-CORNER ===

<OBJECT MAILBOX
        (IN MAILBOX-CORNER)
        (SYNONYM MAILBOX BOX POSTBOX FLAP BRIEFKASTEN)
        (ADJECTIVE ROT ROTER)
        (DESC "roter Briefkasten aus Zinn")
        (INTERACTIONS "TELL:FOOTPRINTS,NUTMEG,SCARF,LETTER")
        (FDESC "Ein roter Briefkasten zittert im Schnee.")
        (LDESC "Ein roter Briefkasten aus Zinn neigt sich in den Schnee. Seine Klappe bewegt sich gelegentlich wie ein Mund.")
        (FLAGS CONTBIT OPENBIT ACTORBIT)
        (ACTION MAILBOX-F)>

<OBJECT LETTER
        (IN MAILBOX-CORNER)
        (SYNONYM LETTER ENVELOPE NOTE BRIEF UMSCHLAG)
        (ADJECTIVE ZERKNITTERT ZERKNITTERTER)
        (DESC "zerknitterter Brief")
        (INTERACTIONS "")
        (LDESC "Ein zerknitterter Umschlag liegt halb im Schnee begraben.")
        (FLAGS NDESCBIT TAKEBIT READBIT)
        (SIZE 2)
        (TEXT "Mein lieber Pip – Das Herz versagt. Ich muss selbst hingehen und es reparieren. Mach dir keine Sorgen. Kümmere dich um die Spielzeuge, während ich fort bin. Ziehe um Mitternacht den Schlüssel auf, falls ich nicht zurückkomme. – Großvater Tolliver")
        (ACTION LETTER-F)>

<OBJECT SCARF
        (IN MAILBOX-CORNER)
        (SYNONYM SCARF SCHAL)
        (ADJECTIVE ROT ROTER)
        (DESC "roter Wollschal")
        (INTERACTIONS "GIVE-TO:NUTMEG;GIVE:NUTMEG")
        (LDESC "Ein Wollschal liegt hier.")
        (FLAGS NDESCBIT TAKEBIT)
        (SIZE 3)
        (ACTION SCARF-F)>

<OBJECT MAILBOX-LETTERS
        (IN MAILBOX)
        (SYNONYM BUNDLE MAIL BRIEFBÜNDEL BRIEFBUENDEL BRIEFE)
        (ADJECTIVE UNSENT OLD UNOPENED)
        (DESC "Briefbündel")
        (LDESC "Im Briefkasten liegt ein Bündel unversandter Briefe. Sie sind an Spielzeuge gerichtet: Einladungen zu Geburtstagen, Dankesbriefe und Nachrichten von Kindern, die längst erwachsen sind.")
        (FLAGS NDESCBIT)
        (ACTION MAILBOX-LETTERS-F)>

; === OBJECTS: SCRAP-YARD ===

<OBJECT SCRAP-CART
        (IN SCRAP-YARD)
        (SYNONYM CART WAGON SCHROTTWAGEN WAGEN)
        (ADJECTIVE SCRAP METAL CREAKING SCRAP-METAL HEAVY RUSTED IRON)
        (DESC "Schrottwagen")
        (INTERACTIONS "")
        (LDESC "Ein Schrottwagen knarrt über eine Schiene und sammelt zerbrochene Spielzeuge auf seiner Ladefläche.")
        (DESCFCN SCRAP-CART-DESC-F)
        (FLAGS CONTBIT OPENBIT SURFACEBIT)
        (CAPACITY 40)
        (ACTION SCRAP-CART-F)>

<OBJECT HEADLESS-DOLL
        (IN SCRAP-CART)
        (SYNONYM DOLL BODY PUPPE)
        (ADJECTIVE HEADLESS PORCELAIN BROKEN TORN KOPFLOS KOPFLOSE)
        (DESC "kopflose Puppe")
        (LDESC "Eine kopflose Porzellanpuppe liegt im Schrottwagen. Ihr Kleid ist zerrissen, aber jemand hat ihre Hände ordentlich gefaltet.")
        (SIZE 4)
        (ACTION HEADLESS-DOLL-F)>

<OBJECT DOLL-HEAD
        (IN SCRAP-YARD)
        (SYNONYM HEAD KOPF)
        (ADJECTIVE DOLL PORCELAIN PAINTED BLUE)
        (DESC "Porzellanpuppenkopf")
        (INTERACTIONS "GIVE-TO:SCRAP-CART,HEADLESS-DOLL;GIVE:SCRAP-CART,HEADLESS-DOLL;PUT:SCRAP-CART")
        (LDESC "Ein Porzellanpuppenkopf liegt hier.")
        (FLAGS NDESCBIT TAKEBIT INVISIBLE)
        (SIZE 2)
        (ACTION DOLL-HEAD-F)>

<OBJECT SCRAP-PILES
        (IN SCRAP-YARD)
        (SYNONYM PILES PILE SCRAP PLAYTHINGS HEAP TOYS TIN RIBBON SNOW WOOD RUST HAUFEN SCHROTT RESTE STAPEL SPIELZEUG)
        (ADJECTIVE BROKEN DISCARDED SNOWY TOY FROZEN)
        (DESC "Stapel von zerbrochenem Spielzeug")
        (INTERACTIONS "")
        (FLAGS NDESCBIT PLURALBIT)
        (ACTION SCRAP-PILES-F)>

<OBJECT TOY-HORSE
        (IN SCRAP-YARD)
        (SYNONYM HORSE PONY PFERD)
        (ADJECTIVE TOY THREE-LEGGED WOODEN CHIPPED MISSING DREIBEINIG DREIBEINIGES)
        (DESC "dreibeiniges Pferd")
        (LDESC "Ein Spielzeugpferd liegt auf der Seite. Ihm fehlt ein Bein.")
        (FLAGS NDESCBIT TAKEBIT)
        (SIZE 6)
        (ACTION TOY-HORSE-F)>

<OBJECT YARD-GATE
        (IN SCRAP-YARD)
        (SYNONYM GATE GATEWAY EISENTOR TOR)
        (ADJECTIVE IRON EAST BLOCKED)
        (DESC "Eisentor")
        (LDESC "Ein eisernes Tor führt nach Osten, aber der Schrottwagen blockiert den Weg.")
        (FLAGS NDESCBIT)
        (ACTION YARD-GATE-F)>

; === OBJECTS: FOX-DEN ===

<OBJECT NUTMEG
        (IN FOX-DEN)
        (SYNONYM FOX NUTMEG VIXEN TOY EYES FUCHS FÜCHSIN FUECHSIN)
        (ADJECTIVE GEFLICKT GEFLICKTE)
        (DESC "geflickte Füchsin")
        (INTERACTIONS "TELL:WORKSHOP-KEY,TOLLIVER-JOURNAL,LETTER,TOLLIVER-COAT,STUDY-JOURNAL")
        (LDESC "Eine Spielzeugfüchsin mit geflicktem Fell liegt zusammengerollt im Bau und beobachtet dich mit Knopfaugen.")
        (DESCFCN NUTMEG-DESC-F)
        (FLAGS ACTORBIT)
        (ACTION NUTMEG-F)>

<OBJECT WORKSHOP-KEY
        (IN FOX-DEN)
        (SYNONYM KEY SCHLÜSSEL SCHLUESSEL WERKSTATTSCHLÜSSEL)
        (ADJECTIVE WORKSHOP BRASS TICKING WARM CARVED)
        (DESC "Werkstattschlüssel")
        (LDESC "Der Werkstattschlüssel hängt an einer Schnur um den Hals der Füchsin und tickt leise.")
        (FLAGS TAKEBIT NDESCBIT)
        (SIZE 3)
        (ACTION WORKSHOP-KEY-F)>

<OBJECT RAG-BED
        (IN FOX-DEN)
        (SYNONYM BED NEST RAGS TWIGS SHAVINGS BETT NEST LUMPENNEST)
        (ADJECTIVE GEMÜTLICHES GEMUETLICHES)
        (DESC "gemütliches Lumpennest")
        (FLAGS NDESCBIT CONTBIT OPENBIT SURFACEBIT)
        (CAPACITY 20)
        (ACTION RAG-BED-F)>

<OBJECT TOY-CANDLE
        (IN FOX-DEN)
        (SYNONYM CANDLE FLAME LIGHT SPIELZEUGKERZE KERZE)
        (ADJECTIVE TOY WAX TINY SMALL WARM STEADY)
        (DESC "Spielzeugkerze")
        (LDESC "Eine winzige Spielzeugkerze brennt mit warmer, ruhiger Flamme. Sie ist das einzige Licht im Bau.")
        (FLAGS LIGHTBIT FLAMEBIT NDESCBIT)
        (ACTION TOY-CANDLE-F)>

<OBJECT STRING-BALL
        (IN FOX-DEN)
        (SYNONYM BALL YARN STRING BALL WOLLKNÄUEL GARNKUGEL)
        (ADJECTIVE RED YARN FRAYED)
        (DESC "Garnkugel")
        (INTERACTIONS "GIVE-TO:NUTMEG;GIVE:NUTMEG")
        (LDESC "Ein rotes Wollknäuel liegt hier.")
        (FLAGS NDESCBIT TAKEBIT)
        (SIZE 2)
        (ACTION STRING-BALL-F)>

; === OBJECTS: TOLLIVER-STUDY ===

<OBJECT TOLLIVER-COAT
        (IN TOLLIVER-STUDY)
        (SYNONYM COAT JACKET MANTEL)
        (ADJECTIVE WORN OLD TOLLIVER TWEED GRANDFATHER WARM ABGENUTZT ABGENUTZTER)
        (DESC "abgenutzter Mantel")
        (LDESC "Der Mantel des Großvaters liegt hier.")
        (FLAGS NDESCBIT TAKEBIT)
        (SIZE 8)
        (ACTION TOLLIVER-COAT-F)>

<OBJECT TEA-CUP
        (IN TOLLIVER-STUDY)
        (SYNONYM CUP TEA MUG TASSE TEE)
        (ADJECTIVE COLD STONE DUSTY BITTER KALT KALTE)
        (DESC "kalte Tasse Tee")
        (LDESC "Eine Tasse Tee steht hier.")
        (FLAGS NDESCBIT TAKEBIT)
        (SIZE 2)
        (ACTION TEA-CUP-F)>

<OBJECT STUDY-DESK
        (IN TOLLIVER-STUDY)
        (SYNONYM DESK TABLE PAPERS SCHREIBTISCH TISCH HOLZSCHREIBTISCH)
        (ADJECTIVE ÜBERLADEN ÜBERLADENER)
        (DESC "überladener Holzschreibtisch")
        (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT)
        (CAPACITY 40)
        (ACTION STUDY-DESK-F)>

<OBJECT DIAGRAM
        (IN STUDY-DESK)
        (SYNONYM DIAGRAM DRAWING PAPER PLAN ZEICHNUNG PLAN PLÄNE PLAENE AUFZIEHSKIZZE SKIZZE)
        (ADJECTIVE WINDING HAND-DRAWN PENCILLED)
        (DESC "Aufziehskizze")
        (INTERACTIONS "")
        (LDESC "Eine handgezeichnete Skizze des Innenlebens der Werkstatt liegt hier.")
        (FLAGS NDESCBIT TAKEBIT READBIT)
        (SIZE 3)
        (ACTION DIAGRAM-F)>

<OBJECT STUDY-JOURNAL
        (IN STUDY-DESK)
        (SYNONYM JOURNAL DIARY NOTEBOOK TAGEBUCH)
        (ADJECTIVE FINAL OPEN TOLLIVER GRANDFATHER OFFEN OFFENES)
        (DESC "offenes Tagebuch")
        (INTERACTIONS "")
        (LDESC "Tollivers Tagebuch liegt beim letzten Eintrag offen.")
        (FLAGS NDESCBIT TAKEBIT READBIT)
        (SIZE 5)
        (TEXT "Ich kann das Herz nicht allein aufziehen. Die Magie ist schwach geworden, und ich bin alt. Aber Pip – lieber Pip – ist noch klein genug, um die Herzkammer zu erreichen. Wenn der Schlüssel gefunden wird und Pip unterwegs Freunde gefunden hat, kann das Herz vielleicht wieder schlagen. Ich habe den Schlüssel in der Werkstatt gelassen. Ich hoffe nur, dass das genügt. – G. T.")
        (ACTION STUDY-JOURNAL-F)>

<OBJECT STUDY-CHR
        (IN TOLLIVER-STUDY)
        (SYNONYM CHAIR SEAT HOLZSTUHL STUHL)
        (ADJECTIVE WOODEN OLD)
        (DESC "Holzstuhl")
        (LDESC "Ein alter Holzstuhl steht hinter dem Schreibtisch. Tollivers Mantel hängt über seiner Lehne.")
        (FLAGS NDESCBIT)
        (ACTION STUDY-CHR-F)>

; === OBJECTS: WORKSHOP-HEART ===

<OBJECT HEART-MECH
        (IN WORKSHOP-HEART)
        (SYNONYM MECHANISM HEART CLOCKWORK GEARS MACHINE HERZ HERZMECHANISMUS)
        (ADJECTIVE GIANT CENTRAL BRASS CLOCKWORK WORKSHOP VAST SILENT STILL)
        (DESC "Herz der Werkstatt")
        (INTERACTIONS "WIND:WORKSHOP-KEY")
        (DESCFCN HEART-DESC-F)
        (ACTION HEART-MECH-F)>

;"The keyhole stands in the room, not inside the heart: the heart is no
  container, so the parser could not see into it."
<OBJECT KEY-SLOT
        (IN WORKSHOP-HEART)
        (SYNONYM SLOT KEYHOLE HOLE LOCH MESSINGSCHLÜSSELLOCH MESSINGSCHLUESSELLOCH)
        (ADJECTIVE BRASS KEY HEART)
        (DESC "Messingschlüsselloch")
        (LDESC "Ein Schlüsselloch aus Messing glänzt in der Mitte des Herzmechanismus. Es ist genau die richtige Größe für den Werkstattschlüssel.")
        (FLAGS NDESCBIT)
        (ACTION KEY-SLOT-F)>

<OBJECT SILENT-TOYS
        (IN WORKSHOP-HEART)
        (SYNONYM TOYS FIGURES WITNESSES SOLDIERS DOLLS ANIMALS SPIELZEUGE SPIELZEUG)
        (ADJECTIVE SILENT MOTIONLESS FROZEN TOY WOODEN PAINTED DULL STILL STILLE)
        (DESC "stille Spielzeuge")
        (LDESC "Dutzende von Spielzeugen stehen regungslos um das Herz und warten darauf, dass die Magie zurückkehrt.")
        (FLAGS NDESCBIT PLURALBIT)
        (ACTION SILENT-TOYS-F)>

; === LOCAL-GLOBALS ===

<OBJECT BAKERY
    (IN LOCAL-GLOBALS)
    (SYNONYM BAKERY SHOP SHOPFRONT WINDOW BÄCKEREI BAECKEREI)
    (ADJECTIVE ABANDONED OLD FROSTED)
    (DESC "Bäckerei")
    (FLAGS NDESCBIT)
    (ACTION BAKERY-F)>

<OBJECT WORKSHOP-BUILDING
    (IN LOCAL-GLOBALS)
    (SYNONYM BUILDING WORKSHOP SHOP WERKSTATTGEBÄUDE WERKSTATTGEBAEUDE)
    (ADJECTIVE OLD COSY TOY TOLLIVER FROSTED)
    (DESC "Werkstattgebäude")
    (FLAGS NDESCBIT)
    (ACTION WORKSHOP-BUILDING-F)>

<OBJECT MOON
    (IN LOCAL-GLOBALS)
    (SYNONYM MOON SKY WINTERMOND MOND)
    (ADJECTIVE WINTER BRIGHT PALE)
    (DESC "Wintermond")
    (FLAGS NDESCBIT)
    (ACTION MOON-F)>

<OBJECT COBBLER
    (IN LOCAL-GLOBALS)
    (SYNONYM COBBLER SHOP SHOPFRONT SHOES BOOTS SLIPPERS SCHUSTERLADEN SCHUSTER)
    (ADJECTIVE OLD ABANDONED COBBLERS DUSTY)
    (DESC "Schusterladen")
    (FLAGS NDESCBIT)
    (ACTION COBBLER-F)>

; === TOPIC OBJECTS (for ASK/TELL interaction) ===

<OBJECT TOPIC-TOLLIVER
    (IN LOCAL-GLOBALS)
    (SYNONYM TOLLIVER GRANDFATHER MAKER TOYMAKER GROSSVATER GROßVATER GROẞVATER)
    (ADJECTIVE OLD KIND GRANDFATHER)
    (DESC "Großvater Tolliver")
    (FLAGS NDESCBIT)>

<OBJECT TOPIC-KEY
    (IN LOCAL-GLOBALS)
    (SYNONYM KEY SCHLÜSSEL SCHLUESSEL)
    (ADJECTIVE WORKSHOP MAGIC)
    (DESC "Werkstattschlüssel")
    (FLAGS NDESCBIT)>

<OBJECT TOPIC-FOX
    (IN LOCAL-GLOBALS)
    (SYNONYM FOX NUTMEG FÜCHSIN FUECHSIN FUCHS)
    (ADJECTIVE PATCHY LONELY)
    (DESC "Füchsin")
    (FLAGS NDESCBIT)>

<OBJECT COUNTER-STEPS (IN COUNTERTOP) (DESC "Stufen nach unten")
    (SYNONYM STEPS STAIRS CRATE STUFEN TREPPE) (ADJECTIVE MAKESHIFT WOODEN)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Von hier oben sieht Pip die drei Absätze: einen Stapel Bücher, einen Stuhlsitz und dann eine Kiste. Die Kiste wirkt wirklich sehr klein.")
    (ACTION COUNTER-STEPS-F)>

<OBJECT LOFT-RUNGS (IN STORAGE-LOFT) (DESC "Dachbodenleiter")
    (SYNONYM LADDER RUNGS DACHBODENLEITER LEITER SPROSSEN) (ADJECTIVE LOFT WOODEN)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Die oberste Sprosse ist dort glatt, wo Tolliver seinen Daumen einhakte, um sich auf den Dachboden zu ziehen.")
    (ACTION LOFT-RUNGS-F)>

<OBJECT SQUARE-PATHS (IN CLOCK-SQUARE) (DESC "gepflasterte Wege")
    (SYNONYM PATHS PATH COBBLES SQUARE WEGE WEG) (ADJECTIVE COBBLED WINDING CLOCK GEPFLASTERT GEPFLASTERTE)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Das Pflaster besteht aus kleinen, hochkant gesetzten Holzklötzen. Eine rote Farbmarkierung zeigt zum Briefkasten.")
    (ACTION SQUARE-PATHS-F)>

<OBJECT MAILBOX-SNOW (IN MAILBOX-CORNER) (DESC "Schneeverwehung")
    (SYNONYM SNOW DRIFT DRIFTS CORNER SCHNEEVERWEHUNG SCHNEE) (ADJECTIVE DRIFTED FRESH DEEP QUIET)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Auf der windigen Seite der Ecke hat sich der Schnee höher als Pips Hut aufgetürmt. Die Fuchsspuren bleiben dicht daneben, geschützt vor dem Wind.")
    (ACTION MAILBOX-SNOW-F)>

<OBJECT CART-TRACK (IN SCRAP-YARD) (DESC "verrostetes Gleis")
    (SYNONYM TRACK RAIL RAILS GLEIS SCHIENE) (ADJECTIVE RUSTED IRON VERROSTET VERROSTETES)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Zwei Schienen biegen sich unter dem Wagen hindurch. Hinter dem Tor ist gerade genug Platz für alle vier Räder.")>

<OBJECT DEN-ENTRANCE (IN FOX-DEN) (DESC "Eingang zum Bau")
    (SYNONYM ENTRANCE OPENING CRATES CRATE EINGANG BAU) (ADJECTIVE NARROW OLD ENG ENGE)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Der Bau liegt versteckt zwischen alten Holzkisten. Rostige Drahtenden wurden von der Öffnung weggebogen, damit ein Stück Fell hindurchgleiten kann, ohne hängen zu bleiben.")
    (ACTION DEN-ENTRANCE-F)>

<OBJECT STUDY-STAIRS (IN TOLLIVER-STUDY) (DESC "Treppe zum Arbeitszimmer")
    (SYNONYM STAIRS STAIRCASE STEPS TREPPE STUFEN) (ADJECTIVE STUDY NARROW)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Die Stufen passen zu Pips Stiefeln. Am fernen Ende verbirgt das Uhrengehäuse sie vor jedem Blick von der Werkstatt aus.")
    (ACTION STUDY-STAIRS-F)>

<OBJECT DISTANT-TICK (IN TOLLIVER-STUDY) (DESC "entferntes Ticken")
    (SYNONYM TICKING TICK SOUND FLOORBOARDS BOARDS FLOOR TICKEN) (ADJECTIVE DISTANT FAINT ENTFERNT ENTFERNTES)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Pip legt ein Ohr an den Boden. Dieses Ticken dringt von unter dem Schreibtisch durch die Bretter herauf.")
    (ACTION DISTANT-TICK-F)>

<OBJECT HEART-PASSAGE (IN WORKSHOP-HEART) (DESC "Herzgang")
    (SYNONYM PASSAGE TUNNEL HERZGANG GANG) (ADJECTIVE NARROW BRASS HEART)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Messingrohre verlaufen auf beiden Seiten des Gangs. Pip kann ihnen hinauf zu Großvaters Arbeitszimmer folgen.")>

<OBJECT DETAIL-SAILBOAT (IN WORKBENCH-TOP) (DESC "Segelboot")
    (SYNONYM SAILBOAT BOAT HULL MAST SEGELBOOT BOOT) (ADJECTIVE WOODEN UNFINISHED)
    (FLAGS NDESCBIT) (INTERACTIONS "play,push,rub")
    (TEXT "Pip kippt den Rumpf. Ein rundes Loch führt für einen Mast durch das Deck, und Großvater hat bereits ein passendes kleines Segel gebunden.")
    (ACTION DETAIL-SAILBOAT-F)>

<OBJECT DETAIL-WOODEN-TRAIN (IN WORKBENCH-TOP) (DESC "Holzzug")
    (SYNONYM TRAIN ENGINE WHEELS HOLZZUG ZUG) (ADJECTIVE WOODEN RED)
    (FLAGS NDESCBIT) (INTERACTIONS "play,push,listen")
    (TEXT "Alle roten Räder drehen sich gemeinsam, bis auf das letzte. Ein Bleistiftkreuz markiert die Achse, die Großvater noch reparieren wollte.")
    (ACTION DETAIL-WOODEN-TRAIN-F)>

<OBJECT DETAIL-WOODEN-DUCK (IN WORKBENCH-TOP) (DESC "Holzente")
    (SYNONYM DUCK AXLE WHEEL HOLZENTE ENTE) (ADJECTIVE WOODEN MISSING)
    (FLAGS NDESCBIT) (INTERACTIONS "play,push,knock")
    (TEXT "Unter dem schrägen Flügel ragt ein Achsstummel hervor. Das intakte Rad der Ente ist orange bemalt, genau wie ihr Schnabel.")
    (ACTION DETAIL-WOODEN-DUCK-F)>

<OBJECT DETAIL-HAMMER (IN TOOL-BENCH) (DESC "Hammer")
    (SYNONYM HAMMER MALLET HAMMERS) (ADJECTIVE TINY JEWELLER'S)
    (FLAGS NDESCBIT TAKEBIT) (INTERACTIONS "")
    (TEXT "Ein Ende des Hammerkopfs ist rund wie eine Perle. Das andere ist flach und klein genug, um einen Nagel in einen Spielzeugschuh zu klopfen.") (ACTION RACK-TOOL-F)>

<OBJECT DETAIL-BRASS-LATCH (IN COUNTERTOP) (DESC "Messingriegel")
    (SYNONYM LATCH TONGUE MESSINGRIEGEL RIEGEL) (ADJECTIVE BRASS SMALL)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (ACTION LATCH-F)
    (TEXT "Eine dünne Messingzunge hakt über den Glasrand. Eine halbmondförmige Abnutzung an ihrem Ende passt zu Pips Daumen.")>

<OBJECT DETAIL-PAINT-MARK (IN CLOCK-SQUARE) (DESC "Farbmarkierung")
    (SYNONYM MARK PAINT ARROW FARBMARKIERUNG MARKIERUNG) (ADJECTIVE RED PAINT)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Zwei Pinselstriche bilden einen Pfeil. Der zweite rutscht über einen Spalt zwischen den Pflastersteinen.")
    (ACTION DETAIL-PAINT-MARK-F)>

<OBJECT DETAIL-AXLES (IN SCRAP-YARD) (DESC "Achsen")
    (SYNONYM AXLES AXLE GREASE ACHSEN ACHSE) (ADJECTIVE OILED CART)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Die Enden glänzen durch den alten Rost. Wer sich um diesen Wagen kümmert, hat auf jedes Ende sorgfältig einen Tropfen Öl gegeben.")>

<OBJECT MUSIC-TOOTH (DESC "Messingzahn")
    (SYNONYM TOOTH TINE COMB MESSINGZAHN ZAHN) (ADJECTIVE BRASS LITTLE)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Ein Stift hebt den Zahn an und lässt ihn los. Pip spürt, wie er noch einen Moment zittert, nachdem der Ton verklungen ist.")
    (ACTION MUSIC-TOOTH-F)>

<OBJECT CART-WHEELS (IN SCRAP-YARD) (DESC "Wagenräder")
    (SYNONYM WHEELS WHEEL RIMS RIM WAGENRÄDER WAGENRAEDER RÄDER RAEDER) (ADJECTIVE CART IRON RUSTED)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (ACTION CART-WHEELS-F)>

<OBJECT TOY-CHISELS (IN TOOL-BENCH) (DESC "Meißel")
    (SYNONYM CHISELS CHISEL MEISSEL MEIßEL) (ADJECTIVE TINY)
    (FLAGS NDESCBIT TAKEBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Die breiteste Klinge ist nur so breit wie Pips kleiner Fingernagel. An der schmalsten haftet noch ein Holzspan.") (ACTION RACK-TOOL-F)>

<OBJECT TOY-FILES (IN TOOL-BENCH) (DESC "Nadelfeilen")
    (SYNONYM NEEDLE-FILES FILES FILE NEEDLE-FILE NADELFEILEN FEILEN FEILE) (ADJECTIVE FINE)
    (FLAGS NDESCBIT TAKEBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Pip fährt mit einem Fingernagel über die Griffe. Eine Feile hat ein rundes Ende zum Glätten von Löchern, die andere ein flaches für den Raum zwischen zwei Zahnradzähnen.") (ACTION RACK-TOOL-F)>

<OBJECT TOWN
    (IN LOCAL-GLOBALS)
    (SYNONYM TOWN WRENFOLD HOUSES ROOFTOPS STADT)
    (ADJECTIVE LITTLE SLEEPING SNOWY)
    (DESC "Stadt Wrenfold")
    (FLAGS NDESCBIT)
    (ACTION TOWN-F)>

<OBJECT BENCH-SHAVINGS (IN WORKBENCH-TOP) (DESC "Zedernspäne")
    (SYNONYM SHAVINGS CURLS CURL ZEDERNSPÄNE ZEDERNSPAENE SPÄNE SPAENE) (ADJECTIVE CEDAR CURLY)
    (FLAGS NDESCBIT PLURALBIT) (INTERACTIONS "")
    (TEXT "Überall liegen helle Zedernspäne, jeder so lang wie Pips Arm. Großvaters Hobel hat sie mit gleichmäßigen Zügen erzeugt.")
    (ACTION BENCH-SHAVINGS-F)>

<OBJECT WORK-LAMP (IN WORKBENCH-TOP) (DESC "Arbeitslampe")
    (SYNONYM LAMP ARBEITSLAMPE LAMPE) (ADJECTIVE WORK BRASS)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Eine Messinglampe beugt sich an einem Gelenkarm über die Bank. Ihr Licht ist gedimmt und golden, so wie Großvater es lässt, wenn er bald zurückkommen will.")
    (ACTION WORK-LAMP-F)>

<OBJECT HEART-CHAMBER (IN WORKSHOP-HEART) (DESC "Herzkammer")
    (SYNONYM CHAMBER PIPES PIPE WALLS HERZKAMMER KAMMER) (ADJECTIVE HEART BRASS ROUND)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Die Kammer ist rund wie das Innere einer großen Taschenuhr. Messingrohre steigen an den Wänden empor und verschwinden in der Decke. Sie tragen den Herzschlag in jeden Winkel der Werkstatt.")
    (ACTION HEART-CHAMBER-F)>

<OBJECT BENCH-SHELF (IN TOOL-BENCH) (DESC "Werkzeugbank")
    (SYNONYM BENCH SHELF LEDGE WERKZEUGBANK BANK) (ADJECTIVE TOOL LONG LOW)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Die Werkzeugbank ist ein langer, niedriger Sims aus verkratztem Holz, gezeichnet von tausend abgerutschten Meißeln. Großvater bewahrt hier seine kleinsten Werkzeuge auf, wo Pip sie erreichen kann.")
    (ACTION BENCH-SHELF-F)>

<OBJECT COUNTER-TOP (IN COUNTERTOP) (DESC "Arbeitsplatte")
    (SYNONYM COUNTERTOP COUNTER TOP ARBEITSPLATTE PLATTE) (ADJECTIVE SHOP POLISHED)
    (FLAGS NDESCBIT) (INTERACTIONS "")
    (TEXT "Die Arbeitsplatte ist glatt und dunkel poliert. Ein Ring markiert die Stelle, an der Großvater immer seine Teetasse abstellt. Vom Rand aus sieht Pip durch die ganze mondbeschienene Werkstatt.")
    (ACTION COUNTER-TOP-F)>


; === THE PORTER'S BENCH ===

<ROOM WT-TILTING-STAIR (IN ROOMS) (DESC "Kipptreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Nur eine Stufe ist auf Pips Größe zugeschnitten. Die Kippbank liegt im Norden, der Schrottplatz im Osten. Eine Öffnung im Westen führt zum Spulenregal. Breite Stufen führen um die Bank herum hinauf zur Ersatzschürze.")
 (EAST TO SCRAP-YARD) (NORTH TO WT-PORTER-BENCH) (WEST TO WT-REEL-SHELF) (UP TO WT-SPARE-APRON)>

<ROOM WT-REEL-SHELF (IN ROOMS) (DESC "Spulenregal") (FLAGS RLANDBIT ONBIT)
 (LDESC "Drei leere Spulen stehen dort, wo kleinere Dinge nicht vom Regal rollen. Um eine Messingspule liegt noch ihre alte Schnur. Die Kipptreppe liegt im Osten; im Norden führt ein niedriger Gang an der Bank entlang.")
 (EAST TO WT-TILTING-STAIR) (NORTH TO WT-PAW-PASSAGE)>

<ROOM WT-PAW-PASSAGE (IN ROOMS) (DESC "Pfotenweg") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Spur von Pfotenabdrücken hat zwei glatte Bahnen im Boden abgenutzt. Das Spulenregal liegt im Süden; eine schmale Tür führt im Osten zur Bank. Der Ruheplatz am Boden liegt im Norden.")
 (SOUTH TO WT-REEL-SHELF) (EAST TO WT-PORTER-BENCH) (NORTH TO WT-GROUND-REST)>

<ROOM WT-GROUND-REST (IN ROOMS) (DESC "Ruheplatz am Boden") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein alter Teppich von der Straße liegt direkt auf dem Boden. Ein Kleiderhaken ist kurz genug, dass ein Papierhase ihn erreichen kann. Der Pfotenweg liegt im Süden. Der Boden schließt nur dann an die Bank im Westen an, wenn sie unten ist.")
 (SOUTH TO WT-PAW-PASSAGE) (WEST PER WT-REST-TO-BENCH)>

<ROOM WT-PORTER-BENCH (IN ROOMS) (DESC "Trägerbank") (FLAGS RLANDBIT ONBIT)
 (ACTION WT-PORTER-BENCH-F)
 (SOUTH TO WT-TILTING-STAIR) (WEST TO WT-PAW-PASSAGE)
 (NE PER WT-BENCH-TO-WINDOW) (EAST PER WT-BENCH-TO-REST)>

<ROOM WT-PORTER-WINDOW (IN ROOMS) (DESC "Trägerfenster") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein kleines Lieferfenster blickt auf den Schnee an der Briefkastenecke im Süden. Die hohe Schwelle führt nur dann nach Südwesten zur Kippbank, wenn deren nahes Ende angehoben ist. Eine kurze Treppe im Osten führt zu einer Ersatzschürze.")
 (SOUTH TO MAILBOX-CORNER) (SW PER WT-WINDOW-TO-BENCH) (EAST TO WT-SPARE-APRON)>

<ROOM WT-SPARE-APRON (IN ROOMS) (DESC "Ersatzschürze") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine saubere Schürze spannt sich über einen leeren Stuhl. Sie hängt hoch genug, um jemanden darunter zu verbergen. Das Fenster liegt im Westen. Eine Seitentür im Süden führt um die Bank herum hinunter zur Kipptreppe.")
 (WEST TO WT-PORTER-WINDOW) (SOUTH TO WT-TILTING-STAIR)>

; === WRENFOLD NIGHT ROUNDS ===

; === UNFINISHED SHELF ===

<ROOM WT-LAMP-PLATFORM (IN ROOMS) (DESC "Lampenplattform") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Lampe leuchtet neben einer verkratzten Klemme wie ein geschälter Pfirsich. Die Spanegasse führt nach Norden; das Entengerüst liegt im Osten, die Farbtrockenbucht im Süden und die Entenfreigabe im Westen. Die Werkbank liegt darunter.")
 (NORTH TO WT-TAPER-ALLEY) (EAST TO WT-DUCK-FRAMING-BOARD) (SOUTH TO WT-PAINT-DRYING-BAY) (WEST TO WT-DUCK-RELEASE-BAY) (DOWN TO WORKBENCH-TOP)>

<ROOM WT-TAPER-ALLEY (IN ROOMS) (DESC "Spanegasse") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Reihe geringelter Späne endet an einem Riss im Brett. Ein langer Farbrührer hält den ersten Span davon ab, hinunterzufallen. Die Lampenplattform liegt im Süden, die Wachsabdrücke im Norden und die Schleifnische im Westen.")
 (SOUTH TO WT-LAMP-PLATFORM) (NORTH TO WT-WAX-IMPRESSIONS) (WEST TO WT-SANDING-POCKET)>

<ROOM WT-WAX-IMPRESSIONS (IN ROOMS) (DESC "Wachsabdrücke") (FLAGS RLANDBIT ONBIT)
 (LDESC "Jeder Daumenabdruck im Wachs hat eine tiefe und eine flache Seite. Eine Doppelform liegt halb unter grauem Staub. Die Spanegasse führt nach Süden, der Fingerspitzenlauf liegt im Osten.")
 (SOUTH TO WT-TAPER-ALLEY) (EAST TO WT-FINGERTIP-RAIL)>

<ROOM WT-FINGERTIP-RAIL (IN ROOMS) (DESC "Fingerspitzenlauf") (FLAGS RLANDBIT ONBIT)
 (LDESC "Kleine Hammerschläge haben das Geländer so geformt, dass es sich wie Rinde anfühlt. Ein Lederschutz liegt um ein gesplittertes Ende. Die Wachsabdrücke liegen im Westen, das Entengerüst im Süden.")
 (WEST TO WT-WAX-IMPRESSIONS) (SOUTH TO WT-DUCK-FRAMING-BOARD)>

<ROOM WT-DUCK-FRAMING-BOARD (IN ROOMS) (DESC "Entengerüst") (FLAGS RLANDBIT ONBIT)
 (LDESC "Auf dem senkrechten Brett ist der abgenutzte Umriss eines Entenbauchs zu sehen. Ein gebogener Messzirkel hält den Umriss an der Kehle. Der Fingerspitzenlauf liegt im Norden, die Lampenplattform im Westen und der Achsschlitz im Osten.")
 (NORTH TO WT-FINGERTIP-RAIL) (WEST TO WT-LAMP-PLATFORM) (EAST TO WT-AXLE-SLOT)>

<ROOM WT-AXLE-SLOT (IN ROOMS) (DESC "Achsschlitz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Splitter lässt den Schlitz geschlossen erscheinen, bis Pip sich tief hinunterbeugt. Eine Stiftlehre steckt in einem zweiten Schlitz mit scharfen Kanten. Das Entengerüst liegt im Westen, die Schürzenbiegung im Süden.")
 (WEST TO WT-DUCK-FRAMING-BOARD) (SOUTH TO WT-APRON-TURN)>

<ROOM WT-APRON-TURN (IN ROOMS) (DESC "Schürzenbiegung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Bis auf einen deutlichen Absatzabdruck liegt Staub auf der Schwelle. Über dessen Spitze wurde ein Papierschnittmuster gefaltet. Der Weg verzweigt sich nach Norden zum Achsschlitz und nach Westen zur Farbtrockenbucht.")
 (NORTH TO WT-AXLE-SLOT) (WEST TO WT-PAINT-DRYING-BAY)>

<ROOM WT-PAINT-DRYING-BAY (IN ROOMS) (DESC "Farbtrockenbucht") (FLAGS RLANDBIT ONBIT)
 (LDESC "Winzige Streifen reflektierten Lichts wandern über die Bretter. Ein blaues Gegengewicht hält die Trockenleinen auseinander. Die Schürzenbiegung liegt im Osten, die Lampenplattform im Norden und die Ententeststrecke im Süden.")
 (EAST TO WT-APRON-TURN) (NORTH TO WT-LAMP-PLATFORM) (SOUTH TO WT-DUCK-TEST-TRACK)>

<ROOM WT-DUCK-TEST-TRACK (IN ROOMS) (DESC "Ententeststrecke") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine trockene gelbe Spur zieht einen Kreis dort, wo ein Span zu Pulver gerieben wurde. Eine verstellbare Rampe ermöglicht der Ente ihre ersten Zentimeter. Die Farbtrockenbucht liegt im Norden, der Musterschrank im Westen.")
 (NORTH TO WT-PAINT-DRYING-BAY) (WEST TO WT-PATTERN-CUPBOARD)>

<ROOM WT-PATTERN-CUPBOARD (IN ROOMS) (DESC "Musterschrank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Reihe Musterkarten klickt zusammen, wenn die Bretter in der Kälte schrumpfen. Ein kleiner Trennkamm hält die ungeschnittenen Karten auseinander. Die Ententeststrecke führt nach Osten, die Entenfreigabe liegt im Norden.")
 (EAST TO WT-DUCK-TEST-TRACK) (NORTH TO WT-DUCK-RELEASE-BAY)>

<ROOM WT-DUCK-RELEASE-BAY (IN ROOMS) (DESC "Entenfreigabe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Pips Schatten fällt auf die bemalte Ente neben einer Federklinke auf der gelben Spur. Die Lampenplattform liegt im Osten, der Musterschrank im Süden und die Schleifnische im Norden.")
 (SOUTH TO WT-PATTERN-CUPBOARD) (EAST TO WT-LAMP-PLATFORM) (NORTH TO WT-SANDING-POCKET)>

<ROOM WT-SANDING-POCKET (IN ROOMS) (DESC "Schleifnische") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Nische aus trockenem Zedernholz bewahrt den Geruch des Frühstücks. Ein Filzpinsel hat eine flache Stelle dort, wo der jüngste Lehrling innehielt. Die Entenfreigabe liegt im Süden, die Spanegasse im Osten.")
 (SOUTH TO WT-DUCK-RELEASE-BAY) (EAST TO WT-TAPER-ALLEY)>

; === WRENFOLD LAMPS ===

<ROOM WT-LADDER-OF-AMBER (IN ROOMS) (DESC "Bernsteinleiter") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Wind pfeift an einer umschnürten Sprosse vorbei. Die bemalte Laternenstufe liegt im Norden, die blaue Dochtkiste im Osten und der Laternensegen im Nordwesten. Der Uhrenplatz liegt darunter.")
 (NORTH TO WT-PAINTED-LANTERN-STEP) (EAST TO WT-BLUE-WICK-BOX) (NW TO WT-LANTERN-BLESSING) (DOWN TO CLOCK-SQUARE)>

<ROOM WT-PAINTED-LANTERN-STEP (IN ROOMS) (DESC "Bemalte Laternenstufe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Warmes Glas riecht schwach nach Staub. Eine gelbe Linse liegt wie ein geschlossenes Auge über einem der alten Fenster. Die Bernsteinleiter liegt im Süden, der Spatzensims darüber.")
 (SOUTH TO WT-LADDER-OF-AMBER) (UP TO WT-SPARROW-LEDGE)>

<ROOM WT-SPARROW-LEDGE (IN ROOMS) (DESC "Spatzensims") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein schmutziger Löffel hat eine dünne Schicht klaren Eises aufgefangen. Ein Samentablett steht knapp darüber, wo die Füße trocken bleiben. Die Ruhe des Wärters liegt im Osten, die bemalte Laternenstufe darunter.")
 (DOWN TO WT-PAINTED-LANTERN-STEP) (EAST TO WT-KEEPER-S-REST)>

<ROOM WT-KEEPER-S-REST (IN ROOMS) (DESC "Ruhe des Wärters") (FLAGS RLANDBIT ONBIT)
 (LDESC "An der Biegung streicht Zugluft knapp hinter Pips Ohren vorbei. Ein zusammengeknülltes Wärterprotokoll klemmt am Lampenrahmen. Der Spatzensims liegt im Westen, die Buntglasgalerie darunter.")
 (WEST TO WT-SPARROW-LEDGE) (DOWN TO WT-STAINED-PANE-GALLERY)>

<ROOM WT-STAINED-PANE-GALLERY (IN ROOMS) (DESC "Buntglasgalerie") (FLAGS RLANDBIT ONBIT)
 (LDESC "Alte Blasen im Glas lassen den Schnee aussehen, als würde er aufwärts schweben. Eine milchige Scheibe schwingt lose an zwei kurzen Stiften. Der Signalspiegel liegt im Osten, die Ruhe des Wärters darüber.")
 (UP TO WT-KEEPER-S-REST) (EAST TO WT-SIGNAL-MIRROR)>

<ROOM WT-SIGNAL-MIRROR (IN ROOMS) (DESC "Signalspiegel") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Kupferhandlauf wird dort warm, wo der Lichtreflex der Lampe entlangwandert. Ein geneigter Spiegel lenkt ihn an den Häusern vorbei in den Himmel. Die Buntglasgalerie liegt im Westen, die blaue Dochtkiste im Süden.")
 (WEST TO WT-STAINED-PANE-GALLERY) (SOUTH TO WT-BLUE-WICK-BOX)>

<ROOM WT-BLUE-WICK-BOX (IN ROOMS) (DESC "Blaue Dochtkiste") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Innere des Balkens riecht nach alten Kerzenstummeln. Eine Dochttrommel hat sich zu fest um ihre Mitte gewickelt. Der Signalspiegel liegt im Norden, der Querzugplatz im Süden und die Bernsteinleiter im Westen.")
 (NORTH TO WT-SIGNAL-MIRROR) (SOUTH TO WT-CROSS-DRAFT-STOP) (WEST TO WT-LADDER-OF-AMBER)>

<ROOM WT-CROSS-DRAFT-STOP (IN ROOMS) (DESC "Querzugplatz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein kalter Luftzug drückt Pips Jacke flach. Ein gefederter Verschluss sitzt vor der einzigen Lücke, durch die warmes Licht entweichen könnte. Die blaue Dochtkiste liegt im Norden, die niedrige Lampenplattform im Westen.")
 (NORTH TO WT-BLUE-WICK-BOX) (WEST TO WT-LOW-LAMP-PLATFORM)>

<ROOM WT-LOW-LAMP-PLATFORM (IN ROOMS) (DESC "Niedrige Lampenplattform") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein flacher Balken hält den Wind ab. Eine geflochtene Kette verhindert, dass die niedrige Lampe in ihre Fassung fällt. Der Querzugplatz liegt im Osten, das Schwalbenglas im Norden.")
 (EAST TO WT-CROSS-DRAFT-STOP) (NORTH TO WT-SWALLOW-GLASS)>

<ROOM WT-SWALLOW-GLASS (IN ROOMS) (DESC "Schwalbenglas") (FLAGS RLANDBIT ONBIT)
 (LDESC "Flügelförmige Lücken im Holz fangen an ihren unteren Kanten Licht ein. Ein Zedernpfropfen bedeckt die älteste. Die niedrige Lampenplattform liegt im Süden, der Laternensegen im Westen.")
 (SOUTH TO WT-LOW-LAMP-PLATFORM) (WEST TO WT-LANTERN-BLESSING)>

<ROOM WT-LANTERN-BLESSING (IN ROOMS) (DESC "Laternensegen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Doppelverschluss verbindet die warme Lampe mit den kleinen Lampen auf dem Platz. Das Schwalbenglas liegt im Osten, der Giebelbecher im Süden und die Leiter im Südosten.")
 (EAST TO WT-SWALLOW-GLASS) (SOUTH TO WT-GABLE-CUP) (SE TO WT-LADDER-OF-AMBER)>

<ROOM WT-GABLE-CUP (IN ROOMS) (DESC "Giebelbecher") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Tropfen klickt gegen einen weißen Rand. Ein Porzellanbecher fängt einen zweiten auf, ohne den ersten zu stören. Der Laternensegen liegt im Norden.")
 (NORTH TO WT-LANTERN-BLESSING)>

; === UNSENT TOY LETTERS ===

<ROOM WT-WARM-POST-STEP (IN ROOMS) (DESC "Warme Poststufe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Ofen wärmt neben einem Klappschlitz eine Stelle in Pips Größe. Die Schneetreppe liegt im Westen, die Namenstafel im Norden und die Weiterleitungsuhr im Osten. Der Briefkasten ist darüber.")
 (WEST TO WT-SNOW-STAIRS) (NORTH TO WT-EMPTY-NAMEBOARD) (EAST TO WT-FORWARDING-CLOCK) (UP TO MAILBOX-CORNER)>

<ROOM WT-SNOW-STAIRS (IN ROOMS) (DESC "Schneetreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Jede Stufe sieht frisch bestäubt aus. Ein halb verwischter Kreideweg führt zu einem Handlauf. Die warme Poststufe liegt im Osten, der Schnurtresen im Westen.")
 (EAST TO WT-WARM-POST-STEP) (WEST TO WT-TWINE-COUNTER)>

<ROOM WT-TWINE-COUNTER (IN ROOMS) (DESC "Schnurtresen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Leinenschnur riecht nach Pfefferminze, wo sie durch jemandes Hand gelaufen ist. Eine rote Spule trägt drei neue Windungen und hat einen gespaltenen Rand. Die Schneetreppe liegt im Osten, das Regal unzustellbarer Briefe im Norden.")
 (EAST TO WT-SNOW-STAIRS) (NORTH TO WT-DEAD-LETTER-SHELF)>

<ROOM WT-DEAD-LETTER-SHELF (IN ROOMS) (DESC "Regal unzustellbarer Briefe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Regal richtet jeden Umschlag gerade aus, bis auf einen eingerollten Schnipsel. Ein blaues Verzeichnis wird an einer Seite mit eingerissener Ecke offen gehalten. Der Schnurtresen liegt im Süden, die Sortierbank im Norden.")
 (SOUTH TO WT-TWINE-COUNTER) (NORTH TO WT-SORTING-BENCH)>

<ROOM WT-SORTING-BENCH (IN ROOMS) (DESC "Sortierbank") (FLAGS RLANDBIT ONBIT)
 (LDESC "Schnee schmilzt zu Punkten am Rand der Bank. Eine dünne Lasche wurde unter die Kante geschoben und vom Holz flach gehalten. Das Regal unzustellbarer Briefe liegt im Süden, die leere Namenstafel im Osten.")
 (SOUTH TO WT-DEAD-LETTER-SHELF) (EAST TO WT-EMPTY-NAMEBOARD)>

<ROOM WT-EMPTY-NAMEBOARD (IN ROOMS) (DESC "Leere Namenstafel") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein unbeschrifteter Schieber liegt zwischen Quadraten blanken Lacks. Die Sortierbank liegt im Westen, die Antworttreppe im Osten, die Mühlenschwelle im Norden und die warme Poststufe im Süden.")
 (WEST TO WT-SORTING-BENCH) (EAST TO WT-REPLY-STAIR) (NORTH TO WT-PAPER-MILL-SILL) (SOUTH TO WT-WARM-POST-STEP)>

<ROOM WT-REPLY-STAIR (IN ROOMS) (DESC "Antworttreppe") (FLAGS RLANDBIT ONBIT)
 (LDESC "In einer daumengroßen Delle der untersten Stufe steckt eine Spur blauen Wachses. Ein Stempelkissen lehnt schräg daran. Die leere Namenstafel liegt im Westen, die Paketbiegung im Süden.")
 (WEST TO WT-EMPTY-NAMEBOARD) (SOUTH TO WT-PARCEL-BEND)>

<ROOM WT-PARCEL-BEND (IN ROOMS) (DESC "Paketbiegung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ausgefranste Pappe polstert die Ecke, an der jedes schmale Paket abbiegt. Eine Messingführung hält die größten Pakete vom Briefkasten fern. Die Antworttreppe liegt im Norden, die Weiterleitungsuhr im Süden.")
 (NORTH TO WT-REPLY-STAIR) (SOUTH TO WT-FORWARDING-CLOCK)>

<ROOM WT-FORWARDING-CLOCK (IN ROOMS) (DESC "Weiterleitungsuhr") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein roter Hebel bewegt sich zwischen den Schlägen des Pendels. Die Paketbiegung liegt im Norden, die Leimküche im Osten und die warme Poststufe im Westen.")
 (NORTH TO WT-PARCEL-BEND) (EAST TO WT-GLUE-KITCHEN) (WEST TO WT-WARM-POST-STEP)>

<ROOM WT-GLUE-KITCHEN (IN ROOMS) (DESC "Leimküche") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Luft riecht süß und klebrig genug, um Flöhe festzuhalten. Ein kühler Leimtopf ruht auf einem Ring kleiner Brandspuren. Die Weiterleitungsuhr liegt im Westen, der Nachtversand im Norden.")
 (WEST TO WT-FORWARDING-CLOCK) (NORTH TO WT-NIGHT-DISPATCH)>

<ROOM WT-NIGHT-DISPATCH (IN ROOMS) (DESC "Nachtversand") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein gedämpfter Glockenton erreicht einen kleinen Ablageschlitz. Ein hölzerner Mund zeigt zur Versandtreppe, nicht zum Platz. Die Leimküche liegt im Süden, die Papiermühlenschwelle im Nordwesten.")
 (SOUTH TO WT-GLUE-KITCHEN) (NW TO WT-PAPER-MILL-SILL)>

<ROOM WT-PAPER-MILL-SILL (IN ROOMS) (DESC "Papiermühlenschwelle") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Papierformen hängen in langen blassen Streifen zum Trocknen. Ein Walzenrahmen quietscht an der Schraube, die sie vom Boden fernhält. Der Nachtversand liegt im Südosten, die leere Namenstafel im Süden.")
 (SE TO WT-NIGHT-DISPATCH) (SOUTH TO WT-EMPTY-NAMEBOARD)>

; === SCRAP MENDERS ===

<ROOM WT-SWARF-STOOP (IN ROOMS) (DESC "Spänestufe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eis hält Zinnreste neben einer Sprossenwiege fest. Die Wollkiste liegt im Nordwesten, der Haken für Einzelteile im Osten. Die Stufe biegt nach Süden ab; die Pinselspüle liegt im Südwesten. Darüber liegt der Schrottplatz.")
 (EAST TO WT-ODD-PARTS-HOOK) (NW TO WT-WOOL-CRATE) (SOUTH TO WT-FIRST-STEP-BEND) (SW TO WT-BRUSH-RINSE) (UP TO SCRAP-YARD)>

<ROOM WT-ODD-PARTS-HOOK (IN ROOMS) (DESC "Haken für Einzelteile") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein trockenes Holzrad klappert gegen ein nasses. Eine Schnurrhaarbürste hängt lose an einem verbogenen Nagel. Die Spänestufe liegt im Westen, das Rollenbuch im Norden.")
 (WEST TO WT-SWARF-STOOP) (NORTH TO WT-BROKEN-TROT-LEDGER)>

<ROOM WT-BROKEN-TROT-LEDGER (IN ROOMS) (DESC "Rollenbuch") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Ecke des Papiers fühlt sich eher poliert als weich an. Ein geprüftes Verzeichnis hält Rollengrößen fest, für jede Reparatur mit einem anderen Bleistift. Der Haken für Einzelteile liegt im Süden, die Reifengasse im Osten.")
 (SOUTH TO WT-ODD-PARTS-HOOK) (EAST TO WT-CROOKED-HOOP-ALLEY)>

<ROOM WT-CROOKED-HOOP-ALLEY (IN ROOMS) (DESC "Reifengasse") (FLAGS RLANDBIT ONBIT)
 (LDESC "Verbogene Reifen bilden im Dämmerlicht mehrere Beinahe-Türen. Ein schmaler Wackelrahmen hat einen Schuh tief im Schlamm. Das Rollenbuch liegt im Westen, das Achsenzelt darüber.")
 (WEST TO WT-BROKEN-TROT-LEDGER) (UP TO WT-BENT-AXLE-TENT)>

<ROOM WT-BENT-AXLE-TENT (IN ROOMS) (DESC "Achsenzelt") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das Licht lässt die Plane wärmer aussehen, als sie ist. Eine gegossene Fassung wartet an der einzigen Stelle ohne Spuren im Staub. Das Drehregal liegt im Westen, die Reifengasse darunter.")
 (DOWN TO WT-CROOKED-HOOP-ALLEY) (WEST TO WT-PIVOTING-RACK)>

<ROOM WT-PIVOTING-RACK (IN ROOMS) (DESC "Drehregal") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein kleines Regal schwingt bei der leichtesten Berührung nach innen. Ein Drehstift balanciert in einer Nut, an beiden Enden angeschlagen. Das Achsenzelt liegt im Osten, der Lampenölabfluss im Westen.")
 (EAST TO WT-BENT-AXLE-TENT) (WEST TO WT-LAMP-OIL-DRAIN)>

<ROOM WT-LAMP-OIL-DRAIN (IN ROOMS) (DESC "Lampenölabfluss") (FLAGS RLANDBIT ONBIT)
 (LDESC "Das verschüttete Öl ist in der Kälte trüb geworden. Ein Filzfilter versperrt die halbe Öffnung, durch die sich die Lampe leert. Das Drehregal liegt im Osten, die Wollkiste darunter.")
 (EAST TO WT-PIVOTING-RACK) (DOWN TO WT-WOOL-CRATE)>

<ROOM WT-WOOL-CRATE (IN ROOMS) (DESC "Wollkiste") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Unterseite einer Latte hat den Geruch trockener Fäustlinge bewahrt. Ein Wollpolster zeigt sechs genähte Rechtecke und einen runden Flicken. Der Maultierübungsplatz liegt im Süden, die Spänestufe im Südosten und der Lampenölabfluss darüber.")
 (UP TO WT-LAMP-OIL-DRAIN) (SOUTH TO WT-MULE-TRIAL-PEN) (SE TO WT-SWARF-STOOP)>

<ROOM WT-MULE-TRIAL-PEN (IN ROOMS) (DESC "Maultierübungsplatz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Plankenenden heben sich unterschiedlich hoch. Ein kurzer Wagenheber hält das Zinnmaultier über seinen ursprünglichen Beinen. Die Wollkiste liegt im Norden, die erste Schrittbiegung im Westen.")
 (NORTH TO WT-WOOL-CRATE) (WEST TO WT-FIRST-STEP-BEND)>

<ROOM WT-FIRST-STEP-BEND (IN ROOMS) (DESC "Erste Schrittbiegung") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein winziges Taschenmesser aus Schrott glänzt in der Kälte von allen Seiten. Eine dünne Matte bedeckt die eine große Lücke, in der sich ein Huf verfangen könnte. Der Maultierübungsplatz liegt im Osten, die Spänestufe im Norden und das kniehohe Tor darüber.")
 (EAST TO WT-MULE-TRIAL-PEN) (UP TO WT-KNEE-HIGH-GATE) (NORTH TO WT-SWARF-STOOP)>

<ROOM WT-KNEE-HIGH-GATE (IN ROOMS) (DESC "Kniehohes Tor") (FLAGS RLANDBIT ONBIT)
 (LDESC "Jemand hat die Farbe auf Höhe einer Maultierschulter abgerieben, statt auf Höhe einer Menschenhand. Ein Seitenriegel hat an seinem losen Ende einen gepolsterten Knopf. Die Pinselspüle liegt im Westen, die erste Schrittbiegung darunter.")
 (DOWN TO WT-FIRST-STEP-BEND) (WEST TO WT-BRUSH-RINSE)>

<ROOM WT-BRUSH-RINSE (IN ROOMS) (DESC "Pinselspüle") (FLAGS RLANDBIT ONBIT)
 (LDESC "Schmutziges Pinselwasser ist an der Oberfläche klar geworden. Ein Pastenglas ist auf der höher gelegenen Seite warm, wo eine Fläche noch Lampenlicht abbekommt. Das kniehohe Tor liegt im Osten, die Spänestufe im Nordosten.")
 (EAST TO WT-KNEE-HIGH-GATE) (NE TO WT-SWARF-STOOP)>

; === MEMORY LOFT ===

<ROOM WT-RAFTER-NOOK (IN ROOMS) (DESC "Sparrennische") (FLAGS RLANDBIT ONBIT)
 (LDESC "Tief stehende Lichter scheinen durch einen Schlitz neben einer alten Truhe mit geflochtener Schließe. Die Kostümschwelle liegt im Süden, die Beifallsrolle im Norden, der Soufflierplatz im Osten und der Sitz im Westen. Der Dachboden liegt darunter.")
 (SOUTH TO WT-COSTUME-SILL) (NORTH TO WT-ROLL-OF-APPLAUSE) (EAST TO WT-CORNER-PROMPT) (WEST TO WT-SEAT-CUSHION) (DOWN TO STORAGE-LOFT)>

<ROOM WT-COSTUME-SILL (IN ROOMS) (DESC "Kostümschwelle") (FLAGS RLANDBIT ONBIT)
 (LDESC "Verblasste Bänder bewegen sich, wenn das Dach atmet. Ein Holzschuh klemmt zwischen einem Band und dem Fensterflügel. Der Weg verzweigt sich nach Norden zur Sparrennische und nach Osten zu den Namen am Balken.")
 (NORTH TO WT-RAFTER-NOOK) (EAST TO WT-NAMES-ON-THE-BEAM)>

<ROOM WT-NAMES-ON-THE-BEAM (IN ROOMS) (DESC "Namen am Balken") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der alte Vorhang hinterließ einen zinnoberroten Streifen an der Wand. Am hellen Ende hängt eine eingekerbte Besetzungsliste, klein genug für Puppen geschrieben. Die Kostümschwelle liegt im Westen, die Klangschwelle darüber.")
 (WEST TO WT-COSTUME-SILL) (UP TO WT-SOUNDING-SILL)>

<ROOM WT-SOUNDING-SILL (IN ROOMS) (DESC "Klangschwelle") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein leises Klopfen kehrt unter Pips Ferse zwei Ticks später zurück. Ein Papierkegel zeigt auf den dicksten Vorhang. Der Tänzerhaken liegt im Westen, die Namen am Balken darunter.")
 (DOWN TO WT-NAMES-ON-THE-BEAM) (WEST TO WT-DANCER-S-HOOK)>

<ROOM WT-DANCER-S-HOOK (IN ROOMS) (DESC "Tänzerhaken") (FLAGS RLANDBIT ONBIT)
 (LDESC "Drei Fadenschlaufen sind im Balken verknotet. Ein eiserner Kostümhaken ist auf einem Quadrat glatt gerieben, das nicht breiter als eine Klaue ist. Die Klangschwelle liegt im Osten, der Kulissenzug im Norden.")
 (EAST TO WT-SOUNDING-SILL) (NORTH TO WT-WING-PULLEY)>

<ROOM WT-WING-PULLEY (IN ROOMS) (DESC "Kulissenzug") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der verblasste rote Vorhang hält etwas warme Luft zurück. Durch einen Riss ist eine versteckte Rolle zu sehen, die verkehrt herum angebunden wurde. Der Tänzerhaken liegt im Süden, die Fuchsschwanzmatte im Osten.")
 (SOUTH TO WT-DANCER-S-HOOK) (EAST TO WT-FOXTAIL-MAT)>

<ROOM WT-FOXTAIL-MAT (IN ROOMS) (DESC "Fuchsschwanzmatte") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Fußmatte glänzt silbern, wo Füße den Flor nicht gegen den Strich gerieben haben. Ein gestickter Schwanz verschwindet in ihrer Mitte. Der Kulissenzug liegt im Westen, der Soufflierplatz darunter.")
 (WEST TO WT-WING-PULLEY) (DOWN TO WT-CORNER-PROMPT)>

<ROOM WT-CORNER-PROMPT (IN ROOMS) (DESC "Soufflierplatz") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Hocker ist schwer genug, um eine Seite flach zu halten, wenn Wind aufkommt. Eine stoffverstärkte Hinweiskarte ist um ein Bein gebogen. Die Halblichtbühne liegt im Norden, die Sparrennische im Westen und die Fuchsschwanzmatte darüber.")
 (UP TO WT-FOXTAIL-MAT) (NORTH TO WT-HALF-LIGHT-STAGE) (WEST TO WT-RAFTER-NOOK)>

<ROOM WT-HALF-LIGHT-STAGE (IN ROOMS) (DESC "Halblichtbühne") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein daumennagelgroßer Lichtfleck fällt dorthin, wo ein vorsichtiger Fuß ihn meiden könnte. Eine Verdunkelungszunge hält den Reflektor halb geschlossen. Der Soufflierplatz liegt im Süden, die Beifallsrolle im Westen.")
 (SOUTH TO WT-CORNER-PROMPT) (WEST TO WT-ROLL-OF-APPLAUSE)>

<ROOM WT-ROLL-OF-APPLAUSE (IN ROOMS) (DESC "Beifallsrolle") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eine Rolle alten Papiers wurde beschwert, damit sie keinen Knall macht. Ein weicher Stopfen ruht an einem Ende auf dem Pflaster. Die Halblichtbühne liegt im Osten, der Vorhangrücklauf im Westen und die Sparrennische im Süden.")
 (EAST TO WT-HALF-LIGHT-STAGE) (WEST TO WT-CURTAIN-RETURN) (SOUTH TO WT-RAFTER-NOOK)>

<ROOM WT-CURTAIN-RETURN (IN ROOMS) (DESC "Vorhangrücklauf") (FLAGS RLANDBIT ONBIT)
 (LDESC "Warme Luft vom Boden biegt sich um eine kniehohe Stufe. Eine gepolsterte Klampe trägt das Rückholseil in einer lockeren Windung. Die Beifallsrolle liegt im Osten, das Sitzkissen im Süden.")
 (EAST TO WT-ROLL-OF-APPLAUSE) (SOUTH TO WT-SEAT-CUSHION)>

<ROOM WT-SEAT-CUSHION (IN ROOMS) (DESC "Sitzkissen") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein geschmiedeter Rahmen knarrt im Wind. Ein Samtstück passt auf den sonst unbequemen Sitz. Der Vorhangrücklauf liegt im Norden, die Sparrennische im Osten.")
 (NORTH TO WT-CURTAIN-RETURN) (EAST TO WT-RAFTER-NOOK)>


; === FIXTURES: WRENFOLD NIGHT ROUNDS ===

; === UNFINISHED SHELF FIXTURES ===

<OBJECT WT-SCARRED-CLAMP (IN WT-LAMP-PLATFORM) (DESC "verkratzte Klemme")
 (SYNONYM CLAMP GRIP VISE KLEMME) (ADJECTIVE VERKRATZT VERKRATZTE)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-SCARRED-CLAMP-F)>

<OBJECT WT-PAINT-STIRRER (IN WT-TAPER-ALLEY) (DESC "Farbrührer")
 (SYNONYM PADDLE ROD STIRRER FARBRÜHRER FARBRUEHRER RÜHRER RUEHRER) 
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION WT-PAINT-STIRRER-F)>

<OBJECT WT-DOUBLE-MOULD (IN WT-WAX-IMPRESSIONS) (DESC "Doppelform")
 (SYNONYM IMPRESSION MOLD MOULD DOPPELFORM FORM) 
 (FLAGS NDESCBIT) (INTERACTIONS "search") (ACTION WT-DOUBLE-MOULD-F)>

<OBJECT WT-LEATHER-GUARD (IN WT-FINGERTIP-RAIL) (DESC "Lederschutz")
 (SYNONYM GUARD MITT SHIELD LEDERSCHUTZ SCHUTZ) 
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION WT-LEATHER-GUARD-F)>

<OBJECT WT-BENT-CALIPER (IN WT-DUCK-FRAMING-BOARD) (DESC "gebogener Messzirkel")
 (SYNONYM CALIPER CALIPERS GAUGE MESSZIRKEL ZIRKEL) (ADJECTIVE GEBOGEN GEBOGENER)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-BENT-CALIPER-F)>

<OBJECT WT-PEG-GAUGE (IN WT-AXLE-SLOT) (DESC "Stiftlehre")
 (SYNONYM DEPTH GAUGE RULER STIFTLEHRE LEHRE) 
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION WT-PEG-GAUGE-F)>

<OBJECT WT-PAPER-PATTERN (IN WT-APRON-TURN) (DESC "Papierschnittmuster")
 (SYNONYM PATTERN SKIRT TEMPLATE PAPIERSCHNITTMUSTER SCHNITTMUSTER MUSTER) 
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION WT-PAPER-PATTERN-F)>

<OBJECT WT-BLUE-COUNTERWEIGHT (IN WT-PAINT-DRYING-BAY) (DESC "blaues Gegengewicht")
 (SYNONYM COBBLER COUNTERWEIGHT WEIGHT GEGENGEWICHT GEWICHT) (ADJECTIVE BLAU BLAUES)
 (FLAGS NDESCBIT) (INTERACTIONS "raise") (ACTION WT-BLUE-COUNTERWEIGHT-F)>

<OBJECT WT-ADJUSTABLE-RAMP (IN WT-DUCK-TEST-TRACK) (DESC "verstellbare Rampe")
 (SYNONYM RAMP SLOPE RAMPE) (ADJECTIVE VERSTELLBAR VERSTELLBARE)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-ADJUSTABLE-RAMP-F)>

<OBJECT WT-DIVIDERS-COMB (IN WT-PATTERN-CUPBOARD) (DESC "Trennkamm")
 (SYNONYM COMB SPACER TRENNKAMM KAMM) 
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION WT-DIVIDERS-COMB-F)>

<OBJECT WT-SPRING-CATCH (IN WT-DUCK-RELEASE-BAY) (DESC "Federklinke")
 (SYNONYM CATCH LATCH RELEASE FEDERKLINKE KLINKE) 
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION WT-SPRING-CATCH-F)>

<OBJECT WT-FELT-BRUSH (IN WT-SANDING-POCKET) (DESC "Filzpinsel")
 (SYNONYM BRISTLES BRUSH SWEEPER FILZPINSEL PINSEL) 
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION WT-FELT-BRUSH-F)>

; === WRENFOLD LAMPS FIXTURES ===

<OBJECT WT-LACED-RUNG (IN WT-LADDER-OF-AMBER) (DESC "umschnürte Sprosse")
 (SYNONYM BRACE RUNG STEP SPROSSE) (ADJECTIVE UMSCHNÜRT UMSCHNUERT UMSCHNÜRTE UMSCHNUERTE)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION WT-LACED-RUNG-F)>

<OBJECT WT-YELLOW-LENS (IN WT-PAINTED-LANTERN-STEP) (DESC "gelbe Linse")
 (SYNONYM GLASS LENS OPTIC LINSE) (ADJECTIVE GELB GELBE)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-YELLOW-LENS-F)>

<OBJECT WT-SEED-TRAY (IN WT-SPARROW-LEDGE) (DESC "Samentablett")
 (SYNONYM HOPPER PAN TRAY SAMENTABLETT TABLETT) 
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION WT-SEED-TRAY-F)>

<OBJECT WT-KEEPER-LOG (IN WT-KEEPER-S-REST) (DESC "Wärterprotokoll")
 (SYNONYM BOOK LEDGER LOG WÄRTERPROTOKOLL WAERTERPROTOKOLL PROTOKOLL) 
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION WT-KEEPER-LOG-F)>

<OBJECT WT-MILKY-PANE (IN WT-STAINED-PANE-GALLERY) (DESC "milchige Scheibe")
 (SYNONYM PANE SHEET WINDOW SCHEIBE) (ADJECTIVE MILCHIG MILCHIGE)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION WT-MILKY-PANE-F)>

<OBJECT WT-TILTED-MIRROR (IN WT-SIGNAL-MIRROR) (DESC "geneigter Spiegel")
 (SYNONYM GLASS MIRROR REFLECTOR SPIEGEL) (ADJECTIVE GENEIGT GENEIGTER)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-TILTED-MIRROR-F)>

<OBJECT WT-WICK-DRUM (IN WT-BLUE-WICK-BOX) (DESC "Dochttrommel")
 (SYNONYM DRUM REEL SPOOL DOCHTTROMMEL TROMMEL) 
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-WICK-DRUM-F)>

<OBJECT WT-SPRUNG-SHUTTER (IN WT-CROSS-DRAFT-STOP) (DESC "gefederte Klappe")
 (SYNONYM DRAFT LID SHUTTER FENSTER KLAPPE) (ADJECTIVE GEFEDERT GEFEDERTES)
 (FLAGS NDESCBIT) (INTERACTIONS "close") (ACTION WT-SPRUNG-SHUTTER-F)>

<OBJECT WT-STRANDED-CHAIN (IN WT-LOW-LAMP-PLATFORM) (DESC "geflochtene Kette")
 (SYNONYM CHAIN LAMP LINK KETTE) (ADJECTIVE GEFLOCHTEN GEFLOCHTENE)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION WT-STRANDED-CHAIN-F)>

<OBJECT WT-CEDAR-PLUG (IN WT-SWALLOW-GLASS) (DESC "Zedernpfropfen")
 (SYNONYM BUNG PLUG WEDGE ZEDERNPFROPFEN PFROPFEN) 
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION WT-CEDAR-PLUG-F)>

<OBJECT WT-DOUBLE-CATCH (IN WT-LANTERN-BLESSING) (DESC "Doppelverschluss")
 (SYNONYM CATCH FASTENER LATCH DOPPELVERSCHLUSS VERSCHLUSS) 
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION WT-DOUBLE-CATCH-F)>

<OBJECT WT-CHINA-CUP (IN WT-GABLE-CUP) (DESC "Porzellanbecher")
 (SYNONYM BOWL CUP MUG PORZELLANBECHER BECHER) 
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION WT-CHINA-CUP-F)>

; === UNSENT TOY LETTERS FIXTURES ===

<OBJECT WT-HINGED-SLOT (IN WT-WARM-POST-STEP) (DESC "Klappschlitz")
 (SYNONYM HATCH INTAKE SLOT KLAPPSCHLITZ SCHLITZ) 
 (FLAGS NDESCBIT DOORBIT) (INTERACTIONS "open") (ACTION WT-HINGED-SLOT-F)>

<OBJECT WT-CHALK-ROUTE (IN WT-SNOW-STAIRS) (DESC "Kreideweg")
 (SYNONYM ARROW DRAWING ROUTE KREIDEWEG WEG) 
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION WT-CHALK-ROUTE-F)>

<OBJECT WT-RED-SPOOL (IN WT-TWINE-COUNTER) (DESC "rote Spule")
 (SYNONYM BOBBIN REEL SPOOL SPULE) (ADJECTIVE ROT ROTE)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-RED-SPOOL-F)>

<OBJECT WT-BLUE-LEDGER (IN WT-DEAD-LETTER-SHELF) (DESC "blaues Verzeichnis")
 (SYNONYM BOOK LEDGER REGISTER VERZEICHNIS BUCH) (ADJECTIVE BLAU BLAUES)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION WT-BLUE-LEDGER-F)>

<OBJECT WT-THIN-FLAP (IN WT-SORTING-BENCH) (DESC "dünne Lasche")
 (SYNONYM COVER ENVELOPE FLAP LASCHE KLAPPE) (ADJECTIVE DÜNN DUENN DÜNNE DUENNE)
 (FLAGS NDESCBIT) (INTERACTIONS "lift") (ACTION WT-THIN-FLAP-F)>

<OBJECT WT-BLANK-SLIDER (IN WT-EMPTY-NAMEBOARD) (DESC "unbeschrifteter Schieber")
 (SYNONYM MARKER PLATE SLIDER SCHIEBER) (ADJECTIVE UNBESCHRIFTET UNBESCHRIFTETER)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION WT-BLANK-SLIDER-F)>

<OBJECT WT-STAMP-PAD (IN WT-REPLY-STAIR) (DESC "Stempelkissen")
 (SYNONYM INK PAD STEMPELKISSEN KISSEN) 
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION WT-STAMP-PAD-F)>

<OBJECT WT-BRASS-GUIDE (IN WT-PARCEL-BEND) (DESC "Messingführung")
 (SYNONYM DIVIDER GUIDE RAIL MESSINGFÜHRUNG MESSINGFUEHRUNG FÜHRUNG FUEHRUNG) 
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-BRASS-GUIDE-F)>

<OBJECT WT-RED-LEVER (IN WT-FORWARDING-CLOCK) (DESC "roter Hebel")
 (SYNONYM HANDLE LEVER SWITCH HEBEL) (ADJECTIVE ROT ROTER)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION WT-RED-LEVER-F)>

<OBJECT WT-COOL-GLUEPOT (IN WT-GLUE-KITCHEN) (DESC "kühler Leimtopf")
 (SYNONYM GLUEPOT PASTE POT LEIMTOPF TOPF) (ADJECTIVE KÜHL KUEHL KÜHLER KUEHLER)
 (FLAGS NDESCBIT) (INTERACTIONS "smell") (ACTION WT-COOL-GLUEPOT-F)>

<OBJECT WT-WOODEN-MOUTH (IN WT-NIGHT-DISPATCH) (DESC "hölzerner Mund")
 (SYNONYM LETTERBOX MOUTH SLOT MUND) (ADJECTIVE HÖLZERN HÖLZERNER)
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION WT-WOODEN-MOUTH-F)>

<OBJECT WT-ROLLER-FRAME (IN WT-PAPER-MILL-SILL) (DESC "Walzenrahmen")
 (SYNONYM FRAME ROLLER SPINDLE WALZENRAHMEN RAHMEN) 
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-ROLLER-FRAME-F)>

; === SCRAP MENDERS FIXTURES ===

<OBJECT WT-RUNG-CRADLE (IN WT-SWARF-STOOP) (DESC "Sprossenwiege")
 (SYNONYM CRADLE HOLDER RACK SPROSSENWIEGE WIEGE) 
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION WT-RUNG-CRADLE-F)>

<OBJECT WT-WHISKER-BRUSH (IN WT-ODD-PARTS-HOOK) (DESC "Schnurrhaarbürste")
 (SYNONYM BRUSH SCRAPER SCRUBBER SCHNURRHAARBÜRSTE SCHNURRHAARBUERSTE BÜRSTE BUERSTE) 
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION WT-WHISKER-BRUSH-F)>

<OBJECT WT-CHECKED-LEDGER (IN WT-BROKEN-TROT-LEDGER) (DESC "geprüftes Verzeichnis")
 (SYNONYM BOOK LEDGER TALLY VERZEICHNIS BUCH) (ADJECTIVE GEPRÜFT GEPRUEFT GEPRÜFTES GEPRUEFTES)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION WT-CHECKED-LEDGER-F)>

<OBJECT WT-WOBBLE-FRAME (IN WT-CROOKED-HOOP-ALLEY) (DESC "Wackelrahmen")
 (SYNONYM BRACKET FRAME SUPPORT WACKELRAHMEN RAHMEN) 
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION WT-WOBBLE-FRAME-F)>

<OBJECT WT-CAST-SOCKET (IN WT-BENT-AXLE-TENT) (DESC "gegossene Fassung")
 (SYNONYM COUPLING SOCKET FASSUNG) (ADJECTIVE GEGOSSEN GEGOSSENE)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-CAST-SOCKET-F)>

<OBJECT WT-PIVOT-PIN (IN WT-PIVOTING-RACK) (DESC "Drehstift")
 (SYNONYM AXLE DOWEL PIN DREHSTIFT STIFT) 
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION WT-PIVOT-PIN-F)>

<OBJECT WT-FELT-FILTER (IN WT-LAMP-OIL-DRAIN) (DESC "Filzfilter")
 (SYNONYM FILTER PLUG STRAINER FILZFILTER) 
 (FLAGS NDESCBIT) (INTERACTIONS "raise") (ACTION WT-FELT-FILTER-F)>

<OBJECT WT-WOOL-PAD (IN WT-WOOL-CRATE) (DESC "Wollpolster")
 (SYNONYM CUSHION PACKING PAD WOLLPOLSTER POLSTER) 
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION WT-WOOL-PAD-F)>

<OBJECT WT-SHORT-JACK (IN WT-MULE-TRIAL-PEN) (DESC "kurzer Wagenheber")
 (SYNONYM JACK LIFTER WAGENHEBER HEBER) (ADJECTIVE KURZ KURZER)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-SHORT-JACK-F)>

<OBJECT WT-COUNTER-MAT (IN WT-FIRST-STEP-BEND) (DESC "Abdeckmatte")
 (SYNONYM MAT RUG TREAD ABDECKMATTE MATTE) 
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION WT-COUNTER-MAT-F)>

<OBJECT WT-SIDE-BOLT (IN WT-KNEE-HIGH-GATE) (DESC "Seitenriegel")
 (SYNONYM BAR BOLT LOCK SEITENRIEGEL RIEGEL) 
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION WT-SIDE-BOLT-F)>

<OBJECT WT-PASTE-JAR (IN WT-BRUSH-RINSE) (DESC "Pastenglas")
 (SYNONYM CUP JAR PASTENGLAS GLAS) 
 (FLAGS NDESCBIT) (INTERACTIONS "smell") (ACTION WT-PASTE-JAR-F)>

; === MEMORY LOFT FIXTURES ===

<OBJECT WT-WOVEN-HASP (IN WT-RAFTER-NOOK) (DESC "geflochtene Schließe")
 (SYNONYM HASP LATCH STRAP SCHLIESSE SCHLIEßE) (ADJECTIVE GEFLOCHTEN GEFLOCHTENE)
 (FLAGS NDESCBIT) (INTERACTIONS "lift") (ACTION WT-WOVEN-HASP-F)>

<OBJECT WT-WOODEN-SLIPPER (IN WT-COSTUME-SILL) (DESC "Holzschuh")
 (SYNONYM CLOG SHOE SLIPPER HOLZSCHUH SCHUH) 
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION WT-WOODEN-SLIPPER-F)>

<OBJECT WT-NOTCHED-CAST-LIST (IN WT-NAMES-ON-THE-BEAM) (DESC "eingekerbte Besetzungsliste")
 (SYNONYM LIST ROSTER BESETZUNGSLISTE LISTE) (ADJECTIVE EINGEKERBT EINGEKERBTE)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION WT-NOTCHED-CAST-LIST-F)>

<OBJECT WT-PAPER-CONE (IN WT-SOUNDING-SILL) (DESC "Papierkegel")
 (SYNONYM CONE FUNNEL HORN PAPIERKEGEL KEGEL) 
 (FLAGS NDESCBIT) (INTERACTIONS "listen") (ACTION WT-PAPER-CONE-F)>

<OBJECT WT-IRON-COSTUME-HOOK (IN WT-DANCER-S-HOOK) (DESC "eiserner Kostümhaken")
 (SYNONYM HANGER HOOK PEG KOSTÜMHAKEN KOSTUEMHAKEN HAKEN) (ADJECTIVE EISERN EISERNER)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION WT-IRON-COSTUME-HOOK-F)>

<OBJECT WT-HIDDEN-PULLEY (IN WT-WING-PULLEY) (DESC "versteckte Rolle")
 (SYNONYM BLOCK PULLEY SHEAVE ROLLE) (ADJECTIVE VERSTECKT VERSTECKTE)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-HIDDEN-PULLEY-F)>

<OBJECT WT-EMBROIDERED-TAIL (IN WT-FOXTAIL-MAT) (DESC "bestickter Schwanz")
 (SYNONYM STITCH TAIL SCHWANZ) (ADJECTIVE BESTICKT BESTICKTER)
 (FLAGS NDESCBIT) (INTERACTIONS "rub") (ACTION WT-EMBROIDERED-TAIL-F)>

<OBJECT WT-BACKED-CUE (IN WT-CORNER-PROMPT) (DESC "Hinweiskarte")
 (SYNONYM CARD CUE PROMPT HINWEIS HINWEISKARTE KARTE)
 (FLAGS NDESCBIT READBIT) (INTERACTIONS "read") (ACTION WT-BACKED-CUE-F)>

<OBJECT WT-DIMMER-TONGUE (IN WT-HALF-LIGHT-STAGE) (DESC "Verdunkelungszunge")
 (SYNONYM SHADING SWITCH TONGUE VERDUNKELUNGSZUNGE ZUNGE) 
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION WT-DIMMER-TONGUE-F)>

<OBJECT WT-SOFT-STOPPER (IN WT-ROLL-OF-APPLAUSE) (DESC "weicher Stopfen")
 (SYNONYM BUFFER PLUG STOPPER STOPFEN) (ADJECTIVE WEICH WEICHER)
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION WT-SOFT-STOPPER-F)>

<OBJECT WT-PADDED-CLEAT (IN WT-CURTAIN-RETURN) (DESC "gepolsterte Klampe")
 (SYNONYM CLEAT FASTENER TIE KLAMPE) (ADJECTIVE GEPOLSTERT GEPOLSTERTE)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION WT-PADDED-CLEAT-F)>

<OBJECT WT-VELVET-SCRAP (IN WT-SEAT-CUSHION) (DESC "Samtstück")
 (SYNONYM CLOTH PATCH SCRAP SAMTSTÜCK SAMTSTUECK STÜCK STUECK) 
 (FLAGS NDESCBIT) (INTERACTIONS "touch") (ACTION WT-VELVET-SCRAP-F)>

; Toys that still occupy the world after their trials.

<OBJECT WT-TIN-DUCK (IN WT-DUCK-RELEASE-BAY) (DESC "kleine Testente aus Zinn")
 (SYNONYM DUCK MODEL TESTENTE ENTE) (ADJECTIVE KLEIN KLEINE ZINN)
 (FDESC "Eine Testente aus Zinn wartet oberhalb der Bahn.")
 (LDESC "Die kleine Testente aus Zinn wartet auf der Bahn, auf beiden Rädern ausbalanciert.")
 (INTERACTIONS "push,knock") (ACTION WT-TIN-DUCK-F)>

<OBJECT WT-TIN-MULE (IN WT-MULE-TRIAL-PEN) (DESC "Zinnmaultier")
 (SYNONYM MULE TOY ZINNMAULTIER MAULTIER) 
 (FDESC "Ein Zinnmaultier mit krummem Hinterbein wartet neben dem Wagenheber.")
 (LDESC "Das Zinnmaultier stützt sein Gewicht auf einem krummen Hinterbein.")
 (INTERACTIONS "rub,listen") (ACTION WT-TIN-MULE-F)>


; === PORTER'S BENCH FIXTURES ===

<OBJECT WT-PORTER-TRAY (IN WT-PORTER-BENCH) (DESC "Lattenbank")
 (SYNONYM BENCH TRAY TRESTLE LATTENBANK BANK) 
 (FLAGS NDESCBIT) (ACTION WT-PORTER-TRAY-F)>

<OBJECT WT-COUNTER-CUP (IN WT-PORTER-BENCH) (DESC "Gegengewichtsschale")
 (SYNONYM CUP COUNTERWEIGHT PAN GEGENGEWICHTSSCHALE SCHALE) 
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 20) (ACTION WT-COUNTER-CUP-F)>

<OBJECT WT-BRASS-REEL (IN WT-REEL-SHELF) (DESC "Messingspule")
 (SYNONYM REEL SPOOL MESSINGSPULE SPULE)  (FLAGS TAKEBIT)
 (INTERACTIONS "PUT-ON:WT-COUNTER-CUP;SHOW:WT-PURL;GIVE:WT-PURL") (ACTION WT-BRASS-REEL-F)>

<OBJECT WT-PURL (IN WT-PORTER-BENCH) (DESC "Papierhase Purl")
 (SYNONYM PURL HARE RABBIT PORTER PAPIERHASE HASE) 
 (FLAGS ACTORBIT) (DESCFCN WT-PURL-DESC) (INTERACTIONS "SHOW:WT-BRASS-REEL;GIVE:WT-BRASS-REEL") (ACTION WT-PURL-F)>

<OBJECT WT-PAW-SILL (IN WT-PORTER-WINDOW) (DESC "Schwelle auf Pfotenhöhe")
 (SYNONYM SILL WINDOW SCHWELLE)  (FLAGS NDESCBIT) (ACTION WT-PAW-SILL-F)>

<OBJECT WT-COAT-PEG (IN WT-GROUND-REST) (DESC "kurzer Kleiderhaken")
 (SYNONYM PEG HOOK KLEIDERHAKEN HAKEN) (ADJECTIVE KURZ KURZER) (FLAGS NDESCBIT) (ACTION WT-COAT-PEG-F)>

<OBJECT WT-AIRY-APRON (IN WT-SPARE-APRON) (DESC "Ersatzschürze")
 (SYNONYM APRON CLOTH ERSATZSCHÜRZE ERSATZSCHUERZE SCHÜRZE SCHUERZE)  (FLAGS NDESCBIT) (ACTION WT-AIRY-APRON-F)>

<OBJECT WT-PAW-RIDGES (IN WT-PAW-PASSAGE) (DESC "abgenutzte Pfotenspuren")
 (SYNONYM RIDGES PRINTS TRACKS PFOTENSPUREN SPUREN) (ADJECTIVE ABGENUTZT ABGENUTZTE) (FLAGS NDESCBIT PLURALBIT) (ACTION WT-PAW-RIDGES-F)>

<OBJECT WT-SHORT-STEP (IN WT-TILTING-STAIR) (DESC "kurze Treppenstufe")
 (SYNONYM STAIR STEP TREPPENSTUFE STUFE) (ADJECTIVE KURZ KURZE) (FLAGS NDESCBIT) (ACTION WT-SHORT-STEP-F)>
