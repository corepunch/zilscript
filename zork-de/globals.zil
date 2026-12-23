			"Generic GLOBALS file for
			    The ZORK Trilogy
		       started on 7/28/83 by MARC"

"SUBTITLE GLOBAL OBJECTS"

<OBJECT GLOBAL-OBJECTS
	(FLAGS RMUNGBIT INVISIBLE TOUCHBIT SURFACEBIT TRYTAKEBIT
	       OPENBIT SEARCHBIT TRANSBIT ONBIT RLANDBIT FIGHTBIT
	       STAGGERED WEARBIT)>

<OBJECT LOCAL-GLOBALS
	(IN GLOBAL-OBJECTS)
	(SYNONYM ZZMGCK)
	(DESCFCN PATH-OBJECT)
        (GLOBAL GLOBAL-OBJECTS)
	(ADVFCN 0)
	(FDESC "F")
	(LDESC "F")
	(PSEUDO "FOOBAR" V-WALK)
	(CONTFCN 0)
	(VTYPE 1)
	(SIZE 0)
	(CAPACITY 0)>

;"Yes, this synonym for LOCAL-GLOBALS needs to exist... sigh"

<OBJECT ROOMS
	(IN TO ROOMS)>

<OBJECT INTNUM
	(IN GLOBAL-OBJECTS)
	(SYNONYM INTNUM)
	(FLAGS TOOLBIT)
	(DESC "Zahl")>

<OBJECT PSEUDO-OBJECT
	(IN LOCAL-GLOBALS)
	(DESC "Pseudogegenstand")
	(ACTION CRETIN-FCN)>

<OBJECT IT
	(IN GLOBAL-OBJECTS)
	(SYNONYM IT THEM)
	(DESC "Gegenstand")
	(FLAGS NDESCBIT TOUCHBIT)>

;"HIM and HER mean the last person a command involved (P-HIM-OR-HER), not
  the last object: \"show the letter to her\" addresses Lady Ashworth."
<OBJECT HIM-OR-HER
	(IN GLOBAL-OBJECTS)
	(SYNONYM HIM HER)
	(DESC "Person")
	(FLAGS NDESCBIT TOUCHBIT)>

<OBJECT NOT-HERE-OBJECT
	(DESC "Gegenstand" ;"[not here]")
	(ACTION NOT-HERE-OBJECT-F)>

<ROUTINE NOT-HERE-OBJECT-F ("AUX" TBL (PRSO? T) OBJ)
	 ;"This COND is game independent (except the TELL)"
	 <COND (<AND <EQUAL? ,PRSO ,NOT-HERE-OBJECT>
		     <EQUAL? ,PRSI ,NOT-HERE-OBJECT>>
		<TELL "Diese Dinge sind nicht hier!" CR>
		<RTRUE>)
	       (<EQUAL? ,PRSO ,NOT-HERE-OBJECT>
		<SET TBL ,P-PRSO>)
	       (T
		<SET TBL ,P-PRSI>
		<SET PRSO? <>>)>
	 ;"Here is the default “cant see any” printer"
	 <SETG P-CONT <>>
	 <SETG QUOTE-FLAG <>>
	 <COND (<EQUAL? ,WINNER ,PLAYER>
		<TELL "Hier kannst du nichts davon sehen: ">
		<NOT-HERE-PRINT .PRSO?>
		<TELL "!" CR>)
	       (T
		<TELL D ,WINNER " wirkt verwirrt. \"Ich sehe hier nichts davon: ">
		<NOT-HERE-PRINT .PRSO?>
		<TELL "!\"" CR>)>
	 <RTRUE>>

<ROUTINE NOT-HERE-PRINT (PRSO?)
 <COND (,P-OFLAG
	<COND (,P-XADJ <PRINTB ,P-XADJN>)>
	<COND (,P-XNAM <PRINTB ,P-XNAM>)>)
       (.PRSO?
	<BUFFER-PRINT <GET ,P-ITBL ,P-NC1> <GET ,P-ITBL ,P-NC1L> <>>)
       (T
	<BUFFER-PRINT <GET ,P-ITBL ,P-NC2> <GET ,P-ITBL ,P-NC2L> <>>)>>


/^L

"Objects shared by all three Zorks go here"


<OBJECT STAIRS
	(IN LOCAL-GLOBALS)
	(SYNONYM STAIRS STEPS STAIRCASE STAIRWAY TREPPE STUFEN TREPPEN)
	(ADJECTIVE STONE DARK MARBLE FORBIDDING STEEP)
	(DESC "Treppe")
	(FLAGS NDESCBIT CLIMBBIT PLURALBIT)
	(ACTION STAIRS-F)>

<ROUTINE STAIRS-F ()
	 <COND (<VERB? THROUGH>
		<TELL
"Sag, ob du hinauf oder hinuntergehen möchtest." CR>)>>


<OBJECT GROUND
	(IN GLOBAL-OBJECTS)
	(SYNONYM GROUND SAND DIRT FLOOR BODEN FUSSBODEN FUßBODEN)
	(DESC "Boden")
	(ACTION GROUND-FUNCTION)>

<ROUTINE GROUND-FUNCTION ()
	 <COND (<AND <VERB? LOOK-ON EXAMINE> <EQUAL? ,PRSO ,GROUND>>
	        <TELL "Am Boden fällt dir nichts Besonderes auf." CR>)
	       (<AND <VERB? PUT PUT-ON>
		     <EQUAL? ,PRSI ,GROUND>>
		<PERFORM ,V?DROP ,PRSO>
		<RTRUE>)
	       (<VERB? DIG>
		<TELL "Der Boden ist hier zu hart zum Graben." CR>)>>


<OBJECT LUNGS
	(IN GLOBAL-OBJECTS)
	(SYNONYM LUNGS AIR MOUTH BREATH)
	(DESC "Luftstoß")
	(FLAGS NDESCBIT)>

<OBJECT ME
	(IN GLOBAL-OBJECTS)
	(SYNONYM ME MYSELF SELF CRETIN)
	(DESC "du selbst")
	(FLAGS ACTORBIT)
	(ACTION CRETIN-FCN)>

<ROUTINE CRETIN-FCN ()
	 <COND (<VERB? TELL>
		<SETG P-CONT <>>
		<SETG QUOTE-FLAG <>>
		<TELL
"Mit sich selbst zu sprechen gilt als Zeichen eines bevorstehenden Nervenzusammenbruchs." CR>)
	       (<AND <VERB? GIVE>
		     <EQUAL? ,PRSI ,ME>>
		<PERFORM ,V?TAKE ,PRSO>
		<RTRUE>)
	       (<VERB? MAKE>
		<TELL "Das kannst nur du tun." CR>)
	       (<VERB? DISEMBARK>
		<TELL "Das musst du allein tun." CR>)
	       (<VERB? EAT>
		<TELL "Sich selbst zu verspeisen ist keine Lösung." CR>)
	       (<VERB? ATTACK MUNG>
		<COND (<AND ,PRSI <FSET? ,PRSI ,WEAPONBIT>>
		       <JIGS-UP "Wenn du darauf bestehst ... Puff, du bist tot!">)
		      (T
		       <TELL "Selbstmord ist keine Lösung." CR>)>)
	       (<VERB? THROW>
		<COND (<==? ,PRSO ,ME>
		       <TELL
"Warum gehst du nicht einfach wie andere Leute?" CR>)>)
	       (<VERB? TAKE>
		<TELL "Wie romantisch!" CR>)
	       (<VERB? EXAMINE>
		<TELL
"Das ist schwierig, solange deine Augen nicht greifen können." CR>)>>


<OBJECT ADVENTURER
	(SYNONYM ADVENTURER)
	(DESC "du selbst")
	(FLAGS NDESCBIT INVISIBLE SACREDBIT ACTORBIT)
	(STRENGTH 0)
	(ACTION 0)>


<ROUTINE PATH-OBJECT ()
	 <COND (<VERB? TAKE FOLLOW>
		<TELL "Du musst eine Richtung angeben." CR>)
	       (<VERB? FIND>
		<TELL "Dabei kann ich dir nicht helfen ..." CR>)
	       (<VERB? DIG>
		<TELL "Keine Chance." CR>)>>


<OBJECT HANDS
	(IN GLOBAL-OBJECTS)
	(SYNONYM PAIR HANDS HAND)
	(ADJECTIVE BARE)
	(DESC "Hände")
	(FLAGS NDESCBIT TOOLBIT)>
