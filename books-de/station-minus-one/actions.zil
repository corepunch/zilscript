<SYNTAX WALK ACROSS OBJECT (IN-ROOM ON-GROUND) = V-CROSS>
<SYNTAX KICK ON OBJECT (IN-ROOM ON-GROUND) = V-CROSS>
<SYNONYM KICK TRETE>
<SYNTAX KALIBRIERE OBJECT = V-CALIBRATE>
<SYNONYM KALIBRIERE KALIBRIER>

<ROUTINE V-CALIBRATE ()
 <COND (<EQUAL? ,PRSO ,GAUGE-DIALS ,GAUGE-CONSOLE ,CALIBRATION-STUD>
        <PERFORM ,V?PUSH ,CALIBRATION-STUD> <RTRUE>)
       (T <TELL "Das Messgerät mit dem Kalibrierknopf steht im Messraum." CR>)>>

<SYNTAX TURN OBJECT = V-SPIN>
<SYNTAX LISTEN = V-STATION-LISTEN>
<SYNONYM LISTEN LAUSCHE LAUSCH HORCH HORCHE>
<SYNTAX SMELL = V-STATION-SMELL>
<SYNTAX HINT = V-HINTS>
<SYNONYM HINT HINTS HELP HINWEIS TIPP TIPPS HILFE>

<GLOBAL HINT-KEY 0>
<GLOBAL HINT-LEVEL 0>

<ROUTINE SHOW-HINT (KEY ATTENTION DIRECTION INFERENCE)
    <COND (<EQUAL? ,HINT-KEY .KEY>
           <COND (<L? ,HINT-LEVEL 3>
                  <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>)
          (T <SETG HINT-KEY .KEY> <SETG HINT-LEVEL 1>)>
    <COND (<EQUAL? ,HINT-LEVEL 1> <TELL .ATTENTION CR>)
          (<EQUAL? ,HINT-LEVEL 2> <TELL .DIRECTION CR>)
          (T <TELL .INFERENCE CR>)>
    <RTRUE>>

<ROUTINE V-HINTS ()
 <COND (<NOT ,LOOP-OBSERVED>
        <COND (<AND <HELD? ,TEST-PUCK> <NOT <IN? ,TEST-PUCK ,RECEIVER-CRADLE>>>
               <SHOW-HINT 4
                <COND (<EQUAL? ,HERE ,GAUGE-ROOM> "Das Messgerät wartet auf ein Referenzgewicht. Du hast eines bei dir.")
                      (T "Du hast die Keramikscheibe. Das Messgerät mit der Aufnehmerschale steht im Messraum östlich der Schalterhalle.")>
                "Der Messraum liegt östlich der Schalterhalle."
                "Die Kerbe am Rand der Keramikscheibe passt zur Aufnehmerschale.">)
              (<IN? ,TEST-PUCK ,HERE>
               <TELL "Die Keramikscheibe liegt hier. Die Kerbe passt zur Schale im Messraum." CR>)
              (<AND <NOT <IN? ,TEST-PUCK ,STAFF-ROOM>>
                    <NOT <IN? ,TEST-PUCK ,RECEIVER-CRADLE>>>
               <TELL "Das Referenzgewicht fehlt. Es ist die Keramikscheibe, die du abgelegt hast." CR>)
              (<NOT <IN? ,TEST-PUCK ,RECEIVER-CRADLE>>
               <SHOW-HINT 1
                "Das Messgerät hat kein Referenzgewicht. Es kann nicht messen, was sich auf dem Gleis befindet."
                "Der Personalraum wurde vor der Schließung für Routineprüfungen genutzt."
                "Die Keramikscheibe liegt beim Betriebsbuch im Personalraum, westlich der Schalterhalle. Ihre Kerbe passt zur Aufnehmerschale.">)
              (T
               <SHOW-HINT 2
                "Die Schale hält ein Referenzgewicht. Das Messgerät ist bereit."
                "Der Kalibrierknopf neben der Schale führt den Vergleich durch."
                "Der Knopf startet eine Wägung. Im Fenster darüber erscheint das Gewicht vom Gleis.">)>)
       (<EQUAL? ,STATION-END 0>
        <SHOW-HINT 3
         "Das Messgerät hat bewiesen, dass sich etwas Echtes auf dem Gleis befindet. Die Bahnsteigsteuerung ist aktiv."
         "Ein Schalter lässt den Zug herein. Der andere hält ihn, wo er ist."
         "Rettungsschalter und Quarantäneriegel sitzen nebeneinander am Steuerpfosten.">)
       (T <TELL "Die Station hat ihre Entscheidung getroffen." CR>)>>

<GLOBAL LOOP-OBSERVED <>>

<ROUTINE V-STATION-LISTEN ()
 <COND (<EQUAL? ,HERE ,TICKET-HALL> <PERFORM ,V?LISTEN ,STATION-CLOCK>)
       (<EQUAL? ,HERE ,STAFF-ROOM> <PERFORM ,V?LISTEN ,STAFF-SINK>)
       (<EQUAL? ,HERE ,GAUGE-ROOM> <PERFORM ,V?LISTEN ,GAUGE-FROST>)
       (<EQUAL? ,HERE ,SN-GRATE> <PERFORM ,V?LISTEN ,SN-GRATE-PROP>)
       (<EQUAL? ,HERE ,SN-WINDOW> <PERFORM ,V?LISTEN ,SN-WINDOW-PROP>)
       (<EQUAL? ,HERE ,SN-LENGTH> <PERFORM ,V?LISTEN ,SN-LENGTH-PROP>)
       (<EQUAL? ,HERE ,SN-DRAINPLUG> <PERFORM ,V?LISTEN ,SN-DRAINPLUG-PROP>)
       (<EQUAL? ,HERE ,SN-GOODBYE-PANE>
        <COND (<FSET? ,SN-GOODBYE-BAG ,INVISIBLE>
               <TELL "Die Scheibe hat noch keine Stimme. Du kannst die Station rings um sie herum hören." CR>)
              (T <PERFORM ,V?LISTEN ,SN-GOODBYE-BAG>)>)
       (<EQUAL? ,HERE ,LOWER-PLATFORM> <PERFORM ,V?LISTEN ,PLATFORM-TRACK>)
       (<EQUAL? ,HERE ,SN-RING> <PERFORM ,V?LISTEN ,SN-RING-PROP>)
       (T <TELL "Du hörst in der Ferne die Lüftung der Station." CR>)>
 <RTRUE>>

<ROUTINE V-STATION-SMELL ()
 <COND (<EQUAL? ,HERE ,TICKET-HALL> <TELL "Die Kälte riecht hier kreidig. Wenn die Uhr überspringt, fängst du die schwächste Spur heißen Staubs auf." CR>)
       (<EQUAL? ,HERE ,STAFF-ROOM> <PERFORM ,V?SMELL ,RINSED-CUPS>)
       (<EQUAL? ,HERE ,GAUGE-ROOM> <TELL "Kaltes Metall und der saubere, scharfe Geruch einer Maschine, die gerade eingeschaltet wurde." CR>)
       (<EQUAL? ,HERE ,LOWER-PLATFORM> <PERFORM ,V?SMELL ,PLATFORM-TRACK>)>
 <RTRUE>>
<GLOBAL STATION-END 0>
<GLOBAL STAFF-CHAIR-TUCKED <>>

<ROUTINE STATION-CLOCK-F ()
 <COND (<VERB? EXAMINE READ>
  <TELL "Der Sekundenzeiger streicht nach oben zur Zwölf, und jedesmal wenn er sie überquert, zuckt die Uhr zurück und liegt wieder eine Sekunde vor Mitternacht. Seit einer Stunde ist es eine Sekunde vor Mitternacht. Darunter hängt die Ankunftstafel." CR>)
       (<VERB? LISTEN>
  <TELL "Sie tickt gleichmäßig, und dann, genau zur vollen Minute, gibt es einen Doppelschlag, wie ein Absatz, der an einer Treppenstufe hängen bleibt." CR>)
       (<VERB? RUB TAKE MOVE>
  <TELL "Die Uhr ist hoch oben über den Schranken angebracht, gut außer Reichweite." CR>)
       (<VERB? WIND>
  <TELL "Es gibt keinen Schlüssel und kein Aufzugswerk. Die Uhr bezieht ihre Zeit vom Schienensignal, und das Schienensignal ist das, was schiefgelaufen ist." CR>)
       (<VERB? LOOK-BEHIND>
  <TELL "Nur ein dickes graues Kabel, das von der Uhr an der Decke entlang zum Bahnsteig läuft." CR>)
       (<VERB? SPIN>
  <TELL "Die Zeiger sind hinter Glas, hoch über den Schranken. Die Uhr bezieht ihre Zeit von der Schiene, nicht von jemandes Fingern." CR>)>>

<ROUTINE ARRIVALS-BOARD-F ()
 <COND (<VERB? EXAMINE READ>
  <TELL "Jede Zeile der Ankunftstafel ist leer bis auf eine: ANKUNFT MINUS EINS, gestern hier fällig. Daneben, wo die Tafel PÜNKTLICH oder VERSPÄTET anzeigen würde, blinkt ein kleines bernsteinfarbenes Wort: RUFT AN." CR>)
       (<VERB? RUB KNOCK>
  <TELL "Die Tafel hängt hoch unter der Uhr. Selbst auf Zehenspitzen erreichst du nur ihren Rahmen, der schwach warm ist." CR>)
       (<VERB? LISTEN>
  <TELL "Jedesmal wenn RUFT AN blinkt, gibt die Tafel einen leisen Klick, im gleichen Rhythmus wie die Bahnsteigsglocke." CR>)
       (<VERB? TAKE MOVE>
  <TELL "Sie ist unter der Uhr angebracht, weit außer Reichweite." CR>)>>

<ROUTINE TICKET-WICKETS-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Eine Reihe hüfthoher Stahlschranken, für die Nacht aufgesperrt. Jeder kleine Bildschirm zeigt einen roten Strich, wo die Zeit des nächsten Zuges sein sollte." CR>)
       (<VERB? PUSH MOVE KICK>
  <TELL "Die nächste Schranke schwingt, klackt gegen ihren Anschlag und kommt zur Ruhe. Der Klang läuft rund um die leere Halle." CR>)
       (<VERB? RUB>
  <TELL "Der Stahl ist kalt genug zum Stechen. Jemand hat die Oberkante zu einem Glanz poliert, durch Jahre hindurchgehender Hände." CR>)
       (<VERB? CLIMB-ON CLIMB-FOO OPEN CLOSE>
  <TELL "Nicht nötig. Sie sind aufgesperrt; du kannst direkt hindurchgehen." CR>)>>

<ROUTINE STAFF-TABLE-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,STAFF-TABLE>>
  <COND (<HELD? ,PRSO>
         <MOVE ,PRSO ,STAFF-ROOM>
         <TELL "Du legst " D ,PRSO " auf den Tisch, neben das Betriebsbuch." CR>)
        (T <TELL "Du hältst das nicht in Händen." CR>)>)
       (<EQUAL? ,PRSI ,STAFF-TABLE> <RFALSE>)
       (<VERB? EXAMINE>
  <TELL "Ein abgenutzter Personaltisch mit Teeringen überall. Das Betriebsbuch liegt aufgeschlagen in der Mitte, wo es wer auch immer Dienst hat nicht übersehen kann." CR>)
       (<VERB? LOOK-UNDER>
  <COND (,STAFF-CHAIR-TUCKED <TELL "Der Stuhl ist jetzt unter den Tisch geschoben. Du kannst einen Halbkreis im Staub sehen, wo seine Füße geschleppt wurden." CR>)
        (T <TELL "Nur Staub, und ein Stuhl zurückgeschoben, als ob jemand hastig aufgestanden wäre." CR>)>)
       (<VERB? KNOCK>
  <TELL "Es klingt hohl und billig. Niemand antwortet, was eine Erleichterung ist." CR>)
       (<VERB? TAKE MOVE PUSH>
  <TELL "Der Tisch ist am Boden festgeschraubt, falls ein Zug jemals die Station erschüttert." CR>)>>

<ROUTINE RINSED-CUPS-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Zwei schlichte Bahnhofsbecher, gespült und umgedreht zum Trocknen. Beide sind innen noch feucht. Du hast heute Nacht nur für dich selbst Tee gemacht." CR>)
       (<VERB? SMELL>
  <TELL "Tee, und darunter etwas Schärferes, wie heiße Bremsen." CR>)
       (<VERB? RUB>
  <TELL "Beide sind kühl und nass. Einer hat einen Span am Rand, den du dich nicht erinnerst." CR>)
       (<VERB? TAKE>
  <TELL "Du lässt sie, wo sie sind. Wer auch immer den zweiten gespült hat, möchte ihn vielleicht noch." CR>)
       (<VERB? DRINK DRINK-FROM>
  <TELL "Beide Becher sind leer. Nur der Geruch von aufgebrühtem Tee ist noch im Raum." CR>)
       (<VERB? LOOK-UNDER>
  <TELL "Unter jedem Becher liegt ein kleiner Wasserring auf dem Abtropfgestell, mehr nicht." CR>)>>

<ROUTINE STAFF-CHAIR-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Ein Kunststoffstuhl für das Personal.">
  <COND (,STAFF-CHAIR-TUCKED <TELL " Er ist ordentlich unter den Tisch geschoben.">)
        (T <TELL " Er steht schräg, als ob jemand hastig aufgestanden wäre.">)>
  <TELL " Die Sitzfläche ist noch schwach warm." CR>)
       (<VERB? CLIMB-ON CLIMB-FOO>
  <COND (,STAFF-CHAIR-TUCKED <TELL "Du ziehst den Stuhl heraus. "> <SETG STAFF-CHAIR-TUCKED <>>)>
  <TELL "Du sitzt einen Moment. Von hier liegt das aufgeschlagene Betriebsbuch direkt vor dir. Dann läutet die Bahnsteigsglocke wieder, schwach, und du stehst auf." CR>)
       (<VERB? PUSH>
  <COND (,STAFF-CHAIR-TUCKED <TELL "Der Stuhl ist schon unter dem Tisch. Sein Rücken gibt einen hohlen Klick gegen die Kante." CR>)
        (T <SETG STAFF-CHAIR-TUCKED T>
           <TELL "Du schiebst den Stuhl wieder unter den Tisch. Er schabt auf dem Beton, laut in der leeren Station." CR>)>)
       (<VERB? MOVE>
  <COND (,STAFF-CHAIR-TUCKED <SETG STAFF-CHAIR-TUCKED <>>
         <TELL "Du ziehst den Stuhl heraus. Ein Fuß schleppt durch den Staub und hakt genau in dem Winkel, in dem du ihn gefunden hast." CR>)
        (T <TELL "Der Stuhl ist schon weit genug herausgezogen, um sich hinzusetzen." CR>)>)>>

<ROUTINE SHIFT-LOG-F ()
 <COND (<VERB? EXAMINE READ>
  <TELL "Der letzte Eintrag des Nachtoperateurs ist mit Bleistift: »Der gestrige Testzug lief leer, und ein Leerlauf kann eine Spiegelung auf der Schiene hinterlassen, ein Echo, das wie ein ankommender Zug aussieht. Um den Unterschied zu erkennen, lege die Keramikscheibe in die Aufnehmerschale und drücke den Kalibrierknopf. Eine Spiegelung wiegt nichts. Ich habe diese Station nicht gebaut, um Geistern zuzuwinken.«" CR>)
       (<VERB? TAKE>
  <TELL "Das Betriebsbuch ist am Tischbein angekettet. Es gehört der Station, nicht wer auch immer Dienst hat." CR>)
       (<VERB? SMELL>
  <TELL "Bleistiftspäne und alter Tee. Die Seiten sind weich von Feuchtigkeit." CR>)
       (<VERB? RUB>
  <TELL "Der Operator drückte fest genug, um das Papier einzudellen. Du kannst den letzten Eintrag von der Rückseite der Seite fühlen." CR>)
       (<VERB? CLOSE>
  <TELL "Du fängst an, es zu schließen, lässt es dann aber aufgeschlagen. Die nächste Person im Dienst sollte es sehen." CR>)>>

<ROUTINE TEST-PUCK-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,RECEIVER-CRADLE> <HELD? ,TEST-PUCK>>
  <MOVE ,TEST-PUCK ,RECEIVER-CRADLE>
  <TELL "Die Scheibe sinkt mit einem keramischen Klick in die Schale. Daneben leuchtet der Kalibrierknopf einmal auf: das Messgerät hat sein Referenzgewicht." CR>)
       (<VERB? TAKE>
        <COND (<ITAKE> <TELL "Du nimmst die Keramikscheibe. Am Rand steht STANDARDLAST, gleich neben der Kerbe für die Schale im Messraum." CR>)> <RTRUE>)
       (<VERB? EXAMINE>
  <TELL "Eine weiße Keramikscheibe in Handflächengröße, schwerer als sie aussieht und schwach warm, selbst hier. STANDARDLAST ist rund um ihren Rand eingeprägt, und eine Seite hat eine Kerbe, die zur Aufnehmerschale im Messraum passt." CR>)
       (<VERB? SMELL>
  <TELL "Sie riecht nach nichts als sauberem Ton und ein wenig Staub." CR>)
       (<VERB? RUB>
  <TELL "Die Glasur ist glatt, und die Wärme scheint von innen zu kommen." CR>)
       (<VERB? LISTEN>
  <TELL "Ans Ohr gehalten summt sie sehr schwach, die gleiche Note wie der Boden des Messraums." CR>)
       (<VERB? READ>
  <TELL "STANDARDLAST. Die Buchstaben sind rund um den Rand eingeprägt, außer an einer Lücke, wo die Kerbe zur Aufnehmerschale passt." CR>)
       (<VERB? SHAKE>
  <TELL "Nichts rasselt. Sie ist durchgehend massiv." CR>)
       (<VERB? TURN SPIN>
  <COND (<IN? ,TEST-PUCK ,RECEIVER-CRADLE> <TELL "Die Kerbe hält sie genau an Ort und Stelle. Du kannst sie herausheben, aber sie dreht sich nicht in der Schale." CR>)
        (T <TELL "Du drehst die Scheibe um. Die Unterseite ist an einer Stelle poliert, wo die Schale sie einige tausend Mal gehalten hat." CR>)>)>>

<ROUTINE RECEIVER-CRADLE-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
  <COND (<IN? ,TEST-PUCK ,RECEIVER-CRADLE>
         <TELL "Die Keramikscheibe sitzt bündig in der Schale. Drücke den Knopf und das Messgerät wird alles, was sich auf dem Gleis befindet, gegen sie abwiegen." CR>)
        (T <TELL "Eine runde Vertiefung in der Konsole mit einer Kerbe in ihrem Rand, für ein keramisches Standardgewicht bemessen. Der Knopf daneben kann keinen Test durchführen, bis die Schale eines enthält." CR>)>)
       (<VERB? CLOSE> <TELL "Die Schale hat keinen Deckel. Die Scheibe liegt offen." CR>)
       (<VERB? RUB>
  <TELL "Anders als alles andere im Raum ist das Metall warm, als ob es kürzlich benutzt worden wäre." CR>)
       (<VERB? TAKE MOVE>
  <TELL "Die Schale ist Teil der Konsole. Sie geht nirgendwo hin." CR>)
       (<VERB? LOOK-UNDER>
  <TELL "Ein Bündel Drähte läuft von unterhalb in den Boden, in Richtung " THE ,PLATFORM-TRACK ,PERIOD>)
       (<VERB? KNOCK>
  <TELL "Du tippst an den Rand. Das kleine Anzeigefenster bewegt sich nicht; das Instrument hört auf die Schiene, nicht auf dich." CR>)>>

<ROUTINE CALIBRATION-STUD-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Ein niedriger, quadratischer Messingknopf, von Daumen glattgescheuert. Ihn zu drücken lässt das Messgerät alles abwiegen, was sich auf dem Gleis befindet, gemessen gegen das Gewicht in der Schale. Eine Nadel und ein kleines Anzeigefenster sitzen knapp darüber.">
  <COND (,LOOP-OBSERVED
         <TELL " Die Nadel ruht noch bei dem vollen Gewicht eines Zuges.">
         <COND (<NOT <IN? ,TEST-PUCK ,RECEIVER-CRADLE>>
                <TELL " Das ist die letzte Messung, keine neue; die Schale ist jetzt leer.">)>
         <CRLF>)
        (T <TELL " Die Nadel ruht bei null." CR>)>)
       (<VERB? PUSH>
        <COND (<NOT <IN? ,TEST-PUCK ,RECEIVER-CRADLE>>
               <TELL "REFERENZ LEER, sagt das kleine Fenster über dem Knopf. Das Messgerät hat nichts, womit es messen kann; die Schale ist leer." CR>)
              (,LOOP-OBSERVED
               <TELL "Wieder steigt die Nadel auf das Gewicht eines Zuges, und wieder schwankt sie, als jemand an Bord von einem Fuß auf den anderen tritt." CR>)
              (T <SETG LOOP-OBSERVED T> <SCORE-UPD 8>
                 <TELL "Die Nadel schwingt zweimal. Erste Messung: nichts. Zweite Messung: das volle Gewicht eines Zuges, auf einem Gleis, wo du keinen Zug siehst. Dann flackern die letzten Ziffern um ein paar Kilogramm, so wie eine Waage es tut, wenn eine Person von einem Fuß auf den anderen tritt. Ein Echo kann das nicht. Jemand ist an Bord. Am Steuerpfosten auf dem unteren Bahnsteig kannst du jetzt antworten." CR>)>)
       (<VERB? RUB>
  <TELL "Das Messing ist warm und ganz leicht klebrig, als ob jemand ihn mit einer Tasse Tee in der anderen Hand gedrückt hätte." CR>)
       (<VERB? MOVE>
  <TELL "Der Knopf gibt nur nach innen nach." CR>)
       (<VERB? KICK>
  <TELL "Nicht das eine Instrument in der Station, das dir vielleicht die Wahrheit sagen könnte." CR>)>>

<ROUTINE GAUGE-FROST-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Dicker weißer Frost bedeckt die Wände, die Rohre und die alten Zifferblätter, alles außer der Schale und dem Knopf. Jemand hat diese beiden freigekehrt." CR>)
       (<VERB? RUB>
  <TELL "Du kratzst ein Zifferblatt mit dem Daumen frei. Seine Nadel ist bei null festgesteckt, und der Frost beginnt es sofort wieder zu schließen." CR>)
       (<VERB? LISTEN>
  <TELL "Er knistert leise, während der Boden summt, wie langsam gefaltetes Papier." CR>)
       (<VERB? TAKE EAT>
  <TELL "Er schmilzt auf deinen Fingern und schmeckt nach Metall." CR>)>>

<ROUTINE PLATFORM-TRACK-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Zwei Stahlschienen laufen aus einem Tunnel und in den anderen. Der Frost auf den Schwellen ist in einer dünnen Linie entlang jeder Schiene geschmolzen, als ob etwas Warmes gerade vorbeigegangen wäre. Kein Zug ist zu sehen." CR>)
       (<VERB? LISTEN>
  <COND (,LOOP-OBSERVED
         <TELL "Jetzt wo du weißt, worauf du hören musst, hörst du es unter dem Summen: das langsame Ticken von stehenden Rädern, die auf ein Signal warten." CR>)
        (T <TELL "Die Schienen singen sehr schwach, wie ein nasser Finger am Rand eines Glases. Es könnte ein Zug in der Ferne sein. Es könnte ein Echo sein." CR>)>)
       (<VERB? RUB>
  <TELL "Du knieft nieder und legst deine Handfläche auf die nächste Schiene. Sie ist warm und zittert, sehr leicht." CR>)
       (<VERB? SMELL>
  <TELL "Heiße Bremsen und nasser Stein, der Geruch eines Zuges, der gerade eingefahren ist." CR>)
       (<VERB? THROUGH CLIMB-ON CLIMB-FOO>
  <TELL "Du bleibst auf dem Bahnsteig. Was auch immer sich auf diesem Gleis befindet, du möchtest nicht darauf stehen, wenn es ankommt." CR>)>>

<ROUTINE HALL-LIGHTS-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Die Deckenlampen sind für die Nacht dunkel. Stattdessen laufen blassgrüne Leuchtstreifen entlang des Bodens und markieren den Weg zur Bahnsteigstreppe." CR>)
       (<VERB? RUB>
  <TELL "Die Streifen sind schwach warm und summen, wenn du auf sie drückst." CR>)
       (<VERB? KICK>
  <TELL "Dein Stiefel schabt den Kunststoff. Der Streifen flackert, dann beruhigt er sich." CR>)>>

<ROUTINE STATION-STEPS-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Abgenutzte Betonstufen zwischen der Schalterhalle und dem unteren Bahnsteig, mit einem Stahlgeländer in der Mitte." CR>)
       (<VERB? LISTEN>
  <TELL "Warme Luft atmet sie hinauf und hinunter, als ob die Station selbst atmen würde." CR>)
       (<VERB? CLIMB-FOO CLIMB-ON CLIMB-UP CLIMB-DOWN>
  <COND (<EQUAL? ,HERE ,TICKET-HALL>
         <COND (<VERB? CLIMB-UP> <TELL "Von der Halle aus führen diese Stufen nach unten, zum Bahnsteig." CR>)
               (T <DO-WALK ,P?DOWN>)>)
        (<VERB? CLIMB-DOWN> <TELL "Das ist der untere Rand der Stufen. Sie führen nach oben in die Schalterhalle." CR>)
        (T <DO-WALK ,P?UP>)>
  <RTRUE>)>>

<ROUTINE STAFF-SINK-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Ein kleines Stahlbecken mit einem tropfenden Hahn und einem Drahtabstellgitter. Die zwei gespülten Becher stehen umgedreht auf dem Gitter." CR>)
       (<VERB? LISTEN>
  <TELL "Der Hahn tropft, langsam, ungefähr einmal pro Sekunde. Dann zweimal schnell, als ob er den Überblick verloren hätte." CR>)
       (<VERB? TURN SPIN OPEN CLOSE>
  <TELL "Du drehst den Hahn fest zu. Einen Moment später fängt er wieder an zu tropfen." CR>)>>

<ROUTINE GAUGE-DIALS-F ()
 <COND (<VERB? EXAMINE READ>
  <TELL "Alte Zifferblätter und Druckrohre bedecken die Wände, alle weiß bereift mit Frost. Niemand liest diese mehr. Die Schale und der Knopf auf der Konsole erledigen jetzt die eigentliche Arbeit." CR>)
       (<VERB? RUB>
  <TELL "Du kratzst ein Zifferblatt mit dem Daumen frei. Seine Nadel ist bei null festgesteckt, und der Frost beginnt es sofort wieder zu schließen." CR>)
       (<VERB? KNOCK>
  <TELL "Das Rohr klingt wie eine Stimmgabel, und die Note läuft unter dem Boden in Richtung " THE ,PLATFORM-TRACK ,PERIOD>)>>

<ROUTINE GAUGE-CONSOLE-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Eine lange Stahlkonsole unter den bereiften Zifferblättern. Eingelassen sind die runde Aufnehmerschale und der quadratische Kalibrierknopf, beide frostfrei." CR>)
       (<VERB? RUB>
  <TELL "Das Metall ist überall kalt außer um die Schale und den Knopf herum." CR>)
       (<VERB? LOOK-UNDER>
  <TELL "Bündel Drähte laufen von unterhalb in den Boden, in Richtung " THE ,PLATFORM-TRACK ,PERIOD>)>>

<ROUTINE PLATFORM-TUNNEL-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Zwei runde schwarze Tunnelmünder, einer an jedem Ende des Bahnsteigs. Du kannst ein paar Meter Schiene in jeden hineinsehen, dann nichts mehr." CR>)
       (<VERB? LOOK-INSIDE>
  <TELL "Du lehnst dich heraus. Ein paar Meter hinein verschwinden die Schienen im Schwarz. Nichts bewegt sich, was du sehen kannst. Aus dem Tunnel zu deiner Linken kommt eine tiefe Note." CR>)
       (<VERB? LISTEN>
  <TELL "Aus dem linken Tunnel kommt eine lange, tiefe Note, wie ein Zug sehr weit entfernt, oder die Erinnerung an einen." CR>)
       (<VERB? SMELL>
  <TELL "Kalter Stein, und ein Hauch heißer Bremsen." CR>)
       (<VERB? THROUGH WALK>
  <TELL "Nicht zu Fuß. Was auch immer da drinnen ist, es begegnet man besser vom Bahnsteig aus." CR>)>>

<ROUTINE PLATFORM-POST-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Ein gedrungener Stahlpfosten am Bahnsteigrand, mit der Bahnsteigsglocke oben angebracht. Er trägt zwei Bedienelemente: den roten Rettungsschalter und den grauen Quarantäneriegel. Nur eines von beiden kann heute Nacht benutzt werden." CR>)
       (<VERB? RING>
  <TELL "Du läutest eine dumpfe Note. Die Schienen tragen sie in das Dunkel davon, aber eine Glocke von dieser Seite ist nur ein Test; kein Bedienelement hat sich bewegt." CR>)
       (<VERB? LISTEN>
  <TELL "Die Bahnsteigsglocke zittert noch, zu leise zum Läuten. Im Pfosten darunter hörst du die Vibration, so wie du einen Puls hören würdest." CR>)
       (<VERB? RUB>
  <TELL "Der Pfosten zittert schwach unter deiner Hand, im Takt mit den Schienen." CR>)
       (<VERB? KICK MOVE>
  <TELL "Er ist tief im Beton verankert und rührt sich nicht." CR>)
       (<VERB? LOOK-BEHIND>
  <TELL "Zwei Leitungen kommen aus dem Pfosten und treffen sich an der Schiene. Was auch immer du entscheidest, es gibt nur einen Weg, die Nachricht durchzubekommen." CR>)>>

<ROUTINE UNSEEN-TRAIN-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE FIND>
  <COND (,LOOP-OBSERVED
         <TELL "Du kannst ihn immer noch nicht sehen. Aber das Messgerät hat ihn gewogen: ein ganzer Zug, mit jemand an Bord, steht knapp hinter dem Bahnsteigrand und wartet auf ein Signal." CR>)
        (T
         <TELL "Kein Zug in Sicht, nur die Wärme auf dem Gleis und der Ruf der Glocke. Ein Echo auf der Schiene würde genauso aussehen." CR>)>)
       (<VERB? LISTEN>
  <PERFORM ,V?LISTEN ,PLATFORM-TRACK>
  <RTRUE>)
       (<VERB? BOARD THROUGH WAVE TAKE PUSH>
  <TELL "Es gibt nichts auf dem Gleis, das deine Hände erreichen können. Der einzige Weg, dem Zug zu antworten, sind die Bedienelemente an " THE ,PLATFORM-POST ,PERIOD>)
       (<VERB? TELL HELLO>
  <COND (,LOOP-OBSERVED <TELL "Du rufst, und wartest lang genug auf eine Antwort. Wer auch immer an Bord ist, kann die Schiene hören, nicht deine Stimme. Die Bedienelemente am Pfosten werden eine Antwort übermitteln." CR>)
        (T <TELL "Deine Stimme kommt von beiden Tunneln zurück. Keines der Echos ist ganz im Takt mit dem anderen." CR>)>)>>

<ROUTINE PLATFORM-EDGE-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Ein langer Betonbahnsteig mit einer gelben Linie entlang seiner Kante. Der Frost darauf ist unberührt bis auf deine eigenen Fußspuren und eine dünne feuchte Linie ganz am Rand, wo Wärme von den Schienen aufgestiegen ist." CR>)
       (<VERB? THROUGH CLIMB-DOWN LEAP>
  <TELL "Du bleibst hinter der gelben Linie. Was auch immer sich auf diesem Gleis befindet, du möchtest nicht darauf stehen, wenn es ankommt." CR>)>>

<ROUTINE STATION-END-POSSIBLE ()
 <COND (,LOOP-OBSERVED <RTRUE>)
       (T <TELL "Deine Hand hält inne. Eine leere Spiegelung auf der Schiene würde genau wie ein ankommender Zug aussehen. Nichts hat dir bisher gesagt, ob dieser Zug real ist. Das Messgerät östlich der Schalterhalle kann ihn wiegen." CR> <RFALSE>)>>

<ROUTINE RESCUE-SWITCH-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Ein roter Druckschalter mit der Aufschrift NOTBERTH. Ihn zu drücken lässt den Zug hier halten, obwohl er zu gestern gehört. Dann wird sich jeder in der Kolonie an einen zusätzlichen Halt erinnern, der nie stattgefunden hat, und niemand kann sagen, welche anderen Veränderungen an der Vergangenheit damit einhergehen könnten." CR>)
       (<VERB? PUSH>
        <COND (<STATION-END-POSSIBLE>
          <SETG STATION-END 1> <SCORE-UPD 10>
          <TELL "Du drückst den Schalter. Die Schiene wird still, und dann gleitet der Zug aus dem Dunkel: zwei beleuchtete Waggons, Frost auf jedem Fenster. Eine Tür öffnet sich, und eine Fahrerin in Socken steigt herab und fragt, ob noch Dienstag ist. Du hältst die Tür, während sie die Fahrgäste abzählt. Bis zum Morgen wird es zwei Versionen jedes Fahrplans geben, und eine lange Schlange für Tee. Du wirst den zweiten Becher erklären müssen, aber zuerst brauchen die Fahrgäste einen warmen Ort zum Warten." CR CR "ENDE: DER ZUSÄTZLICHE HALT" CR>
          <SN-END-CODA> <FINISH>)>
        <RTRUE>)
       (<VERB? RUB>
  <TELL "Die rote Farbe ist in der Mitte bis zum Metall durchgewetzt. Jemand hat hier viele Male einen Daumen abgelegt, ohne je zu drücken." CR>)
       (<VERB? MOVE>
  <TELL "Er zieht nicht. Er ist ein Druckschalter, der dazu gemacht ist, einmal, mit Absicht, gedrückt zu werden." CR>)
       (<VERB? KICK ATTACK>
  <TELL "Was auch immer du entscheidest, du möchtest es mit deiner Hand entscheiden." CR>)>>

<ROUTINE QUARANTINE-LATCH-F ()
 <COND (<VERB? EXAMINE>
  <TELL "Ein grauer Riegel mit der Aufschrift QUARANTÄNE. Wenn du ihn drückst, sperrst du das Einfahrgleis. Über die Schiene geht ein Signal an den Fahrer: bremsen und im gestrigen Tag bleiben. Der Zug wäre dort sicher, aber er würde hier nie ankommen">
  <COND (,SN-GOODBYE-MET
         <TELL ". Du würdest weder Nella noch das Kind an dieser Station aussteigen sehen." CR>)
        (T <TELL ", und du würdest nie sehen, wer an Bord ist." CR>)>)
       (<VERB? PUSH>
        <COND (<STATION-END-POSSIBLE>
          <SETG STATION-END 2> <SCORE-UPD 10>
          <TELL "Du drückst den Riegel. Das Einfahrgleis ist gesperrt. Eine einzelne Note reist die Schiene entlang unter dem Frost; nach einer langen Pause kommt eine andere zurück. Der Fahrer hat dich gehört und bremst, sicher in gestern. Die Wärme schwindet von den Schienen. Du hältst deine Hand am Riegel, bis die antwortende Note verklungen ist, damit das Letzte, was du dem Fahrer gibst, nicht Stille ist. Später, zurück im Personalraum, zeichnest du zwei kleine Kreise ins Betriebsbuch für die zwei Signale, damit wer auch immer morgen hier allein arbeitet, wissen wird, dass es eine Antwort gab." CR CR "ENDE: AUSSERHALB DES FAHRPLANS" CR>
          <SN-END-CODA> <FINISH>)>
        <RTRUE>)
       (<VERB? RUB>
  <TELL "Er ist für eine behandschuhte Hand gerillt und kälter als die Luft drumherum." CR>)
       (<VERB? LISTEN>
  <TELL "Nahe am Riegel kannst du die Schiene im Pfosten dahinter singen hören, bereit, ein Signal zu übertragen." CR>)
       (<VERB? MOVE>
  <TELL "Der Riegel drückt sich nur hinein. Einmal gedrückt, würde er einrasten." CR>)>>

<ROUTINE GO ()
 <V-VERSION> <CRLF>
 <SETG HERE ,TICKET-HALL> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <TELL "Die Bahnsteigglocke läutet. Der Zug von gestern bittet um Einfahrt. Du bist allein im Nachtdienst. Ist da draußen wirklich ein Zug auf dem Gleis?" CR CR>
 <TELL D ,HERE CR>
 <V-LOOK> <MAIN-LOOP> <AGAIN>>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
    <TELL "Punktzahl: " N ,SCORE " von " N ,SCORE-MAX " Punkten, nach " N ,MOVES>
    <COND (<1? ,MOVES> <TELL " Zug.">) (T <TELL " Zügen.">)>
    <CRLF>
    <TELL "Rang: " <GET ,RANKINGS <+ </ ,SCORE 15> 1>> "." CR>
    ,SCORE>

;"The old station runs beside today's four-room route. None of its aids
  chooses a berth: that decision remains on the lower platform."
<GLOBAL SN-ISOLATED <>>
<GLOBAL SN-DRAINED <>>
<GLOBAL SN-BYPASS-OPEN <>>
<GLOBAL SN-HEATED <>>
<GLOBAL SN-NAMED <>>
<GLOBAL SN-TICKET-DATED <>>
<GLOBAL SN-NELLA-READ <>>
<GLOBAL SN-CALLED <>>
<GLOBAL SN-ANSWERED <>>
<GLOBAL SN-VOICES-HEARD 0>
<GLOBAL SN-COIN-CADENCE <>>
<GLOBAL SN-SECOND-ANSWER <>>

<ROUTINE SN-DO-CONTACT ()
 <COND (,SN-ISOLATED <TELL "Der Kontakt sitzt noch auf seiner Kerbe. Der alte Draht ist isoliert." CR>)
       (T <SETG SN-ISOLATED T> <SCORE-UPD 3>
        <TELL "Du drehst, bis die Spitze in die Kerbe fällt. Der äußere Abnehmer wird still. Die alte Rufbox kann jetzt einen Impuls senden, ohne das Berth zu öffnen." CR>)>>

<ROUTINE SN-DO-DRAIN ()
 <COND (,SN-DRAINED <TELL "Die Sickergrube ist leer genug, um den tiefen Einschnitt frei zu halten." CR>)
       (T <SETG SN-DRAINED T> <SCORE-UPD 3>
        <ENABLE <QUEUE I-SN-SUMP 2>>
        <TELL "Du ziehst den Stöpsel. Die Wanne leert sich in ein breites Rohr unter dem Gang; auf der anderen Seite hört der tiefe Einschnitt auf zu schwappen." CR>)>>

<ROUTINE SN-DO-BYPASS ()
 <COND (<NOT ,SN-DRAINED>
        <TELL "Wasser drückt sie gegen den Rahmen. Die Sickergrube am Schienendurchgang ist noch voll." CR>)
       (,SN-BYPASS-OPEN <TELL "Die Umgehungsluke ist bereits offen; der trockene Einschnitt ist auf beiden Seiten sicher." CR>)
       (T <SETG SN-BYPASS-OPEN T> <SCORE-UPD 3>
        <TELL "Du hebst die Luke, bis ihre Zunge einrastet. Das Wasser im Kanal kann abfließen." CR>)>>

<ROUTINE SN-DO-WARM ()
 <COND (,SN-HEATED <TELL "Warme Luft bewegt sich noch unter der Lüftungsklappe, sicher unterhalb des Glases." CR>)
       (T <SETG SN-HEATED T> <SCORE-UPD 3>
        <TELL "Du hebst die Klappe. Aus dem Wartesaal kommt das Knacken der Heizkörper. Wer heute Nacht aussteigt, braucht nicht im Kalten zu warten." CR>)>>

<ROUTINE I-SN-SUMP ()
 <DISABLE <INT I-SN-SUMP>>
 <SETG SN-CISTERN-DRAINED T>
 <COND (<==? ,HERE ,SN-DRAINPLUG ,SN-CISTERN-LANDING ,SN-RADIANT>
        <TELL CR "Das Wasser rasselt durch die letzten Meter Kupferrohr. In der Stille hörst du zum ersten Mal die Glocke ausklingen." CR>)
       (T <RFALSE>)>>

<ROUTINE SN-DO-NAMES ()
 <COND (,SN-NAMED <TELL "Nella Vale. Die Tinte ist auf beiden Seiten trocken." CR>)
       (<NOT <IN? ,SN-DRAWER-PROP ,SN-LEDGER-PROP>>
        <TELL "Nach dem N bricht die Unterschrift am Seitenrand ab. Die andere Hälfte gehört auf den blauen Rufzettel." CR>)
       (T <SETG SN-NELLA-READ T> <SCORE-UPD 3>
          <SETG SN-NAMED T> <SCORE-UPD 5>
          <TELL "Du legst das halbe N an den Bogen auf dem Zettel. Nella Vale. Der letzte Strich verbindet beide Daten. Du schreibst den Namen auf beide Seiten, unter FAHRERIN, nicht FRACHT." CR>)>>

<ROUTINE SN-DO-CALL ()
 <COND (<NOT ,LOOP-OBSERVED>
        <TELL "Der Griff ist beschwert, um stillzubleiben, bis das Messgerät einen echten Zug bestätigt. Sonst könnte der alte Stromkreis ein Echo sich selbst anrufen lassen." CR>)
       (<NOT ,SN-ISOLATED>
        <TELL "Der äußere Abnehmer würde den Anruf sofort zurückwerfen. Die alte Leitung ist nicht isoliert." CR>)
       (,SN-CALLED <TELL "Der alte Anruf ist hinaus. Wenn jemand dort ist, kannst du am fernen Ende des Signalgangs unabhängig antworten." CR>)
       (T <SETG SN-CALLED T> <SCORE-UPD 5> <FCLEAR ,SN-NELLA-VOICE ,INVISIBLE>
        <TELL "Der Griff schwingt den ganzen Weg bis zum Tunnel. Eine tiefe Note geht fort. Sie kommt mit anderer Stärke zurück, gefolgt von dem Geräusch, das ein Kind in gewölbte Hände macht." CR CR
              "»Nicht nur die Finger, Schatz. Den ganzen Fäustling«, sagt eine Frau. Stoff raschelt am Hörer. »Nella Vale, Lokführerin. Auf eurer Tafel steht, unser Zug fällt aus. Und was steht in der Zeile danach?«" CR>)>>

<ROUTINE SN-DO-ANSWER ()
 <COND (<NOT ,SN-CALLED> <TELL "Nichts als die Glocke auf der modernen Leitung. Die alte Rufbox muss ihren Anruf senden, bevor dieser Schlüssel jemanden antworten kann." CR>)
       (,SN-ANSWERED <TELL "Das bernsteinfarbene Licht hält. Der andere Anrufer wartet auf dein Urteil, nicht auf eine weitere Bestätigung." CR>)
       (T <SETG SN-ANSWERED T> <SCORE-UPD 3>
        <TELL "Ein Tippen kommt zurück, bevor du überhaupt deinen Handschuh hebst. Du sendest zwei Tipper, keines ein Stoppsignal. Zum ersten Mal heute Nacht ist die Bahnsteigsglocke still genug, um dich atmen zu hören." CR>)>>

;"Only the occupied room advances the audible conversation. Zork's GOTO
  does not send M-EXIT; a pending interrupt expires silently offstage.
  Entry arms a fresh lead-in without replaying already heard fragments."
<ROUTINE SN-WINDOW-F (RARG)
 <COND (<AND <EQUAL? .RARG ,M-ENTER> ,LOOP-OBSERVED
             <L? ,SN-VOICES-HEARD 2>>
        <ENABLE <QUEUE I-SN-WINDOW 2>>)>
 <RFALSE>>

<ROUTINE I-SN-WINDOW ()
 <COND (<OR <NOT <EQUAL? ,HERE ,SN-WINDOW>> <NOT ,LOOP-OBSERVED>
            <G=? ,SN-VOICES-HEARD 2>>
        <DISABLE <INT I-SN-WINDOW>> <RFALSE>)>
 <SETG SN-VOICES-HEARD <+ ,SN-VOICES-HEARD 1>>
 <COND (<EQUAL? ,SN-VOICES-HEARD 1>
        <TELL CR "Aus dem Spalt im Rollo fragt ein Kind: »Werde ich meinen Pfennig wieder brauchen?«" CR>
        <QUEUE I-SN-WINDOW 3>)
       (T <TELL CR "Eine Frau antwortet dem Kind: »Lass ihn in der Wechseltasche. Das Messing wird für uns beide singen.« Zwei Noten klingen gegen den Fensterbogen. Eine Pause hält sie auseinander." CR>
          <DISABLE <INT I-SN-WINDOW>>)>
 <RTRUE>>

<ROUTINE SN-HEAR-COIN ()
 <COND (<NOT ,LOOP-OBSERVED>
        <TELL "Die Schleife gibt einen dumpfen Klick. Wenn noch etwas anderes auf der Schiene fährt, könnte das Messgerät in der Hauptstation dir Auskunft geben." CR>)
       (,SN-COIN-CADENCE
        <TELL "Wieder eine tiefe Note und eine höhere. Lass einen Atemzug zwischen ihnen." CR>)
       (T <SETG SN-COIN-CADENCE T> <SCORE-UPD 3>
          <TELL "Du hältst ein Ohr nah ans Messing. Eine tiefe Note hält einen Atemzug lang; eine höhere folgt. Der Klang reist zum Antwortschlüssel im alten Signalraum." CR>)>>

<ROUTINE SN-TAP-REPLY ()
 <COND (<NOT ,SN-ANSWERED>
        <TELL "Du tippst an das Gehäuse. Es gibt noch kein Rücksignal, auf das es zu hören gäbe." CR>)
       (<NOT ,SN-COIN-CADENCE>
        <TELL "Das Messing gibt einen Klick und wird still. Die antwortenden Noten kommen zu nahe zusammen, um sie auseinanderzuhalten. Es war eine Münze gegen die Leitung in der Wechseltasche gekeilt." CR>)
       (,SN-SECOND-ANSWER
        <TELL "Du lässt den Schlüssel jetzt still. Du hast sie beide gehört." CR>)
       (T <SETG SN-SECOND-ANSWER T> <SCORE-UPD 3>
          <TELL "Du tippst einmal, lässt den Atemzug, den du bei der Münze gehört hast, und tippst wieder. Die Fahrerin antwortet auf der tiefen Note. Dann, auf der hohen, antwortet eine andere Hand. Keines der Tipper bittet dich, das Berth zu bewegen." CR>)>>

<ROUTINE SN-END-CODA ()
 <SN-GOODBYE-CODA>
 <COND (<IN? ,SN-BOGIE-TWILL ,SN-CLAIM-PORTER>
        <COND (<EQUAL? ,STATION-END 1>
               <TELL "An der Empfangstür hat Venn ihren Ärmel wieder hinuntergerollt. Der neue blaue Saum ruht auf einer Kinderschulter, als sie sich bückt, um zu fragen, wo sie sitzen möchten." CR>)
              (T <TELL "Venn schlägt die reparierte Manschette zurück und steckt den unbenutzten Trägerinnenschlüssel hinein. An der versiegelten Schiene gibt es heute Nacht nichts zu tragen, aber sie hält den Schlüssel nah an der Hand." CR>)>)>
 <COND (,SN-ANSWERED <TELL "Im Register machst du einen gesonderten Vermerk für das kleine Antwortsignal, damit der nächste Operator es nicht mit einem Echo verwechselt." CR>)>
 <COND (<AND ,SN-HEATED <EQUAL? ,STATION-END 1>>
        <TELL "Der erwärmte Wartesaal füllt sich als Erster. Jemand stellt beide Becher auf dieselbe Untertasse, damit auf dem Tisch Platz für einen dritten ist." CR>)>
 <COND (,SN-NAMED <TELL "Du lässt die zwei Kopien des Registers zusammen, mit Nellas Namen nach oben." CR>)>
 <COND (<IN? ,SN-DRAWER-PROP ,SN-LEDGER-PROP>
        <TELL "Du lässt den blauen Rufzettel übers doppelte Kassenbuch geklammert. Wer Dienst antritt, kann einen verweigerten Halt nicht länger mit einem Anruf verwechseln, den niemand gemacht hat." CR>)>
 <COND (,SN-SECOND-ANSWER
        <TELL "Im Rückmeldeprotokoll lässt du Platz für den Atemzug zwischen den zwei Noten. Sie gehören zwei Menschen, nicht einem Echo." CR>)>>

<ROUTINE SN-NOTICE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Rolle führt den Leser vom Außeneingang zum ersten Bahnsteig. Jemand hat eine Kupferwindung in den üblichen grauen Draht eingespleißt." CR>)
       (<VERB? SPIN> <TELL "Die Kupferwindung wickelt sich am Verschluss vorbei. Am alten Bewegungszähler registriert sie eine zusätzliche Öffnung, ohne dass der Verschluss sich bewegt." CR>)>>

<ROUTINE SN-SIGNAL-SLIP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Ende des Zettels ist entlang einer Perforationsreihe abgerissen. Das bedruckte Ende ist noch lesbar." CR>)
       (<VERB? READ> <TELL "Dienstagsspätdienst: verzögert am Messgerät, sofern kein Rückruf erfolgt. Das Paket für Station Minus Eins ist von N. Vale unterzeichnet." CR>)>>

<ROUTINE SN-COAT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der linke Ärmel hat einen Fettfleck auf genau der Höhe einer Wickeltrommel." CR>)
       (<VERB? SEARCH> <TELL "Die Tasche enthält ein Papierfutter, kein loses Notizbuch. Jemand hat N.V. durch beide Lagen gestickt, mit rotem Signalfaden." CR>)>>

<ROUTINE SN-LAUNDER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Alles im Korb ist sorgfältig nach Länge sortiert, außer einem neuen Docht, der um den Rand gebogen ist." CR>)
       (<VERB? LOOK-UNDER> <TELL "Darunter ist eine flache Brandnarbe in der Form eines Schienenschlüssels. Der Docht wurde als Ersatz für die Abstellgleislampe der alten Station aufbewahrt." CR>)>>

<ROUTINE SN-TILE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Linie, die den oberen und unteren Bahnsteig trennt, ist in dauerhaftem Blau aufgemalt." CR>)
       (<VERB? RUB> <TELL "Weißer Staub kommt auf deinem Daumen. Die blaue Linie setzt sich hinter dem ausgelöschten Halt fort und trifft die alte Ankunftsroute." CR>)>>

<ROUTINE SN-HINGE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Scharnier ist gut geschmiert, aber leicht aufgespannt; die Spannung kommt vom fernen Ende des Korridors." CR>)
       (<VERB? LISTEN> <TELL "Die Klopfer sind im Abstand wie der Ruf der Hauptglocke, nicht wie ein Teil, das vom Wind gerüttelt wird." CR>)>>

<ROUTINE SN-GLOVE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein kleiner Handschuh, Kindergröße, mit einer Halteschlaufe am Handgelenk." CR>)
       (<VERB? RUB> <TELL "Innen ist es wärmer. Nur die Fingerspitzen sind gefroren, als ob der Handschuh von jemandem ausgezogen wurde, der einen Außenriegel bediente." CR>)>>

<ROUTINE SN-TEACARD-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Eine bemalte Tasse und die Initialen N.V. zeigen sich auf gegenüberliegenden Seiten der Marke." CR>)
       (<VERB? RUB> <TELL "Du kannst zwei Absplitterungen am Rand erkennen. Das ist die Art von Cafétallying-Marke, die das Personal zu Beginn und am Ende einer Schicht abgab." CR>)>>

<GLOBAL SN-GRATE-LATCHED <>>

<ROUTINE SN-GRATE-F (CTX)
 <COND (<EQUAL? .CTX ,M-LOOK>
        <TELL "Ein Bodenrost sackt ein wenig in der Mitte durch. ">
        <COND (,SN-GRATE-LATCHED <TELL "Sein Metall ist still; du kannst gerade noch eine Note auf der anderen Seite der Ostwand hören. ">)
              (T <TELL "Er gibt ein leises Summen; die abgenutzte Mitte sieht gerade locker genug aus, um sich unter einem Stiefel zu bewegen. ">)>
        <TELL "Der Messraum liegt im Westen. Glockendraht verläuft ostwärts zum Schreibtisch." CR>
        <RTRUE>)>>

<ROUTINE SN-GRATE-PROP-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Der Rost hängt an zwei Stahlbändern und lässt darunter Platz für den alten Signalkanal. Das nahe Band hat einen flachen Fleck, von Stiefeln poliert." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "Ein Kontakt liegt einen Fingerbreit unterhalb des Rosts. Ein Draht verläuft von ihm ostwärts unter der Wand." CR>)
       (<VERB? KNOCK> <TELL "Drei scharfe Klopfer gehen die Bänder hinunter. Zwei kommen von rechts zurück und einer, viel später, von unten." CR>)
       (<VERB? LISTEN>
        <COND (,SN-GRATE-LATCHED <TELL "Das Summen des Rosts ist weg. Ein dünnes Klingeln trägt sich ostwärts am Draht entlang." CR>)
              (T <TELL "Der unbelastete Rost summt auf seinen Bändern, zu tief für eine Glocke." CR>)>)
       (<VERB? CROSS>
        <COND (,SN-GRATE-LATCHED
               <TELL "Du überquerst den Rost erneut. Der Kontakt ist noch unten; die Note kommt von weiter am Draht entlang." CR>)
              (T <SETG SN-GRATE-LATCHED T>
                 <TELL "In der Mitte des Rosts senkt dein Gewicht ihn gerade genug. Ein Kontakt klickt zu. Das Geräusch hört unter deinen Füßen auf und beginnt auf der anderen Seite der Ostwand wieder." CR>)>)>>

<ROUTINE SN-LENGTH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Klemme kann sich drehen, um entweder einen Leiter oder beide zu greifen. Sie über beide zu legen würde den Rückweg kurzschließen." CR>)
       (<VERB? LISTEN>
        <COND (,SN-GRATE-LATCHED <TELL "Eine hohe Note kommt vom blanken Leiter der Klemme, über dem gleichmäßigen Summen." CR>)
              (T <TELL "Nur das gleichmäßige Summen des Schreibtischtransformators." CR>)>)
       (<VERB? SPIN>
        <TELL "Du hebst den Kiefer und schwingst ihn auf den blanken Leiter. Das Summen am Schreibtisch hört auf; etwas unverkennbar Metallisches klingelt weiter die Schiene hinunter." CR>
        <COND (,SN-GRATE-LATCHED
               <SETG SN-GRATE-LATCHED <>>
               <TELL "Einen Moment lang trägt der Draht das Geräusch deiner Stiefel auf dem Rost. Ein einzelner Schritt kommt einen Schlag später zurück, von weit unten. Wer auch immer antwortete, wartete darauf, dass du aufhörst." CR>)>
        <RTRUE>)>>

<ROUTINE SN-PROOFTAP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Glocke hat einen Hammer und zwei verschiedene Anschlagsblöcke, was ihr einen Alarm und eine Antwort gibt." CR>)
       (<VERB? RING> <TELL "Ein Schlag. Aus dem Metall unter den Füßen kommt die zweiteilige Antwort, durch genug Zeit getrennt, um einen Schalter zu schließen. Kein Echo hätte damit warten können." CR>)>>

<ROUTINE SN-REED-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Eigenfrequenz der Zunge ist durch eine Bleistiftlinie markiert, und sie überquert die Markierung immer wieder, ohne sie zu berühren." CR>)
       (<VERB? LISTEN> <TELL "Durch den Glimmer hörst du sie gegen ein Signal schlagen, das fast so stark ist wie ihr eigenes. Eines wurde auf einer viel wärmeren Schiene gestartet." CR>)>>

<ROUTINE SN-CONTACT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Schraube drückt gegen den äußeren Abnehmer. Ihre schwache Kerbe kennzeichnet die Position, die den nächsten Streckenabschnitt isoliert." CR>)
       (<VERB? SPIN>  <SN-DO-CONTACT>)>>

<ROUTINE SN-BAFFLE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das obere Scharnier ist wärmer als das untere; die Begleitungsleiter verläuft direkt unter dieser Wand." CR>)
       (<VERB? CLOSE> <TELL "Gegen den Filz fällt der Lärm weg. Was bleibt, ist zu tief, um in der Luft zu reisen. Die Fahrgastsignale werden durch die Struktur getragen." CR>)>>



<ROUTINE SN-OUTLET-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Isolator lässt den alten Reservedraht verbunden, selbst wenn der Stationsverstärker kalt ist." CR>)
       (<VERB? MOVE> <TELL "Mit dem modernen Verstärker abgeschnitten bleibt die dünne Leitung entlang der Schiene aktiv. Das ist der Stromkreis für eine Warnung, wenn kein gültiger Bahnsteig den Zug aufnehmen kann." CR>)>>

<ROUTINE SN-GRIT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Trockener Sand gibt einem Rad etwas zu greifen. Der Trichter wurde aus Säcken gefüllt, die für eine Linie südlich der Kolonie markiert sind." CR>)
       (<VERB? SEARCH> <TELL "Nahe dem Hals hat sich die Oberfläche nach innen getunnelt. Jemand hat die Zugbremsen kürzlich getestet, ohne auf dieser Seite des Bahnsteigs Radspuren zu hinterlassen." CR>)>>

<ROUTINE SN-LAMP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Verschluss schränkt den Strahl auf Fahrer im alten Quertunnel ein. Er braucht nur genug Licht, um ein offenes Abstellgleis zu zeigen." CR>)
       (<VERB? OPEN> <TELL "Der Strahl leckt durch drei quadratische Löcher im Verschluss und legt eine kleine Leiter an der gegenüberliegenden Wand aus." CR>)>>

<ROUTINE SN-JOINT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Beide Enden haben Markierungen von einem Verfolgungsbleistift. In Ruhe sollten sie genau einen Zoll auseinanderliegen." CR>)
       (<VERB? RUB> <TELL "Die Platte bewegt sich ein Stück, um der wärmeren Schiene zu folgen. Das Rücksignal trägt tatsächliche Wärme, nicht nur die Form der ursprünglichen Übertragung." CR>)>>

<ROUTINE SN-BRAKE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Dieser Hebel betätigte ein Testfahrwerk. Jemand hat den Bremsweg markiert, der nötig ist, um es auf Eis zu stoppen." CR>)
       (<VERB? MOVE> <TELL "Die Ratsche hält am vierten Zahn, nicht am dritten. Du würdest nie Fahrgäste in einen Zug setzen, der von dieser Steigung aus nicht getestet worden ist." CR>)>>

<ROUTINE SN-SLEET-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Eine Lüftungsöffnung für die Weichenheizungen, nicht das Warmlufthauptnetz. Sie hat nur eine sichtbare Lamelle." CR>)
       (<VERB? LOOK-BEHIND> <TELL "Eine zweite Lamelle hängt dahinter. Ihr Draht führt zur alten unabhängigen Stromversorgung der Station, nicht zum modernen Weichenheizer." CR>)>>

<ROUTINE SN-SLEEPER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Spalt weitet sich über einen Knoten, aber die solide Hälfte bleibt fest an der Halterung." CR>)
       (<VERB? KNOCK> <TELL "Die gute Hälfte singt. Die gespaltene Hälfte ist tot. Ein Schienensignal muss eine Verbindung überqueren, die gut genug klingt, um zu klingen, nicht nur einen Metallstreifen an der richtigen Stelle." CR>)>>

<ROUTINE SN-COATWIRE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Seine Arbeitsskala ist durch einen Glasstreifen sichtbar, der innen beschlägt." CR>)
       (<VERB? READ> <TELL "Drei verschiedene Personalhände haben Messwerte für dieselbe Stunde geschrieben. Jeder zeigt, dass ein warmer Zug hier ankam, ohne eine offene Station." CR>)>>

<ROUTINE SN-DRAINPLUG-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Griff wirft auch die Drainage-Umgehung und verhindert, dass der Gehweg vereist." CR>)
       (<VERB? MOVE>  <SN-DO-DRAIN>)
       (<VERB? LISTEN>
        <COND (,SN-CISTERN-DRAINED
               <TELL "Das Ablaufwasser donnert nicht mehr in die Eisenpfanne zurück. Auf der anderen Seite der Brücke kannst du hören, wie die Bahnsteigsglocke sauber zwischen den Schlägen aufhört." CR>)
              (T <TELL "Die Eisenpfanne wirft das Klopfen des Wassers am Rohr zurück. Es klingt wie eine Glocke, die vergessen hat aufzuhören." CR>)>)>>

<ROUTINE SN-RAMP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Schwer genug für einen vollen Käfig, aber klein genug, um zwischen den alten Messschienen zu passen." CR>)
       (<VERB? MOVE> <TELL "Ein Zug setzt sie in eine feine Rille. Jemand hat diese Rampe so angeordnet, dass ein Fahrzeug stillhält, während jemand darunter seine Tür öffnet." CR>)>>

<ROUTINE SN-CAGE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Eine Scharnierklammer, deren Prägung klarer ist als der Rest des Schranks." CR>)
       (<VERB? OPEN> <TELL "Das Schild innen sagt MEDIZINISCH, nicht FRACHT. Es wurde für einen Behälter mit einem Anschluss auf Bettthöhe gemacht." CR>)>>

<ROUTINE SN-BUNK-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Ein niedriger Hufeisenhaken ist innen poliert.">
        <COND (<NOT <IN? ,SN-BUNK-PROP ,HERE>> <TELL " Sein breiteres Ende ist sauber, wo die Schlinge hing.">)>
        <TELL " Im Westen liegt der Bahnsteig, im Norden das Frachtbüro. Im Süden führt eine Treppe zur Bremsengalerie hinab." CR>
        <RTRUE>)>>

<ROUTINE SN-BUNK-PROP-F ()
 <COND (<EQUAL? ,PRSI ,SN-BUNK-PROP> <RFALSE>)
       (<AND <IN? ,SN-BUNK-PROP ,SN-BOGIE-DRAWBAR> <VERB? TAKE UNTIE>>
        <MOVE ,SN-BUNK-PROP ,WINNER>
        <TELL "Du ziehst die lose Bindung vom Zeh, ohne die Öffnung zu überqueren." CR>)
       (<AND <IN? ,SN-BUNK-PROP ,SN-BOGIE-DRAWBAR> <VERB? MOVE RAISE>>
        <SN-BOGIE-LIFT>)
       (<VERB? EXAMINE> <TELL "Breit genug, um die Knie einer Person zu stützen. Jemand hat kurze breite Bindungen hinzugefügt, damit ein Träger es allein bewegen kann. Beide Bindungen würden um den Zeh der niedrigen Deichsel passen." CR>)
       (<VERB? RUB> <TELL "Deine Hand passt in dieselben Vertiefungen wie frühere Hände. Es gibt vier Sätze, nicht die zwei, die eine formelle Crew bekommen hätte." CR>)>>

<ROUTINE SN-DOCKET-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Papier unter dem Glas trägt einen lila Warenstempel und ein leeres Zielfeld." CR>)
       (<VERB? READ> <TELL "Zwei Patientenüberweisungen nach Abfahrt als annulliert markiert. Die letzte Bleistiftanweisung sagt, den zweiten Platz warm zu halten." CR>)>>

<ROUTINE SN-PULLEY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Rolle hat zwei Kanäle sehr unterschiedlicher Breite; der neuere ist für ein einzelnes Hubkabel." CR>)
       (<VERB? SPIN> <TELL "Eine leichte Drehung bewegt den kleinen Träger darunter. Eine menschliche Last braucht nicht das große Zahnrad, das die Frachtliste verlangt." CR>)>>

<ROUTINE SN-BOGIE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Achsenschild ist für ein herausnehmbares Fahrzeug gemacht, in Blockbuchstaben geprägt." CR>)
       (<VERB? READ> <TELL "Dienstagabnahmelauf: Diese Einheit hat das Werk nie verlassen. Was auch immer gestern auf die Strecke geschickt wurde, war ein völlig anderes Fahrzeug." CR>)>>

<ROUTINE SN-RUNNER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Schwarzes Wachs füllt die alte Beschriftung und verdeckt, wo die Rückspur den Hauptgang treffen sollte." CR>)
       (<VERB? RUB> <TELL "Die Richtung wird klar: Notfallverkehr zum Anbau muss ein warmes Abstellgleis teilen, nicht auf eine formelle Ankunft warten." CR>)>>

<ROUTINE SN-TRAY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Oberseite hat keine Zielmarkierungen. Das einzige Schreiben ist eine Kerbenreihe unter seinem Rand." CR>)
       (<VERB? LOOK-UNDER> <TELL "Eine Kerbe für jede Rückreise. Die letzte Kerbe ist doppelt, wie ein Träger, der erwartet, heute Nacht in beide Richtungen zu fahren." CR>)>>

<ROUTINE SN-LEDGER-PROP-F ()
 <COND (<AND <EQUAL? ,PRSI ,SN-LEDGER-PROP> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,SN-DRAWER-PROP>>
               <TELL "Die zwei Klammern sind für die zwei Enden eines Rufzettels, nicht für lose Belege." CR>)
              (<NOT <HELD? ,PRSO>> <TELL "Du brauchst den Zettel in der Hand, um beide Enden unter die Klammern zu schieben." CR>)
              (<NOT ,SN-TICKET-DATED>
               <TELL "Die Abfahrtsklammer sagt GESTERN. Die Eingangsklammer sagt HEUTE. Keine greift einen unmarkierten Lappen." CR>)
              (T <MOVE ,PRSO ,SN-LEDGER-PROP>
                 <TELL "Du schiebst ein Ende unter jede Klammer. Links wurde der Halt gestern verweigert. Rechts ist die Anfrage heute eingegangen. Du kannst beide lesen, ohne eines davon zu streichen." CR>)>)
       (<EQUAL? ,PRSI ,SN-LEDGER-PROP> <RFALSE>)
       (<VERB? OPEN CLOSE> <TELL "Das Gestell hält beide Bände flach. Du kannst die Klammern heben, ohne die Seiten zu bewegen." CR>)
       (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <TELL "Ein Rücken umfasst ein graues Register und ein gelbes Register. Es gibt Platz für beide nur, weil die Breite des Schalters verdoppelt wurde.">
        <COND (<IN? ,SN-DRAWER-PROP ,SN-LEDGER-PROP>
               <TELL " Der blaue Rufzettel liegt über beiden Seiten." CR>)
              (T <TELL " Eine Federklemme auf jeder Seite wartet auf das gegenüberliegende Ende eines datierten Rufzettels." CR>)>)
       (<VERB? READ>
        <SN-DO-NAMES>
        <TELL "Der linke Eintrag sagt keine Abfahrt. Der rechte zeigt zwei leichte Verletzungen, von N. Vale nach der Ankunft überprüft. Beide Seiten sind gegengezeichnet." CR>
        <COND (<IN? ,SN-DRAWER-PROP ,SN-LEDGER-PROP>
               <TELL "Zwischen ihnen bewahrt der neue Eintrag eine Anfrage, die der vorherige Dienst nicht beantworten durfte." CR>)>)>>

<ROUTINE SN-STAMP-PROP-F ()
 <COND (<AND <EQUAL? ,PRSI ,SN-STAMP-PROP> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,SN-DRAWER-PROP>>
               <TELL "Die Vertiefung nimmt einen Rufzettel, nicht " THE ,PRSO ,PERIOD>)
              (<NOT <HELD? ,PRSO>> <TELL "Du brauchst den Zettel in der Hand, um seine Perforationen auszurichten." CR>)
              (T <MOVE ,PRSO ,SN-STAMP-PROP>
                 <TELL "Die blaue Karte passt. Ein Ende geht unter jeden Stempel." CR>)>)
       (<EQUAL? ,PRSI ,SN-STAMP-PROP> <RFALSE>)
       (<VERB? OPEN CLOSE> <TELL "Er hat keinen Deckel. Der Griff trifft die Karte und springt zurück." CR>)
       (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <TELL "Er hat zwei Zeiger wie eine Uhr, einen für den Abfahrtstag, einen für den Eingang. Sie sind um einen Tag uneinig.">
        <COND (<IN? ,SN-DRAWER-PROP ,SN-STAMP-PROP>
               <TELL " Der Rufzettel sitzt in der Vertiefung unter beiden Köpfen." CR>)
              (T <TELL " Er würde einen Rufzettel in der Breite dieser Vertiefung nehmen. Das Regal mit annullierten Rufen ist gleich nördlich." CR>)>)
       (<VERB? PUSH>
        <COND (<NOT <IN? ,SN-DRAWER-PROP ,SN-STAMP-PROP>>
               <TELL "Die Presse gibt einen einzelnen Klang, aber ihre Arme kommen zweimal herunter. Die Testquittung hätte identische Serienzeichen auf zwei verschiedenen Daten." CR>)
              (,SN-TICKET-DATED
               <TELL "Du greifst den Griff, bevor die Köpfe fallen. Ein weiterer Abdruck würde nur die Daten verwischen." CR>)
              (T <SETG SN-TICKET-DATED T> <SCORE-UPD 3>
                 <TELL "Klack-klack. Die zwei Köpfe hinterlassen die gleiche Seriennummer in verschiedenen Tinten: GESTERN an einem Ende, HEUTE am anderen. Der Ruf ist noch als annulliert markiert, aber sein Eingang kann nicht länger als ein anderer Ruf abgelegt werden." CR>)>)>>

<ROUTINE SN-DRAWER-PROP-F ()
 <COND (<AND <NOT ,PRSI> <VERB? TAKE> <IN? ,SN-DRAWER-PROP ,SN-DRAWER>
             <NOT <FSET? ,SN-DRAWER-PROP ,TOUCHBIT>>>
        <COND (<ITAKE>
               <TELL "Du ziehst die Lasche unter dem Riegel heraus. An jedem Ende gibt es eine Perforationsreihe." CR>)>
        <RTRUE>)
       (<EQUAL? ,PRSI ,SN-DRAWER-PROP> <RFALSE>)
       (<VERB? EXAMINE>
        <TELL "Die Karte wurde auf weichem blauen Papier geschrieben, mit einer Unterschrift, die mit einem anderen Federhalter als die andere gedruckt wurde.">
        <COND (,SN-TICKET-DATED <TELL " Sie hat jetzt ein Datum an jedem Ende und die gleiche Seriennummer auf beiden." CR>)
              (T <TELL " Die Daten wurden leer gelassen." CR>)>)
       (<VERB? READ>
        <TELL "Angeforderter Halt von der Behörde annulliert. Unten, in Füllertinte: ‚Bitte diesmal das Teezeug herausstellen.'">
        <COND (,SN-TICKET-DATED <TELL " Die zwei Abdrücke sagen GESTERN: VERSANDT und HEUTE: EMPFANGEN.">)>
        <CRLF>)>>

<ROUTINE SN-RAILMAP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Erhabene Messinglinien verfolgen das aktuelle Signalwesen in die alte Notumgehung. Zwei Stifte markieren einen Ort, der keine Station mehr ist." CR>)
       (<VERB? RUB> <TELL "Ein Stift ist beweglich. Er gleitet über die Lücke, wenn man ihn berührt, und zeigt, wie eine Warnung durchkommen kann, ohne dass ein Halt entsteht." CR>)>>

<ROUTINE SN-CHAIRS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die kürzere Seite wurde mit Pappe gepolstert, um das Wackeln zu verhindern, wenn jemand aufsteht." CR>)
       (<VERB? LOOK-UNDER> <TELL "Die Unterlagen sind Durchschläge von Einsprüchen. Die Hälfte betrifft das Erinnern an einen Halt, der im aktuellen Fahrplan nie existiert hat." CR>)>>

<ROUTINE SN-MIC-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Rohr endet in Wachs statt in einem Mikrofon. Es war darauf ausgelegt, einen lokalen Eintrag zu hinterlassen, wenn alle Elektrokabel versagten." CR>)
       (<VERB? LISTEN> <TELL "Das Zischen ist Luft, die am Rohr entlanggezogen wird. Ein Hauch anhaltender Vibration wiederholt zwei kurze Silben: ‚noch Dienstag?'" CR>)>>





<ROUTINE SN-RADIANT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Eine Seite wurde abgedeckt, bevor das moderne Messgerät eingebaut wurde. Das Gehäuse um das blinde Ende ist warm." CR>)
       (<VERB? RUB> <TELL "Der Fluss geht in das alte Verteilerrohr und kommt anderswo heraus. Jemand hat es möglich gemacht, den alten Wartesaal zu heizen, ohne einen ganzen Bahnsteig zurückzubringen." CR>)>>

<ROUTINE SN-SALT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Blauer Kies markiert einen Gehweg, der dazu bestimmt ist, unter jemand anderem Füßen wieder einzufrieren; er ist nicht für das Gleis." CR>)
       (<VERB? SPIN> <TELL "Eine Handvoll rasselt in die Lücke. Die Unterseite der Wand ist nass, wo Wasser aus der Sickergrube austritt." CR>)>>

<ROUTINE SN-LOUVER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Lüftungsklappe lässt warme Luft ein, ohne dass Dampf die Sichtlinie eines Fahrers trübt. Die Halterung hält sie beim Transport." CR>)
       (<VERB? OPEN>  <SN-DO-WARM>)>>

<ROUTINE SN-HEAT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Auskleidung wirft Wärme nur von einer Seite. Ein Techniker benutzte sie, um auf Lecks zu prüfen, ohne normales Glas zu trüben." CR>)
       (<VERB? SPIN> <TELL "Die lange Wand erscheint kalt. Der warme Umriss unter dem gegenüberliegenden Boden passt zu einem ruhenden Zug, nicht zu einer Halluzination, die darauf wartet, dass du ihn ansiehst." CR>)>>

<ROUTINE SN-ROLL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die nächste Decke ist für Fremde gepackt: eine breite rote Naht macht den Verschluss in schlechtem Licht leicht zu finden." CR>)
       (<VERB? OPEN> <TELL "Sie entrollt sich weit genug, um das Arbeitsschild zu zeigen. Jemand bereitete eine Doppelbestellung für einen Zug vor, der offiziell nur seinen Fahrer befördert." CR>)>>

<ROUTINE SN-SOCKS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Es ist ein Innensocken; die Ferse ist weiß gescheuert, trägt aber kein Eis unter den Füßen." CR>)
       (<VERB? RUB> <TELL "Er ist trocken an der Sohle und feucht am Rand. Wem auch immer er gehört, kann direkt neben einem Tropfen stehen, ohne gehen zu können." CR>)>>

<ROUTINE SN-BASIN-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Rand ist abgenutzt: es war dafür eingerichtet, dass eine Person sich mit einer Hand anlehnt, während eine andere eine Verletzung verbindet." CR>)
       (<VERB? RUB> <TELL "Dein Daumen findet eine Rille für einen flachen Schlauch. Dieser Raum könnte eine Person von einer Tragbahre empfangen, ohne sie zu bitten, zuerst aufzustehen." CR>)>>

<ROUTINE SN-BYPASS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Sie ist zu kurz zum Durchklettern, aber lang genug, um herauszuschwingen, sobald die Sickergrube frei abläuft." CR>)
       (<VERB? OPEN>  <SN-DO-BYPASS>)>>

;"After the connection is made, the same dark window carries a live voice.
  The physical reply at the answer key is still a separate experiment."
<ROUTINE SN-RING-F (CTX)
 <COND (<AND <EQUAL? .CTX ,M-LOOK> ,SN-CALLED>
        <TELL "Nellas Stimme knistert im Hörer. Du kannst sie nach dem ausgefallenen Halt oder den Fahrgästen fragen. Das Doppelroutenpult liegt im Norden." CR>
        <RTRUE>)>>

<ROUTINE SN-NELLA-VOICE-F ()
 <COND (<EQUAL? ,PRSI ,SN-NELLA-VOICE>
        <COND (<VERB? GIVE SN-SHOW>
               <TELL "»Durch Kupfer sieht man gar nichts«, sagt Nella. »Wenn es der Rufzettel ist, lies mir die Daten vor.«" CR>)
              (T <RFALSE>)>)
       (<VERB? TELL HELLO>
        <COND (<EQUAL? ,PRSI ,SN-CALL-STOP ,SN-DRAWER-PROP>
               <COND (<HELD? ,SN-DRAWER-PROP>
                      <COND (,SN-TICKET-DATED
                             <TELL "Du liest die zwei Daten laut vor. Etwas klickt in ihrer Kabine. »Gleiche Seriennummer? Das ist also unserer.« Nella senkt die Stimme. »Bitte sorg dafür, dass sie für das zweite Datum keinen zweiten Zug eintragen.«" CR>)
                            (T <TELL "Du erzählst ihr, dass der Anruf annulliert wurde. »Schau auf beide Enden«, sagt Nella. »Wenn die Daten leer sind, führe ihn durch die Presse. Eine Nummer, ein Zug. Da können sie sagen, was sie wollen.«" CR>)>)
                     (T <TELL "Zwei Klopfer tragen sich am Draht entlang. »Ich habe diesen Anruf gestern gemacht. Du hast ihn heute gehört. Bitte das Archiv um den blauen Rufzettel. Sieh nach, ob sie für beide Platz gelassen haben.«" CR>)>)
              (<EQUAL? ,PRSI ,SN-CALL-PASSENGERS>
               <COND (,SN-ANSWERED
                      <TELL "»Zweimal geklopft«, sagt Nella jemandem in der Kabine. »Das ist eine Person, kein Relais.« Du hörst einen kleinen Schuh flach aufkommen. »Da. Du kannst deinen Fäustling jetzt vom Glas nehmen.«" CR>)
                     (T <TELL "»Zwei Fahrgäste. Einer hält einen Fäustling gegen das Glas, damit der Frost die Zahl nicht bedeckt.« Nella dämpft das Sprechstück. »Es ist in Ordnung. Du kannst die andere Hand benutzen.«" CR>)>)
              (<NOT ,PRSI>
               <TELL "»Noch hier«, sagt Nella. Ein Papierbecher zerknittert gegen das Sprechstück. »Willst du etwas über den Halt oder die Fahrgäste wissen?«" CR>)
              (T <TELL "»Halte das im Kopf«, sagt Nella. Etwas klinkt gegen den Kabinenboden. »Ich kann über den Halt oder die Fahrgäste reden, während die Leitung frei ist.«" CR>)>)
       (<VERB? EXAMINE>
        <TELL "Es gibt kein Gesicht in dem dunklen Fenster, nur eine Stimme aus dem Sprechstück. Frag Nella nach dem Halt oder den Fahrgästen." CR>)
       (<VERB? LISTEN>
        <TELL "Papier knistert am anderen Ende. »Du hast deinen Namen wirklich draufgeschrieben«, sagt Nella zu jemandem außer Hörweite. »Hier. Ich habe noch das Papier.«" CR>
        <COND (,SN-CISTERN-DRAINED
               <TELL "Unter ihren Worten ist jetzt kein zweites Klopfen mehr. »Was auch immer du da unten abgestellt hast«, sagt sie, »lass es so.«" CR>)>
        <COND (<EQUAL? ,SN-GOODBYE-CHOICE 1>
               <TELL "»Sie hat ihr Wort bereit«, sagt Nella. »Ich habe ihr nicht gesagt, was sie damit anfangen soll.«" CR>)
              (<EQUAL? ,SN-GOODBYE-CHOICE 2>
               <TELL "»Sie hat mir gezeigt, wie du es getan hast«, sagt Nella. Das Papier wird still. »Handfläche flach. Niemand von uns muss sprechen.«" CR>)>)
       (<VERB? TAKE>
        <TELL "Das Signal trägt ihre Stimme, nicht den Rest von ihr." CR>)>>

<ROUTINE SN-RING-PROP-F ()
 <COND (<VERB? LISTEN>
        <COND (,SN-CALLED <PERFORM ,V?LISTEN ,SN-NELLA-VOICE>)
              (T <TELL "Aus dem Hörer kommt kein Laut." CR>)>)
       (<AND <VERB? TELL HELLO> <EQUAL? ,PRSO ,SN-RING-PROP>>
        <COND (,SN-CALLED <TELL "Nella ist in der Leitung. Du kannst direkt mit ihr sprechen." CR>)
              (T <TELL "Der Signalgriff kann einen Ruf senden. Im Hörer ist noch keine Stimme." CR>)>)
       (<VERB? EXAMINE> <TELL "Eine einzelne Leitung führt zum Messkreis. Ziehst du am Griff, ertönt ein tiefer Ton. Die Gleissperre bleibt davon unberührt." CR>)
       (<VERB? MOVE>  <SN-DO-CALL>)>>

<ROUTINE SN-PANEL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Eine Querverbindung von der neuen Route zur alten. Sie wurde mit einem Stück Pappe abgestützt, um Kontakt auf beiden Seiten zu verhindern." CR>)
       (<VERB? MOVE> <TELL "Sie zu entfernen beweist, dass wer auch immer den Stromkreis eingebaut hat, eine falsche Ankunftsmeldung mehr fürchtete als einen unbeantworteten Anruf." CR>)>>

<ROUTINE SN-CRYSTAL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Zwei eingeritzte Markierungen zeigen Noten, auf die man prüfen soll, bevor man meldet, dass der zweite Halt real ist." CR>)
       (<VERB? LISTEN> <TELL "Du hörst einen tiefen, rauhen Puls und dann einen dünnen. Das ungleiche Paar ist nicht der Notfallruf. Es klingt wie eine codierte Antwort vom Übergabeschalter." CR>)>>

<ROUTINE SN-REWIND-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Auf der Spindel ist kein Aufnahmeband. Ein kleiner Kontakt verwendet den Weg der Rolle, um zu messen, wie lange die Maschine gelaufen wäre." CR>)
       (<VERB? SPIN> <TELL "Der Ablaufzähler hält bei einer Stunde an, die die Rekonstruktion der Linie als unmöglich bezeichnet. Mindestens eine Uhr lief weiterhin ordnungsgemäß." CR>)>>

<ROUTINE SN-DUCK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das rote Tuch hielt feuchten Atem vom Abnehmer fern. Ein Draht trägt seine Schwingungen zu einem älteren Teil der Station hinunter." CR>)
       (<VERB? LISTEN> <TELL "Ein Wort kommt durch, nach der ersten Hälfte abgeschnitten: ‚Schule'. Was auch immer die Leitung hält, sie hat Gespräche, nicht nur mechanische Signale." CR>)>>

<ROUTINE SN-CODING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Jede Rille programmiert eine Note. Gerade Einschnitte sind kurz und ein diagonaler Einschnitt würde das Signal für einen bestätigten Halt ertönen lassen." CR>)
       (<VERB? READ> <TELL "Jemand hat den diagonalen Einschnitt gelöscht. Die sicherere Formulierung verwendet zwei kurze Rufe und wartet auf eine Antwort, ohne ein Berth zu versprechen." CR>)>>

<ROUTINE SN-BOXED-PROP-F ()
 <COND (<VERB? TAKE> <TELL "Die Messingmünze klemmt fest in der Wechseltasche." CR>)
       (<VERB? EXAMINE> <TELL "Die Schlaufe hält eine Münze mit dem Gründungsjahr dieser Station. Sie ist nicht Teil des Tarifsystems." CR>)
       (<VERB? RUB> <TELL "Du polierst sie hell genug, um einen Namen zu lesen, der durch den Rand gestanzt wurde. Nella ist diese Route schon lange gefahren." CR>)
       (<VERB? LISTEN KNOCK> <SN-HEAR-COIN>)>>

<ROUTINE SN-CURRENT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Dieser Schlüssel antwortet, ohne Zugang zu den Bahnsteigen zu gewähren. Er wurde für Notfallrufe aus dem Inneren eines instabilen Abschnitts dort platziert." CR>)
       (<VERB? PUSH>  <SN-DO-ANSWER>)
       (<VERB? KNOCK> <SN-TAP-REPLY>)>>

<ROUTINE SN-WINDOW-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Klinke ist eine alte Rollosteuerung, kein Fensterschloss. Jemand hat sie so eingestellt, dass eine Person sprechen kann, ohne etwas hochzuheben." CR>)
       (<VERB? MOVE> <TELL "Dahinter gibt es eine niedrige Lücke für das Gespräch mit jemandem, der sitzt. Es wahrt die Privatsphäre besser als die Hauptfahrkartenscanner." CR>)
       (<VERB? LISTEN>
        <COND (<NOT ,LOOP-OBSERVED>
               <TELL "Das Rollo raschelt. Wenn jemand auf der anderen Seite spräche, würdest du ihn durch den Spalt hören." CR>)
              (<L? ,SN-VOICES-HEARD 2>
               <TELL "Der Rahmen trägt ein tiefes Summen, wie eine tiefe Stimme, bevor du die Worte erkennen kannst." CR>)
              (T <TELL "Die Stimmen sind die Leitung hinuntergegangen. Das Holz summt noch an deinem Ohr." CR>)>)>>

<ROUTINE SN-STOOL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Hocker wurde entworfen, um zur Tür oder dem Schreibtisch zu zeigen. In einer Richtung rastet seine Spindel ein, wo jemand einen Handstopp gemacht hat." CR>)
       (<VERB? SPIN> <TELL "Er hält an, wo der zweite Arbeiter direkt auf den unteren Bahnsteig schauen konnte. Das war ein Beobachtungsposten für Gesellschaft, nicht für Sicherheit." CR>)>>

<ROUTINE SN-BADGE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Buchstaben sind klein genug, dass man das Abzeichen ein wenig heben muss, um die Schrift zu lesen." CR>)
       (<VERB? READ> <TELL "N. Vale, Ablösefahrerin. Es hat zwei Sätze Löcher; die Trägerin hat es von einem schweren Mantel auf eine leichte Uniform verschoben." CR>)>>

<ROUTINE SN-BED-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Gurt zum Sichern des Betts selbst. Sein Haken kann abgesenkt werden, um eine Handstütze für einen verletzten Fahrgast zu machen." CR>)
       (<VERB? MOVE> <TELL "Abgesenkt, lässt der Haken einen Platz, das Bett von unten zu stützen. Jemand erwartete, es zu entfalten, während die andere Hand eine Person hielt." CR>)>>

<ROUTINE SN-DRAWER2-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Liste hat zwei Spalten, Dienst und Ablöse, und eine Seite, die in ihren Rücken gefaltet ist." CR>)
       (<VERB? READ> <TELL "Vale hat den Fahrer einmal auf eigene Bitte abgelöst; eine Notiz bittet, den Namen nicht zu löschen, wenn die gestrige Reise annulliert werden muss." CR>)>>

<ROUTINE SN-TRAY2-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Gewöhnliches Küchenemail, nur auf der dem Griff nächsten Seite abgesplittert." CR>)
       (<VERB? RUB> <TELL "Es wurde noch warm umgedreht. Jemand erwartete nicht, dass so bald eine zweite Person mit einer Nachricht ankam." CR>)>>

<ROUTINE SN-WATERCASE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Versiegelung ist dicht. Es ist innen gerade warm genug, um aus den Ablösequartieren zu kommen." CR>)
       (<VERB? SPIN> <TELL "Etwas Schwereres gleitet in der Flasche: ein Stopfen in einem schmalen Rohr, der so gemacht ist, dass Fahrgäste trinken können, ohne die Augen von der Schiene zu nehmen." CR>)>>

<ROUTINE SN-STEPSLIP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das erhöhte Ende liegt auf der Bergabseite. Eine erschöpfte Person würde ihr Gewicht nicht die Treppe hinuntergeschickt bekommen." CR>)
       (<VERB? LOOK-UNDER> <TELL "Ein Kind hat einen Pfeil für sichere Füße in die Unterseite geritzt. Der Pfeil zeigt zum Heizungsverteiler, nicht hinaus in die Kälte." CR>)>>

<ROUTINE SN-CHECKCOAT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Licht ist verdrahtet, um einen Warteplatzt freizuhalten, nicht um einen Zug für den Bahnsteig zu rufen." CR>)
       (<VERB? PUSH> <TELL "Du drückst es und ein schwacher bernsteinfarbener Reflex legt sich im Dampf nieder. Die Station erinnert sich zumindest, dass jemand wartet." CR>)>>

<ROUTINE SN-BOOTMARKS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Gummi hält Abdrücke von zwei verschieden großen Stiefelpaarenpaaren. Keiner ist dein eigener." CR>)
       (<VERB? READ> <TELL "Ein Abdruck endet vor der Kante, während sein kleinerer Partner darüber hinaus drückt. Der Zug war ein gewöhnlicher Auftrag für mindestens zwei Menschen." CR>)>>

<ROUTINE SN-MAIL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Außen leer bis auf einen Fleck, wo ein Stempel abgezogen wurde." CR>)
       (<VERB? OPEN> <TELL "Es ist adressiert an ‚mich, das erste Mal, wenn ich spät zurückkomme.' Die Schreiberin wusste nicht, ob die Post in der richtigen Reihenfolge laufen würde." CR>)>>

<ROUTINE SN-SLOT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Durch den Schlitz kannst du ein altes Quadrat Tageslicht sehen, das die neuen Teile der Station nicht mehr erreicht." CR>)
       (<VERB? LOOK-BEHIND> <TELL "Der Kanal öffnet sich zur alten Rufbox. Ein formeller Stoppbefehl reist schließlich entlang desselben Drahtes wie eine stille Antwort." CR>)>>

<ROUTINE SN-FILM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Auf der nahen Seite endet die Linie hier. Durch die lockere Ecke ist das Papier darunter genau in der Form eines fehlenden Abzweigs wärmer." CR>)
       (<VERB? LOOK-BEHIND> <TELL "Die verworfene Route trägt ein kleines doppeltes Häkchen neben Dienstag. Es war nie nur ein Versandgleis." CR>)>>

<ROUTINE SN-RIM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Kurve ist für eine Hand, die jemanden auf einen Bahnsteig ohne Stufe stützen will. Es war ein Diensteingang, kein öffentlicher." CR>)
       (<VERB? RUB> <TELL "Das Metall ist auf beiden Seiten warm. Ein Zug, der in der Störung wartet, muss seine Türen lange nach dem erleuchtet halten, was ein gewöhnlicher Dienst sie schließen würde." CR>)>>

<ROUTINE SN-CHAINRISE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die zwei Abzweige lassen eine Person dem Oberdeck signalisieren, während die separate Steuerung des Bahnsteigstors unberührt bleibt." CR>)
       (<VERB? MOVE> <TELL "Der obere Abzweig zittert; das Tor bleibt still. Du musst den Bahnsteigverriegelungsschalter nicht kompromittieren, nur um zu sagen, dass jemand hier ist." CR>)>>

<ROUTINE SN-RISERVIEW-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Objektiv vergrößert nur Außenlicht, das über das Bahnsteiggleis fällt. Es könnte kein helles Objekt aus sich selbst heraus erfinden." CR>)
       (<VERB? RUB> <TELL "Du kratzt eine papierdünne Reifline frei. Ein warmer Reflex blitzt im Eis, als wären gerade zwei Windenlichter aneinander vorbeigegangen." CR>)>>

<ROUTINE SN-SLIPKEEPER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Zwei Quittungen können zusammen reisen. Sie dürfen nicht getrennt werden, bis ein wartender Fahrer eine Unterschrift bestätigt." CR>)
       (<VERB? PUSH> <TELL "Das Kohlepapier trägt die Worte einer älteren Schicht: ‚Zähle beide, ob sie hier aussteigen oder nicht.'" CR>)>>

<ROUTINE SN-VIEW-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Platte ist genau dort abgenutzt, wo Finger verweilen. Sie ist auf der Höhe einer ankommenden Fahrgasthand." CR>)
       (<VERB? READ> <TELL "Die eingravierte Anweisung ist keine Zeitregel: ‚Halte, bis die Person hinter dir festen Stand hat.'" CR>)>>




<ROUTINE SN-OUTER-SHUTTER-F ()
 <COND (<VERB? EXAMINE LOOK-BEHIND>
        <TELL "Eine Reifplatte auf der Außenseite. Die Prüftrommel zählt ihre Bewegung, aber die Feder, die sie freigibt, steckt unter dem Eis." CR>)
       (<VERB? OPEN PUSH MOVE>
        <TELL "Du hebst ihn einen Fingernagel breit an, und der Wind drückt ihn wieder hinunter. Der Bahnhof ist von innen offen, heute Nacht nicht vom Bahnsteig." CR>)
       (<VERB? LISTEN KNOCK>
        <TELL "Er antwortet mit einem dünnen Tipper, nicht dem gemessenen Doppelton vom unteren Bahnsteig." CR>)>>

;"Reader-facing suggestions, kept with the book rules they call."
; The experiment belongs to the parser; these cards only describe intentions.
<ROUTINE SUGGEST-ACTIONS ()
 <COND (<EQUAL? ,HERE ,TICKET-HALL> <CHOICE "station.annex.notice.enter" "Geschlossenen Eingang betreten" "oben" ,CHOICE-INVESTIGATE 83> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,STAFF-ROOM> <CHOICE "station.annex.window.enter" "Spätschichtfenster betreten" "norden" ,CHOICE-INVESTIGATE 83> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,GAUGE-ROOM> <CHOICE "station.annex.grate.enter" "Klanggang betreten" "osten" ,CHOICE-INVESTIGATE 83> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,LOWER-PLATFORM> <CHOICE "station.annex.coatwire.enter" "Eisbrücke betreten" "westen" ,CHOICE-INVESTIGATE 83> <CHOICE-DETAILS "group" "move">)>
 <COND (<IN? ,TEST-PUCK ,HERE>
  <CHOICE "station.take-puck" "Keramikscheibe nehmen" "nimm scheibe" ,CHOICE-PROGRESS 100>
  <CHOICE "station.inspect-puck" "Markierungen der Keramikscheibe prüfen" "untersuche scheibe" ,CHOICE-INVESTIGATE 65>)>
 <COND (<EQUAL? ,HERE ,TICKET-HALL>
  <CHOICE "station.clock-listen" "Dem Takt der Uhr lauschen" "lausche" ,CHOICE-INTERACT 60>
  <CHOICE "station.clock" "Den Sekundenzeiger über Null beobachten" "untersuche uhr" ,CHOICE-INVESTIGATE 95>
  <CHOICE "station.staff" "Personalraum erkunden" "westen" ,CHOICE-PROGRESS 90>
  <CHOICE-DETAILS "group" "move">
  <CHOICE "station.gauge" "Messraum betreten" "osten" ,CHOICE-PROGRESS 85>
  <CHOICE-DETAILS "group" "move">
  <CHOICE "station.platform" "Zum Bahnsteig gehen" "norden" ,CHOICE-PROGRESS 80>
  <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,STAFF-ROOM>
   <CHOICE "station.log" "Betriebsbuch des Nachtportiers lesen" "lies betriebsbuch" ,CHOICE-INVESTIGATE 95>
   <CHOICE "station.tap" "Dem Hahn im Personalraum lauschen" "lausche am hahn" ,CHOICE-INTERACT 55>
   <CHOICE "station.cups" "Die zwei abgespülten Tassen ansehen" "untersuche tassen" ,CHOICE-INVESTIGATE 60>
   <CHOICE "station.staff-back" "Zur Schalterhalle zurückkehren" "osten" ,CHOICE-RETURN 75>
   <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,GAUGE-ROOM>
   <CHOICE "station.cradle-tap" "An die Schale klopfen und Anzeige beobachten" "klopfe an schale" ,CHOICE-INTERACT 55>
   <CHOICE "station.cradle" "Aufnehmerschale untersuchen" "untersuche schale" ,CHOICE-INVESTIGATE 70>
   <COND (<IN? ,TEST-PUCK ,WINNER>
     <CHOICE "station.seat" "Keramikscheibe in Schale legen" "lege scheibe in schale" ,CHOICE-PROGRESS 100>)
    (<IN? ,TEST-PUCK ,RECEIVER-CRADLE>
     <CHOICE "station.test" "Rückvergleich starten" "drücke knopf" ,CHOICE-PROGRESS 100>
     <CHOICE "station.recover" "Scheibe aus Schale nehmen" "nimm scheibe" ,CHOICE-INVESTIGATE 55>)>
   <CHOICE "station.gauge-back" "Zur Schalterhalle zurückkehren" "westen" ,CHOICE-RETURN 75>
   <CHOICE-DETAILS "group" "move">)
  (<EQUAL? ,HERE ,LOWER-PLATFORM>
   <CHOICE "station.read-rescue" "Erfahren, was eine Rettung ändern würde" "untersuche schalter" ,CHOICE-INVESTIGATE 90>
   <CHOICE "station.read-latch" "Erfahren, was Quarantäne bewirken würde" "untersuche riegel" ,CHOICE-INVESTIGATE 85>
   <CHOICE "station.call" "In den Tunnel rufen" "sprich mit zug" ,CHOICE-INTERACT 65>
   <CHOICE "station.track" "Knien und Hand auf die warme Schiene legen" "berühre gleis" ,CHOICE-INVESTIGATE 70>
   <COND (,LOOP-OBSERVED
    <CHOICE "station.rescue" "Notbremsung registrieren" "drücke schalter" ,CHOICE-PROGRESS 100>
    <CHOICE "station.quarantine" "Gleis sperren und Fahrer durch die Schiene warnen" "drücke riegel" ,CHOICE-PROGRESS 99>)>
   <CHOICE "station.platform-back" "Zur Schalterhalle zurückkehren" "süden" ,CHOICE-RETURN 75>
   <CHOICE-DETAILS "group" "move">)>>

;"The relief line. The sled moves its load; heat follows the actual brick.
  Both clocks run out of earshot. Neither is a deadline for the berth."
<GLOBAL SN-SLED-MOTION 0>
<GLOBAL SN-SLED-DIVERTED <>>
<GLOBAL SN-BUFFER-SET <>>
<GLOBAL SN-BRICK-WARM <>>
<GLOBAL SN-BRICK-HEAT 0>





















;"Thermal budget advances only for a warmed brick off the hob.
  An exposed brick cools faster; rewrapping cannot restore spent heat."










;"Calder's round is finite. The worker walks her side of the glass while the
  player is elsewhere, but only someone in the adjoining rooms can hear it."
<GLOBAL SN-GLASS-PHASE 0>
<GLOBAL SN-GLASS-MEASURED <>>
<GLOBAL SN-WEDGE-SEATED <>>







<ROUTINE SN-GLASS-TURN-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Ein hohes Schwingtor trifft den Boden an einem zehenhohen Sicherheitseinschnitt. ">
        <COND (,SN-WEDGE-SEATED <TELL "Ein kleiner Gummikeil hält es beiseite. ">)
              (<EQUAL? ,SN-GLASS-PHASE 3> <TELL "Calder hält es mit einem Stiefel zurück, auf der anderen Seite des Glases. ">)
              (T <TELL "Die Feder zieht das Blatt fest über die Trittstufe. ">)>
        <TELL "Gemalte Markierungen liegt im Südwesten; der Filzsteg liegt im Süden. Das Tor nach Nordosten öffnet sich zur Wachplattform, nicht zum Hauptgleis." CR>
        <RTRUE>)>>









<ROUTINE SN-GLASS-FELT-F ()
 <COND (<VERB? EXAMINE LOOK-UNDER>
        <TELL "Die Rollen sind kürzer als eine Tür und länger als ein Stiefel. Unter einer gibt es einen Fleck blanken Blechs, wo das gegabelte Band eine zarte graue Linie hinterlassen hat." CR>)
       (<VERB? RUB>
        <TELL "Der Filz hinterlässt kleine schwarze Fäden an deinen Fingerkuppen, wie verriebener Bleistift." CR>)>>



<ROUTINE SN-BELL-COMB-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "Der Draht hält seine eigenen kleinen Schatten, so wie ein Kamm Haar hält. Jemand hat ihn von Hand heruntergebogen, um die Arbeitsglocke und nicht die Bahnhofsglocke zu übertragen." CR>)
       (<VERB? LISTEN>
        <COND (<EQUAL? ,SN-GLASS-PHASE 0> <TELL "Das Porzellan ist so still, dass man Milch hinter der Wand tropfen hören kann." CR>)
              (T <TELL "Ein kleines Zittern bewegt sich zum Zuggang, durch den Kamm statt quer durch den Raum." CR>)>)>>



<ROUTINE SN-GLASS-PRINT-F ()
 <COND (<VERB? READ EXAMINE>
        <TELL "Die hohe Markierung sagt HUT. Die niedrige Markierung sagt nur HIER, in der Höhe der Hand, die sie gemalt hat." CR>)
       (<VERB? RUB>
        <TELL "Dein Daumen findet eine zweite Linie in der Farbe, wo jemand eine höhere Markierung herausgerieben und heruntergebracht hat." CR>)>>

<ROUTINE SN-GLASS-HANDRAIL-F ()
 <COND (<VERB? EXAMINE LOOK-UNDER>
        <TELL "Jemand hat drei verschiedene Fadenfarben verwendet. Sie alle enden an der Stelle, wo eine kleine Hand das Geländer verlassen könnte, ohne in das Federschwingtor zu treten." CR>)
       (<VERB? RUB>
        <TELL "Es ist wärmer als der nackte Stein, obwohl nichts es von innen erwärmt." CR>)>>

<ROUTINE SN-GLASS-GATE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Es besteht aus zwei Holzstücken, die von einer Feder gehalten werden, die zu hoch ist, um sie zu erreichen. Der untere Einschnitt ist für einen Anschlag gedacht, nicht für einen Fuß." CR>)
       (<VERB? OPEN MOVE PUSH CLOSE>
        <COND (,SN-WEDGE-SEATED <TELL "Der Gummikeil nimmt das Gewicht auf. Zieh ihn erst heraus, wenn du bereit bist, das Tor zu schließen." CR>)
              (<EQUAL? ,SN-GLASS-PHASE 3> <TELL "Calder hält das Tor gerade weit genug auf, um den Sicherheitseinschnitt freizugeben. Du musst nicht gegen die Feder kämpfen." CR>)
              (T <TELL "Die Feder schnappt zurück, sobald du loslässt. Ein Arbeiter auf der anderen Seite kann das Tor festhalten." CR>)>)>>





;"A claim tag is visible evidence before it can be filed. Showing leaves
  it in hand; giving leaves the real tag on Venn's side of the record."
<SYNTAX SHOW OBJECT (HELD CARRIED HAVE) TO OBJECT (FIND ACTORBIT) (IN-ROOM) = V-SN-SHOW>
<SYNTAX SHOW OBJECT (FIND ACTORBIT) (IN-ROOM) OBJECT (HELD CARRIED HAVE) = V-SN-SHOW-TO>
<ROUTINE V-SN-SHOW-TO () <PERFORM ,V?SN-SHOW ,PRSI ,PRSO> <RTRUE>>
<GLOBAL SN-CLAIM-CHECKED <>>
<GLOBAL SN-CLAIM-OFFERED <>>
<GLOBAL SN-CLAIM-TAG-SHOWN <>>
<GLOBAL SN-CLAIM-PENDING <>>

<ROUTINE V-SN-SHOW ()
 <TELL "Du hältst " THE ,PRSO " hoch. " CTHE ,PRSI " bietet keinen Kommentar." CR>>

<ROUTINE SN-CLAIM-OFFICE-F (CONTEXT)
 <COND (<AND <EQUAL? .CONTEXT ,M-ENTER> ,LOOP-OBSERVED>
        <FCLEAR ,SN-CLAIM-PORTER ,INVISIBLE>
        <COND (<AND <NOT ,SN-CLAIM-OFFERED> <NOT ,SN-CLAIM-PENDING>>
               <SETG SN-CLAIM-PENDING T>
               <ENABLE <QUEUE I-SN-CLAIM-OFFER 2>>)>)
       (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Unter der Glasscheibe ist das Ausgabefach gerade breit genug für zwei offene Hände. ">
        <COND (<FSET? ,SN-CLAIM-PORTER ,INVISIBLE>
               <TELL "Es fängt eine ziemlich blasse Kopie deines Gesichts ein. ">)>
        <TELL "Das Frachtbüro liegt im Süden." CR>
        <RTRUE>)>>

<ROUTINE SN-VENN-DESC (CONTEXT)
 <COND (<NOT <EQUAL? .CONTEXT ,M-OBJDESC>> <RFALSE>)
       (<NOT <IN? ,SN-BOGIE-TWILL ,SN-CLAIM-PORTER>>
        <TELL "Eine Gepäckträgerin mit dem Namen VENN, umgekehrt angesteckt, zählt die Zähne auf einer Quittung." CR>)>
 <COND (<IN? ,SN-BOGIE-TWILL ,SN-CLAIM-PORTER>
        <TELL "Venn zieht einen kleinen blauen Faden durch ihre Manschette. Jedes Mal, wenn er hängt, hört sie auf und lässt die Falte locker werden, statt zu ziehen." CR>)>
 <RTRUE>>

<ROUTINE SN-CLAIM-INVITE ()
 <SETG SN-CLAIM-OFFERED T>
 <COND (,SN-CLAIM-PENDING <SETG SN-CLAIM-PENDING <>> <DISABLE <INT I-SN-CLAIM-OFFER>>)>
 <COND (<IN? ,SN-BOGIE-TWILL ,SN-CLAIM-PORTER>
        <TELL "Venn streicht den Stoff glatt. »Genau eine Manschette breit. Wie abgemessen.«" CR>)
       (T <TELL "Venn verdeckt mit dem Daumen das Wort STÜCKE. »Gepäck zähle ich. Menschen nicht.« Sie zupft an der Naht. »Falls du bei den Drehgestellen blauen Stoff findest, könnte ich den hier gut brauchen.«" CR>)>>

<ROUTINE I-SN-CLAIM-OFFER ()
 <SETG SN-CLAIM-PENDING <>>
 <DISABLE <INT I-SN-CLAIM-OFFER>>
 <COND (<EQUAL? ,HERE ,SN-CLAIM-OFFICE>
        <CRLF> <SN-CLAIM-INVITE> <RTRUE>)
       (T <SETG SN-CLAIM-OFFERED T> <RFALSE>)>>

<GLOBAL SN-CUFF-MENDED <>>

<ROUTINE SN-CLAIM-PORTER-F ()
 <COND (<AND <EQUAL? ,PRSI ,SN-CLAIM-PORTER> <VERB? SN-SHOW GIVE>>
        <COND (<EQUAL? ,PRSO ,SN-BOGIE-TWILL>
               <COND (<NOT <HELD? ,PRSO>>
                      <TELL "Venn zeigt dir ihre leere Handfläche, ohne sie näher heranzuziehen." CR>)
                     (<VERB? SN-SHOW>
                      <TELL "Venn hält das ausgefranste Ende ihrer Manschette ans Glas. »Dasselbe Blau darunter. Wenn du das Stück entbehren kannst, kann ich diesen Ärmel wieder herunterklappen.«" CR>)
                     (T <MOVE ,PRSO ,SN-CLAIM-PORTER>
                        <COND (<NOT ,SN-CUFF-MENDED> <SETG SN-CUFF-MENDED T> <SCORE-UPD 5>)>
                        <TELL "Venn nimmt den Köper durch den Handschlitz. Sie legt die Manschette mit der Kreuznaht flach daneben. »Ich kann den anderen Ärmel jetzt in Ruhe lassen.«" CR>)>)
               (T <TELL "Venn richtet ihre Aufmerksamkeit auf den blauen Köper. Das ist das Einzige, wobei sie Hilfe braucht." CR>)>)
       (<EQUAL? ,PRSI ,SN-CLAIM-PORTER> <RFALSE>)
       (<VERB? EXAMINE>
        <TELL "Auf der Unterseite ihrer Manschette hat jemand einen Kreuzstich genäht, an dem sie aufhören kann, sie aufzurollen. ">
        <COND (<IN? ,SN-BOGIE-TWILL ,SN-CLAIM-PORTER>
               <TELL "Die Naht, die sie mit einem Finger zusammenhält, ist bereits mehr blau als grau." CR>)
              (T <TELL "Sie bemerkt, was du anschaust. »Hab nur noch einen Ärmel, der passt«, sagt sie." CR>)>)
       (<VERB? TELL HELLO>
        <COND (<IN? ,SN-BOGIE-TWILL ,SN-CLAIM-PORTER>
               <TELL "»Der Faden reicht gerade noch«, sagt Venn, ohne aufzublicken." CR>)
              (T <SN-CLAIM-INVITE>)>)
       (<VERB? TAKE ATTACK RUB> <TELL "Deine Hand trifft auf Glas. Venns nicht." CR>)>>

<ROUTINE SN-CLAIM-CUBBY-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <TELL "Auf dem Boden des Fachs ist ein heller Fleck. Hier lag jahrelang ein Stapel Quittungen." CR>)
       (<VERB? OPEN CLOSE> <TELL "Das offene Fach hat keine Klappe." CR>)>>

<ROUTINE SN-SERVICE-LAUNCH-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Eine niedrige Bremsrampe endet an der Wand. Im Norden geht es zur Tragenbucht." CR>
        <RTRUE>)>>









<ROUTINE SN-CLAIM-RECEIPT-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "Das Papier hat PERSON auf einer Hälfte, MITGEFÜHRTES GEPÄCK auf der anderen. Es wurde auf ein späteres Formular kopiert, mit nur einer Stelle, um eine Zahl einzutragen." CR>)
       (<VERB? LOOK-BEHIND>
        <TELL "Die Rückseite sagt, in einer Schrift, die klein genug ist, um das untere Fenster benutzt zu haben: NEHMT MEINEN MANTEL NICHT VOM ZÄHLER." CR>)>>



<ROUTINE SN-CLAIM-STEP-F ()
 <COND (<VERB? EXAMINE LOOK-UNDER>
        <TELL "Auf der Unterseite hat jemand WARTE AUF MICH von links nach rechts geschrieben, dann noch einmal von rechts nach links, damit es vom anderen Ende gelesen werden kann." CR>)
       (<VERB? CROSS PUSH RUB>
        <TELL "Die Mitte senkt sich gerade genug, um einen Schritt vor dem nächsten klicken zu lassen. Nicht viel Lärm, wenn du schon neben jemandem gehst." CR>)>>

<GLOBAL SN-CISTERN-TESTED <>>
<GLOBAL SN-CISTERN-DRAINED <>>











<ROUTINE SN-CISTERN-DRUM-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "Die Trommel ist oberhalb der Verbindung wärmer als darunter. Ein Papierstreifen ist dort eingesteckt, wo eine Hand den Unterschied fühlen könnte, bevor man heruntersteigt." CR>)
       (<VERB? KNOCK LISTEN>
        <COND (,SN-CISTERN-DRAINED
               <TELL "Dein Klang erreicht die Eisenpfanne über dir und hört dort auf." CR>)
              (T <TELL "Wasser antwortet unter dem Kupfer. Du kannst nicht sofort erkennen, welchen Ton du gemacht hast." CR>)>)>>



<ROUTINE SN-CISTERN-SCREEN-F ()
 <COND (<VERB? EXAMINE RUB LOOK-UNDER>
        <TELL "Die äußeren Stäbe sind trocken, wo der Boden sie lässt. Ihre Innenseiten glänzen mit hartem, flachem Wasser." CR>)
       (<VERB? OPEN MOVE PUSH>
        <TELL "Das Gitter wird von vier alten Nieten gehalten. Hier aufzustemmen würde eine Hand unter den Fall bringen; das Korbnetz darunter ist für lose Dinge gemacht." CR>)>>

<ROUTINE SN-CISTERN-TALLY-F ()
 <COND (<VERB? READ EXAMINE>
        <TELL "Die Zeilen geben eine Reihenfolge: PRÜFHAHN NACH AUSSEN, DANN ABLAUFSPINDEL ÖFFNEN. Darunter, in einem viel kleineren Stempel: NIMM DEN SCHLÜSSEL WIEDER MIT." CR>)
       (<VERB? LOOK-BEHIND LOOK-UNDER>
        <TELL "Der verborgene Rand hat eine sorgfältige Korrektur. Es steht UNTERE PLATTE statt UNTERE PERSON." CR>)>>

<ROUTINE SN-CISTERN-PETCOCK-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Ein Vierkantknopf sitzt zu weit hinter dem runden Rand für eine Hand. Eine Messinggabel würde ihn erreichen." CR>)
       (<VERB? SPIN MOVE>
        <TELL "Der Rand dreht sich leicht unter deinen Fingern. Der Prüfknopf selbst nicht. Drehe den Prüfhahn mit dem Gabelschlüssel." CR>)
       (<VERB? LISTEN RUB>
        <COND (,SN-CISTERN-TESTED
               <TELL "Eine schmale Markierung bleibt auf der äußeren Hälfte des alten braunen Rings. Der Prüfstrom floss vom Heizer weg." CR>)
              (T <TELL "Der untere Rand ist kühl und trocken. Durch den Prüfschnitt fließt nichts." CR>)>)>>

<ROUTINE SN-CISTERN-SPINDLE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Hinter dem Eisenkragen gibt es eine Vierkantbuchse. Der Ablauf ">
        <COND (,SN-CISTERN-DRAINED <TELL "ist offen zum niedrigen Bett.">)
              (T <TELL "ist gegen den Hügel geschlossen.">)>
        <CRLF>)
       (<VERB? SPIN MOVE>
        <TELL "Der Kragen bewegt die Welle nicht. Verwende eine Gabel, die den Vierkantknopf erreichen kann." CR>)>>



<ROUTINE SN-CISTERN-BRIDGE-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Eine paddelförmige Platte reicht hinauf zum Ablaufgang. ">
        <COND (,SN-CISTERN-DRAINED <TELL "Du kannst trockene Rippen oben drauf sehen, bis zum oberen Rand. ">)
              (T <TELL "Graues Wasser bedeckt seine Rippen, bis sie die ferne Wand treffen. ">)>
        <TELL "Die Zählhöhle liegt im Westen, die Gezeitenstufen im Norden, und die Platte führt hinauf, wenn sie trocken ist." CR>
        <RTRUE>)>>

<ROUTINE SN-CISTERN-BOARD-F ()
 <COND (<VERB? EXAMINE RUB LOOK-UNDER>
        <COND (,SN-CISTERN-DRAINED
               <TELL "Die Rippen sind jetzt trocken; selbst in dünnen Schuhen könnte man fühlen, wo der nächste Schritt ist. Dies ist der Weg hinauf zum Ablaufgang." CR>)
              (T <TELL "Unter der grauen Oberfläche schwankt die Platte wie ein Handgelenk im schlechten Licht. Es gibt noch keinen sicheren Platz, um das Gewicht aufzusetzen." CR>)>)
       (<VERB? CROSS>
        <COND (,SN-CISTERN-DRAINED <DO-WALK ,P?UP> <RTRUE>)
              (T <TELL "Die Platte geht unter Wasser, bevor dein Fuß seine nächste Rippe erreicht. Die Grube ist noch voll." CR>)>)>>

<ROUTINE SN-CISTERN-PEGS-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "Drei Knoten, gebunden, wo Finger drei verschiedener Längen sie finden könnten.">
        <COND (,SN-CISTERN-DRAINED <TELL " Keiner ist jetzt nass.">)
              (T <TELL " Wasser schaukelt den untersten Knoten vor und zurück.">)>
        <CRLF>)>>



<ROUTINE SN-CISTERN-CHANNEL-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (,SN-CISTERN-DRAINED
               <TELL "Zwei Noten pflegten sich hier gegenseitig zu klopfen. Jetzt lässt der offene Arm das Wasser weg und lässt den Heizer still." CR>)
              (T <TELL "Der nähere Arm der Gabel ist zu flach, um bergauf abzulaufen. Der zweite gibt einen hohlen Schlag und wartet." CR>)>)>>

;"What a passenger wants to say is separate from what the operator must
  decide. No turn clock, password, or irreversible gift buys a goodbye."
<SYNTAX WAVE TO OBJECT (FIND ACTORBIT) (IN-ROOM) = V-WAVE>
<SYNTAX SAY OBJECT (IN-ROOM) = V-SN-SAY-PANE>

<GLOBAL SN-GOODBYE-MET <>>
<GLOBAL SN-GOODBYE-TICKET-SEEN <>>
<GLOBAL SN-GOODBYE-CHOICE 0>
<GLOBAL SN-GOODBYE-WORD-HEARD <>>
<GLOBAL SN-GOODBYE-HAND-SEEN <>>

<ROUTINE SN-GOODBYE-PANE-F (CONTEXT)
 <COND (<AND <EQUAL? .CONTEXT ,M-ENTER> ,LOOP-OBSERVED>
        <FCLEAR ,SN-GOODBYE-NELLA ,INVISIBLE> <FCLEAR ,SN-GOODBYE-BAG ,INVISIBLE>
        <COND (<NOT ,SN-GOODBYE-MET>
               <SETG SN-GOODBYE-MET T>
               <TELL "Auf der anderen Seite der Scheibe hört Nella auf, einer Schülerin eine Schultasche abzunehmen. Stattdessen stützt sie sie auf ihrem Knie ab, damit das Kind sie weiter halten kann." CR>)>
        <RFALSE>)
       (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "Der niedrige Schiebeflügel liegt klar am Rahmen. ">
        <COND (<FSET? ,SN-GOODBYE-SASH ,OPENBIT> <TELL "Eine Lücke darunter lässt Worte durch. ">)
              (T <TELL "Er ist geschlossen. ">)>
        <COND (<FSET? ,SN-GOODBYE-NELLA ,INVISIBLE>
               <TELL "Dein Mantel ist die einzige Bewegung im Glas. ">)>
        <TELL "Eine Abschiedskarte liegt hier. Stufen führen hinunter zum alten Signalraum." CR>
        <RTRUE>)>>

<ROUTINE SN-NELLA-PANE-DESC (CONTEXT)
 <COND (<NOT <EQUAL? .CONTEXT ,M-OBJDESC>> <RFALSE>)
       (<EQUAL? ,SN-GOODBYE-CHOICE 1>
        <TELL "Nella lehnt sich gerade weit genug zurück, damit das Kind ein Wort versuchen kann, ohne dass jemand es vorgibt." CR>)
       (<EQUAL? ,SN-GOODBYE-CHOICE 2>
        <TELL "Neben Nella ruht eine kleine Hand mit der Handfläche nach außen, nicht mehr um die Tasche geballt." CR>)
       (T <TELL "Nella wartet neben einem Kind, dessen Schultasche eine Schnalle geschlossen und eine offen hat." CR>)>
 <RTRUE>>

<ROUTINE SN-GOODBYE-WAVE ()
 <COND (<EQUAL? ,SN-GOODBYE-CHOICE 2>
        <TELL "Das Kind kennt das Zeichen jetzt. Diesmal kommen beide Hände gleichzeitig hin." CR>)
       (,SN-GOODBYE-HAND-SEEN
        <SETG SN-GOODBYE-CHOICE 2>
        <TELL "Du legst deine Hand wieder an die niedrige Scheibe. Nella macht Platz für das Zeichen, das du bereits kennst." CR>)
       (T <SETG SN-GOODBYE-CHOICE 2> <SETG SN-GOODBYE-HAND-SEEN T>
          <TELL "Du hältst deine Handfläche tief, wo sie nicht wie ein Befehl aussieht. Nach einem Moment nimmt das Kind eine Hand von der Tasche und ahmt dich nach. Nella bittet sie nicht, etwas zu sagen." CR>)>>

<ROUTINE SN-GOODBYE-SAY ()
 <COND (<NOT <FSET? ,SN-GOODBYE-SASH ,OPENBIT>>
        <TELL "Deine Worte enden gegen das Glas. Hebe den niedrigen Schiebeflügel an, wenn du möchtest, dass sie dich hört, oder winke, wo ihre Augen dich finden können." CR>)
       (,SN-GOODBYE-WORD-HEARD
        <SETG SN-GOODBYE-CHOICE 1>
        <TELL "Nella nickt, bittet das Kind aber nicht, das Wort erneut zu üben." CR>)
       (T <SETG SN-GOODBYE-CHOICE 1> <SETG SN-GOODBYE-WORD-HEARD T>
          <TELL "»Ein Wort dann«, sagt Nella, und hört dort auf. Das Kind versucht zuerst einen längeren Atem. »Zuhause«, sagt sie, nicht ganz zu dir und nicht ganz zu sich selbst. »Das ist alles, was ich sagen will, wenn wir dort ankommen.«" CR>)>>

<ROUTINE V-SN-SAY-PANE ()
 <COND (<AND <EQUAL? ,HERE ,SN-GOODBYE-PANE>
             <EQUAL? ,PRSO ,SN-GOODBYE-CARD>
             <NOT <FSET? ,SN-GOODBYE-NELLA ,INVISIBLE>>>
        <SN-GOODBYE-SAY>)
       (T <V-SAY>)>>

<ROUTINE SN-GOODBYE-NELLA-F ()
 <COND (<AND <EQUAL? ,PRSI ,SN-GOODBYE-NELLA> <VERB? SN-SHOW GIVE>>
        <COND (<VERB? GIVE>
               <TELL "Nella berührt die Innenseite der Scheibe mit zwei Fingern. Sie kann sehen, was du hast, aber es gibt nirgendwo, es hindurchzugeben." CR>)
              (<NOT <EQUAL? ,PRSO ,SN-DRAWER-PROP>>
               <TELL "Nella versucht, diese Form mit etwas in der Kabine in Einklang zu bringen. Dann schüttelt sie einmal den Kopf." CR>)
              (<NOT <HELD? ,SN-DRAWER-PROP>>
               <TELL "Du brauchst das Papier in der Hand, um es ans Licht zu halten." CR>)
              (T <SETG SN-GOODBYE-TICKET-SEEN T>
                 <COND (,SN-TICKET-DATED
                        <TELL "Nella liest ein Datum und dann das andere. Sie legt ihren Finger an die Bleistiftwörter, um den Blendglanz zu verdecken. Du kannst ihr Lippenlesen: »Du hast die Tassen doch draußen gelassen.« Sie dreht ihre eigene Hand, um dem Kind zu zeigen, wo es hinschauen soll. Die Fahrkarte bleibt bei dir." CR>)
                       (T <TELL "Nella erkennt ihre Bleistiftzeile über das Teegeschirr. Sie berührt diesen Teil des Glases. Das Kind blickt über ihren Arm, mehr am Handschrift als am Entwertungsstempel interessiert." CR>)>)>)
       (<AND <VERB? WAVE> <OR <EQUAL? ,PRSO ,SN-GOODBYE-NELLA>
                             <EQUAL? ,PRSI ,SN-GOODBYE-NELLA>>>
        <SN-GOODBYE-WAVE>)
       (<EQUAL? ,PRSI ,SN-GOODBYE-NELLA> <RFALSE>)
       (<VERB? EXAMINE>
        <TELL "Da ist der kleine Streifen an ihrem Kragen, wo das Kabinenmikrofon gerieben hat. Nella bemerkt, dass du schaust, und verschiebt ihr Knie erneut, um der Tasche mehr Platz zu geben." CR>)
       (<VERB? TELL HELLO>
        <COND (<EQUAL? ,PRSI ,SN-GOODBYE-CARD> <SN-GOODBYE-SAY>)
              (<NOT <FSET? ,SN-GOODBYE-SASH ,OPENBIT>>
               <TELL "Nella kann sehen, wie sich deine Lippen bewegen, aber alles, was du auf dieser Seite hörst, ist deine eigene Stimme. Sie berührt den niedrigen Schiebeflügel, dann hält sie ihre Handfläche, wo du sie sehen kannst." CR>)
              (<EQUAL? ,SN-GOODBYE-CHOICE 1>
               <TELL "»Zuhause«, wiederholt Nella, nicht als Befehl. »Sie hat es gewählt. Lass ihr das Wort, bis jemand Zeit hat, es zu hören.«" CR>)
              (<EQUAL? ,SN-GOODBYE-CHOICE 2>
               <TELL "»Du musst es jetzt nicht sagen«, sagt Nella zum Kind. »Lass deine Hand dort, wenn du möchtest.«" CR>)
              (,SN-GOODBYE-TICKET-SEEN
               <TELL "»Ich habe nicht um meinen Namen auf der Fahrkarte gebeten«, sagt Nella. »Nur um einen Platz für eine Tasse.« Sie schaut herunter. »Möchtest du sie nach dem Abschied fragen?«" CR>)
              (T <TELL "»Das Letzte, was ich brauche, ist eine weitere Anweisung«, sagt Nella. Ihr Daumen arbeitet an der losen Schnalle, ohne zu schauen. »Frag nach dem Abschied, wenn du ihr Wort hören möchtest, oder winke ihr zu. Du musst das Gleis hier nicht entscheiden.«" CR>)>)
       (<VERB? LISTEN>
        <COND (<FSET? ,SN-GOODBYE-SASH ,OPENBIT>
               <TELL "Die lose Schnalle macht ein dünnes Geräusch gegen das Glas. Nella lässt sie läuten statt sie ihr zuzumachen." CR>)
              (T <TELL "Durch den geschlossenen Schiebeflügel hörst du die Station, nicht die Kabine. Zwei Menschen auf der anderen Seite sind still genug zum Beobachten." CR>)>)
       (<VERB? TAKE ATTACK RUB>
        <TELL "Hier ist Glas. Was durchgeht, ist ein Blick, keine Hand." CR>)>>

<ROUTINE SN-GOODBYE-SASH-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "Der Griff liegt tiefer als der Handabdruck eines Erwachsenen. Du kannst ihn für die Sprache anheben oder ihn geschlossen lassen und trotzdem eine Hand sehen." CR>)
       (<VERB? LOOK-INSIDE LOOK-BEHIND>
        <COND (<FSET? ,SN-GOODBYE-NELLA ,INVISIBLE>
               <TELL "Hinter deiner eigenen Spiegelung hat die nächste Scheibe kein eigenes Licht." CR>)
              (T <TELL "Du kannst die abgenutzte Stelle an Nellas Manschette und beide Schnallen der Tasche des Kindes sehen. Selbst wenn er geschlossen ist, versteckt das Glas keine Hände." CR>)>)
       (<VERB? LISTEN>
        <COND (<FSET? ,SN-GOODBYE-BAG ,INVISIBLE>
               <TELL "Das Glas hält die Bahnsteigklingel draußen, außer an ihrem allerletzten Rand." CR>)
              (T <PERFORM ,V?LISTEN ,SN-GOODBYE-BAG>)>)
       (<VERB? OPEN RAISE>
        <COND (<FSET? ,SN-GOODBYE-SASH ,OPENBIT>
               <TELL "Die Lücke ist bereits breit genug für ein Wort." CR>)
              (T <FSET ,SN-GOODBYE-SASH ,OPENBIT>
                 <TELL "Du hebst den Schiebeflügel um die Breite eines Fingers an.">
                 <COND (<FSET? ,SN-GOODBYE-NELLA ,INVISIBLE>
                        <TELL " Dein eigener Atem klingt näher.">)
                       (T <TELL " Da ist das Geräusch eines Reißverschlusses, der zu seinem Anschlag kommt. Nella lässt die Pause offen.">)>
                 <CRLF>)>)
       (<VERB? CLOSE LOWER>
        <COND (<FSET? ,SN-GOODBYE-SASH ,OPENBIT>
               <FCLEAR ,SN-GOODBYE-SASH ,OPENBIT>
               <TELL "Du senkst den Schiebeflügel. Eine Handfläche würde noch durch das Glas zu sehen sein." CR>)
              (T <TELL "Der Schiebeflügel ist bereits unten." CR>)>)>>

<ROUTINE SN-GOODBYE-CARD-F ()
 <COND (<VERB? READ EXAMINE>
        <TELL "In zwei Händen: SCHIEBEFLÜGEL ANHEBEN UM EIN WORT ZU HÖREN. NACH DEM ABSCHIED FRAGEN. ODER TIEF WINKEN, MIT OFFENER HANDFLÄCHE." CR>)
       (<VERB? TAKE>
        <TELL "Jemand hat eine Stecknadel durch jede Ecke gesteckt, um sie in der richtigen Höhe zu lassen." CR>)>>

<ROUTINE SN-GOODBYE-MITTEN-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "Einer seiner Daumen wurde geflickt, bevor einer der Fingerkuppen. Ein neuer grauer Stich hält ein loses Ende, versucht aber nicht, die Wolle zu passen." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "Die Schraube des niedrigen Hakens zeigt kaum einen Finger über der Wand. Ein kleiner Mantel hätte dort gehangen, ohne zu schleifen." CR>)>>

<ROUTINE SN-GOODBYE-TREAD-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "Die nahe Seite hat die flachen Abdrücke, die Menschen hinterlassen, wenn sie warten, ohne eine Ferse abzusetzen." CR>)
       (<VERB? CROSS>
        <TELL "Du gehst die Länge des Trittes. Draußen klingelt die Glocke weiter; sie muss das Geräusch von dir nicht überdecken." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "Die Kante ist mit dem Stein verbunden. Es gibt keinen kalten Raum, in dem ein Fuß hängen bleiben könnte." CR>)>>

<ROUTINE SN-GOODBYE-CHAIR-F ()
 <COND (<VERB? CLIMB-ON BOARD>
        <TELL "Du sitzt gerade lang genug, damit die hohe Scheibe deinen Blickfeld verlässt. In dieser Höhe kannst du die Schiene auf beiden Seiten des Fensters sehen, nicht nur dein eigenes Spiegelbild." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "Der kleine Spiegel fängt zwei Gesichter auf einmal, wenn das nähere sich herunterbeugt. Er könnte dort platziert worden sein, damit ein Kind sehen kann, wenn jemand zurückschaut." CR>)
       (<VERB? EXAMINE RUB>
        <TELL "Das Scharnier war fast durchgewetzt, bevor jemand es umgedreht und die andere Seite benutzt hat." CR>)>>

<ROUTINE SN-GOODBYE-PALMS-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "Der untere Abdruck zeigt jeden Finger. Im oberen wurde ein Daumen angehoben, als ob die Person etwas anderes zu halten hätte." CR>)
       (<VERB? LISTEN>
        <COND (,LOOP-OBSERVED
               <TELL "Von der gemeinsamen Scheibe im Osten: ein Klopfen, das klingt, als wäre es von der Innenseite eines Handschuhs gemacht worden." CR>)
              (T <TELL "Ein einziges trockenes Geräusch. Es könnte ein Knöchel sein, wenn es nicht so sehr dem Abkühlen des Glases ähneln würde." CR>)>)>>

<ROUTINE SN-GOODBYE-CODA ()
 <COND (<EQUAL? ,SN-GOODBYE-CHOICE 1>
        <COND (<EQUAL? ,STATION-END 1>
               <TELL "An der untersten Stufe versucht das Kind das eine Wort, das es für die Ankunft gewählt hat. »Zuhause.« Nella wartet, bis sie fertig ist, bevor sie die Tasche hebt." CR>)
              (T <TELL "Kurz bevor die Schiene abkühlt, findet eine Stimme die Lücke nach dem Antworton. »Zuhause«, sagt das Kind, als ob dies jetzt stattdessen auf jener Seite wahr sein wird." CR>)>)
       (<EQUAL? ,SN-GOODBYE-CHOICE 2>
        <COND (<EQUAL? ,STATION-END 1>
               <TELL "Durch eine Lücke im Zugfenster bekommst du dieselbe kleine flache Hand. Das Kind senkt sie erst, wenn es die unterste Stufe erreichen kann." CR>)
              (T <TELL "Du bittest nicht um eine zweite Antwort. Im letzten Licht aus der gemeinsamen Scheibe bleibt eine kleine Handfläche oben, bis der Zug gegangen ist." CR>)>)>>

<ROUTINE SN-GOODBYE-BAG-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
        <TELL "Eine Schnalle hat einen blassen Kreis in das Glas gekratzt. Der andere Riemen ist stramm über etwas Eckigem gezogen, das du nicht sehen kannst.">
        <COND (<EQUAL? ,SN-GOODBYE-CHOICE 2> <TELL " Nur eine Hand hält sie jetzt.">)>
        <CRLF>)
       (<VERB? OPEN TAKE RUB>
        <TELL "Die Tasche befindet sich auf der anderen Seite der Scheibe. Du kannst den Riemen nicht erreichen, ohne das Kind zu bitten, sie abzusetzen." CR>)
       (<VERB? LISTEN>
        <COND (<FSET? ,SN-GOODBYE-SASH ,OPENBIT>
               <TELL "Die lose Schnalle schlägt einmal gegen das Glas. Du kannst die Stille danach hören." CR>)
              (T <TELL "Du siehst, wie die Schnalle das Glas berührt, aber du hörst sie nicht mit dem heruntergelassenen Schiebeflügel." CR>)>)>>

;"One barred aperture, three physically different roles: look through it,
  lift its obstruction with a real tool, or reach for the thing behind it."
<GLOBAL SN-BOGIE-HIGH <>>

<ROUTINE SN-DRAWBAR-DESC (CONTEXT)
 <COND (<NOT <EQUAL? .CONTEXT ,M-OBJDESC>> <RFALSE>)
       (,SN-BOGIE-HIGH <TELL "Die Zugstange zeigt wie ein gebogener Finger in die Decke. Die eingehakte Sperrklinke trägt ihr ganzes Gewicht.">)
       (T <TELL "Die Zugstange hängt fast bis zum Boden, quer über die einzige trockene Nische.">)>
 <COND (<IN? ,SN-BUNK-PROP ,SN-BOGIE-DRAWBAR>
        <TELL " Das freie Ende des Lederriemens liegt außerhalb des Rahmens.">)>
 <CRLF>
 <RTRUE>>

<ROUTINE SN-BOGIE-FRAME-F ()
 <COND (<EQUAL? ,PRSI ,SN-BOGIE-FRAME>
        <COND (<VERB? PUT PUT-ON PUT-UNDER THROW>
               <COND (,SN-BOGIE-HIGH <TELL "Lass nichts dort, wo die Zugstange fallen muss." CR>)
                     (T <TELL "Die Zugstange füllt die Öffnung. Du kannst nichts dahinter legen." CR>)>)>)
       (<VERB? EXAMINE LOOK-INSIDE SEARCH LOOK-UNDER LOOK-BEHIND>
        <TELL "Die Achsblöcke halten die Räder frei, aber die Zugstange ">
        <COND (,SN-BOGIE-HIGH <TELL "ist von ihrer Sperrklinke gehalten. Jetzt ist Platz für einen Arm in der trockenen Nische.">)
              (T <TELL "liegt quer über der trockenen Nische. Du kannst darunter sehen, aber ihre Kante kommt herunter wie eine Klinge.">)>
        <COND (<IN? ,SN-BOGIE-TWILL ,SN-BOGIE-FRAME>
               <TELL " Dahinter liegt " A ,SN-BOGIE-TWILL ", noch in seiner Fabrikfalte.">)>
        <CRLF>)
       (<VERB? CLIMB-ON ENTER STAND-ON SIT THROUGH CROSS>
        <TELL "Der Rahmen zittert, als du dein Gewicht darauf legst. Du steigst ab, bevor die Räder den Boden finden können." CR>)
       (<VERB? MOVE PUSH PULL TAKE>
        <TELL "Vier Achsblöcke tragen das Gewicht. Wenn du den Rahmen bewegst, hören alle vier gleichzeitig auf, ihre Arbeit zu tun." CR>)>>

<ROUTINE SN-BOGIE-CONT-F ()
 <COND (<AND <EQUAL? ,PRSO ,SN-BOGIE-TWILL> <NOT ,SN-BOGIE-HIGH>>
        <COND (<VERB? EXAMINE>
               <TELL "Nah genug, um das Gewebe zu sehen, nicht nah genug, um eine Hand darauf zu legen. Die Zugstange ist im Weg." CR>)
              (<VERB? LISTEN SMELL>
               <TELL "Nichts vom Stoff selbst. Das Eisen darüber riecht nach altem Regen." CR>)
              (T <TELL "Du müsstest dein Handgelenk unter die Zugstange legen. Das Gewicht ist zu viel, um es von innen zu halten." CR>)>)>>

<ROUTINE SN-BOGIE-LIFT ()
 <COND (,SN-BOGIE-HIGH <TELL "Die Sperrklinke hat sie bereits." CR>)
       (<NOT <IN? ,SN-BUNK-PROP ,SN-BOGIE-DRAWBAR>>
        <TELL "Die Stange ist zu niedrig, um sie von außen zu halten. Es gibt keinen sicheren Platz, um die Finger darum zu legen." CR>)
       (T <SETG SN-BOGIE-HIGH T>
          <TELL "Du trittst zur Seite und lehnst dich am Riemen zurück. Die Zugstange kommt langsam genug hoch, um ihr mit den Augen zu folgen. Die Sperrklinke nimmt ihr Gewicht mit einem einzigen Klick auf." CR>)>>

<ROUTINE SN-BOGIE-DRAWBAR-F ()
 <COND (<EQUAL? ,PRSI ,SN-BOGIE-DRAWBAR>
        <COND (<VERB? PUT PUT-ON TIE>
               <COND (<NOT <EQUAL? ,PRSO ,SN-BUNK-PROP>>
                      <TELL "Es braucht etwas, das sich um die Spitze biegen kann, ohne zu kratzen, wenn es das Gewicht aufnimmt." CR>)
                     (<NOT <HELD? ,PRSO>>
                      <TELL "Bring den Lederriemen hierher und befestige ihn von außen." CR>)
                     (T <MOVE ,PRSO ,SN-BOGIE-DRAWBAR>
                        <TELL "Du schlängst eine breite Schlaufe um die Spitze der Zugstange. Das andere Ende bleibt gut außerhalb der Öffnung." CR>)>)>)
       (<VERB? LOOK-UNDER LOOK-BEHIND>
        <PERFORM ,V?LOOK-UNDER ,SN-BOGIE-FRAME>
        <RTRUE>)
       (<VERB? EXAMINE>
        <TELL "Die Spitze ist darunter hohl, etwa in der Breite eines Tragegartenriemens. ">
        <COND (,SN-BOGIE-HIGH <TELL "Die Sperrklinke hält das gesamte Gewicht oben." CR>)
              (T <TELL "Die Sperrklinke würde einrasten, wenn du das Gewicht anheben könntest, ohne darunter zu kommen." CR>)>)
       (<VERB? RAISE MOVE> <SN-BOGIE-LIFT>)
       (<VERB? PUSH LOWER>
        <COND (,SN-BOGIE-HIGH <SETG SN-BOGIE-HIGH <>>
               <TELL "Von der Seite drückst du die Sperrklinke. Die Zugstange fällt wieder in die Öffnung." CR>)
              (T <TELL "Die Stange kann nicht tiefer gehen." CR>)>)>>

<ROUTINE SN-BOGIE-TWILL-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "Dieser Streifen hat eine fertige Kante. Genug, um eine abgenutzte Manschette umzuklappen, nicht genug, um einen neuen Ärmel anzufangen." CR>)>>
