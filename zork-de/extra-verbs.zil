;"Zork combat, magic, treasure and puzzle verbs.
  (c) Copyright 1983 Infocom, Inc. See LICENSE-ZORK-MIT."

<ROUTINE V-ADVENT ()
	 <TELL "Eine hohle Stimme sagt: \"Narr.\"" CR>>

<ROUTINE V-ALARM ()
	 <COND (<FSET? ,PRSO ,ACTORBIT>
		<COND (<L? <GETP ,PRSO ,P?STRENGTH> 0>
		       <TELL D ,PRSO " wird unsanft geweckt." CR>
		       <AWAKEN ,PRSO>)
		      (T
		       <TELL
"Die Person ist hellwach, falls du es noch nicht bemerkt hast." CR>)>)
	       (T
		<TELL D ,PRSO " schläft nicht." CR>)>>

<ROUTINE V-ATTACK ()
	 <COND (<NOT <FSET? ,PRSO ,ACTORBIT>>
		<TELL
"Ich kenne seltsame Leute, aber angreifen: " D ,PRSO "?" CR>)
	       (<OR <NOT ,PRSI>
		    <EQUAL? ,PRSI ,HANDS>>
		<TELL
"Angreifen: " D ,PRSO " mit bloßen Händen wäre selbstmörderisch." CR>)
	       (<NOT <IN? ,PRSI ,WINNER>>
		<TELL "Du hältst nicht einmal: " D ,PRSI "." CR>)
	       (<NOT <FSET? ,PRSI ,WEAPONBIT>>
		<TELL
"Angreifen: " D ,PRSO " mit " D ,PRSI " wäre selbstmörderisch." CR>)
	       (T
	        <HERO-BLOW>)>>

<ROUTINE V-BACK ()
	 <TELL "Mein Gedächtnis ist schlecht. Bitte gib eine Richtung an." CR>>

<ROUTINE V-BLAST ()
	 <TELL "Mit Worten kannst du nichts sprengen." CR>>

<ROUTINE V-BREATHE ()
	 <PERFORM ,V?INFLATE ,PRSO ,LUNGS>>

<ROUTINE V-BRUSH ()
	 <TELL "Wenn du willst, aber nur der Himmel weiß, warum." CR>>

<ROUTINE V-BUG ()
	 <TELL
"Ein Fehler? Nicht in einem makellosen Programm wie diesem! (Hust, hust.)" CR>>

<ROUTINE TELL-NO-PRSI ()
	 <TELL "Du hast nicht gesagt, womit!" CR>>

<ROUTINE PRE-BURN ()
	 <COND (<NOT ,PRSI>
		<TELL-NO-PRSI>)
	       (<FLAMING? ,PRSI>
	        <RFALSE>)
	       (T
	        <TELL "Womit? Mit " D ,PRSI "??!?" CR>)>>

<ROUTINE V-BURN ()
	 <COND (<FSET? ,PRSO ,BURNBIT>
		<COND (<OR <IN? ,PRSO ,WINNER>
			   <IN? ,WINNER ,PRSO>>
		       <REMOVE-CAREFULLY ,PRSO>
		       <TELL D ,PRSO>
		       <TELL
" fängt Feuer. Leider warst du ">
		       <COND (<IN? ,WINNER ,PRSO>
			      <TELL "darin">)
			     (T <TELL "dabei und hast es gehalten">)>
		       <JIGS-UP ".">)
		      (T
		       <REMOVE-CAREFULLY ,PRSO>
		       <TELL
D ,PRSO " fängt Feuer und verbrennt." CR>)>)
	       (T
		<TELL "Das kannst du nicht verbrennen: " D ,PRSO "." CR>)>>

<ROUTINE V-CHOMP ()
	 <TELL "Aberwitzig!" CR>>

<ROUTINE V-COUNT ()
	 <COND (<EQUAL? ,PRSO ,BLESSINGS>
	 	<TELL "Nun, immerhin spielst du Zork ..." CR>)
	       (T
		<TELL "Du hast den Verstand verloren." CR>)>>

<ROUTINE V-CROSS ()
	 <TELL "Dort kannst du nicht hinüber!" CR>>

<ROUTINE V-CURSES ()
	 <COND (,PRSO
		<COND (<FSET? ,PRSO ,ACTORBIT>
		       <TELL "Solche Beleidigungen helfen dir nicht weiter." CR>)
		      (T
		       <TELL "Wie verrückt!" CR>)>)
	       (T
		<TELL
"So eine Sprache in einem Haus von solcher Klasse!" CR>)>>

<ROUTINE V-CUT ()
	 <COND (<FSET? ,PRSO ,ACTORBIT>
		<PERFORM ,V?ATTACK ,PRSO ,PRSI>)
	       (<AND <FSET? ,PRSO ,BURNBIT>
		     <FSET? ,PRSI ,WEAPONBIT>>
		<COND (<IN? ,WINNER ,PRSO>
		       <TELL
"Keine gute Idee, besonders da du dich darin befindest." CR>
		       <RTRUE>)>
		<REMOVE-CAREFULLY ,PRSO>
		<TELL "Geschickt schneidest du mit " D ,PRSI " durch " D ,PRSO
" in zahllose Splitter, die davonwehen." CR>)
	       (<NOT <FSET? ,PRSI ,WEAPONBIT>>
		<TELL
"Die \"Schneide\" von " D ,PRSI " ist kaum geeignet." CR>)
	       (T
		<TELL "Eine seltsame Idee, das zu zerschneiden: " D ,PRSO "...." CR>)>>

<ROUTINE V-DEFLATE ()
	 <TELL "Nun komm schon!" CR>>

<ROUTINE V-DIG ()
	 <COND (<NOT ,PRSI>
		<SETG PRSI ,HANDS>)>
	 <COND (<EQUAL? ,PRSI ,SHOVEL>
		<TELL "Es gibt keinen Grund, hier zu graben." CR>
		<RTRUE>)>
	 <COND (<FSET? ,PRSI ,TOOLBIT>
		<TELL "Graben mit " D ,PRSI " ist langsam und mühsam." CR>)
	       (T
		<TELL "Graben mit " D ,PRSI " ist albern." CR>)>>

<ROUTINE V-ECHO ("AUX" LST MAX (ECH 0) CNT)
	 #DECL ((LST) <PRIMTYPE VECTOR> (MAX CNT ECH) FIX)
	 <COND (<G? <GETB ,P-LEXV ,P-LEXWORDS> 0>
		<SET LST <REST
			  ,P-LEXV
			  <* <GETB ,P-LEXV ,P-LEXWORDS> ,P-WORDLEN>>>
		<SET MAX <- <+ <GETB .LST 0> <GETB .LST 1>> 1>>
		<REPEAT ()
		   <COND (<G? <SET ECH <+ .ECH 1>> 2>
			  <TELL "..." CR>
			  <RETURN>)
			 (T
			  <SET CNT <- <GETB .LST 1> 1>>
			  <REPEAT ()
			     <COND (<G? <SET CNT <+ .CNT 1>> .MAX>
				    <RETURN>)
				   (T
				    <PRINTC <GETB ,P-INBUF .CNT>>)>>
			  <TELL " ">)>>)
	       (T <TELL "Echo Echo ..." CR>)>>

<ROUTINE V-EXORCISE ()
	 <TELL "Was für eine bizarre Idee!" CR>>

<ROUTINE V-FROBOZZ ()
	 <TELL
"Die FROBOZZ Corporation hat dieses Verlies erschaffen, besitzt es und betreibt es." CR>>

<ROUTINE V-HATCH ()
	 <TELL "Bizarr!" CR>>

<ROUTINE V-INFLATE ()
	 <TELL "Wie willst du das aufblasen?" CR>>

<ROUTINE V-KICK () <HACK-HACK "Treten: ">>

<ROUTINE V-LAUNCH ()
	 <COND (<FSET? ,PRSO ,VEHBIT>
		<TELL "Du kannst das nicht zu Wasser lassen, indem du es bloß sagst!" CR>)
	       (T
		<TELL "Das ist ziemlich seltsam." CR>)>>

<ROUTINE V-LEAVE () <DO-WALK ,P?OUT>>

<ROUTINE V-MAKE ()
    	<TELL "Das kannst du nicht tun." CR>>

<ROUTINE V-MELT ()
	 <TELL "Es ist fraglich, ob sich " D ,PRSO " schmelzen lässt." CR>>

<ROUTINE V-MUMBLE ()
	 <TELL "Du musst lauter sprechen, wenn ich dich hören soll!" CR>>

<ROUTINE PRE-MUNG ()
	 <COND (<OR <NOT ,PRSI>
		    <NOT <FSET? ,PRSI ,WEAPONBIT>>>
		<TELL "Zerstören: " D ,PRSO " mit ">
		<COND (<NOT ,PRSI>
		       <TELL "bloßen Händen">)
		      (T
		       <TELL D ,PRSI>)>
		<TELL " ist zwecklos." CR>)>>

<ROUTINE V-MUNG ()
	 <COND (<FSET? ,PRSO ,ACTORBIT>
		<PERFORM ,V?ATTACK ,PRSO ,PRSI>
		<RTRUE>)
	       (T
		<TELL "Netter Versuch." CR>)>>

<ROUTINE V-ODYSSEUS ()
	 <COND (<AND <EQUAL? ,HERE ,CYCLOPS-ROOM>
		     <IN? ,CYCLOPS ,HERE>
		     <NOT ,CYCLOPS-FLAG>>
		<DISABLE <INT I-CYCLOPS>>
		<SETG CYCLOPS-FLAG T>
		<TELL
"Als der Zyklop den Namen des Todfeinds seines Vaters hört, flieht er und
reißt dabei die Wand im Osten des Raumes nieder." CR>
	       <SETG MAGIC-FLAG T>
	       <FCLEAR ,CYCLOPS ,FIGHTBIT>
	       <REMOVE-CAREFULLY ,CYCLOPS>)
	       (T
		<TELL "War das nicht ein Seefahrer?" CR>)>>

<ROUTINE V-OIL ()
	 <TELL "Du füllst vermutlich auch Spinat in deinen Benzintank." CR>>

<ROUTINE V-OVERBOARD ("AUX" LOCN)
	 <COND (<EQUAL? ,PRSI ,TEETH>
		<COND (<FSET? <SET LOCN <LOC ,WINNER>> ,VEHBIT>
		       <MOVE ,PRSO <LOC .LOCN>>
		       <TELL "Ahoi — " D ,PRSO " über Bord!" CR>)
		      (T
		       <TELL "Du befindest dich in keinem Fahrzeug!" CR>)>)
	       (<FSET? <LOC ,WINNER> ,VEHBIT>
		<PERFORM ,V?THROW ,PRSO>
		<RTRUE>)
	       (T
		<TELL "Wie bitte?" CR>)>>

<ROUTINE V-PICK () <TELL "Das kannst du nicht pflücken." CR>>

<ROUTINE V-PLAY ()
    <COND (<FSET? ,PRSO ,ACTORBIT>
	   <TELL
"Du kannst nicht damit spielen: " D ,PRSO "." CR>)
	  (ELSE <TELL "Das ist albern!" CR>)>>

<ROUTINE V-PLUG ()
	 <TELL "Das hat keine Wirkung." CR>>

<ROUTINE V-PRAY ()
	 <COND (<EQUAL? ,HERE ,SOUTH-TEMPLE>
		<GOTO ,FOREST-1>)
	       (T
		<TELL
"Wenn du nur genug betest, werden deine Gebete vielleicht erhört." CR>)>>

<ROUTINE V-PUMP ()
	 <COND (<AND ,PRSI <NOT <EQUAL? ,PRSI ,PUMP>>>
		<TELL "Aufpumpen mit " D ,PRSI "?" CR>)
	       (<IN? ,PUMP ,WINNER>
		<PERFORM ,V?INFLATE ,PRSO ,PUMP>)
	       (T
		<TELL "Es ist nicht klar, wie das gehen soll." CR>)>>

<ROUTINE V-RAPE ()
	 <TELL "Was für eine (ähm!) seltsame Idee." CR>>

<ROUTINE V-REPENT ()
	 <TELL "Es könnte durchaus schon zu spät sein!" CR>>

<ROUTINE V-SEND ()
	 <COND (<FSET? ,PRSO ,ACTORBIT>
		<TELL "Warum willst du jemanden schicken nach: " D ,PRSO "?" CR>)
	       (T
		<TELL "Das ergibt keinen Sinn." CR>)>>

<ROUTINE V-SPIN ()
	 <TELL "Das kannst du nicht drehen!" CR>>

<ROUTINE V-STAB ("AUX" W)
	 <COND (<SET W <FIND-WEAPON ,WINNER>>
		<PERFORM ,V?ATTACK ,PRSO .W>
		<RTRUE>)
	       (T
		<TELL
"Du willst wohl zustechen bei " D ,PRSO " mit deinem kleinen Finger?" CR>)>>

<ROUTINE V-STAY ()
	 <TELL "Ohne mich bist du verloren!" CR>>

<ROUTINE V-STRIKE ()
	 <COND (<FSET? ,PRSO ,ACTORBIT>
		<TELL
"Da du im Nahkampf nicht geübt bist, greifst du besser mit einer Waffe an: "
D ,PRSO "." CR>)
	       (T
		<PERFORM ,V?LAMP-ON ,PRSO>
		<RTRUE>)>>

<ROUTINE V-SWING ()
	 <COND (<NOT ,PRSI>
		<TELL "Wusch!" CR>)
	       (T
		<PERFORM ,V?ATTACK ,PRSI ,PRSO>)>>

<ROUTINE V-THROW-OFF ()
	 <TELL "Davon kannst du nichts hinunterwerfen!" CR>>

<ROUTINE V-TIE-UP ()
	 <TELL "Damit kannst du es sicher nicht festbinden!" CR>>

<ROUTINE V-TREASURE ()
	 <COND (<EQUAL? ,HERE ,NORTH-TEMPLE>
		<GOTO ,TREASURE-ROOM>)
	       (<EQUAL? ,HERE ,TREASURE-ROOM>
		<GOTO ,NORTH-TEMPLE>)
	       (T
		<TELL "Nichts geschieht." CR>)>>

<ROUTINE V-WIN ()
	 <TELL "Natürlich!" CR>>

<ROUTINE V-WIND ()
	 <TELL "Das kannst du nicht aufziehen: " D ,PRSO "." CR>>

<ROUTINE V-WISH ()
	 <TELL "Mit etwas Glück geht dein Wunsch in Erfüllung." CR>>

<ROUTINE V-ZORK () <TELL "Zu deinen Diensten!" CR>>

<ROUTINE LKP (ITM TBL "AUX" (CNT 0) (LEN <GET .TBL 0>))
	 <REPEAT ()
		 <COND (<G? <SET CNT <+ .CNT 1>> .LEN>
			<RFALSE>)
		       (<EQUAL? <GET .TBL .CNT> .ITM>
			<COND (<EQUAL? .CNT .LEN> <RFALSE>)
			      (T
			       <RETURN <GET .TBL <+ .CNT 1>>>)>)>>>

<GLOBAL SWIMYUKS
	<LTABLE 0 "Im Verlies kannst du nicht schwimmen.">>

<GLOBAL DUMMY
	<LTABLE 0
		"Sieh dich um."
	        "Dafür ist es zu spät."
	        "Lass deine Augen untersuchen.">>
