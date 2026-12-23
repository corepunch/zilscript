<SYNTAX TELL OBJECT (FIND ACTORBIT) (IN-ROOM) FROM OBJECT = V-TELL>
<SYNTAX TURN OBJECT = V-SPIN>
<SYNTAX USE OBJECT ON OBJECT = V-APPLY-TOOL>
<SYNTAX USE OBJECT WITH OBJECT = V-APPLY-TOOL>
<SYNONYM USE BENUTZE BENUTZ VERWENDE>
<ROUTINE V-APPLY-TOOL ()
 <COND (<EQUAL? ,PRSI ,PUMP> <PERFORM ,V?TURN ,PUMP ,PRSO>)
       (<EQUAL? ,PRSO ,PUMP> <PERFORM ,V?TURN ,PUMP ,PRSI>)
       (<OR <EQUAL? ,PRSO ,COMPARATOR> <EQUAL? ,PRSI ,COMPARATOR>> <V-COMPARE>)
       (T <TELL "Nenne die Handlung, die du mit dem Werkzeug ausführen möchtest." CR>)>>
<SYNTAX RESET OBJECT = V-RESET-HABITAT>
<SYNTAX SETZ ZURÜCK OBJECT = V-RESET-HABITAT>
<SYNONYM SETZ SETZE>
<SYNONYM ZURÜCK ZURUECK>
<SYNONYM RESET ZURÜCKSETZEN ZURUECKSETZEN>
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

<GLOBAL SCORE-MAX 78>
<GLOBAL RANKINGS
    <LTABLE "Schlafende Besatzung"
         "Stationsmechaniker"
         "Signalanalyse"
         "Zeuge der Kälte"
         "Der stille Vektor">>

<ROUTINE SV-LAB-TOOL-F ()
 <COND (<VERB? EXAMINE FIND TAKE>
        <TELL "Hier liegt nur Werkzeug. Das Messgerät ist der Komparator im Labor nördlich der Krankenstation." CR>)>>

<ROUTINE SV-ROOM-F ()
	<COND (<AND <EQUAL? ,PRSO ,PSEUDO-OBJECT> <VERB? EXAMINE SEARCH>> <V-LOOK> <RTRUE>)>>

<ROUTINE SV-RECEPTION-ROOM-F ()
	<COND (<AND <EQUAL? ,PRSO ,PSEUDO-OBJECT> <VERB? OPEN CLOSE>>
		<TELL "Der Empfangstresor ist der Raum, in dem du stehst. Der Signalempfänger hat ein Gehäuse." CR>)
		(T <SV-ROOM-F>)>>

<ROUTINE RECORDS-LOOK (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Schritte hallen im trockenen Archiv wider.">
		<COND (<FSET? ,RECORDER ,OPENBIT> <TELL " Der Spurenrekorder steht offen neben dem Massenregister.">)
			(T <TELL " Der versiegelte Rekorder vibriert auf seinen Füßen neben dem Massenregister.">)>
		<TELL " Die Messe liegt im Westen." CR> <RTRUE>)>>

<ROUTINE GO ()
	<V-VERSION> <CRLF>
	<SETG COMPACT-ROOM-LISTS T>
	<SETG HERE ,CRADLE>
	<SETG VERBOSE T>
	<SETG LIT T>
	<SETG WINNER ,ADVENTURER>
	<SETG PLAYER ,WINNER>
	<MOVE ,WINNER ,HERE>
	<TELL "Die Besatzungsliste der Asterion nennt vier Namen. Du erinnerst dich an die Hand einer fünften Person. Am Knotenpunkt hinter der versiegelten Tür kannst du nach den anderen sehen." CR CR>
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
<SYNTAX FIT OBJECT AN OBJECT = V-FIT>
<SYNTAX FIT OBJECT IN OBJECT = V-FIT>
<SYNTAX CLOSE OBJECT AN OBJECT = V-FIT>
<SYNTAX PUT OBJECT AN OBJECT = V-FIT>
<SYNONYM CUT SCHNEIDE DURCHTRENNE DURCHTRENN>
<SYNTAX SHOW OBJECT TO OBJECT = V-SHOW>
<SYNTAX SHOW OBJECT AN OBJECT = V-SHOW>
<SYNTAX SHOW OBJECT (FIND ACTORBIT) (IN-ROOM) OBJECT = V-SHOW-TO>
<ROUTINE V-SHOW-TO () <PERFORM ,V?SHOW ,PRSI ,PRSO> <RTRUE>>
<SYNTAX PRESERVE OBJECT = V-PRESERVE>
<SYNTAX ERASE OBJECT = V-ERASE>
<SYNTAX HINT = V-HINT>
<SYNONYM FIT BEFESTIGE MONTIERE INSTALLIERE ANSCHLIESSEN>
<SYNONYM PRESERVE BEWAHRE>
<SYNONYM ERASE LÖSCHE LOESCHE>
<SYNONYM HINT HILFE HINWEIS TIPP TIPPS>

<GLOBAL SV-ECHO <>>
<GLOBAL SV-DISCHARGED <>>

;"The carrier can contradict a reading, never alter the physical foil.
  Isolation before comparison prevents this intrusion altogether."
<ROUTINE I-SV-FIFTH ()
 <DISABLE <INT I-SV-FIFTH>>
 <COND (<OR ,ISOLATED ,RESOLVED> <RFALSE>)>
 <SETG SV-ECHO T>
 <TELL CR "Ein Mädchen flüstert: »Zähl noch mal.« Einen Augenblick lang erinnerst du dich an eine fünfte Linie auf der Folie, sogar an die kleine Kerbe deines Fingernagels daneben." CR>
 <RTRUE>>

<ROUTINE I-SV-DISCHARGE ()
 <DISABLE <INT I-SV-DISCHARGE>>
 <SETG SV-DISCHARGED T>
 <COND (<==? ,HERE ,RELAY ,SERVICE ,RECEPTION>
        <TELL CR "Die Spule knackt ein letztes Mal. Du hörst dich schlucken. Diesmal kommt das Geräusch erst nach der Bewegung." CR>)
       (T <RFALSE>)>>

<SYNTAX LISTEN = V-SV-LISTEN>
<SYNTAX SMELL = V-SV-SMELL>
<ROUTINE V-SV-LISTEN ()
 <COND (<==? ,HERE ,COOLANT> <PERFORM ,V?LISTEN ,PUMP>)
       (<==? ,HERE ,RELAY> <PERFORM ,V?LISTEN ,BUS>)
       (<==? ,HERE ,LAB> <PERFORM ,V?LISTEN ,COMPARATOR>)
       (<==? ,HERE ,CORE> <PERFORM ,V?LISTEN ,COLD-ARCHIVE>)
       (<==? ,HERE ,LAUNCH> <PERFORM ,V?LISTEN ,BEACON>)
       (<IN? ,MARA ,HERE> <PERFORM ,V?LISTEN ,MARA>)
       (<IN? ,IVO ,HERE> <PERFORM ,V?LISTEN ,IVO>)
       (<NOT ,POWER> <TELL "Ein Relais klickt hinter deinem Kopf. Der Schalter antwortet mit einem lauten Klacken." CR>)
       (,ISOLATED <TELL "Lüftung, eine lose Schraube, dein Atem. Niemand atmet für dich zu Ende." CR>)
       (,SV-ECHO <TELL "»Fünf.« Die Stimme ist sich ganz sicher. Das Glas im Labor hat keine Ohren." CR>)
       (T <TELL "Vom Versorgungsgang dringt ein Ton herauf, beinahe ein Wort." CR>)>>

<ROUTINE V-SV-SMELL ()
 <COND (<==? ,HERE ,RELAY> <PERFORM ,V?SMELL ,BUS>)
       (<==? ,HERE ,CLINIC> <TELL "Seife. Darunter der salzige Geruch getrockneten Schweißes am Untersuchungsbett." CR>)
       (<==? ,HERE ,RECORDS> <PERFORM ,V?SMELL ,LEDGER>)
       (<==? ,HERE ,HUB> <PERFORM ,V?SMELL ,COPPER-STRIP>)
       (,COOLING <TELL "Die gekühlte Luft riecht nicht mehr nach verbranntem Zucker." CR>)
       (T <TELL "Warme Isolierung. Aus den Kühlrohren steigt ein Geruch nach verbranntem Zucker." CR>)>>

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
		<TELL " Die Leiter führt hinauf zur Kuppel und hinunter zum Versorgungsgang. Im Westen liegt die Werkzeugwerkstatt, im Osten die Messe. Die Krankenstation liegt im Norden und deine Schlafkoje im Süden." CR>
		<RTRUE>)>>
<ROUTINE CLINIC-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Die Krankenstation riecht nach Seife. Neben einer Untersuchungsliege liegt das Krankenjournal.">
		<COND (<AND <IN? ,SHEARS ,CLINIC> <NOT <FSET? ,SHEARS ,TOUCHBIT>>> <TELL " Unter dem Rand der Liege blitzt etwas Weißes auf.">)>
		<COND (<IN? ,MARA ,CLINIC>
			<COND (,ISOLATED <TELL " Mara zählt ihren Puls am eigenen Handgelenk.">)
				(T <TELL " Mara fragt, ob du etwas gegessen hast.">)>)
			(T <TELL " Mara ist zur Startkuppel gegangen.">)>
		<TELL " Das Labor liegt im Norden und die Wohnsektion im Süden." CR>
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
		<TELL " Der Versorgungsgang liegt im Westen. Im Norden liegt der Empfangstresor mit dem Signalempfänger." CR> <RTRUE>)>>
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
		<TELL " Die Leiter führt hinunter zur Wohnsektion." CR>
		<RTRUE>)>>

<ROUTINE CORE-NORTH ()
	<COND (<AND ,ISOLATED ,PROOF> ,CORE)
		(T <TELL "Die Schleuse zum Kältekern verlangt einen unabhängigen Vergleich und die physische Trennung des Empfangs. Senn berührt das leere Prüffeld und zieht die Hand wieder zurück." CR> <RFALSE>)>>

<ROUTINE WRENCH-F ()
	<COND
		(<VERB? TAKE>
		 <COND (<ITAKE> <TELL "Du nimmst den Drehmomentschlüssel. Sein Vierkant passt an die Kühlmittelpumpe." CR>)> <RTRUE>)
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
	<COND (<VERB? LISTEN> <COND (,SV-DISCHARGED <TELL "Kein Summen mehr. Die letzte Restladung ist fort." CR>)
                (<IN? ,SPOOL ,BUS> <TELL "Ein tiefes, gleichmäßiges Summen, während sie die gespeicherte Ladung der Leitung aufnimmt." CR>) (T <TELL "Nichts. Eine passive Spule enthält nichts, was ein Geräusch machen könnte." CR>)>)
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
		<TELL "EMPFANGSTRENNUNG / KÜHLLAGERUNG. Die Pumpe hat einen Vierkantanschluss. Vor dem Öffnen des Empfängers muss die Leitung getrennt sein. Eine angeschlossene Nullspule fängt die Entladung auf. Nur die Keramikklingen isolieren deine Hände." CR
		      "Für den Vergleich im Labor zählt die Zeugenfolie. Erinnerungen allein sind kein Beweis. Das Plättchen bleibt im Kältearchiv sicher. Die mechanische Bake funktioniert ohne Funk." CR>)>>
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
	<COND (<AND ,SV-ECHO <VERB? READ EXAMINE>>
           <SETG SV-ECHO <>>
           <TELL "Du prüfst beide Ränder mit dem Fingernagel. Keine Kerbe. Vier Spuren, genau wie unter dem optischen Komparator." CR>)
          (<VERB? EXAMINE READ>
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
         <COND (<NOT ,ISOLATED> <ENABLE <QUEUE I-SV-FIFTH 3>>)>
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
		(<VERB? PUT PUT-ON> <V-FIT>)
		(<VERB? CLOSE OPEN> <TELL "Die Leitung hat einen freiliegenden Anschluss; sie ist keine Kiste mit Deckel." CR>)
		(<VERB? CUT>
		<COND (<NOT <EQUAL? ,PRSI ,SHEARS>> <TELL "Nur die Keramikschere verhindert einen leitenden Rückweg. Dieses Werkzeug ist ungeeignet." CR>)
			(<NOT <AND <HELD? ,SHEARS> <ACCESSIBLE? ,SHEARS>>> <TELL "Nimm zuerst die Schere zur Hand." CR>)
			(<NOT ,TERMINATED> <TELL "Die nicht abgefangene Entladung würde durch den Schnitt eintreten. Die Leitung braucht zuerst etwas, das die gespeicherte Energie aufnimmt. Du schneidest nicht." CR>)
			(,ISOLATED <TELL "Die Leitung ist bereits durchtrennt. Ein zweiter Schnitt ist nicht nötig." CR>)
			(T <SETG ISOLATED T> <SCORE-UPD 8>
             <ENABLE <QUEUE I-SV-DISCHARGE 2>> <TELL "Die Keramikklingen treffen aufeinander. Ein blauer Funke läuft in die Spule und erlischt. Das Singen in deinen Zähnen verstummt, dann auch im Empfangstresor. Zum ersten Mal fühlt es sich nicht an, als wäre dein nächster Gedanke schon bekannt. Über die Sprechanlage bittet Mara dich, deinen eigenen Namen zu sagen. Du tust es; dann folgt eine Pause, bevor sie ihren nennt, als würdet ihr beide prüfen, ob die Stille euch wieder gehören kann." CR>)>)>>
<ROUTINE V-FIT ()
	<COND (<NOT <AND <OR <AND <EQUAL? ,PRSO ,SPOOL> <EQUAL? ,PRSI ,BUS>> <AND <EQUAL? ,PRSO ,BUS> <EQUAL? ,PRSI ,SPOOL>>> <EQUAL? ,HERE ,RELAY>>>
		<TELL "Nur die Nullspule passt in die Abschlussbuchse der eingehenden Leitung. Mit dieser Kombination lässt sie sich nicht abschließen." CR>)
		(,TERMINATED <TELL "Die Spule sitzt bereits. Der Abschluss ist intakt." CR>)
		(<NOT <AND <HELD? ,SPOOL> <ACCESSIBLE? ,SPOOL>>> <TELL "Nimm zuerst die Spule zur Hand." CR>)
		(T <MOVE ,SPOOL ,BUS> <FSET ,SPOOL ,NDESCBIT> <SETG TERMINATED T> <SCORE-UPD 5>
		<TELL "Die Spule rastet an der Leitung ein. Ihr Ton wird tiefer. Die Ladung kann jetzt abfließen. Für den Schnitt durch die Leitung brauchst du die Keramikschere.">
		<COND (<IN? ,SHEARS ,CLINIC> <TELL " Die Krankenstation bewahrt das Keramikwerkzeug auf.">)>
		<CRLF>)>>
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
			(<EQUAL? ,PRSI ,TOPIC-CREW ,STRIP>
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
			(<EQUAL? ,PRSI ,TOPIC-CREW ,STRIP>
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
		<TELL "Zwei versenkte Tasten. BEWAHREN verschließt die Probe in einer abgeschirmten, stromlosen Kapsel und evakuiert die lebende Besatzung unter einem Wiedergabeverbot. LÖSCHEN entmagnetisiert die Probe, entfernt die aktive Dekodierkette der Station und evakuiert die Besatzung ohne sie. Wenn du sie bewahrst, verpflichtest du dich zu ihrer sicheren Verwahrung: Rettungskräfte und Forschende werden ihr einziges Exemplar abspielen wollen, und du wirst dich weiter weigern müssen. Eine Löschung vernichtet die Probe und die Möglichkeit zu erforschen, was aus ihr geworden ist. Beide Wege hinterlassen eine physische Warnung. Keiner löscht deine implantierten Erinnerungen." CR CR "Vor der Entscheidung: unabhängiger Vergleich, Prüfung des Herkunftsvermerks auf dem Plättchen, Ivos Einverständnis, Abschirmung des Empfangs, Kühlung, das Plättchen selbst im Archiv und die scharfgeschaltete Rettungsbake. Die Vorbereitungen lassen sich noch ändern. Die linke Taste trägt die Aufschrift BEWAHREN, die rechte LÖSCHEN." CR>)
		(<VERB? PRESERVE> <V-PRESERVE> <RTRUE>)
		(<VERB? ERASE> <V-ERASE> <RTRUE>)
		(<VERB? RUB> <TELL "Die beiden Tasten sind kalt und geriffelt, BEWAHREN links, LÖSCHEN rechts. Sie liegen weit genug auseinander, dass niemand beide versehentlich drücken kann." CR>)
		(<VERB? LISTEN> <TELL "Ein leises elektrisches Surren, gleichmäßig und geduldig. Es wird warten, solange du brauchst." CR>)
		(<VERB? PUSH TURN> <TELL "Die Konsole hat zwei getrennte Tasten, damit niemand versehentlich über das Schicksal der Probe entscheidet." CR>)>>
<ROUTINE DECISION-KEY-F ()
	<COND (<VERB? PUSH>
	       <COND (<EQUAL? ,PRSO ,DECISION-PRESERVE-KEY> <PERFORM ,V?PRESERVE ,CONSOLE>)
	             (T <PERFORM ,V?ERASE ,CONSOLE>)>
	       <RTRUE>)
	      (<VERB? EXAMINE READ> <PERFORM ,V?EXAMINE ,CONSOLE> <RTRUE>)
	      (<VERB? TAKE> <TELL "Beide Tasten sitzen fest in der Konsole." CR>)>>
<ROUTINE READY-TO-END ()
	<COND (<AND <EQUAL? ,HERE ,CORE> <EQUAL? ,PRSO ,WAFER>>
        <TELL "Am Plättchen selbst sitzt kein Schalter. In die Konsole sind zwei Tasten eingelassen. Links steht BEWAHREN, rechts LÖSCHEN." CR> <RFALSE>)
        (<NOT <AND <EQUAL? ,HERE ,CORE> <EQUAL? ,PRSO ,CONSOLE>>>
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
		<FINISH>)>>
<ROUTINE V-ERASE ()
	<COND (<READY-TO-END>
		<SETG RESOLVED T> <SCORE-UPD 10> <REMOVE ,WAFER>
		<MOVE ,IVO ,LAUNCH> <MOVE ,SENN ,LAUNCH>
		<TELL "Du entscheidest dich für die Löschung." CR CR "Die Speicherbereiche zerfallen in einem kalibrierten Feld. Nichts schreit; das Archiv hat keinen Dekoder. Trotzdem wartest du den ganzen Vorgang ab. Die optische Folie zählt weiterhin vier. Im Massenregister stehen weiterhin vier Namen. Keines dieser Beweisstücke wird dadurch zu einer Absolution." CR CR "Es bleibt keine Probe, mit der ein anderes Team rekonstruieren könnte, was daraus geworden ist. Deine Warnung benennt das zurückgekehrte Rettungsexperiment, die erfundene Dekompression und die Trainingsaufzeichnung von Senns Tochter. Sie enthält kein abspielbares Beispiel. Am Treffpunkt zählt Mara vier Pulsschläge. Ivo bittet dich, dich neben ihn zu setzen, weil er sich erinnert, Lena darum gebeten zu haben." CR CR "Senn wird sich der Untersuchung lebend stellen. Ihr alle werdet Aussagen machen, auch dort, wo sie einander widersprechen. In dieser Nacht träumst du, eine Hand zu halten, erwachst mit zwei leeren Händen und lässt Mara eine davon nehmen. Es ist nicht die Hand, an die du dich erinnerst. Sie ist warm." CR CR "ENDE: VIER PULSSCHLÄGE" CR>
		<FINISH>)>>
<ROUTINE DIRECT-HINT ()
	<COND
		(<NOT ,POWER> <TELL "Die Druckanzeige am Schutzschalter zeigt genug Reserven. Seine breite Fläche ist die mechanische Rückstelltaste." CR>)
		(<NOT ,COOLING> <TELL "Die Pumpe steht im Kühlmittelschacht, westlich vom Versorgungsgang unter der Wohnsektion. Der Vierkant am Drehmomentschlüssel aus der Werkstatt passt auf ihren Anschluss." CR>)
		(<NOT ,PROOF> <TELL "Der Rekorder im Archiv enthält eine Zeugenfolie. Der optische Komparator kann ihre Spur sichtbar machen. Er steht im Labor, nördlich der Krankenstation." CR>)
		(<NOT ,CONSENT> <TELL "Ivo zählt in der Messe die Namen. Mit dem gemessenen Zeugenstreifen kann er die Zählung selbst prüfen." CR>)
		(<NOT ,TERMINATED> <TELL "Die Nullspule aus der Werkstatt ist so abgestimmt, dass sie die Ladung der eingehenden Leitung am Relais aufnimmt." CR>)
		(<NOT ,ISOLATED> <TELL "Die Leitung ist abgeschlossen. Die Keramikklingen aus der Krankenstation können sie trennen, ohne die Restladung weiterzuleiten." CR>)
		(<IN? ,WAFER ,RECEIVER> <TELL "Am Empfänger ist die Verriegelung frei. Das Plättchen darin trägt die empfangene Aufzeichnung." CR>)
		(<NOT ,ORIGIN> <TELL "Der Sicherheitsindex am Rand des Plättchens ist eingraviert. Du brauchst kein Abspielgerät, um ihn zu lesen." CR>)
		(<NOT <IN? ,WAFER ,COLD-ARCHIVE>> <TELL "Nördlich der Quarantäne liegt der Kältekern. Das Kältearchiv dort kann das Plättchen ohne Wiedergabe aufnehmen." CR>)
		(<NOT ,EVAC> <TELL "Die Bake in der Startkuppel über der Wohnsektion klappt einen Reflektor aus. Damit findet die Rettung euch, ohne Funk abzuhören." CR>)
		(T <TELL "Die Konsole im Kältekern hält beide Möglichkeiten bereit. Ihre Beschreibung erklärt, was von der Aufzeichnung jeweils übrig bleibt." CR>)>>
<ROUTINE GALLEY-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Über einem festgeschraubten Tisch dreht sich ein Porträt aus Wassertropfen.">
		<COND (,CONSENT <TELL " Ivo tippt einmal für jeden Namen auf den Tisch.">)
			(T <TELL " Ivo zählt immer wieder bis vier.">)>
		<TELL " Die Wohnsektion liegt im Westen, das Archiv im Osten." CR> <RTRUE>)>>
<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
    <TELL "Punktzahl: " N ,SCORE " von " N ,SCORE-MAX " Punkten in " N ,MOVES>
    <COND (<1? ,MOVES> <TELL " Zug.">) (T <TELL " Zügen.">)>
    <CRLF>
    <TELL "Rang: " <GET ,RANKINGS <+ </ ,SCORE 19> 1>> "." CR>
    ,SCORE>
<ROUTINE CRADLE-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Die Schlafkoje bewahrt noch die Wärme deines Rückens.">
		<COND (,POWER <TELL " Der Schutzschalter ist still. Die druckausgeglichene Tür im Norden steht offen.">)
			(T <TELL " Ein trockenes Klicken kommt vom Schutzschalter der Drucktür im Norden. Die Tür ist versiegelt.">)>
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
	<COND (<VERB? LOOK-UNDER>
		<COND (<AND <IN? ,SHEARS ,CLINIC> <NOT <FSET? ,SHEARS ,TOUCHBIT>>> <TELL "Unter dem Rand der Liege glänzt eine Keramikschere." CR>)
			(T <TELL "Unter der Liege liegt nur Staub." CR>)>)
		(<VERB? RUB> <TELL "Das Papierlaken auf dem Bett ist glatt und knitterfrei. Seit es gewechselt wurde, hat hier niemand gelegen." CR>)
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
	<COND (<L? ,HINT-LEVEL 2> <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>
	<COND (<EQUAL? ,HINT-LEVEL 2> <DIRECT-HINT>)
		(<EQUAL? ,HINT-LEVEL 1>
			<COND (<EQUAL? .STAGE 0> <TELL "Ein ausgelöster Schutzschalter bedeutet nicht unbedingt ein defektes Bauteil." CR>)
				(<EQUAL? .STAGE 1> <TELL "Der Kühlungsausfall klingt mechanisch, nicht elektrisch." CR>)
				(<EQUAL? .STAGE 2> <TELL "Finde eine Aufzeichnung, die nicht von der Erinnerung eines Menschen abhängt." CR>)
				(<EQUAL? .STAGE 3> <TELL "Ivo braucht einen Grund, den er überprüfen kann, keine Aufforderung, seine Gefühle abzustellen." CR>)
				(<EQUAL? .STAGE 4> <TELL "Ein Schnitt verändert den Weg gespeicherter Energie. Gib ihr zuerst ein sicheres Ziel." CR>)
				(<EQUAL? .STAGE 5> <TELL "Die Spule nimmt die Restladung auf. Eine Klinge aus Metall könnte sie trotzdem weiterleiten." CR>)
				(<EQUAL? .STAGE 6 7> <TELL "Der physische Inhalt des Empfängers lässt sich untersuchen, ohne ihn abzuspielen." CR>)
				(<EQUAL? .STAGE 8> <TELL "Sichere Verwahrung bedeutet, die physische Probe zu erhalten, ohne ihr jemanden zum Zuhören zu geben." CR>)
				(<EQUAL? .STAGE 9> <TELL "Ein Rettungssignal muss keine Nachricht sein." CR>)
				(T <TELL "Es gibt keinen weiteren mechanischen Trick. Die Konsole im Kältekern wartet auf eine Entscheidung, die nur du treffen kannst." CR>)>)>>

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


<ROUTINE SUGGEST-ACTIONS () <SV-MAIN-CHOICES>>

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
   <CHOICE "sv.hub.launch" "Zur Startkuppel hinaufsteigen" "oben" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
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
   <CHOICE "sv.galley.records" "Zum physischen Archiv gehen" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,RECORDS>
   <CHOICE "sv.records.inspect" "Den Spurenrekorder untersuchen" "untersuche rekorder" ,CHOICE-INVESTIGATE 80>
   <COND (<NOT <FSET? ,RECORDER ,OPENBIT>> <CHOICE "sv.records.open" "Den Spurenrekorder öffnen" "öffne rekorder" ,CHOICE-PROGRESS 95>)
         (<IN? ,STRIP ,RECORDER> <CHOICE "sv.records.take" "Den Zeugenstreifen nehmen" "nimm streifen" ,CHOICE-PROGRESS 95>)>
   <CHOICE "sv.records.galley" "Zur Messe zurückgehen" "westen" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,CLINIC>
   <COND (<IN? ,MARA ,HERE>
          <CHOICE "sv.clinic.mara" "Mara ansehen" "untersuche mara" ,CHOICE-INVESTIGATE 70>
          <CHOICE "sv.clinic.signal" "Mara nach dem Signal fragen" "frage mara über signal" ,CHOICE-INTERACT 60>
          <CHOICE "sv.clinic.crew" "Mara nach der Besatzung fragen" "frage mara über besatzung" ,CHOICE-INTERACT 60>)>
   <COND (<IN? ,SHEARS ,HERE> <CHOICE "sv.clinic.shears" "Die Keramikschere nehmen" "nimm schere" ,CHOICE-PROGRESS 95>)>
   <CHOICE "sv.clinic.hub" "Zur Wohnsektion zurückgehen" "süden" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.clinic.lab" "Zum Vergleichslabor gehen" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,LAB>
   <CHOICE "sv.lab.inspect" "Den optischen Komparator untersuchen" "untersuche komparator" ,CHOICE-INVESTIGATE 80>
   <COND (<AND <HELD? ,STRIP> <NOT ,PROOF>> <CHOICE "sv.lab.compare" "Den Zeugenstreifen optisch vergleichen" "vergleiche komparator mit streifen" ,CHOICE-PROGRESS 100>)>
   <CHOICE "sv.lab.clinic" "Zur Krankenstation zurückgehen" "süden" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.lab.quarantine" "Zur Quarantäne gehen" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,SERVICE>
   <CHOICE "sv.service.coolant" "Zum Kühlmittelschacht gehen" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.service.relay" "Zum Empfangsrelais gehen" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.service.hub" "Zur Wohnsektion hinaufsteigen" "oben" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,COOLANT>
   <CHOICE "sv.coolant.inspect" "Die Kühlmittelpumpe untersuchen" "untersuche pumpe" ,CHOICE-INVESTIGATE 80>
   <COND (<AND <HELD? ,WRENCH> <NOT ,COOLING>> <CHOICE "sv.coolant.repair" "Den Anschluss mit dem Drehmomentschlüssel abdichten" "drehe pumpe mit schlüssel" ,CHOICE-PROGRESS 100>)>
   <CHOICE "sv.coolant.service" "Zum Versorgungsgang zurückgehen" "osten" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,RELAY>
   <CHOICE "sv.relay.inspect" "Die eingehende Leitung untersuchen" "untersuche leitung" ,CHOICE-INVESTIGATE 80>
   <COND (<AND <HELD? ,SPOOL> <NOT ,TERMINATED>> <CHOICE "sv.relay.fit" "Die Nullspule an der Leitung befestigen" "befestige leitung zu spule" ,CHOICE-PROGRESS 100>)>
   <COND (<AND ,TERMINATED <NOT ,ISOLATED> <HELD? ,SHEARS>> <CHOICE "sv.relay.cut" "Die abgeschlossene Leitung mit der Keramikschere durchtrennen" "schneide leitung mit schere" ,CHOICE-PROGRESS 100>)>
   <CHOICE "sv.relay.service" "Zum Versorgungsgang zurückgehen" "westen" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">
   <CHOICE "sv.relay.receiver" "Zum Empfangstresor gehen" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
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
   <CHOICE "sv.launch.hub" "Zur Wohnsektion hinuntersteigen" "unten" ,CHOICE-RETURN 70> <CHOICE-DETAILS "group" "move">)>
 <RFALSE>>
