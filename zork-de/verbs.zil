 			"Generic VERBS file for
			    The ZORK Trilogy
		       started on 7/25/83 by SEM"

^L

"Verb Functions for Game Commands"

;"The verb form that agrees with OBJ, which a reply prints after its name:
  <TELL CTHE ,PRSO <AGREE ,PRSO \" is\" \" are\"> \" closed.\" CR>. A story marks
  a plural noun (\"cobwebs\", \"stairs\") with PLURALBIT; its indefinite
  article is then \"some\"."
<ROUTINE AGREE (OBJ SINGULAR PLURAL)
	 <COND (<FSET? .OBJ ,PLURALBIT> .PLURAL)
	       (T .SINGULAR)>>

<ROUTINE V-VERBOSE ()
	 <SETG VERBOSE T>
	 <SETG SUPER-BRIEF <>>
	 <TELL "Ausführliche Beschreibungen." CR>>

<ROUTINE V-BRIEF ()
	 <SETG VERBOSE <>>
	 <SETG SUPER-BRIEF <>>
	 <TELL "Kurze Beschreibungen." CR>>

<ROUTINE V-SUPER-BRIEF ()
	 <SETG SUPER-BRIEF T>
	 <TELL "Sehr kurze Beschreibungen." CR>>

;"V-DIAGNOSE is in ACTIONS.ZIL"

<ROUTINE V-INVENTORY ()
	 <COND (<FIRST? ,WINNER> <PRINT-CONT ,WINNER>)
	       (T <TELL "Du hast nichts bei dir." CR>)>>

<ROUTINE FINISH ("AUX" WRD)
	 <V-SCORE>
	 <COND (,END-WITHOUT-PROMPT <QUIT>)>
	 <REPEAT ()
		 <CRLF>
		 <TELL
"Möchtest du neu beginnen, einen Spielstand laden oder das Spiel beenden?|
(Gib RESTART, RESTORE oder QUIT ein.):|
>">
		 <READ ,P-INBUF ,P-LEXV>
		 <SET WRD <GET ,P-LEXV 1>>
		 <COND (<EQUAL? .WRD ,W?RESTART>
			<RESTART>
			<TELL "Fehlgeschlagen." CR>)
		       (<EQUAL? .WRD ,W?RESTORE>
			<COND (<RESTORE>
			       <TELL "In Ordnung." CR>)
			      (T
			       <TELL "Fehlgeschlagen." CR>)>)
		       (<EQUAL? .WRD ,W?QUIT ,W?Q>
			<QUIT>)>>>

<ROUTINE V-QUIT ("AUX" SCOR)
	 <V-SCORE>
	 <TELL 
"Möchtest du das Spiel beenden? (Ja/Nein): ">
	 <COND (<YES?>
		<QUIT>)
	       (ELSE <TELL "In Ordnung." CR>)>>

<ROUTINE V-RESTART ()
	 <V-SCORE T>
	 <TELL "Möchtest du neu beginnen? (Ja/Nein): ">
	 <COND (<YES?>
		<TELL "Neustart." CR>
		<RESTART>
		<TELL "Fehlgeschlagen." CR>)>>

<ROUTINE V-RESTORE ()
	 <COND (<RESTORE>
		<TELL "In Ordnung." CR>
		<V-FIRST-LOOK>)
	       (T
		<TELL "Fehlgeschlagen." CR>)>>

<ROUTINE V-SAVE ()
	 <COND (<SAVE>
	        <TELL "In Ordnung." CR>)
	       (T
		<TELL "Fehlgeschlagen." CR>)>>

;"V-SCORE is in ACTIONS.ZIL"

<ROUTINE V-SCRIPT ()
	<PUT 0 8 <BOR <GET 0 8> 1>>
	<TELL "Hier beginnt die Aufzeichnung des Spiels mit" CR>
	<V-VERSION>
	<RTRUE>>

<ROUTINE V-UNSCRIPT ()
	<TELL "Hier endet die Aufzeichnung des Spiels mit" CR>
	<V-VERSION>
	<PUT 0 8 <BAND <GET 0 8> -2>>
	<RTRUE>>

<ROUTINE V-VERSION ("AUX" (CNT 17))
	<TELL "ZORK I: The Great Underground Empire|
Interaktive Fiktion von Infocom – ein Fantasyabenteuer|
Copyright (c) 1981, 1982, 1983, 1984, 1985, 1986">
	<TELL " Infocom, Inc. Alle Rechte vorbehalten." CR>
	<TELL "ZORK ist eine eingetragene Marke von Infocom, Inc.|
Ausgabe ">
	<PRINTN <BAND <GET 0 1> *3777*>>
	<TELL " / Seriennummer ">
	<REPEAT ()
		<COND (<G? <SET CNT <+ .CNT 1>> 23>
		       <RETURN>)
		      (T
		       <PRINTC <GETB 0 .CNT>>)>>
	<CRLF>>

<ROUTINE V-VERIFY ()
	 <TELL "Datenträger wird überprüft ..." CR>
	 <COND (<VERIFY>
		<TELL "Der Datenträger ist in Ordnung." CR>)
	       (T
		<TELL CR "** Datenträgerfehler **" CR>)>>

<ROUTINE V-RANDOM ()
	 <COND (<NOT <EQUAL? ,PRSO ,INTNUM>>
		<TELL "Ungültiger Aufruf von #RND." CR>)
	       (T
		<RANDOM <- 0 ,P-NUMBER>>
		<RTRUE>)>>

^L

"Real Verb Functions"

<ROUTINE V-ANSWER ()
	 <TELL "Niemand scheint auf deine Antwort zu warten." CR>
	 <SETG P-CONT <>>
	 <SETG QUOTE-FLAG <>>
	 <RTRUE>>

<ROUTINE PRE-BOARD ("AUX" AV)
	 <SET AV <LOC ,WINNER>>
	 <COND (<FSET? ,PRSO ,VEHBIT>
		<COND (<NOT <IN? ,PRSO ,HERE>>
		       <TELL
"Zum Einsteigen muss es am Boden sein: " D ,PRSO "." CR>)
		      (<FSET? .AV ,VEHBIT>
		       <TELL "Du befindest dich bereits hier: " D .AV "!" CR>)
		      (T
		       <RFALSE>)>)
	       ;"Boarding a liquid means getting into it."
	       (<FSET? ,PRSO ,DRINKBIT>
		<PERFORM ,V?SWIM ,PRSO>
		<RTRUE>)
	       (T
		<TELL
"Wie willst du hier einsteigen: " D ,PRSO "?" CR>)>
	 <RFATAL>>

<ROUTINE V-BOARD ("AUX" AV)
	 <TELL "Du befindest dich jetzt hier: " D ,PRSO "." CR>
	 <MOVE ,WINNER ,PRSO>
	 <APPLY <GETP ,PRSO ,P?ACTION> ,M-ENTER>
	 <RTRUE>>

<ROUTINE V-CLIMB-DOWN () <V-CLIMB-UP ,P?DOWN ,PRSO>>

<ROUTINE V-CLIMB-FOO ()
	 <V-CLIMB-UP ,P?UP ,PRSO>>

<ROUTINE V-CLIMB-ON ()
	 <COND (<FSET? ,PRSO ,VEHBIT>
		<PERFORM ,V?BOARD ,PRSO>
		<RTRUE>)
	       (T
		<TELL "Dort kannst du nicht hinaufklettern: " D ,PRSO "." CR>)>>

<ROUTINE V-CLIMB-UP ("OPTIONAL" (DIR ,P?UP) (OBJ <>) "AUX" X TX)
	 <COND (<AND .OBJ <NOT <EQUAL? ,PRSO ,ROOMS>>>
		<SET OBJ ,PRSO>)>
	 <COND (<SET TX <GETPT ,HERE .DIR>>
		<COND (.OBJ
		       <SET X <PTSIZE .TX>>
		       <COND (<OR <EQUAL? .X ,NEXIT>
				  <AND <EQUAL? .X ,CEXIT ,DEXIT ,UEXIT>
				       <NOT <GLOBAL-IN? ,PRSO <GETB .TX 0>>>>>
			      <TELL "Dieser Weg führt nicht " >
			      <COND (<==? .DIR ,P?UP>
				     <TELL "nach oben">)
				    (T <TELL "nach unten">)>
			      <TELL ": " D .OBJ "." CR>
			      <RTRUE>)>)>
		<DO-WALK .DIR>
		<RTRUE>)
	       (<AND .OBJ
		     <ZMEMQ ,W?WALL
			    <SET X <GETPT ,PRSO ,P?SYNONYM>> <PTSIZE .X>>>
		<TELL "An den Wänden hinaufzuklettern hilft nicht." CR>)
	       (<EQUAL? .OBJ <> ,ROOMS>
		<TELL "Dort kannst du nicht entlanggehen." CR>)
	       (T
	        <TELL "Das kannst du nicht tun!" CR>)>>

<ROUTINE V-CLOSE ()
	 <COND (<AND <NOT <FSET? ,PRSO ,CONTBIT>>
		     <NOT <FSET? ,PRSO ,DOORBIT>>>
		<TELL "Wie möchtest du das hier tun: " D ,PRSO "." CR>)
	       (<AND <NOT <FSET? ,PRSO ,SURFACEBIT>>
		     <NOT <EQUAL? <GETP ,PRSO ,P?CAPACITY> 0>>>
		<COND (<FSET? ,PRSO ,OPENBIT>
		       <FCLEAR ,PRSO ,OPENBIT>
		       <TELL "Geschlossen." CR>
		       <COND (<AND ,LIT <NOT <SETG LIT <LIT? ,HERE>>>>
			      <TELL "Jetzt ist es stockdunkel." CR>)>
		       <RTRUE>)
		      (T
	 	       <TELL "Das ist bereits geschlossen." CR>)>)
	       (<FSET? ,PRSO ,DOORBIT>
		<COND (<FSET? ,PRSO ,OPENBIT>
		       <FCLEAR ,PRSO ,OPENBIT>
		       <TELL "Geschlossen: " D ,PRSO "." CR>)
		      (T
	 	       <TELL "Das ist bereits geschlossen." CR>)>)
	       (T
		<TELL "Das kannst du nicht schließen." CR>)>>

<ROUTINE V-COMMAND ()
	 <COND (<FSET? ,PRSO ,ACTORBIT>
		<TELL "Keine Reaktion von: " D ,PRSO "." CR>)
	       (T
		<TELL "Damit kannst du nicht sprechen!" CR>)>>

<ROUTINE V-DISEMBARK ()
	 <COND (<AND <EQUAL? ,PRSO ,ROOMS>
		     <FSET? <LOC ,WINNER> ,VEHBIT>>
		<PERFORM ,V?DISEMBARK <LOC ,WINNER>>
		<RTRUE>)
	       (<NOT <EQUAL? <LOC ,WINNER> ,PRSO>>
		<TELL "Darin bist du nicht!" CR>
		<RFATAL>)
	       (<FSET? ,HERE ,RLANDBIT>
		<TELL "Du stehst wieder auf eigenen Füßen." CR>
		<MOVE ,WINNER ,HERE>)
	       (T
		<TELL
"Dir wird klar, dass es tödlich wäre, hier auszusteigen." CR>
		<RFATAL>)>>

<ROUTINE V-DISENCHANT ()
	 <TELL "Nichts geschieht." CR>>

<ROUTINE V-DRINK-FROM ()
	 <TELL "Wie seltsam!" CR>>

<ROUTINE V-DROP ()
	 <COND (<IDROP>
		<TELL "Abgelegt." CR>)>>

<ROUTINE V-EAT ("AUX" (EAT? <>) (DRINK? <>) (NOBJ <>))
	 <COND (<SET EAT? <FSET? ,PRSO ,FOODBIT>>
		<COND (<AND <NOT <IN? ,PRSO ,WINNER>>
			    <NOT <IN? <LOC ,PRSO> ,WINNER>>>
		       <TELL "Das hältst du nicht." CR>)
		      (<VERB? DRINK>
		       <TELL "Wie willst du das trinken?">)
		      (T
		       <TELL "Vielen Dank. Das hat gutgetan.">
		       <REMOVE-CAREFULLY ,PRSO>)>
		<CRLF>)
	       (<FSET? ,PRSO ,DRINKBIT>
		<SET DRINK? T>
		<SET NOBJ <LOC ,PRSO>>
		<COND (<OR <IN? ,PRSO ,GLOBAL-OBJECTS>
			   <LIQUID-HERE>
			   <EQUAL? ,PRSO ,PSEUDO-OBJECT>>
		       <HIT-SPOT>)
		      (<OR <NOT .NOBJ>
			   <NOT <ACCESSIBLE? .NOBJ>>>
		       <TELL
"Hier gibt es kein Wasser." CR>)
		      (<AND <ACCESSIBLE? .NOBJ>
			    <NOT <IN? .NOBJ ,WINNER>>>
		       <TELL
"Du musst es zuerst nehmen: " D .NOBJ "." CR>)
		      (<NOT <FSET? .NOBJ ,OPENBIT>>
		       <TELL
"Du musst es zuerst öffnen: " D .NOBJ "." CR>)
		      (T
		       ;"A drink carried in an open container is used up."
		       <REMOVE-CAREFULLY ,PRSO>
		       <HIT-SPOT>)>)
	       (<NOT <OR .EAT? .DRINK?>>
		<TELL
"Ich glaube nicht, dass du es verträgst: " D ,PRSO "." CR>)>>

<ROUTINE HIT-SPOT ()
	 <TELL
"Vielen Dank. Ich hatte großen Durst (wahrscheinlich vom vielen Reden)." CR>>

<ROUTINE V-ENCHANT ()
	 <V-DISENCHANT>>

<ROUTINE REMOVE-CAREFULLY (OBJ "AUX" OLIT)
	 <COND (<EQUAL? .OBJ ,P-IT-OBJECT>
		<SETG P-IT-OBJECT <>>)>
	 <SET OLIT ,LIT>
	 <REMOVE .OBJ>
	 <SETG LIT <LIT? ,HERE>>
	 <COND (<AND .OLIT <NOT <EQUAL? .OLIT ,LIT>>>
		<TELL "Du stehst im Dunkeln ..." CR>)>
	 T>

<ROUTINE V-ENTER ()
	<DO-WALK ,P?IN>>

<ROUTINE V-EXAMINE ()
	 <COND (<GETP ,PRSO ,P?TEXT>
		<TELL <GETP ,PRSO ,P?TEXT> CR>)
	       (<OR <FSET? ,PRSO ,CONTBIT>
		    <FSET? ,PRSO ,DOORBIT>>
		<V-LOOK-INSIDE>)
	       (T
		<TELL "Daran ist nichts Besonderes: " D ,PRSO "." CR>)>>

<ROUTINE V-EXIT ()
	 <COND (<AND <EQUAL? ,PRSO <> ,ROOMS>
		     <FSET? <LOC ,WINNER> ,VEHBIT>>
		<PERFORM ,V?DISEMBARK <LOC ,WINNER>>
		<RTRUE>)
	       (<AND ,PRSO <IN? ,WINNER ,PRSO>>
		<PERFORM ,V?DISEMBARK ,PRSO>
		<RTRUE>)
	       (ELSE
		<DO-WALK ,P?OUT>)>>

;"Fill X fills it from the liquid here: the room's, or one lying beside you.
  Fill X with something that is no liquid puts that thing in X."
<ROUTINE PRE-FILL ("AUX" L)
	 <COND (<NOT ,PRSI>
		<COND (<OR <SET L <LIQUID-HERE>>
			   <SET L <FIND-IN <LOC ,WINNER> ,DRINKBIT>>>
		       <PERFORM ,V?FILL ,PRSO .L>)
		      (T
		       <TELL "Es gibt nichts, womit du es füllen könntest." CR>)>
		<RTRUE>)
	       (<NOT <FSET? ,PRSI ,DRINKBIT>>
		<PERFORM ,V?PUT ,PRSI ,PRSO>
		<RTRUE>)>>

<ROUTINE V-FILL ()
	 <TELL "Vielleicht weißt du, wie das geht; ich weiß es nicht." CR>>

<ROUTINE V-FIND ("AUX" (L <LOC ,PRSO>))
	 <COND (<EQUAL? ,PRSO ,HANDS ,LUNGS>
		<TELL
"Ganz in deiner Nähe, vorausgesetzt, du hast deinen Kopf nicht irgendwo liegen lassen." CR>)
	       (<EQUAL? ,PRSO ,ME>
		<TELL "Du bist irgendwo hier in der Nähe ..." CR>)
	       (<EQUAL? .L ,GLOBAL-OBJECTS>
		<TELL "Du findest es." CR>)
	       (<IN? ,PRSO ,WINNER>
		<TELL "Du hast es bereits." CR>)
	       (<OR <IN? ,PRSO ,HERE>
		    <GLOBAL-IN? ,PRSO ,HERE>
		    <EQUAL? ,PRSO ,PSEUDO-OBJECT>>
		<TELL "Es ist direkt hier." CR>)
	       (<FSET? .L ,ACTORBIT>
		<TELL "Es befindet sich bei: " D .L "." CR>)
	       (<FSET? .L ,SURFACEBIT>
		<TELL "Es liegt hierauf: " D .L "." CR>)
	       (<FSET? .L ,CONTBIT>
		<TELL "Es befindet sich hier: " D .L "." CR>)
	       (T
		<TELL "Keine Ahnung." CR>)>>

<ROUTINE V-FOLLOW ()
	 <TELL "Du spinnst!" CR>>

<ROUTINE PRE-GIVE ()
	 <COND (<NOT <HELD? ,PRSO>>
		<TELL 
"Leicht gesagt, wenn du es nicht einmal hast: " D ,PRSO "." CR>)>>

<ROUTINE V-GIVE ()
	 <COND (<NOT <FSET? ,PRSI ,ACTORBIT>>
		<TELL "Übergabe nicht möglich: " D ,PRSO " → " D ,PRSI "." CR>)
	       (T
		<TELL "Die Übergabe wird höflich abgelehnt: " D ,PRSI "." CR>)>>

<ROUTINE V-HELLO ()
	 <COND (,PRSO
		<COND (<FSET? ,PRSO ,ACTORBIT>
		       <TELL
"Zum Gruß nickt dir jemand zu: " D ,PRSO "." CR>)
		      (T
		       <TELL
"Eine Begrüßung erscheint hier wenig sinnvoll: " D ,PRSO "." CR>)>)
	       (T
		<TELL <PICK-ONE ,HELLOS> CR>)>>

<ROUTINE V-INCANT ()
	 <TELL
"Der Zauberspruch hallt leise wider, aber sonst geschieht nichts." CR>
	 <SETG QUOTE-FLAG <>>
	 <SETG P-CONT <>>
	 <RTRUE>>

<ROUTINE V-KISS ()
	 <TELL "Das wäre nicht willkommen." CR>>

<ROUTINE V-KNOCK ()
	 <COND (<FSET? ,PRSO ,DOORBIT>
		<TELL "Niemand zu Hause." CR>)
	       (T
		<TELL "Warum daran klopfen: " D ,PRSO "?" CR>)>>

<ROUTINE V-LAMP-OFF ()
	 <COND (<FSET? ,PRSO ,LIGHTBIT>
		<COND (<NOT <FSET? ,PRSO ,ONBIT>>
		       <TELL "Das ist bereits ausgeschaltet." CR>)
		      (T
		       <FCLEAR ,PRSO ,ONBIT>
		       <COND (,LIT
			      <SETG LIT <LIT? ,HERE>>)>
		       <TELL "Ausgeschaltet: " D ,PRSO "." CR>
		       <COND (<NOT ,LIT>
			      <TELL "Jetzt ist es stockdunkel." CR>)>)>)
	       (T
		<TELL "Das kannst du nicht ausschalten." CR>)>
	 <RTRUE>>

<ROUTINE V-LAMP-ON ()
	 <COND (<FSET? ,PRSO ,LIGHTBIT>
		<COND (<FSET? ,PRSO ,ONBIT>
		       <TELL "Das ist bereits eingeschaltet." CR>)
		      (T
		       <FSET ,PRSO ,ONBIT>
		       <TELL "Eingeschaltet: " D ,PRSO "." CR>
		       <COND (<NOT ,LIT>
			      <SETG LIT <LIT? ,HERE>>
			      <CRLF>
			      <V-LOOK>)>)>)
	       (<FSET? ,PRSO ,BURNBIT>
		<TELL
"Wenn du das verbrennen willst, sag es ausdrücklich: " D ,PRSO "." CR>)
	       (T
		<TELL "Das kannst du nicht einschalten." CR>)>
	 <RTRUE>>

<ROUTINE V-LEAN-ON ()
	 <TELL "Wirst du müde?" CR>>

<ROUTINE V-LEAP ("AUX" TX S)
	 <COND (,PRSO
		<COND (<IN? ,PRSO ,HERE>
		       <COND (<FSET? ,PRSO ,ACTORBIT>
			      <TELL
"Dafür ist das Hindernis zu groß: " D ,PRSO "." CR>)
			     (T
			      <V-SKIP>)>)
		      (T
		       <TELL "Das wäre ein Kunststück." CR>)>)
	       (<SET TX <GETPT ,HERE ,P?DOWN>>
		<SET S <PTSIZE .TX>>
		<COND (<OR <EQUAL? .S 2> ;NEXIT
       			   <AND <EQUAL? .S 4> ;CEXIT
				<NOT <VALUE <GETB .TX 1>>>>>
		       ;"World verbs never kill: a story that wants a fatal fall
			 writes it in its own room."
		       <TELL "Es geht zu tief hinunter, um sicher zu springen." CR>)
		      (T
		       <V-SKIP>)>)
	       (T
		<V-SKIP>)>>

<ROUTINE V-LISTEN ()
	 <TELL "Du hörst nichts von: " D ,PRSO "." CR>>

<ROUTINE V-LOCK ()
	 <TELL "Das scheint nicht zu funktionieren." CR>>

<ROUTINE V-LOOK-BEHIND ()
	 <TELL "Dahinter ist nichts: " D ,PRSO "." CR>>

<ROUTINE V-LOOK-INSIDE ()
	 <COND (<FSET? ,PRSO ,DOORBIT>
		<COND (<FSET? ,PRSO ,OPENBIT>
		       <TELL
"Offen; was dahinter liegt, lässt sich nicht erkennen: " D ,PRSO ".">)
		      (T
		       <TELL "Geschlossen: " D ,PRSO ".">)>
		<CRLF>)
	       (<FSET? ,PRSO ,CONTBIT>
		<COND (<FSET? ,PRSO ,ACTORBIT>
		       <TELL "Du siehst nichts Besonderes." CR>)
		      (<SEE-INSIDE? ,PRSO>
		       <COND (<AND <FIRST? ,PRSO>
				   <PRINT-CONT ,PRSO>>
			      <RTRUE>)
			     (T
			      <TELL "Leer: " D ,PRSO "." CR>)>)
		      (T
		       <TELL "Geschlossen: " D ,PRSO "." CR>)>)
	       (T
		<TELL "Du kannst nicht hineinschauen: " D ,PRSO "." CR>)>>

<ROUTINE V-LOOK-ON ()
	 <COND (<FSET? ,PRSO ,SURFACEBIT>
		<PERFORM ,V?LOOK-INSIDE ,PRSO>
		<RTRUE>)
	       (T
		<TELL "Darauf schauen: " D ,PRSO "???" CR>)>>

<ROUTINE V-LOOK-UNDER ()
	 <TELL "Dort ist nichts als Staub." CR>>

<ROUTINE V-LOWER () <HACK-HACK "Spielen: ">>

<ROUTINE PRE-MOVE ()
	 <COND (<HELD? ,PRSO>
		<TELL "Dafür kannst du nicht gut genug jonglieren." CR>)>>

<ROUTINE V-MOVE ()
	 <COND (<FSET? ,PRSO ,TAKEBIT>
		<TELL "Du bewegst das: " D ,PRSO ". Nichts kommt zum Vorschein." CR>)
	       (T
		<TELL "Das kannst du nicht bewegen: " D ,PRSO "." CR>)>>

<ROUTINE V-OPEN ("AUX" F STR)
	 <COND (<AND <FSET? ,PRSO ,CONTBIT>
		     <NOT <EQUAL? <GETP ,PRSO ,P?CAPACITY> 0>>>
		<COND (<FSET? ,PRSO ,OPENBIT>
		       <TELL "Das ist bereits offen." CR>)
		      (T
		       <FSET ,PRSO ,OPENBIT>
		       <FSET ,PRSO ,TOUCHBIT>
		       <COND (<OR <NOT <FIRST? ,PRSO>> <FSET? ,PRSO ,TRANSBIT>>
			      <TELL "Geöffnet." CR>)
			     (<AND <SET F <FIRST? ,PRSO>>
				   <NOT <NEXT? .F>>
				   <NOT <FSET? .F ,TOUCHBIT>>
				   <SET STR <GETP .F ,P?FDESC>>>
			      <TELL "Geöffnet: " D ,PRSO "." CR>
			      <TELL .STR CR>)
			     (T
			      <TELL "Beim Öffnen von " D ,PRSO " kommt Folgendes zum Vorschein: ">
			      <PRINT-CONTENTS ,PRSO>
			      <TELL "." CR>)>)>)
	       (<FSET? ,PRSO ,DOORBIT>
		<COND (<FSET? ,PRSO ,OPENBIT>
		       <TELL "Das ist bereits offen." CR>)
		      (T
		       <TELL "Geöffnet: " D ,PRSO "." CR>
		       <FSET ,PRSO ,OPENBIT>)>)

	       (T
		<TELL
"Wie möchtest du das hier tun: " D ,PRSO "." CR>)>>

;"A story's liquid answers POUR-ON in its own action."
<ROUTINE V-POUR-ON ()
	 <TELL "Das kannst du nicht ausgießen." CR>>

<ROUTINE V-PUSH () <HACK-HACK "Drücken: ">>

<ROUTINE V-PUSH-TO ()
	 <TELL "Dorthin kannst du nichts schieben." CR>>

<ROUTINE V-PUT ()
	 <COND (<OR <FSET? ,PRSI ,OPENBIT>
		    <OPENABLE? ,PRSI>
		    <FSET? ,PRSI ,VEHBIT>>)
	       (T
		<TELL "Das kannst du nicht tun." CR>
		<RTRUE>)>
	 <COND (<NOT <FSET? ,PRSI ,OPENBIT>>
		<TELL "Nicht offen: " D ,PRSI "." CR>
		<THIS-IS-IT ,PRSI>)
	       (<EQUAL? ,PRSI ,PRSO>
		<TELL "Wie willst du das tun?" CR>)
	       (<IN? ,PRSO ,PRSI>
		<TELL "Das liegt bereits darin: " D ,PRSO " / " D ,PRSI "." CR>)
	       (<G? <- <+ <WEIGHT ,PRSI> <WEIGHT ,PRSO>>
		       <GETP ,PRSI ,P?SIZE>>
		    <GETP ,PRSI ,P?CAPACITY>>
		<TELL "Dafür ist kein Platz." CR>)
	       (<AND <NOT <HELD? ,PRSO>>
		     <FSET? ,PRSO ,TRYTAKEBIT>>
		<TELL "Das hast du nicht: " D ,PRSO "." CR>
		<RTRUE>)
	       (<AND <NOT <HELD? ,PRSO>>
		     <NOT <ITAKE>>>
		<RTRUE>)
	       (T
		<MOVE ,PRSO ,PRSI>
		<FSET ,PRSO ,TOUCHBIT>
		<SCORE-OBJ ,PRSO>
		<TELL "Erledigt." CR>)>>

<ROUTINE V-PUT-BEHIND ()
	 <TELL "Dieses Versteck ist zu offensichtlich." CR>>

<ROUTINE V-PUT-ON ()
	 <COND (<EQUAL? ,PRSI ,GROUND>
		<PERFORM ,V?DROP ,PRSO>
		<RTRUE>)
	       (<FSET? ,PRSI ,SURFACEBIT>
		<V-PUT>)
	       (T
		<TELL "Das bietet keine geeignete Oberfläche: " D ,PRSI "." CR>)>>

<ROUTINE V-PUT-UNDER ()
	 <TELL "Das kannst du nicht tun." CR>>

<ROUTINE PRE-READ ()
	 <COND (<NOT ,LIT>
		<TELL "Im Dunkeln kannst du nicht lesen." CR>)
	       (<AND ,PRSI <NOT <FSET? ,PRSI ,TRANSBIT>>>
		<TELL "Wie willst du dadurchsehen: " D ,PRSI "?" CR>)>>

<ROUTINE V-READ ()
	 <COND (<NOT <FSET? ,PRSO ,READBIT>>
		<TELL "Wie willst du das lesen: " D ,PRSO "?" CR>)
	       (T
		<TELL <GETP ,PRSO ,P?TEXT> CR>)>>

<ROUTINE V-REPLY ()
	 <TELL "Es ist kaum anzunehmen, dass dies Interesse zeigt: " D ,PRSO "." CR>
	 <SETG P-CONT <>>
	 <SETG QUOTE-FLAG <>>
	 <RTRUE>>

<ROUTINE V-RING ()
	 <TELL "Wie genau willst du das läuten?" CR>>

<ROUTINE V-RUB () <HACK-HACK "Untersuchen: ">>

<ROUTINE V-SAY ("AUX" V)
	 <COND (<NOT ,P-CONT>
		<TELL "Was möchtest du sagen?" CR>
		<RTRUE>)>
	 <SETG QUOTE-FLAG <>>
	 <COND (<SET V <FIND-IN ,HERE ,ACTORBIT>>
		<TELL "Du musst die Person direkt ansprechen: " D .V "." CR>
		<SETG P-CONT <>>)
	       (<NOT <EQUAL? <GET ,P-LEXV ,P-CONT> ,W?HELLO>>
	        <SETG P-CONT <>>
		<TELL
"Du sprichst mit dir selbst." CR>)>
	 <RTRUE>>

<ROUTINE V-SEARCH ()
	 <TELL "Du findest nichts Ungewöhnliches." CR>>

<ROUTINE PRE-SGIVE ()
	 <PERFORM ,V?GIVE ,PRSI ,PRSO>
	 <RTRUE>>

<ROUTINE V-SGIVE ()
	 <TELL "Wie bitte?" CR>>

<ROUTINE V-SHAKE ()
	 <COND (<FSET? ,PRSO ,ACTORBIT>
		<TELL "Das scheint keine Wirkung zu haben." CR>)
	       (<NOT <FSET? ,PRSO ,TAKEBIT>>
		<TELL "Du kannst es nicht nehmen und deshalb auch nicht schütteln!" CR>)
	       (<FSET? ,PRSO ,CONTBIT>
		<COND (<FSET? ,PRSO ,OPENBIT>
		       <COND (<FIRST? ,PRSO>
			      <SHAKE-LOOP>
			      <TELL "Du schüttelst: " D, PRSO ". Der Inhalt fällt ">
	                      <COND (<NOT <FSET? ,HERE ,RLANDBIT>>
		                     <TELL "heraus und verschwindet">)
	                            (T
		                     <TELL "zu Boden">)>
	                      <TELL "." CR>)
			     (T
			      <TELL "Geschüttelt." CR>)>)
		      (T
		       <COND (<FIRST? ,PRSO>
			      <TELL
"Es klingt, als wäre etwas darin: " D ,PRSO "." CR>)
			     (T
			      <TELL "Das klingt leer: " D ,PRSO "." CR>)>)>)
	       (T
		<TELL "Geschüttelt." CR>)>>

<GLOBAL WHEEEEE
	<LTABLE 0 "Du springst auf der Stelle."
	       "Du hüpfst auf und ab."
	       "Du springst und landest wieder an derselben Stelle.">>

<ROUTINE V-SMELL ()
	 <TELL "Es riecht nach: " D ,PRSO "." CR>>

<ROUTINE V-SQUEEZE ()
	 <COND (<FSET? ,PRSO ,ACTORBIT>
		<TELL "Das wird nicht verstanden: " D ,PRSO ".">)
	       (T
		<TELL "Das ist vollkommen nutzlos.">)>
	 <CRLF>>

<ROUTINE V-STAND ()
	 <COND (<FSET? <LOC ,WINNER> ,VEHBIT>
		<PERFORM ,V?DISEMBARK <LOC ,WINNER>>
		<RTRUE>)
	       (T
		<TELL "Du stehst schon, glaube ich." CR>)>>

<ROUTINE V-SWIM ()
	 <TELL "Spring doch in einen See!" CR>>

<ROUTINE PRE-TAKE ()
	 <COND (<IN? ,PRSO ,WINNER>
		<COND (<FSET? ,PRSO ,WEARBIT>
		       <TELL "Das trägst du bereits." CR>)
		      (T
		       <TELL "Das hast du bereits!" CR>)>)
	       (<AND <FSET? <LOC ,PRSO> ,CONTBIT>
		     <NOT <FSET? <LOC ,PRSO> ,OPENBIT>>>
		<TELL
"Du kannst nichts erreichen, was sich in einem geschlossenen Behälter befindet." CR>
		<RTRUE>)
	       (,PRSI
		<COND (<EQUAL? ,PRSI ,GROUND>
		       <SETG PRSI <>>
		       <RFALSE>)>
		<COND (<NOT <EQUAL? ,PRSI <LOC ,PRSO>>>
		       <TELL "Das ist nicht darin: " D ,PRSO " / " D ,PRSI "." CR>)
		      (T
		       <SETG PRSI <>>
		       <RFALSE>)>)
	       (<EQUAL? ,PRSO <LOC ,WINNER>>
		<TELL "Du bist darin!" CR>)>>

<ROUTINE V-TAKE ()
	 <COND (<EQUAL? <ITAKE> T>
		<COND (<FSET? ,PRSO ,WEARBIT>
		       <TELL "Du trägst jetzt: " D ,PRSO "." CR>)
		      (T
		       <TELL "Genommen." CR>)>)>>

<ROUTINE V-TELL ()
	 <COND (<FSET? ,PRSO ,ACTORBIT>
		<COND (,P-CONT
		       <SETG WINNER ,PRSO>
		       <SETG HERE <LOC ,WINNER>>)
		      (T
		       <TELL "Keine Antwort von: " D ,PRSO "." CR>)>)
	       (T
		<TELL "Damit kannst du nicht sprechen: " D ,PRSO "!" CR>
		<SETG QUOTE-FLAG <>>
		<SETG P-CONT <>>
		<RFATAL>)>>

<ROUTINE V-THROUGH ("OPTIONAL" (OBJ <>) "AUX" M)
	#DECL ((OBJ) <OR OBJECT FALSE> (M) <PRIMTYPE VECTOR>)
	<COND (<AND <FSET? ,PRSO ,DOORBIT>
		    <SET M <OTHER-SIDE ,PRSO>>>
	       <DO-WALK .M>
	       <RTRUE>)
	      (<AND <NOT .OBJ> <FSET? ,PRSO ,VEHBIT>>
	       <PERFORM ,V?BOARD ,PRSO>
	       <RTRUE>)
	      (<OR .OBJ <NOT <FSET? ,PRSO ,TAKEBIT>>>
	       <TELL
"Du stößt dir den Kopf: " D ,PRSO "." CR>)
	      (<IN? ,PRSO ,WINNER>
	       <TELL "Dafür müsstest du dich ziemlich verrenken!" CR>)
	      (T
	       <TELL <PICK-ONE ,YUKS> CR>)>>

<ROUTINE V-THROW ()
	 <COND (<IDROP>
		<COND (<EQUAL? ,PRSI ,ME>
		       <TELL "Das prallt an dir ab und landet vor deinen Füßen: " D ,PRSO "." CR>)
		      (<AND ,PRSI <FSET? ,PRSI ,ACTORBIT>>
		       <TELL
"Das Ziel duckt sich: " D ,PRSI ". Vorbei fliegt " D ,PRSO " und fällt zu Boden."
CR>)
		      (T <TELL "Geworfen." CR>)>)
	       (ELSE <TELL "Wie bitte?" CR>)>>

<ROUTINE V-TIE ()
	 <COND (<EQUAL? ,PRSI ,WINNER>
		<TELL "Du kannst nichts an dir selbst festbinden." CR>)
	       (T
		<TELL "Das kannst du nicht festbinden: " D ,PRSO "." CR>)>>

;"Bare hands turn nothing but the pages of something to read."
<ROUTINE PRE-TURN ()
	 <COND (<AND <EQUAL? ,PRSI <> ,ROOMS>
		     <NOT <FSET? ,PRSO ,READBIT>>>

		<TELL "Deine bloßen Hände scheinen nicht auszureichen." CR>)
	       (<NOT <FSET? ,PRSO ,TURNBIT>>
		<TELL "Das kannst du nicht drehen!" CR>)>>

<ROUTINE V-TURN ()
	 <TELL "Das hat keine Wirkung." CR>>

<ROUTINE V-UNTIE ()
	 <TELL "Das lässt sich nicht festbinden und deshalb auch nicht losbinden!" CR>>

<ROUTINE V-WAIT ("OPTIONAL" (NUM 3))
	 <TELL "Die Zeit vergeht ..." CR>
	 <REPEAT ()
		 <COND (<L? <SET NUM <- .NUM 1>> 0> <RETURN>)
		       (<CLOCKER> <RETURN>)>>
	 <SETG CLOCK-WAIT T>>

<ROUTINE V-WALK ("AUX" PT PTS STR OBJ RM)
	 <COND (<NOT ,P-WALK-DIR>
		<PERFORM ,V?WALK-TO ,PRSO>
		<RTRUE>)
	       (<SET PT <GETPT ,HERE ,PRSO>>
		<COND (<EQUAL? <SET PTS <PTSIZE .PT>> ,UEXIT>
		       <GOTO <GETB .PT ,REXIT>>)
		      (<EQUAL? .PTS ,NEXIT>
		       <TELL <GET .PT ,NEXITSTR> CR>
		       <RFATAL>)
		      (<EQUAL? .PTS ,FEXIT>
		       <COND (<SET RM <APPLY <GET .PT ,FEXITFCN>>>
			      <GOTO .RM>)
			     (T
			      <RFATAL>)>)
		      (<EQUAL? .PTS ,CEXIT>
		       <COND (<VALUE <GETB .PT ,CEXITFLAG>>
			      <GOTO <GETB .PT ,REXIT>>)
			     (<SET STR <GET .PT ,CEXITSTR>>
			      <TELL .STR CR>
			      <RFATAL>)
			     (T
			      <TELL "Dort kannst du nicht entlanggehen." CR>
			      <RFATAL>)>)
		      (<EQUAL? .PTS ,DEXIT>
		       <COND (<FSET? <SET OBJ <GETB .PT ,DEXITOBJ>> ,OPENBIT>
			      <GOTO <GETB .PT ,REXIT>>)
			     (<SET STR <GET .PT ,DEXITSTR>>
			      <TELL .STR CR>
			      <RFATAL>)
			     (T
			      <TELL "Geschlossen: " D .OBJ "." CR>
			      <THIS-IS-IT .OBJ>
			      <RFATAL>)>)>)
	       (<AND <NOT ,LIT>
		     <PROB 80>
		     <EQUAL? ,WINNER ,ADVENTURER>
		     <NOT <FSET? ,HERE ,NONLANDBIT>>>
		<COND (,SPRAYED?
		       <TELL
"In der Dunkelheit hörst du seltsame Geräusche. In dieser Richtung gibt es keinen Ausgang." CR>
		       <RFATAL>)
		      (T
		       <JIGS-UP
"Oh nein! Du bist direkt in die Geifer fletschenden Fänge eines lauernden Grue gelaufen!">)>)
	       (T
		<TELL "Dort kannst du nicht entlanggehen." CR>
		<RFATAL>)>>

<ROUTINE V-WALK-AROUND ()
	 <TELL "Benutze Himmelsrichtungen, um dich zu bewegen." CR>>

<ROUTINE V-WALK-TO ()
	 <COND (<AND ,PRSO
		     <OR <IN? ,PRSO ,HERE>
			 <GLOBAL-IN? ,PRSO ,HERE>>>
		<TELL "Es ist hier!" CR>)
	       (T
		<TELL "Du musst eine Richtung angeben!" CR>)>>

<ROUTINE V-WAVE ()
	 <HACK-HACK "Schwenken: ">>

<ROUTINE V-WEAR ()
	 <COND (<NOT <FSET? ,PRSO ,WEARBIT>>
		<TELL "Das kannst du nicht tragen: " D ,PRSO "." CR>)
	       (T
		<PERFORM ,V?TAKE ,PRSO>
		<RTRUE>)>>

<ROUTINE V-YELL () <TELL "Aaaarrrrgggghhhh!" CR>>

^L

"Verb-Associated Routines"

"Descriptions"

<ROUTINE DESCRIBE-ROOM ("OPTIONAL" (LOOK? <>) "AUX" V? STR AV)
	 <SET V? <OR .LOOK? ,VERBOSE>>
	 <COND (<NOT ,LIT>
		<TELL "Es ist stockdunkel.">
		<COND (<NOT ,SPRAYED?>
		       <TELL " Wahrscheinlich wird dich ein Grue fressen.">)>
		<CRLF>
		<RFALSE>)>
	 <COND (<NOT <FSET? ,HERE ,TOUCHBIT>>
		<FSET ,HERE ,TOUCHBIT>
		<SET V? T>)>
	 <COND (<FSET? ,HERE ,MAZEBIT>
		<FCLEAR ,HERE ,TOUCHBIT>)>
	 <COND (<IN? ,HERE ,ROOMS>
		<COND (<OR <AND <NOT .LOOK?> ,SUPER-BRIEF>
			   <NOT .V?>>
		       <TELL D ,HERE>
		       <COND (<FSET? <SET AV <LOC ,WINNER>> ,VEHBIT>
			      <TELL " (darin: " D .AV ")">)>
		       <CRLF>)>)>
	 <COND (<OR .LOOK? <NOT ,SUPER-BRIEF>>
		<SET AV <LOC ,WINNER>>
		;<COND (<FSET? .AV ,VEHBIT>
		       <TELL "(Du befindest dich hier: " D .AV ".)" CR>)>
		<COND (<AND .V? <APPLY <GETP ,HERE ,P?ACTION> ,M-LOOK>>
		       <RTRUE>)
		      (<AND .V? <SET STR <GETP ,HERE ,P?LDESC>>>
		       <TELL .STR CR>)
		      (T
		       <APPLY <GETP ,HERE ,P?ACTION> ,M-FLASH>)>
		<COND (<AND <NOT <EQUAL? ,HERE .AV>> <FSET? .AV ,VEHBIT>>
		       <APPLY <GETP .AV ,P?ACTION> ,M-LOOK>)>)>
	 T>

<GLOBAL COMPACT-ROOM-LISTS <>>
<GLOBAL LISTING-ROOM <>>

<ROUTINE DESCRIBE-OBJECTS ("OPTIONAL" (V? <>) "AUX" PRINTED)
	 <COND (,LIT
		<COND (<FIRST? ,HERE>
		       <SETG LISTING-ROOM ,COMPACT-ROOM-LISTS>
		       <SET PRINTED <PRINT-CONT ,HERE <SET V? <OR .V? ,VERBOSE>> -1>>
		       <SETG LISTING-ROOM <>>
		       .PRINTED)>)
	       (T
		<TELL "Nur Fledermäuse können im Dunkeln sehen. Und du bist keine." CR>)>>

"DESCRIBE-OBJECT -- takes object and flag.  if flag is true will print a
long description (fdesc or ldesc), otherwise will print short."

<ROUTINE DESCRIBE-OBJECT (OBJ V? LEVEL "AUX" (STR <>) AV)
	 <SETG DESC-OBJECT .OBJ>
	 <COND (<AND <0? .LEVEL>
		     <APPLY <GETP .OBJ ,P?DESCFCN> ,M-OBJDESC>>
		<RTRUE>)
	       (<AND <0? .LEVEL>
		     <OR <AND <NOT <FSET? .OBJ ,TOUCHBIT>>
			      <SET STR <GETP .OBJ ,P?FDESC>>>
			 <SET STR <GETP .OBJ ,P?LDESC>>>>
		<TELL .STR>)
	       (<0? .LEVEL>
		<TELL "Hier: " D .OBJ>
		<COND (<FSET? .OBJ ,ONBIT>
		       <TELL " (leuchtet)">)>
		<TELL ".">)
	       (T
		<TELL <GET ,INDENTS .LEVEL>>
		<TELL D .OBJ>
		<COND (<FSET? .OBJ ,ONBIT>
		       <TELL " (leuchtet)">)
		      (<AND <FSET? .OBJ ,WEARBIT>
			    <IN? .OBJ ,WINNER>>
		       <TELL " (angelegt)">)>)>
	 <COND (<AND <0? .LEVEL>
		     <SET AV <LOC ,WINNER>>
		     <FSET? .AV ,VEHBIT>>
		<TELL " (außerhalb: " D .AV ")">)>
	 <CRLF>
	 <COND (<AND <SEE-INSIDE? .OBJ> <FIRST? .OBJ>>
		<PRINT-CONT .OBJ .V? .LEVEL>)>>

<ROUTINE PRINT-CONTENTS (OBJ "AUX" F N (1ST? T) (IT? <>) (TWO? <>))
	 <COND (<SET F <FIRST? .OBJ>>
		<REPEAT ()
			<SET N <NEXT? .F>>
			<COND (.1ST? <SET 1ST? <>>)
			      (ELSE
			       <TELL ", ">
			       <COND (<NOT .N> <TELL "und ">)>)>
			<TELL D .F>
			<COND (<AND <NOT .IT?> <NOT .TWO?>>
			       <SET IT? .F>)
			      (ELSE
			       <SET TWO? T>
			       <SET IT? <>>)>
			<SET F .N>
			<COND (<NOT .F>
			       <COND (<AND .IT? <NOT .TWO?>>
				      <THIS-IS-IT .IT?>)>
			       <RTRUE>)>>)>>

<ROUTINE LOOSE-ROOM-ITEM? (ITEM)
    <AND <FSET? .ITEM ,TOUCHBIT> <FSET? .ITEM ,TAKEBIT>
         <NOT <FSET? .ITEM ,NDESCBIT>> <NOT <FSET? .ITEM ,INVISIBLE>>
         <NOT <FSET? .ITEM ,ACTORBIT>> <NOT <GETP .ITEM ,P?DESCFCN>>
         <NOT <AND <SEE-INSIDE? .ITEM> <FIRST? .ITEM>>>>>

;"In a room overview, simple contents share one line. EXAMINE and INVENTORY
  keep their usual listings. On the floor group only previously moved objects."
<ROUTINE ROOM-ITEM-LIST (OBJ "AUX" ITEM (COUNT 0) (PRINTED 0))
    <COND (<OR <EQUAL? .OBJ ,WINNER> <FSET? .OBJ ,ACTORBIT>> <RFALSE>)>
    <SET ITEM <FIRST? .OBJ>>
    <REPEAT ()
        <COND (<NOT .ITEM> <RETURN>)
              (<EQUAL? .OBJ ,HERE>
               <COND (<LOOSE-ROOM-ITEM? .ITEM> <SET COUNT <+ .COUNT 1>>)>)
              (<FSET? .ITEM ,INVISIBLE>)
              (<OR <GETP .ITEM ,P?DESCFCN>
                   <AND <SEE-INSIDE? .ITEM> <FIRST? .ITEM>>> <RFALSE>)
              (<NOT <FSET? .ITEM ,NDESCBIT>> <SET COUNT <+ .COUNT 1>>)>
        <SET ITEM <NEXT? .ITEM>>>
    <COND (<OR <0? .COUNT> <AND <EQUAL? .OBJ ,HERE> <L? .COUNT 2>>> <RFALSE>)>
    <SET ITEM <FIRST? .OBJ>>
    <REPEAT ()
        <COND (<NOT .ITEM> <RETURN>)>
        <COND (<AND <NOT <FSET? .ITEM ,INVISIBLE>> <NOT <FSET? .ITEM ,NDESCBIT>>
                    <OR <NOT <EQUAL? .OBJ ,HERE>> <LOOSE-ROOM-ITEM? .ITEM>>>
               <SET PRINTED <+ .PRINTED 1>>
               <COND (<EQUAL? .PRINTED 1>)
                     (<EQUAL? .PRINTED .COUNT> <TELL " und ">)
                     (T <TELL ", ">)>
               <COND (<EQUAL? .PRINTED 1> <TELL D .ITEM>)
                     (T <TELL D .ITEM>)>
               <COND (<FSET? .ITEM ,ONBIT> <TELL " (leuchtet)">)>)>
        <SET ITEM <NEXT? .ITEM>>>
    <COND (<EQUAL? .OBJ ,HERE> <TELL " – hier." CR>)
          (T <COND (<FSET? .OBJ ,SURFACEBIT> <TELL " – auf: ">)
                   (T <TELL " – in: ">)>
             <TELL D .OBJ "." CR>)>
    <RTRUE>>

<ROUTINE PRINT-CONT (OBJ "OPTIONAL" (V? <>) (LEVEL 0)
		     "AUX" Y 1ST? SHIT AV STR (PV? <>) (INV? <>) (GROUPED <>))
	 <COND (,LISTING-ROOM
		<SET GROUPED <ROOM-ITEM-LIST .OBJ>>
		<COND (<AND .GROUPED <NOT <EQUAL? .OBJ ,HERE>>> <RTRUE>)>)>
	 <COND (<NOT <SET Y <FIRST? .OBJ>>> <RTRUE>)>
	 <COND (<AND <SET AV <LOC ,WINNER>> <FSET? .AV ,VEHBIT>>
		T)
	       (ELSE <SET AV <>>)>
	 <SET 1ST? T>
	 <SET SHIT T>
	 <COND (<EQUAL? ,WINNER .OBJ <LOC .OBJ>>
		<SET INV? T>)
	       (ELSE
		<REPEAT ()
			<COND (<NOT .Y>
			       <RETURN>)
			      (<EQUAL? .Y .AV> <SET PV? T>)
			      (<EQUAL? .Y ,WINNER>)
			      (<AND <NOT <FSET? .Y ,INVISIBLE>>
				    <NOT <FSET? .Y ,TOUCHBIT>>
				    <SET STR <GETP .Y ,P?FDESC>>>
			       <COND (<NOT <FSET? .Y ,NDESCBIT>>
				      <TELL .STR CR>
				      <SET SHIT <>>
				      ;<SET 1ST? <>>)>
			       <COND (<AND <SEE-INSIDE? .Y>
					   <NOT <GETP <LOC .Y> ,P?DESCFCN>>
					   <FIRST? .Y>>
				      <COND (<PRINT-CONT .Y .V? 0>
					     <SET 1ST? <>>)>)>)>
			<SET Y <NEXT? .Y>>>)>
	 <SET Y <FIRST? .OBJ>>
	 <REPEAT ()
		 <COND (<NOT .Y>
			<COND (<AND .PV? .AV <FIRST? .AV>>
			       <SET LEVEL <+ .LEVEL 1>>
			       <PRINT-CONT .AV .V? .LEVEL>)>
			<RETURN>)
		       (<EQUAL? .Y .AV ,ADVENTURER>)
		       (<AND .GROUPED <LOOSE-ROOM-ITEM? .Y>>)
		       (<AND <NOT <FSET? .Y ,INVISIBLE>>
			     <OR .INV?
				 <FSET? .Y ,TOUCHBIT>
				 <NOT <GETP .Y ,P?FDESC>>>>
			<COND (<NOT <FSET? .Y ,NDESCBIT>>
			       <COND (.1ST?
				      <COND (<FIRSTER .OBJ .LEVEL>
					     <COND (<L? .LEVEL 0>
						    <SET LEVEL 0>)>)>
				      <SET LEVEL <+ 1 .LEVEL>>
				      <SET 1ST? <>>)>
			       <COND (<L? .LEVEL 0> <SET LEVEL 0>)>
			       <DESCRIBE-OBJECT .Y .V? .LEVEL>)
			      (<AND <FIRST? .Y> <SEE-INSIDE? .Y>>
			       <SET LEVEL <+ .LEVEL 1>>
			       <PRINT-CONT .Y .V? .LEVEL>
			       <SET LEVEL <- .LEVEL 1>>)>)>
		 <SET Y <NEXT? .Y>>>
	 <COND (<AND .1ST? .SHIT <NOT .GROUPED>> <RFALSE>) (T <RTRUE>)>>

<ROUTINE FIRSTER (OBJ LEVEL)
	 <COND (<EQUAL? .OBJ ,WINNER>
		<TELL "Du trägst bei dir:" CR>)
	       (<NOT <IN? .OBJ ,ROOMS>>
		<COND (<G? .LEVEL 0>
		       <TELL <GET ,INDENTS .LEVEL>>)>
		<COND (<FSET? .OBJ ,SURFACEBIT>
		       <TELL "Darauf: " D .OBJ ":" CR>)
		      (<FSET? .OBJ ,ACTORBIT>
		       <TELL "Bei " D .OBJ ":" CR>)
		      (T
		       <TELL "Inhalt – " D .OBJ ":" CR>)>)>>

"Scoring"

<ROUTINE YES? ()
	 <PRINTI ">">
	 <READ ,P-INBUF ,P-LEXV>
	 <COND (<OR <EQUAL? <GET ,P-LEXV 1> ,W?YES ,W?Y>
		            <EQUAL? <GET ,P-LEXV 1> ,W?JA ,W?J>>
		<RTRUE>)
	       (T
		<RFALSE>)>>

"Death"

;"JIGS-UP is in ACTIONS.ZIL"

;"RANDOMIZE-OBJECTS is in ACTIONS.ZIL"

;"KILL-INTERRUPTS is in ACTIONS.ZIL"

"Object Manipulation"

<ROUTINE ITAKE ("OPTIONAL" (VB T) "AUX" CNT OBJ)
	 #DECL ((VB) <OR ATOM FALSE> (CNT) FIX (OBJ) OBJECT)
	 <COND (,DEAD
		<COND (.VB
		       <TELL
"Deine Hand geht einfach hindurch." CR>)>
		<RFALSE>)
	       (<NOT <FSET? ,PRSO ,TAKEBIT>>
		<COND (.VB
		       <TELL <PICK-ONE ,YUKS> CR>)>
		<RFALSE>)
	       (<AND <FSET? <LOC ,PRSO> ,CONTBIT>
		     <NOT <FSET? <LOC ,PRSO> ,OPENBIT>>>
		;"Kludge for parser calling itake"
		<RFALSE>)
	       (<AND <NOT <IN? <LOC ,PRSO> ,WINNER>>
		     <G? <+ <WEIGHT ,PRSO> <WEIGHT ,WINNER>> ,LOAD-ALLOWED>>
		<COND (.VB
		       <TELL "Deine Last ist zu schwer">
		       <COND (<L? ,LOAD-ALLOWED ,LOAD-MAX>
			      <TELL", besonders in deinem Zustand.">)
			     (T
			      <TELL ".">)>
		       <CRLF>)>
		<RFATAL>)
	       (<AND <VERB? TAKE>
		     <G? <SET CNT <CCOUNT ,WINNER>> ,FUMBLE-NUMBER>
		     <PROB <* .CNT ,FUMBLE-PROB>>>
		<TELL
"Du trägst schon zu viele Dinge!" CR>
		<RFALSE>)
	       (T
		<MOVE ,PRSO ,WINNER>
		<FCLEAR ,PRSO ,NDESCBIT>
		<FSET ,PRSO ,TOUCHBIT>
		<SCORE-OBJ ,PRSO>
		<RTRUE>)>>

<ROUTINE IDROP ()
	 <COND (<AND <NOT <IN? ,PRSO ,WINNER>>
		     <NOT <IN? <LOC ,PRSO> ,WINNER>>>
		<TELL "Das trägst du nicht bei dir: " D ,PRSO "." CR>
		<RFALSE>)
	       (<AND <NOT <IN? ,PRSO ,WINNER>>
		     <NOT <FSET? <LOC ,PRSO> ,OPENBIT>>>
		<TELL "Geschlossen: " D ,PRSO "." CR>
		<RFALSE>)
	       (T
		<MOVE ,PRSO <LOC ,WINNER>>
		<RTRUE>)>>

"Miscellaneous"

<CONSTANT UEXIT 1>
<CONSTANT NEXIT 2>
<CONSTANT FEXIT 3>
<CONSTANT CEXIT 4>
<CONSTANT DEXIT 5>

<CONSTANT CEXITFLAG 1>
<CONSTANT DEXITSTR 1>

<ROUTINE HACK-HACK (STR)
	 <COND (<AND <IN? ,PRSO ,GLOBAL-OBJECTS>
		     <VERB? WAVE RAISE LOWER>>
		<TELL "Nicht hier: " D ,PRSO "!" CR>)
	       (T
		<TELL .STR D ,PRSO <PICK-ONE ,HO-HUM> CR>)>>

<GLOBAL HO-HUM
	<LTABLE
	 0
	 ": Das scheint nicht zu funktionieren."
	 ": Das scheint nicht hilfreich zu sein."
	 ": Das hat keine Wirkung.">>

<ROUTINE NO-GO-TELL (AV WLOC)
	 <COND (.AV
		<TELL "Damit kannst du nicht dorthin gelangen: " D .WLOC ".">)
	       (T
		<TELL "Ohne Fahrzeug kannst du nicht dorthin gelangen.">)>
	 <CRLF>>

<ROUTINE GOTO (RM "OPTIONAL" (V? T)
	       "AUX" (LB <FSET? .RM ,RLANDBIT>) (WLOC <LOC ,WINNER>)
	             (AV <>) OLIT OHERE)
	 <SET OLIT ,LIT>
	 <SET OHERE ,HERE>
	 <COND (<FSET? .WLOC ,VEHBIT>
		<SET AV <GETP .WLOC ,P?VTYPE>>)>
	 <COND (<AND <NOT .LB>
		     <NOT .AV>>
		<NO-GO-TELL .AV .WLOC>
		<RFALSE>)
	       (<AND <NOT .LB>
		     <NOT <FSET? .RM .AV>>>
		<NO-GO-TELL .AV .WLOC>
		<RFALSE>)
	       (<AND <FSET? ,HERE ,RLANDBIT>
		     .LB
		     .AV
		     <NOT <EQUAL? .AV ,RLANDBIT>>
		     <NOT <FSET? .RM .AV>>>
		<NO-GO-TELL .AV .WLOC>
		<RFALSE>)
	       (<FSET? .RM ,RMUNGBIT>
		<TELL <GETP .RM ,P?LDESC> CR>
		<RFALSE>)
	       (T
		<COND (<AND .LB
			    <NOT <FSET? ,HERE ,RLANDBIT>>
			    <NOT ,DEAD>
			    <FSET? .WLOC ,VEHBIT>>
		       <TELL
"Am Ufer kommt es zum Stillstand: " D .WLOC "." CR CR>)>
		<COND (.AV
		       <MOVE .WLOC .RM>)
		      (T
		       <MOVE ,WINNER .RM>)>
		<SETG HERE .RM>
		<SETG LIT <LIT? ,HERE>>
		<COND (<AND <NOT .OLIT>
			    <NOT ,LIT>
			    <PROB 80>>
		       <COND (,SPRAYED?
			      <TELL
"In der Dunkelheit um dich herum hörst du unheimliches Gurgeln!" CR>)
			     (T
			      <TELL
"Oh nein! Ein lauernder Grue ist hereingeschlichen: ">
			      <COND (<FSET? <LOC ,WINNER> ,VEHBIT>
				     <TELL D <LOC ,WINNER>>)
				    (T <TELL "Raum">)>
			      <JIGS-UP ". Er hat dich verschlungen!">
			      <RTRUE>)>)>
		<COND (<AND <NOT ,LIT>
			    <EQUAL? ,WINNER ,ADVENTURER>>
		       <TELL "Du bist an einen dunklen Ort gelangt." CR>
		       <SETG P-CONT <>>)>
		<APPLY <GETP ,HERE ,P?ACTION> ,M-ENTER>
		<SCORE-OBJ .RM>
		<COND (<NOT <EQUAL? ,HERE .RM>> <RTRUE>)
		      (<AND <NOT <EQUAL? ,ADVENTURER ,WINNER>>
			    <IN? ,ADVENTURER .OHERE>>
		       <TELL "Verlässt den Raum: " D ,WINNER "." CR>)
		      (<AND .V?

			    <EQUAL? ,WINNER ,ADVENTURER>>
		       <V-FIRST-LOOK>)>
		<RTRUE>)>>

<ROUTINE OTHER-SIDE (DOBJ "AUX" (P 0) TX) ;"finds room beyond given door"
	 <REPEAT ()
		 <SET P <NEXTP ,HERE .P>>
		 <COND (<OR <ZERO? .P> <L? .P ,LOW-DIRECTION>>
			<RETURN <>>)
		       (ELSE
			<SET TX <GETPT ,HERE .P>>
			<COND (<AND <EQUAL? <PTSIZE .TX> ,DEXIT>
				    <EQUAL? <GETB .TX ,DEXITOBJ> .DOBJ>>
			       <RETURN .P>)>)>>>

<ROUTINE THIS-IS-IT (OBJ)
	 <SETG P-IT-OBJECT .OBJ>>

<GLOBAL HELLOS
	<LTABLE 0 "Hallo."
	       "Guten Tag."
	       "In letzter Zeit war das Wetter schön."
	       "Auf Wiedersehen.">>

<GLOBAL YUKS
	<LTABLE
	 0
	 "Ein tapferer Versuch."
	 "Das kann nicht dein Ernst sein."
	 ;"Not bloody likely."
	 "Eine interessante Idee ..."
	 "Was für eine Idee!">>

