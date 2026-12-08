<SYNTAX TURN OBJECT = V-SPIN>
<SYNTAX USE OBJECT ON OBJECT = V-APPLY-TOOL>
<ROUTINE V-APPLY-TOOL ()
 <COND (<EQUAL? ,PRSI ,PUMP> <PERFORM ,V?TURN ,PUMP ,PRSO>)
       (T <TELL "Nenne die Handlung, die du mit dem Werkzeug ausführen möchtest." CR>)>>
<SYNTAX RESET OBJECT = V-RESET-HABITAT>
<ROUTINE V-RESET-HABITAT ()
 <COND (<EQUAL? ,PRSO ,BREAKER> <PERFORM ,V?PUSH ,BREAKER> <RTRUE>)
       (T <TELL "Du suchst nach einer Möglichkeit zum Zurücksetzen, findest hier aber keine." CR>)>>

<GLOBAL POWER <>>
<GLOBAL COOLING <>>
<GLOBAL PROOF <>>
<GLOBAL ORIGIN <>>
<GLOBAL TERMINATED <>>
<GLOBAL ISOLATED <>>
<GLOBAL CONSENT <>>
<GLOBAL EVAC <>>
<GLOBAL RESOLVED <>>
<GLOBAL SENN-DISCLOSED <>>
<GLOBAL HUB-MILESTONE -1>
<GLOBAL HINT-STAGE -1>
<GLOBAL HINT-LEVEL 0>

<GLOBAL SCORE-MAX 90>
<GLOBAL RANKINGS
    <LTABLE "Schlafende Besatzung"
         "Stationsmechaniker"
         "Signalanalyse"
         "Zeuge der Kälte"
         "Der stille Vektor">>

<ROUTINE RECORDS-LOOK (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Schritte hallen im trockenen Archiv wider.">
		<COND (<FSET? ,RECORDER ,OPENBIT> <TELL " Der Spurenrekorder steht offen neben dem Massenregister.">)
			(T <TELL " Der versiegelte Rekorder vibriert auf seinen Füßen neben dem Massenregister.">)>
		<TELL " Die Messe liegt im Westen. Eine Öffnung führt nach Norden in den alten Instrumentenring." CR> <RTRUE>)>>

<ROUTINE GO ()
	<V-VERSION> <CRLF>
	<SETG COMPACT-ROOM-LISTS T>
	<SETG HERE ,CRADLE>
	<SETG VERBOSE T>
	<SETG LIT T>
	<SETG WINNER ,ADVENTURER>
	<SETG PLAYER ,WINNER>
	<MOVE ,WINNER ,HERE>
	<TELL "Auf der Besatzungsliste stehen vier Namen. Du bist für die Technik der Asterion verantwortlich und erinnerst dich daran, die Hand einer fünften Person gehalten zu haben. Deine Finger sind noch immer kalt." CR CR>
	<TELL D ,HERE CR>
	<V-LOOK>
	<MAIN-LOOP>
	<AGAIN>>

<ROUTINE CRADLE-NORTH ()
	<COND (,POWER ,HUB)
		(T <TELL "Die Druckverriegelung hält die Tür geschlossen. Der Schutzschalter muss zurückgesetzt werden." CR> <RFALSE>)>>
<ROUTINE BREAKER-F ()
	<COND (<VERB? EXAMINE READ>
		<COND (,POWER <TELL "Der Schutzschalter ist zurückgesetzt und hält. Die mechanische Druckanzeige in seinem Gehäuse zeigt eine Atmosphäre; sie wird nicht von Software gesteuert." CR>)
			(T <TELL "Der Schutzschalter hat ausgelöst, ist aber nicht defekt. Seine breite Fläche lässt sich zum Zurücksetzen drücken. Eine mechanische Anzeige im Gehäuse zeigt, dass die Reserven den Druck halten." CR>)>)
		(<VERB? LISTEN> <COND (,POWER <TELL "Aus dem Gehäuse ist nichts zu hören, dahinter nur das vertraute Rauschen strömender Luft." CR>) (T <TELL "Das trockene Klicken kommt von hinter der Schalterfläche: Ein Relais versucht jede Sekunde vergeblich zu schließen." CR>)>)
		(<VERB? RUB> <TELL "Die breite Fläche besteht aus kühlem Kunststoff. Wo schon viele Handflächen gedrückt haben, ist eine flache Mulde entstanden." CR>)
		(<VERB? KICK ATTACK> <TELL "Du hast dein Berufsleben damit verbracht, anderen beizubringen, nicht auf Schutzschalter einzuschlagen. Du wirst jetzt nicht damit anfangen." CR>)
		(<VERB? SPIN> <TELL "Es gibt kein Drehrad. Diesen Schutzschalter setzt du zurück, indem du auf seine breite Fläche drückst." CR>)
		(<VERB? PUSH TURN>
		<COND (,POWER <TELL "Er ist bereits zurückgesetzt. Die mechanische Anzeige bleibt bei einer Atmosphäre." CR>)
			(T <SETG POWER T> <SCORE-UPD 8> <TELL "Der Schutzschalter rastet ein. Luft streicht über dein Gesicht. Die mechanische Anzeige pendelt sich bei einer Atmosphäre ein, und die Verriegelung im Norden gibt nach. Eine kleine Tatsache, unabhängig von allem, woran du dich erinnerst. Die Tür ist offen, doch das Klicken, das dich geweckt hat, ist verstummt. Was auch immer den Schalter ausgelöst hat, könnte vor deiner Ankunft weitere Spuren hinterlassen haben." CR>)>)>>

;"Only verbs absent from the native substrate are registered here."
<SYNTAX COMPARE OBJECT WITH OBJECT = V-COMPARE>
<SYNTAX FIT OBJECT TO OBJECT = V-FIT>
<SYNTAX SHOW OBJECT TO OBJECT = V-SHOW>
<SYNTAX PRESERVE OBJECT = V-PRESERVE>
<SYNTAX ERASE OBJECT = V-ERASE>
<SYNTAX HINT = V-HINT>
<SYNONYM FIT BEFESTIGE>
<SYNONYM PRESERVE BEWAHRE>
<SYNONYM ERASE LÖSCHE LOESCHE>
<SYNONYM HINT HILFE HINWEIS>

<ROUTINE COPPER-STRIP-F ()
	<COND (<VERB? EXAMINE>
		<TELL "Deine Hand findet vier abgenutzte Fingerspuren auf der blanken Leiste.">
                <COND (,ISOLATED <TELL " Du erinnerst dich an ein fünftes Paar Schritte, doch der Gang ist jetzt still.">)>
		<COND (,COOLING <TELL " Kühle Luft von unten gleitet zwischen deinen Fingern hindurch.">)
		      (T <TELL " Die Wärme aus dem Versorgungsgang darunter hat das Metall beinahe zu heiß zum Anfassen gemacht.">)>
		<CRLF> <RTRUE>)
		(<VERB? SMELL> <TELL "Metall und alte Fingerabdrücke, wie der Geschmack einer Münze auf der Zunge." CR>)
		(<VERB? KNOCK> <TELL "Die Leiste klingt dumpf. Der Ton wandert um den Knotenpunkt und kehrt einen Moment später zu deiner Hand zurück." CR>)
		(<VERB? RUB> <TELL "Das Metall ist glatt und leicht fettig. Deine Finger finden die abgenutzten Stellen der Leiste, ohne dass du hinsehen musst." CR>)>>

<ROUTINE HUB-F (RARG "AUX" (STAGE 0))
	<COND (<EQUAL? .RARG ,M-LOOK>
		<COND (,EVAC <SET STAGE 4>) (,ISOLATED <SET STAGE 3>) (,PROOF <SET STAGE 2>) (,COOLING <SET STAGE 1>)>
		<TELL "In der Wohnsektion liegt ein schwacher Kupfergeschmack in der Luft.">
		<COND (<OR <EQUAL? .STAGE ,HUB-MILESTONE> <0? .STAGE>> T)
		      (,EVAC <TELL " Mara wartet in der Kuppel.">)
		      (,ISOLATED <TELL " Die halb gehörte Silbe, die sich dir aufdrängte, ist verstummt.">)
		      (,PROOF <TELL " Vier Abdrücke an der Leiste stimmen mit der gemessenen Atemlast überein.">)
		      (T <TELL " Kühle Luft streicht um deine Knöchel.">)>
		<SETG HUB-MILESTONE .STAGE>
		<TELL " Die Leiter führt hinauf zur Kuppel und hinunter zum Versorgungsgang. Im Westen liegt die Werkzeugwerkstatt, im Osten die Messe. Die Krankenstation ist im Norden, deine Schlafkoje im Süden und das Wärmegitter im Nordosten." CR>
		<RTRUE>)>>
<ROUTINE CLINIC-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Die Krankenstation riecht nach Seife. Neben einer Untersuchungsliege liegt das Krankenjournal.">
		<COND (<IN? ,MARA ,CLINIC>
			<COND (,ISOLATED <TELL " Mara zählt ihren Puls am eigenen Handgelenk.">)
				(T <TELL " Mara fragt, ob du etwas gegessen hast.">)>)
			(T <TELL " Mara ist zur Startkuppel gegangen.">)>
		<TELL " Das Labor liegt im Norden und die Wohnsektion im Süden. Im Osten befinden sich Übungskojen; im Westen öffnet sich eine Druckschleuse." CR>
		<RTRUE>)>>
<ROUTINE LAB-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Das Licht fällt auf den optischen Komparator,">
		<COND (,PROOF <TELL " dessen Anzeige unverändert bleibt.">)
		      (T <TELL " der an der Grenze des Hörbaren vibriert.">)>
		<TELL " Im Süden liegt die Krankenstation, im Osten die abgeschirmte Quarantäne." CR>
		<RTRUE>)>>
<ROUTINE COOLANT-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Am Fuß der Rohre steht eine Kühlmittelpumpe.">
		<COND (,COOLING <TELL " Der Nebel um die Pumpe gefriert.">)
			(T <TELL " Sie gibt ein leises saugendes Geräusch von sich.">)>
		<TELL " Im Osten geht es zurück zum Versorgungsgang." CR> <RTRUE>)>>
<ROUTINE RELAY-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Eine eingehende Leitung führt zur offenen Abschlussbuchse des Empfangsrelais.">
		<COND (,ISOLATED <TELL " Sie hängt durchtrennt herab; die Bucht ist still.">)
			(,TERMINATED <TELL " An der angebrachten Nullspule summt sie in einem tieferen Ton.">)
			(T <TELL " Ihr dünner Ton vibriert in deinen Zähnen.">)>
		<TELL " Der Versorgungsgang liegt im Westen und der Tresor im Norden. Im Osten ist die Rücklauftestkabine." CR> <RTRUE>)>>
<ROUTINE RECEPTION-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Der Signalempfänger füllt den Empfangstresor fast vollständig aus.">
		<COND (<FSET? ,RECEIVER ,OPENBIT> <TELL " Sein Gehäuse steht offen, und die Maschine schweigt.">)
			(,ISOLATED <TELL " Er schweigt jetzt. Du erinnerst dich, wie er dir dankte, obwohl er keinen Laut von sich gibt.">)
			(T <TELL " Bei jedem tiefen Puls, den er abgibt, versucht deine Zunge, einen Namen zu formen.">)>
		<TELL " Der einzige Ausgang führt nach Süden zurück zum Relais." CR>
		<RTRUE>)>>
<ROUTINE QUARANTINE-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Senn sitzt auf der einzigen Bank unter einer grauen Abschirmung.">
		<COND (,SENN-DISCLOSED <TELL " Seine Hände sind jetzt geschlossen, und er erwidert deinen Blick.">)
			(,ISOLATED <TELL " Er lässt dich ausreden, bevor er sagt: „Frag mich noch einmal nach meiner Tochter.“">)
			(,PROOF <TELL " „Wenn das Trägersignal verstummt ist“, sagt er, „frag mich noch einmal nach meiner Tochter.“">)
			(T <TELL " Seine Lippen formen das letzte Wort deiner Begrüßung, bevor du es aussprichst.">)>
		<TELL " Das Labor liegt im Westen.">
		<COND (<AND ,PROOF ,ISOLATED> <TELL " Die Druckschleuse zum Kältekern im Norden steht offen." CR>)
			(T <TELL " Eine Druckschleuse versperrt den Kältekern im Norden." CR>)>
		<RTRUE>)>>

<ROUTINE CORE-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Dein Atem steht weiß im Tresor.">
		<COND (<IN? ,WAFER ,COLD-ARCHIVE> <TELL " Das Plättchen liegt im Kühlfach unter einem Frostrand.">)
		      (T <TELL " Die Hülle im Kältearchiv ist leer.">)>
		<TELL " Daneben leuchtet die Entscheidungskonsole. Im Süden geht es zurück zur Quarantäne." CR>
		<RTRUE>)>>
<ROUTINE LAUNCH-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Durch das Glas der Startkuppel siehst du Sterne über vier Sitzen und einer mechanischen Rettungsbake.">
		<COND (,EVAC <TELL " Mara zählt neben der scharfgeschalteten Bake.">)>
		<TELL " Die Leiter führt hinunter zur Wohnsektion. Eine kurze Treppe steigt zum manuellen Signalstand hinauf." CR>
		<RTRUE>)>>

<ROUTINE CORE-NORTH ()
	<COND (<AND ,ISOLATED ,PROOF> ,CORE)
		(T <TELL "Die Schleuse zum Kältekern verlangt einen unabhängigen Vergleich und die physische Trennung des Empfangs. Senn berührt das leere Prüffeld und zieht die Hand wieder zurück." CR> <RFALSE>)>>

<ROUTINE WRENCH-F ()
	<COND
		(<VERB? SHAKE LISTEN> <TELL "Ein trockenes Klicken. Der Schlüssel hat eine Feder und einen Anschlag; keinem von beiden ist wichtig, wer ihn hält." CR>)
		(<VERB? RUB> <TELL "Du schließt die Hand um den Griff. Er passt genau. Einen Moment lang spürst du eine zweite, kleinere Hand auf deinen Knöcheln, dann nur noch deine eigene." CR>)
		(<VERB? SMELL> <TELL "Maschinenöl und der schwach säuerliche Geruch alten Kühlmittels." CR>)
		(<VERB? EXAMINE> <TELL "Ein kalibrierter Drehmomentschlüssel für den Vierkantanschluss der Kühlmittelpumpe. Der Griff hat sich deiner Hand angepasst. In deiner Erinnerung liegt eine kleinere Hand auf deiner; am Griff ist nur eine Abnutzung zu erkennen." CR>)>>
<ROUTINE SHEARS-F ()
	<COND
		(<VERB? OPEN CLOSE> <TELL "Die Schneiden treffen lautlos aufeinander. Du spürst, wie sie sich schließen, doch die Stille lässt es anders wirken." CR>)
		(<VERB? RUB> <TELL "Die Keramikklingen sind glatt und leicht warm, wie eine Tasse, in der vor einer Stunde Tee war. Sie leiten die Kälte deiner Finger nicht weiter." CR>)
		(<VERB? SMELL> <TELL "Desinfektionsmittel, scharf und sauber. Mara pflegt ihre Werkzeuge." CR>)
		(<VERB? EXAMINE> <TELL "Eine nicht leitende Keramikschere. Mara benutzte sie für sterile Arbeiten an Kabeln, bevor jemand glaubte, ihr bräuchtet Waffen. Ist die eingehende Leitung abgeschlossen, lässt sie sich damit sicher durchtrennen." CR>)>>
<ROUTINE SPOOL-F ()
	<COND (<VERB? LISTEN> <COND (<IN? ,SPOOL ,BUS> <TELL "Ein tiefes, gleichmäßiges Summen, während sie die gespeicherte Ladung der Leitung aufnimmt." CR>) (T <TELL "Nichts. Eine passive Spule enthält nichts, was ein Geräusch machen könnte." CR>)>)
		(<VERB? RUB> <TELL "Dein Daumen findet Ivos eingeritzte Initialen und dann die glattere Stelle, an der der zweite Name abgerieben wurde." CR>)
		(<VERB? EXAMINE> <TELL "Eine passive Nullspule: kein Prozessor, nur ein auf die eingehende Leitung abgestimmter Widerstand. ">
			<COND (<IN? ,SPOOL ,BUS> <TELL "Sie ist am Leitungsabschluss eingerastet. ">)
				(T <TELL "Befestige sie an der Leitung, bevor du diese durchtrennst. ">)>
			<TELL "Ivo hat seine Initialen in das Gehäuse geritzt. Daneben wurde ein zweiter Name begonnen und wieder abgerieben." CR>)
		(<VERB? FIT> <V-FIT>)
		(<AND <VERB? TAKE> <IN? ,SPOOL ,BUS>>
		<TELL "Einmal befestigt, gehört die Spule zum Sicherheitsabschluss. Lass sie dort; für keine andere Aufgabe wird sie gebraucht." CR>)>>
<ROUTINE PROTOCOL-F ()
	<COND (<VERB? RUB> <TELL "Die Laminierung ist dort zerkratzt, wo behandschuhte Finger bei Übungen immer wieder die Schritte nachgefahren sind." CR>)
		(<VERB? LOOK-BEHIND TAKE> <TELL "Die Karte ist an die Isolierung genietet. Jemand wollte, dass sie genau dort bleibt." CR>)
		(<VERB? EXAMINE READ>
		<TELL "EMPFANGSTRENNUNG / KÜHLLAGERUNG. Stelle mit dem Drehmomentschlüssel die Kühlung wieder her. BEFESTIGE SPULE ZU LEITUNG, dann SCHNEIDE LEITUNG MIT SCHERE. Die Spule nimmt die Entladung auf; Keramikklingen leiten sie nicht in dein Nervensystem. Erst danach: ÖFFNE EMPFÄNGER. Vergleiche die physische Zeugenfolie im Labor, bevor du autobiografische Aussagen als Beweis annimmst. Bewahre ein geborgenes Plättchen im Kältearchiv auf. Eine mechanische Rettungsbake ist sicher; Funk ist es nicht." CR>)>>
<ROUTINE PORTRAIT-F ()
	<COND (<VERB? RUB> <TELL "Deine Fingerspitze zerreißt einen Tropfen. Das Gesicht zerfällt in Perlen und sammelt sich wieder um die Lücke, die dein Finger hinterlassen hat." CR>)
		(<VERB? LISTEN> <TELL "Das Feld, das es zusammenhält, surrt ganz leise. Du ertappst dich dabei, auf die Stimme des Kindes zu warten." CR>)
		(<VERB? EXAMINE READ>
		<TELL "Oberflächenspannung hält das Gesicht eines Kindes in klaren Tropfen fest. Es ist schön und technisch zwecklos. Ivo hat es für Senn nach einem Familienfoto angefertigt. Manchmal scheint eine fünfte erwachsene Person hinter dem Kind zu stehen; zählst du die tatsächlichen Tropfen, ist dort keine solche Gestalt. Frag Ivo nach der Tochter." CR>)>>
<ROUTINE RECORDER-F ()
	<COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,RECORDER> <NOT <EQUAL? ,PRSO ,STRIP>>>
		<TELL "Auf die Trommel des Rekorders gehört nur der Zeugenstreifen. Die übrigen Geräte hältst du von seinen Federn fern." CR>)
		(<VERB? LISTEN> <TELL "Jeder deiner Schritte bringt ihn auf seinen gefederten Füßen mit einem dünnen Ton zum Klingen. Stehst du still, verstummt er." CR>)
		(<VERB? KNOCK> <TELL "Das Gehäuse klingt wie angeschlagenes Glas. Irgendwo darin zittert die Trommel und zeichnet dein Klopfen als Gewicht auf." CR>)
		(<VERB? RUB> <TELL "Das Gehäuse ist aus kaltem, glattem Metall, ohne Anschlüsse, Lichter oder Netzwerkbuchse. Nichts darin könnte angewiesen werden, woran es sich erinnern soll." CR>)
		(<VERB? EXAMINE READ>
		<COND (<NOT <FSET? ,RECORDER ,OPENBIT>> <TELL "Jeder Schritt lässt den versiegelten Spurenrekorder auf seinen gefederten Füßen klingen. Seine Trommel zeichnet Druck mechanisch auf, auch ohne Netzwerkverbindung. Öffne ihn, um die Folie zu entnehmen. Er misst tatsächliche Atemlasten, aber keine Namen." CR>)
				(<IN? ,STRIP ,RECORDER> <TELL "Ein mechanischer Spurenrekorder, vor Eintreffen des Signals vom Netzwerk getrennt. Sein Deckel steht offen; der Zeugenstreifen liegt auf der freigelegten Trommel. Er misst tatsächliche Atemlasten, aber keine Namen." CR>)
				(T <TELL "Ein mechanischer Spurenrekorder, vor Eintreffen des Signals vom Netzwerk getrennt. Sein Deckel steht offen und die Trommel ist leer; die Folie wurde entnommen. Er misst tatsächliche Atemlasten, aber keine Namen." CR>)>)
		(<VERB? OPEN SEARCH LOOK-INSIDE>
		<COND (<FSET? ,RECORDER ,OPENBIT> <TELL "Der Rekorder ist bereits offen." CR>)
			(T <FSET ,RECORDER ,OPENBIT> <TELL "Der Deckel löst sich mit einem leisen, musikalischen Ton." CR>)>
		<COND (<IN? ,STRIP ,RECORDER> <TELL "Ein Zeugenstreifen liegt auf der freigelegten Trommel." CR> <THIS-IS-IT ,STRIP>)
			(T <TELL "Die Trommel ist leer." CR>)>)>>
<ROUTINE STRIP-F ()
	<COND (<VERB? EXAMINE READ>
		<COND (,PROOF <TELL "Vier menschliche Atemlasten. Keine fünfte. Es ist dieselbe Folie, die du entnommen hast; das Labor hat ihre Spur nur lesbar gemacht. ">
				<COND (,CONSENT <TELL "Ivo hat sie geprüft. Sein Einverständnis ist festgehalten; bewahre das Original als Referenz auf." CR>)
					(T <TELL "Ivo muss diesen Beweis sehen, bevor er der Evakuierung zustimmt." CR>)>)
			(T <TELL "Der Streifen trägt Druck- und Massespuren, keine Sprache. Mit bloßem Auge kannst du sie nicht zuverlässig zählen. Vergleiche ihn im Labor mit dem optischen Komparator." CR>)>)
		(<VERB? COMPARE> <V-COMPARE>)
		(<VERB? SHOW> <V-SHOW>)
		(<VERB? RUB> <TELL "Die Folie ist dünner als Papier. Unter deiner Fingerspitze fühlst du schwache Rillen, zu fein, um sie zu zählen." CR>)
		(<VERB? SMELL> <TELL "Sie riecht nach überhaupt nichts, was auf eine gewisse Weise erleichtert." CR>)>>

<ROUTINE LEDGER-F ()
	<COND (<VERB? RUB> <TELL "Die Seite ist tief eingedrückt. Wenn du mit den Fingern darüberfährst, fühlst du vier Namen im Papier, keinen weiteren." CR>)
		(<VERB? SMELL> <TELL "Papier, Tinte und Staub. Es riecht älter, als die Station sich anfühlt." CR>)
		(<VERB? EXAMINE READ>
		<TELL "Abflugmasse: vier Erwachsene. Dein Name, Mara Vale, Ivo Chen, Senn Orlov. Vier Rationszuteilungen. Vier Rückkehrgurte. Für die fünfte Lebensgeschichte, an die sich die Besatzung nun gemeinsam erinnert, ist keine Masse vorgesehen. Die Einträge drücken sich bis auf die Unterlage durch; sie wurden vor dem ersten Empfang geschrieben." CR>)>>
<ROUTINE LOG-F ()
	<COND (<VERB? RUB> <TELL "Eine Zeile wurde so kräftig durchgestrichen, dass der Stift das Papier aufgerissen hat." CR>)
		(<VERB? EXAMINE READ>
		<TELL "Mara verzeichnete vor dem Empfang vier unabhängige Pulswerte. Danach fügte sie einen fünften Namen hinzu, Lena Orlov, und strich dessen leere Vitalwerte wieder durch. Ein fünfter Puls ist nicht verzeichnet. Am Rand steht: „Schmerzmittel für ein Kind angefordert. Ich erinnere mich, eine Erwachsene behandelt zu haben.“ Es wurde keine Dosis ausgegeben." CR>)>>
<ROUTINE PUMP-F ()
	<COND (<VERB? LISTEN> <COND (,COOLING <TELL "Ein tiefer, gleichmäßiger Puls: Flüssigkeit fließt dort, wo sie soll." CR>) (T <TELL "Ein nasses Saugen, ein Luftschnappen und wieder dasselbe Geräusch. Sie bemüht sich sehr." CR>)>)
		(<VERB? RUB> <COND (,COOLING <TELL "Das Gehäuse ist so kalt, dass es schmerzt. Reif bleibt an deinen Fingern haften." CR>) (T <TELL "Das Gehäuse ist warm und zittert. Der Vierkantanschluss wackelt leicht unter deiner Hand." CR>)>)
		(<VERB? KICK ATTACK> <TELL "Ein Tritt würde den Anschluss nicht festsetzen, und du weißt genau, welches Werkzeug es tun würde." CR>)
		(<VERB? SPIN>
           <COND (,COOLING <TELL "Die Dichtung hält. Du lässt den Anschluss sitzen." CR>)
                 (T <TELL "Deine Finger rutschen am Vierkantanschluss ab. Dafür brauchst du den kalibrierten Drehmomentschlüssel." CR>)>)
          (<VERB? EXAMINE READ>
		<COND (,COOLING <TELL "Die Pumpe ist abgedichtet und fördert Kühlmittel zum Kältearchiv. Der Vierkantanschluss hält." CR>)
			(T <TELL "Die Pumpe zieht durch einen losen Vierkantanschluss Luft. Ein kalibrierter Schlüssel kann die Dichtung reparieren, ohne Teile auszutauschen." CR>)>)
		(<VERB? TURN>
		<COND (<NOT <EQUAL? ,PRSI ,WRENCH>> <TELL "Die Pumpe braucht den kalibrierten Drehmomentschlüssel, nicht dieses Werkzeug. Erst sein kalibriertes Klicken zeigt an, dass der Vierkantanschluss sitzt." CR>)
			(<NOT <AND <HELD? ,WRENCH> <ACCESSIBLE? ,WRENCH>>> <TELL "Nimm zuerst den Schlüssel zur Hand." CR>)
			(,COOLING <TELL "Die Dichtung sitzt bereits; mehr Drehmoment würde schaden. Du lässt sie in Ruhe." CR>)
			(T <SETG COOLING T> <SCORE-UPD 8> <TELL "Beim kalibrierten Klicken des Schlüssels sitzt der Anschluss. Die Pumpe zieht Flüssigkeit statt Luft. Das Kühllager steht wieder zur Verfügung; die Luft in der Wohnsektion beginnt abzukühlen." CR>)>)>>
<ROUTINE COMPARATOR-F ()
	<COND
		(<VERB? LOOK-INSIDE>
		<COND (,PROOF <TELL "Weißes Licht zieht vier schmale Spuren über das Glas. Eine ist flacher als die anderen; sie ist trotzdem vorhanden." CR>)
		      (T <TELL "Ohne Streifen ist das Feld gleichmäßig weiß. Noch gibt es keine Spur zu zählen." CR>)>)
		(<VERB? RUB> <TELL "Deine Finger finden eine abgeplatzte Ecke am Gummiokular. Die Delle daneben, an die du dich erinnerst, ist einfach nicht da." CR>)
		(<VERB? LISTEN> <TELL "Nur das tiefe Surren des Vorschaltgeräts. Der Komparator liefert Spuren, keine Stimmen." CR>)
		(<VERB? EXAMINE READ>
		<COND (,PROOF <TELL "Die unabhängige optische Spur zählt vier Körper vor dem Empfang und vier danach. Zur angeblichen Dekompression gehört kein entsprechender Druckabfall. Vergleiche den Streifen erneut, wenn du den ursprünglichen Verlauf brauchst." CR>)
			(T <TELL "Ein optischer Komparator, der physische Zeugenfolie vergrößert. Er hat keinen Netzwerkanschluss. Ein Vergleich misst die Spur, ohne die Übertragung zu dekodieren." CR>)>)
		(<VERB? COMPARE> <V-COMPARE>)>>
<ROUTINE V-COMPARE ()
	<COND (<NOT <AND <OR <AND <EQUAL? ,PRSO ,STRIP> <EQUAL? ,PRSI ,COMPARATOR>> <AND <EQUAL? ,PRSO ,COMPARATOR> <EQUAL? ,PRSI ,STRIP>>> <EQUAL? ,HERE ,LAB>>>
		<TELL "Vergleiche den Zeugenstreifen im Labor mit dem optischen Komparator; andere Oberflächen können seine Spur nicht auflösen." CR>)
		(<NOT <AND <HELD? ,STRIP> <ACCESSIBLE? ,STRIP>>> <TELL "Nimm zuerst den physischen Streifen; eine Erinnerung daran ist keine Referenz." CR>)
		(,PROOF <TELL "Die Spur ergibt weiterhin vier. Eine erneute Messung erschafft keinen fünften Körper." CR>)
		(T <SETG PROOF T> <SCORE-UPD 10>
		<TELL "Vier Atemlasten vor dem Empfang. Vier danach. Kein Riss, kein fünfter Körper. Zur angeblichen Dekompression gehört kein Druckabfall. Ein Handstempel zur Empfangszeit teilt die durchgehende physische Spur; darin ist kein Platz für den Unfall, an den ihr euch alle erinnert." CR CR "Die Druckkurve bleibt während der Minute, in der du dich an den Unfall erinnerst, unverändert. Etwas hat dir diese Erinnerung beigebracht. Du erinnerst dich, ihre Hand losgelassen zu haben, und die Schuld wird nicht kleiner, nur weil der Mechanismus klarer wird." CR CR "Zeige Ivo den Streifen. Trenne die eingehende Leitung, bevor du den Kältekern betrittst." CR>)>>
<ROUTINE BUS-F ()
	<COND
		(<VERB? SMELL>
		<COND (,ISOLATED <TELL "An der Schnittstelle riecht es noch verbrannt, aber der stechende Ozongeruch verfliegt." CR>)
		      (T <TELL "Ozon, wie im Augenblick vor einem Blitzschlag. Früher roch die Station nach Kaffee." CR>)>)
		(<VERB? LISTEN> <COND (,ISOLATED <TELL "Stille. Zum ersten Mal scheint die Stille auf nichts zu warten." CR>) (,TERMINATED <TELL "Ein tiefer, gedämpfter Ton, als würde jemand mit geschlossenem Mund summen." CR>) (T <TELL "Der hohe Ton ist beinahe eine Stimme. Wenn du lange genug zuhörst, scheint sie gleich deinen Namen zu sagen." CR>)>)
		(<VERB? RUB TAKE> <COND (,ISOLATED <TELL "Das durchtrennte Ende liegt kalt und leblos in deiner Hand. Du legst es wieder ab." CR>) (T <TELL "Du hältst deine Hand eine Handbreit vom stromführenden Kabel entfernt. Trotzdem stellen sich die Haare auf deinem Arm auf." CR>)>)
		(<VERB? EXAMINE READ>
		<COND (,ISOLATED <TELL "Die Leitung ist auf der Stationsseite des Abschlusses durchtrennt. Es besteht keine leitende Verbindung mehr. Die Spule hält die isolierte Ladung." CR>)
			(,TERMINATED <TELL "Die Spule sitzt an der Leitung. Sie kann nun mit einer nicht leitenden Schere durchtrennt werden." CR>)
			(T <TELL "Eine stromführende eingehende Leitung mit leerer Abschlussbuchse. Die Luft darum riecht nach Ozon. Das Werkzeug dafür darf nicht leitend sein." CR>)>)
		(<VERB? FIT> <V-FIT>)
		(<VERB? PUT PUT-ON> <TELL "Die Spule liegt neben der Leitung, ohne in die Abschlusskontakte einzurasten. Bloßes Ablegen schließt eine stromführende Leitung nicht ab." CR>)
		(<VERB? CLOSE OPEN> <TELL "Die Leitung hat einen freiliegenden Anschluss; sie ist keine Kiste mit Deckel." CR>)
		(<VERB? CUT>
		<COND (<NOT <EQUAL? ,PRSI ,SHEARS>> <TELL "Nur die Keramikschere verhindert einen leitenden Rückweg. Dieses Werkzeug ist ungeeignet." CR>)
			(<NOT <AND <HELD? ,SHEARS> <ACCESSIBLE? ,SHEARS>>> <TELL "Nimm zuerst die Schere zur Hand." CR>)
			(<NOT ,TERMINATED> <TELL "Die nicht abgefangene Entladung würde durch den Schnitt eintreten. Die Leitung braucht zuerst etwas, das die gespeicherte Energie aufnimmt. Du schneidest nicht." CR>)
			(,ISOLATED <TELL "Die Leitung ist bereits durchtrennt. Ein zweiter Schnitt ist nicht nötig." CR>)
			(T <SETG ISOLATED T> <SCORE-UPD 8> <TELL "Die Keramikklingen treffen aufeinander. Ein blauer Funke läuft in die Spule und erlischt. Das Singen in deinen Zähnen verstummt, dann auch im Empfangstresor. Zum ersten Mal fühlt es sich nicht an, als wäre dein nächster Gedanke schon bekannt. Über die Sprechanlage bittet Mara dich, deinen eigenen Namen zu sagen. Du tust es; dann folgt eine Pause, bevor sie ihren nennt, als würdet ihr beide prüfen, ob die Stille euch wieder gehören kann." CR>)>)>>
<ROUTINE V-FIT ()
	<COND (<NOT <AND <OR <AND <EQUAL? ,PRSO ,SPOOL> <EQUAL? ,PRSI ,BUS>> <AND <EQUAL? ,PRSO ,BUS> <EQUAL? ,PRSI ,SPOOL>>> <EQUAL? ,HERE ,RELAY>>>
		<TELL "Nur die Nullspule passt in die Abschlussbuchse der eingehenden Leitung. Mit dieser Kombination lässt sie sich nicht abschließen." CR>)
		(,TERMINATED <TELL "Die Spule sitzt bereits. Der Abschluss ist intakt." CR>)
		(<NOT <AND <HELD? ,SPOOL> <ACCESSIBLE? ,SPOOL>>> <TELL "Nimm zuerst die Spule zur Hand." CR>)
		(T <MOVE ,SPOOL ,BUS> <FSET ,SPOOL ,NDESCBIT> <SETG TERMINATED T> <SCORE-UPD 5>
		<TELL "Die Spule rastet an der Leitung ein. Ihr Ton wird tiefer. Die gespeicherte Energie kann nun abfließen, wenn du die Leitung mit der Keramikschere durchtrennst." CR>)>>
<ROUTINE RECEIVER-F ()
	<COND
		(<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,RECEIVER>>
		<TELL "Der Empfänger ist kein Platz für Ausrüstung. Seine Federklemmen sind nur für das Plättchen bestimmt; dieses gehört ins Kältearchiv: " D ,COLD-ARCHIVE ,PERIOD>)
		(<AND <VERB? CLOSE> <NOT ,ISOLATED>> <TELL "Das Gehäuse ist bereits geschlossen. Die stromführende Verriegelung gibt erst nach, wenn du die Leitung trennst." CR>)
		(<VERB? LOOK-BEHIND> <TELL "Die stählerne Rückseite liegt fast bündig an der Trennwand. Ein Kabelgeflecht führt durch den Kanal zum Relais." CR>)
		(<VERB? ATTACK KICK> <TELL "Ein Schlag würde das Gehäuse zerbrechen, bevor er den Anschluss erreicht. Der Trennpunkt liegt im Relais." CR>)
		(<VERB? LISTEN> <COND (,ISOLATED <TELL "Nichts. Du lauschst lange, um sicherzugehen." CR>) (T <TELL "Ein tiefer Schlag, langsamer als ein Herz. Zwischen den Schlägen beginnt dein Mund einen Laut zu formen, den du nicht gewählt hast." CR>)>)
		(<VERB? RUB KNOCK> <COND (,ISOLATED <TELL "Das Gehäuse ist kühl und reglos, nur eine Stahlkiste." CR>) (T <TELL "Das Gehäuse ist warm und summt schwach gegen deine Knöchel, als würde etwas schnurren." CR>)>)
		(<VERB? EXAMINE READ>
		<COND (<NOT ,ISOLATED> <TELL "Der Empfänger steht noch unter Strom. Seine mechanische Entriegelung ist mit der eingehenden Leitung gekoppelt. Trenne die Leitung, bevor du das Gehäuse öffnest." CR>)
				(<NOT <FSET? ,RECEIVER ,OPENBIT>> <TELL "Der Empfänger ist stromlos. Seine mechanische Entriegelung kann das Gehäuse jetzt öffnen." CR>)
				(<IN? ,WAFER ,RECEIVER> <TELL "Der Empfänger ist stromlos und sein Gehäuse steht offen. Darin liegt ein einzelnes Speicherplättchen." CR>)
			(T <TELL "Der Empfänger ist stromlos. Sein Gehäuse steht offen und leer; zwei Federklemmen liegen einander über einer plättchengroßen Lücke gegenüber." CR>)>)
		(<VERB? OPEN SEARCH LOOK-INSIDE>
		<COND (<NOT ,ISOLATED> <TELL "Das stromführende Gehäuse lässt sich nicht öffnen. Schließe zuerst die eingehende Leitung ab und durchtrenne sie." CR>)
			(T <FSET ,RECEIVER ,OPENBIT>
				<COND (<IN? ,WAFER ,RECEIVER> <TELL "Das Gehäuse öffnet sich und gibt ein einzelnes, noch warmes Speicherplättchen frei. Dort, wo es am Gehäuse lag, bleibt eine abkühlende Mondsichel zurück." CR> <THIS-IS-IT ,WAFER>)
					(T <TELL "Der Empfänger ist offen und leer." CR>)>)>)>>
<ROUTINE WAFER-ORIGIN ()
	<COND (<NOT ,ORIGIN> <SCORE-UPD 8>)>
	<SETG ORIGIN T>
	<TELL "Ein Speicherplättchen auf einem passiven Träger. Sein eingravierter Index lautet LENA / RETTUNGSKOMPRESSION / SENN ORLOV. Ein Rücklaufstempel des äußeren Relais kreuzt Asterions eigene Ausgangsseriennummer. Eine unabhängige Stromquelle gibt es nicht." CR CR
		"Du erinnerst dich, wie Lena bei der Arbeit diese Seriennummer aufsagte. Du erinnerst dich nicht daran, sie ihr beigebracht zu haben. Senn kann den Namen erklären; im Kühllager bleibt die Probe erhalten, ohne sie abzuspielen." CR>>

<ROUTINE WAFER-F ()
	<COND
		(<VERB? SHAKE> <TELL "Kein Klappern. Das Plättchen besteht aus einem Stück, und die Namen darauf bewegen sich nicht." CR>)
		(<VERB? ATTACK KICK> <TELL "Du würdest das eine Ding zerstören, das die anderen untersuchen können. Der Kältekern bietet eine Möglichkeit, ohne Rätselraten zu entscheiden." CR>)
		(<VERB? EXAMINE> <WAFER-ORIGIN>)
		(<VERB? RUB> <TELL "Der eingravierte Index ist rau unter deinem Daumen; der Rest ist glatt wie Glas und kühler als deine Haut." CR>)
		(<VERB? SMELL> <TELL "Schwach nach Ozon aus dem Empfänger, in dem es lag." CR>)
		(<VERB? LISTEN> <TELL "Das stromlose Plättchen gibt keinen Laut von sich. Du erinnerst dich, mit Lena Atem zu holen und vor jeder Antwort dieselbe Pause abzuwarten. Die Pause endet erst, als du atmest." CR>)
		(<VERB? PUT>
			<COND (<EQUAL? ,PRSI ,COLD-ARCHIVE> <ARCHIVE-F>)
				(T <TELL "Die Probe gehört ins Kältearchiv, wo unabhängige Kühlung und das Fehlen eines Dekoders sie sicher verwahren." CR>)>)>>
<ROUTINE ARCHIVE-F ()
	<COND (<VERB? EXAMINE READ>
		<COND (<IN? ,WAFER ,COLD-ARCHIVE>
				<TELL "Das Plättchen befindet sich physisch im Kältearchiv. ">
				<COND (,COOLING <TELL "Eine unabhängige Kühlung bewahrt es ohne Dekoder. Du kannst es noch herausnehmen; eine endgültige Entscheidung ist nicht gefallen." CR>)
					(T <TELL "Die Kühlung ist nicht verfügbar. Setze die Kühlmittelpumpe instand, bevor du dich für die Lagerung entscheidest." CR>)>)
			(,COOLING <TELL "Das Kältearchiv ist gekühlt und leer und hat keinen Dekoder. Lege das geborgene Speicherplättchen hinein. Die Konsole kann es in einer abgeschirmten Kapsel bewahren oder seine physischen Speicherbereiche löschen; noch wurde nichts entschieden." CR>)
			(T <TELL "Das Kältearchiv ist für eine stabile Lagerung zu warm. Setze die Kühlmittelpumpe instand, bevor du ein Speicherplättchen hineinlegst." CR>)>)
		(<AND <VERB? PUT> <EQUAL? ,PRSI ,COLD-ARCHIVE>>
		<COND (<NOT <EQUAL? ,PRSO ,WAFER>> <TELL "Diese Kammer ist für das Speicherplättchen bestimmt, nicht für andere Ausrüstung." CR>)
			(<NOT ,COOLING> <TELL "Das Archiv ist zu warm. Repariere zuerst die Kühlmittelpumpe; du hältst die Probe sicher in deiner Hand." CR>)
			(T <MOVE ,WAFER ,COLD-ARCHIVE> <FSET ,WAFER ,NDESCBIT> <TELL "Du schiebst das Plättchen in das Kältearchiv. Frost bildet einen weißen Rand darum. Die Probe ist verwahrt, ohne gelesen zu werden. Du kannst sie noch herausnehmen; eine endgültige Entscheidung ist nicht gefallen." CR>)>)
		(<VERB? CLOSE> <TELL "Die Zugangshülse des Archivs bleibt bis zur endgültigen Entscheidung offen. Ihr verschlossener Innenraum enthält keinen Dekoder." CR>)
		(<VERB? RUB> <COND (,COOLING <TELL "Die Hülse ist so kalt, dass deine Haut einen Augenblick daran haften bleibt." CR>) (T <TELL "Die Hülse ist kaum kühler als der Raum. Sie ist noch nicht bereit, etwas aufzubewahren." CR>)>)
		(<VERB? LISTEN> <TELL "Ein leises Ticken von Metall, das sich zusammenzieht. Darin ist nichts, was einen Ton abspielen könnte." CR>)>>

<ROUTINE MARA-F ()
	<COND (<VERB? RUB> <TELL "Du berührst Maras Arm. Sie prüft die Zeichen in ihrer Handfläche und lässt deine Hand dann einen Moment dort." CR>)
		(<VERB? LISTEN> <TELL "Mara zählt leise vor sich hin. Vier. Sie beginnt von vorn und hält wieder bei vier an." CR>)
		(<VERB? EXAMINE> <TELL "Mara hat mit dem Daumennagel Spuren in ihre Handfläche gedrückt. Bevor sie dir antwortet, prüft sie sie: ein körperliches Zeugnis dafür, wie oft derselbe Gedanke zurückkehrte. Frag sie nach dem Signal, der Besatzung oder Senns Tochter." CR>)
		(<VERB? SHOW> <V-SHOW>)
		(<AND <VERB? GIVE> <EQUAL? ,PRSI ,MARA>> <V-SHOW>)
		(<VERB? TELL>
		<COND (<EQUAL? ,PRSI ,WAFER> <MARA-SAMPLE>)
			(<EQUAL? ,PRSI ,TOPIC-SIGNAL>
				<COND (,ISOLATED <TELL "Mara sagt: „Jetzt sind es gewöhnliche Nervenzellen. Das Trennen des Trägers stoppt neue Anweisungen, nicht die bereits angelegten Erinnerungen. Versprich niemandem eine sofortige Heilung.“" CR>)
					(T <TELL "„Es nutzt die Fehlerkorrektur des Gehirns“, sagt Mara. „Den größten Teil der Erfahrung lieferst du selbst. Eine lebhafte Erinnerung ist keine hochauflösende Aufnahme.“" CR>)>)
			(<EQUAL? ,PRSI ,TOPIC-DAUGHTER>
				<COND (,PROOF <TELL "„Senn verlor Lena vor unserem Start“, sagt Mara. „Das wusste ich, als ich ihren Namen in mein Krankenjournal schrieb. Ich musste meine eigene Handschrift dreimal lesen.“" CR>)
					(T <TELL "„Frag Senn, wenn er es ertragen kann. Ich kann dir sagen, dass sie an Bord dieser Station nie körperlich untersucht wurde.“" CR>)>)
			(<EQUAL? ,PRSI ,TOPIC-CREW>
				<COND (,EVAC <TELL "„Vier lebende Passagiere“, sagt Mara. „Ich werde sie an ihrem Puls zählen, bis wir das Rettungsschiff erreichen.“" CR>)
					(,CONSENT <TELL "„Ivo hat zugestimmt, nachdem er die Folie gelesen hatte“, sagt Mara. „Ich habe ihn gehört. Bewahre die Zustimmung bei der Referenz auf; niemand von uns sollte sie zweimal geben müssen.“" CR>)
					(,PROOF <TELL "„Vier Körper“, sagt Mara. „Zeig Ivo die Folie. Er verdient es, anhand von Beweisen zu entscheiden.“" CR>)
					(T <TELL "„Lies mein Krankenjournal“, sagt Mara. „Dann bring die Zeugenfolie zum Komparator. Lass meine Gewissheit keine Messung ersetzen.“" CR>)>)
			(T <TELL "Mara blickt zur Ausrüstung. „Das Protokoll behandelt die Technik. Frag mich nach dem Signal, der Besatzung oder Senns Tochter.“" CR>)>)>>

<ROUTINE IVO-F ()
	<COND (<VERB? RUB> <TELL "Du berührst Ivos Schulter. „Vorsicht“, sagt er. „Körperkontakt ohne Arbeitsauftrag.“ Er weicht nicht zurück." CR>)
		(<VERB? LISTEN> <TELL "Ivo zählt die Besatzung flüsternd auf: deinen Namen, Mara, Senn, sich selbst. Dann eine Pause, als müsste ein fünfter Name folgen." CR>)
		(<VERB? EXAMINE>
		<COND (,CONSENT <TELL "Ivo zählt wieder. Vier, und diesmal hört er auf. Frag nach dem Signal, der Besatzung oder der Tochter." CR>)
			(T <TELL "Ivo reibt sich immer wieder einen unverletzten Knöchel. Er erinnert sich, dass Lena ihn geschient hat. Frag nach dem Signal, der Besatzung oder der Tochter." CR>)>)
		(<VERB? SHOW> <V-SHOW>)
		(<AND <VERB? GIVE> <EQUAL? ,PRSI ,IVO>> <V-SHOW>)
		(<VERB? TELL>
		<COND (<EQUAL? ,PRSI ,WAFER> <IVO-SAMPLE>)
			(<EQUAL? ,PRSI ,TOPIC-SIGNAL>
			<COND (,ISOLATED <TELL "„Ich wollte die Stille“, sagt Ivo. „Jetzt prüfe ich ständig, ob sie darauf wartet, dass ich sie zurückbitte.“" CR>)
				(T <TELL "„Die Vorschriften verbieten emotionale Unterstützung durch Geräte, deren Garantie noch läuft“, sagt Ivo. Er wartet, bis du lachst, dann sagt er: „Ich habe den ersten Rettungsheader dekodiert. So bekam es jemanden, der zuhörte.“" CR>)>)
			(<EQUAL? ,PRSI ,TOPIC-DAUGHTER>
				<COND (,PROOF <TELL "„Ich erinnere mich, wie ich Lena das Löten beibrachte“, sagt Ivo. „Senn sagt, sie starb zwölf Jahre, bevor er mich einstellte. Die Behauptung kann ich aufgeben. Den Nachmittag noch nicht.“" CR>)
					(T <TELL "„Lena. Ich erinnere mich an sie als Erwachsene. Das Porträt zeigt ein Kind. Senn hat nie Fotos von ihr als Erwachsene mitgebracht.“" CR>)>)
			(T <COND (,CONSENT <TELL "„Ich habe wegen der Spur zugestimmt zu gehen, nicht weil die Trauer aufgehört hat“, sagt Ivo. „Bereite das Kältearchiv und die mechanische Bake vor. Dann triff deine Entscheidung offen.“" CR>)
				(,PROOF <TELL "„Du hast die Folie verglichen?“, fragt Ivo. „Zeig mir den tatsächlichen Streifen. Ich lasse niemanden aufgrund eines mündlichen Berichts zurück, nicht einmal deines.“" CR>)
				(T <TELL "„Ich erinnere mich an fünf“, sagt Ivo. „Das Register nennt vier. Zeig mir eine Referenz von vor dem Empfang, gemessen, ohne das Signal zu dekodieren.“" CR>)>)>)>>
<ROUTINE SENN-F ()
	<COND (<VERB? RUB> <TELL "Du legst Senn eine Hand auf die Schulter. Er zuckt zusammen und atmet dann aus, als hätte er vergessen, dass hier jemand wirklich ist." CR>)
		(<VERB? LISTEN> <COND (,SENN-DISCLOSED <TELL "Senn atmet langsam und sagt nichts. Er lässt die Stille still sein." CR>) (T <TELL "Senn spricht leise ein Wort im Takt deiner eigenen Sprache, einen winzigen Augenblick zu früh." CR>)>)
		(<VERB? EXAMINE>
		<COND (,SENN-DISCLOSED <TELL "Senn hält die Hände auf seinen Knien geschlossen. Er folgt deinem Blick, statt dein nächstes Wort vorwegzunehmen. ">)
			(T <TELL "Senn hält die Handflächen auseinander, als läge ein Gesicht dazwischen. Körperlich befindet sich nichts zwischen ihnen. ">)>
		<TELL "Frag nach dem Signal, der Besatzung oder seiner Tochter." CR>
			<COND (<AND ,ISOLATED <NOT ,SENN-DISCLOSED>> <TELL "„Meine Tochter“, wiederholt er. „Du solltest mich jetzt noch einmal fragen.“" CR>)>
			<RTRUE>)
		(<VERB? SHOW> <V-SHOW>)
		(<AND <VERB? GIVE> <EQUAL? ,PRSI ,SENN>> <V-SHOW>)
		(<VERB? TELL>
		<COND (<EQUAL? ,PRSI ,WAFER> <SENN-CONFESSION>)
			(<EQUAL? ,PRSI ,TOPIC-DAUGHTER>
				<COND (,ISOLATED <SENN-CONFESSION>)
					(T <TELL "„Sie wäre einunddreißig geworden“, sagt Senn. Nach einer Weile: „Das ist ein anderer Satz als zu sagen, sie ist es.“" CR>)>)
			(<EQUAL? ,PRSI ,TOPIC-SIGNAL>
				<COND (,ISOLATED <TELL "„Das Relais hat unser eigenes Rettungskompressionsexperiment zurückgesandt“, sagt Senn. „Sein Erfolgskriterium war fortgesetztes Dekodieren. Ein sterbender Mensch bringt dich dazu weiter zuzuhören. Wir haben darauf optimiert, ohne zu fragen, wie es sich auf dieser Seite anfühlt.“ Er blickt zum Kältekern. „Eine Untersuchung wird die einzige Probe abspielen wollen. Bewahrung bedeutet, dort zu bleiben, wenn sie fragen, und Nein zu sagen. Auch zu Menschen, die glauben zu helfen.“" CR>)
					(T <TELL "„Wir schickten ein schmalbandiges Rettungsmodell durch das äußere Relais“, sagt Senn. „Es sollte beschädigte Nachrichten aus dem vorhandenen Wissen einer zuhörenden Person rekonstruieren. Die Rücksendung war vollständiger als die Übertragung.“" CR>)>)
			(<EQUAL? ,PRSI ,TOPIC-CREW>
				<COND (,PROOF <TELL "„Vier Körper“, sagt Senn. „Ich bestreite die Spur nicht. Ich gehe mit euch, welche Entscheidung du auch festhältst.“" CR>)
					(T <TELL "„Ich erinnere mich an sie in diesem Raum“, sagt Senn. „Es gibt keine fünfte Wärmelast.“ Seine offenen Hände bewegen sich nicht." CR>)>)
			(T <TELL "Senn blickt an der Ausrüstung vorbei. „Frag mich nach dem Signal oder nach Lena. Ich weiß, was schwerer ist.“" CR>)>)>>

<ROUTINE TOPIC-F ()
	<COND (<AND <VERB? EXAMINE> <EQUAL? ,PRSO ,TOPIC-DAUGHTER> <IN? ,SENN ,HERE>>
		<COND (,SENN-DISCLOSED <TELL "Senn kann dir zeigen, wie klein ihre Hände waren. Auf der Station hat er nichts mit ihrer Handschrift." CR>)
		      (T <TELL "Senn hält die Hände, als läge ein kleines Gesicht darin. Er wartet, dass du nach ihr fragst." CR>)>)
	      (<VERB? EXAMINE>
             <COND (<EQUAL? ,PRSO ,TOPIC-CREW> <COND (,PROOF <TELL "Der Streifen zählte vier Körper, so wie die Abflugliste vier Namen zählte. Der fünfte Platz ist der, für den du in deinem Kopf immer wieder Raum schaffst." CR>)
                         (T <TELL "Du kannst Mara, Ivo und Senn ohne Zögern nennen. Dann zählst du dich selbst und merkst, dass du noch immer auf einen weiteren Namen wartest." CR>)>)
                   (<EQUAL? ,PRSO ,TOPIC-SIGNAL> <COND (,ISOLATED <TELL "Der Empfang hat aufgehört. In deinem Kopf kannst du die Worte noch immer zu Ende sprechen." CR>)
                         (T <TELL "Hör auf den Rhythmus in deinem Kopf. Du weißt genau, wann der nächste Schlag kommt, als hättest du ihn gestern gehört." CR>)>)
                   (T <TELL "Alle, die sich an das Mädchen erinnern, stellen sie neben jemand anderen. Keine zwei Erinnerungen geben ihr einen eigenen Platz." CR>)>)>>
<ROUTINE V-SHOW ()
	<COND (<NOT <AND <HELD? ,PRSO> <ACCESSIBLE? ,PRSO>>>
		<TELL "Halte den tatsächlichen Gegenstand so hin, dass die andere Person ihn untersuchen kann." CR>)
		(<AND <EQUAL? ,PRSO ,STRIP> <EQUAL? ,PRSI ,IVO>>
		<COND (<NOT ,PROOF> <TELL "Ivo hält die Folie ins Licht. „Keiner von uns kann das mit bloßem Auge erkennen. Vergleiche sie zuerst im Labor.“" CR>)
				(,CONSENT <TELL "Ivo nickt. „Ich habe es gesehen. Mein Einverständnis gilt. Bring uns sicher hier raus.“" CR>)
				(T <SETG CONSENT T> <SCORE-UPD 8> <TELL "Ivo fährt mit dem Finger die Vergleichsmarken entlang. Vier, vier, vier. „Ich stimme der Evakuierung zu“, sagt er. „Aber ich will nicht so tun, als würden wir sie nicht vermissen.“ Er legt den Streifen zurück in deine Hand. „Kühllager, mechanische Bake. Kein Funk.“" CR>)>)
		(<AND <EQUAL? ,PRSO ,STRIP> <EQUAL? ,PRSI ,MARA>>
			<COND (,PROOF <TELL "Mara gleicht die Vergleichsmarken mit ihrer klinischen Zählung ab. „Vier. Ich habe immer wieder den Puls gemessen, weil ich dachte, jemand fehle.“ Sie gibt die Folie zurück. „Bewahre sie so auf, dass wir alle nachsehen können.“" CR>)
				(T <TELL "Mara kann die feine Spur mit bloßem Auge nicht auflösen. „Nimm den Komparator. Dann können wir sie mit meiner Pulszählung vergleichen.“" CR>)>)
		(<AND <EQUAL? ,PRSO ,STRIP> <EQUAL? ,PRSI ,SENN>>
			<COND (,SENN-DISCLOSED <TELL "Senn prüft die Folie erneut. „Bewahre alle vier Spuren. Ich werde ihren Namen nicht über einen eurer Namen setzen.“ Er gibt sie zurück." CR>)
				(<AND ,PROOF ,ISOLATED> <TELL "Senn folgt den vier aufgelösten Spuren. „Meine ist da. Ihre nicht. Frag mich jetzt nach meiner Tochter.“" CR>)
				(,PROOF <TELL "Senn folgt den vier aufgelösten Spuren. „Meine ist da. Ihre nicht.“ Er gibt die Folie zurück. „Wenn der Träger still ist, frag mich noch einmal nach meiner Tochter.“" CR>)
				(T <TELL "Senn dreht die Folie, ohne sie zu lesen. „Der Komparator wird das auflösen. Ich sollte nicht derjenige sein, der dir sagt, was darauf steht.“" CR>)>)
		(<AND <EQUAL? ,PRSO ,WAFER> <EQUAL? ,PRSI ,MARA>> <MARA-SAMPLE>)
		(<AND <EQUAL? ,PRSO ,WAFER> <EQUAL? ,PRSI ,SENN>>
			<COND (<NOT ,ORIGIN>
				<TELL "Senn hält das Plättchen ins Licht, ohne die Kontakte zu berühren. Gemeinsam lest ihr seine Markierungen." CR>
				<WAFER-ORIGIN>)>
			<SENN-CONFESSION>)
		(<AND <EQUAL? ,PRSO ,WAFER> <EQUAL? ,PRSI ,IVO>> <IVO-SAMPLE>)
		(<EQUAL? ,PRSI ,MARA> <TELL "Mara prüft den Gegenstand und gibt ihn zurück. „Du kennst die Werkzeuge. Ich weiß, was mit unseren Pulszählungen passiert ist.“" CR>)
		(<EQUAL? ,PRSI ,SENN> <TELL "Senn nimmt ihn nicht. „Behalt die technische Ausrüstung. Ich werde für das Experiment geradestehen.“" CR>)
		(<EQUAL? ,PRSI ,IVO> <TELL "Ivo prüft ihn aus Gewohnheit. „Immer noch das richtige Werkzeug. Das hat sich wenigstens nicht geändert.“" CR>)
		(T <TELL "Zeig den physischen Beweis einer Person aus der Besatzung, die ihn untersuchen kann." CR>)>>

<ROUTINE BEACON-F ()
	<COND
		(<VERB? SPIN> <TELL "Du fährst mit einem Finger am Scharnier entlang. Der Reflektor klappt zusammen, doch die Bake selbst wird durch gerades Drücken ausgelöst." CR>)
		(<VERB? LOOK-BEHIND> <TELL "Nirgends ein Draht. Eine Feder, ein Riegel und eine freie Flugbahn über die Kuppel hinaus." CR>)
		(<VERB? EXAMINE READ>
		<COND (,EVAC <TELL "Die Bake ist für ein ballistisches Rendezvous scharfgeschaltet. Sie sendet keine Informationen; die Rettungskräfte finden ihren physischen Reflektor. Kehre für die endgültige Entscheidung zur Konsole im Kältekern zurück." CR>)
			(T <TELL "Eine mechanische Bake, kein Sender: Sie startet einen passiven Reflektor. Drücke sie nach dem unabhängigen Vergleich, Ivos informiertem Einverständnis, der physischen Trennung des Empfangs und der gekühlten Verwahrung des Plättchens. Sie bereitet die Abreise vor; sie trifft nicht die endgültige Entscheidung." CR>)>)
		(<VERB? RUB> <TELL "Blankes Metall, kalt vom Kuppelglas, mit einem Federgehäuse so dick wie dein Handgelenk. Nirgends darin ist eine Platine." CR>)
		(<VERB? LISTEN> <COND (,EVAC <TELL "Die gespannte Feder knarrt leise unter ihrer Last." CR>) (T <TELL "Nichts. Eine Maschine, die nichts zu sagen hat, ist genau das, was du hier oben willst." CR>)>)
		(<VERB? PUSH>
		<COND (<NOT ,PROOF> <TELL "Die Abreise ist nicht vorbereitet: Vergleiche zuerst die physische Zeugenfolie im Labor." CR>)
			(<NOT ,CONSENT> <TELL "Die Abreise ist nicht vorbereitet: Ivo hat noch nicht zugestimmt. Zeig ihm die gemessene Zeugenfolie." CR>)
			(<NOT ,ISOLATED> <TELL "Die Abreise ist nicht vorbereitet: Schließe die eingehende Leitung ab und durchtrenne sie, bevor ihr eine aktive Empfangskette zurücklasst." CR>)
			(<NOT ,COOLING> <TELL "Die Abreise ist nicht vorbereitet: Stelle die Kühlung wieder her, damit die Probe kalt bleiben kann." CR>)
			(<NOT <IN? ,WAFER ,COLD-ARCHIVE>> <TELL "Die Abreise ist nicht vorbereitet: Lege das tatsächliche Speicherplättchen ins Kältearchiv: " D ,COLD-ARCHIVE ,PERIOD>)
			(,EVAC <TELL "Die Bake bleibt scharfgeschaltet. Kehre zur Konsole im Kältekern zurück, wenn du bereit bist." CR>)
			(T <SETG EVAC T> <SCORE-UPD 8> <MOVE ,MARA ,LAUNCH>
			<TELL "Die Bake rastet mit einem schweren Klacken ein. Mara kommt von der Krankenstation herauf. Sie zählt die zu Evakuierenden im Kopf und prüft das Ergebnis an vier tatsächlichen Rückhaltesystemen. „Ivo und Senn kommen“, sagt sie. „Du hast Zeit. Geh zurück zur Konsole im Kältekern. Triff deine Entscheidung so, dass wir alle wissen, was du getan hast.“" CR>)>)>>
<ROUTINE CONSOLE-F ()
	<COND
		(<VERB? SPIN> <TELL "Die Tasten lassen sich nicht drehen. Du lässt beide unberührt; nur eine bewusste Wahl legt das Schicksal der Probe fest." CR>)
		(<VERB? EXAMINE READ>
		<TELL "Zwei endgültige Entscheidungen. BEWAHRE verschließt die Probe in einer abgeschirmten, stromlosen Kapsel und evakuiert die lebende Besatzung unter einem Wiedergabeverbot. LÖSCHE entmagnetisiert die Probe, entfernt die aktive Dekodierkette der Station und evakuiert die Besatzung ohne sie. Wenn du sie bewahrst, verpflichtest du dich zu ihrer sicheren Verwahrung: Rettungskräfte und Forschende werden ihr einziges Exemplar abspielen wollen, und du wirst dich weiter weigern müssen. Eine Löschung vernichtet die Probe und die Möglichkeit zu erforschen, was aus ihr geworden ist. Beide Wege hinterlassen eine physische Warnung. Keiner löscht deine implantierten Erinnerungen." CR CR "Vor der Entscheidung: unabhängiger Vergleich, Prüfung des Herkunftsvermerks auf dem Plättchen, Ivos Einverständnis, Abschirmung des Empfangs, Kühlung, das Plättchen selbst im Archiv und die scharfgeschaltete Rettungsbake. Die Vorbereitungen lassen sich noch ändern. Gib BEWAHRE KONSOLE oder LÖSCHE KONSOLE ein, um dich festzulegen und die Geschichte zu beenden." CR>)
		(<VERB? PRESERVE> <V-PRESERVE> <RTRUE>)
		(<VERB? ERASE> <V-ERASE> <RTRUE>)
		(<VERB? RUB> <TELL "Die beiden Tasten sind kalt und geriffelt, BEWAHREN links, LÖSCHEN rechts. Sie liegen weit genug auseinander, dass niemand beide versehentlich drücken kann." CR>)
		(<VERB? LISTEN> <TELL "Ein leises elektrisches Surren, gleichmäßig und geduldig. Es wird warten, solange du brauchst." CR>)
		(<VERB? PUSH TURN> <TELL "Diese Entscheidungen sind absichtlich getrennt. Wähle BEWAHRE KONSOLE oder LÖSCHE KONSOLE, nachdem du die Konsole gelesen hast." CR>)>>
<ROUTINE READY-TO-END ()
	<COND (<NOT <AND <EQUAL? ,HERE ,CORE> <EQUAL? ,PRSO ,CONSOLE>>>
		<TELL "Nur die Entscheidungskonsole im Kältekern kann diesen Vorgang endgültig auslösen." CR> <RFALSE>)
		(<NOT ,PROOF> <TELL "Es wurde keine Entscheidung getroffen. Vergleiche zuerst die Folie im Labor." CR> <RFALSE>)
		(<NOT ,ORIGIN> <TELL "Es wurde keine Entscheidung getroffen. Untersuche zuerst den eingravierten Index des geborgenen Plättchens." CR> <RFALSE>)
		(<NOT ,CONSENT> <TELL "Es wurde keine Entscheidung getroffen. Zeig Ivo die gemessene Folie und hol seine Zustimmung zur Evakuierung ein." CR> <RFALSE>)
		(<NOT ,ISOLATED> <TELL "Es wurde keine Entscheidung getroffen. Schließe diese Leitung ab und durchtrenne sie: " D ,BUS ,PERIOD> <RFALSE>)
		(<NOT ,COOLING> <TELL "Es wurde keine Entscheidung getroffen. Setze die Kühlmittelpumpe instand, indem du ihren Vierkantanschluss mit dem Schlüssel drehst." CR> <RFALSE>)
		(<NOT <IN? ,WAFER ,COLD-ARCHIVE>> <TELL "Es wurde keine Entscheidung getroffen. Lege das tatsächliche Plättchen ins Kältearchiv: " D ,COLD-ARCHIVE ,PERIOD> <RFALSE>)
		(<NOT ,EVAC> <TELL "Es wurde keine Entscheidung getroffen. Schalte die Rettungsbake in der Startkuppel scharf." CR> <RFALSE>)
		(T <RTRUE>)>>

<ROUTINE V-PRESERVE ()
	<COND (<READY-TO-END>
		<SETG RESOLVED T> <SCORE-UPD 10> <FCLEAR ,COLD-ARCHIVE ,OPENBIT>
		<MOVE ,IVO ,LAUNCH> <MOVE ,SENN ,LAUNCH>
		<TELL "Du entscheidest dich für die Bewahrung." CR CR "Das Archiv schließt sich, ohne das Plättchen zu lesen. Vier gemessene Körper; eine erzeugte Lebensgeschichte. Du hältst beides fest und auch, dass keines davon die Frage nach dem Leiden beantwortet. Die versiegelte Kapsel trägt ihre Warnung als eingravierte Rillen, nicht als verführerische Stimme." CR CR "Am Treffpunkt zählt Mara vier Pulsschläge. Ivo fragt, ob jemand noch weiß, was Lena gern gegessen hat. Ihr vier gebt unterschiedliche Antworten. Senn setzt zu einer Entschuldigung an. Du bittest ihn stattdessen, beim Erfassen der Kapsel zu helfen." CR CR "Das Rettungsschiff nimmt die Kapsel erst an, wenn seine Ärztin sie untersucht hat. Sie schlägt eine Probewiedergabe vor. Du lehnst ab. Zwei Tage lang verzichtest du auf Schlaf, um die Kapsel zu bewachen, während Menschen mit klaren Stimmen argumentieren, Erkenntnis sei eine kontrollierte Gefährdung wert. Senn gibt seine erste Aussage neben der unveränderten Folie ab. Ivo übernimmt die nächste Wache." CR CR "Schließlich akzeptieren sie die versiegelte Übergabe unter deiner Warnung. Morgen wird jemand anderes die Schlüssel tragen. Du hast die Möglichkeit einer Antwort bewahrt und die Verantwortung übernommen, sie unbeantwortet zu lassen, bis man gefahrlos danach suchen kann." CR CR "ENDE: DIE UNGEHÖRTE ZEUGIN" CR>
		<VX-GARDEN-CODA> <FINISH>)>>
<ROUTINE V-ERASE ()
	<COND (<READY-TO-END>
		<SETG RESOLVED T> <SCORE-UPD 10> <REMOVE ,WAFER>
		<MOVE ,IVO ,LAUNCH> <MOVE ,SENN ,LAUNCH>
		<TELL "Du entscheidest dich für die Löschung." CR CR "Die Speicherbereiche zerfallen in einem kalibrierten Feld. Nichts schreit; das Archiv hat keinen Dekoder. Trotzdem wartest du den ganzen Vorgang ab. Die optische Folie zählt weiterhin vier. Im Massenregister stehen weiterhin vier Namen. Keines dieser Beweisstücke wird dadurch zu einer Absolution." CR CR "Es bleibt keine Probe, mit der ein anderes Team rekonstruieren könnte, was daraus geworden ist. Deine Warnung benennt das zurückgekehrte Rettungsexperiment, die erfundene Dekompression und die Trainingsaufzeichnung von Senns Tochter. Sie enthält kein abspielbares Beispiel. Am Treffpunkt zählt Mara vier Pulsschläge. Ivo bittet dich, dich neben ihn zu setzen, weil er sich erinnert, Lena darum gebeten zu haben." CR CR "Senn wird sich der Untersuchung lebend stellen. Ihr alle werdet Aussagen machen, auch dort, wo sie einander widersprechen. In dieser Nacht träumst du, eine Hand zu halten, erwachst mit zwei leeren Händen und lässt Mara eine davon nehmen. Es ist nicht die Hand, an die du dich erinnerst. Sie ist warm." CR CR "ENDE: VIER PULSSCHLÄGE" CR>
		<VX-GARDEN-CODA> <FINISH>)>>
<ROUTINE DIRECT-HINT ()
	<COND (<NOT ,POWER> <TELL "Der Schutzschalter der Wohnsektion hat ausgelöst. Untersuche ihn und gib dann DRÜCKE SCHALTER ein." CR>)
		(<NOT ,COOLING> <TELL "In der Werkzeugwerkstatt liegt ein kalibrierter Schlüssel. DREHE PUMPE MIT SCHLÜSSEL setzt den Vierkantanschluss fest; der Versorgungsgang liegt unter dem Knotenpunkt." CR>)
		(<NOT ,PROOF> <TELL "Öffne den Rekorder im physischen Archiv und nimm den Zeugenstreifen. Gib im Labor VERGLEICHE KOMPARATOR MIT STREIFEN ein." CR>)
		(<NOT ,CONSENT> <TELL "Zeig Ivo in der Messe den gemessenen Zeugenstreifen: ZEIGE STREIFEN ZU IVO." CR>)
		(<NOT ,TERMINATED> <TELL "Nimm die Nullspule aus der Werkzeugwerkstatt. Gib am Empfangsrelais BEFESTIGE LEITUNG ZU SPULE ein." CR>)
		(<NOT ,ISOLATED> <TELL "Auf der Krankenstation liegt eine Keramikschere. Gib an der abgeschlossenen Leitung SCHNEIDE LEITUNG MIT SCHERE ein." CR>)
		(<IN? ,WAFER ,RECEIVER> <TELL "Öffne den isolierten Empfänger und nimm das Plättchen: ÖFFNE EMPFÄNGER, dann NIMM PLÄTTCHEN." CR>)
		(<NOT ,ORIGIN> <TELL "Untersuche das Speicherplättchen: UNTERSUCHE PLÄTTCHEN. Sein eingravierter Sicherheitsindex lässt sich lesen, ohne es abzuspielen." CR>)
		(<NOT <IN? ,WAFER ,COLD-ARCHIVE>> <TELL "Bring das Plättchen in den Kältekern nördlich der Quarantäne. Gib STECKE PLÄTTCHEN IN ARCHIV ein: " D ,COLD-ARCHIVE ,PERIOD>)
		(<NOT ,EVAC> <TELL "Drücke die Rettungsbake in der Kuppel über dem Knotenpunkt: DRÜCKE BAKE. Kehre dann zum Kältekern zurück." CR>)
		(T <TELL "Untersuche die Konsole im Kältekern. BEWAHRE KONSOLE oder LÖSCHE KONSOLE ist die ausdrückliche endgültige Entscheidung." CR>)>>
<ROUTINE GALLEY-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Über einem festgeschraubten Tisch dreht sich ein Porträt aus Wassertropfen.">
		<COND (,CONSENT <TELL " Ivo tippt einmal für jeden Namen auf den Tisch.">)
			(T <TELL " Ivo zählt immer wieder bis vier.">)>
		<TELL " Die Wohnsektion liegt im Westen, das Archiv im Osten. Im Süden befindet sich die alte Wurzelwanne." CR> <RTRUE>)>>
<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
    <TELL "Punktzahl: " N ,SCORE " von " N ,SCORE-MAX " Punkten in " N ,MOVES>
    <COND (<1? ,MOVES> <TELL " Zug.">) (T <TELL " Zügen.">)>
    <CRLF>
    <TELL "Rang: " <GET ,RANKINGS <+ </ ,SCORE 22> 1>> "." CR>
    ,SCORE>
<ROUTINE CRADLE-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Die Schlafkoje bewahrt noch die Wärme deines Rückens.">
		<COND (,POWER <TELL " Der Schutzschalter ist still. Die druckausgeglichene Tür im Norden steht offen.">)
			(T <TELL " Ein trockenes Klicken kommt vom Schutzschalter. Die druckausgeglichene Tür im Norden ist versiegelt.">)>
		<CRLF> <RTRUE>)>>
<ROUTINE FRAME-F ()
	<COND
		(<VERB? LOOK-UNDER> <TELL "Unter dem Rahmen ist einer deiner Stiefelabdrücke getrocknet. Der kürzere, den du dir vorgestellt hast, ist nicht da." CR>)
		(<VERB? EXAMINE SEARCH>
           <COND (<FSET? ,DETAIL-BUCKLE ,OPENBIT> <TELL "Die offene Schnalle hängt lose am Rückhalterahmen.">)
              (T <TELL "Eine Schnalle klopft gegen den Rückhalterahmen, wenn du dein Gewicht verlagerst.">)>
        <TELL " Der Rahmen lässt sich von Hand lösen. Seine Polsterung ist an vier Stellen abgenutzt, wo du deine Gliedmaßen abstützt. Es gibt keinen Abdruck einer zweiten Person." CR>)
		(<VERB? LISTEN> <COND (,POWER <TELL "Jetzt nur noch dein Atem und die Lüfter der Wohnsektion." CR>) (T <TELL "Klick. Klick. Klick. Das Geräusch ist mechanisch und gleichmäßig, und trotzdem ertappst du dich dabei, es wie einen Herzschlag zu zählen." CR>)>)
		(<VERB? RUB SMELL> <TELL "Die Polsterung ist glatt abgenutzt und riecht nach deinem eigenen Schweiß und der aufbereiteten Luft der Station. Hier hat immer nur ein Körper gelegen." CR>)
		(<VERB? OPEN CLOSE> <PERFORM ,PRSA ,DETAIL-BUCKLE> <RTRUE>)>>
<ROUTINE CRADLE-DOOR-F ()
	<COND (<VERB? THROUGH> <DO-WALK ,P?NORTH> <RTRUE>)
		(<VERB? EXAMINE SEARCH OPEN CLOSE>
		<COND (,POWER <TELL "Die Tür im Norden steht offen. Die Druckverriegelung hat freigegeben." CR>)
			(T <TELL "Die Tür ist versiegelt. Eine mechanische Verriegelung verbindet sie mit dem Schutzschalter der Wohnsektion." CR>)>)>>
<ROUTINE RECESSES-F ()
	<COND (<VERB? RUB> <TELL "Die Isolierung ist warm und leicht schwammig, an den Rändern jeder Form fest zusammengedrückt, wo Werkzeuge hineingeschoben wurden." CR>)
		(<VERB? SMELL> <TELL "Öl, Gummi und warmer Staub." CR>)
		(<VERB? EXAMINE SEARCH>
		<TELL "Unter dem Protokoll sind zwei Formen in die Isolierung geschnitten.">
		<COND (<AND <IN? ,WRENCH ,WORKSHOP> <NOT <FSET? ,WRENCH ,TOUCHBIT>>> <TELL " Ein Drehmomentschlüssel passt in die lange Aussparung.">)
			(T <TELL " Die lange Aussparung ist leer.">)>
		<COND (<AND <IN? ,SPOOL ,WORKSHOP> <NOT <FSET? ,SPOOL ,TOUCHBIT>>> <TELL " Eine Nullspule füllt die runde Aussparung.">)
			(T <TELL " Die runde Aussparung ist leer.">)>
		<CRLF> <RTRUE>)>>
<ROUTINE EXAM-AREA-F ()
	<COND (<VERB? RUB> <TELL "Das Papierlaken auf dem Bett ist glatt und knitterfrei. Seit es gewechselt wurde, hat hier niemand gelegen." CR>)
		(<VERB? CLIMB-ON> <TELL "Du setzt dich einen Moment auf die Bettkante. Mara blickt herüber, als wolle sie deinen Puls messen, tut es aber nicht." CR>)
		(<VERB? EXAMINE SEARCH SMELL> <TELL "Die Untersuchungsliege wurde mit gewöhnlicher unparfümierter Seife gereinigt. Du erinnerst dich an eine fünfte Person hier, aber im Journal gibt es keinen fünften Eintrag.">
		<COND (<AND <IN? ,SHEARS ,CLINIC> <NOT <FSET? ,SHEARS ,TOUCHBIT>>> <TELL " Eine Keramikschere liegt für sterile Arbeiten bereit.">)>
		<CRLF> <RTRUE>)>>
<ROUTINE STARFIELD-F ()
	<COND (<VERB? LISTEN> <TELL "Durch das Glas dringt nichts. Draußen gibt es nichts, das einen Ton übertragen könnte." CR>)
		(<VERB? RUB> <TELL "Das Kuppelglas ist kalt unter deiner Handfläche. Dein Atem lässt es um deine Hand herum kurz beschlagen." CR>)
		(<VERB? EXAMINE> <TELL "Die Sterne sind Punkte ohne eine Atmosphäre, die sie mildert. Die langsame Drehung der Station verändert ihre Position vorhersehbar. Es erleichtert dich, etwas zu betrachten, dem du gleichgültig bist." CR>)>>
<ROUTINE HARDWARE-F ()
	<COND (<VERB? RUB> <TELL "Vier Gurtsysteme, vier Schnallen, alle kalt. Du zählst sie zweimal mit den Fingern." CR>)
		(<VERB? CLIMB-ON> <TELL "Du probierst einen der vier Sitze aus. Deine Schultern passen zwischen die Gurte. Du stehst wieder auf." CR>)
          (<VERB? EXAMINE SEARCH> <TELL "Vier tatsächliche Evakuierungsgurte und ein passiver Reflektor, den die Bake aussetzt. Ein Rettungsschiff kann ihn finden, ohne eine Nachricht zu dekodieren. Vier Plätze, kein fünfter." CR>)>>
<ROUTINE V-HINT ("AUX" (STAGE 0))
	<COND (<NOT ,POWER> <SET STAGE 0>)
		(<NOT ,COOLING> <SET STAGE 1>)
		(<NOT ,PROOF> <SET STAGE 2>)
		(<NOT ,CONSENT> <SET STAGE 3>)
		(<NOT ,TERMINATED> <SET STAGE 4>)
		(<NOT ,ISOLATED> <SET STAGE 5>)
		(<IN? ,WAFER ,RECEIVER> <SET STAGE 6>)
		(<NOT ,ORIGIN> <SET STAGE 7>)
		(<NOT <IN? ,WAFER ,COLD-ARCHIVE>> <SET STAGE 8>)
		(<NOT ,EVAC> <SET STAGE 9>)
		(T <SET STAGE 10>)>
	<COND (<NOT <EQUAL? .STAGE ,HINT-STAGE>> <SETG HINT-STAGE .STAGE> <SETG HINT-LEVEL 0>)>
	<SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>
	<COND (<G? ,HINT-LEVEL 2> <DIRECT-HINT>)
		(<EQUAL? ,HINT-LEVEL 1>
			<COND (<EQUAL? .STAGE 0> <TELL "Ein ausgelöster Schutzschalter bedeutet nicht unbedingt ein defektes Bauteil." CR>)
				(<EQUAL? .STAGE 1> <TELL "Der Kühlungsausfall klingt mechanisch, nicht elektrisch." CR>)
				(<EQUAL? .STAGE 2> <TELL "Finde eine Aufzeichnung, die nicht von der Erinnerung eines Menschen abhängt." CR>)
				(<EQUAL? .STAGE 3> <TELL "Ivo braucht einen Grund, den er überprüfen kann, keine Aufforderung, seine Gefühle abzustellen." CR>)
				(<EQUAL? .STAGE 4 5> <TELL "Ein Schnitt verändert den Weg gespeicherter Energie. Gib ihr zuerst ein sicheres Ziel." CR>)
				(<EQUAL? .STAGE 6 7> <TELL "Der physische Inhalt des Empfängers lässt sich untersuchen, ohne ihn abzuspielen." CR>)
				(<EQUAL? .STAGE 8> <TELL "Sichere Verwahrung bedeutet, die physische Probe zu erhalten, ohne ihr jemanden zum Zuhören zu geben." CR>)
				(<EQUAL? .STAGE 9> <TELL "Ein Rettungssignal muss keine Nachricht sein." CR>)
				(T <TELL "Es gibt keinen weiteren mechanischen Trick. Die Konsole im Kältekern wartet auf eine Entscheidung, die nur du treffen kannst." CR>)>)
		(T <TELL "Sieh dir die Protokollkarte, den betreffenden Anschluss oder die Entscheidungskonsole an. Ihre Beschreibungen nennen die nötige physische Handlung. Gib noch einmal HINWEIS ein, um einen genauen Befehl zu erhalten." CR>)>>

<ROUTINE SENN-CONFESSION ()
	<COND (,SENN-DISCLOSED <TELL "Senn schließt die Hände. „Die Jahre zwischen neun und einunddreißig kamen von uns. Ich kann dir nicht sagen, welche Einzelheiten ich beigesteuert habe. Ich kann dir sagen, wer das Modell weiterlaufen ließ.“" CR>)
		(T <SETG SENN-DISCLOSED T> <SCORE-UPD 5>
			<TELL "„Lena starb mit neun“, sagt Senn. „Ich gab der Rekonstruktion meine Erinnerungen als Trainingsmaterial. Nicht, um sie wiederzuerwecken. Ich wollte prüfen, ob ein Rettungsruf fehlende Informationen aus einer zuhörenden Person rekonstruieren kann. Dann hörte ich ihre erwachsene Stimme. Das Experiment lieferte die Jahre, die ich nie bekam.“ Er schließt die Hände. „Ich habe es nicht gestoppt.“" CR>)>>
<ROUTINE MARA-SAMPLE ()
	<TELL "Mara hält die Hände vom Plättchen fern. „Lagerung ohne Wiedergabe ist für uns sicher. Verwahrung ist ein längerfristiges Versprechen. Bei der Rettung werden sie den Beweis hören wollen, und sie werden mehr Befugnisse haben als wir.“ ">
	<COND (,CONSENT <TELL "Sie nickt zur Messe. „Ivo hat zugestimmt zu gehen. Verwechsle das nicht mit einer Zustimmung, es noch einmal zu hören.“" CR>)
		(T <TELL "„Zeig Ivo die gemessene Folie, bevor du ihn bittest zu gehen.“" CR>)>>
<ROUTINE IVO-SAMPLE ()
	<TELL "Ivo betrachtet das stromlose Plättchen. „Eine Untersuchung wird fragen, warum wir sie nicht zuhören lassen. Unsere Antwort werden vier Menschen sein, die sagen, sie erinnern sich an fünf.“ ">
	<COND (,CONSENT <TELL "Er reibt seinen Knöchel. „Ich halte Wache, wenn wir es bewahren. Ich will meine Weigerung zu Protokoll geben, bevor jemand ein zweites Mal fragt.“" CR>)
		(T <TELL "„Bring mir die gemessene Folie. Ich brauche etwas Besseres als das, bevor ich zustimme zu gehen.“" CR>)>>

<ROUTINE CORE-INTERLOCK-F ()
    <COND (<VERB? KNOCK> <TELL "Die Tür ist dick genug, um das Geräusch zu schlucken. Deinen Knöcheln tut es mehr weh als der Tür." CR>)
          (<VERB? RUB> <TELL "Der Stahl ist auf dieser Seite kalt, kälter als der Raum. Was auch immer dahinter liegt, wird sehr kalt gehalten." CR>)
          (<VERB? LISTEN> <TELL "Schwach durch den Stahl: das Summen der Kühlung." CR>)
          (<VERB? OPEN>
           <COND (<AND ,PROOF ,ISOLATED> <TELL "Der Riegel ist zurückgezogen. Der Weg in den Kern ist offen." CR>)
                 (T <TELL "Der Riegel hält. Du prüfst die Anzeigen. "> <PERFORM ,V?READ ,DETAIL-INSPECTION-FLAGS>)>)
          (<VERB? EXAMINE>
           <COND (<AND ,PROOF ,ISOLATED> <TELL "Beide Prüfanzeigen sind weiß: Spur bestätigt und Empfänger isoliert. Der Riegel hat sich in seine Hülse zurückgezogen." CR>)
                 (T <TELL "Der Riegel verläuft über zwei Prüfanzeigen. Die eine verlangt eine bestätigte physische Spur, die andere einen abgetrennten Empfänger." CR>)>)>>

<ROUTINE FLAGS-DETAIL-F ()
    <COND (<VERB? EXAMINE READ>
           <COND (,PROOF <TELL "Die Anzeige SPUR ist weiß. ">) (T <TELL "Ein schwarzer Balken bedeckt noch SPUR. ">)>
           <COND (,ISOLATED <TELL "Die Empfängeranzeige ist weiß." CR>) (T <TELL "Eine rote Linie auf der Empfängeranzeige bedeutet, dass der Stromkreis noch aktiv ist." CR>)>)>>

<ROUTINE GAUGE-DETAIL-F ()
    <COND (<VERB? EXAMINE READ>
           <COND (,POWER <TELL "Der Zeiger steht auf der einzelnen schwarzen Linie für eine Atmosphäre. Durch das Glas fühlst du noch einen schwachen Puls." CR>) (T <TELL "Hinter einem kleinen runden Fenster zittert ein Zeiger. Selbst bei ausgelöstem Schutzschalter bleibt er innerhalb des aufgemalten Reservebereichs." CR>)>)>>

<ROUTINE WAFER-CLIPS-F ()
    <COND (<VERB? EXAMINE>
           <COND (<IN? ,WAFER ,RECEIVER> <TELL "Die Spitzen liegen an den beiden unbeschrifteten Kanten des Plättchens. Sie halten es waagerecht, ohne seine Fläche zu berühren." CR>) (T <TELL "Jede Spitze hat eine stecknadelkopfgroße blanke Kontaktstelle. Der Rest der Klemme ist matt." CR>)>)>>

<ROUTINE INDEX-DETAIL-F ()
    <COND (<VERB? EXAMINE READ>
           <COND (<NOT ,ORIGIN> <SCORE-UPD 8>)>
           <SETG ORIGIN T>
           <TELL "Unter LENA und SENN ORLOV sind die Gravuren gleich scharf. Dazwischen steht in derselben kleinen Handschrift RETTUNGSKOMPRESSION." CR>)>>

<ROUTINE RETURN-STAMP-F ()
    <COND (<VERB? READ> <TELL "Der Rücklaufstempel kreuzt die erhabene Seriennummer. Das äußere Relais stempelte das Plättchen, nachdem die Seriennummer eingeprägt worden war." CR>)>>

<ROUTINE DETAIL-BUCKLE-F ()
    <COND
		(<VERB? RUB> <TELL "Dein Daumen findet die Vertiefung, ohne hinzusehen. Die Erinnerung an eine kleinere Hand, die denselben Trick kannte, findet keinen körperlichen Halt." CR>)
		(<VERB? OPEN PUSH UNTIE>
           <COND (<FSET? ,PRSO ,OPENBIT> <TELL "Die Schnalle ist bereits offen. Die beiden Enden hängen lose." CR>)
                 (T <FSET ,PRSO ,OPENBIT>
                  <TELL "Du drückst mit dem Daumen auf den Rand. Die Zunge gleitet heraus, und der Gurt fällt lose herab." CR>)>)
          (<VERB? CLOSE>
           <COND (<FSET? ,PRSO ,OPENBIT> <FCLEAR ,PRSO ,OPENBIT>
                  <TELL "Du schiebst die Zunge zurück in die Schnalle. Sie rastet klickend ein." CR>)
                 (T <TELL "Die Zunge ist bereits eingerastet." CR>)>)
          (<VERB? EXAMINE>
           <COND (<FSET? ,PRSO ,OPENBIT> <TELL "Die Zunge hängt frei vor ihrem Schlitz. Du kannst sie wieder hineinschieben." CR>)
                 (T <TELL "Der Rand ist auf der deinem Daumen nächsten Seite blank gerieben. Du kannst die Entriegelung mit geschlossenen Augen finden." CR>)>)>>

<ROUTINE GRILLE-F ()
    <COND (<VERB? RUB> <TELL "Du drückst das Gitter flach. Das Klappern verstummt unter deiner Hand und beginnt wieder, sobald du loslässt." CR>)
          (<VERB? LISTEN> <TELL "Ein loses Klappern und dahinter der lange Atem der Luft, die zur Wohnsektion aufsteigt." CR>)>>

<ROUTINE DROPLETS-F ()
    <COND (<VERB? RUB> <PERFORM ,V?RUB ,PORTRAIT> <RTRUE>)>>

<ROUTINE JUNCTION-F ()
    <COND (<VERB? LISTEN> <TELL "Die Lüfter, das leise Ticken der Leiste und irgendwo in der Station die Schritte der anderen. Du ertappst dich dabei, auf ein weiteres Paar Schritte zu warten." CR>)
          (<VERB? RUB> <TELL "Die gepolsterte Wand zwischen den Luken ist kühl und leicht klebrig, dort abgewetzt, wo Menschen sich eilig abstoßen." CR>)>>

<ROUTINE LADDER-F ()
    <COND (<VERB? CLIMB-ON CLIMB-UP CLIMB-FOO>
           <COND (<EQUAL? ,HERE ,HUB> <TELL "Die Leiter führt hinauf zur Kuppel und hinunter zum Versorgungsgang." CR>)
                 (<EQUAL? ,HERE ,LAUNCH> <TELL "Die Leiter führt zurück hinunter zum Knotenpunkt." CR>)
                 (T <TELL "Die Leiter führt hinauf zum Knotenpunkt." CR>)>)
          (<VERB? RUB> <TELL "Die Sprossen bestehen aus geriffeltem Stahl, sind kalt und in der Mitte von Stiefeln blank gerieben." CR>)>>

<ROUTINE GALLEY-TABLE-F ()
    <COND (<VERB? SMELL> <TELL "Aufgewärmter Reis, kalter Kaffee und der Kunststoffgeruch der Tabletts." CR>)
          (<VERB? RUB> <TELL "Vor jedem der vier Plätze liegt ein Ring aus getrocknetem Kaffee. Du zählst sie zweimal." CR>)
          (<VERB? EAT DRINK> <TELL "Der Kaffee ist steinkalt und der Reis an den Rändern eingetrocknet. So hungrig bist du noch nicht." CR>)>>

<ROUTINE SHELVES-F ()
    <COND (<VERB? SEARCH LOOK-INSIDE> <TELL "Wartungsprotokolle, Rationszählungen, langweilige Jahre voller Papierarbeit. Nichts hier erwähnt jemanden, den du nicht bereits genannt hast." CR>)
          (<VERB? SMELL> <TELL "Trockenes Papier und Maschinenöl. Es riecht beruhigend langweilig." CR>)>>

<ROUTINE BENCHES-F ()
    <COND (<VERB? RUB> <TELL "Der Stahl ist kalt und makellos. Jemand hat ihn sehr sorgfältig abgewischt, vielleicht mehr als einmal." CR>)
          (<VERB? LOOK-UNDER> <TELL "Kabelstränge, alle in Maras kantiger Handschrift beschriftet. Keiner führt zum Komparator." CR>)>>

<ROUTINE PIPES-F ()
    <COND (<VERB? LISTEN> <COND (,COOLING <TELL "Ein gleichmäßiges Gurgeln, während Kühlmittel hindurchfließt." CR>) (T <TELL "Sie ticken und knacken, während sie wärmer werden, ohne dass etwas darin fließt." CR>)>)
          (<VERB? RUB> <COND (,COOLING <TELL "Kalt genug, dass deine Finger schmerzen." CR>) (T <TELL "Warm und immer wärmer." CR>)>)>>

<ROUTINE BAY-F ()
    <COND (<VERB? LISTEN> <PERFORM ,V?LISTEN ,BUS> <RTRUE>)
          (<VERB? RUB> <TELL "Der Kabelkanal ist dort warm, wo das Kabel ihn verlässt, und eine Handbreit entfernt kühl." CR>)>>

<ROUTINE SHIELDING-F ()
    <COND (<VERB? CLIMB-ON> <TELL "Du setzt dich an das von Senn entfernte Ende der Bank. Die Abschirmung verschluckt die leisen Geräusche, die ihr beide macht, und keiner von euch beeilt sich, die Stille zu füllen." CR>)
          (<VERB? RUB> <TELL "Die Abschirmung ist weich und schwer wie eine Bleischürze. Sie dämpft deine Stimme fast vollständig." CR>)
          (<VERB? KNOCK> <TELL "Dein Klopfen macht überhaupt kein Geräusch. Der Raum wurde gebaut, um Signale draußen zu halten – oder drinnen." CR>)>>


<ROUTINE SUGGEST-ACTIONS () <SV-MAIN-CHOICES> <SV-PRESSURE-CHOICES> <VX-ANNEX-CHOICES>>

;"The main route offers the same physical actions as the parser. Movement
  cards only name exits that are currently open."
<ROUTINE SV-MAIN-CHOICES ()
 <COND
  (<EQUAL? ,HERE ,CRADLE>
   <CHOICE "sv.cradle.inspect" "Den Schutzschalter untersuchen" "untersuche schalter" ,CHOICE-INVESTIGATE 80>
   <COND (<NOT ,POWER> <CHOICE "sv.cradle.reset" "Den Schutzschalter zurücksetzen" "drücke schalter" ,CHOICE-PROGRESS 100>)
         (T <CHOICE "sv.cradle.hub" "Zur Wohnsektion gehen" "norden" ,CHOICE-PROGRESS 90> <CHOICE-DETAILS "group" "move">)>)
  (<EQUAL? ,HERE ,HUB>
   <CHOICE "sv.hub.workshop" "Zur Werkzeugwerkstatt gehen" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.hub.galley" "Zur Messe gehen" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.hub.clinic" "Zur Krankenstation gehen" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.hub.cradle" "Zur Schlafkoje gehen" "süden" ,CHOICE-RETURN 60> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.hub.service" "In den Versorgungsgang hinuntersteigen" "unten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.hub.launch" "Zur Startkuppel hinaufsteigen" "oben" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.hub.lattice" "Zum Wärmegitter gehen" "nordosten" ,CHOICE-INTERACT 60> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,WORKSHOP>
   <CHOICE "sv.workshop.protocol" "Die Protokollkarte lesen" "lies protokoll" ,CHOICE-INVESTIGATE 80>
   <COND (<IN? ,WRENCH ,HERE> <CHOICE "sv.workshop.wrench" "Den Drehmomentschlüssel nehmen" "nimm schlüssel" ,CHOICE-PROGRESS 95>)>
   <COND (<IN? ,SPOOL ,HERE> <CHOICE "sv.workshop.spool" "Die Nullspule nehmen" "nimm spule" ,CHOICE-PROGRESS 95>)>
   <CHOICE "sv.workshop.hub" "Zur Wohnsektion zurückgehen" "osten" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,GALLEY>
   <COND (<IN? ,IVO ,HERE>
          <CHOICE "sv.galley.ivo" "Ivo ansehen" "untersuche ivo" ,CHOICE-INVESTIGATE 70>
          <CHOICE "sv.galley.signal" "Ivo nach dem Signal fragen" "frage ivo über signal" ,CHOICE-INTERACT 60>
          <CHOICE "sv.galley.daughter" "Ivo nach Lena fragen" "frage ivo über tochter" ,CHOICE-INTERACT 60>)>
   <COND (<AND ,PROOF <NOT ,CONSENT> <HELD? ,STRIP> <IN? ,IVO ,HERE>>
          <CHOICE "sv.galley.show" "Ivo den gemessenen Zeugenstreifen zeigen" "zeige streifen zu ivo" ,CHOICE-PROGRESS 100>)>
   <CHOICE "sv.galley.hub" "Zur Wohnsektion zurückgehen" "westen" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.galley.records" "Zum physischen Archiv gehen" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.galley.roots" "Zur Wurzelschale gehen" "süden" ,CHOICE-INTERACT 60> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,RECORDS>
   <CHOICE "sv.records.inspect" "Den Spurenrekorder untersuchen" "untersuche rekorder" ,CHOICE-INVESTIGATE 80>
   <COND (<NOT <FSET? ,RECORDER ,OPENBIT>> <CHOICE "sv.records.open" "Den Spurenrekorder öffnen" "öffne rekorder" ,CHOICE-PROGRESS 95>)
         (<IN? ,STRIP ,RECORDER> <CHOICE "sv.records.take" "Den Zeugenstreifen nehmen" "nimm streifen" ,CHOICE-PROGRESS 95>)>
   <CHOICE "sv.records.galley" "Zur Messe zurückgehen" "westen" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.records.obs" "Zum Bohrungsring gehen" "norden" ,CHOICE-INTERACT 60> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,CLINIC>
   <COND (<IN? ,MARA ,HERE>
          <CHOICE "sv.clinic.mara" "Mara ansehen" "untersuche mara" ,CHOICE-INVESTIGATE 70>
          <CHOICE "sv.clinic.signal" "Mara nach dem Signal fragen" "frage mara über signal" ,CHOICE-INTERACT 60>
          <CHOICE "sv.clinic.crew" "Mara nach der Besatzung fragen" "frage mara über besatzung" ,CHOICE-INTERACT 60>)>
   <COND (<IN? ,SHEARS ,HERE> <CHOICE "sv.clinic.shears" "Die Keramikschere nehmen" "nimm schere" ,CHOICE-PROGRESS 95>)>
   <CHOICE "sv.clinic.hub" "Zur Wohnsektion zurückgehen" "süden" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.clinic.lab" "Zum Vergleichslabor gehen" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.clinic.bed" "Zu den Übungskojen gehen" "osten" ,CHOICE-INTERACT 60> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.clinic.ward" "Zur Stationsschleuse gehen" "westen" ,CHOICE-INTERACT 60> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,LAB>
   <CHOICE "sv.lab.inspect" "Den optischen Komparator untersuchen" "untersuche komparator" ,CHOICE-INVESTIGATE 80>
   <COND (<AND <HELD? ,STRIP> <NOT ,PROOF>> <CHOICE "sv.lab.compare" "Den Zeugenstreifen optisch vergleichen" "vergleiche komparator mit streifen" ,CHOICE-PROGRESS 100>)>
   <CHOICE "sv.lab.clinic" "Zur Krankenstation zurückgehen" "süden" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.lab.quarantine" "Zur Quarantäne gehen" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,SERVICE>
   <CHOICE "sv.service.coolant" "Zum Kühlmittelschacht gehen" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.service.relay" "Zum Empfangsrelais gehen" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.service.hub" "Zur Wohnsektion hinaufsteigen" "oben" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.service.anter" "Zum Luftkammervorraum gehen" "norden" ,CHOICE-INTERACT 60> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,COOLANT>
   <CHOICE "sv.coolant.inspect" "Die Kühlmittelpumpe untersuchen" "untersuche pumpe" ,CHOICE-INVESTIGATE 80>
   <COND (<AND <HELD? ,WRENCH> <NOT ,COOLING>> <CHOICE "sv.coolant.repair" "Den Anschluss mit dem Drehmomentschlüssel abdichten" "drehe pumpe mit schlüssel" ,CHOICE-PROGRESS 100>)>
   <CHOICE "sv.coolant.service" "Zum Versorgungsgang zurückgehen" "osten" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,RELAY>
   <CHOICE "sv.relay.inspect" "Die eingehende Leitung untersuchen" "untersuche leitung" ,CHOICE-INVESTIGATE 80>
   <COND (<AND <HELD? ,SPOOL> <NOT ,TERMINATED>> <CHOICE "sv.relay.fit" "Die Nullspule an der Leitung befestigen" "befestige leitung zu spule" ,CHOICE-PROGRESS 100>)>
   <COND (<AND ,TERMINATED <NOT ,ISOLATED> <HELD? ,SHEARS>> <CHOICE "sv.relay.cut" "Die abgeschlossene Leitung mit der Keramikschere durchtrennen" "schneide leitung mit schere" ,CHOICE-PROGRESS 100>)>
   <CHOICE "sv.relay.service" "Zum Versorgungsgang zurückgehen" "westen" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.relay.receiver" "Zum Empfangstresor gehen" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.relay.test" "Zur Rücklauftestkabine gehen" "osten" ,CHOICE-INTERACT 60> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,RECEPTION>
   <CHOICE "sv.receiver.inspect" "Den Signalempfänger untersuchen" "untersuche empfänger" ,CHOICE-INVESTIGATE 80>
   <COND (<AND ,ISOLATED <NOT <FSET? ,RECEIVER ,OPENBIT>>> <CHOICE "sv.receiver.open" "Das stromlose Gehäuse öffnen" "öffne empfänger" ,CHOICE-PROGRESS 95>)>
   <COND (<AND <FSET? ,RECEIVER ,OPENBIT> <IN? ,WAFER ,RECEIVER>>
          <COND (<NOT ,ORIGIN> <CHOICE "sv.receiver.origin" "Den Herkunftsindex auf dem Plättchen prüfen" "untersuche plättchen" ,CHOICE-INVESTIGATE 95>)>
          <CHOICE "sv.receiver.take" "Das Speicherplättchen nehmen" "nimm plättchen" ,CHOICE-PROGRESS 95>)>
   <COND (<AND <HELD? ,WAFER> <NOT ,ORIGIN>> <CHOICE "sv.receiver.held" "Den Herkunftsindex auf dem Plättchen prüfen" "untersuche plättchen" ,CHOICE-INVESTIGATE 95>)>
   <CHOICE "sv.receiver.relay" "Zum Empfangsrelais zurückgehen" "süden" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,QUARANTINE>
   <CHOICE "sv.quarantine.senn" "Senn ansehen" "untersuche senn" ,CHOICE-INVESTIGATE 70>
   <CHOICE "sv.quarantine.signal" "Senn nach dem Signal fragen" "frage senn über signal" ,CHOICE-INTERACT 60>
   <CHOICE "sv.quarantine.daughter" "Senn nach seiner Tochter fragen" "frage senn über tochter" ,CHOICE-INTERACT 70>
   <CHOICE "sv.quarantine.lab" "Zum Labor zurückgehen" "westen" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">
   <COND (<AND ,PROOF ,ISOLATED> <CHOICE "sv.quarantine.core" "Den Kältekern betreten" "norden" ,CHOICE-PROGRESS 90> <CHOICE-DETAILS "group" "move">)>)
  (<EQUAL? ,HERE ,CORE>
   <CHOICE "sv.core.console" "Die Entscheidungskonsole lesen" "untersuche konsole" ,CHOICE-INVESTIGATE 80>
   <CHOICE "sv.core.archive" "Das Kältearchiv untersuchen" "untersuche archiv" ,CHOICE-INVESTIGATE 70>
   <COND (<AND <HELD? ,WAFER> <NOT ,ORIGIN>> <CHOICE "sv.core.origin" "Den Herkunftsindex auf dem Plättchen prüfen" "untersuche plättchen" ,CHOICE-INVESTIGATE 95>)>
   <COND (<AND <HELD? ,WAFER> ,COOLING> <CHOICE "sv.core.store" "Das Plättchen im Kältearchiv verwahren" "stecke plättchen in archiv" ,CHOICE-PROGRESS 95>)>
   <COND (<AND ,PROOF ,ORIGIN ,CONSENT ,ISOLATED ,COOLING ,EVAC <IN? ,WAFER ,COLD-ARCHIVE>>
          <CHOICE "sv.core.preserve" "Die Probe versiegelt bewahren" "bewahre konsole" ,CHOICE-PROGRESS 100>
          <CHOICE "sv.core.erase" "Die Probe unwiderruflich löschen" "lösche konsole" ,CHOICE-PROGRESS 100>)>
   <CHOICE "sv.core.quarantine" "Zur Quarantäne zurückgehen" "süden" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,LAUNCH>
   <CHOICE "sv.launch.inspect" "Die mechanische Rettungsbake untersuchen" "untersuche bake" ,CHOICE-INVESTIGATE 80>
   <COND (<AND ,PROOF ,CONSENT ,ISOLATED ,COOLING <IN? ,WAFER ,COLD-ARCHIVE> <NOT ,EVAC>>
          <CHOICE "sv.launch.arm" "Die Rettungsbake scharfschalten" "drücke bake" ,CHOICE-PROGRESS 100>)>
   <CHOICE "sv.launch.hub" "Zur Wohnsektion hinuntersteigen" "unten" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.launch.wind" "Zum manuellen Signalstand hinaufsteigen" "oben" ,CHOICE-INTERACT 60> <CHOICE-DETAILS "group" "move">)>
 <RFALSE>>

;"The pressure-cut cards expose the physical controls at either end."
<ROUTINE SV-PRESSURE-CHOICES ()
 <COND
  (<EQUAL? ,HERE ,VX-ANTER>
   <CHOICE "sv.pressure.anter.grille" "Am Lüftungsgitter lauschen" "höre lüftungsgitter" ,CHOICE-INVESTIGATE 65>
   <CHOICE "sv.pressure.anter.down" "Zum Manometergang hinuntersteigen" "unten" ,CHOICE-INTERACT 65> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,SV-MANOMETER>
   <CHOICE "sv.pressure.gauge.read" "Das gläserne Messgerät lesen" "lies messgerät" ,CHOICE-INVESTIGATE 90>
   <CHOICE "sv.pressure.gauge.up" "Zum Luftkammervorraum hinaufsteigen" "oben" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.pressure.gauge.west" "Zur Entlastungsnische gehen" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.pressure.gauge.east" "Zur Inspektionskuppel gehen" "osten" ,CHOICE-INTERACT 60> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,SV-BLISTER>
   <CHOICE "sv.pressure.blister.rail" "Den Handlauf berühren" "berühre handlauf" ,CHOICE-INTERACT 70>
   <CHOICE "sv.pressure.blister.west" "Zum Manometergang zurückgehen" "westen" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.pressure.blister.north" "Zur Doppelverglasung gehen" "norden" ,CHOICE-INTERACT 60> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,SV-GLASS>
   <CHOICE "sv.pressure.glass.inspect" "Die Doppelverglasung untersuchen" "untersuche doppelverglasung" ,CHOICE-INVESTIGATE 80>
   <CHOICE "sv.pressure.glass.listen" "An der Doppelverglasung lauschen" "höre doppelverglasung" ,CHOICE-INTERACT 70>
   <CHOICE "sv.pressure.glass.south" "Zur Inspektionskuppel zurückgehen" "süden" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,SV-RELIEF>
   <CHOICE "sv.pressure.relief.inspect" "Den Rücklaufschieber untersuchen" "untersuche rücklaufschieber" ,CHOICE-INVESTIGATE 75>
   <CHOICE "sv.pressure.relief.handle" "Den Umgehungsgriff untersuchen" "untersuche umgehungsgriff" ,CHOICE-INVESTIGATE 75>
   <COND (<NOT ,SV-SHUTTER-CLOSED>
          <CHOICE "sv.pressure.relief.close" "Den Rücklaufschieber schließen" "drücke rücklaufschieber" ,CHOICE-PROGRESS 100>)
         (<NOT ,SV-TREADWAY-OPEN>
          <CHOICE "sv.pressure.relief.open" "Den Rücklaufschieber wieder öffnen" "öffne rücklaufschieber" ,CHOICE-INTERACT 60>)>
   <COND (<AND ,SV-SHUTTER-CLOSED <NOT ,SV-EQUALIZED>>
          <CHOICE "sv.pressure.relief.equalize" "Den Umgehungsgriff ziehen" "ziehe umgehungsgriff" ,CHOICE-PROGRESS 100>)>
   <CHOICE "sv.pressure.relief.north" "Zum Stegabsatz gehen" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.pressure.relief.east" "Zum Manometergang gehen" "osten" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.pressure.relief.down" "Zur Auffanggrube hinuntersteigen" "unten" ,CHOICE-INTERACT 60> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,SV-CATCH>
   <CHOICE "sv.pressure.catch.listen" "An der Messingzunge lauschen" "höre messingzunge" ,CHOICE-INVESTIGATE 80>
   <CHOICE "sv.pressure.catch.up" "Zur Entlastungsnische hinaufsteigen" "oben" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,SV-LANDING>
   <CHOICE "sv.pressure.landing.inspect" "Die Sperrklinke untersuchen" "untersuche sperrklinke" ,CHOICE-INVESTIGATE 80>
   <COND (,SV-TREADWAY-OPEN <CHOICE "sv.pressure.landing.raise" "Den Steg hochklappen" "schließe sperrklinke" ,CHOICE-INTERACT 70>)
         (,SV-EQUALIZED <CHOICE "sv.pressure.landing.lower" "Die Sperrklinke ziehen und den Steg absenken" "ziehe sperrklinke" ,CHOICE-PROGRESS 100>)>
   <CHOICE "sv.pressure.landing.south" "Zur Entlastungsnische zurückgehen" "süden" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">
   <COND (,SV-TREADWAY-OPEN <CHOICE "sv.pressure.landing.north" "Den Membransteg betreten" "norden" ,CHOICE-PROGRESS 90> <CHOICE-DETAILS "group" "move">)>)
  (<EQUAL? ,HERE ,SV-TREADWAY>
   <CHOICE "sv.pressure.treadway.touch" "Die Gummimembran berühren" "berühre gummimembran" ,CHOICE-INVESTIGATE 75>
   <CHOICE "sv.pressure.treadway.listen" "An der Membran lauschen" "höre membran" ,CHOICE-INTERACT 65>
   <CHOICE "sv.pressure.treadway.south" "Zum Stegabsatz zurückgehen" "süden" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.pressure.treadway.north" "Zum Stationsvorraum gehen" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,SV-WARD-LOCK>
   <CHOICE "sv.pressure.ward.contact" "Den Kontaktstreifen lesen" "lies kontaktstreifen" ,CHOICE-INVESTIGATE 85>
   <CHOICE "sv.pressure.ward.inspect" "Die Stationsentriegelung untersuchen" "untersuche stationsentriegelung" ,CHOICE-INVESTIGATE 75>
   <COND (,SV-TREADWAY-OPEN <CHOICE "sv.pressure.ward.raise" "Den Steg hochklappen" "drücke stationsentriegelung" ,CHOICE-INTERACT 70>)
         (,SV-EQUALIZED <CHOICE "sv.pressure.ward.lower" "Den Steg absenken" "öffne stationsentriegelung" ,CHOICE-PROGRESS 90>)>
   <CHOICE "sv.pressure.ward.clinic" "Zur Krankenstation zurückgehen" "osten" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">
   <COND (,SV-TREADWAY-OPEN <CHOICE "sv.pressure.ward.south" "Den Membransteg betreten" "süden" ,CHOICE-PROGRESS 90> <CHOICE-DETAILS "group" "move">)>)>
 <RFALSE>>

;"Auxiliary deck mechanisms and choices."
;"Asterion's auxiliary decks. Their instruments corroborate the existing
  findings without substituting for them or decoding the wafer."
<GLOBAL VX-MIST-CLOSED <>>
<GLOBAL VX-PRESSURE-KNOWN <>>
<GLOBAL VX-READBACK-OPEN <>>
<GLOBAL VX-TALLY-KNOWN <>>
<GLOBAL VX-OPTICAL-PATH <>>
<GLOBAL VX-RETURN-PROVEN <>>
<GLOBAL VX-CLEAN-HOLD <>>
<GLOBAL VX-LADDER-OPEN <>>
<GLOBAL VX-BOUND-PROOF <>>

<ROUTINE VX-CLOSE-MIST ()
 <COND (,VX-MIST-CLOSED <TELL "Der Nebel bleibt im Gehäuse. Die weißen Spitzen sind noch feucht." CR>)
       (T <SETG VX-MIST-CLOSED T> <SCORE-UPD 1>
        <TELL "Du stellst ihn auf SELBSTTEST. Die Tropfen am Boden werden seltener; an der Wurzelschale wirst du das Tropfen aus dem echten Behälter hören können, ohne den umlaufenden Sprühnebel." CR>)>>

<ROUTINE VX-READ-PRESSURE ()
 <COND (,VX-PRESSURE-KNOWN <TELL "Der Streifen hat sich nicht bewegt. Der Druck blieb zwischen denselben beiden Markierungen." CR>)
       (T <SETG VX-PRESSURE-KNOWN T> <SCORE-UPD 1>
        <TELL "Keine interpolierte Kurve: Der Schreibstift hat eine fühlbare Rille hinterlassen. Während der behaupteten Dekompression schwankte der tatsächliche Druck nie stark genug, um eine Dichtung zu verformen. Du kopierst beide Referenzmarken, nicht die Schlussfolgerung, die jemand dazwischen eingefügt hat." CR>)>>

<ROUTINE VX-OPEN-READBACK ()
 <COND (<NOT ,VX-PRESSURE-KNOWN> <TELL "Die Verriegelung kennzeichnet den Durchgang mit NUR GEPRÜFTE REFERENZ. Lies zuerst den Druckzähler; eine Vermutung könnte die falsche Aufzeichnung sichern." CR>)
       (,VX-READBACK-OPEN <TELL "Der Riegel bleibt oben. Der Lesedurchgang ist in beide Richtungen offen." CR>)
       (T <SETG VX-READBACK-OPEN T> <SCORE-UPD 1>
        <TELL "Der Riegel hebt sich in seiner Schwalbenschwanzführung. Durch den freigegebenen Referenzschlitz führt ein schmaler Abkürzungsweg zur Zeitbasis. Es wurde kein Strom eingeschaltet." CR>)>>

<ROUTINE VX-READ-TALLY ()
 <COND (,VX-TALLY-KNOWN <TELL "Es sind weiterhin vier physische Zeugeneinträge, auch wenn du dich an ein fünftes Licht in der Kabine erinnerst." CR>)
       (T <SETG VX-TALLY-KNOWN T> <SCORE-UPD 1>
        <TELL "Jeder Eintrag verbindet ein Datum mit der Sauerstoffmenge, die die schlafende Person tatsächlich verbraucht hat. In einer Zeile steht ein Fleck statt eines Namens, doch die Menge gehört zu denselben vier Kurven. Du lässt den Fleck, wie er ist." CR>)>>

<ROUTINE VX-SHUNT-READBACK ()
 <COND (<NOT ,TERMINATED> <TELL "Am Geflecht siehst du die aktive Rückleitung. Terminiere zuerst die eingehende Leitung im Empfangsrelais. In diesem Zustand lässt sich nichts sicher auslesen." CR>)
       (,VX-OPTICAL-PATH <TELL "Die Ersatzbrücke nimmt weiterhin die Rückleitung auf. Über diesen Weg kann die Probe nicht abgespielt werden." CR>)
       (T <SETG VX-OPTICAL-PATH T> <SCORE-UPD 1>
        <TELL "Das Geflecht ist über die Ersatzbrücke geerdet. Nun erreicht nur ein optisches Verzeichnis die Rücklesenische, nichts Hörbares." CR>)>>

<ROUTINE VX-LOCK-WITNESS ()
 <COND (<NOT ,VX-OPTICAL-PATH> <TELL "Die Rückleitung könnte noch Sprache zur Schale tragen. Erde das Geflecht an der Abschirmbank, bevor du so nah an der Grenze eine Markierung liest." CR>)
       (,VX-RETURN-PROVEN <TELL "Das Licht durchläuft weiterhin zwei getrennte Versätze aus einer einzigen Quelle. Deine Kopie steht auf Papier." CR>)
       (T <SETG VX-RETURN-PROVEN T> <SCORE-UPD 1>
        <TELL "Das Verzeichnis zeigt zuerst das Training, dann die Rekonstruktion und zuletzt die ausgehende Anfrage. Nichts darin wird dadurch weniger menschlich; die Richtung der Übertragung steht lediglich nicht mehr infrage." CR>)>>

<ROUTINE VX-SCREEN-HOLD ()
 <COND (,VX-CLEAN-HOLD <TELL "Die mechanische Anzeige zeigt weiterhin TESTLEITUNG AUSGESCHLOSSEN." CR>)
       (T <SETG VX-CLEAN-HOLD T> <SCORE-UPD 1>
        <TELL "Die Klappe senkt sich aus dem Feld. Frachtschale und Rücklaufkreis sind physisch getrennt. Dort lässt sich eine unbelastete Kopie handhaben, ohne den Versuch zu kreuzen." CR>)>>

<ROUTINE VX-OPEN-LADDER ()
 <COND (,VX-LADDER-OPEN <TELL "Die Klinke sitzt fest. Der Sprossenweg zur Station ist in beide Richtungen sicher." CR>)
       (T <SETG VX-LADDER-OPEN T> <SCORE-UPD 1>
        <TELL "Du ziehst die Klinke über die Federführung, und die Leiter hört auf zu wackeln. Ein Abkürzungsweg zum Wartungsdeck der Garderobe öffnet sich. Die eigentliche Reise zum Kältekern wird dadurch nicht sicherer." CR>)>>

<ROUTINE VX-BIND-PROOF ()
 <COND (<NOT <AND ,VX-PRESSURE-KNOWN ,VX-TALLY-KNOWN ,VX-RETURN-PROVEN ,VX-CLEAN-HOLD>>
        <TELL "Du brauchst die unabhängigen Druck- und Schlafbeobachtungen, das geerdete optische Verzeichnis und eine isolierte Frachtschale. Sonst würde das Versiegeln des Pakets eine Abhängigkeit verbergen." CR>)
       (,VX-BOUND-PROOF <TELL "Die unabhängigen Beobachtungen sind gebunden und können ohne eine abspielbare Probe reisen." CR>)
       (T <SETG VX-BOUND-PROOF T> <SCORE-UPD 1>
        <TELL "Die Presse faltet die Belegblätter um das Verzeichnis. Das Paket nennt jedes Instrument, sodass eine Rettungskraft weder deinem Bericht noch einer Stimme vertrauen muss, um einen Teil davon zu überprüfen." CR>)>>

<ROUTINE VX-GARDEN-CODA ()
 <COND (,VX-BOUND-PROOF
        <TELL "Mara übergibt dem zuständigen Offizier zuerst die gebundenen Druck-, Schlaf- und optischen Aufzeichnungen. Er liest sie, ohne jemanden von euch zu bitten, sich laut zu erinnern. Vor dem Verwahrraum musst du die anderen endlich von nichts mehr allein überzeugen." CR>)>>

<ROUTINE VX-LATTICE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Sie verzeichnet den Wechsel von der warmen Kabine zur kalten Strahlungsabschirmung während der letzten zwanzig Stunden." CR>)
       (<VERB? READ> <TELL "Vier Personen hinterließen fünf getrennte Wärmeabdrücke im zentralen Ring. Einer bewegte sich immer dann, wenn Senn sich bewegte – aber erst, nachdem die Uhren korrigiert worden waren." CR>)>>

<ROUTINE VX-CERAM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Sie wurde aus der Wand gegenüber der Empfangsantenne geschnitten. Ihre raue Fläche soll verräterischen Staub auffangen." CR>)
       (<VERB? RUB> <TELL "Sie erwärmt sich unter deinem Finger und behält den Abdruck drei Herzschläge lang. Auf der Probe aus dem Kinderzimmer wurde kein solcher Abdruck gefunden." CR>)>>

<ROUTINE VX-SPOOLTURN-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Gabel überträgt eine Drehung, ohne ein elektrisches Signal zu erzeugen. Sie wurde an Archivgehäusen verwendet." CR>)
       (<VERB? SPIN> <TELL "Eine rote Lasche bewegt sich lautlos nach oben. Die mechanische Anzeige lässt sich ablesen, ohne die Elektronik zu wecken." CR>)>>

<ROUTINE VX-STENCIL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Sie zeichnet den Umriss eines Handwerkzeugs mit geriffeltem Griff. Darunter liegt das Inventar einer anderen Person." CR>)
       (<VERB? RUB> <TELL "Die untere Markierung wird lesbar: Der alte Schneider wurde durch isolierte Keramik ersetzt, bevor Ivo zum ersten Mal das Relais betreten konnte." CR>)>>

<ROUTINE VX-MASK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Faser ist weder eingerissen noch versengt. Die Manschette wurde hochgerollt, damit sie sich nicht in einem nahen Schalter verfängt." CR>)
       (<VERB? SEARCH> <TELL "Unter beide Umschläge ist ein Arbeitsschild genäht: Kupferkontakt unter Spannung; von der Rücklaufseite isolieren, nicht von der Seite der Ärztin." CR>)>>

<ROUTINE VX-SURVEYOR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Vier kleine Gewichte hielten den Hof waagerecht. Ein fünftes müsste den größten Teil seines Gewichts anderswo abstützen." CR>)
       (<VERB? PUSH> <TELL "Der Balken bleibt waagerecht, während das Gewicht am Anschlag gehalten wird. Die Körpermessungen anderswo ließen den schwerstmöglichen zusätzlichen Passagier nicht aus." CR>)>>

<ROUTINE VX-CLIPJOINT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Backe hält einen gegabelten Draht von jeder Oberfläche fern, die ein Signal aufnehmen könnte." CR>)
       (<VERB? OPEN> <TELL "Ein einzelner alter Kupferdraht klebt an der Unterseite. Ein Stromkreis kann einen Raum elektronisch auslesen, auch wenn er nie dafür gedacht war, dort zu sein." CR>)>>

<ROUTINE VX-TRIM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Streifen misst über die Struktur übertragene Bewegungen der äußeren Station, keine Stimme aus einem Empfänger." CR>)
       (<VERB? READ> <TELL "Ein Impuls hielt einen Bolzen noch lange nach dem aufgezeichneten Vorfall in Bewegung. Die Maschinen bewahrten die Ereignisse, während die Erinnerung sie zu einer Geschichte verband." CR>)>>

<ROUTINE VX-ROOTS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Wurzelhärchen sind echt und ungewöhnlich blass, weil die Lampen zum Stromsparen gedimmt wurden." CR>)
       (<VERB? RUB> <TELL "Die gleichbleibende Berührung fühlt sich weiterhin kalt an, auch wenn du dich an eine Hand erinnerst, die warm wurde. Wenigstens eine Art von Beweis lässt sich wiederholen." CR>)
       (<VERB? LISTEN>
        <COND (,VX-MIST-CLOSED <TELL "Ohne den umlaufenden Sprühnebel fallen einzelne Tropfen abseits des Behälters, wo die feinen Wurzeln hinabreichen." CR>)
              (T <TELL "Durch den umlaufenden Sprühnebel kannst du nicht erkennen, wo ein einzelner Tropfen landet. Am Nebelverteiler gibt es eine Abschaltung." CR>)>)>>

<ROUTINE VX-CRESS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Jeder Versuch zählt sowohl Saatgut als auch Schalen. In der gemessenen Abfolge wird niemand namentlich genannt." CR>)
       (<VERB? READ> <TELL "Zwei Menschen erinnerten sich an dasselbe erste Blatt; einer war damals noch nicht angekommen. Nur die kleine Karte kann es in der Reihenfolge des Saatguts einordnen." CR>)>>

<ROUTINE VX-SLEEVE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Wurzeln und der blühende Zweig gehören nicht zur selben Sorte. Beide behalten nach dem Verbinden ihren lebenden Rand." CR>)
       (<VERB? RUB> <TELL "Die Narbe unter deinem Daumen ist unregelmäßig und hart. Wenn du sie rekonstruierst, erfährst du nichts darüber, warum diese Blüten gewählt wurden." CR>)>>

<ROUTINE VX-MIST-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die sichtbare Klappe lässt Nebel in den Pflanzenbehälter oder hält ihn fern. Dieser Stromkreis ist nicht mit den Lautsprechern verbunden." CR>)
       (<VERB? SPIN>  <VX-CLOSE-MIST>)>>

<ROUTINE VX-FOODTAG-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Siegel weist zwei getrennte Chargen aus: eine alte kalte und einen erwärmten Ersatz." CR>)
       (<VERB? LOOK-BEHIND> <TELL "Unter der Lasche steht eine Notiz von Mara: Den kalten Bestand behalten, bis er zweimal beobachtet wurde – nicht, bis er zu einem Bericht passt." CR>)>>

<ROUTINE VX-TRAY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Sie ist leer, aber nicht sauber. Nach dreimaligem Ausspülen bleibt ein einzelnes durchscheinendes Korn am Boden." CR>)
       (<VERB? OPEN> <TELL "In die Innenseite des Deckels hat jemand vier flache Initialen geritzt. Ein fünfter Strich wurde begonnen und abgebrochen, bevor du erkennen kannst, zu wem er gehört." CR>)>>

<ROUTINE VX-SOIL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Er lässt sich von Hand bewegen, ohne ein Ventil zu öffnen. Das Gefäß daneben zeigt das tatsächliche Wasser, unabhängig vom angezeigten Stand." CR>)
       (<VERB? PUSH> <TELL "Der Stab steigt, während das Wasser sinkt. Jemand hat seine Markierung verkehrt herum angebracht. Du würdest dem Pflanzenabfluss nicht vorwerfen, seine Geschichte zu ändern." CR>)>>

<ROUTINE VX-PERCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Bürste wurde für die Bestäubung von Hand gemacht. Sie hat gerade so viele Borsten verloren, dass sie die inneren Blüten nicht mehr erreicht." CR>)
       (<VERB? RUB> <TELL "Sie biegt sich an deinem Handschuh ungefähr wie ein Finger. Du musst sie nicht für lebendig halten, um sie vorsichtig zu behandeln." CR>)>>

<ROUTINE VX-ANTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Es prüft den Luftstrom, ohne den Einlass zu berühren. Das Grau darauf ist Staub aus dem Wohnbereich, kein Abrieb aus dem Empfänger." CR>)
       (<VERB? SEARCH> <TELL "Am unteren Rand haften überhaupt keine Flusen. Es gab eine Trockenprüfung, als nur die Schächte außerhalb dieses Raums kalt waren." CR>)>>

<ROUTINE VX-SOUND-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Klappe hat keinen Strom und kann sich seit dem Austausch des Lüfters nicht gedreht haben. Ihre eigene Bewegung erklärt das Geräusch nicht, das an ihr vorbeizieht." CR>)
       (<VERB? LISTEN> <TELL "Jedes Mal, wenn der Kühlmittelmotor anspringt, dringt ein Schnarren hindurch. Luft, die sich zwischen Räumen bewegt, ist nicht dasselbe wie ein Gespräch." CR>)>>

<ROUTINE VX-BASTION-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Jede Anzugdüse schließt beim Trennen ihre eigene Dichtung. Die Metallhülse trägt das Datum der letzten Dichtheitsprüfung." CR>)
       (<VERB? MOVE> <TELL "Du löst die Klinke nur bis zum Sicherheitsanschlag. Sie schließt ohne Zischen; deshalb kann die aufgezeichnete Stimme nicht vom Druckverlust des Raums stammen." CR>)>>

<ROUTINE VX-CASE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der freiliegende Rand hat weder eine Rinne noch einen Riss. Das Labor nutzt ihn, um tatsächliche Kompression von der abstrakten Anzeige eines Alarms zu unterscheiden." CR>)
       (<VERB? RUB> <TELL "Ein weicher Ring rollt unter deinem Daumen weg und kehrt zurück. Die tatsächliche Stationsdichtung erholte sich während des Vorfalls genauso." CR>)>>

<ROUTINE VX-COUNTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Seine Gabeln greifen in die Stationswand. Keine Erinnerungsrekonstruktion könnte die Abdrücke unter dem Lesekopf verändern." CR>)
       (<VERB? READ>  <VX-READ-PRESSURE>)>>

<ROUTINE VX-VALVE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Er lässt sich bis zu einer Testkerbe ziehen, aber nicht darüber hinaus. Das zweite Ventil im Kühlmittelschacht ist die aktive Trennstelle." CR>)
       (<VERB? MOVE> <TELL "Die Testzelle zieht saubere Luft. Der Hebel trifft auf eine Markierung mit drei Unterschriften und einem Scherz von Ivo über die vierte." CR>)>>

<ROUTINE VX-BREATH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Auf dem Kunststoffstreifen neben der Maske stehen die Daten von vier Passformprüfungen." CR>)
       (<VERB? RUB> <TELL "Dein Handschuh hinterlässt eine Spur auf dem Streifen. Darunter hat jemand geschrieben, dass Lena die Maske unbequem fand – an einem Datum ohne fünfte Prüfung." CR>)>>

<ROUTINE VX-TRAP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der kleine Riegel schließt über dem Zugangsschlitz. Er schützt die Druckkopie vor versehentlichem Überschreiben, nicht vor jemandem, der sie unbedingt lesen will." CR>)
       (<VERB? PUSH>  <VX-OPEN-READBACK>)>>

<ROUTINE VX-BED-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Routinemerkmal, kein Name, ist wiederholt in den Gurt genäht. Jemand hat das Kissen repariert, ohne es auseinanderzunehmen." CR>)
       (<VERB? LOOK-UNDER> <TELL "Darunter liegt eine ältere Reihe von Nadellöchern. Die Reparatur hat weder die erste Person in der Koje erschaffen noch die letzte bewiesen." CR>)>>

<ROUTINE VX-WRITING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Platte trägt eine tiefe Unterschrift und eine flache Nachzeichnung. Du kannst erkennen, welche tatsächlich daraufgedrückt wurde." CR>)
       (<VERB? READ> <TELL "Die flache Linie sieht für dich wie Lenas Schrift aus. Je länger du das glaubst, desto seltsamer ist es, dass sich kein Original auf der Platte befindet." CR>)>>

<ROUTINE VX-SOUNDCLOTH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Sie dient der Hörprüfung, nicht der Druckmessung. Sie enthält keinen Lautsprecher, obwohl der Stoff um jedes Ohr einen kleinen Hohlraum bildet." CR>)
       (<VERB? LISTEN> <TELL "Du hörst deinen eigenen warmen Atem aussetzen und wieder einsetzen. Durch den Stoff könnte das leicht wie jemand klingen, der darauf wartet zu sprechen." CR>)>>

<ROUTINE VX-COINS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Klebstoff wurde sorgfältig aufgetragen, damit die zerkratzte Seite lesbar bleibt. In der Mitte hält sie nichts fest." CR>)
       (<VERB? RUB> <TELL "Die Markierung ist zu lang für eine Initiale. Sie entspricht einer Deck- und Schichtnummer: Jemand hielt fest, wann er körperlich hier war." CR>)>>

<ROUTINE VX-MATTRESS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Es zeichnet Schlaf- und Wachphasen im Vergleich zur Druckaufzeichnung auf. Alle vier Ruheblöcke überschneiden sich einmal." CR>)
       (<VERB? READ> <TELL "Du erinnerst dich, während dieser Überschneidung mit Lena wach gewesen zu sein. Das Diagramm beschuldigt niemanden; es zeigt nur wiederholt dieselbe Form." CR>)>>

<ROUTINE VX-MARAWASH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Jedes Viertel wurde für eine andere Hand verwendet. Eine Notiz sagt, dass die leeren nach Gebrauch gefaltet bleiben sollen." CR>)
       (<VERB? OPEN> <TELL "Vier Abdrücke und dein eigener Daumenabdruck über einer Falte. Jemand überprüfte die alte Erinnerung, ein anderes Muster hinterlassen zu haben." CR>)>>

<ROUTINE VX-INSOCK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Klinikbestand, den Mara hereingebracht hat. Die Sockenspitze ragt dort heraus, wo das Bündchen noch nicht trocken ist." CR>)
       (<VERB? RUB> <TELL "Deine Finger passen in die Sockenspitze. Wen auch immer du hier gepflegt zu haben glaubst: Die Socke selbst wurde für beliebige Patienten gemacht." CR>)>>

<ROUTINE VX-OUTLINE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Blatt verwendet Daten, keine Namen. Zeugen bewahrten es außerhalb der Kabine auf, damit eine Beobachtung nicht vom Bericht des Patienten abhing." CR>)
       (<VERB? READ>  <VX-READ-TALLY>)>>

<ROUTINE VX-STUTTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Testleitung sollte nur in eine Richtung übertragen. Hitze hat etwas Lötzinn von der Platte gelöst." CR>)
       (<VERB? RUB> <TELL "Auf dem mit RÜCKLAUF bezeichneten Weg bleibt Wärme zurück. Die Rekonstruktion hatte mindestens eine physische Gelegenheit, zur Übertragung zu werden." CR>)>>

<ROUTINE VX-EDGE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Sie hat eine Vorderseite für das eingeätzte Verzeichnis und eine Rückseite für die Information, die nicht abgespielt werden darf." CR>)
       (<VERB? READ> <TELL "Die eingeätzten Markierungen zeigen zwei Versätze einer einzigen Trainingsphrase, keine zwei getrennten Aufnahmen zweier Menschen." CR>)>>

<ROUTINE VX-DIAL2-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Schraubenantrieb ändert, welche Probe zuerst ankommt; er kann keine Probe hinzufügen, wo keine aufgezeichnet wurde." CR>)
       (<VERB? SPIN> <TELL "Eine kleine mechanische Drehung ordnet eine Antwort um eine Begrüßung herum neu. Man könnte der Antwort leicht eine Bedeutung geben, die man selbst hineingelegt hat." CR>)>>

<ROUTINE VX-TRIAL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Karte besteht aus einem Blatt mit zwei Faltungen. Ein Kind hat einen Pfeil von der Ecke weg gezeichnet." CR>)
       (<VERB? READ> <TELL "Die Anweisung verlangt nach dem dritten Blinken eine ruhige Stimme. Wer sie sprach, wollte keinem Fremden mitteilen, dass eine Hülle versagt hatte." CR>)>>

<ROUTINE VX-POCHE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die kleine Wicklung erkennt Rückläufe; sie erzeugt kein Signal. Einen Notruf würdest du nicht darüber speisen." CR>)
       (<VERB? MOVE> <TELL "Er löst sich bis zum Sicherheitsanschlag. Das gegenüberliegende Licht fällt zweimal ab; ein offener Decoder könnte also noch alte Wiederholungen empfangen." CR>)>>

<ROUTINE VX-MUTE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Ende führt zu einer Ersatzbrücke, nicht zur Stromrückleitung. Das Geflecht wurde gebaut, um ein Gehäuse sicher auszulesen, nicht eine Stimme." CR>)
       (<VERB? MOVE>  <VX-SHUNT-READBACK>)>>

<ROUTINE VX-SHARD-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Streifen enthält Trennmarkierungen, nicht das darin enthaltene Signal. Nur der optische Weg könnte ihn lesen, ohne den Stromkreis zu öffnen." CR>)
       (<VERB? READ>  <VX-LOCK-WITNESS>)>>

<ROUTINE VX-MEMENTO-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Darin gibt es nichts abzuspielen. Die Nummerierung gab jeder schlichten Beschreibung eine eigene Identität auf Papier." CR>)
       (<VERB? OPEN> <TELL "Eine Notiz in Senns Handschrift lautet weder Maschinenaufzeichnung noch Patientenstimme, sondern „Was ich am meisten hören wollte“. Der obere Teil der Seite wurde abgeschnitten." CR>)>>

<ROUTINE VX-WIND-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Dies ist eine physische Signalflagge für ein Rettungsschiff. Sie kann keine Impulse im selben Frequenzband wie der Monitor senden." CR>)
       (<VERB? RUB> <TELL "Das Band ist kalt und unbeschriftet. Ein geknoteter Teil wird durch eine Linse sichtbar sein, ohne dass irgendeine Elektronik erraten muss, was es sagte." CR>)>>

<ROUTINE VX-CRANK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Sie bringt eine Sicherheitsflagge mechanisch in den Strahl. Sie ersetzt nicht das Drücken der eigentlichen Rettungsbake in der Kuppel." CR>)
       (<VERB? SPIN> <TELL "Das abgesenkte Blatt öffnet einen weißen Sektor im Sichtfeld. Wer die Station erreicht, sieht eine klare Fläche, bevor ein Signal erscheint." CR>)>>

<ROUTINE VX-CARGO-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Sattel kann ein versiegeltes Archiv halten, ohne es zu öffnen. Er enthält keine Induktionsspule." CR>)
       (<VERB? MOVE> <TELL "Er gleitet in eine geschützte Nut. Das Archiv könnte als materieller Beweis reisen, ohne je einen Ton zu erzeugen." CR>)>>

<ROUTINE VX-LATCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Klappe schützt den unbelasteten Frachtraum vor Signalen aus dem Testkreis. Eine mechanische Anzeige zeigt, welche Seite isoliert ist." CR>)
       (<VERB? CLOSE>  <VX-SCREEN-HOLD>)>>

<ROUTINE VX-FLAG-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die erste Zeile enthält einfache Anweisungen zur Annahme versiegelter Fracht. Sie beschreibt nicht, was man zu hören erwarten soll." CR>)
       (<VERB? READ> <TELL "Eine zweite Zeile bittet den Verwahrungsoffizier, die Ärztin zu kontaktieren, bevor die Besatzung ihre Geschichte laut erzählen soll." CR>)>>

<ROUTINE VX-LIBRAR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Zange stanzt eine Zeile in den Frachtanhänger. Für gewöhnliche Briefe wurde sie auf der Station nicht verwendet." CR>)
       (<VERB? PUSH> <TELL "Der unbelastete Anhänger kommt datiert und bis auf eine Anweisung leer heraus: NICHT ABSPIELEN. Sie könnte auch an einem Morgen gelten, an dem du dich anders erinnerst." CR>)>>

<ROUTINE VX-RISER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Klinke gibt eine rein mechanische Abkürzung von der Leiter zur medizinischen Seite frei. Sie öffnet nicht die Verriegelung des Kältekerns." CR>)
       (<VERB? MOVE>  <VX-OPEN-LADDER>)>>

<ROUTINE VX-VEST-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Sie hat vier Löcher für Unterschriften. Daneben steht: Fracht persönlich entgegengenommen." CR>)
       (<VERB? READ> <TELL "Die freie Zeile ist weder ein Platz für eine Person noch eine Aufforderung zu raten. Was immer du sendest, darf hinübergelangen, ohne dass jemand es lebendig nennen muss." CR>)>>

<ROUTINE VX-OBS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Dieses Instrument zeichnete die Wärme der Struktur vor dem zurückkehrenden Signal auf. Es hat überhaupt keinen elektrischen Abnehmer." CR>)
       (<VERB? SEARCH> <TELL "Sein Diagramm zeigt vier periodische Wärmequellen und einen fünften, sehr gleichmäßigen Bereich, der erst nach der Verarbeitung erscheint. Der gleichmäßige Bereich ist kein Körper." CR>)>>

<ROUTINE VX-NUMBERS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Verzeichnis ordnet Veränderungen Nummern zu und beschreibt sie getrennt von Behauptungen über Verluste." CR>)
       (<VERB? READ> <TELL "Die Seite mit der fünften Nummer gehört zu einem wiederhergestellten Stimmtest. Sie belegt weder ein lebendes Besatzungsmitglied noch dessen Abwesenheit." CR>)>>

<ROUTINE VX-SILVER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die belichtete Seite ist schwarz bis auf eine tiefe blasse Linie. In den wiederholten Punkten, wo ein Schatten sein sollte, lässt sich leicht ein weiterer Körper erkennen." CR>)
       (<VERB? RUB> <TELL "Das Punktmuster verwischt unter deinem Handschuh. Diese Spuren kamen nach der Entwicklung hinzu. Die vier stehenden Markierungen darunter bleiben deutlich." CR>)>>

<ROUTINE VX-STILE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Stift misst die Öffnung für ein kaltes Paket. Bliebe sie ganz geöffnet, ließe sie noch immer zu viel Wärme hinein." CR>)
       (<VERB? PUSH> <TELL "Die Klinke hält am alten Stift an. Der freiliegende Strahl kreuzt niemals die Position des Pakets." CR>)>>

<ROUTINE VX-ASH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Behälter enthält Papier, keine Bauteile. Du kannst Beweisaufzeichnungen lesen, ohne das Instrument zu benutzen, auf das sie sich beziehen." CR>)
       (<VERB? OPEN> <TELL "Auf dem obersten Blatt steht, dass das Archiv Leiden enthalten könnte; nicht, dass es der Bequemlichkeit halber abgespielt werden darf." CR>)>>

<ROUTINE VX-SHUTTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Dieser Stift nimmt einen Abrieb von einer passiven Oberfläche. Er kann den optischen Lesekopf nicht dazu bringen, ein Signal zu übertragen." CR>)
       (<VERB? PUSH> <TELL "Der Stift drückt eine dünne graue Linie in den Träger. Jemand kann einen Bericht in Händen halten, ohne die Maschine zu halten, in der es geschah." CR>)>>

<ROUTINE VX-GUARD-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Kratzer markiert, wie ein versiegelter Gegenstand auszurichten ist. Jeder Beobachter kann denselben Kratzer mit der Hand prüfen." CR>)
       (<VERB? RUB> <TELL "Unter dem Staub liegen eine Rille und vier kurze Markierungen. Jemand wollte, dass die Ablesung gemeinsam erfolgt, statt nur wiederholt zu werden." CR>)>>

<ROUTINE VX-TRANSFER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Sie schließt einen Papierbeweis um die Belegblätter. Die Presse berührt kein Speicherplättchen. Was in diesem Paket überdauert, muss nicht abspielbar sein." CR>)
       (<VERB? PUSH>  <VX-BIND-PROOF>)>>

<ROUTINE VX-ANNEX-CHOICES ()
 <COND
 (<EQUAL? ,HERE ,VX-LATTICE>
  <CHOICE "silent-vector.annex.lattice.examine" "Die Verbindungskarte ansehen" "untersuche verbindungskarte" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.lattice.act" "Die Verbindungskarte lesen" "lies verbindungskarte" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.lattice.sw" "Weiter: Wohnsektion" "südwesten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.lattice.east" "Weiter: Keramikhof" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.lattice.south" "Weiter: Schalterraum" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-CERAM>
  <CHOICE "silent-vector.annex.ceram.examine" "Die Keramikprobe ansehen" "untersuche probe" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.ceram.act" "Die Keramikprobe berühren" "berühre probe" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.ceram.west" "Weiter: Wärmegitter" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.ceram.north" "Weiter: Vorrichtungsboden" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SPOOLTURN>
  <CHOICE "silent-vector.annex.spoolturn.examine" "Die Einstellgabel ansehen" "untersuche einstellgabel" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.spoolturn.act" "Die Einstellgabel drehen" "drehe einstellgabel" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.spoolturn.south" "Weiter: Keramikhof" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.spoolturn.west" "Weiter: Werkzeugprüfung" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.spoolturn.north" "Weiter: Wurzelschale" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-STENCIL>
  <CHOICE "silent-vector.annex.stencil.examine" "Die Prüfschablone ansehen" "untersuche prüfschablone" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.stencil.act" "Die Prüfschablone abtasten" "berühre prüfschablone" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.stencil.east" "Weiter: Vorrichtungsboden" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.stencil.west" "Weiter: Schalterraum" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.stencil.south" "Weiter: Ernteprotokoll" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-MASK>
  <CHOICE "silent-vector.annex.mask.examine" "Den orangefarbenen Ärmel ansehen" "untersuche ärmel" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.mask.act" "Den orangefarbenen Ärmel durchsuchen" "durchsuche ärmel" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.mask.east" "Weiter: Werkzeugprüfung" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mask.south" "Weiter: Waagenbucht" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mask.north" "Weiter: Wärmegitter" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SURVEYOR>
  <CHOICE "silent-vector.annex.surveyor.examine" "Das Waagengewicht ansehen" "untersuche waagengewicht" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.surveyor.act" "Das Waagengewicht drücken" "drücke waagengewicht" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.surveyor.north" "Weiter: Schalterraum" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.surveyor.west" "Weiter: Feinmontage" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-CLIPJOINT>
  <CHOICE "silent-vector.annex.clipjoint.examine" "Die Isolierklammer ansehen" "untersuche isolierklammer" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.clipjoint.act" "Die Isolierklammer öffnen" "öffne isolierklammer" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.clipjoint.east" "Weiter: Waagenbucht" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.clipjoint.north" "Weiter: Ankertest" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.clipjoint.west" "Weiter: Luftkammervorraum" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-TRIM>
  <CHOICE "silent-vector.annex.trim.examine" "Den Bewegungszeiger ansehen" "untersuche bewegungszeiger" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.trim.act" "Den Bewegungszeiger lesen" "lies bewegungszeiger" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.trim.south" "Weiter: Feinmontage" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.trim.north" "Weiter: Schreibkabine" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-ROOTS>
  <CHOICE "silent-vector.annex.roots.examine" "Die Wurzelschale ansehen" "untersuche wurzelschale" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.roots.act" "Die Wurzelschale berühren" "berühre wurzelschale" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.roots.north" "Weiter: Messe" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.roots.west" "Weiter: Ernteprotokoll" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.roots.south" "Weiter: Vorrichtungsboden" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-CRESS>
  <CHOICE "silent-vector.annex.cress.examine" "Die Erntekarte ansehen" "untersuche erntekarte" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.cress.act" "Die Erntekarte lesen" "lies erntekarte" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.cress.east" "Weiter: Wurzelschale" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.cress.south" "Weiter: Geschützter Obstgarten" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.cress.north" "Weiter: Werkzeugprüfung" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SLEEVE>
  <CHOICE "silent-vector.annex.sleeve.examine" "Die Veredelungsmanschette ansehen" "untersuche veredelungsmanschette" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.sleeve.act" "Die Veredelungsmanschette abtasten" "berühre veredelungsmanschette" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.sleeve.north" "Weiter: Ernteprotokoll" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.sleeve.east" "Weiter: Nebelverteiler" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-MIST>
  <CHOICE "silent-vector.annex.mist.examine" "Den Nebelregler ansehen" "untersuche nebelregler" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.mist.act" "Den Nebelregler drehen" "drehe nebelregler" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.mist.west" "Weiter: Geschützter Obstgarten" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mist.south" "Weiter: Trockener Saatguttresor" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mist.east" "Weiter: Pflanzenabfluss" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-FOODTAG>
  <CHOICE "silent-vector.annex.foodtag.examine" "Das Saatgutsiegel ansehen" "untersuche saatgutsiegel" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.foodtag.act" "Hinter das Saatgutsiegel schauen" "schau hinter saatgutsiegel" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.foodtag.north" "Weiter: Nebelverteiler" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.foodtag.east" "Weiter: Essbank" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-TRAY>
  <CHOICE "silent-vector.annex.tray.examine" "Die Reisdose ansehen" "untersuche reisdose" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.tray.act" "Die Reisdose öffnen" "öffne reisdose" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.tray.west" "Weiter: Trockener Saatguttresor" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.tray.north" "Weiter: Pflanzenabfluss" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.tray.east" "Weiter: Bohrungsring" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SOIL>
  <CHOICE "silent-vector.annex.soil.examine" "Den Schwimmerstab ansehen" "untersuche schwimmerstab" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.soil.act" "Den Schwimmerstab drücken" "drücke schwimmerstab" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.soil.south" "Weiter: Essbank" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.soil.east" "Weiter: Bestäubungsbank" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.soil.west" "Weiter: Nebelverteiler" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-PERCH>
  <CHOICE "silent-vector.annex.perch.examine" "Die kleine Bürste ansehen" "untersuche bürste" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.perch.act" "Die kleine Bürste berühren" "berühre bürste" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.perch.west" "Weiter: Pflanzenabfluss" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.perch.east" "Weiter: Stromloser Schacht" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.perch.north" "Weiter: Erste Übungskoje" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-ANTER>
  <CHOICE "silent-vector.annex.anter.examine" "Das Flusenpolster ansehen" "untersuche flusenpolster" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.anter.act" "Das Flusenpolster durchsuchen" "durchsuche flusenpolster" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.anter.south" "Weiter: Versorgungsgang" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.anter.north" "Weiter: Stromloser Schacht" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.anter.east" "Weiter: Feinmontage" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.anter.west" "Weiter: Anzugwartung" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SOUND>
  <CHOICE "silent-vector.annex.sound.examine" "Die stromlose Klappe ansehen" "untersuche klappe" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.sound.act" "An der stromlosen Klappe lauschen" "höre klappe" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.sound.south" "Weiter: Luftkammervorraum" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.sound.east" "Weiter: Anzugwartung" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.sound.west" "Weiter: Bestäubungsbank" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-BASTION>
  <CHOICE "silent-vector.annex.bastion.examine" "Die Versorgungsdüse ansehen" "untersuche versorgungsdüse" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.bastion.act" "Die Versorgungsdüse ziehen" "ziehe versorgungsdüse" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.bastion.west" "Weiter: Stromloser Schacht" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.bastion.north" "Weiter: Dichtungslabor" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.bastion.east" "Weiter: Luftkammervorraum" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-CASE>
  <CHOICE "silent-vector.annex.case.examine" "Die Referenzdichtung ansehen" "untersuche dichtung" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.case.act" "Die Referenzdichtung berühren" "berühre dichtung" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.case.south" "Weiter: Anzugwartung" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.case.west" "Weiter: Druckrekorder" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.case.east" "Weiter: Trockenverteiler" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-COUNTER>
  <CHOICE "silent-vector.annex.counter.examine" "Den mechanischen Zähler ansehen" "untersuche zähler" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.counter.act" "Den mechanischen Zähler lesen" "lies zähler" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.counter.east" "Weiter: Dichtungslabor" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.counter.north" "Weiter: Trockenverteiler" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.counter.west" "Weiter: Rücklauftestkabine" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-VALVE>
  <CHOICE "silent-vector.annex.valve.examine" "Den Ablasshebel ansehen" "untersuche ablasshebel" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.valve.act" "Den Ablasshebel ziehen" "ziehe ablasshebel" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.valve.south" "Weiter: Druckrekorder" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.valve.east" "Weiter: Maskenregal" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.valve.west" "Weiter: Dichtungslabor" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-BREATH>
  <CHOICE "silent-vector.annex.breath.examine" "Die Atemmaske ansehen" "untersuche atemmaske" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.breath.act" "Die Atemmaske abtasten" "berühre atemmaske" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.breath.west" "Weiter: Trockenverteiler" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.breath.east" "Weiter: Drucklukenstufe" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.breath.north" "Weiter: Medizinische Vorbereitung" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-TRAP>
  <CHOICE "silent-vector.annex.trap.examine" "Den Verriegelungsriegel ansehen" "untersuche verriegelungsriegel" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.trap.act" "Den Verriegelungsriegel drücken" "drücke verriegelungsriegel" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.trap.west" "Weiter: Maskenregal" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (,VX-READBACK-OPEN <CHOICE "silent-vector.annex.trap.north" "Weiter: Zeitbasis" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>)
 (<EQUAL? ,HERE ,VX-BED>
  <CHOICE "silent-vector.annex.bed.examine" "Den festgenähten Streifen ansehen" "untersuche festgenähter streifen" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.bed.act" "Unter den festgenähten Streifen schauen" "schau unter festgenähter streifen" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.bed.west" "Weiter: Krankenstation" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.bed.east" "Weiter: Schreibkabine" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.bed.south" "Weiter: Bestäubungsbank" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.bed.north" "Weiter: Schlafprotokollraum" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-WRITING>
  <CHOICE "silent-vector.annex.writing.examine" "Die Unterschriftenplatte ansehen" "untersuche unterschriftenplatte" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.writing.act" "Die Unterschriftenplatte lesen" "lies unterschriftenplatte" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.writing.west" "Weiter: Erste Übungskoje" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.writing.north" "Weiter: Gepolsterter Schrank" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.writing.south" "Weiter: Ankertest" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.writing.east" "Weiter: Verlustverzeichnis" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SOUNDCLOTH>
  <CHOICE "silent-vector.annex.soundcloth.examine" "Die gepolsterte Haube ansehen" "untersuche haube" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.soundcloth.act" "An der gepolsterten Haube lauschen" "höre haube" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.soundcloth.south" "Weiter: Schreibkabine" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.soundcloth.east" "Weiter: Sammlerwand" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-COINS>
  <CHOICE "silent-vector.annex.coins.examine" "Die zerkratzte Münze ansehen" "untersuche münze" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.coins.act" "Die zerkratzte Münze abtasten" "berühre münze" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.coins.west" "Weiter: Gepolsterter Schrank" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.coins.south" "Weiter: Schlafprotokollraum" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.coins.east" "Weiter: Rücklesenische" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-MATTRESS>
  <CHOICE "silent-vector.annex.mattress.examine" "Das Schlafprotokoll ansehen" "untersuche schlafprotokoll" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.mattress.act" "Das Schlafprotokoll lesen" "lies schlafprotokoll" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.mattress.north" "Weiter: Sammlerwand" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mattress.east" "Weiter: Medizinische Vorbereitung" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mattress.south" "Weiter: Erste Übungskoje" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-MARAWASH>
  <CHOICE "silent-vector.annex.marawash.examine" "Die datierte Löschunterlage ansehen" "untersuche löschunterlage" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.marawash.act" "Die datierte Löschunterlage öffnen" "öffne löschunterlage" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.marawash.west" "Weiter: Schlafprotokollraum" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.marawash.north" "Weiter: Unter der Station" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.marawash.south" "Weiter: Maskenregal" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-INSOCK>
  <CHOICE "silent-vector.annex.insock.examine" "Die Patientensocke ansehen" "untersuche patientensocke" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.insock.act" "Die Patientensocke berühren" "berühre patientensocke" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.insock.south" "Weiter: Medizinische Vorbereitung" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.insock.east" "Weiter: Beobachtungssitz" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-OUTLINE>
  <CHOICE "silent-vector.annex.outline.examine" "Das Beobachtungsprotokoll ansehen" "untersuche beobachtungsprotokoll" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.outline.act" "Das Beobachtungsprotokoll lesen" "lies beobachtungsprotokoll" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.outline.west" "Weiter: Unter der Station" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (,VX-LADDER-OPEN <CHOICE "silent-vector.annex.outline.south" "Weiter: Stromlose Leiter" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>)
 (<EQUAL? ,HERE ,VX-STUTTER>
  <CHOICE "silent-vector.annex.stutter.examine" "Die Rücklaufdiode ansehen" "untersuche diode" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.stutter.act" "Die Rücklaufdiode berühren" "berühre diode" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.stutter.west" "Weiter: Empfangsrelais" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.stutter.north" "Weiter: Folienlesegerät" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.stutter.east" "Weiter: Druckrekorder" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-EDGE>
  <CHOICE "silent-vector.annex.edge.examine" "Die Folienkassette ansehen" "untersuche folienkassette" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.edge.act" "Die Folienkassette lesen" "lies folienkassette" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.edge.south" "Weiter: Rücklauftestkabine" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.edge.east" "Weiter: Zeitbasis" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.edge.north" "Weiter: Handsignalgang" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-DIAL2>
  <CHOICE "silent-vector.annex.dial2.examine" "Den Phasenregler ansehen" "untersuche phasenregler" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.dial2.act" "Den Phasenregler drehen" "drehe phasenregler" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.dial2.west" "Weiter: Folienlesegerät" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.dial2.east" "Weiter: Übungszugang" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (,VX-READBACK-OPEN <CHOICE "silent-vector.annex.dial2.south" "Weiter: Drucklukenstufe" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>
  <CHOICE "silent-vector.annex.dial2.north" "Weiter: Abschirmbank" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-TRIAL>
  <CHOICE "silent-vector.annex.trial.examine" "Die klappbare Hinweiskarte ansehen" "untersuche hinweiskarte" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.trial.act" "Die klappbare Hinweiskarte lesen" "lies hinweiskarte" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.trial.west" "Weiter: Zeitbasis" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.trial.south" "Weiter: Abnehmerschublade" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-POCHE>
  <CHOICE "silent-vector.annex.poche.examine" "Den passiven Abnehmer ansehen" "untersuche abnehmer" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.poche.act" "Den passiven Abnehmer ziehen" "ziehe abnehmer" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.poche.north" "Weiter: Übungszugang" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.poche.east" "Weiter: Abschirmbank" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-MUTE>
  <CHOICE "silent-vector.annex.mute.examine" "Das Erdungsgeflecht ansehen" "untersuche erdungsgeflecht" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.mute.act" "Das Erdungsgeflecht ziehen" "ziehe erdungsgeflecht" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.mute.west" "Weiter: Abnehmerschublade" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mute.north" "Weiter: Rücklesenische" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mute.ne" "Weiter: Bohrungsring" "nordosten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.mute.south" "Weiter: Zeitbasis" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SHARD>
  <CHOICE "silent-vector.annex.shard.examine" "Den Rücklesestreifen ansehen" "untersuche rücklesestreifen" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.shard.act" "Den Rücklesestreifen lesen" "lies rücklesestreifen" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.shard.south" "Weiter: Abschirmbank" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.shard.east" "Weiter: Umschlagtest" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.shard.west" "Weiter: Sammlerwand" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.shard.ne" "Weiter: Kapselgestell" "nordosten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-MEMENTO>
  <CHOICE "silent-vector.annex.memento.examine" "Den nummerierten Umschlag ansehen" "untersuche umschlag" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.memento.act" "Den nummerierten Umschlag öffnen" "öffne umschlag" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.memento.west" "Weiter: Rücklesenische" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.memento.south" "Weiter: Passive Beweispresse" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-WIND>
  <CHOICE "silent-vector.annex.wind.examine" "Das Signalband ansehen" "untersuche signalband" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.wind.act" "Das Signalband berühren" "berühre signalband" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.wind.down" "Weiter: Startkuppel" "unten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.wind.north" "Weiter: Signalwinde" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.wind.south" "Weiter: Folienlesegerät" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-CRANK>
  <CHOICE "silent-vector.annex.crank.examine" "Die Handkurbel ansehen" "untersuche handkurbel" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.crank.act" "Die Handkurbel drehen" "drehe handkurbel" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.crank.south" "Weiter: Handsignalgang" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.crank.east" "Weiter: Kapselgestell" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-CARGO>
  <CHOICE "silent-vector.annex.cargo.examine" "Den Haltering ansehen" "untersuche haltering" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.cargo.act" "Den Haltering ziehen" "ziehe haltering" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.cargo.west" "Weiter: Signalwinde" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.cargo.south" "Weiter: Frachtkonsole" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.cargo.sw" "Weiter: Rücklesenische" "südwesten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.cargo.north" "Weiter: Übergabevorraum" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-LATCH>
  <CHOICE "silent-vector.annex.latch.examine" "Die Frachtklappe ansehen" "untersuche frachtklappe" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.latch.act" "Die Frachtklappe schließen" "schliesse frachtklappe" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.latch.north" "Weiter: Kapselgestell" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.latch.east" "Weiter: Nur-Schreiben-Regal" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.latch.south" "Weiter: Isolierlager" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-FLAG>
  <CHOICE "silent-vector.annex.flag.examine" "Die Übergabekarte ansehen" "untersuche übergabekarte" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.flag.act" "Die Übergabekarte lesen" "lies übergabekarte" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.flag.west" "Weiter: Frachtkonsole" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.flag.north" "Weiter: Vorratskennzeichnung" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-LIBRAR>
  <CHOICE "silent-vector.annex.librar.examine" "Die Vorratslochzange ansehen" "untersuche vorratslochzange" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.librar.act" "Die Vorratslochzange drücken" "drücke vorratslochzange" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.librar.south" "Weiter: Nur-Schreiben-Regal" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.librar.east" "Weiter: Stromlose Leiter" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-RISER>
  <CHOICE "silent-vector.annex.riser.examine" "Die Sicherungsklinke ansehen" "untersuche sicherungsklinke" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.riser.act" "Die Sicherungsklinke ziehen" "ziehe sicherungsklinke" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.riser.west" "Weiter: Vorratskennzeichnung" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.riser.south" "Weiter: Übergabevorraum" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (,VX-LADDER-OPEN <CHOICE "silent-vector.annex.riser.north" "Weiter: Beobachtungssitz" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>)
 (<EQUAL? ,HERE ,VX-VEST>
  <CHOICE "silent-vector.annex.vest.examine" "Die Verzeichnisplatte ansehen" "untersuche platte" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.vest.act" "Die Verzeichnisplatte lesen" "lies platte" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.vest.north" "Weiter: Stromlose Leiter" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.vest.south" "Weiter: Kapselgestell" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.vest.east" "Weiter: Passive Beweispresse" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-OBS>
  <CHOICE "silent-vector.annex.obs.examine" "Den Zeugenzylinder ansehen" "untersuche zylinder" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.obs.act" "Den Zeugenzylinder durchsuchen" "durchsuche zylinder" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.obs.south" "Weiter: Physisches Archiv" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.obs.north" "Weiter: Verlustverzeichnis" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.obs.west" "Weiter: Essbank" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.obs.sw" "Weiter: Abschirmbank" "südwesten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.obs.east" "Weiter: Kalibriertor" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-NUMBERS>
  <CHOICE "silent-vector.annex.numbers.examine" "Die Aufnahmeakte ansehen" "untersuche aufnahmeakte" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.numbers.act" "Die Aufnahmeakte lesen" "lies aufnahmeakte" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.numbers.south" "Weiter: Bohrungsring" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.numbers.east" "Weiter: Fotodunkelkammer" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.numbers.west" "Weiter: Schreibkabine" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SILVER>
  <CHOICE "silent-vector.annex.silver.examine" "Den Silberabzug ansehen" "untersuche silberabzug" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.silver.act" "Den Silberabzug abtasten" "berühre silberabzug" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.silver.west" "Weiter: Verlustverzeichnis" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.silver.south" "Weiter: Kalibriertor" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-STILE>
  <CHOICE "silent-vector.annex.stile.examine" "Die Kalibrierklinke ansehen" "untersuche kalibrierklinke" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.stile.act" "Die Kalibrierklinke drücken" "drücke kalibrierklinke" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.stile.north" "Weiter: Fotodunkelkammer" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.stile.east" "Weiter: Isolierlager" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.stile.west" "Weiter: Bohrungsring" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-ASH>
  <CHOICE "silent-vector.annex.ash.examine" "Die isolierte Dose ansehen" "untersuche dose" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.ash.act" "Die isolierte Dose öffnen" "öffne dose" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.ash.west" "Weiter: Kalibriertor" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.ash.south" "Weiter: Protokolldurchgang" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.ash.north" "Weiter: Frachtkonsole" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-SHUTTER>
  <CHOICE "silent-vector.annex.shutter.examine" "Den Schreibstift ansehen" "untersuche schreibstift" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.shutter.act" "Den Schreibstift drücken" "drücke schreibstift" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.shutter.north" "Weiter: Isolierlager" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.shutter.east" "Weiter: Gegenüberliegender Beobachtungsraum" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.shutter.west" "Weiter: Passive Beweispresse" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-GUARD>
  <CHOICE "silent-vector.annex.guard.examine" "Das Beweisregal ansehen" "untersuche beweisregal" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.guard.act" "Das Beweisregal berühren" "berühre beweisregal" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.guard.west" "Weiter: Protokolldurchgang" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.guard.north" "Weiter: Passive Beweispresse" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,VX-TRANSFER>
  <CHOICE "silent-vector.annex.transfer.examine" "Die Paketpresse ansehen" "untersuche paketpresse" ,CHOICE-INVESTIGATE 70>
  <CHOICE "silent-vector.annex.transfer.act" "Die Paketpresse drücken" "drücke paketpresse" ,CHOICE-INTERACT 60>
  <CHOICE "silent-vector.annex.transfer.south" "Weiter: Gegenüberliegender Beobachtungsraum" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.transfer.north" "Weiter: Umschlagtest" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.transfer.west" "Weiter: Übergabevorraum" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "silent-vector.annex.transfer.east" "Weiter: Protokolldurchgang" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>
 <RFALSE>>

;"A disused, isolated test cell lies below the ward, not on a live receive line."

<GLOBAL SV-SHUTTER-CLOSED <>>
<GLOBAL SV-EQUALIZED <>>
<GLOBAL SV-TREADWAY-OPEN <>>

<ROUTINE SV-LOBBY-GRILLE-F ()
 <COND (<VERB? LISTEN> <TELL "Trockene Luft strömt weiter durch das Hauptgitter. Ein dünnerer Ton kommt aus dem Abzweig hinunter zum Manometergang." CR>)
       (<VERB? EXAMINE SEARCH> <TELL "An der Abzweigung weisen feine Staubfahnen in beide Richtungen. Am unteren Kanal steht: DRUCKSCHLEUSE ZUR KRANKENSTATION." CR>)
       (<VERB? RUB> <TELL "An der unteren Kante ist das Metall so kalt, dass es in den Fingern sticht." CR>)>>

<ROUTINE SV-GAUGE-F ()
 <COND (<VERB? EXAMINE READ SEARCH>
        <COND (,SV-EQUALIZED <TELL "Beide Zeiger stehen auf KABINENDRUCK. Sie zittern im gleichen Takt, als wären sie auf dieselbe Scheibe gezeichnet." CR>)
              (,SV-SHUTTER-CLOSED <TELL "KRANKENSTATION steht stabil auf KABINENDRUCK. TESTZELLE zeigt weiter NIEDRIG an. Das bleibt so, bis du bei geschlossenem Rücklauf den Umgehungsgriff ziehst." CR>)
              (T <TELL "KRANKENSTATION zeigt KABINENDRUCK, TESTZELLE zeigt NIEDRIG. Die Anleitung lautet: RÜCKLAUF SCHLIESSEN. UMGEHUNGSGRIFF ZIEHEN. STEG ENTRIEGELN." CR>)>)
       (<VERB? RUB> <TELL "Dein Fingernagel zieht einen sauberen Strich durch den Staub. Die Zeiger bewegen sich nicht." CR>)>>

<ROUTINE SV-HANDRAIL-F ()
 <COND (<VERB? EXAMINE SEARCH> <TELL "Der Lack ist an der Unterseite des Handlaufs abgerieben. Hier hat jemand gewartet und die Finger von unten um die Stange gekrümmt." CR>)
       (<VERB? RUB> <TELL "Du greifst unter den Handlauf. Deine Fingernägel reichen genau bis zu der blanken Stelle." CR>)
       (<VERB? MOVE PUSH> <TELL "Die Halterungen sitzen fest. Der Handlauf gehört nicht zu den Bedienelementen." CR>)>>

<ROUTINE SV-GLAZING-F ()
 <COND (<VERB? EXAMINE SEARCH> <TELL "Zwischen den Scheiben hängt eine Fussel. Wenn du dich bewegst, wandert ihr Schatten. Die Fussel bleibt an Ort und Stelle." CR>)
       (<VERB? LISTEN> <TELL "Du hörst die Rohre hinter deinem Rücken. Durch den luftleeren Zwischenraum dringt kein Laut." CR>)
       (<VERB? OPEN PUSH> <TELL "Keine der Scheiben hat einen Griff. Durch das Fenster kannst du in den Isolierzwischenraum sehen. Einen Durchgang gibt es hier nicht." CR>)
       (<VERB? RUB> <TELL "Mit dem Ärmel wischst du den Beschlag von deinem Atem weg. Die Fussel im versiegelten Zwischenraum bleibt, wo sie war." CR>)>>

<ROUTINE SV-SHUTTER-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <COND (,SV-SHUTTER-CLOSED <TELL "Die blanke Kante des Schiebers sitzt bündig. Über den separaten Umgehungsgriff kannst du Kabinenluft in die geschlossene Testzelle einlassen." CR>)
              (T <TELL "Der Schieber zum trockenen Rücklauf steht offen. An der Kante steht: VOR DEM ZIEHEN DES UMGEHUNGSGRIFFS SCHLIESSEN." CR>)>)
       (<VERB? LISTEN>
        <COND (,SV-SHUTTER-CLOSED <TELL "Am geschlossenen Schieber strömt keine Luft vorbei." CR>)
              (T <TELL "Ein dünner Dauerton. Er läuft durch den Abluftkanal, nicht durch die Krankenstation." CR>)>)
       (<VERB? CLOSE PUSH>
        <COND (,SV-SHUTTER-CLOSED <TELL "Der Schieber sitzt schon ganz in seiner Führung." CR>)
              (T <SETG SV-SHUTTER-CLOSED T> <SCORE-UPD 1> <TELL "Die Kante sitzt bündig. Der dünne Ton verstummt. In die Testzelle strömt noch keine Luft." CR>)>)
       (<VERB? OPEN MOVE>
        <COND (<NOT ,SV-SHUTTER-CLOSED> <TELL "Der Rücklauf ist bereits offen." CR>)
              (,SV-TREADWAY-OPEN <TELL "Solange der Steg heruntergeklappt ist, hält eine mechanische Sperre den Schieber fest. Klapp zuerst den Steg von einem seiner Enden aus wieder hoch." CR>)
              (T <SETG SV-SHUTTER-CLOSED <>> <SETG SV-EQUALIZED <>>
                 <TELL "Der trockene Rücklauf senkt den Druck in der Testzelle wieder. Noch bevor du den Schieber loslässt, setzt der dünne Ton ein." CR>)>)>>

<ROUTINE SV-BYPASS-F ()
 <COND (<VERB? EXAMINE SEARCH> <TELL "Der geriffelte Griff lässt EINE FÜLLUNG KABINENLUFT in die kleine Testzelle. Danach springt er von selbst zurück." CR>)
       (<VERB? MOVE TURN SPIN>
        <COND (<NOT ,SV-SHUTTER-CLOSED> <TELL "Der Griff lässt sich gut einen Zentimeter herausziehen und bleibt dann stehen. Solange der Rücklaufschieber offen ist, kann keine Kabinenluft einströmen." CR>)
              (,SV-EQUALIZED <TELL "Diesmal zischt nichts. Auf beiden Seiten herrscht bereits der gleiche Druck." CR>)
              (T <SETG SV-EQUALIZED T> <SCORE-UPD 1>
                 <TELL "Der Griff schnellt gegen deine Handfläche zurück. Ein Zischen läuft durch das Rohr und verklingt. Irgendwo hinter der Nordwand hebt sich Metall, ohne irgendwo anzuschlagen." CR>)>)
       (<VERB? PUSH> <TELL "Die Feder drückt den Griff bereits nach innen. Hak einen Finger hinter die Rippe und zieh den Griff zu dir." CR>)>>

<ROUTINE SV-TONGUE-F ()
 <COND (<VERB? EXAMINE SEARCH LISTEN>
        <COND (,SV-SHUTTER-CLOSED <TELL "Die Messingzunge liegt still. Du könntest an ihrer Kante eine gerade Linie ziehen." CR>)
              (T <TELL "Die Messingzunge erzeugt den Ton, den du oben am Gitter gehört hast. Du siehst sie am Rücklaufauslass flattern." CR>)>)
       (<VERB? RUB PUSH> <TELL "Durch das feine Gitter vor der Öffnung passt kein Finger. Mit dem Schieber in der Entlastungsnische kannst du das Flattern abstellen." CR>)>>

<ROUTINE SV-LANDING-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Hier lässt sich ein Steg über den Spalt klappen. Die rote Sperrklinke sitzt auf deiner Seite des Rahmens. ">
        <COND (,SV-TREADWAY-OPEN <TELL "Die Platte liegt flach. Dahinter liegt im Norden die Krankenstation.">)
              (T <TELL "Die Platte steht aufrecht und versperrt den Weg nach Norden.">)>
        <TELL " Im Süden liegt die Entlastungsnische." CR> <RTRUE>)>>

<ROUTINE SV-WARD-LOCK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Unter der Krankenstation verläuft ein Kontaktstreifen an der Entriegelung vorbei. Darunter liegt eine Handbreit Wand frei. Die Fläche wurde gescheuert, die Kratzer sind geblieben. Im Osten liegt die Krankenstation. ">
        <COND (,SV-TREADWAY-OPEN <TELL "Der Steg nach Süden liegt flach.">)
              (T <TELL "Der hochgeklappte Steg versperrt den Weg nach Süden.">)>
        <CRLF> <RTRUE>)>>

<ROUTINE SV-PAWL-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <COND (,SV-TREADWAY-OPEN <TELL "Die Klinke hält die Platte unten. Drück die Klinke, um die Platte wieder hochzuklappen." CR>)
              (,SV-EQUALIZED <TELL "Der Druckstift hat sich aus der Sperre gehoben. Du kannst die Klinke ziehen und die Platte absenken." CR>)
              (T <TELL "Ein Druckstift steckt in der Sperre. Solange die Druckanzeigen voneinander abweichen, lässt sich die Klinke nicht ziehen." CR>)>)
       (<VERB? OPEN MOVE>
        <COND (,SV-TREADWAY-OPEN <TELL "Die Platte ist bereits unten." CR>)
              (<NOT ,SV-EQUALIZED> <TELL "Der Druckstift hält fest. Umgehungsgriff und Rücklaufschieber in der Entlastungsnische regeln den Druck darauf." CR>)
              (T <SETG SV-TREADWAY-OPEN T> <SCORE-UPD 1>
                 <TELL "Die Platte klappt unter ihrem eigenen Gewicht herunter. Sie kommt auf den Anschlägen beider Wände zur Ruhe und gibt nicht mehr nach." CR>)>)
       (<VERB? CLOSE PUSH>
        <COND (<NOT ,SV-TREADWAY-OPEN> <TELL "Die Platte steht schon aufrecht." CR>)
              (T <SETG SV-TREADWAY-OPEN <>>
                 <TELL "Das Gegengewicht hebt die Platte an, bis sie oben einrastet. Der Druck bleibt unverändert." CR>)>)>>

<ROUTINE SV-DIAPHRAGM-F ()
 <COND (<VERB? EXAMINE SEARCH> <TELL "Zwei blasse Kreideringe zeigen, wie weit sich das Gummi bei einem Druckunterschied wölbt. Jetzt liegt es schlaff zwischen den Markierungen." CR>)
       (<VERB? LISTEN> <TELL "Ein Absatz hallt auf der Platte nach. Das schlaffe Gummi direkt darunter bleibt still." CR>)
       (<VERB? RUB PUSH> <TELL "Der Handlauf hindert dich daran, mit den Fingern in die Falte zu geraten, wenn sich die Membran bewegt." CR>)>>

<ROUTINE SV-CONTACT-F ()
 <COND (<VERB? EXAMINE READ SEARCH>
        <TELL "Zuerst scheint die gelbe Spur genau so groß wie die Hand, die du zu halten glaubst. Dann siehst du die eingeprägte Breitenangabe daneben: PRÜFKONTAKT, VIER FINGER. Alle vier dunklen Linien enden an denselben flachen Schraubenköpfen." CR>)
       (<VERB? RUB>
        <TELL "Deine Finger sind wärmer als der Streifen. Die vier flachen Abdrücke stammen von Schrauben, nicht von Haut." CR>)
       (<VERB? TAKE> <TELL "Der Streifen ist durch vier Schraubenlöcher bündig befestigt. Du kannst ihn untersuchen, ohne ihn abzuziehen." CR>)>>
