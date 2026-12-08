;"Shared Zork scenery and stock characters.
  (c) Copyright 1983 Infocom, Inc. See LICENSE-ZORK-MIT."

<OBJECT BLESSINGS
	(IN GLOBAL-OBJECTS)
	(SYNONYM BLESSINGS GRACES)
	(DESC "Glück")
	(FLAGS NDESCBIT)>

<OBJECT SAILOR
	(IN GLOBAL-OBJECTS)
	(SYNONYM SAILOR FOOTPAD AVIATOR)
	(DESC "Seemann")
	(FLAGS NDESCBIT)
	(ACTION SAILOR-FCN)>

<ROUTINE SAILOR-FCN ()
	  <COND (<VERB? TELL>
		 <SETG P-CONT <>>
		 <SETG QUOTE-FLAG <>>
		 <TELL "So kannst du nicht mit dem Seemann sprechen." CR>)
		(<VERB? EXAMINE>
		 <TELL
"Weit und breit ist kein Seemann zu sehen." CR>)
		(<VERB? HELLO>
		 <SETG HS <+ ,HS 1>>
		 <COND (<0? <MOD ,HS 20>>
			<TELL
"Du scheinst dich zu wiederholen." CR>)
		       (<0? <MOD ,HS 10>>
			<TELL
"Dieser Spruch ist langsam ziemlich abgenutzt." CR>)
		       (T
			<TELL "Hier geschieht nichts." CR>)>)>>

<OBJECT GRUE
	(IN GLOBAL-OBJECTS)
	(SYNONYM GRUE)
	(ADJECTIVE LURKING SINISTER HUNGRY SILENT)
	(DESC "lauerndes Grue")
	(ACTION GRUE-FUNCTION)>

<ROUTINE GRUE-FUNCTION ()
    <COND (<VERB? EXAMINE>
	   <TELL
"Das Grue ist eine unheimliche Gestalt, die an dunklen Orten der Erde
lauert. Am liebsten frisst es Abenteurer; nur seine Angst vor dem Licht
bremst seinen unstillbaren Appetit. Noch nie hat jemand ein Grue bei
Tageslicht gesehen, und nur wenige haben seine furchterregenden Kiefer
überlebt, um davon zu erzählen." CR>)
	  (<VERB? FIND>
	   <TELL
"Hier ist kein Grue, aber bestimmt lauert mindestens eines in der
Dunkelheit ganz in der Nähe. An deiner Stelle würde ich das Licht
nicht ausgehen lassen!" CR>)
	  (<VERB? LISTEN>
	   <TELL
"Es gibt keinen Laut von sich, lauert aber stets in der Dunkelheit ganz in der Nähe." CR>)>>

<OBJECT PATHOBJ
	(IN GLOBAL-OBJECTS)
	(SYNONYM TRAIL PATH)
        (ADJECTIVE FOREST NARROW LONG WINDING)
	(DESC "Pfad")
	(FLAGS NDESCBIT)
	(ACTION PATH-OBJECT)>

<OBJECT ZORKMID
	(IN GLOBAL-OBJECTS)
	(SYNONYM ZORKMID)
	(DESC "Zorkmid")
	(ACTION ZORKMID-FUNCTION)>

<ROUTINE ZORKMID-FUNCTION ()
    <COND (<VERB? EXAMINE>
	   <TELL
"Der Zorkmid ist die Währung des Großen Unterirdischen Reiches." CR>)
	  (<VERB? FIND>
	   <TELL
"Zorkmids findest du am besten, indem du hinausgehst und nach ihnen suchst." CR>)>>
