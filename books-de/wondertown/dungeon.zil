<ROOM WORKSHOP-FLOOR
      (IN ROOMS)
      (DESC "Werkstattboden")
      (ACTION WORKSHOP-FLOOR-FCN)
      (EAST TO TOOL-BENCH)
      (NORTH TO SNOWY-ALLEY)
      (UP TO STORAGE-LOFT IF LADDER-OILED ELSE "Die Leiter hängt fest. Rost sitzt tief im Gelenk.")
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
      (GLOBAL TOPIC-TOLLIVER TOPIC-KEY TOPIC-WORKSHOP-HEART)>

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
      (PSEUDO "LEITER" WT-SQUARE-LADDER-F)
      (UP TO WT-LADDER-OF-AMBER)>

<ROOM MAILBOX-CORNER
      (IN ROOMS)
      (DESC "Briefkastenecke")
      (LDESC "Fuchsspuren führen von dieser stillen Ecke zurück zum Uhrenplatz im Westen. Schmelzwasser läuft hinunter zum Sortierplatz. Auf einer Ladentür im Norden ist neben dem Riegel eine Pfote abgebildet; die Trägerbank liegt im Osten.")
      (WEST TO CLOCK-SQUARE)
      (EAST TO WT-PORTER-BENCH)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MOON TOWN TOPIC-FOX TOPIC-TOLLIVER FOOTPRINTS CLOCK-TOWER)
      (DOWN TO WT-WARM-POST-STEP)>

<ROOM SCRAP-YARD
      (IN ROOMS)
      (DESC "Schrottplatz")
      (ACTION SCRAP-YARD-FCN)
      (NORTH TO CLOCK-SQUARE)
      (EAST TO FOX-DEN IF CART-MOVED)
      (FLAGS RLANDBIT ONBIT)
      (GLOBAL MOON TOPIC-FOX)
      (DOWN TO WT-SWARF-STOOP)>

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
      (LDESC "Tollivers Holzstuhl ist leer. Der Schreibtisch riecht nach Lampenöl und Pfefferminze. Von der schmalen Treppe hinunter zum Herzen der Werkstatt kommt ein schwaches Ticken. Durch den Durchgang hinter der Kuckucksuhr geht es hinaus auf den Werkstattboden.")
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
        (SYNONYM BENCH WORKBENCH TABLE GLINT GLINTS SHADOWS WERKBANK GLITZER GLANZ)
        (ADJECTIVE ENORM ENORME)
        (DESC "enorme Werkbank")
        (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT SEARCHBIT CLIMBBIT)
        (ACTION WORKBENCH-F)>

<OBJECT OIL-CAN
        (IN WORKSHOP-FLOOR)
        (SYNONYM CAN OILCAN OIL-CAN ÖLKANNE OELKANNE ÖLKÄNNCHEN OELKAENNCHEN KÄNNCHEN KAENNCHEN KUPFER KUPFERKÄNNCHEN ÖL OEL)
        (ADJECTIVE TINY COPPER OIL SMALL HALF-FULL WINZIGES KUPFERNES)
        (DESC "winziges kupfernes Ölkännchen")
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
        (SYNONYM CLOCK CUCKOO STAIRS STAIRCASE WALL UHR KUCKUCKSUHR WANDUHR)
        (ADJECTIVE ALT ALTE)
        (DESC "Wanduhr")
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
        (SYNONYM NUTCRACKER BERTRAND SOLDIER CAPTAIN NUSSKNACKER NUTZKNACKER)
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
        (SYNONYM RACK TOOLS WALL WANDREGAL REGAL GESTELL STÄNDER STAENDER)
        (ADJECTIVE WOODEN TOOL TINY)
        (DESC "Wandregal")
        (LDESC "Am Wandregal hängen Meißel, Feilen und winzige Hämmer.")
        (FLAGS NDESCBIT)
        (ACTION TOOL-RACK-F)>

<OBJECT MAKESHIFT-STEPS
        (IN TOOL-BENCH)
        (SYNONYM STEPS STAIRCASE CRATE CHAIR BOOK BOOKS STACK ROUTE SEAT PILE STUFEN TREPPE STEIGSTUFEN LEITER)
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
        (SYNONYM DOLL RAGDOLL MARZIPAN EYE EYES PUPPE LAPPENPUPPE STOFFPUPPE)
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
        (SYNONYM BOX CRANK SPIELDOSE MUSIKBOX SPIELUHR)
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
        (SYNONYM CLOCK CUCKOO TICK BIRD LATCH WALL UHR KUCKUCKSUHR DACHBODENUHR)
        (ADJECTIVE ALT ALTE)
        (DESC "Dachbodenuhr")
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
        (SYNONYM SLOT KEYHOLE HOLE LOCH SCHLÜSSELLOCH SCHLUESSELLOCH MESSINGSCHLÜSSELLOCH MESSINGSCHLUESSELLOCH)
        (ADJECTIVE BRASS KEY HEART)
        (DESC "Messingschlüsselloch")
        (LDESC "Ein Schlüsselloch aus Messing glänzt in der Mitte des Herzmechanismus. Es ist genau die richtige Größe für den Werkstattschlüssel.")
        (FLAGS NDESCBIT)
        (ACTION KEY-SLOT-F)>

<OBJECT WT-HEART-PRINTS (IN WORKSHOP-HEART) (DESC "Fußspuren")
        (SYNONYM FUSSSPUREN FUßSPUREN SPUREN KREIS LÜCKEN LUECKEN) (ADJECTIVE KLEIN KLEINE KLEINEN)
        (FLAGS NDESCBIT PLURALBIT) (ACTION WT-HEART-PRINTS-F)>

<OBJECT SILENT-TOYS
        (IN WORKSHOP-HEART)
        (SYNONYM TOYS FIGURES WITNESSES SOLDIERS DOLLS ANIMALS GEFÄHRTEN GEFAEHRTEN BEGLEITER SPIELZEUGE SPIELZEUG)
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
    (ADJECTIVE WORKSHOP MAGIC VERSCHWUNDENE VERSCHWUNDENEN VERSCHWUNDENER)
    (DESC "verschwundener Schlüssel")
    (FLAGS NDESCBIT) (ACTION WT-KEY-TOPIC-F)>

<OBJECT TOPIC-FOX
    (IN LOCAL-GLOBALS)
    (SYNONYM FOX NUTMEG FÜCHSIN FUECHSIN FUCHS)
    (ADJECTIVE PATCHY LONELY)
    (DESC "Füchsin")
    (FLAGS NDESCBIT) (ACTION WT-FOX-TOPIC-F)>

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
    (SYNONYM STAIRS STAIRCASE STEPS TREPPE STUFEN DURCHGANG UHR KUCKUCKSUHR TÜR TUER) (ADJECTIVE STUDY NARROW)
    (FLAGS NDESCBIT PLURALBIT CLIMBBIT) (INTERACTIONS "")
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

<ROOM WT-GROUND-REST (IN ROOMS) (DESC "Ruheplatz am Boden") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein alter Teppich von der Straße liegt direkt auf dem Boden. Ein Kleiderhaken ist kurz genug, dass ein Papierhase ihn erreichen kann. Im Westen liegt die Trägerbank.")
 (GLOBAL TOPIC-TOLLIVER TOPIC-KEY TOPIC-WORKSHOP-HEART)
 (WEST PER WT-REST-TO-BENCH)>

<ROOM WT-PORTER-BENCH (IN ROOMS) (DESC "Trägerbank") (FLAGS RLANDBIT ONBIT)
 (ACTION WT-PORTER-BENCH-F)
 (WEST TO MAILBOX-CORNER)
 (GLOBAL TOPIC-TOLLIVER TOPIC-KEY TOPIC-WORKSHOP-HEART)
 (EAST PER WT-BENCH-TO-REST)>

; === WRENFOLD NIGHT ROUNDS ===

; === UNFINISHED SHELF ===

<ROOM WT-LAMP-PLATFORM (IN ROOMS) (DESC "Lampenplattform") (FLAGS RLANDBIT ONBIT)
 (LDESC "Die Lampe leuchtet neben einer verkratzten Klemme wie ein geschälter Pfirsich. Die Werkbank liegt darunter.")
 (DOWN TO WORKBENCH-TOP)>

; === WRENFOLD LAMPS ===

<ROOM WT-LADDER-OF-AMBER (IN ROOMS) (DESC "Bernsteinleiter") (FLAGS RLANDBIT ONBIT)
 (LDESC "Der Wind pfeift an einer umschnürten Sprosse vorbei. Die bemalte Laternenstufe liegt im Norden. Der Uhrenplatz liegt darunter.")
 (NORTH TO WT-PAINTED-LANTERN-STEP) (DOWN TO CLOCK-SQUARE)>

<ROOM WT-PAINTED-LANTERN-STEP (IN ROOMS) (DESC "Bemalte Laternenstufe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Warmes Glas riecht schwach nach Staub. Eine gelbe Linse liegt wie ein geschlossenes Auge über einem der alten Fenster. Die Bernsteinleiter liegt im Süden.")
 (SOUTH TO WT-LADDER-OF-AMBER)>

; === UNSENT TOY LETTERS ===

<ROOM WT-WARM-POST-STEP (IN ROOMS) (DESC "Warme Poststufe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Ein Ofen wärmt neben einem Klappschlitz eine Stelle in Pips Größe. Der Briefkasten ist darüber.")
 (UP TO MAILBOX-CORNER)>

; === SCRAP MENDERS ===

<ROOM WT-SWARF-STOOP (IN ROOMS) (DESC "Spänestufe") (FLAGS RLANDBIT ONBIT)
 (LDESC "Eis hält Zinnreste neben einer Sprossenwiege fest. Darüber liegt der Schrottplatz.")
 (UP TO SCRAP-YARD)>

; === MEMORY LOFT ===

<ROOM WT-RAFTER-NOOK (IN ROOMS) (DESC "Sparrennische") (FLAGS RLANDBIT ONBIT)
 (LDESC "Tief stehende Lichter scheinen durch einen Schlitz neben einer alten Truhe mit geflochtener Schließe. Der Dachboden liegt darunter.")
 (DOWN TO STORAGE-LOFT)>


; === FIXTURES: WRENFOLD NIGHT ROUNDS ===

; === UNFINISHED SHELF FIXTURES ===

<OBJECT WT-SCARRED-CLAMP (IN WT-LAMP-PLATFORM) (DESC "verkratzte Klemme")
 (SYNONYM CLAMP GRIP VISE KLEMME) (ADJECTIVE VERKRATZT VERKRATZTE)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-SCARRED-CLAMP-F)>


; === WRENFOLD LAMPS FIXTURES ===

<OBJECT WT-LACED-RUNG (IN WT-LADDER-OF-AMBER) (DESC "umschnürte Sprosse")
 (SYNONYM BRACE RUNG STEP SPROSSE) (ADJECTIVE UMSCHNÜRT UMSCHNUERT UMSCHNÜRTE UMSCHNUERTE)
 (FLAGS NDESCBIT) (INTERACTIONS "pull") (ACTION WT-LACED-RUNG-F)>

<OBJECT WT-YELLOW-LENS (IN WT-PAINTED-LANTERN-STEP) (DESC "gelbe Linse")
 (SYNONYM GLASS LENS OPTIC LINSE) (ADJECTIVE GELB GELBE)
 (FLAGS NDESCBIT TURNBIT) (INTERACTIONS "turn") (ACTION WT-YELLOW-LENS-F)>


; === UNSENT TOY LETTERS FIXTURES ===

<OBJECT WT-HINGED-SLOT (IN WT-WARM-POST-STEP) (DESC "Klappschlitz")
 (SYNONYM HATCH INTAKE SLOT KLAPPSCHLITZ SCHLITZ) 
 (FLAGS NDESCBIT DOORBIT) (INTERACTIONS "open") (ACTION WT-HINGED-SLOT-F)>


; === SCRAP MENDERS FIXTURES ===

<OBJECT WT-RUNG-CRADLE (IN WT-SWARF-STOOP) (DESC "Sprossenwiege")
 (SYNONYM CRADLE HOLDER RACK SPROSSENWIEGE WIEGE) 
 (FLAGS NDESCBIT) (INTERACTIONS "push") (ACTION WT-RUNG-CRADLE-F)>


; === MEMORY LOFT FIXTURES ===

<OBJECT WT-WOVEN-HASP (IN WT-RAFTER-NOOK) (DESC "geflochtene Schließe")
 (SYNONYM HASP LATCH STRAP SCHLIESSE SCHLIEßE TRUHE KISTE) (ADJECTIVE GEFLOCHTEN GEFLOCHTENE)
 (FLAGS NDESCBIT) (INTERACTIONS "lift") (ACTION WT-WOVEN-HASP-F)>


<OBJECT WT-RAFTER-SLOT (IN WT-RAFTER-NOOK) (DESC "Lichtschlitz")
 (SYNONYM SLOT SCHLITZ LICHTSCHLITZ)
 (FLAGS NDESCBIT)
 (TEXT "Durch den schmalen Schlitz fällt Licht vom Spielzeugtheater auf die Truhe.")>


; === PORTER'S BENCH FIXTURES ===

<OBJECT WT-PORTER-TRAY (IN WT-PORTER-BENCH) (DESC "Lattenbank")
 (SYNONYM BENCH TRAY TRESTLE LATTENBANK BANK) 
 (FLAGS NDESCBIT) (ACTION WT-PORTER-TRAY-F)>

<OBJECT WT-COUNTER-CUP (IN WT-PORTER-BENCH) (DESC "Gegengewichtsschale")
 (SYNONYM CUP COUNTERWEIGHT PAN GEGENGEWICHTSSCHALE SCHALE) 
 (FLAGS NDESCBIT SURFACEBIT CONTBIT OPENBIT) (CAPACITY 20) (ACTION WT-COUNTER-CUP-F)>

<OBJECT WT-PURL (IN WT-PORTER-BENCH) (DESC "Papierhase Purl")
 (SYNONYM PURL HARE RABBIT PORTER PAPIERHASE HASE) (ADJECTIVE PAPIERHASE)
 (FLAGS ACTORBIT) (DESCFCN WT-PURL-DESC) (INTERACTIONS "SHOW:WT-BRASS-REEL;GIVE:WT-BRASS-REEL") (ACTION WT-PURL-F)>

<OBJECT WT-COAT-PEG (IN WT-GROUND-REST) (DESC "kurzer Kleiderhaken")
 (SYNONYM PEG HOOK KLEIDERHAKEN HAKEN) (ADJECTIVE KURZ KURZER) (FLAGS NDESCBIT) (ACTION WT-COAT-PEG-F)>

<OBJECT WT-REST-CARPET (IN WT-GROUND-REST) (DESC "Teppich")
 (SYNONYM CARPET RUG TEPPICH STRASSENTEPPICH)
 (FLAGS NDESCBIT) (TEXT "Der alte Straßenteppich liegt flach genug, dass Purl einfach daraufsteigen kann.")>

<OBJECT TOPIC-WORKSHOP-HEART (IN LOCAL-GLOBALS) (DESC "Werkstattherz")
 (SYNONYM HEART WERKSTATTHERZ HERZ) (ADJECTIVE WORKSHOP)>
