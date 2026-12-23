<SYNTAX TELL OBJECT (FIND ACTORBIT) (IN-ROOM) FROM OBJECT = V-TELL>
<SYNTAX SHOW OBJECT (HAVE) TO OBJECT (FIND ACTORBIT) (IN-ROOM) = V-EBB-SHOW>
<SYNTAX SHOW OBJECT (FIND ACTORBIT) (IN-ROOM) OBJECT (HAVE) = V-EBB-SHOW-TO>
<ROUTINE V-EBB-SHOW-TO () <PERFORM ,V?EBB-SHOW ,PRSI ,PRSO> <RTRUE>>
<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
    <TELL "Punkte: " N ,SCORE " von " N ,SCORE-MAX " in " N ,MOVES>
    <COND (<1? ,MOVES> <TELL " Zug.">) (T <TELL " Zügen.">)>
    <CRLF>
    <TELL "Rang: " <GET ,RANKINGS <+ </ ,SCORE 15> 1>> "." CR>
    ,SCORE>

<ROUTINE GO ()
 <V-VERSION> <CRLF>
 <SETG COMPACT-ROOM-LISTS T> <SETG HERE ,CAUSEWAY> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <TELL "Vor neun Wintern sank die letzte Fähre. »Ob meine Tasse noch im Fluthaus steht?«, fragt dein Bruder Kit. Du hast versprochen, mit ihm nachzusehen." CR CR> <TELL D ,HERE CR>
 <V-LOOK> <MAIN-LOOP> <AGAIN>>

<SYNTAX HINT = V-BOOK-HINT>
<SYNONYM HINT HINWEIS TIPP TIPPS HILFE>
<SYNTAX LAUSCHEN = V-EBB-LISTEN>
<SYNTAX RIECHEN = V-EBB-SMELL>
<SYNTAX PULL WEG OBJECT = V-OPEN>
<SYNTAX PUT OBJECT (HELD CARRIED ON-GROUND IN-ROOM MANY) IN OBJECT = V-EBB-PUT>

<ROUTINE V-EBB-PUT ()
 <COND (<AND <EQUAL? ,PRSO ,EBB-FACE> <EQUAL? ,PRSI ,EBB-SIGHT-HOOD>>
        <PERFORM ,V?LOOK-INSIDE ,EBB-SIGHT-HOOD> <RTRUE>)
       (T <PERFORM ,V?PUT ,PRSO ,PRSI>)>>

<ROUTINE V-EBB-LISTEN ()
 <COND (<EQUAL? ,HERE ,CAUSEWAY> <PERFORM ,V?LISTEN ,ECAUSE>)
       (<EQUAL? ,HERE ,HALL> <PERFORM ,V?LISTEN ,ESTAIRS>)
       (<EQUAL? ,HERE ,KITCHEN> <TELL "Ein leises Ticken kommt vom Herd, das Geräusch, das Eisen macht, wenn ein Feuer gerade erloschen ist." CR>)
       (<EQUAL? ,HERE ,OFFICE> <TELL "Die untere Ecke des Zählblatts schlägt gegen sein Brett. Es klingt wie jemand, der darauf wartet, gezählt zu werden." CR>)
       (<EQUAL? ,HERE ,LANTERN-LANDING> <TELL "Du lauschst auf ein Tropfen. Das Wasser fällt niemals." CR>)
       (<EQUAL? ,HERE ,LANTERN> <PERFORM ,V?LISTEN ,ESHUT>)
       (<EQUAL? ,HERE ,GALLERY> <PERFORM ,V?LISTEN ,EGALLERY>)
       (T <TELL "Nichts ändert sich, während du stillstehst." CR>)>
 <RTRUE>>

<ROUTINE V-EBB-SMELL ()
 <COND (<EQUAL? ,HERE ,CAUSEWAY> <PERFORM ,V?SMELL ,ESEA>)
       (<EQUAL? ,HERE ,HALL> <PERFORM ,V?SMELL ,EBENCH>)
       (<EQUAL? ,HERE ,KITCHEN> <PERFORM ,V?SMELL ,ERANGE>)
       (<EQUAL? ,HERE ,OFFICE> <PERFORM ,V?SMELL ,ETALLY>)
       (<EQUAL? ,HERE ,LANTERN-LANDING> <PERFORM ,V?SMELL ,EWATER>)
       (<EQUAL? ,HERE ,LANTERN> <TELL "Auf den Fensterrahmen ist Salz getrocknet. Das Glas riecht warm wie das Innere einer Lampe." CR>)
       (<EQUAL? ,HERE ,GALLERY> <TELL "Der Wind riecht nach Seetang, wo er die Galerie betritt, und nach nassem Eisen, wo er sie verlässt." CR>)
       (T <TELL "Nichts ändert sich, während du stillstehst." CR>)>
 <RTRUE>>
<SYNTAX DREHE OBJECT = V-SPIN>
<SYNTAX MACH ON OBJECT (IN-ROOM) = V-OPEN>
<SYNTAX MACH TO OBJECT (IN-ROOM) = V-CLOSE>
<SYNTAX SITZ ON OBJECT = V-CLIMB-ON>

<ROUTINE SHOW-HINT (KEY ATTENTION DIRECTION INFERENCE)
    <COND (<EQUAL? ,HINT-KEY .KEY>
           <COND (<L? ,HINT-LEVEL 3>
                  <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>)
          (T <SETG HINT-KEY .KEY> <SETG HINT-LEVEL 1>)>
    <COND (<EQUAL? ,HINT-LEVEL 1> <TELL .ATTENTION CR>)
          (<EQUAL? ,HINT-LEVEL 2> <TELL .DIRECTION CR>)
          (T <TELL .INFERENCE CR>)>
    <RTRUE>>

<ROUTINE V-BOOK-HINT ()
 <COND (<NOT ,MUG-SEEN>
        <SHOW-HINT 1
           "Kit will wissen, was im Fluthaus von ihm geblieben ist."
           "Kits Tasse steht noch in der Küche, westlich der Wartehalle."
           "Am Becher sind Gebrauchsspuren zu sehen, die Kit von früher kennen könnte.">)
       (<NOT ,TALLY-READ>
        <SHOW-HINT 2
           "Jede Fähre führte Buch."
           "Das Büro enthält die offizielle Aufzeichnung."
           "Auf dem Zählblatt fällt auf, wer bei der Rückkehr fehlt.">)
       (<NOT ,PLATE-READ>
        <SHOW-HINT 3
           "Das Licht war auf einen Liegeplatz gerichtet."
           "Die Ladeanweisungen erklären die Positionen."
           "Auf dem Signalschild sind die Markierungen der Liegeplätze erklärt.">)
       (<NOT <FSET? ,ESHUT ,OPENBIT>>
        <SHOW-HINT 4
           "Der Fensterladen hält den Lichtstrahl im Haus."
           "Die Laternenkammer hat ein Fenster."
           "Der Fensterladen sitzt zwischen der Linse und dem Meer.">)
       (<NOT ,LENS-READY>
        <SHOW-HINT 5
           "Das Glas kann sich drehen."
           "Jede Kerbe entspricht einem Liegeplatz aus der Geschichte der Fähre."
           "Die zusätzliche Kerbe gehört zu dem Liegeplatz, an dem das Boot nie wieder angelegt hat.">)
       (T
        <SHOW-HINT 6
           "Kit wartet jetzt auf der Galerie."
           "Die Galerie ist östlich der Laternenkammer."
           "Die Glocke ruft das Ufer als Zeugen. Die Bremse hält den Klöppel still.">)>>

<ROUTINE CAUSEWAY-F (RARG)
 <COND (<AND <EQUAL? .RARG ,M-ENTER> <NOT ,LENS-READY>> <MOVE ,EKIT ,CAUSEWAY> <MOVE ,EBAG ,CAUSEWAY> <RFALSE>)
  (<EQUAL? .RARG ,M-LOOK> <TELL "Das Meer saugt an beiden Seiten des Damms.">
 <COND (,LENS-READY <TELL " Nur deine eigenen Stiefel antworten dem Stein.">)
       (T <TELL " Kit läuft einen Schritt hinter dir.">)>
 <TELL " Im Norden brennt Licht im Fluthaus." CR>)>>

<ROUTINE HALL-F (RARG)
 <COND (<AND <EQUAL? .RARG ,M-ENTER> <NOT ,LENS-READY> <NOT <IN? ,EKIT ,HALL>>>
        <MOVE ,EKIT ,HALL> <MOVE ,EBAG ,HALL>
        <TELL "Kit stellt seine Tasche neben die Bank." CR>
        <RFALSE>)
  (<EQUAL? .RARG ,M-LOOK> <TELL "Regen sammelt sich auf der Wartebank.">
 <COND (<AND <IN? ,EKIT ,HERE> <FSET? ,EBENCH ,TOUCHBIT>>
        <TELL " Kit sitzt am anderen Ende. Neben ihm, auf der Bank, steht seine Tasche.">)
       (<IN? ,EKIT ,HALL> <TELL " Kit schaut zu, wie das Wasser auf seine Tasche zukriecht.">)
       (T <TELL " Kits Tasche ist weg. Die Bank ist trocken, wo sie stand.">)>
 <TELL " Im Norden die Treppe, im Westen die Küche, im Osten das Zählbüro, im Süden der Damm. Nordöstlich glänzt ein Modellboot, nordwestlich ein Namensschild." CR>)>>

<ROUTINE KITCHEN-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Mondlicht fällt über den kalten eisernen Herd. Auf dem staubigen Regal steht eine kleine Tasse mit weißer Glasur. Die Wartehalle liegt östlich." CR>)>>

<ROUTINE OFFICE-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Essiggeruch hängt in der Luft. Ein altes Zählblatt rollt sich an der Wand ein. Die Halle liegt westlich." " Eine Stufe nach Norden führt zum Sichtfenster." CR>)>>

<ROUTINE EBB-LANTERN-LANDING-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Wassertropfen kriechen an der Wand an einer Messingtafel vorbei. Die Treppe führt im Süden zur Halle hinab, und eine Leiter führt zur Laternenkammer hinauf." CR>)>>

<ROUTINE LANTERN-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Die Signallinse lässt den Regen auf dem Glas violett erscheinen.">
 <COND (<FSET? ,ESHUT ,OPENBIT> <TELL " Der seewärtige Laden steht offen.">)
       (T <TELL " Der seewärtige Laden ist geschlossen.">)>
 <COND (,LENS-READY <TELL " Der Strahl hält auf einem leeren Stück Wasser.">)>
 <TELL " Eine Leiter führt zum Absatz hinunter. Die Galerie läuft östlich." CR>)>>

<ROUTINE GALLERY-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Wind summt unter dem Galerie-Dach. Eine Messingglocke hängt in Reichweite.">
 <COND (,LENS-READY
        <COND (<FSET? ,EBELL ,TOUCHBIT> <TELL " Kit steht neben der Glocke, seine Hand weg von der Klöppelbremse.">)
              (<FSET? ,EBRAKE ,TOUCHBIT> <TELL " Kit steht neben dir. Seine Hand liegt ruhig neben der Bremse.">)
              (T <TELL " Kit hält seinen Daumen auf der Klöppelbremse.">)>)>
 <TELL " Die Laternenkammer liegt westlich." " Die Galerie führt östlich zur Zeugenreling." CR>)>>

<ROUTINE EBENCH-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Eine lange Holzbank, an beiden Enden glänzend abgenutzt. Niemand saß in der Mitte, es sei denn, eine ganze Familie wartete auf das Boot." CR>)
  (<VERB? CLIMB-ON CLIMB-FOO> <TELL "Du setzt dich an ein Ende. Nach einem Moment merkst du, dass du am anderen Ende Platz gelassen hast, wie du es immer getan hast." CR>
   <COND (<AND ,EBB-KNOCK-ANSWERED <NOT <FSET? ,EBENCH ,TOUCHBIT>> <IN? ,EKIT ,HALL>>
          <FSET ,EBENCH ,TOUCHBIT> <SCORE-UPD 5>
          <TELL "Du klopfst aufs Holz. Kit setzt sich. Unter dir knarrt die Bank einmal. Unter ihm gar nicht." CR>)>
   <RTRUE>)
  (<VERB? RUB> <TELL "Das Holz ist entlang der ganzen Länge feucht, außer an einer trockenen Stelle, wo Kits Tasche abgestellt wurde." CR>)
  (<VERB? LOOK-UNDER> <TELL "Staub, eine tote Motte und ein Kreidezeichen eines Kindes, das zeigt, wie weit die Flut einmal hereinkam." CR>)
  (<VERB? SMELL> <TELL "Nasses Holz und Teer, der Geruch jedes Winters, den du hier wartend verbracht hast." CR>)
  (<VERB? TAKE MOVE> <TELL "Sie ist am Boden befestigt, damit die Stürme sie nicht umwerfen konnten." CR>)>>

<ROUTINE EKIT-F ()
 <COND
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,EMUG>>
   <TELL "„Mein Becher? Er müsste noch in der Küche stehen.“ Kit zieht die Ärmel über die Finger. „Lass ihn da. Ich weiß, wo ich ihn finde.“" CR>)
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,EBB-PROMISE>>
   <TELL "„Du hast gesagt, du würdest auf mich warten.“ Kit schaut zur Tür. „Das habe ich mir gemerkt.“" CR>)
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,EBB-MODEL-FERRY>>
   <TELL "Kit schaut zum Wasser. „Die letzte Fähre. Wir nannten sie damals nicht so.“" CR>)
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,EBB-SIGHT-CARD>>
   <COND (,EBB-SIGHT-SHARED
          <TELL "Kit drückt seinen Daumen gegen seinen Zeigefinger und hinterlässt eine Naht, die nicht breiter ist als die Falte auf der alten Karte. „Ein Licht. Man kann sicher darüber sein, ohne über alles sicher zu sein.“" CR>)
         (T <TELL "„Es gab ein zweites Licht,“ sagt Kit. Er dreht eine Hand halb um, als würde er noch immer die Karte halten. „Ich konnte nicht sagen, ob es meins war. Probier es in der Sichthaube, so wie wir es früher taten.“" CR>)>
   <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,ETALLY>>
   <COND (,TALLY-READ
          <TELL "Kit macht das Geräusch, das er früher machte, wenn ein Knoten sich nicht lösen wollte. „Ich dachte, du würdest sagen, ich sei dabei gewesen, als der Wärter fragte. Ich konnte nicht für dich antworten.“ Er lässt dir etwas Zeit, bevor er dich wieder ansieht." CR>)
         (T <TELL "Kit rollt den Saum seines Ärmels zwischen zwei Fingern. „Lies, was geschrieben wurde, bevor du mich fragst, was gemeint war.“" CR>)>
   <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)
  (<VERB? EXAMINE TELL>
   <COND (<AND ,LENS-READY <FSET? ,EBELL ,TOUCHBIT>>
          <TELL "Kit schaut auf die Lichter am Ufer. „Erzähl ihnen nicht, dass ich keine Angst hatte,“ sagt er. „Ich hatte Angst. Ich bin trotzdem gegangen.“" CR>)
         (<AND ,LENS-READY <FSET? ,EBRAKE ,TOUCHBIT>>
          <TELL "Er hört zu, ohne aufzusehen. „Du musst nicht warten, bis jemand am Ufer antwortet. Ich kann dich von hier aus hören.“" CR>)
         (,LENS-READY <TELL "Kits Mantel ist durchnässt, obwohl die Galerie ein Dach hat. „Du musst es nicht schön machen,“ sagt er. „Du musst nur sagen, was passiert ist.“ Du kannst dich nicht daran erinnern, wie er die Treppe hinaufkam." CR>)
    (,TALLY-READ <TELL "Kit sieht noch neunzehn aus, in seinem alten Ölzeugmantel. „Sie löschen nicht jeden Namen,“ sagt er. „Nur die, von denen sie denken, dass niemand danach fragen wird.“" CR>)
    (T <TELL "In seinem alten Ölzeug sieht Kit immer noch aus wie neunzehn. „Du hast versprochen, nicht wieder einfach zu verschwinden“, sagt er. Seltsam. In deiner Erinnerung war er es, der dir das versprochen hatte." CR>)>)
  (<VERB? RUB> <TELL "Du streckst die Hand nach seinem Ärmel aus. Er bewegt sich genau in diesem Moment, wie er es immer tat, und deine Hand schließt sich auf kalter Luft." CR>)
  (<VERB? LISTEN> <TELL "Unter dem Regen hörst du die Schnalle an seinem Stiefel, und sonst nichts. Nicht einmal seinen Atem." CR>)
  (<VERB? SMELL> <TELL "Nasses Ölzeug und Meerwasser, als wäre er gerade vom Boot hereingekommen." CR>)
  (<VERB? KISS> <TELL "Er weicht verlegen aus, wie damals als er klein war." CR>)
  (<VERB? HELLO> <TELL "„Hallo selbst,“ sagt Kit, als wärst du nur eine Stunde weg gewesen." CR>)
  (<VERB? FOLLOW> <TELL "Er ist direkt neben dir. Er war es heute Nacht immer." CR>)
  (<VERB? TAKE PUSH MOVE> <TELL "Du streckst die Hand aus, um ihn zu lenken, und irgendwie ist er schon einen Schritt zur Seite." CR>)
  (<VERB? ATTACK KICK> <TELL "Du hast deinen Bruder seit du zwölf warst nicht mehr geschlagen, und heute Nacht fängst du nicht damit an." CR>)>>

;"Kit keeps the other half of a childhood signal. He answers from the
hall, never from the gallery or an empty room."
<GLOBAL EBB-KNOCK-PENDING <>>
<GLOBAL EBB-KNOCK-ANSWERED <>>
<ROUTINE I-EBB-KITCHEN-WALL ()
 <SETG EBB-KNOCK-PENDING <>>
 <COND (<NOT <IN? ,EKIT ,HALL>> <RFALSE>)>
 <SETG EBB-KNOCK-ANSWERED T> <SCORE-UPD 5>
 <COND (<EQUAL? ,HERE ,KITCHEN>
        <TELL "Zweimal klopft es von der anderen Seite der Wand. Eine Pause. Noch einmal. Deine Finger wissen es vor dir: das Zeichen für „Halt mir einen Platz frei“." CR>)
       (<EQUAL? ,HERE ,HALL>
        <TELL "Kit klopft zweimal an die Küchenwand, wartet und klopft noch einmal. Früher hieß das: „Halt mir einen Platz frei.“" CR>)
       (T <RFALSE>)>>

<ROUTINE EMUG-F ()
 <COND
  (<VERB? EXAMINE SEARCH READ LOOK-UNDER> <COND (<NOT ,MUG-SEEN> <SCORE-UPD 3>)> <SETG MUG-SEEN T> <TELL "Die weiße Glasur ist am Rand sauber und dort abgeplatzt, wo Kit seine Zähne immer dagegen gestoßen hat. Jemand hat seine Initialen von der Seite abgekratzt. Aber unter dem Henkel, wo sonst niemand hinschaut, hat er sie selbst wieder eingeritzt: K. R." CR>)
  (<VERB? TAKE> <TELL "Du hebst die Tasse hoch und stellst sie dann genau auf ihren sauberen Ring zurück." CR> <PERFORM ,V?EXAMINE ,EMUG> <RTRUE>)
  (<VERB? SMELL> <TELL "Schwach, unmöglich, nach warmem Kakao." CR>)
  (<VERB? RUB> <TELL "Der Rand ist glatt und leicht warm, als wäre er gerade erst hingestellt worden." CR>)
  (<VERB? LOOK-INSIDE> <TELL "Er ist leer, trocken und sauber. In neun Wintern hat sich kein Staub darin niedergelassen." CR>)
  (<VERB? KNOCK> <TELL "Du tippst auf die Glasur. Zwei Töne antworten: einer vom Becher, und ein leiserer von der Wand dahinter." CR>
   <COND (<AND <IN? ,EKIT ,HALL> <NOT ,EBB-KNOCK-PENDING> <NOT ,EBB-KNOCK-ANSWERED>>
          <SETG EBB-KNOCK-PENDING T>
          <ENABLE <QUEUE I-EBB-KITCHEN-WALL 2>>)>
   <RTRUE>)
  (<VERB? DRINK DRINK-FROM> <TELL "Es ist nichts drin, und er gehört dir nicht." CR>)>>

<ROUTINE ERANGE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Ein schwarzer eiserner Herd, einst das Herz des Hauses. Seit Jahren hat kein Feuer mehr darin gebrannt. Auf dem Regal darüber hielt der Wärter die Becher der Familie; nur einer ist geblieben." CR>)
  (<VERB? OPEN LOOK-INSIDE> <TELL "Die Ofentür knarrt auf alte Asche und nichts weiter. Du drückst sie wieder zu." CR>)
  (<VERB? CLOSE> <TELL "Die Ofentür ist bereits auf ihrer kalten Asche geschlossen." CR>)
  (<VERB? RUB> <TELL "Eiskalt. Deine Finger kommen grau vom Ruß." CR>)
  (<VERB? SMELL> <TELL "Alter Ruß, und ganz leicht, verbrannter Toast. Kit hat den Toast immer angebrannt." CR>)
  (<VERB? LIGHT> <TELL "Es gibt keine Kohle, und seit Jahren hat niemand welche hereingebracht." CR>)>>

<ROUTINE ETALLY-F ()
 <COND
  (<VERB? EXAMINE READ SEARCH> <COND (<NOT ,TALLY-READ> <SCORE-UPD 3>)> <SETG TALLY-READ T> <TELL "Das Blatt verzeichnet die letzte Überfahrt der Fähre. Drei Namen fuhren mit dem Boot hinaus, und nur zwei wurden wieder gezählt. Der Wärter zählte den dritten nicht; stattdessen strich er die Zeile durch. Am Rand stehen in deiner eigenen Handschrift die Worte „Ich habe gesagt, der dritte war niemals dort.“ Unter der durchgestrichenen Zeile sind die Initialen K. R. noch erkennbar." CR>)
  (<VERB? LOOK-BEHIND LOOK-UNDER>
   <COND (<NOT ,TALLY-READ> <SCORE-UPD 3>)> <SETG TALLY-READ T>
   <TELL "Du hebst eine lose Ecke an, ohne die Nägel herauszuziehen. Auf der Rückseite stechen die ersten zwei Einträge des Wärters hervor. Unter dem harten Strich durch den dritten fühlst du die zwei kleinen Buchstaben, die er zuerst schrieb: K. R. Am Rand sind die Spuren einer anderen Hand. Du erkennst ihr erstes verschnörkeltes I; du warst alt genug, um es zu schreiben, und alt genug zu wissen, was du meintest: „Ich habe gesagt, der dritte war niemals dort.“" CR>)
  (<VERB? RUB> <TELL "Unter deiner Fingerspitze ist die durchgestrichene Zeile rau, wo jemand mit Essig daran geschrubbt hat, um die Tinte zu heben." CR>)
  (<VERB? SMELL> <TELL "Essig, am stärksten auf der dritten Zeile." CR>)
  (<VERB? TAKE MOVE> <TELL "Es ist fest an sein Brett genagelt, und du willst es nicht tragen." CR>)
  (<VERB? DESTROY> <TELL "Du hast vor neun Wintern genug aus diesem Haus gerissen." CR>)>>

<ROUTINE EPLATE-F ()
 <COND
  (<VERB? EXAMINE READ> <COND (<NOT ,PLATE-READ> <SCORE-UPD 3>)> <SETG PLATE-READ T> <TELL "Anweisungen für eine Suche auf See, in Messing gestanzt. ÖFFNE den seewärtigen Laden. DREHE die Linse, bis sie den fehlenden Liegeplatz, den Ort, wo das verlorene Boot sein sollte, in ihrem Licht hält. Dann LÄUTE auf der Galerie die Glocke, um das Ufer als Zeugen zu rufen, oder ZIEHE die Bremse, um eine private Mahnwache zu halten. Läute die Glocke NIEMALS in ein unbeleuchtetes Meer." CR>)
  (<VERB? RUB> <TELL "Die Buchstaben sind neben DREHEN glattgerieben, als hätten viele Finger dort geruht, bevor sie es taten." CR>)
  (<VERB? SMELL> <TELL "Messsingpolitur. Jemand hält es hell." CR>)
  (<VERB? TAKE MOVE> <TELL "Es ist fest an die Wand geschraubt." CR>)>>

<ROUTINE EWATER-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Wassertropfen sammeln sich am Fuß der Wand und kriechen aufwärts, langsam wie Schnecken, bis sie in der Decke verschwinden, in Richtung der Laternenkammer." CR>)
  (<VERB? RUB> <TELL "Kalt. Als du den Finger an die Zunge führst, schmeckt er nach Salz: Meerwasser, nicht Regen." CR>)
  (<VERB? SMELL> <TELL "Es riecht nach dem Meer zur Wendezeit der Flut." CR>)
  (<VERB? TAKE> <TELL "Der Tropfen läuft unter deinem Finger hervor und klettert weiter." CR>)>>

<ROUTINE ESHUT-F ()
 <COND
  (<VERB? EXAMINE> <COND (<FSET? ,ESHUT ,OPENBIT> <TELL "Der Laden ist aufgekeilt. Dahinter ist nur das dunkle Meer, das auf ein Licht wartet." CR>)
    (T <TELL "Ein schmaler eiserner Laden in der seewärtigen Wand, bündig mit seinem Rahmen durch einen einfachen Riegel gehalten. Nichts ist verschlossen; er muss nur geöffnet werden." CR>)>)
  (<VERB? OPEN> <COND (<FSET? ,ESHUT ,OPENBIT> <TELL "Er ist bereits offen." CR>)
    (T <FSET ,ESHUT ,OPENBIT> <TELL "Du hebst den Riegel und schwingst den Laden hinaus. Der Wind tritt ins Zimmer wie jemand, der zu spät zum Abendessen kommt. Er riecht nach Kits nassem Mantel." CR>)>)
  (<VERB? CLOSE> <COND (,LENS-READY <TELL "Das Licht braucht jetzt das Meer. Du lässt den Laden offen." CR>)
    (<FSET? ,ESHUT ,OPENBIT> <FCLEAR ,ESHUT ,OPENBIT> <TELL "Der Wind muss wieder draußen warten." CR>)
    (T <TELL "Er ist bereits geschlossen." CR>)>)
  (<VERB? KNOCK> <COND (<FSET? ,ESHUT ,OPENBIT> <TELL "Es gibt nichts zum Klopfen außer Wind." CR>)
    (T <TELL "Das Eisen tönt dumpf. Draußen rasselt einmal ein loser Bolzen als Antwort." CR>)>)
  (<VERB? LISTEN> <COND (<FSET? ,ESHUT ,OPENBIT> <TELL "Das Meer, sehr nah, atmend an den Felsen ein und aus." CR>)
    (T <TELL "Der Wind drückt von außen dagegen, wie jemand, der sich an eine Tür lehnt." CR>)>)
  (<VERB? RUB> <TELL "Kaltes Eisen mit einer Salzkruste. Der Riegel bewegt sich leicht unter deinem Daumen." CR>)>>

<ROUTINE ELENS-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Die Signallinse ist ein großer Ring aus violettem Glas, der von Hand durch eine fingerförmige Vertiefung in ihrem Rand gedreht wird. Statt Himmelsrichtungen ist der Rand mit den Liegeplätzen der Fähre markiert, den Stellen auf dem Wasser, wo jedes Boot sein sollte. Der Hersteller hat eine zusätzliche Kerbe am Ende geschnitten." CR>)
  (<VERB? TURN SPIN DREHEN> <COND (,LENS-READY <TELL "Du wirst sie jetzt nicht wegdrehen. Das würde seinen Namen ein zweites Mal löschen." CR>)
    (<NOT <FSET? ,ESHUT ,OPENBIT>> <TELL "Der Strahl bricht am geschlossenen Laden. Das Glas zittert vor eingeschlossenem Licht." CR>)
    (<OR <NOT ,MUG-SEEN> <NOT ,TALLY-READ> <NOT ,PLATE-READ>>
     <TELL "Du drehst sie eine Kerbe weiter, dann hältst du inne. Welcher Liegeplatz wurde leer gelassen? Das weißt du noch nicht. Die Signalanweisungen auf dem Absatz und die Aufzeichnungen und Erinnerungsstücke in den Räumen darunter würden es dir sagen; ein glücklicher Dreh hilft nicht." CR>)
    (T <SETG LENS-READY T> <SCORE-UPD 10> <FCLEAR ,EBRAKE ,INVISIBLE> <MOVE ,EKIT ,GALLERY> <REMOVE ,EBAG>
     <TELL "Du drehst das Glas zur zusätzlichen Kerbe am Ende des Randes. Der Strahl schwenkt über das Wasser und legt sich auf einen leeren Liegeplatz, wo kein Boot liegt. Auf der Treppe unten hörst du die Stiefelschnalle, die du auf dem Damm gehört hast, und du merkst, dass Kit nicht mehr bei dir ist. Auf der Galerie östlich ruft jemand seinen Namen mit deiner Stimme." CR>)>)
  (<VERB? RUB> <TELL "Das Glas ist warm, als würde darin bereits ein Licht brennen." CR>)
  (<VERB? LISTEN> <TELL "Dein Ohr nimmt einen anhaltenden Ton vom Glas auf. Es ist der Ton, den der Fährmann summte, während er die Lampe aufzog." CR>)
  (<VERB? LOOK-INSIDE> <TELL "Durch das violette Glas sieht der Regen auf den Fenstern aus wie eine Menge kleiner, wartender Lichter." CR>)
  (<VERB? TAKE MOVE> <TELL "Es wiegt mehr als du, und es kann nur gedreht werden." CR>)>>

<ROUTINE EBELL-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Eine Messingglocke, an ihrer Halterung festgeschraubt, mit einem langen Klöppel, der dort hellgerieben ist, wo Hände danach griffen. Der Wärter läutete sie, um die Leute vom Ufer zu rufen, damit sie eine Suche bezeugen konnten." CR>)
  (<VERB? TAKE> <TELL "Sie ist am Haus festgeschraubt. Du könntest sie hier läuten." CR>)
  (<VERB? RING> <COND (<NOT ,LENS-READY> <TELL "Nicht ins dunkle Meer. Leuchte den fehlenden Liegeplatz zuerst mit der Linse aus; die Laternenkammer liegt zurück im Westen." CR>)
    (T <COND (<NOT ,EBB-ENDING> <SCORE-UPD 6>)> <SETG EBB-ENDING T> <EBB-RETURN-DETAIL> <EBB-SIGHT-CODA> <EBB-DRIFT-CODA>
       <COND (<FSET? ,EBELL ,TOUCHBIT> <TELL "Du lässt die Worte weg, mit denen du aus einem verängstigten Jungen einen anderen Jungen gemacht hast." CR CR>)>
       <TELL "Der erste Ton ist hässlich. Der zweite weckt ein Licht jenseits des Wassers. Zwischen dem zweiten und dem dritten Ton rufst du: „Kit Rook war an Bord! Ich habe zugelassen, dass ihr ihn aus der Liste streicht.“ Du bleibst auf der Galerie, bis die erste Lampe am Ufer sich hierher dreht. Jemand am Ufer wird das Zählbuch öffnen müssen, um die Stelle zu finden, wo sein Name abgekratzt wurde." CR CR "ENDE: DAS UFER HÖRT" CR> <FINISH>)>)
  (<VERB? RUB> <TELL "Das Messing ist nass und kalt, und es summt unter deiner Hand im Wind." CR>)
  (<VERB? LISTEN> <TELL "Selbst ungeläutet gibt die Glocke einen leisen, hohen Ton ab, wenn der Wind über ihre Mündung streicht." CR>)
  (<VERB? KNOCK>
   <TELL "Du tippst mit einem Knöchel dagegen. Es antwortet mit einem kleinen Ton, zu klein um zu tragen, der im Regen erstirbt." CR>
   <COND (<AND ,LENS-READY <NOT <FSET? ,EBELL ,TOUCHBIT>>>
          <FSET ,EBELL ,TOUCHBIT> <FCLEAR ,EBRAKE ,TOUCHBIT>
          <TELL "Kit nimmt die Hand von der Bremse. „Es muss nicht so weit gehen, dass sie alle es hören,“ sagt er. „Eine Person, die sich umdreht, würde genügen.“" CR>)>
   <RTRUE>)>>

<ROUTINE EBRAKE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Eine Messing-Bremse, die den Klöppel von der Glocke zurückzieht und dort hält. Mit der Glocke zum Schweigen gebracht, würde niemand am Ufer etwas hören, aber niemand hier müsste auf eine Antwort warten. Es ist ein Weg, privat Wache zu halten." CR>)
  (<VERB? MOVE PULL> <COND (,LENS-READY <COND (<NOT ,EBB-ENDING> <SCORE-UPD 6>)> <SETG EBB-ENDING T>
   <EBB-RETURN-DETAIL> <EBB-SIGHT-CODA> <EBB-DRIFT-CODA>
   <COND (<FSET? ,EBRAKE ,TOUCHBIT> <TELL "Du wendest dich zu Kit, nicht zu den dunklen Fenstern am Ufer." CR CR>)>
   <TELL "Du ziehst den Klöppel zurück und hältst ihn. In der Stille, wo die Glocke geläutet hätte, sprichst du seinen Namen, einmal. Die Linse hält ihr Licht auf dem leeren Liegeplatz bis zum Morgengrauen. Du wirst seinen Namen selbst über den Damm zurücktragen, ohne das Ufer zu bitten, es zu bezeugen. Seine Erinnerung nach Hause zu tragen bedeutet nicht, ihn hier zu lassen." CR CR "ENDE: DAS LICHT BLEIBT" CR> <FINISH>) (T <TELL "Das Licht muss zuerst bereit sein." CR>)>)
  (<VERB? RUB>
   <COND (<NOT ,LENS-READY> <TELL "Die Kälte fließt vom Messing in deine Finger." CR>)
         (<FSET? ,EBRAKE ,TOUCHBIT> <TELL "Kit hält seine Hand bei deiner. Das Messing ist noch kalt." CR>)
         (T <FSET ,EBRAKE ,TOUCHBIT> <FCLEAR ,EBELL ,TOUCHBIT>
            <TELL "Du legst einen Finger an die Bremse, ohne sie zu ziehen. Kit legt seine Hand nah an deine, nicht darauf. „Wenn du es zuerst mir sagen willst, bleibe ich,“ sagt er." CR>)>
   <RTRUE>)
  (<VERB? LISTEN> <TELL "Der Klöppel streift die Bremse gerade im Wind. Es klingt wie Zähne, die sich beinahe schließen." CR>)>>

<ROUTINE ECAUSE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Große viereckige Steine, an den Rändern grün, mit getrocknetem Seetang in den Fugen dazwischen. Du und Kit seid früher hier der Flut entlanggerannt." CR>)
  (<VERB? RUB> <TELL "Die Steine sind schlüpfrig und kalt. Der Seetang knistert unter deinen Fingern wie altes Papier." CR>)
  (<VERB? LISTEN>
   <COND (,LENS-READY <TELL "Deine Stiefel auf den Steinen, das Meer auf beiden Seiten. Diesmal, wenn du anhältst, gibt es keine zweiten Schritte, die mit dir anhalten." CR>)
         (T <TELL "Deine Stiefel auf den Steinen, das Meer auf beiden Seiten, und einmal, direkt hinter dir, ein zweites Paar Stiefel im Gleichschritt." CR>)>)>>

<ROUTINE ESEA-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Schwarzes Wasser auf beiden Seiten des Damms, flach wie ein Schiefer. Weit draußen, wo die Fähre zu überqueren pflegte, bewegt sich nichts." CR>)
  (<VERB? LISTEN> <TELL "Es saugt und seufzt an den Steinen, geduldig, wie es immer tat." CR>)
  (<VERB? SMELL> <TELL "Salz und Tang und Kälte. Der Geruch von zu Hause." CR>)
  (<VERB? SWIM DRINK THROUGH> <TELL "Nicht heute Nacht. Nicht hier." CR>)>>

<ROUTINE EHOUSE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Das Fluthaus steht auf seinem Felsen am Ende des Damms, hoch und schmal, mit der gläsernen Laternenkammer obenauf. Ein Fenster ist beleuchtet, ein gleichmäßiges gelbes Licht. Niemand hat das Haus seit Jahren bewohnt, und es hat nie Strom gehabt." CR>)
  (<VERB? LISTEN> <TELL "Von hier kannst du nichts außer dem Meer hören. Das Licht flackert nicht." CR>)
  (<VERB? THROUGH> <DO-WALK ,P?NORTH> <RTRUE>)
  (<VERB? KNOCK> <TELL "Du klopfst an die windzugewandte Wand. Ein Laden irgendwo oben hebt sich und fällt." CR>)>>

<ROUTINE EPANE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Eine Scheibe des Hallenfensters ist zerbrochen, und Regen kommt in kleinen Böen hindurch. Jemand hat vor Jahren einen Lappen in die Ecke des Rahmens gestopft." CR>)
  (<VERB? RUB> <TELL "Die gebrochene Kante ist glattgerieben, wie Meerglas." CR>)
  (<VERB? LISTEN> <TELL "Der Wind pfeift durch den Spalt auf einem einzelnen tiefen Ton." CR>)>>

<ROUTINE EBAG-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Kits alter Seesack von der Fähre. Das Segeltuch ist so nass, dass die roten Nähte schwarz aussehen." CR>)
  (<VERB? OPEN SEARCH LOOK-INSIDE TAKE MOVE> <COND (<IN? ,EKIT ,HERE> <TELL "Kit legt die Hand auf die Tasche. „Noch nicht“, sagt er." CR>)
    (T <TELL "Du gleitest kurz zur Tür, halb erwartest du, dass Kit dich aufhält. Er tut es nicht, und trotzdem lässt du die Tasche in Ruhe. Es ist seine, um sie zu öffnen." CR>)>)
  (<VERB? SMELL> <TELL "Nasse Leinwand und Meerwasser." CR>)
  (<VERB? LISTEN> <TELL "Wasser tropft vom Riemen, aber du hörst es nie auf den Boden treffen." CR>)>>

<ROUTINE ESTAIRS-F ()
 <COND
  (<VERB? EXAMINE>
   <COND (<EQUAL? ,HERE ,HALL> <TELL "Steile Holzstufen, in der Mitte ausgehöhlt. Der Absatz oben liegt im Schatten." CR>)
         (T <TELL "Die Holzstufen fallen südlich zur Halle. Die separate Eisenleiter führt dich höher." CR>)>)
  (<VERB? LISTEN> <TELL "Ein Stiefel, sehr vorsichtig gesetzt, auf einer Stufe, die du nicht sehen kannst. Dann nichts." CR>)
  (<VERB? CLIMB-FOO CLIMB-ON CLIMB-UP CLIMB-DOWN>
   <COND (<EQUAL? ,HERE ,HALL>
          <COND (<VERB? CLIMB-DOWN> <TELL "Von hier führen die Stufen nur hinauf, zum Absatz." CR>)
                (T <DO-WALK ,P?NORTH>)>)
         (<VERB? CLIMB-UP> <TELL "Die Stufen führen zurück zur Halle. Um höher zu gehen, benutze " THE ,ELADDER ,PERIOD>)
         (T <DO-WALK ,P?SOUTH>)>
   <RTRUE>)>>

<ROUTINE ELADDER-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Die Treppe endet hier. Eine kurze Eisenleiter führt den Rest des Weges hinauf, durch eine Luke in die Laternenkammer." CR>)
  (<VERB? RUB> <TELL "Die Sprossen sind kalt und nass, und von den Händen des Wärters hellgerieben." CR>)
  (<VERB? CLIMB-FOO CLIMB-ON CLIMB-UP THROUGH> <DO-WALK ,P?UP> <RTRUE>)
  (<VERB? CLIMB-DOWN> <TELL "Du stehst am Fuß der Leiter. Die Holztreppe zurück zur Halle liegt südlich." CR>)
  (<VERB? KNOCK> <TELL "Die Leiter klingt gegen ihre Halterungen. Wasser klettert weiter an der Wand daneben." CR>)>>

<ROUTINE EMOON-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Ein dünner Streifen Mondlicht kommt durch das Fenster und liegt wie ein fallendes Band über dem kalten Herd." CR>)
  (<VERB? RUB> <TELL "Du legst die Hand hinein. Es ist nicht wärmer als der Rest des Zimmers." CR>)>>

<ROUTINE EWINDOWS-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Die Laternenkammer ist mit Glas ausgekleidet. Regen läuft jede Scheibe herab, und die Linse färbt jeden Tropfen violett." CR>)
  (<VERB? RUB> <TELL "Du wischt eine Scheibe mit deinem Ärmel. Draußen ist nur das dunkle Meer und eine Stelle darauf, wo ein Licht sein sollte." CR>)
  (<VERB? KNOCK> <TELL "Das Glas gibt einen dumpfen, zitternden Ton zurück." CR>)>>

<ROUTINE EGALLERY-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Ein schmaler eiserner Laufgang um die Spitze des Hauses, mit einem Geländer auf der Meeresseite und einem kleinen Dach darüber. Von hier aus konnte der Wärter die gesamte Überfahrt sehen." CR>)
  (<VERB? RUB> <TELL "Das Geländer ist mit Salz verkrustet und an einer Stelle poliert, wo jemand lange stand und sich festhielt." CR>)
  (<VERB? LISTEN> <TELL "Der Wind summt entlang des Geländers. Darunter kannst du fast eine Melodie heraushören, die Kit zu pfeifen pflegte." CR>)>>

<VOC-EXACT-FIRST "entfalten" "öffnen">
<VOC-EXACT-FIRST "abrollen" "öffnen">

<GLOBAL HINT-KEY 0>
<GLOBAL HINT-LEVEL 0>

<GLOBAL EBB-WITNESS-1-USED <>>
<GLOBAL EBB-KEEP-9-USED <>>

<ROUTINE EBB-WITNESS-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Die Kerbe wurde genau dort eingeschnitten, wo Zeugen vom Ufer ein Kind sehen konnten, das beide Hände ans Geländer presste." CR>)
  (<VERB? RUB>
   <COND (,EBB-WITNESS-1-USED <TELL "Der Einschnitt ist alt, auch wenn die Oberfläche nass ist." CR>)
         (T <SETG EBB-WITNESS-1-USED T> <SCORE-UPD 5> <TELL "In der Kerbe ist Salz, kein frisches Holz. Kit stand hier im Sturm, lange bevor er groß genug war, die Glocke zu läuten." CR>)>)
  (T <RFALSE>)>>

<ROUTINE EBB-WITNESS-1-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Der Nagel eines Kindes würde in die Kerbe im niedrigen Zeugengeländer passen. Die Außengalerie liegt westlich." CR>
  <RTRUE>)>>

<ROUTINE EBB-KEEP-9-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Seine Schrauben wurden mehr als einmal überlackiert. Zwischen den Schrauben ist Platz für zwei Namen." CR>)
  (<VERB? RUB>
   <COND (,EBB-KEEP-9-USED <TELL "Die zweite Stelle bleibt auf dem Namensschild frei." CR>)
         (T <SETG EBB-KEEP-9-USED T> <SCORE-UPD 5> <TELL "Du wischst die Salzkruste ab. Der zweite Name wurde von einer anderen Hand geschrieben, aber nicht von einer weniger sorgfältigen." CR>)>)
  (T <RFALSE>)>>

<ROUTINE EBB-KEEP-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Das emaillierte Namensschild fängt ein Rechteck grauen Lichts knapp über dem Rand des Schreibtischs. Im Südosten liegt die Wartehalle." CR>
  <RTRUE>)>>

<ROUTINE EBB-ANNEX-HINT ()
 <RFALSE>>

<ROUTINE EBB-RETURN-DETAIL ()
 <COND (<FSET? ,EBENCH ,TOUCHBIT>
        <TELL "Diesmal weißt du genau, wo er saß." CR>)>
 <RFALSE>>

<ROUTINE EBB-DRIFT-CODA ()
 <COND (<AND ,EBB-WITNESS-1-USED ,EBB-KEEP-9-USED>
        <TELL "Die Kerbe im Geländer ist so hoch, wie seine Hand mit sieben reichte. Neben deinem Namen am Schreibtisch steht seine erwachsene Schrift. Beides gehört zu ihm." CR>)>>

;"Leserseitige Vorschläge für offene Routen."
<ROUTINE SUGGEST-ACTIONS ()
 <COND
  (<EQUAL? ,HERE ,CAUSEWAY>
   <CHOICE "causeway.listen" "Den Schritten zuhören" "lauschen" ,CHOICE-INTERACT 60>
   <CHOICE "causeway.1" "Das Fluthaus betreten" "norden" ,CHOICE-INVESTIGATE 99>
   <COND (<IN? ,EKIT ,CAUSEWAY> <CHOICE "causeway.kit" "Mit Kit sprechen" "untersuche jüngeren kit" ,CHOICE-INTERACT 90>)>)
  (<EQUAL? ,HERE ,HALL>
   <COND (<IN? ,EKIT ,HALL> <CHOICE "hall.1" "Mit Kit sprechen" "untersuche jüngeren kit" ,CHOICE-INVESTIGATE 99>)>
   <CHOICE "hall.bench" "Einen Moment auf der Wartebank sitzen" "sitz auf bank" ,CHOICE-INTERACT 90>
   <CHOICE "hall.2" "In die Küche schauen" "westen" ,CHOICE-INVESTIGATE 98>
   <CHOICE "hall.3" "Das Zählbüro prüfen" "osten" ,CHOICE-INVESTIGATE 97>
   <CHOICE "hall.4" "Die Treppe hinaufsteigen" "norden" ,CHOICE-INVESTIGATE 96>
   <CHOICE "hall.5" "Zurück auf den Damm treten" "süden" ,CHOICE-INVESTIGATE 95>)
  (<EQUAL? ,HERE ,KITCHEN>
   <CHOICE "kitchen.1" "Kits Becher ansehen" "untersuche kinderbecher" ,CHOICE-INVESTIGATE 99>
   <CHOICE "kitchen.mug-knock" "Den Becher antippen" "klopfe auf becher" ,CHOICE-INTERACT 60>
   <CHOICE "kitchen.range" "Den kalten eisernen Herd öffnen" "öffne eisernen herd" ,CHOICE-INTERACT 90>
   <CHOICE "kitchen.2" "Zurück zur Halle" "osten" ,CHOICE-INVESTIGATE 98>)
  (<EQUAL? ,HERE ,OFFICE>
   <CHOICE "office.1" "Das Zählblatt lesen" "lies altes blatt" ,CHOICE-INVESTIGATE 99>
   <CHOICE "office.touch" "Einen Finger über die durchgestrichene Zeile führen" "berühre altes blatt" ,CHOICE-INTERACT 90>
   <CHOICE "office.2" "Zurück zur Halle" "westen" ,CHOICE-INVESTIGATE 98>)
  (<EQUAL? ,HERE ,LANTERN-LANDING>
   <CHOICE "stairs.1" "Die Signalanweisungen lesen" "lies signalschild" ,CHOICE-INVESTIGATE 99>
   <CHOICE "stairs.water" "Das aufsteigende Wasser an der Wand berühren" "berühre wasser" ,CHOICE-INTERACT 90>
   <CHOICE "stairs.2" "Zur Laterne hinaufgehen" "oben" ,CHOICE-INVESTIGATE 98>
   <CHOICE "stairs.3" "Zurück zur Halle" "süden" ,CHOICE-INVESTIGATE 97>)
  (<EQUAL? ,HERE ,LANTERN>
   <CHOICE "lantern.listen" "Ein Ohr ans warme Glas legen" "lausche linse" ,CHOICE-INTERACT 60>
   <CHOICE "lantern.1" "Die Linse untersuchen" "untersuche linse" ,CHOICE-INVESTIGATE 99>
   <COND (<NOT <FSET? ,ESHUT ,OPENBIT>> <CHOICE "lantern.2" "Den seewärtigen Laden öffnen" "öffne seewärtigen laden" ,CHOICE-INVESTIGATE 98>)>
   <COND (<NOT ,LENS-READY> <CHOICE "lantern.3" "Eine Stelle an der Linse versuchen" "drehe signallinse" ,CHOICE-INVESTIGATE 97>)>
   <CHOICE "lantern.4" "Zur Galerie hinausgehen" "osten" ,CHOICE-INVESTIGATE 96>
   <CHOICE "lantern.5" "Wieder hinuntergehen" "unten" ,CHOICE-INVESTIGATE 95>)
  (<EQUAL? ,HERE ,GALLERY>
   <CHOICE "gallery.1" "Die Glocke untersuchen" "untersuche glocke" ,CHOICE-INVESTIGATE 99>
   <COND (,LENS-READY <CHOICE "gallery.2" "Das Ufer als Zeugen rufen" "läute zeugenglocke" ,CHOICE-INVESTIGATE 98>)>
   <COND (,LENS-READY <CHOICE "gallery.brake-listen" "Der Bremse zuhören vor der Entscheidung" "lausche klöppelbremse" ,CHOICE-INTERACT 60>)>
   <COND (,LENS-READY <CHOICE "gallery.3" "Die Bremse für eine stille Mahnwache ziehen" "ziehe klöppelbremse" ,CHOICE-INVESTIGATE 97>)>
   <COND (<IN? ,EKIT ,GALLERY> <CHOICE "gallery.kit" "Vor der Entscheidung mit Kit sprechen" "untersuche jüngeren kit" ,CHOICE-INTERACT 99>)>
   <COND (<NOT ,LENS-READY> <CHOICE "gallery.listen" "Der Glocke im Wind zuhören" "lausche zeugenglocke" ,CHOICE-INTERACT 90>)>
   <CHOICE "gallery.4" "Zurück zur Laternenkammer" "westen" ,CHOICE-INVESTIGATE 96>)
 >>

;"Sichtübung. Nichts hier ersetzt die offiziellen Beweise."
<GLOBAL EBB-SIGHT-INWARD <>>
<GLOBAL EBB-SIGHT-COVERED <>>
<GLOBAL EBB-SIGHT-SAW-NORMAL <>>
<GLOBAL EBB-SIGHT-SAW-REFLECTION <>>
<GLOBAL EBB-SIGHT-SHARED <>>

<ROUTINE EBB-MODEL-FERRY-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Ein Licht ist auf den Bug gemalt. Der weiße Punkt daneben ist, wo jemand den Lack abgenutzt hat, nicht eine zweite Lampe." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "Zwei Bleistiftmarkierungen auf dem Regal sagen DREHEN und NOCH EINMAL SCHAUEN. Ein Nagel hält das Modell über den Markierungen, damit die Kinder die Lektion nicht auseinandernehmen konnten." CR>)
       (<VERB? RUB TOUCH>
        <TELL "Dein Daumen findet die kahle Stelle. Kit stellte ihn genau dort hin, während er auf seinen Zug wartete." CR>)
       (<VERB? TAKE>
        <TELL "Die Fähre ist von der Unterseite des Meeres her an das Regal geschraubt." CR>)>>

<ROUTINE EBB-SIGHT-CARD-F ()
 <COND (<AND <VERB? EBB-SHOW> <EQUAL? ,PRSI ,EKIT>>
        <COND (,EBB-SIGHT-SHARED
               <TELL "Kit gibt die Karte zurück und achtet darauf, sie nicht an der alten Falte zu knicken." CR>)
              (<AND ,EBB-SIGHT-SAW-NORMAL ,EBB-SIGHT-SAW-REFLECTION>
               <SETG EBB-SIGHT-SHARED T> <SCORE-UPD 5>
               <TELL "Du hältst die Karte so, dass Kit das eine kleine Loch sehen kann. Er dreht sich halb weg, dann schaut er zurück. „Ich dachte, das Ersatzlicht bedeutete, sie hätten ein weiteres Boot geschickt. Ich habe ihm einen Platz freigehalten.“ Er bewegt seine Hand ein kleines Stück entlang der Bank und lässt den Platz zwischen euch." CR>)
              (T <TELL "„Ich dachte früher, es gäbe zwei Löcher.“ Kit fängt die Karte an ihrer Kante, dann lässt er sie los. „Steck sie in die Haube und schau mit der Klappe in beide Richtungen. Ich möchte, dass du siehst, warum.“" CR>)>)
       (<AND <EQUAL? ,PRSO ,EBB-SIGHT-CARD> <VERB? EXAMINE READ>>
        <TELL "Eine weiße Karte mit einem einzelnen Nadelloch und einer dunklen Falte. Auf der Vorderseite steht mit Bleistift: WEISSE KANTE ZUERST. ZÄHLE EIN LICHT ERST, WENN DU WEISST, WO ES IST." CR>)
       (<AND <EQUAL? ,PRSO ,EBB-SIGHT-CARD> <VERB? RUB>>
        <TELL "Die Falte wird nie herauskommen. Die Kanten des Lochs hingegen sind noch scharf." CR>)>>

<ROUTINE EBB-SIGHT-HOOD-F ()
 <COND (<EQUAL? ,PRSI ,EBB-SIGHT-HOOD>
        <COND (<VERB? PUT PUT-ON>
               <COND (<NOT <EQUAL? ,PRSO ,EBB-SIGHT-CARD>>
                      <TELL "Nur eine steife Karte würde in die Nuten passen." CR>)
                     (<NOT <HELD? ,EBB-SIGHT-CARD>>
                      <TELL "Nimm zuerst die Übungskarte, damit du ihre weiße Kante hineinschieben kannst." CR>)
                     (T <MOVE ,EBB-SIGHT-CARD ,EBB-SIGHT-HOOD>
                        <TELL "Die weiße Kante gleitet in die zwei Nuten. Die Karte steht aufrecht mit ihrem Nadelloch in der Mitte der Klappe." CR>)>)>)
       (<NOT <EQUAL? ,PRSO ,EBB-SIGHT-HOOD>> <RFALSE>)
       (<VERB? LOOK-INSIDE SEARCH>
        <COND (<NOT <IN? ,EBB-SIGHT-CARD ,EBB-SIGHT-HOOD>>
               <TELL "Du siehst eine deiner eigenen Wimpern, unscharf. Die leeren Nuten brauchen eine Karte, bevor die Aussicht etwas bedeutet." CR>)
              (,EBB-SIGHT-COVERED
               <TELL "Du siehst nur das Gewebe des Leinwandschirms von innen der Haube; das Fenster muss freigemacht werden, damit der Test funktioniert." CR>)
              (,EBB-SIGHT-INWARD
               <COND (<NOT ,EBB-SIGHT-SAW-REFLECTION> <SCORE-UPD 5>)> <SETG EBB-SIGHT-SAW-REFLECTION T>
               <TELL "Ein zweites Licht hängt eine Handbreite hinter dem ersten. Wenn du den Kopf bewegst, gleitet es am Nadelloch vorbei. Es bewegt sich mit dieser Scheibe, nicht mit dem Wasser." CR>)
              (T <COND (<NOT ,EBB-SIGHT-SAW-NORMAL> <SCORE-UPD 5>)> <SETG EBB-SIGHT-SAW-NORMAL T>
                 <TELL "Ein heller Punkt füllt das Nadelloch, direkt über dem schwarzen Wasser. Wenn du den Kopf bewegst, bleibt der ferne Punkt, wo er war." CR>)>)
       (<VERB? EXAMINE>
        <TELL "Zwei schmale Nuten halten eine Karte vor dem Lichtpunkt vom Fenster. Durch die Haube siehst du, ob er auf das Nadelloch trifft. Die Schwenkklappe kann den Blick aufs Wasser oder auf ihre eigene Scheibe richten." CR>)>>

<ROUTINE EBB-SIGHT-FLAP-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Das Scharnier der Klappe gibt ihr zwei Anschläge: hinaus zum Wasser, oder zurück über ihre eigene Scheibe. Sie ist ">
        <COND (,EBB-SIGHT-INWARD <TELL "über die Scheibe">)
              (T <TELL "nach außen gerichtet">)>
        <TELL ,PERIOD>)
       (<VERB? SPIN TURN MOVE PUSH DREHEN>
        <SETG EBB-SIGHT-INWARD <NOT ,EBB-SIGHT-INWARD>>
        <COND (,EBB-SIGHT-INWARD
               <TELL "Du drehst die Klappe zurück über die Scheibe. Von der Kante aus kannst du sehen, wie das Silber sich einmal in seinem eigenen Spiegelbild dreht." CR>)
              (T <TELL "Du drehst die Klappe hinaus zum Wasser. Nur die vordere Kante glänzt jetzt." CR>)>)>>

<ROUTINE EBB-SIGHT-WINDOW-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE LISTEN>
        <COND (,EBB-SIGHT-COVERED
               <TELL "Der Schirm ist über die Aussicht gezogen. Er hält Licht zurück, nicht Wind." CR>)
              (T <TELL "Auf dieser Seite des Glases kannst du eine Lampe über dem Wasser und die Übungsscheibe darüber sehen, völlig getrennt." CR>)>)
       (<VERB? RUB>
        <TELL "Ein benebelte Oval klärt sich unter deinem Ärmel. Es füllt sich von beiden Seiten gleichzeitig wieder." CR>)>>

<ROUTINE EBB-SIGHT-SCREEN-F ()
 <COND (<VERB? EXAMINE LOOK-BEHIND>
        <COND (,EBB-SIGHT-COVERED
               <TELL "Der Schirm liegt flach gegen das Fenster. Kein Licht erreicht den Sichtkasten." CR>)
              (T <TELL "Der Schirm hängt in Falten neben dem Fenster. Schließe den Schirm, um zu prüfen, was die Sichthaube ohne Licht sieht." CR>)>)
       (<VERB? MOVE PULL PUSH OPEN CLOSE>
        <SETG EBB-SIGHT-COVERED
              <COND (<VERB? OPEN> <>) (<VERB? CLOSE> T) (T <NOT ,EBB-SIGHT-COVERED>)>>
        <COND (,EBB-SIGHT-COVERED
               <TELL "Die Leinwand legt sich gegen das Glas und schneidet das Licht zur Sichthaube ab, ohne die Klappe zu bewegen." CR>)
              (T <TELL "Du ziehst die Leinwand zurück. Die echte Lampe ist noch da, jenseits des Wassers." CR>)>)>>

<ROUTINE EBB-SIGHT-CODA ()
 <COND (,EBB-SIGHT-SHARED
        <TELL "Für einen Moment sucht ihr beide nach dem anderen Licht. Dann erinnert ihr euch gleichzeitig, warum es nur eines gab." CR CR>)>>

<ROUTINE V-EBB-SHOW ()
 <TELL CTHE ,PRSI " schaut, hat aber nichts hinzuzufügen." CR>>
