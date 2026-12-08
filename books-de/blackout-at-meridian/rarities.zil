;"Ungewöhnliche tragbare Gegenstände und ihre Aktionen."

<OBJECT MD-INSULATED-LINK (IN MD-SUPPLY-CABINET) (DESC "isolierte Verbindung")
 (SYNONYM LINK CONNECTOR VERBINDUNG ANSCHLUSS LEITUNG) (ADJECTIVE INSULATED CLINIC)
 (FLAGS TAKEBIT) (ACTION MD-INSULATED-LINK-F)>

<OBJECT MD-BUFFER-CELL (IN MD-BATTERY-LOCKER) (DESC "Pufferzelle")
 (SYNONYM CELL BATTERY ZELLE BATTERIE AKKU) (ADJECTIVE BUFFER MARKET)
 (FLAGS TAKEBIT) (ACTION MD-BUFFER-CELL-F)>

<OBJECT MD-X-STAMP (IN MD-X-DROWNED-READING-ROOM) (DESC "Rückgabestempel")
 (SYNONYM STAMP DATER STEMPEL DATUMSST) (ADJECTIVE RETURN)
 (FLAGS TAKEBIT) (INTERACTIONS "PUT-ON:MD-X-TALLY")
 (ACTION MD-X-STAMP-F)>

<OBJECT MD-X-PAPERWEIGHT (IN MD-X-INVOICE-BRIDGE) (DESC "Messingbriefbeschwerer")
 (SYNONYM PAPERWEIGHT WEIGHT BRIEFBES BESCHWERR) (ADJECTIVE BRASS)
 (FLAGS TAKEBIT) (INTERACTIONS "PUT-ON:MD-X-CLOTH")
 (ACTION MD-X-PAPERWEIGHT-F)>

<ROUTINE MD-INSULATED-LINK-F ()
 <COND (<AND <VERB? TAKE> <IN? ,MD-INSULATED-LINK ,MD-BOOSTER-MOUNT>>
        <TELL "Die Klinikverbindung ist Teil der Einspeisung. Lass sie eingesetzt." CR>)
       (<VERB? EXAMINE> <TELL "Sie trägt einen Klinkstempel. Der Höhenverstärkerhalter nimmt eine Verbindung mit diesem Stempel." CR>)>>

<ROUTINE MD-BUFFER-CELL-F ()
 <COND (<AND <VERB? TAKE> <IN? ,MD-BUFFER-CELL ,MD-BUFFER-SOCKET>>
        <TELL "Die Zelle hält eine Last. Lass sie eingesetzt." CR>)
       (<VERB? EXAMINE> <TELL "Die Zelle kann eine Last halten, während die Einspeisung geschaltet wird. Die Akkumulatorhalle in den Höhen hat ihre passende Steckdose." CR>)>>

<ROUTINE MD-X-STAMP-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-STAMP>> <RFALSE>)
       (<AND <VERB? PUT-ON> <EQUAL? ,PRSI ,MD-X-TALLY>>
        <COND (<IN? ,MD-X-STAMP ,WINNER>
               <MOVE ,MD-X-STAMP ,MD-X-TALLY> <TELL "Du setzt den Rückgabestempel in den Schlitz und hinterlässt einen Abdruck auf dem ersten Ankunftsschein. Das Unterstandsteam kann seine Scheine morgen damit markieren." CR>)
              (T <TELL "Nimm ihn zuerst auf." CR>)>)
       (<VERB? READ EXAMINE> <TELL "Der Rückgabestempel hat einen dauerhaften Fleck unter dem Buchstaben R. Sein Boden passt in den Schlitz des Unterstandsbelgzettelbehälters." CR>)
       (<VERB? PUSH> <TELL "Er druckt das morgige Datum in zwei kleinen Pfützen." CR>)
       (<VERB? SMELL> <TELL "Das Kissen riecht nach Tinte, Gummi und etwas Flusswasser." CR>)>>

<ROUTINE MD-X-PAPERWEIGHT-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-PAPERWEIGHT>> <RFALSE>)
       (<AND <VERB? PUT-ON> <EQUAL? ,PRSI ,MD-X-CLOTH>>
        <COND (<IN? ,MD-X-PAPERWEIGHT ,WINNER>
               <MOVE ,MD-X-PAPERWEIGHT ,MD-X-CLOTH> <TELL "Du stellst die Messingbirne auf das Tuch. Es flattert nicht mehr über den Übergang, und die Galerie kann ihre kleinen Papiersterne behalten." CR>)
              (T <TELL "Nimm ihn zuerst auf." CR>)>)
       (<VERB? EXAMINE> <TELL "Ein birnenförmiges Gewicht hält die leeren Seiten am Umblättern. Es sieht schwer genug aus, um das Frosttuch in der Kältegalerie festzuhalten." CR>)
       (<VERB? PUSH> <TELL "Es rollt eine halbe Umdrehung und bleibt dort. Die neuen Seiten bewegen sich nicht." CR>)
       (<VERB? RUB> <TELL "Du polierst einen daumengroßen Fleck. Die Birne sieht fast wieder reif aus." CR>)>>

<OBJECT MD-COAT-CLAIM (IN MD-DRYING-BRIDGE) (DESC "Mantelschein")
 (SYNONYM CLAIM TICKET SLIP SCHEIN ZETTEL) (ADJECTIVE COAT WET BLUE PAPER)
 (FLAGS TAKEBIT READBIT) (SIZE 1) (ACTION MD-COAT-CLAIM-F) (DESCFCN MD-COAT-CLAIM-F)>

<ROUTINE MD-COAT-CLAIM-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<NOT <FSET? ,MD-COAT-CLAIM ,TOUCHBIT>>
               <TELL "Ein blauer " D ,MD-COAT-CLAIM " klebt an den Brettern unter " THE ,MD-WET-CLOTHESLINE "." CR>)>)
       (.CONTEXT <RFALSE>)
       (<NOT <EQUAL? ,PRSO ,MD-COAT-CLAIM>> <RFALSE>)
       (<VERB? READ EXAMINE>
        <COND (,MD-CLAIM-DRY
               <TELL "Blauer Mantel, ROTER KNOPF. Darunter, in einer anderen Handschrift: ER KANN DRINNEN WARTEN." CR>)
              (T <TELL "Das blaue Papier ist nass genug, um deinen Fingerabdruck zu nehmen. Du kannst 'Mantel' lesen, aber die identifizierenden Wörter sind im dunklen Fleck versunken." CR>)>)
       (<AND <VERB? RUB> <NOT ,MD-CLAIM-DRY>>
        <TELL "Das Papier rollt sich am Rand zu einem weichen Kügelchen. Du hörst auf, bevor du jemandes Schein wegreibst." CR>)>>

<OBJECT MD-CAGE-PIN (IN MD-PIN-LOCKER) (DESC "Haltestift")
 (SYNONYM PIN PEG STIFT BOLZEN) (ADJECTIVE RETAINING STEEL)
 (FLAGS TAKEBIT) (SIZE 2) (ACTION MD-CAGE-PIN-F) (DESCFCN MD-CAGE-PIN-F)>

<OBJECT MD-CHALK-TUBE (IN MD-TOOL-CUP) (DESC "Kreiderohr")
 (SYNONYM TUBE CHALK CARRIER ROHR KREIDE) (ADJECTIVE CHALK WHITE)
 (FLAGS TAKEBIT) (SIZE 1) (ACTION MD-CHALK-TUBE-F)>

<ROUTINE MD-CAGE-PIN-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<NOT <FSET? ,MD-CAGE-PIN ,TOUCHBIT>>
               <TELL "Ein stählerner " D ,MD-CAGE-PIN " hängt an einer Kreideumrisszeichnung." CR>)>)
       (.CONTEXT <RFALSE>)
       (<AND <EQUAL? ,PRSO ,MD-CAGE-PIN> <VERB? EXAMINE>>
        <TELL "Das Stahl ist entlang zweier kurzer Bänder blank poliert. Ein Ring am Ende ist weit genug für einen behandschuhten Finger." CR>)
       (<AND <EQUAL? ,PRSO ,MD-CAGE-PIN> <VERB? TAKE>
             <IN? ,MD-CAGE-PIN ,MD-CAGE-KEEPER> <NOT <0? ,MD-CAGE-PHASE>>>
        <TELL "Salma schüttelt den Kopf. Lass den Halter gesichert, solange die Gondel in Bewegung ist." CR>)>>

<ROUTINE MD-CHALK-TUBE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Das Rohr hält eine schmale Stange Vermessungskreide trocken. Eine flache Stelle auf einer Seite würde verhindern, dass sie auf der oberen Vermessungsbank rollt." CR>)
       (<VERB? RUB SHAKE>
        <TELL "Du hörst ein trockenes Klacken. Die Kreide ist unversehrt." CR>)>>

<OBJECT MD-PRACTICE-BELL (IN MD-BELL-BENCH) (DESC "Übungsglocke")
 (SYNONYM BELL CHIME GLOCKE LAEUTEL GELAEUTEL) (ADJECTIVE PRACTICE LITTLE BRASS)
 (FLAGS TAKEBIT CONTBIT OPENBIT) (SIZE 4) (CAPACITY 3)
 (ACTION MD-PRACTICE-BELL-F)>

<OBJECT MD-FELT-PAD (IN MD-FELT-CUPBOARD) (DESC "Filzstreifen")
 (SYNONYM PAD FELT CRESCENT FILZ STREIFEN HALBMOND) (ADJECTIVE FELT GREY GRAY)
 (FLAGS TAKEBIT) (SIZE 1) (ACTION MD-FELT-PAD-F)>

<ROUTINE MD-FELT-PAD-F ()
 <COND (<AND <EQUAL? ,PRSO ,MD-FELT-PAD> <VERB? EXAMINE TOUCH RUB>>
        <TELL "Es ist ein Halbmond aus Filz mit gerade genug Federkraft, um unter den Rand einer kleinen Glocke zu passen." CR>)>>

<ROUTINE MD-PRACTICE-BELL-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-PRACTICE-BELL> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,MD-FELT-PAD>>
               <TELL "Es ist nur Platz für einen Filzhalbmond gegen den Rand, nicht für " THE ,PRSO ,PERIOD>)
              (T <MOVE ,PRSO ,PRSI>
                 <TELL "Der Filzstreifen biegt sich um den Rand. Die Zunge kann noch schwingen, aber sie wird nicht auf blankes Messing treffen." CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-PRACTICE-BELL> <VERB? EXAMINE SEARCH LOOK-INSIDE>>
        <COND (<IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>
               <TELL "Der graue Filz liegt eng unter dem Rand, frei von der Zunge." CR>)
              (T <TELL "Der blanke Rand ist in einem Halbmond abgenutzt, wo die Zunge aufschlägt. Unter seiner Lippe ist gerade genug Platz für einen Streifen." CR>)>
        <MD-NOTICE-PRACTICE-BELL> <RTRUE>)
       (<AND <EQUAL? ,PRSO ,MD-PRACTICE-BELL> <VERB? RING KNOCK SHAKE>>
        <COND (<NOT <IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>>
               <TELL "Ein dünner, scharfer Ton bleibt länger in deinen Ohren, als er in " THE ,HERE " bleibt" ,PERIOD>
               <COND (<EQUAL? ,HERE ,MD-REHEARSAL-TURN ,MD-COMMON-LANDING>
                      <TELL " Mina hört auf zu gehen, ohne sich umzuschauen." CR>)>)
              (<EQUAL? ,HERE ,MD-REHEARSAL-TURN>
               <COND (<NOT ,MD-PRACTICE-HEARD>
                      <SETG MD-PRACTICE-HEARD T>
                      <TELL "Es gibt einen tiefen Ton. Danach hörst du einen linken Fuß, einen rechten Fuß und Mina, die von der Treppe aus sagt: »Ich bin noch hier.«" CR>)
                     (T <TELL "Ein leiser Ton kommt durch den Vorhang, dann kehren die Geräusche der Klinik zurück." CR>)>)
              (<AND <EQUAL? ,HERE ,MD-COMMON-LANDING>
                    <IN? ,MD-PRACTICE-BELL ,MD-REHEARSAL-HOOK>>
               <TELL "Mina wartet durch den leisen Ton. »Jetzt können wir gehen«, sagt sie, und du hörst jedes Wort." CR>)
              (T
               <TELL "Ein tiefer Ton, ohne den scharfen Nachklang. Der Ton verblasst, bevor er den Vorhang erreicht." CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-PRACTICE-BELL> <VERB? LISTEN>>
        <TELL "Stillgehalten macht die Glocke keinen Ton. Sie zu läuten wird dir sagen, was der Rand mit dem Ton macht." CR>)>>

<OBJECT MD-WILLOW-CROOK (IN MD-STICK-RACK) (DESC "Weidenhaken")
 (SYNONYM CROOK POLE STICK ROD HAKEN STAB STANGE) (ADJECTIVE WILLOW SHORT)
 (FLAGS TAKEBIT) (SIZE 4) (ACTION MD-WILLOW-CROOK-F)>
<ROUTINE MD-WILLOW-CROOK-F ()
 <COND (<AND <EQUAL? ,PRSO ,MD-WILLOW-CROOK> <VERB? EXAMINE TOUCH RUB>>
        <TELL "Das Ende ist gebogen, aber nicht scharf. Du könntest Stoff aus der Strömung herausziehen, ohne ihn zu reißen: ANGLE WIMPEL MIT HAKEN." CR>)>>

<OBJECT MD-RIVER-PENNANT (IN MD-RIVER-CHANNEL) (DESC "weiße Wimpel")
 (SYNONYM PENNANT FLAG CLOTH BUNTING WIMPEL FAHNE TUCH) (ADJECTIVE WHITE BLUE RIVER WET)
 (FLAGS TAKEBIT) (SIZE 2) (ACTION MD-RIVER-PENNANT-F)>
<ROUTINE MD-PENNANT-FLOATING? ()
 <OR <IN? ,MD-RIVER-PENNANT ,MD-RIVER-CHANNEL> <IN? ,MD-RIVER-PENNANT ,MD-EDDY-VIEW>>>
<ROUTINE MD-RIVER-PENNANT-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-RIVER-PENNANT>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (<MD-PENNANT-FLOATING?>
               <TELL "Das weiße Tuch ist von hier aus klar zu sehen, aber du kannst gerade noch eine Ausbesserung in der Ecke sehen, in einer anderen Farbe als der Rest." CR>)
              (T <TELL "Das Wasser hat nicht alles Weiße ausgewaschen. Eine Ecke ist mit blauem Faden vernäht, Schlaufe und alles, von jemandem, der damit gerechnet hat, es wieder zu benutzen." CR>)>)
       (<AND <MD-PENNANT-FLOATING?> <VERB? TAKE TOUCH RUB>>
        <TELL "Du kannst sie sehen, aber sie ist außer Reichweite. Ein Weidenhaken könnte eine Ecke greifen. Wenn sie an dir vorbeizieht, folge dem Ausfluss zum Drahtkorb." CR>)
       (<VERB? MD-SNAG>
        <COND (<NOT <MD-PENNANT-FLOATING?>>
               <TELL "Die Wimpel ist nicht mehr im Wasser. Du musst nicht mehr danach angeln." CR>)
              (<NOT <EQUAL? ,PRSI ,MD-WILLOW-CROOK>>
               <TELL "Es braucht einen langen, stumpfen Haken, der das Tuch fangen kann, ohne es zu schneiden." CR>)
              (T <MOVE ,PRSO ,WINNER>
                 <DISABLE <INT I-MD-PENNANT-DRIFT>>
                 <TELL "Die Weidenspitze greift die ausgebesserte Schlaufe. Du hebst sie gerade weit genug an, um " THE ,PRSO " mit deiner anderen Hand vom Haken zu nehmen." CR>)>)>>

<OBJECT MD-ESCAPE-WHEEL (IN MD-SUPPLY-WELL) (DESC "rotes Handrad")
 (SYNONYM HANDWHEEL WHEEL SPOKE SPOKES HANDRAD RAD SPEICHE SPEICHEN) (ADJECTIVE RED IRON ESCAPE)
 (FLAGS NDESCBIT) (SIZE 4) (ACTION MD-ESCAPE-WHEEL-F)>
<ROUTINE MD-ESCAPE-WHEEL-F ()
 <COND (<AND <EQUAL? ,PRSO ,MD-ESCAPE-WHEEL> <VERB? EXAMINE RUB TOUCH>>
        <TELL "Der Kreis hat gerade genug Platz für einen Finger zwischen den Speichen. Es gibt keinen Entriegelungsknopf, nur ein quadratisches Loch, das genau dem Schaft neben der trockenen Tür entspricht." CR>)
       (<AND <EQUAL? ,PRSO ,MD-ESCAPE-WHEEL> <VERB? TURN MOVE USE>>
        <COND (<IN? ,MD-ESCAPE-WHEEL ,MD-DOOR-STEM> <MD-TURN-ESCAPE-STEM>)
              (T <TELL "Das Rad funktioniert nur am quadratischen Schaft neben der trockenen Tür." CR>)>)>>
