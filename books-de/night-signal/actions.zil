<SYNTAX HINT = V-NIGHT-HINT>
<SYNTAX CLUEWHERE = V-NIGHT-HINT-WHERE>
<SYNTAX CLUEHOW = V-NIGHT-HINT-HOW>
<SYNTAX CLUESAY = V-NIGHT-HINT-SAY>
<SYNONYM HINT TIPP HINWEIS>
<SYNONYM FIT SETZE MONTIERE>
<SYNONYM USE BENUTZE VERWENDE>
<SYNONYM TIE BINDE>
<SYNTAX TIE OBJECT OBJECT = V-TIE>
<SYNONYM DOWN HINUNTER>
<SYNONYM PUSH DRÜCK DRUECK>
<SYNONYM BROADCAST SENDE>
<SYNTAX FIT OBJECT (HELD HAVE) IN OBJECT = V-PUT PRE-PUT>
<SYNTAX USE OBJECT ON OBJECT = V-NIGHT-USE>
<SYNTAX TALK IN OBJECT = V-NIGHT-SPEAK>
<SYNTAX BROADCAST = V-NIGHT-BROADCAST>
<SYNTAX TURN OBJECT (FIND TURNBIT) = V-NIGHT-TURN>

<SYNTAX SHOW OBJECT (HELD HAVE) TO OBJECT (FIND ACTORBIT) = V-SHOW>
<SYNTAX TAKE OFF OBJECT = V-NIGHT-UNWEAR>
<SYNTAX TAKE OBJECT OFF = V-NIGHT-UNWEAR>
<SYNONYM OFF AB>
<SYNONYM LUBRICATE ÖLE OELE>
<SYNONYM WAVE SCHWENKE SCHWENK>
<SYNONYM WEAR TRAGE>
<SYNTAX SETZ OBJECT ON = V-WEAR>
<SYNTAX SHOW OBJECT (FIND ACTORBIT) OBJECT (HELD HAVE) = V-SHOW>
<SYNTAX SCHALTE OBJECT FROM = V-LAMP-OFF>
<SYNTAX SCHALTE OBJECT = V-LAMP-ON>

<GLOBAL GRILLE-OILED <>>
<GLOBAL AERIAL-OILED <>>
<GLOBAL IVO-SAW-LIGHT <>>
<GLOBAL TURNOUT-MARKED <>>
<GLOBAL HEADSET-WORN <>>
<GLOBAL CRANK-SEATED <>>
<GLOBAL VAULT-DRAINED <>>
<GLOBAL FUSE-SEATED <>>
<GLOBAL COIL-SEATED <>>
<GLOBAL ROPE-TIED <>>
<GLOBAL AERIAL-RAISED <>>
<GLOBAL CROSSING-OPEN <>>
<GLOBAL BROADCAST-SENT <>>
<GLOBAL HINT-STAGE 0>
<GLOBAL HINT-LEVEL 0>

<ROUTINE GO ()
	<VOC-EXACT "und" "and">
	<VOC-EXACT "ersatzsicherung" "sicherung">
	<VOC-EXACT "kupferspule" "spule">
	<VOC-EXACT-FIRST "drücke" "push">
	<VOC-EXACT "ins" "in">
	<VOC-EXACT "am" "on">
	<V-VERSION> <CRLF>
	<SETG COMPACT-ROOM-LISTS T>
	<SETG HERE ,GATEHOUSE> <SETG VERBOSE T> <SETG LIT T>
	<SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
	<STORY-SOUND "thunder">
	<TELL "Die Brücke im Tal ist eingestürzt, und ein Bus fährt darauf zu. Bring die Funkstation wieder auf Sendung und warne den Fahrer." CR CR>
	<TELL D ,HERE CR>
	<V-LOOK> <MAIN-LOOP> <AGAIN>>

<GLOBAL RIDGE-CHECKED <>>
<ROUTINE RIDGE-REPORT ()
    <STORY-SOUND "static"> <STORY-SPEECH "ivo" "Ich habe dein Licht gesehen. Ich bin zur Kurve hinuntergegangen. Dahinter fehlt die Straße, aber die Schotterbucht ist trocken."> <CRLF> <RTRUE>>

<ROUTINE I-RIDGE-REPORT ()
    <DISABLE <INT I-RIDGE-REPORT>>
    <SETG RIDGE-CHECKED T>
    <COND (<EQUAL? ,HERE ,LOOKOUT ,GATEHOUSE> <CRLF> <RIDGE-REPORT>) (T <RFALSE>)>>

<ROUTINE GATEHOUSE-F (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <COND (,FUSE-SEATED <TELL "Ein Lichtstreifen fällt unter der Relaistür hindurch. ">)
                 (T <TELL "In der Funkstation ist das Licht ausgefallen. ">)>
           <TELL <GETP ,HERE ,P?LDESC> CR> <RTRUE>)>>

<ROUTINE DRAIN-LANDING-F (RARG)
    <COND (<EQUAL? .RARG ,M-LOOK>
           <TELL <GETP ,HERE ,P?LDESC> " ">
           <COND (<FSET? ,GRILLE ,OPENBIT> <TELL "Das Gitter steht offen. Eine Leiter führt hinunter zur Schleuse." CR>)
                 (T <TELL "Unter einem Gitter führt ein Schacht nach unten." CR>)> <RTRUE>)>>

<ROUTINE VALLEY-MAP-F ()
    <COND (<VERB? EXAMINE READ SEARCH>
           <COND (,TURNOUT-MARKED <TELL "Ein dicker Bleistiftkreis umschließt den letzten Schotterplatz vor der Kurve. Daneben hat Mina die drei Stopptöne notiert." CR>)
                 (T <TELL "Hinter der Kurve ist die Straße vom Grat aus nicht mehr zu sehen. Wo die Buslinie verlaufen müsste, ist das Papier fast durchgerieben." CR>)> <RTRUE>)
          (<VERB? TAKE MOVE> <TELL "Mina hält die Ecken mit beiden Ellbogen fest." CR> <RTRUE>)>>

<ROUTINE RADIO-F ()
    <COND (<AND <VERB? LISTEN> ,RIDGE-CHECKED> <RIDGE-REPORT>)
          (<VERB? LISTEN>
	       <STORY-SOUND "static"> <TELL "Minas Stimme kommt als Flüstern durch. ">
	       <STORY-SPEECH "whisper" "Ich bin im Studio. Der Bus ist schon auf der Talstraße. Ich bleibe am Mikrofon."> <CRLF> <RTRUE>)
	      (<VERB? EXAMINE> <TELL "Das Funkgerät hat eine eigene Batterie. Aus dem Lautsprecher kommen drei Klopfzeichen, dann ist es still." CR> <RTRUE>)>>

<ROUTINE RECEIVER-F ()
    <COND (<AND <VERB? LISTEN> ,RIDGE-CHECKED> <RIDGE-REPORT>)
          (<VERB? LISTEN>
	       <STORY-SOUND "static"> <TELL "Ivo vom Straßendienst antwortet. ">
	       <COND (,IVO-SAW-LIGHT <STORY-SPEECH "ivo" "Ich habe dein Licht gesehen. Ich weiß jetzt, wo ich euch nachher finde.">)
	             (T <STORY-SPEECH "ivo" "Wir sind auf dem Grat. Wir sehen den Bus, aber er sieht uns nicht. Den Sender kann der Fahrer empfangen.">)> <CRLF> <RTRUE>)
	      (<VERB? EXAMINE> <TELL "Der Empfänger hat einen Lautsprecher und keine Sprechtaste. Er empfängt den Straßendienst." CR> <RTRUE>)>>

<ROUTINE PUMP-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	       <TELL <GETP ,HERE ,P?LDESC> " ">
	       <COND (,VAULT-DRAINED <TELL "Die Stufen zum Kabelkeller liegen frei." CR>)
	             (T <TELL "Die Stufen zum Kabelkeller stehen unter Wasser." CR>)>
	       <RTRUE>)>>

<ROUTINE BOARD-F ()
	<COND (<VERB? PUSH MOVE>
	       <COND (,CROSSING-OPEN <TELL "Das Brett liegt schon über der Lücke." CR>)
                 (<EQUAL? ,HERE ,LOOKOUT> <TELL "Das Brett ist auf der anderen Seite. Von hier aus erreichst du es nicht." CR>)
	             (T <SETG CROSSING-OPEN T>
	                <STORY-SOUND "clank"> <TELL "Das Brett schwenkt aus und schlägt auf dem anderen Absatz auf. Der Weg zum Ausguck ist frei." CR>)>
	       <RTRUE>)
	      (<AND <VERB? EXAMINE> ,CROSSING-OPEN> <TELL "Beide Enden liegen auf Stein. Stiefelspuren ziehen sich über das nasse Holz." CR> <RTRUE>)
          (<AND <VERB? EXAMINE> <EQUAL? ,HERE ,LOOKOUT>> <TELL "Das Scharnier sitzt auf der Stationsseite. Von dort lässt sich das Brett über die Lücke schwenken." CR> <RTRUE>)
	      (<VERB? EXAMINE> <TELL "Ein Ende hängt in einem Scharnier. Das andere reicht bis zum gegenüberliegenden Absatz." CR> <RTRUE>)>>

<ROUTINE METER-F ()
	<COND (<VERB? EXAMINE READ> <TELL "Die Batterie liefert noch Strom. Das Kabel führt weiter zur Schalttafel." CR> <RTRUE>)>>

<ROUTINE SEAT-PART (PART FIXTURE)
	<MOVE .PART .FIXTURE>
	<FCLEAR .PART ,TAKEBIT>
	<FSET .PART ,NDESCBIT>>

<ROUTINE V-NIGHT-USE ()
	<COND (<EQUAL? ,PRSI ,SOCKET ,PANEL ,RACK> <SEAT-NIGHT-PART>)
	      (<EQUAL? ,PRSO ,OILCAN> <OIL-FIXTURE ,PRSI>)
	      (<EQUAL? ,PRSI ,AERIAL> <ATTACH-ROPE>)
	      (<EQUAL? ,PRSI ,GRILLE> <RELEASE-GRILLE ,PRSO>)
	      (<EQUAL? ,PRSI ,SIGNAL-LAMP> <LOAD-SIGNAL-LAMP ,PRSO>)
	      (T <TELL "Diese Teile greifen nicht ineinander." CR> <RTRUE>)>>

<ROUTINE SEAT-NIGHT-PART ()
	<COND (<NOT <HELD? ,PRSO>> <TELL "Du musst es in der Hand halten." CR>)
	      (<EQUAL? ,PRSI ,SOCKET>
	       <COND (,CRANK-SEATED <TELL "Es sitzt schon fest." CR>)
	             (<NOT <EQUAL? ,PRSO ,CRANK>> <TELL "Das passt nicht in die Vierkantöffnung." CR>)
	             (T <SEAT-PART ,CRANK ,SOCKET> <SETG CRANK-SEATED T>
	                <STORY-SOUND "clank"> <TELL "Das Vierkantende passt. Die Kurbel rastet ein." CR>)>)
	      (<EQUAL? ,PRSI ,PANEL>
	       <COND (,FUSE-SEATED <TELL "Es sitzt schon fest." CR>)
	             (<NOT <EQUAL? ,PRSO ,FUSE>> <TELL "In die Klammer gehört eine Keramiksicherung. Das hier gibt keinen Kontakt." CR>)
	             (T <SEAT-PART ,FUSE ,PANEL> <SETG FUSE-SEATED T>
	                <STORY-SOUND "clank"> <TELL "Die Sicherung schnappt in die Klammer. Das Relais zieht an." CR>)>)
	      (<EQUAL? ,PRSI ,RACK>
	       <COND (,COIL-SEATED <TELL "Es sitzt schon fest." CR>)
	             (<NOT <EQUAL? ,PRSO ,COIL>> <TELL "Das passt nicht auf die beiden Stifte." CR>)
	             (T <SEAT-PART ,COIL ,RACK> <SETG COIL-SEATED T>
	                <STORY-SOUND "clank"> <TELL "Die Kupferspule gleitet über die Stifte. Das Relais klickt einmal." CR>)>)>
	<RTRUE>>

<ROUTINE DRAIN-VAULT ()
	<COND (,VAULT-DRAINED <TELL "Der Schieber ist oben. Das Wasser läuft darunter durch den Kanal ab." CR>)
	      (<NOT ,CRANK-SEATED> <TELL "Deine Finger rutschen an der Öffnung ab. Ohne Hebel lässt sich die Welle nicht drehen." CR>)
	      (T <SETG VAULT-DRAINED T>
	         <STORY-SOUND "water"> <TELL "Der Schieber hebt sich. Wasser rauscht in den Kanal. Der Kabelkeller läuft leer." CR>)>
	<RTRUE>>

<ROUTINE V-NIGHT-TURN ()
	<COND (<OR <EQUAL? ,PRSO ,SOCKET> <AND <EQUAL? ,PRSO ,CRANK> <IN? ,CRANK ,SOCKET>>>
	       <DRAIN-VAULT>)
	      (T <PRE-TURN>)>>

<ROUTINE CRANK-F ()
	<COND (<AND <VERB? TURN> <IN? ,CRANK ,SOCKET>> <DRAIN-VAULT>)>>

<ROUTINE SOCKET-F ()
	<COND (<AND <VERB? PUT> <EQUAL? ,PRSI ,SOCKET>> <SEAT-NIGHT-PART>)
	      (<VERB? TURN OPEN> <DRAIN-VAULT>)
	      (<VERB? EXAMINE>
	       <COND (,VAULT-DRAINED <TELL "Der Schieber ist oben. Das Wasser läuft darunter durch den Kanal ab." CR>)
	             (,CRANK-SEATED <TELL "Die Kurbel steckt in der Vierkantöffnung. Der Schieber ist noch geschlossen." CR>)
	             (T <TELL "Die Welle hat eine Vierkantöffnung. Der Schieber hält das Wasser zurück." CR>)>
	       <RTRUE>)>>

<ROUTINE PANEL-F ()
	<COND (<AND <VERB? PUT> <EQUAL? ,PRSI ,PANEL>> <SEAT-NIGHT-PART>)
	      (<VERB? EXAMINE>
	       <COND (,FUSE-SEATED <TELL "Die Sicherung sitzt. Das Relais bekommt Strom." CR>)
	             (T <TELL "Eine Keramiksicherung ist in der Mitte gebrochen. Eine Federklammer ist frei." CR>)>
	       <RTRUE>)>>

<ROUTINE RACK-F ()
	<COND (<AND <VERB? PUT> <EQUAL? ,PRSI ,RACK>> <SEAT-NIGHT-PART>)
	      (<VERB? EXAMINE>
	       <COND (,COIL-SEATED <TELL "Die Spule sitzt auf beiden Stiften. Das Kabel zur Antenne ist angeschlossen." CR>)
	             (T <TELL "Die Fassung hat zwei Messingstifte. Die Spule fehlt." CR>)>
	       <RTRUE>)>>

<ROUTINE ATTACH-ROPE ()
	<COND (,ROPE-TIED <TELL "Das Seil läuft vom Haken der Antenne über die Rolle." CR>)
	      (<NOT <EQUAL? ,PRSO ,TETHER>> <TELL "Das hält am Haken nicht." CR>)
	      (<NOT <HELD? ,TETHER>> <TELL "Du musst es in der Hand halten." CR>)
	      (T <MOVE ,TETHER ,MAST> <FCLEAR ,TETHER ,TAKEBIT> <SETG ROPE-TIED T>
	         <TELL "Die Schlaufe greift um den Haken. Du führst das freie Ende über die Rolle." CR>)>
	<RTRUE>>

<ROUTINE AERIAL-F ()
	<COND (<AND <VERB? TIE> <EQUAL? ,PRSI ,AERIAL>> <ATTACH-ROPE>)
	      (<VERB? MOVE> <TELL "Der Arm hängt zu weit über der Kante, um ihn mit der Hand zu erreichen." CR> <RTRUE>)
	      (<VERB? EXAMINE>
	       <COND (,AERIAL-RAISED <TELL "Der Antennenarm steht frei über dem Dach. Die Sperre hält ihn oben." CR>)
	             (,ROPE-TIED <TELL "Das Seil läuft vom Haken der Antenne über die Rolle." CR>)
	             (T <TELL "Unter einer Seilrolle hängt ein loser Antennenarm. Am Ende sitzt ein Haken." CR>)>
	       <RTRUE>)>>

<ROUTINE TETHER-F ()
	<COND (<AND <VERB? MOVE> ,ROPE-TIED>
	       <COND (,AERIAL-RAISED <TELL "Der Antennenarm steht frei über dem Dach. Die Sperre hält ihn oben." CR>)
	             (T <SETG AERIAL-RAISED T>
	                <COND (,AERIAL-OILED <TELL "Das geölte Scharnier dreht sich lautlos. Die Sperre hält die Antenne über dem Dach." CR>)
	                      (T <STORY-SOUND "clank"> <TELL "Die Antenne steigt. Die Sperre schnappt ein. Der Arm steht frei über dem Dach." CR>)>)>
	       <RTRUE>)
	      (<VERB? EXAMINE> <TELL "An einem Ende ist eine Schlaufe. Das andere Ende ist lang genug zum Ziehen." CR> <RTRUE>)>>

<ROUTINE MINA-F ()
	<COND (<VERB? EXAMINE> <TELL "Mina tippt auf die Straße auf der Karte." CR> <RTRUE>)
	      (<VERB? TELL ASK LISTEN>
	       <COND (<AND ,FUSE-SEATED ,COIL-SEATED ,AERIAL-RAISED>
	              <TELL "Mina legt ihren Stift neben die Karte. "> <STORY-SPEECH "mina" "Das Signal steht. Ein Knopf sendet den Warnton. Oder du sagst es ihnen selbst.">)
	             (T <TELL "Mina tippt auf die Straße auf der Karte. "> <STORY-SPEECH "mina" "Das ist die Kurve vor der Brücke. Sie müssen das Wasser nicht sehen, wenn sie uns vorher hören.">)>
	       <CRLF> <RTRUE>)>>

<ROUTINE SIREN-F ()
	<COND (<VERB? PUSH> <SEND-WARNING T>)
	      (<VERB? EXAMINE> <TELL "Die drei Punkte stehen für das Hochwasserzeichen. Es ertönt auf allen Empfängern des Kanals." CR> <RTRUE>)>>

<ROUTINE MIC-F ()
	<COND (<VERB? PUSH> <SEND-WARNING <>>)
	      (<VERB? EXAMINE> <TELL "Die Sprechtaste überträgt deine Stimme an alle, die den Sender eingestellt haben." CR> <RTRUE>)>>

<ROUTINE V-NIGHT-SPEAK ()
	<COND (<EQUAL? ,PRSO ,MIC> <SEND-WARNING <>>)
	      (T <TELL "Das ist kein Mikrofon." CR> <RTRUE>)>>

<ROUTINE V-NIGHT-BROADCAST ()
	<COND (<EQUAL? ,HERE ,STUDIO> <SEND-WARNING <>>)
	      (T <TELL "Das Mikrofon steht im Studio." CR> <RTRUE>)>>

<ROUTINE SEND-WARNING (USE-TONE)
	<COND (<NOT ,FUSE-SEATED> <TELL "Das Studio hat keinen Sendestrom. Die Sicherungsklammer im Schaltraum ist frei." CR>)
	      (<NOT ,COIL-SEATED> <TELL "Das Studio hat Strom, aber das Relais überträgt das Signal nicht. Die Spule fehlt." CR>)
	      (<NOT ,AERIAL-RAISED> <TELL "Das Signal kommt nur bis zum Dach. Die Antenne liegt noch auf den Ziegeln." CR>)
	      (T
	       <COND (.USE-TONE <STORY-SOUND "warning"> <STORY-SOUND "warning"> <STORY-SOUND "warning">
	              <TELL "Drei Warntöne ziehen durchs Tal. Die Lichter des Busses bleiben an der Kurve stehen." CR>)
	             (T <TELL "Du drückst die Taste. Brücke weg. An der Kurve anhalten. Als du loslässt, bleiben die Lichter des Busses stehen." CR>)>
	       <STORY-SOUND "static"> <TELL "Über Funk meldet sich eine Stimme. ">
	       <STORY-SPEECH "ivo" "Der Bus steht. Alle sind in Sicherheit. Wer auch immer den Sender wieder flottgemacht hat, wir haben dich gehört."> <CRLF>
	       <COND (,TURNOUT-MARKED <STORY-SPEECH "ivo" "Der Straßendienst kommt gerade an der Schotterbucht an."> <CRLF>)>
	       <TELL "Mina markiert den Bus auf der Karte und reicht dir den Stift. Für den Rest der Nacht gehört die Station dir." CR> <SETG BROADCAST-SENT T> <FINISH>)>
	<RTRUE>>

<ROUTINE NIGHT-HINT-STAGE ()
	<COND (<AND <NOT ,VAULT-DRAINED> <NOT ,CRANK-SEATED> <NOT <HELD? ,CRANK>>> 1)
	      (<AND <NOT ,VAULT-DRAINED> <NOT ,CRANK-SEATED>> 2)
	      (<NOT ,VAULT-DRAINED> 3)
	      (<AND <NOT ,COIL-SEATED> <NOT <HELD? ,COIL>>> 4)
	      (<NOT ,COIL-SEATED> 5)
	      (<AND <NOT ,FUSE-SEATED> <NOT <HELD? ,FUSE>>> 6)
	      (<NOT ,FUSE-SEATED> 7)
	      (<AND <NOT ,AERIAL-RAISED> <NOT ,ROPE-TIED> <NOT <HELD? ,TETHER>>> 8)
	      (<AND <NOT ,AERIAL-RAISED> <NOT ,ROPE-TIED>> 9)
	      (<NOT ,AERIAL-RAISED> 10)
	      (T 11)>>

<CONSTANT NIGHT-HINT-1
	<PTABLE "An der Schleusenwelle fehlt der Griff."
	        "Das Werkzeuglager liegt westlich vom Pförtnerhaus."
	        "Heb die eiserne Kurbel auf."
	        "Nimm die Kurbel.">>

<CONSTANT NIGHT-HINT-2
	<PTABLE "Das Vierkantende der Kurbel ist ein Hinweis."
	        "Die Schleuse liegt südlich vom Pumpenraum."
	        "Setz die Kurbel in die Vierkantöffnung."
	        "Steck die Kurbel in die Öffnung.">>

<CONSTANT NIGHT-HINT-3
	<PTABLE "Mit der Kurbel lässt sich der Schieber bewegen."
	        "Die Kurbel steckt an der Schleuse."
	        "Dreh die eingesetzte Kurbel, damit der Schieber hochgeht."
	        "Drehe die Kurbel.">>

<CONSTANT NIGHT-HINT-4
	<PTABLE "Unter Wasser war ein Ersatzteil unerreichbar."
	        "Der Kabelkeller liegt westlich vom Pumpenraum."
	        "Hol die trockene Kupferspule vom obersten Regal."
	        "Nimm die Spule.">>

<CONSTANT NIGHT-HINT-5
	<PTABLE "Die Spule kann eine Lücke auf dem Signalweg schließen."
	        "Der Relaisraum liegt östlich vom Schaltraum."
	        "Setz die Kupferspule auf die beiden Messingstifte."
	        "Steck die Spule in die Fassung.">>

<CONSTANT NIGHT-HINT-6
	<PTABLE "In der Schalttafel ist eine Sicherung gebrochen."
	        "Der Batterieraum liegt östlich von der Werkstatt."
	        "Heb die Ersatzsicherung neben dem Messgerät auf."
	        "Nimm die Sicherung.">>

<CONSTANT NIGHT-HINT-7
	<PTABLE "An der kaputten Sicherung kommt der Strom nicht weiter."
	        "Die leere Sicherungsklammer ist im Schaltraum."
	        "Setz die Ersatzsicherung in die Schalttafel ein."
	        "Steck die Sicherung in die Schalttafel.">>

<CONSTANT NIGHT-HINT-8
	<PTABLE "Die Antenne hängt außer Reichweite, aber sie hat einen Haken."
	        "In der Werkstatt liegt ein Seil."
	        "Heb das Seil mit der Schlaufe auf."
	        "Nimm das Seil.">>

<CONSTANT NIGHT-HINT-9
	<PTABLE "Die Schlaufe passt an den Haken der Antenne."
	        "Der Maststeg liegt östlich vom oberen Flur."
	        "Befestige das Seil an der Antenne."
	        "Binde das Seil an die Antenne.">>

<CONSTANT NIGHT-HINT-10
	<PTABLE "Die Rolle lenkt das Seil um."
	        "Am Maststeg stehst du direkt bei der Antenne."
	        "Zieh am freien Ende, bis die Sperre einrastet."
	        "Ziehe das Seil.">>

<CONSTANT NIGHT-HINT-11
	<PTABLE "Die Station ist sendebereit."
	        "Das Studio liegt nördlich vom Schaltraum."
	        "Drück den Sirenenknopf oder sprich ins Mikrofon."
	        "Drücke die Sirene oder drücke das Mikrofon.">>

<CONSTANT NIGHT-HINTS
	<PTABLE NIGHT-HINT-1
	        NIGHT-HINT-2
	        NIGHT-HINT-3
	        NIGHT-HINT-4
	        NIGHT-HINT-5
	        NIGHT-HINT-6
	        NIGHT-HINT-7
	        NIGHT-HINT-8
	        NIGHT-HINT-9
	        NIGHT-HINT-10
	        NIGHT-HINT-11>>

<ROUTINE V-NIGHT-HINT () <NIGHT-HINT>>
<ROUTINE V-NIGHT-HINT-WHERE () <NIGHT-HINT 1>>
<ROUTINE V-NIGHT-HINT-HOW () <NIGHT-HINT 2>>
<ROUTINE V-NIGHT-HINT-SAY () <NIGHT-HINT 3>>

<ROUTINE NIGHT-HINT ("OPTIONAL" REQUESTED "AUX" STAGE LINES LEVEL)
	<SET STAGE <NIGHT-HINT-STAGE>>
	<COND (<NOT <EQUAL? .STAGE ,HINT-STAGE>>
	       <SETG HINT-STAGE .STAGE> <SETG HINT-LEVEL 0>)>
	<SET LEVEL <COND (<AND .REQUESTED <NOT <ZERO? ,HINT-LEVEL>>> .REQUESTED) (T ,HINT-LEVEL)>>
	<SET LINES <GET ,NIGHT-HINTS <- .STAGE 1>>>
	<TELL <GET .LINES .LEVEL> CR>
	<COND (<ZERO? .LEVEL> <TELL "Frag, wo du suchen sollst, wenn du mehr wissen möchtest." CR>)>
	<COND (<AND <L? .LEVEL 3> <NOT <L? .LEVEL ,HINT-LEVEL>>> <SETG HINT-LEVEL <+ .LEVEL 1>>)
	      (<EQUAL? .LEVEL 3> <SETG HINT-LEVEL 3>)>
	<RTRUE>>

<ROUTINE LOOKOUT-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	       <TELL <GETP ,HERE ,P?LDESC> " ">
	       <COND (,CROSSING-OPEN <TELL "Ein Brett überbrückt die Lücke." CR>)
	             (T <TELL "Der Laufsteg ist durch eine Lücke unterbrochen." CR>)>
	       <RTRUE>)>>

<ROUTINE MAST-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	       <TELL <GETP ,HERE ,P?LDESC> " ">
	       <COND (,CROSSING-OPEN <TELL "Ein Brett überbrückt die Lücke." " ">)
                   (T <TELL "An der Lücke ist ein Brett mit einem Scharnier befestigt. ">)>
	       <COND (,AERIAL-RAISED <TELL "Die Antenne steht frei über dem Dach." CR>)
	             (T <TELL "Die Antenne hängt bis aufs Dach herab." CR>)>
	       <RTRUE>)>>

<ROUTINE V-SCORE ()
	<COND (,BROADCAST-SENT <RTRUE>)
	      (T <COND (<NOT ,FUSE-SEATED> <TELL "Die Station braucht Sendestrom." CR>)>
	         <COND (<NOT ,COIL-SEATED> <TELL "Im Relais fehlt noch die Spule." CR>)>
	         <COND (<NOT ,AERIAL-RAISED> <TELL "Die Antenne muss noch hoch." CR>)>
	         <COND (<AND ,FUSE-SEATED ,COIL-SEATED ,AERIAL-RAISED>
	                <TELL "Die Station ist sendebereit. Die Warnung kann raus." CR>)>
	         <RTRUE>)>>


<ROUTINE RELEASE-GRILLE (TOOL)
	<COND (<FSET? ,GRILLE ,OPENBIT> <TELL "Das Gitter steht fest offen. Die Leiter verbindet den Ablauf mit der Schleuse." CR>)
	      (<AND <NOT <EQUAL? .TOOL <> ,ROOMS>> <NOT <HELD? .TOOL>>> <TELL "Du musst es in der Hand halten." CR>)
	      (<EQUAL? .TOOL ,SPANNER>
	       <COND (<EQUAL? ,HERE ,SLUICE> <TELL "Die Köpfe der Bolzen sitzen auf der anderen Seite." CR>)
	             (<NOT ,GRILLE-OILED> <TELL "Die Bolzen klemmen. Rost blättert vom Gewinde." CR>)
	             (T <FSET ,GRILLE ,OPENBIT> <STORY-SOUND "clank">
	                <TELL "Mit dem Schlüssel drehst du beide Bolzen los. Das Gitter schwenkt von der Leiter weg." CR>)>)
	      (<EQUAL? .TOOL ,WEDGE>
	       <COND (<NOT <EQUAL? ,HERE ,SLUICE>> <TELL "Von hier erreichst du den Spalt unter dem Riegel nicht." CR>)
	             (T <SEAT-PART ,WEDGE ,SLUICE> <FSET ,GRILLE ,OPENBIT>
	                <TELL "Der Keil klemmt unter dem Federriegel. Als du loslässt, bleibt das Gitter offen." CR>)>)
	      (<EQUAL? .TOOL <> ,ROOMS> <TELL "Das Gitter bewegt sich ein Stück und hakt dann. Die Befestigung hält noch." CR>)
	      (T <TELL "Damit bekommst du weder den Riegel noch die Bolzen los." CR>)>
	<RTRUE>>

<ROUTINE GRILLE-F ()
	<COND (<VERB? KNOCK> <STORY-SOUND "clank"> <TELL "Der Schlag hallt durch den Schacht bis zur Schleuse." CR> <RTRUE>)
	      (<VERB? OPEN> <RELEASE-GRILLE ,PRSI>)
          (<AND <VERB? CLOSE> <FSET? ,GRILLE ,OPENBIT>> <TELL "Das Gitter steht fest offen. Falls das Wasser steigt, bleibt die Leiter als Fluchtweg frei." CR> <RTRUE>)
	      (<VERB? LISTEN> <TELL "Durch den Schacht hörst du das Wasser an der Schleuse." CR> <RTRUE>)
	      (<VERB? SEARCH>
	       <COND (<FSET? ,GRILLE ,OPENBIT> <TELL "Das Gitter steht fest offen. Die Leiter verbindet den Ablauf mit der Schleuse." CR>)
	             (<EQUAL? ,HERE ,SLUICE> <TELL "Von unten siehst du einen Federriegel mit einem Spalt darunter. Die Bolzen sitzen auf der anderen Seite." CR>)
	             (,GRILLE-OILED <TELL "An den Gewinden glänzt Öl." CR>)
	             (T <TELL "Die Bolzen klemmen. Rost blättert vom Gewinde." CR>)>
	       <RTRUE>)
	      (<VERB? EXAMINE>
	       <COND (<FSET? ,GRILLE ,OPENBIT> <TELL "Das Gitter steht fest offen. Die Leiter verbindet den Ablauf mit der Schleuse." CR>)
	             (<EQUAL? ,HERE ,SLUICE> <TELL "Von unten siehst du einen Federriegel mit einem Spalt darunter. Die Bolzen sitzen auf der anderen Seite." CR>)
	             (T <TELL "Zwei verrostete Sechskantbolzen halten das Gitter fest. Gleich darunter beginnt die Leiter." CR>)>
	       <RTRUE>)>>

<ROUTINE SPANNER-F ()
	<COND (<VERB? EXAMINE> <TELL "Das Ringende passt auf einen Sechskantbolzen. Das offene Ende ist dünn genug, um hinter ein Geländer zu greifen." CR> <RTRUE>)>>

<ROUTINE WEDGE-F ()
	<COND (<VERB? EXAMINE> <TELL "Die dünne Kante ist eingedrückt. Der Keil hat schon einmal einen Federriegel offen gehalten." CR> <RTRUE>)
	      (<AND <VERB? PUT-UNDER> <EQUAL? ,PRSI ,GRILLE>> <RELEASE-GRILLE ,WEDGE>)>>

<ROUTINE OIL-FIXTURE (TARGET)
	<COND (<NOT <HELD? ,OILCAN>> <TELL "Du musst es in der Hand halten." CR>)
	      (<EQUAL? .TARGET ,GRILLE>
	       <COND (<EQUAL? ,HERE ,SLUICE> <TELL "Das Öl läuft an der Unterseite ab. Die Gewinde liegen oben." CR>)
	             (,GRILLE-OILED <TELL "An den Gewinden glänzt Öl." CR>)
	             (T <SETG GRILLE-OILED T> <TELL "Öl läuft ins Gewinde der Bolzen. Der Rost löst sich." CR>)>)
	      (<EQUAL? .TARGET ,AERIAL>
	       <COND (,AERIAL-OILED <TELL "Das Scharnier läuft schon frei." CR>)
	             (T <SETG AERIAL-OILED T>
	                <COND (,AERIAL-RAISED <TELL "Das Scharnier läuft schon frei." CR>)
	                      (T <TELL "Ein wenig Öl macht das Scharnier leichtgängig. Die Antenne muss noch hochgezogen werden." CR>)>)>)
	      (T <TELL "Ein Tropfen Öl würde dort nichts ändern." CR>)>
	<RTRUE>>

<ROUTINE OILCAN-F ()
	<COND (<VERB? EXAMINE> <TELL "Mit der schmalen Tülle kommst du an ein Gewinde oder in die Ritze eines Scharniers." CR> <RTRUE>)
	      (<AND <VERB? OIL> <EQUAL? ,PRSI ,OILCAN>> <OIL-FIXTURE ,PRSO>)>>

<ROUTINE LAMP-CELL-F ()
	<COND (<VERB? EXAMINE> <TELL "Oben ragt ein Messingkontakt heraus. Das Gehäuse ist trocken und heil." CR> <RTRUE>)
	      (<AND <VERB? TAKE> <IN? ,LAMP-CELL ,SIGNAL-LAMP>>
	       <FCLEAR ,SIGNAL-LAMP ,ONBIT> <RFALSE>)>>

<ROUTINE LOAD-SIGNAL-LAMP (CELL)
	<COND (<NOT <EQUAL? .CELL ,LAMP-CELL>> <TELL "Die Lampe hat ein schmales Fach für eine Trockenbatterie." CR>)
	      (<NOT <HELD? .CELL>> <TELL "Du musst es in der Hand halten." CR>)
	      (T <MOVE .CELL ,SIGNAL-LAMP> <TELL "Hinter der Batterie schnappt die Feder zu." CR>)>
	<RTRUE>>

<ROUTINE SIGNAL-LAMP-F ()
	<COND (<AND <VERB? PUT> <EQUAL? ,PRSI ,SIGNAL-LAMP>> <LOAD-SIGNAL-LAMP ,PRSO>)
	      (<AND <VERB? LAMP-ON> <NOT <IN? ,LAMP-CELL ,SIGNAL-LAMP>>>
	       <TELL "Der Schalter klickt. Das Batteriefach ist leer." CR> <RTRUE>)
	      (<VERB? LAMP-OFF> <V-LAMP-OFF> <RTRUE>)
	      (<VERB? EXAMINE>
	       <COND (<FSET? ,SIGNAL-LAMP ,ONBIT> <TELL "Die Blende hält den Lichtstrahl auch im Regen schmal." CR>)
	             (T <TELL "Eine Blende verengt die Linse zu einem Schlitz. Im Batteriefach sitzt eine Feder." CR>)>
	       <RTRUE>)
	      (<VERB? WAVE>
	       <COND (<NOT <FSET? ,SIGNAL-LAMP ,ONBIT>> <TELL "Die Lampe ist aus. Niemand kann das Zeichen sehen." CR>)
	             (<NOT <EQUAL? ,HERE ,LOOKOUT>> <TELL "Von hier aus trifft der Lichtstrahl nur die Stationsmauer." CR>)
	             (,IVO-SAW-LIGHT <TELL "Ivo antwortet vom Grat mit einem Lichtblitz." CR>)
	             (T <SETG IVO-SAW-LIGHT T> <ENABLE <QUEUE I-RIDGE-REPORT 3>> <TELL "Du lässt den Lichtstrahl über den Grat wandern. Ein Licht blinkt zurück. Ivo weiß jetzt, wo du bist." CR>)>
	       <RTRUE>)>>

<ROUTINE V-SHOW ()
	<TELL "Die Person erkennt darin keinen Hinweis." CR> <RTRUE>>

<ROUTINE SIGNAL-CARD-F ()
	<COND (<VERB? EXAMINE> <TELL "Das Wachs hält die Schrift trocken. Unten ist die Busstrecke als Linie eingezeichnet." CR> <RTRUE>)
	      (<VERB? READ> <TELL "Drei Töne heißen: vor der Kurve anhalten. Die Schotterbucht liegt weit genug vom Fluss entfernt." CR> <RTRUE>)
	      (<OR <AND <VERB? SHOW GIVE> <EQUAL? ,PRSI ,MINA>>
	           <AND <VERB? SHOW> <EQUAL? ,PRSO ,MINA>>>
	       <COND (,TURNOUT-MARKED <TELL "Auf Minas Karte ist die Schotterbucht schon eingekreist." CR>)
	             (T <SETG TURNOUT-MARKED T> <TELL "Mina kreist die Schotterbucht auf der Karte ein und gibt dir die Karte zurück." CR>
	                <STORY-SPEECH "mina" "Sobald wir senden, kann ich den Straßendienst zu der Bucht schicken."> <CRLF>)>
	       <RTRUE>)>>

<ROUTINE V-NIGHT-UNWEAR ()
	<TELL "Du hast ihn nicht auf." CR> <RTRUE>>

<ROUTINE HEADSET-F ()
	<COND (<VERB? EXAMINE> <TELL "In der linken Hörmuschel sitzt ein Empfänger. Am Regler steht Relaiskontrolle." CR> <RTRUE>)
	      (<VERB? WEAR>
	       <COND (<NOT <HELD? ,HEADSET>> <TELL "Du musst es in der Hand halten." CR>)
	             (,HEADSET-WORN <TELL "Du hast ihn schon auf." CR>)
	             (T <SETG HEADSET-WORN T> <TELL "Du setzt den Kopfhörer auf. Der Regen um dich herum wird leiser." CR>)>
	       <RTRUE>)
	      (<VERB? NIGHT-UNWEAR>
	       <COND (,HEADSET-WORN <SETG HEADSET-WORN <>> <TELL "Du nimmst den Kopfhörer ab. Der Sturm klingt wieder ganz nah." CR>)
	             (T <TELL "Du hast ihn nicht auf." CR>)>
	       <RTRUE>)
	      (<AND <VERB? DROP> ,HEADSET-WORN> <TELL "Nimm ihn erst ab, bevor du ihn ablegst." CR> <RTRUE>)
	      (<VERB? LISTEN>
	       <COND (<NOT ,HEADSET-WORN> <TELL "Aus der linken Hörmuschel dringt ein leiser Prüfton." CR>)
	             (<AND ,FUSE-SEATED ,COIL-SEATED ,AERIAL-RAISED> <TELL "Ein gleichmäßiger Prüfton. Der Signalweg steht." CR>)
	             (T <V-SCORE>)>
	       <RTRUE>)>>
