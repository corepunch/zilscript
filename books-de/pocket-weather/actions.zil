<SYNTAX SHOW OBJECT (HAVE) TO OBJECT (FIND ACTORBIT) = V-SHOW>
<SYNTAX HINT = V-WEATHER-HINT>
<SYNONYM HINT HINTS HELP>
<SYNTAX TURN OBJECT = V-SPIN>
<SYNTAX TIE OBJECT AROUND OBJECT = V-TIE>
<SYNTAX WRAP OBJECT AROUND OBJECT = V-TIE>
<SYNTAX STEAM OBJECT OVER OBJECT = V-STEAM>
<SYNTAX CLEAR OBJECT WITH OBJECT (HELD CARRIED HAVE) = V-DIG>
<SYNTAX SCOOP OBJECT WITH OBJECT (HELD CARRIED HAVE) = V-DIG>
<SYNTAX WRITE OBJECT = V-WRITE>
<SYNTAX WRITE ON OBJECT = V-WRITE>
<SYNTAX TALK TO OBJECT (FIND ACTORBIT) (IN-ROOM) ABOUT OBJECT = V-TELL>
<SYNTAX CHOOSE OBJECT = V-CHOOSE-RAIN>
<SYNTAX DRIZZLE OBJECT = V-DRIZZLE>
<SYNTAX SHOWER OBJECT = V-SHOWER>
<SYNTAX WALK ACROSS OBJECT (IN-ROOM ON-GROUND) = V-CROSS>
<SYNTAX STAND ON OBJECT (FIND SURFACEBIT IN-ROOM ON-GROUND) = V-PW-STAND-ON>

<SYNTAX TIE OBJECT OBJECT = V-TIE>
<SYNONYM HINT TIPP HILFE>
<SYNONYM STEAM DÄMPFE DAEMPFE>
<SYNONYM WRITE SCHREIBE SCHREIB>
<SYNONYM CHOOSE WÄHLE WAEHLE>
<SYNONYM TIE BINDE>
<SYNONYM UNTIE LÖSE LOESE>
<SYNTAX STEAM OBJECT WITH OBJECT = V-STEAM>
<SYNTAX HALT OBJECT ABOUT OBJECT = V-STEAM>
<SYNONYM HALT HALTE>
<SYNTAX WRITE OBJECT ON OBJECT = V-WRITE-ON>

;"The terrace's spring carries a knock to the perch. Hearing the approach
  is separate from releasing the catch; neither state runs on a clock."
<CONSTANT ROOF-QUIET 0>
<CONSTANT ROOF-SET 1>
<CONSTANT ROOF-HEARD 2>
<GLOBAL ROOF-SIGNAL ROOF-QUIET>

<ROUTINE GO ()
	;"Keep these full names distinct despite six-character dictionary keys."
	<VOC-EXACT "wetterkarte" "karte">
	<VOC-EXACT "wetterkiste" "kiste">
	<VOC-EXACT "bremsspule" "spule">
	<VOC-EXACT "bremsstift" "stift">
	<V-VERSION> <CRLF>
	<SETG COMPACT-ROOM-LISTS T>
	<SETG HERE ,DISPATCH> <SETG VERBOSE T> <SETG LIT T>
	<SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
	<TELL "Deine erste Wettervorhersage ist dir davongelaufen. Nimbus, die einzige Regenwolke der Stadt, hat sich versteckt. Bis der Umzug beginnt, braucht die Postmeisterin einen Plan für den Regen." CR CR>
	<TELL D ,HERE CR>
	<V-LOOK> <MAIN-LOOP> <AGAIN>>
<ROUTINE DISPATCH-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "Auf der Glocke der Wetterpost perlt Regen.">
	 <COND (<AND ,AGREED <IN? ,MICA ,DISPATCH>> <TELL " Mica wartet auf deine überarbeitete Vorhersage.">)
	       (<IN? ,MICA ,DISPATCH> <TELL " Mica steht neben einer unfertigen Vorhersage und wippt ungeduldig mit dem Fuß.">)
	       (T <TELL " Die Postmeisterin ist gerade unterwegs.">)>
	 <TELL " Im Norden liegt die Terrasse. Aus der Küche im Westen duftet es nach Gebäck. Die Treppe zum Archiv führt nach Süden hinunter, der Vorhersagebalkon liegt im Osten." CR>)>>
<ROUTINE TERRACE-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "Auf der Terrasse knacken die sonnenwarmen Ziegel.">
	 <COND (,PUBLISHED
	        <COND (<IN? ,CLOUD ,TERRACE> <TELL " Wolke Nimbus schwebt hier, während die neue Vorhersage summt.">)
	              (T <TELL " Über dir summt die neue Vorhersage.">)>)
	       (<AND ,AGREED <IN? ,CLOUD ,TERRACE>> <TELL " Wolke Nimbus schwebt hier. Ihr könnt nun gemeinsam den Regen auswählen.">)
	       (,WIND-KNOWN <TELL " Der Wind weht von der Mulde zum Garten.">)
	       (<IN? ,ROOK ,ROOKERY> <TELL " Die Wetterfahne steht trotz des Winds still.">)
       (T <TELL " Über dir schwingt die Wetterfahne frei.">)>
	 <TELL " Eine Leiter führt zur Wetterfahne. Der Bogen liegt im Norden, der Regengarten im Osten und die Wetterpost im Süden." CR>)>>
<ROUTINE VANE-DECK-F (RARG)
	<COND (<AND <EQUAL? .RARG ,M-ENTER> <EQUAL? ,ROOF-SIGNAL ,ROOF-SET>>
	       <SETG ROOF-SIGNAL ,ROOF-HEARD>
	       <COND (<IN? ,ROOK ,VANE-DECK>
	              <TELL "Aster lehnt sich über das Geländer. „Falls das Dach ruft: Ich bin nicht da.“" CR>)
	             (<IN? ,ROOK ,ROOKERY>
	              <TELL "Aus dem Krähennest ruft Aster: „Falls das Dach ruft: Ich bin nicht da.“" CR>)>
	       <RFALSE>)
	      (<EQUAL? .RARG ,M-LOOK>
	 <TELL "Auf dem Wetterhahnsteg steht die Wetterfahne aus Messing.">
	 <COND (<IN? ,ROOK ,ROOKERY> <TELL " Der Pfeil steckt fest.">)
	       (T <TELL " Krähe Aster bewundert ihren neuen Schatz auf dem Geländer.">)>
	 <TELL " Die Leiter führt zur Terrasse hinunter, das Krähennest liegt im Westen. Im Osten zerrt eine graue Fahne am Geländer." CR>)>>
<ROUTINE ROOKERY-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "Zitronenseifenduft steigt ins Knopfkrähennest.">
	 <COND (<IN? ,ROOK ,ROOKERY> <TELL " Krähe Aster steht auf dem Gegengewicht der Wetterfahne.">)
	       (T <TELL " Das Gegengewicht schwingt frei.">)>
	 <TELL " Der Wetterhahnsteg liegt im Osten. Im Süden führt der Weg hinunter zur Wäscherei." CR>
        <TELL "Über den Nestern führen Dachschiefer hinauf zur Rinnenkrone." CR>)>>
<ROUTINE LAUNDRY-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "In der kleinen Wäscherei klappern Wäscheklammern. Daneben hängt eine Waschschürze">
	 <COND (<FSET? ,BUTTON ,INVISIBLE> <TELL ", deren Taschen prall gefüllt sind.">)
	 (T <TELL ", deren Taschen jetzt flach sind">
	    <COND (<AND <FSET? ,BUTTON ,NDESCBIT> <IN? ,BUTTON ,LAUNDRY>>
		   <TELL ", ein Messingknopf">
		   <COND (<AND <FSET? ,RIBBON ,NDESCBIT> <IN? ,RIBBON ,LAUNDRY>> <TELL " und ein weiches Band">)>
		   <TELL " zu ihren Füßen">)
		  (<AND <FSET? ,RIBBON ,NDESCBIT> <IN? ,RIBBON ,LAUNDRY>> <TELL ", ein weiches Band zu ihren Füßen">)>
	    <TELL ".">)>
	 <TELL " Die Küche liegt im Osten, das Krähennest oben im Norden. Stufen führen zu einer Spülmatte hinunter." CR>)>>
<ROUTINE KITCHEN-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "In der Dampfküche dampft ein Kessel. Bäcker Pip ">
	 <COND (,AGREED <TELL "plant Kekse in Kommaform: eine Pause zum Essen.">)
	 (,REPORT-READ <TELL "hat aufgehört zu summen und denkt still nach.">)
	 (T <TELL "summt fürchterlich, aber mit ausgezeichnetem Rhythmus.">)>
	 <TELL " Die Wäscherei liegt im Westen, die Wetterpost im Osten." CR>
        <TELL "Von der Treppe hinunter zum Aschevorraum steigt Wärme auf." CR>)>>
<ROUTINE GARDEN-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "Die durstigen Setzlinge rollen ihre Blätter zu kleinen Löffeln ein.">
	 <COND (,GUTTER-READY <TELL " Eine freie Rinne schlängelt sich um ihre Wurzeln.">)
	 (T <TELL " Eine trockene Erdkruste verstopft ihre Rinne.">)>
	 <TELL " Die Terrasse liegt im Westen, der Samenschuppen im Osten." CR>
        <TELL "Rinnen führen hinunter zur Schwelle der zwölf Untertassen. Ein Trittstein führt nach Norden." CR>)>>
<ROUTINE SHED-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK> <TELL "Über den Samensäcken hängt eine große Regentafel. Im Westen geht es zurück zum Garten, im Norden führt eine niedrige Öffnung zwischen den Töpfen hindurch." CR>)>>
<ROUTINE ARCH-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "Am efeubewachsenen Flüsterbogen hängt ein Windspiel.">
	 <COND (<IN? ,RIBBON ,CHIME> <TELL " Sein Klöppel ist mit dem weichen Band umwickelt, und das Windspiel gluckst leise.">)
	 (T <TELL " Es scheppert so laut, dass jedes Wort daran zerbricht.">)>
	 <TELL " Im Osten öffnet sich der Bogen zur Wolkenmulde. Der Weg führt nach Süden zur Terrasse." CR>)>>
<ROUTINE HOLLOW-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "Moos bedeckt den Boden der Wolkenmulde.">
	 <COND (<IN? ,CLOUD ,HOLLOW> <TELL " Wolke Nimbus zittert knapp über deinen Knien vor Regen.">)
	 (T <TELL " Die Mulde riecht noch immer nach Regen.">)>
	 <TELL " Im Westen geht es zurück zum Flüsterbogen." CR>
        <TELL "Niedergetretenes Moos markiert den Weg hinauf zu den stillen Unterständen." CR>)>>
<ROUTINE ARCHIVE-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "Im Archiv des gefalteten Gestern tropft Wasser.">
	 <COND (<FSET? ,WEATHERBOX ,OPENBIT> <TELL " Die Wetterkiste aus Messing steht offen.">)
	       (T <TELL " Auf einer Wetterkiste aus Messing perlt Feuchtigkeit.">)>
	 <TELL " Im Norden führen Stufen hinauf zur Wetterpost." CR>
        <TELL "Von der öffentlichen Annahme oben fällt Licht herein." CR>)>>
<ROUTINE BROADCAST-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "Unter dem Vorhersagebalkon flattert eine Wimpelkette.">
	 <COND (<AND ,PUBLISHED <IN? ,CARD ,SLOT>> <TELL " Deine Karte summt ihre Vorhersage aus dem Sendeschlitz im Geländer">)
	       (,PUBLISHED <TELL " Deine Vorhersage summt durch den Sendeschlitz im Geländer">)
	       (<HELD? ,CARD> <TELL " Deine Karte wird warm, als du dich dem summenden Sendeschlitz im Geländer näherst">)
	       (T <TELL " Ein Sendeschlitz im Geländer summt leise und wartet auf eine Vorhersage">)>
	 <COND (<IN? ,MICA ,BROADCAST> <TELL ", und Mica steht neben dir und hört zu">)>
	 <TELL ". Durch die Tür im Westen geht es zurück zur Wetterpost." CR>)>>

<ROUTINE BELL-F ()
	<COND (<VERB? EXAMINE> <TELL "Die kleine, schwere Glocke riecht nach nassem Messing. Ihr Klang kann niemandem Befehle erteilen.">
	 <COND (<AND <IN? ,CARD ,DISPATCH> <NOT <FSET? ,CARD ,TOUCHBIT>>>
	        <TELL " Unter ihrem Fuß schaut eine Ecke einer unbeschriebenen Wetterkarte hervor.">)>
	 <CRLF>)
	 (<VERB? LISTEN> <TELL "Auch wenn sie stillsteht, summt die Glocke leise, sobald irgendwo in der Wetterpost eine Tür zufällt." CR>)
	 (<VERB? SMELL> <TELL "Nasses Messing und ein wenig Regen, wie eine Münze, die draußen gelegen hat." CR>)
	 (<VERB? RUB> <TELL "Das Messing ist kalt und von Regentropfen nass. Deine Fingerspitze hinterlässt einen hellen, trockenen Streifen." CR>)
	 (<VERB? LOOK-UNDER LOOK-BEHIND SEARCH>
	  <COND (<AND <IN? ,CARD ,DISPATCH> <NOT <FSET? ,CARD ,TOUCHBIT>>> <TELL "Du neigst den Kopf. Unter dem Glockenfuß steckt eine unbeschriebene Wetterkarte; eine Ecke schaut hervor." CR>)
	        (T <TELL "Nur ein Staubring dort, wo die Glocke jahrelang gestanden hat." CR>)>)
	 (<VERB? PUSH MOVE> <TELL "Die schwere Glocke rutscht einen halben Finger breit. Ihr Klöppel tickt ein wenig verdrießlich.">
	  <COND (<AND <IN? ,CARD ,DISPATCH> <NOT <FSET? ,CARD ,TOUCHBIT>>> <TELL " Darunter lugt eine Ecke der unbeschriebenen Wetterkarte hervor.">)> <CRLF>)
	 (<VERB? KICK ATTACK> <TELL "Mit einer Glocke ruft man Menschen; man tritt sie nicht. Stattdessen nickst du ihr höflich zu." CR>)
	 (<VERB? RING>
	 <COND (<NOT <IN? ,MICA ,DISPATCH>> <TELL "Ting! Der Ton bleibt in der leeren Wetterpost hängen. Mica hört am Wetterbalkon im Osten zu." CR>)
	 (,AGREED <TELL "Ting! Mica verbeugt sich. „Lehrling anwesend. Wolke freiwillig zurück. Eine bessere Art von Vorhersage.“" CR>)
	 (T <TELL "Ting! Mica verbeugt sich. „Lehrling anwesend. Wolke abwesend. Schau dir die Vorhersage an und folge dann deinen Beobachtungen.“" CR>)>)>>
<ROUTINE APRON-F ()
	<COND (<VERB? SMELL> <TELL "Zitronenseife, Mehl und ein wenig Kesseldampf. So riechen Pips geschäftigste Morgen." CR>)
	 (<VERB? RUB> <TELL "Der Stoff ist steif, wo die Seife getrocknet ist. Unter deiner Hand fühlen sich die Taschen klumpig an." CR>)
	 (<VERB? TAKE WEAR> <TELL "Es ist Pips Arbeitsschürze, und sie ist viel zu groß für dich. Mit den Taschen verhält es sich anders." CR>)
	 (<VERB? EXAMINE SEARCH LOOK-INSIDE LOOK-UNDER>
	 <COND (<FSET? ,BUTTON ,INVISIBLE>
	 <MOVE ,DETAIL-WOOL-THREAD ,LAUNDRY> <FCLEAR ,BUTTON ,INVISIBLE> <FCLEAR ,RIBBON ,INVISIBLE> <THIS-IS-IT ,BUTTON>
	 <TELL "Der Stoff ist steif von getrockneter Seife. Du stülpst die Taschen um. Ein Messingknopf und ein weiches Band fallen heraus. Beides gehört jetzt niemandem mehr. Pip glaubt an nützliche Taschen." CR>)
	 (T <TELL "Die Taschen sind leer. Eine hat einen runden, von der Sonne ausgebleichten Fleck, wo der Knopf lag. In der Naht der anderen hängt ein loser Wollfaden." CR>)>)>>
<ROUTINE BUTTON-F ()
	<COND (<VERB? EXAMINE> <TELL "Eine Sonne aus Messing, klein genug, dass eine Krähe sie tragen kann. Die alten Nähte wurden sorgfältig entfernt." CR>)
	 (<VERB? RUB> <TELL "Du polierst den Knopf an deinem Ärmel. Die kleine Sonne glänzt heller, als wäre sie gerade aufgegangen." CR>)
	 (<VERB? SMELL> <TELL "Er riecht nach Messing und Zitronenseife, wie eine Münze, die mitgewaschen wurde." CR>)
	 (<VERB? EAT> <TELL "Das ist ein Knopf und kein Keks. Pip wäre sehr enttäuscht von dir." CR>)>>
<ROUTINE ROOK-F ()
	<COND (<VERB? PLAY> <TELL "Aster spielt mit einem Flaschendeckel Fangen. Er wirft ihn hoch und schnappt ihn aus der Luft. „Du bist dran“, sagt er und behält ihn." CR>)
	      (<VERB? EXAMINE> <COND (<IN? ,BUTTON ,ROOK> <TELL "Aster dreht den Messingknopf, bis dessen winziger Sonnenaufgang seinen Blick fängt. Sein Fuß steht nicht mehr auf dem Gegengewicht." CR>)
	 (T <TELL "Asters Fuß hält die Wetterfahne fest. „Der Wind stiehlt alles. Etwas Glänzendes, das mir gehört und bleibt, wäre ein fairer Tausch.“" CR>)>)
	 (<AND <VERB? GIVE> <EQUAL? ,PRSI ,ROOK>>
	 <COND (<EQUAL? ,PRSO ,BUTTON>
	 <COND (<AND <HELD? ,BUTTON> <ACCESSIBLE? ,BUTTON>>
	 <MOVE ,BUTTON ,ROOK> <MOVE ,ROOK ,VANE-DECK>
	 <TELL "Aster nimmt den Messingknopf an. Er lässt das Gegengewicht los und hüpft nach Osten auf den Steg. „Ein fairer Tausch! Jetzt kannst du die Wetterfahne drehen.“" CR>)
	 (T <TELL "Für den Tausch musst du den Knopf in der Hand halten." CR>)>)
	 (T <TELL "Aster möchte etwas Kleines, Glänzendes, das er behalten darf. Er lehnt höflich ab." CR>)>)
	 (<VERB? TELL>
	 <COND (<EQUAL? ,PRSI ,JOKE> <TELL "„Ich fragte das Wetter, ob es wetterfest sei“, sagt Aster. „Es war es. Ich war nass.“ Er lacht genau laut genug für sieben Vögel." CR>)
	 (<EQUAL? ,PRSI ,PROMISE> <TELL "„Ein Tausch ist ein Versprechen mit zwei Enden“, sagt Aster. „Nicht einfach zugreifen.“" CR>)
	 (T <COND (<IN? ,BUTTON ,ROOK> <TELL "„Ein fairer Tausch bringt Dinge in Bewegung“, sagt Aster. „Jetzt kannst du die Vorhersage prüfen. Versprechen gehalten. Willst du einen Witz hören?“" CR>) (T <TELL "„Die Vorhersage sagt: mit dem Wind. Solange ich die Fahne festhalte, kann sie dir die Richtung nicht zeigen. Ein glänzendes Tauschangebot könnte helfen. Oder frag nach einem Witz.“" CR>)>)>)
	 (<AND <VERB? SHOW> <EQUAL? ,PRSO ,BUTTON>> <TELL "Aster beugt sich vor. „Ja. Gib ihn mir, dann gehört der Wind dir.“" CR>)
	 (<VERB? LISTEN> <TELL "Aster summt leise, versucht den Anfang eines Witzes und hält kurz vor der lustigen Stelle inne." CR>)
	 (<VERB? RUB> <TELL "Aster lässt dich einen glänzend schwarzen Flügel streicheln und rückt dann höflich außer Reichweite. „Federn werden nicht getauscht.“" CR>)
	 (<VERB? KICK ATTACK> <TELL "Aster sieht dich lange und beleidigt an. Du beschließt, dass faire Tauschgeschäfte besser funktionieren." CR>)>>
<ROUTINE VANE-F ()
	<COND (<VERB? EXAMINE READ>
	 <COND (,WIND-KNOWN <TELL "Die Wetterfahne zeigt einen stetigen Wind zum Garten hinunter. Eine Wolke kann so reisen, ohne den Umzug zu kreuzen." CR>)
	 (<IN? ,ROOK ,ROOKERY> <TELL "Ein Messinghahn sitzt auf einem völlig stillstehenden Pfeil. Sein Gegengewicht reicht ins Krähennest im Westen, wo etwas es festhält. Wenn es frei ist, lässt sich die Wetterfahne drehen, um den Wind zu prüfen." CR>)
	 (T <TELL "Ein Messinghahn sitzt auf dem Pfeil. Das Gegengewicht ist frei. Drehe die Wetterfahne behutsam und lass den Wind seine eigene Richtung finden." CR>)>)
	 (<VERB? SPIN>
	 <COND (<IN? ,ROOK ,ROOKERY> <TELL "Sie dreht sich nicht, solange Aster das Gegengewicht im Krähennest im Westen festhält." CR>)
	 (T <COND (<NOT ,WIND-KNOWN> <SCORE-UPD 3>)> <SETG WIND-KNOWN T> <TELL "Du drehst die Wetterfahne behutsam und lässt sie dann selbst antworten. Der Wind weht von der Mulde zum Regengarten, vom Umzug weg. Du hast einen sicheren Weg gemessen." CR>)>)
	 (<VERB? LISTEN> <COND (<NOT <EQUAL? ,ROOF-SIGNAL ,ROOF-QUIET>>
	        <TELL "Ein leises Summen verstummt, als du dich näherst, und beginnt dann wieder. Die Federklinke am Fuß der Wetterfahne hängt an einem Zahn fest; eine leichte Berührung würde sie lösen." CR>)
	       (<IN? ,ROOK ,ROOKERY> <TELL "Kein Knarren. Die Fahne wird so festgehalten, dass selbst ihre Stange schweigt." CR>) (T <TELL "Die Stange quietscht leise und nachdenklich wie eine Tür, die sich vielleicht öffnet." CR>)>)
	 (<VERB? RUB>
	  <TELL "Der Messinghahn ist auf einer Seite sonnenwarm und auf der anderen kühl. Seine Schwanzfedern sind von jahrelangem Wind glatt geschliffen." CR>)
	 (<VERB? PUSH MOVE KICK> <COND (<IN? ,ROOK ,ROOKERY> <TELL "Du drückst. Die Wetterfahne rührt sich nicht; etwas am anderen Ende des Gegengewichts hält sie fest." CR>) (T <TELL "Ein Stoß würde dir nur zeigen, in welche Richtung du gestoßen hast. Dreh sie lieber behutsam und lass den Wind antworten." CR>)>)>>
<ROUTINE VANE-CATCH-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (<EQUAL? ,ROOF-SIGNAL ,ROOF-QUIET>
               <TELL "Eine dünne Messingklinke am Fuß der Wetterfahne; sie liegt frei von der Feder" ,PERIOD>)
              (T <TELL "Die Feder ist fest gegen einen Zahn der Klinke gespannt. Eine Berührung würde sie lösen" ,PERIOD>)>)
       (<VERB? RUB>
        <COND (<EQUAL? ,ROOF-SIGNAL ,ROOF-QUIET>
               <TELL "Die Klinke bewegt sich frei. Die Feder ruht" ,PERIOD>)
              (T <SETG ROOF-SIGNAL ,ROOF-QUIET>
                 <TELL "Auf deine Berührung hin löst sich die Federklinke. Der kleine Messinghahn gackert zweimal trocken, ohne den Kopf zu drehen." CR>
                 <COND (<IN? ,ROOK ,VANE-DECK>
                        <TELL "Aster legt einen Flügel über seinen Knopf. „Dieser Vogel kann selbst um sein Frühstück bitten.“" CR>)
                       (<IN? ,ROOK ,ROOKERY>
                        <TELL "Aus dem Westen ruft Aster: „Zweimal klopfen heißt: herein. Es heißt nicht: Bedient euch an meinen Knöpfen.“" CR>)>)>
        <RTRUE>)>>

<ROUTINE SPOON-F () <COND (<VERB? EXAMINE> <TELL "Ein schmaler Backlöffel. Damit ließe sich eine kleine Rinne graben, ohne an den Wurzeln zu ziehen." CR>)
	 (<VERB? SMELL> <TELL "Vanille und Zimt. Jemand hat diesen Löffel vor Kurzem abgeleckt." CR>)
	 (<VERB? RUB> <TELL "Die Laffe ist schmal und glatt, an der Spitze dünn vom Auskratzen der Rührschüsseln." CR>)
	 (<VERB? WAVE> <TELL "Du schwingst den Löffel einmal kräftig im Kreis. Wer dich sieht, würde glauben, du könntest ein Orchester aus Puddings dirigieren." CR>)>>

<ROUTINE RIBBON-F ()
	<COND (<VERB? RUB> <TELL "Die Wolle ist weich und ein wenig flauschig. Sie würde alles dämpfen, was du darin einwickelst." CR>)
	 (<VERB? SMELL> <TELL "Es riecht nach Schaf und Zitronenseife." CR>)
	 (<VERB? EXAMINE> <TELL "Weiche Wolle, lang genug, um einen Klöppel zu polstern. Das Band lässt sich festbinden und lösen, ohne dass man dafür die Zähne braucht." CR>)
	 (<VERB? WAVE> <TELL "Das Band zeichnet eine kleine schafförmige Wolke in die Luft und fällt dann wieder gerade herunter." CR>)
	 (<VERB? WEAR> <TELL "Du probierst das Band als Schärpe. Es wäre ein sehr prächtiger Gürtel für ein sehr kleines Paket; du hebst es lieber für nützliche Arbeit auf." CR>)
	 (<AND <VERB? TAKE> <IN? ,RIBBON ,CHIME>> <UNPAD-CHIME>)
	 (<VERB? TIE> <PAD-CHIME>)
	 (<VERB? UNTIE> <UNPAD-CHIME>)>>
<ROUTINE PAD-CHIME ()
	<COND (<NOT <OR <AND <EQUAL? ,PRSO ,RIBBON> <EQUAL? ,PRSI ,CHIME ,CHIME-CLAPPER>>
	 <AND <EQUAL? ,PRSO ,CHIME ,CHIME-CLAPPER> <EQUAL? ,PRSI ,RIBBON>>>>
	 <TELL "Das Band kann das Windspiel dämpfen, wenn du beides zusammenbindest." CR>)
	 (<NOT <EQUAL? ,HERE ,ARCH>> <TELL "Du musst neben dem Windspiel stehen." CR>)
	 (<IN? ,RIBBON ,CHIME> <TELL "Der Klöppel ist bereits gepolstert. Sein leises Glucksen lässt Platz für Worte." CR>)
	 (<NOT <AND <HELD? ,RIBBON> <ACCESSIBLE? ,RIBBON>>> <TELL "Du musst das Band in den Händen halten." CR>)
	 (T <MOVE ,RIBBON ,CHIME> <FSET ,RIBBON ,NDESCBIT> <TELL "Du bindest das weiche Band um den Klöppel des Windspiels. Aus SCHEPPER wird tok.">
            <COND (<IN? ,CLOUD ,HOLLOW> <TELL " Aus dem Osten sagt eine leise Stimme: „Oh. Da bist du ja.“" CR>)
                  (T <TELL " In der Stille hörst du die warmen Ziegel im Süden knacken." CR>)>)>
	<RTRUE>>
<ROUTINE UNPAD-CHIME ()
	<COND (<AND <VERB? UNTIE>
                    <NOT <OR <AND <NOT ,PRSI> <EQUAL? ,PRSO ,RIBBON ,CHIME ,CHIME-CLAPPER>>
                             <AND <EQUAL? ,PRSO ,RIBBON> <EQUAL? ,PRSI ,CHIME ,CHIME-CLAPPER>>
                             <AND <EQUAL? ,PRSO ,CHIME ,CHIME-CLAPPER> <EQUAL? ,PRSI ,RIBBON>>>>>
               <TELL "Nur das Band ist um den Klöppel gebunden. So würdest du es nicht lösen." CR>)
              (<AND <EQUAL? ,HERE ,ARCH> <IN? ,RIBBON ,CHIME>>
	 <MOVE ,RIBBON ,WINNER> <FCLEAR ,RIBBON ,NDESCBIT> <TELL "Du löst das Band und nimmst es zurück. Das Windspiel scheppert wieder. Du kannst es jederzeit erneut dämpfen." CR>)
	 (T <TELL "Hier ist kein gepolsterter Klöppel, den du losbinden könntest." CR>)> <RTRUE>>
<ROUTINE CHIME-F ()
	<COND (<VERB? RING>
           <COND (<IN? ,RIBBON ,CHIME> <TELL "Du schwingst den gepolsterten Klöppel. Tok. Nimbus ist weiterhin zu hören." CR>)
                 (T <TELL "Du schwingst den nackten Klöppel. SCHEPPER! Die Stimme hinter dem Bogen geht im Klang unter." CR>)>)
          (<VERB? EXAMINE LISTEN>
	 <COND (<IN? ,RIBBON ,CHIME> <TELL "Das Band dämpft jeden Schlag zu einem Tok. Der Klöppel schwingt in seiner Wollhülle. Aus dem Osten ist Nimbus zu hören." CR>)
	 (T <TELL "Der harte Klöppel schlägt mit einem SCHEPPER an. Etwas Weiches darum würde dich die Stimme dahinter im Osten hören lassen." CR>)>)
	 (<VERB? TIE> <PAD-CHIME>)
	 (<VERB? UNTIE> <UNPAD-CHIME>)
	 (<AND <VERB? TAKE> <EQUAL? ,PRSO ,CHIME>> <TELL "Das Windspiel ist hier befestigt. Sein Klöppel muss gepolstert und nicht weggenommen werden." CR>)
	 (<VERB? RUB> <COND (<IN? ,RIBBON ,CHIME> <TELL "Du hältst die Röhren mit der Hand still. Unter der Wolle stößt der Klöppel dumpf an." CR>) (T <TELL "Du hältst die Röhren mit der Hand fest. Einen Moment sind sie still, dann lässt die nächste Bö sie wieder scheppern." CR>)>)
	 (<VERB? PUSH KICK> <PERFORM ,V?RING ,CHIME>)>>
<ROUTINE GUTTER-F ()
	<COND (<VERB? RUB> <COND (,GUTTER-READY <TELL "Die freigelegte Rinne ist kühl und glatt, von der Rundung des Löffels geformt." CR>) (T <TELL "Die Kruste ist hart und rissig wie die Oberfläche eines zu lange gebackenen Kuchens. Mit den Fingern würdest du sie nur ankratzen." CR>)>)
	 (<VERB? KICK> <TELL "Ein Tritt würde Erde über die Setzlinge schleudern. Hier brauchst du ein sanfteres Werkzeug." CR>)
	 (<VERB? EXAMINE SEARCH>
	 <COND (,GUTTER-READY <TELL "Eine flache Rinne schlängelt sich um die Setzlinge herum, nicht durch sie hindurch. Der Regen kann jede Wurzel erreichen." CR>)
	 (T <TELL "Trockene Erde verstopft die kleine Rinne. Mit einer schmalen Schaufel könntest du sie freilegen; an den Wurzeln zu ziehen würde ihnen wehtun." CR>)>)
	 (<VERB? DIG>
	 <COND (,GUTTER-READY <TELL "Die Rinne ist schon frei. Die Wurzeln brauchen keine weitere Störung." CR>)
	 (<NOT <EQUAL? ,PRSI ,SPOON>>
	 <TELL "Damit kannst du die benötigte schmale, sanfte Rinne nicht graben. ">
	 <COND (<AND <HELD? ,SPOON> <ACCESSIBLE? ,SPOON>> <TELL "Grabe mit dem schmalen Löffel, den du bei dir trägst." CR>)
	 (T <TELL "Ein schmaler Backlöffel würde funktionieren. Bring ihn in Reichweite und halte ihn beim Graben fest." CR>)>)
	 (<NOT <AND <HELD? ,SPOON> <ACCESSIBLE? ,SPOON>>> <TELL "Du musst den Löffel griffbereit in der Hand halten." CR>)
	 (T <COND (<NOT ,GUTTER-READY> <SCORE-UPD 3>)> <SETG GUTTER-READY T> <TELL "Du schaufelst die trockene Erde mit dem Löffel beiseite und formst eine gewundene Rinne um die Setzlinge. Keine Wurzel bricht. Nun erreicht schon wenig Regen alle Pflanzen." CR>
         <PW-CURL-HOME>)> <RTRUE>)>>
<ROUTINE SEEDLINGS-F ()
    <COND (<VERB? DIG> <TELL "Grabe in der trockenen Rinne neben den Setzlingen, nicht an ihren Wurzeln." CR>)
          (<VERB? EXAMINE>
	 <COND (<IN? ,PW-CURL ,GARDEN> <TELL "Die kleine Assel frisst die Triebe nicht. Sie zieht ein Stück alte Hülse über den Rand einer Mulde, in der Blätter die Erde beschatten." CR>)
         (,GUTTER-READY <TELL "Ihre Wurzeln warten neben deiner freigelegten Rinne. Genug Regen, um sie anzufeuchten, reicht völlig; eine Flut würde sie fortspülen." CR>)
	 (T <TELL "Ihre kleinen Wurzeln haben die trockene Erde wie Fingerknöchel angehoben. Eine schmale Rinne könnte Regen zwischen ihnen verteilen, ohne sie zu überschwemmen." CR>)>)
	 (<VERB? TAKE MOVE> <TELL "Das sind Pflanzen, keine Werkzeuge. Du lässt ihre Wurzeln in der Erde." CR>)
	 (<VERB? SMELL> <TELL "Ein schwacher, trockener, grüner Geruch nach Pfeffer. Gegossen würden sie viel stärker duften." CR>)
	 (<VERB? RUB> <TELL "Die Blätter sind weich, aber schlaff und sonnenwarm. Eines richtet sich ein wenig auf, als dein Schatten darauf fällt." CR>)>>
<ROUTINE CHART-F ()
	<COND (<VERB? EXAMINE READ> <TELL "Die Zeichnung zeigt, wie Regen mit dem Wind in eine gewundene Gartenrinne gelangt. Ein Bild hat überhaupt keine Worte: eine erhobene kleine Hand und Regen, der aufhört.">
	 <COND (,WIND-KNOWN <TELL " Die Wetterfahne stimmt mit dem Bild überein: Heute weht der Wind zum Garten." CR>)
	 (T <TELL " Du musst den heutigen Wind messen und darfst dich nicht nur auf ein Bild verlassen." CR>)>)
	 (<VERB? TAKE> <TELL "Die Zeichnung hängt für alle fest hier. Ihre Bilder sind leicht zu merken." CR>)
	 (<VERB? RUB> <TELL "Das Papier ist trocken und knistert. Vor langer Zeit hat jemand die Gartenrinne so oft nachgefahren, dass die Linie blank gerieben ist." CR>)
	 (<VERB? SMELL> <TELL "Altes Papier und Samenstaub. Davon musst du fast niesen." CR>)>>
<ROUTINE WEATHERBOX-F ()
	<COND (<VERB? EXAMINE> <TELL "Ein kleiner Messingrand sitzt über der Kante wie die Krempe eines Huts. ">
               <COND (<NOT <FSET? ,WEATHERBOX ,OPENBIT>> <TELL "Wasser läuft ab, bevor es die Papiere erreicht." CR>)
                     (<IN? ,REPORT ,WEATHERBOX> <TELL "Regen hat Flecken auf dem Deckel hinterlassen, aber der gefaltete Bericht darin ist staubtrocken." CR>)
                     (T <TELL "Ein trockener Fleck in der Größe des Berichts zeigt, wo er lag." CR>)>)
	 (<VERB? KNOCK> <COND (<IN? ,REPORT ,WEATHERBOX> <TELL "Tonk. Drinnen raschelt etwas Papiernes leise." CR>) (T <TELL "Tonk. Die Kiste antwortet mit einem leeren, hohlen Klang." CR>)>)
	 (<VERB? RUB> <TELL "Das Messing ist kalt und mit Feuchtigkeit bedeckt, doch das Wasser läuft am Rand ab, statt einzudringen." CR>)
	 (<VERB? SMELL> <TELL "Draußen feuchtes Messing und aus dem Spalt unter dem Deckel etwas Trockenes, Papiernes." CR>)
	 (<VERB? SEARCH> <FSET ,WEATHERBOX ,OPENBIT> <FSET ,WEATHERBOX ,TOUCHBIT>
	 <COND (<IN? ,REPORT ,WEATHERBOX> <TELL "Du öffnest die Wetterkiste. Darin liegt ein fest gefalteter Bericht." CR>)
	 (T <TELL "Du öffnest die Wetterkiste. Den Bericht hast du schon herausgenommen." CR>)>)>>
<ROUTINE KETTLE-F ()
	<COND (<VERB? EXAMINE> <TELL "Aus dem Kessel steigt eine sanfte, gleichmäßige Dampfwolke. Warme, feuchte Luft löst eine hartnäckige Falte, ohne das Papier zu zerreißen. Pip hält das heiße Metall sicher außer Reichweite.">
	 <COND (<AND <IN? ,SPOON ,KITCHEN> <NOT <FSET? ,SPOON ,TOUCHBIT>>>
	        <TELL " Neben dem Kessel hängt ein schmaler Löffel an seinem Stiel.">)>
	 <COND (<AND <HELD? ,REPORT> <NOT ,REPORT-SOFT>> <TELL " Du könntest deinen gefalteten Bericht darüberhalten.">)>
	 <CRLF>)
	 (<VERB? TAKE> <TELL "Pip kümmert sich um den heißen Kessel. Bring stattdessen etwas zu seinem Dampf." CR>)
	 (<VERB? LISTEN> <TELL "Er murmelt, lässt seinen Deckel klappern und seufzt lang und leise, als ließe sich jemand auf einem Stuhl nieder." CR>)
	 (<VERB? SMELL> <TELL "Heißes Wasser, Zinn und ein Hauch Pfefferminztee." CR>)
	 (<VERB? RUB> <TELL "Pip fängt dein Handgelenk gerade noch rechtzeitig. „Heiß! Dampf ist für Papier, nicht für Finger.“" CR>)>>
<ROUTINE REPORT-F ()
	<COND (<VERB? EXAMINE> <TELL "Das alte Papier ist so fest gefaltet, dass es sich an die Falte erinnert. ">
	 <COND (,REPORT-SOFT <TELL "Es ist jetzt weich genug zum Lesen." CR>)
	 (T <TELL "Trockenes Öffnen würde es zerreißen. Warmer Dampf könnte helfen: Halte den Bericht über den Kessel in der Küche." CR>)>)
	 (<VERB? STEAM> <STEAM-REPORT>)
	 (<VERB? CLOSE>
	  <COND (<FSET? ,REPORT ,OPENBIT> <FCLEAR ,REPORT ,OPENBIT>
	         <TELL "Du legst die beiden Hälften wie Schmetterlingsflügel zusammen. Die weiche Falte schließt sich ohne Knistern." CR>)
	        (T <TELL "Er ist bereits fest genug gefaltet, um das Gestern darin zu halten." CR>)>)
	 (<VERB? SMELL> <TELL "Staub und alte Tinte und ganz schwach etwas wie ein Sommergarten." CR>)
	 (<VERB? RUB> <COND (,REPORT-SOFT <TELL "Das Papier ist jetzt weich und ein wenig warm wie eine Seite, die in der Sonne lag." CR>) (T <TELL "Die Falten sind steif und scharf. Das Papier knistert warnend unter deinem Daumen." CR>)>)
	 (<VERB? READ OPEN LOOK-INSIDE>
	 <COND (<NOT ,REPORT-SOFT> <TELL "Die Falte gibt nicht nach. Warmer Dampf könnte sie lösen; trockenes Ziehen würde das alte Papier zerreißen." CR>)
	 (T <COND (<NOT ,REPORT-READ> <SCORE-UPD 3>)> <SETG REPORT-READ T> <FSET ,REPORT ,OPENBIT>
	 <TELL "Im Bericht steht: „Gestern: Dauerregen, wie befohlen. Ludo bat Nimbus aufzuhören. Nimbus sagte, Aufhören würde das Wetterbüro enttäuschen. Der Umzug ging nach Hause. Ludo ließ dies zurück, um zu zeigen, dass er der Wolke nicht böse war.“" CR>
	 <COND (<FSET? ,FLOWER ,INVISIBLE> <FCLEAR ,FLOWER ,INVISIBLE> <THIS-IS-IT ,FLOWER>
	 <TELL "Eine gepresste Blume gleitet aus dem geöffneten Bericht. Jemand hat jedes blaue Blütenblatt sorgfältig glatt gestrichen." CR>)
	 (T <TELL "Der Bericht erinnert sich noch an eine leise Stimme, die um eine Pause bat." CR>)>)>)>>
<ROUTINE STEAM-REPORT ()
	<COND (<NOT <AND <EQUAL? ,PRSO ,REPORT> <EQUAL? ,PRSI ,KETTLE>>> <TELL "Das passt nicht gut zusammen. Die Falte braucht sanfte, anhaltende Wärme." CR>)
	 (<NOT <EQUAL? ,HERE ,KITCHEN>> <TELL "Der Kessel steht in Pips Küche." CR>)
	 (<NOT <AND <HELD? ,REPORT> <ACCESSIBLE? ,REPORT>>> <TELL "Du musst den Bericht griffbereit in der Hand halten." CR>)
	 (,REPORT-SOFT <TELL "Der Bericht ist schon weich genug zum Lesen." CR>)
	 (T <SETG REPORT-SOFT T> <TELL "Du hältst den Bericht in den sanften Dampf des Kessels, sicher über dem heißen Metall. Die Falte entfaltet sich wie ein erwachendes Blatt. Jetzt kannst du ihn lesen." CR>
	    <TELL "„So“, sagt " D ,PIP ", und dreht den Kesselgriff von deinem Ellenbogen weg. „Papier sagt dir, wann es genug hat, wenn du es lässt.“" CR>)> <RTRUE>>
<ROUTINE FLOWER-F ()
	<COND (<VERB? EXAMINE> <TELL "Eine blaue Blume, flach gepresst, aber sorgfältig aufbewahrt. Ein Geschenk kann „Ich bin nicht böse“ sagen, lange nachdem seine Stimme nach Hause gegangen ist." CR>)
	 (<VERB? SMELL> <TELL "Ganz schwach riecht sie noch nach dem Garten von gestern." CR>)
	 (<VERB? RUB> <TELL "Die Blütenblätter sind dünn wie Seidenpapier. Du berührst sie vorsichtig mit einer Fingerspitze." CR>)
	 (<VERB? EAT> <TELL "Das ist ein Geschenk für jemanden. Du bewahrst es lieber sicher auf." CR>)>>
<ROUTINE PIP-F ()
	<COND (<VERB? PLAY> <TELL "Pip lässt dich ein Stückchen Teig formen. Du machst eine kleine Wolke, und er legt sie neben die richtigen Kekse aufs Blech." CR>)
	      (<VERB? LISTEN> <COND (,REPORT-READ <TELL "Pip ist still, aber seine Finger klopfen noch einen leisen, nachdenklichen Takt auf den Tisch." CR>) (T <TELL "Pip summt eine Melodie, die hauptsächlich aus falschen Tönen an genau den richtigen Stellen besteht." CR>)>)
	 (<VERB? SMELL> <TELL "Pip riecht nach warmer Butter und Mehl. Das tut er immer." CR>)
	 (<VERB? RUB> <TELL "Pip tätschelt deine Hand und hinterlässt einen mehligen Abdruck. „So. Jetzt gehörst du zur Küche.“" CR>)
	 (<VERB? EXAMINE>
	 <COND (,AGREED <TELL "Pips Hände bereiten schon die Feier für morgen vor. Er wartet nie auf perfektes Wetter, um freundlich zu sein." CR>)
	 (,REPORT-READ <TELL "Pip hat seine Arbeit beiseitegelegt. „Wir dachten, Gehorchen wäre genug. Wir hätten zuhören sollen.“" CR>)
	 (T <TELL "Pip misst sehr kleine Dinge mit großer Sorgfalt ab.">
	 <COND (<IN? ,SPOON ,KITCHEN> <TELL " Du darfst dir den Löffel ausleihen.">)>
	 <TELL " Frag ihn nach der Vorhersage, gestern oder einem Versprechen." CR>)>)
	 (<VERB? TELL>
	 <COND (<AND <EQUAL? ,PRSI ,FORECAST> ,PW-DOUGH-PENDING>
                 <TELL "Pip öffnet eine Hand, als läge ein warmer Stein darin. „Gib dem Teig etwas Wärme, keinen Sturm. Du kannst auch etwas für Tansy übrig lassen. Auf dem Dach ist es genauso: ein bisschen Regen im Garten, nicht aller Regen überall.“" CR>)
                (<AND <EQUAL? ,PRSI ,FORECAST> ,PW-DOUGH-RISEN>
                 <TELL "Pip streift seine Finger an der Schürze ab. „Das Tuch hat sich von selbst gehoben. Man muss ihm nicht befehlen, noch höher zu steigen. Die Wurzeln brauchen auch nicht allen Regen auf einmal.“" CR>)
                (<AND <EQUAL? ,PRSI ,FORECAST> ,PW-DOUGH-SANK>
                 <TELL "Pip stellt seine Schüssel auf den Kopf. „Ich kann warten. Kalter Teig wird nicht zu Brot, nur weil man ihm sagt, er soll sich beeilen. Der Garten braucht nur ein bisschen Regen. Wir können gut genug aufpassen, dass er dort ankommt.“" CR>)
                 (<EQUAL? ,PRSI ,YESTERDAY>
	        <COND (,AGREED
	               <TELL "„Heute habe ich noch ein Blech gebacken“, sagt " D ,PIP ", und zählt mit einem Fingerknöchel. „Diesmal habe ich genug für die Wolke gemacht.“" CR>)
	              (,REPORT-READ
	               <TELL "„Ludo hat also wirklich darum gebeten.“ " D ,PIP " wischt die Hände an seiner Schürze ab, obwohl kein Mehl mehr daran ist. „Ich hörte ihn vom Umzug und dachte, er rufe nach einem Keks.“" CR>
	               <TELL "„Sag Nimbus, dass Ludo nicht böse war. Eine Vorhersage erzählt einem diesen Teil nie.“" CR>)
	              (T
	               <TELL "„Ich brachte ein ganzes Blech zum Umzug“, sagt " D ,PIP ". Er schnippt eine Krume vom Daumen. „Zurück kam ich mit einem Blech Suppe.“" CR>
	               <TELL "„Mica hat den Bericht aufbewahrt. Versuch es im Archiv südlich der Wetterpost. Papier kommt mit Regen besser zurecht als Kekse.“" CR>)>)
         (<AND <EQUAL? ,PRSI ,PAUSE> <IN? ,PW-CURL ,GARDEN>>
          <TELL "Pip zeichnet mit einem Finger zwei Fühler ins Mehl. „Sie hat nicht Stopp gesagt, oder? Du hast es trotzdem bemerkt.“ Er lässt das kleine Bild liegen." CR>)
	 (<OR <EQUAL? ,PRSI ,PROMISE> <EQUAL? ,PRSI ,PAUSE>> <TELL "„Auch weiche Dinge brauchen Grenzen“, sagt Pip. „Eine Pause ist kein gebrochenes Versprechen. Sie kann ein Teil davon sein.“" CR>)
	 (,GUTTER-READY <TELL "„Der Regengarten braucht ein bisschen Regen. Nicht allen Regen überall.“ Pip nickt zu der Arbeit des Löffels. „Kleine Werkzeuge. Sorgfältige Arbeit.“" CR>)
	 (T <TELL "„Der Regengarten braucht ein bisschen Regen. Nicht allen Regen überall.“ Pip nickt zum Löffel. „Kleine Werkzeuge. Sorgfältige Arbeit.“" CR>)>)
         (<AND <VERB? SHOW> <EQUAL? ,PRSO ,PW-SEED-HUSK> <EQUAL? ,PRSI ,PIP>>
          <TELL "Pip schnuppert an der Hülse und tritt einen Schritt zurück. „Kein Keks, auch wenn sie so aussieht. Das kleine graue Ding unter den Töpfen würde dir dafür danken, wenn es überhaupt jemandem danken würde.“" CR>)
	 (<AND <VERB? SHOW> <EQUAL? ,PRSO ,REPORT>>
	 <COND (,REPORT-READ <TELL "Pip liest ihn leise. „Zeig ihn Nimbus. Ein Beweis ist freundlicher, als jemandem zu sagen, er solle nicht so fühlen.“" CR>)
	 (T <TELL "„Eine Falte erinnert sich an Druck“, sagt Pip. „Der Dampf aus dem Kessel könnte sie überreden, sich zu öffnen. Halte deinen Bericht darüber.“" CR>)>)>>
<ROUTINE TOPIC-F ()
	<COND (<VERB? EXAMINE>
	 <COND (<EQUAL? ,PRSO ,FORECAST> <COND (,PUBLISHED <TELL "Die neue Vorhersage bringt dem Garten Regen und erlaubt allen, eine Pause zu machen." CR>)
	 (,AGREED <TELL "Die offizielle Vorhersage befiehlt noch immer Dauerregen über dem Umzug. Dein Versprechen mit Nimbus muss sie ersetzen: auf deine Karte geschrieben, von Mica genehmigt und gesendet." CR>)
	 (T <TELL "Die offizielle Vorhersage befiehlt Dauerregen für den Umzug. Mica will sie übermitteln, Nimbus nicht. Vielleicht brauchst du eine neue Vorhersage statt einer gefangenen Wolke." CR>)>)
	 (<EQUAL? ,PRSO ,PROMISE>
	 <COND (,AGREED <TELL "Du und Nimbus habt Regen für den Garten versprochen, eine freie Rinne für die Wurzeln und eine Pause, sobald jemand darum bittet." CR>)
	 (T <TELL "Ein Versprechen soll sagen, was du tun wirst und wie jemand dich bitten kann aufzuhören. Frag Nimbus nach der Pause, bevor du eines gibst." CR>)>)
	 (<EQUAL? ,PRSO ,PAUSE>
	 <COND (,PAUSE-KNOWN <TELL "Eine Pause bedeutet anzuhalten und zuzuhören. Wenn jemand Pause sagt, hört der Regen auf, und ihr entscheidet gemeinsam, ob es weitergeht." CR>)
	 (T <TELL "Eine Pause bedeutet anzuhalten und zuzuhören. Frag Nimbus, was das für den Regen bedeuten würde." CR>)>)
	 (<EQUAL? ,PRSO ,YESTERDAY>
	 <COND (,REPORT-READ <TELL "Gestern bat Ludo um eine Pause, und niemand hielt an. Der Bericht sagt, dass er der Wolke nicht böse war." CR>)
	 (<NOT <IN? ,REPORT ,WEATHERBOX>> <TELL "Das Gestern ist fest in den Bericht aus dem Archiv gefaltet." CR>)
	 (T <TELL "Das Gestern hat etwas Gefaltetes im Archiv südlich der Wetterpost zurückgelassen." CR>)>)
	 (T <TELL "Die Melodie stolpert immer wieder über „Wetter“ und „wieder“. Aster hebt sich die letzte Zeile auf. Frag ihn danach." CR>)>)>>

<ROUTINE CLOUD-F ()
	<COND (<VERB? PLAY> <TELL "Du pustest sanft. Nimbus schwebt ein wenig zurück und kommt dann näher, als würdet ihr Fangen spielen. Ein einzelner Tropfen landet auf deiner Nase." CR>)
	      (<VERB? SMELL> <TELL "Die Luft neben Nimbus riecht nach Regen auf trockener Erde." CR>)
          (<VERB? EXAMINE>
	 <COND (,PUBLISHED <TELL "Nimbus ist an den Rändern ganz leicht. „Sollen wir nieseln oder einen pfützengroßen Schauer machen? So oder so darf jeder um eine Pause bitten.“" CR>)
	 (,AGREED <TELL "Nimbus schwebt, ohne sich zurückzuziehen. „Wir haben ein Versprechen. Jetzt lass es die ganze Stadt durch deine Vorhersage hören.“" CR>)
	 (,APOLOGY <TELL "Nimbus versteckt sein Gesicht nicht mehr. Die Wolke möchte hören, wie morgen anders werden kann. Frag nach einer Pause und sprich dann über ein Versprechen." CR>)
	 (T <TELL "Regen hängt in Nimbus wie angehaltener Atem. Es ist keine wilde Wolke. Sie ist nur sehr voll. Hör zu, bevor du ihr eine weitere Vorhersage gibst." CR>)>)
	 (<VERB? LISTEN>
	 <COND (<AND <EQUAL? ,HERE ,HOLLOW> <NOT <IN? ,RIBBON ,CHIME>>> <TELL "Das Windspiel vor der Mulde zerschlägt Nimbus’ Worte. Dämpfe es, bevor du zuhörst." CR>)
	 (,AGREED <TELL "„Ich kann aufhören“, flüstert Nimbus und probiert die Worte aus, ohne sie kleiner zu machen. „Ich kann aufhören und trotzdem gut im Regnen sein.“" CR>)
	 (T <COND (<NOT ,LISTENED> <SCORE-UPD 5>)> <SETG LISTENED T> <TELL "Du lässt Nimbus ausreden. „Gestern habe ich nicht aufgehört. Man hat mir gesagt, ich soll nicht aufhören. Dann waren alle unglücklich. Wenn ich hierbleibe, kann ich es nicht wieder falsch machen.“ Die Wolke wartet. Du füllst die Stille nicht mit Anweisungen." CR>)>)
	 (<AND <VERB? SHOW> <EQUAL? ,PRSI ,CLOUD>>
	 <COND (<AND <EQUAL? ,HERE ,HOLLOW> <NOT <IN? ,RIBBON ,CHIME>>> <TELL "Nimbus sieht an, was du hältst, aber das Windspiel zerschlägt jedes Wort. Schaffe zuerst Platz für Worte." CR>)
	 (<EQUAL? ,PRSO ,REPORT>
	 <COND (<NOT ,REPORT-READ> <TELL "Lies zuerst den Bericht. Nimbus braucht dein Verständnis, nicht nur den hochgehaltenen Bericht." CR>)
	 (<NOT ,LISTENED> <TELL "Nimbus weicht zurück. Höre erst zu, bevor du die Wolke bittest, sich mit gestern zu befassen." CR>)
	 (T <COND (<NOT ,APOLOGY> <SCORE-UPD 5>)> <SETG APOLOGY T> <TELL "Nimbus liest den Bericht. „Ludo war mir nicht böse?“ Der Regen in der Wolke lockert sich. Du sagst, das Wetterbüro hätte zuhören sollen, als Ludo darum bat. Zum ersten Mal hört Nimbus auf, sich zu entschuldigen. „Dann brauchen wir ein anderes Versprechen. Eines mit einer Pause.“" CR>)>)
	 (<EQUAL? ,PRSO ,FLOWER> <TELL "Nimbus berührt die Blume mit einem kühlen Rand. „Ludo hat die blaue für mich aufgehoben.“ Ein kleines Stück von gestern wird zu etwas, das man bewahren möchte." CR>)
	 (T <TELL "Nimbus sieht hin, braucht aber Verständnis statt Ausrüstung. Der alte Bericht könnte das Gestern erklären." CR>)>)
	 (<VERB? TELL>
	 <COND (<AND <EQUAL? ,HERE ,HOLLOW> <NOT <IN? ,RIBBON ,CHIME>>> <TELL "Das Windspiel zerschlägt jeden Satz. Dämpfe es vor einem Gespräch." CR>)
	 (<EQUAL? ,PRSI ,PAUSE> <COND (<NOT ,PAUSE-KNOWN> <SCORE-UPD 3>)> <SETG PAUSE-KNOWN T>
	 <TELL "„Wenn jemand Pause sagt, höre ich auf“, sagt Nimbus. „Auch wenn ich es selbst sage. Wir hören zu und entscheiden dann gemeinsam, ob es weitergeht.">
	 <COND (,AGREED <TELL " Das ist jetzt unser Versprechen.“" CR>)
	 (T <TELL " Könnte das Teil des Versprechens sein?“" CR>)>)
	 (<AND ,PUBLISHED <EQUAL? ,PRSI ,LIGHT-DRIZZLE ,PUDDLE-SHOWER>>
	  <PERFORM ,V?EXAMINE ,PRSI> <RTRUE>)
	 (<EQUAL? ,PRSI ,PROMISE> <MAKE-PROMISE>)
	 (<EQUAL? ,PRSI ,YESTERDAY> <TELL "„Ich konnte gut der Vorhersage folgen“, sagt Nimbus. „Im Zuhören war ich nicht gut.“">
	 <COND (,APOLOGY <TELL " Die Wolke sagt es jetzt, ohne zu schrumpfen." CR>)
	 (T <TELL " Der alte Bericht könnte dir helfen zu verstehen." CR>)>)
	 (T <CLOUD-FORECAST>)>)
	 (<VERB? DRIZZLE> <RAIN-ENDING <>>)
	 (<VERB? SHOWER> <RAIN-ENDING T>)
	 (<VERB? TAKE> <TELL "Nimbus ist jemand, den man fragen kann, und nichts, was man herumträgt." CR>)
	 (<VERB? RUB> <COND (,AGREED <TELL "Nimbus lehnt sich kühl und feucht an deine Hand und hinterlässt feinen Nebel auf deinen Fingern." CR>) (T <TELL "Deine Hand taucht bis zum Handgelenk ein. Drinnen ist es kühl und nass; Nimbus zittert, zieht sich aber nicht zurück." CR>)>)
	 (<VERB? KICK ATTACK> <TELL "Nimbus hat schon genug Befehle bekommen. Du behältst deine Füße bei dir." CR>)>>
<ROUTINE CLOUD-FORECAST ()
	<COND (<NOT ,LISTENED> <TELL "„Die Vorhersage sagt mir, wohin ich gehen soll, aber nie, wann ich zuhören soll. Könntest du mir zuhören? Dann können wir über gestern, eine Pause und ein Versprechen reden.“" CR>)
	 (<NOT ,APOLOGY> <TELL "„Du hast mich gehört“, sagt Nimbus. „Aber gestern steht noch zwischen uns. Finde heraus, was geschehen ist, damit wir es gemeinsam verstehen.“" CR>)
	 (<NOT ,PAUSE-KNOWN> <TELL "„Jetzt verstehst du gestern. Was würde eine Pause für morgen bedeuten? Lass uns zuerst darüber reden.“" CR>)
	 (<NOT ,WIND-KNOWN> <TELL "„Wohin kann der Regen sicher ziehen? Miss den Wind, bevor wir einen Weg versprechen.“" CR>)
	 (<NOT ,GUTTER-READY> <TELL "„Wie erreicht er die Wurzeln? Bereite die kleine Rinne vor, bevor wir Regen versprechen.“" CR>)
	 (<NOT ,AGREED> <TELL "„Der Weg und die Wurzeln sind bereit. Jetzt können wir über ein Versprechen reden, das wir beide halten wollen.“" CR>)
	 (<NOT ,CARD-WRITTEN>
	 <TELL "„Wir sind uns einig“, sagt Nimbus. „Schreibe unsere Vorhersage auf deine ">
	 <COND (<HELD? ,CARD> <TELL "Wetterkarte">) (T <TELL "Wetterkarte">)>
	 <TELL " damit die Stadt sie auch hören kann.“" CR>)
	 (<NOT ,CARD-APPROVED> <TELL "„Unsere Vorhersage steht auf der Karte. Lass Mica sie lesen, bevor sie hinausgeht.“" CR>)
	 (<NOT ,PUBLISHED> <TELL "„Mica hat unsere Vorhersage genehmigt. Stecke die Karte in den Sendeschlitz, damit alle die Pausenregel hören.“" CR>)
	 (T <TELL "„Die Stadt hat uns gehört. Wir können Nieselregen oder einen Schauer wählen und pausieren, wann immer einer von uns es braucht.“" CR>)>>
<ROUTINE MAKE-PROMISE ()
	<COND (,AGREED <TELL "Ihr habt euch das Versprechen bereits gegeben. "> <CLOUD-FORECAST>)
	 (<NOT ,LISTENED> <TELL "Höre Nimbus zuerst zu. Ein Versprechen kann nicht mit einer weiteren Anweisung beginnen." CR>)
	 (<NOT ,APOLOGY> <TELL "Nimbus muss sehen, dass du gestern verstehst. Lies den alten Bericht und zeige ihn dann der Wolke." CR>)
	 (<NOT ,PAUSE-KNOWN> <TELL "Frage Nimbus nach der Pause. Ihr müsst beide wissen, was Anhalten bedeutet." CR>)
	 (<NOT ,WIND-KNOWN> <TELL "Wohin wird der Regen ziehen? Befreie und drehe die Wetterfahne über der Terrasse, um einen sicheren Weg zu messen." CR>)
	 (<NOT ,GUTTER-READY> <TELL "Wie erreicht er die Wurzeln? Säubere die kleine Gartenrinne, bevor du Regen versprichst." CR>)
	 (T <COND (<NOT ,AGREED> <SCORE-UPD 5>)> <SETG AGREED T> <FCLEAR ,COMMA-BISCUITS ,INVISIBLE> <MOVE ,CLOUD ,TERRACE> <FCLEAR ,HOLLOW-SCENT ,INVISIBLE>
	 <TELL "Du versprichst Regen für den Garten, eine freie Rinne für die Wurzeln und eine Pause, sobald jemand darum bittet. Auch Nimbus. Die Wolke entfaltet sich. „Dann möchte ich zurückkommen.“ Sie gleitet nach Westen und Süden zur warmen Terrasse, ganz in ihrem eigenen Tempo." CR>)> <RTRUE>>
<ROUTINE CARD-F ()
	<COND (<VERB? EXAMINE READ>
	 <COND (,CARD-APPROVED <TELL "Mica hat deine Karte genehmigt: Regen im Garten, so viel wie nötig; Pause auf Wunsch; auch Nimbus darf pausieren. Sie gehört in den Sendeschlitz östlich der Wetterpost." CR>)
	 (,CARD-WRITTEN <TELL "Auf deiner Karte stehen der Weg zum Garten, die freie Rinne und die Pausenregel. Mica muss sie vor dem Senden lesen." CR>)
	 (T <TELL "Die leere Wetterkarte eines Lehrlings. Ihre weiche Oberfläche nimmt Worte auf, wenn ein Versprechen bereit ist. Du kannst darauf schreiben, sobald Nimbus und du euch geeinigt habt." CR>)>)
	 (<VERB? RUB> <TELL "Die Karte ist weich und leicht flauschig. Ihre Oberfläche trinkt Tinte, ohne sie zu verschmieren." CR>)
	 (<VERB? SMELL> <TELL "Neues Papier und ein schwacher Geruch nach dem nassen Messing der Glocke." CR>)
	 (<VERB? WRITE>
	 <COND (<NOT <AND <HELD? ,CARD> <ACCESSIBLE? ,CARD>>> <TELL "Halte die Karte in der Hand, bevor du darauf schreibst." CR>)
	 (<NOT ,AGREED> <TELL "Du hast noch keine Vereinbarung zum Aufschreiben. Höre Nimbus zu und gebt euch gemeinsam ein Versprechen." CR>)
	 (,CARD-WRITTEN <TELL "Auf der Karte steht bereits, was Nimbus und du versprochen habt. Lass Mica sie lesen." CR>)
	 (T <COND (<NOT ,CARD-WRITTEN> <SCORE-UPD 3>)> <SETG CARD-WRITTEN T> <TELL "Du schreibst den gemessenen Windweg und die gesäuberte Rinne auf. Dann folgt der wichtigste Teil in großen Buchstaben: PAUSE, WENN JEMAND DARUM BITTET. AUCH DIE WOLKE. Mica soll die Karte vor dem Senden lesen." CR>)>)
	 (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,SLOT>> <PUBLISH-CARD>)>>
<ROUTINE MICA-F ()
	<COND (<VERB? PLAY> <TELL "Mica beginnt fast ein Spiel „Ich sehe was, was du nicht siehst“, dann erinnert sie sich an den Umzug. „Später“, sagt sie und lächelt beinahe." CR>)
	      (<VERB? LISTEN> <COND (,PUBLISHED <TELL "Mica summt zur Sendung mit, ein wenig daneben." CR>) (T <TELL "Tipp, tipp, tipp macht Micas Fuß. Sie zählt die Minuten bis zum Umzug." CR>)>)
	 (<VERB? SMELL> <TELL "Mica riecht nach Tinte, Siegellack und dem Regen auf ihren Ärmeln." CR>)
	 (<VERB? EXAMINE>
	 <COND (,PUBLISHED <TELL "Mica wirkt kleiner ohne eine fertige Antwort und dafür viel hilfreicher. „Du hast zugehört, bis eine bessere Vorhersage entstand.“" CR>)
	 (,CARD-APPROVED <TELL "Micas Finger sind ausnahmsweise still. „Genehmigt. Der Sendeschlitz liegt östlich der Wetterpost.“" CR>)
	 (,CARD-WRITTEN <TELL "Mica hört zu, ohne zu unterbrechen. „Zeig mir die Karte. Ich sollte lernen, ein Versprechen zu unterschreiben, das ich mir nicht selbst ausgedacht habe.“" CR>)
	 (,AGREED <TELL "Mica hört zu, ohne zu unterbrechen. „Schreib die Karte. Ich sollte lernen, ein Versprechen zu unterschreiben, das ich mir nicht selbst ausgedacht habe.“" CR>)
	 (T <TELL "Micas Finger klopfen einen ungeduldigen Rhythmus und halten an, als du hinsiehst. Frag nach der Vorhersage, gestern oder einem Versprechen." CR>)>)
	 (<VERB? TELL>
	 <COND (<EQUAL? ,PRSI ,YESTERDAY> <TELL "„Ich habe den Bericht abgelegt, ohne zu fragen, wie Nimbus sich fühlte“, gibt Mica zu. „Er ist im Archiv südlich der Wetterpost. Ich hätte gestern öffnen sollen, bevor ich morgen aufschreibe.“" CR>)
	 (<OR <EQUAL? ,PRSI ,PROMISE> <EQUAL? ,PRSI ,PAUSE>>
	 <TELL "„Wenn wir eine Wolke bitten können zu arbeiten, kann sie uns bitten aufzuhören“, sagt Mica langsam.">
	 <COND (,PUBLISHED <TELL " „Das hat jetzt die ganze Stadt gehört.“" CR>)
	 (,CARD-APPROVED <TELL " „Ich habe es unterschrieben. Der Sendeschlitz liegt östlich der Wetterpost.“" CR>)
	 (T <TELL " „Bring mir die beschriebene Karte, wenn ihr euch geeinigt habt.“" CR>)>)
	 (,PUBLISHED <TELL "„Die alte Vorhersage befahl Regen über dem Umzug“, sagt Mica. „Die neue fragt zuerst. Nimbus wartet auf der Terrasse auf dich.“" CR>)
	 (,CARD-APPROVED <TELL "„Die alte Vorhersage befahl Regen über dem Umzug“, sagt Mica. „Deine ist genehmigt. Stecke die Karte in den Sendeschlitz östlich der Wetterpost.“" CR>)
	 (,CARD-WRITTEN <TELL "Mica legt ihr Siegel auf den Schreibtisch. „Lass mich lesen, was Nimbus und du vereinbart habt.“" CR>)
	 (,AGREED <TELL "Mica legt ihr Siegel auf den Schreibtisch. „Ich lese das Versprechen, wenn es auf der Karte steht.“" CR>)
	 (T <TELL "„Die Vorhersage sagt Dauerregen über dem Umzug“, beginnt Mica. Dann: „Aber Beobachtungen kommen zuerst. Wenn die Vorhersage falsch ist, ändern wir sie.“" CR>)>)
	 (<AND <VERB? GIVE SHOW> <EQUAL? ,PRSI ,MICA>>
	 <COND (<AND <NOT <EQUAL? ,PRSO ,CARD>> ,CARD-APPROVED> <TELL "Mica sieht genau hin. „Danke. Ich hätte gestern so genau hinsehen sollen.“" CR>)
	 (<NOT <EQUAL? ,PRSO ,CARD>> <TELL "Mica sieht genau hin. „Danke. Zum Senden brauche ich deine beschriebene Wetterkarte.“" CR>)
	 (<NOT <AND <HELD? ,CARD> <ACCESSIBLE? ,CARD>>> <TELL "Bring die Karte dorthin, wo du sie Mica geben kannst." CR>)
	 (<NOT ,CARD-WRITTEN> <TELL "„Sie ist noch leer“, sagt Mica. „Gib Nimbus das Versprechen und schreibe es dann auf die Karte.“" CR>)
	 (,CARD-APPROVED <TELL "„Schon genehmigt“, sagt Mica. „Der Sendeschlitz liegt östlich der Wetterpost.“" CR>)
	 (T <MOVE ,CARD ,MICA> <COND (<NOT ,CARD-APPROVED> <SCORE-UPD 3>)> <SETG CARD-APPROVED T> <MOVE ,CARD ,WINNER>
	 <TELL "Mica liest jede Zeile, genehmigt die Karte und gibt sie dir zurück. „Es tut mir leid, was gestern geschehen ist. Eine Anweisung darf niemals lauter sein als jemand, der um eine Pause bittet. Stecke die Karte in den Sendeschlitz östlich der Wetterpost.“" CR>)>)>>
<ROUTINE SLOT-F ()
	<COND (<VERB? EXAMINE LOOK-INSIDE>
	 <COND (,PUBLISHED
	 <COND (<IN? ,CARD ,SLOT> <TELL "Die Karte liegt im Schlitz.">)
	 (T <TELL "Der Schlitz ist wieder leer.">)>
	 <TELL " Das Versprechen ist bereits an die Stadt gesendet. Nimbus wartet auf der Terrasse nördlich der Wetterpost; wählt dort Nieselregen oder einen Schauer." CR>)
	 (T <TELL "Der Schlitz sendet eine beschriebene, genehmigte Wetterkarte an alle. Eine leere oder nicht genehmigte Karte sendet er nicht." CR>)>)
	 (<VERB? OPEN CLOSE> <TELL "Der Schlitz hat keine Tür. Für eine genehmigte Wetterkarte steht er immer offen." CR>)
	 (<VERB? LISTEN> <COND (,PUBLISHED <TELL "Aus dem Schlitz kommt deine eigene Vorhersage, von hundert kleinen Stimmen in der ganzen Stadt gesprochen." CR>) (T <TELL "Ein leises, geduldiges Summen, wie ein Radio, das auf sein nächstes Lied wartet." CR>)>)
	 (<VERB? RUB> <TELL "Die Messingkanten summen sanft an deinen Fingerspitzen." CR>)>>
<ROUTINE PUBLISH-CARD ()
	<COND (<NOT <AND <EQUAL? ,PRSO ,CARD> <EQUAL? ,PRSI ,SLOT>>> <TELL "Der Schlitz nimmt eine genehmigte Wetterkarte auf, nicht das." CR>)
	 (,PUBLISHED <TELL "Die Stadt hat das Versprechen bereits gehört. Nimbus wartet darauf, dass ihr den Regen auswählt." CR>)
	 (<NOT <AND <HELD? ,CARD> <ACCESSIBLE? ,CARD>>> <TELL "Du musst die Karte in der Hand halten." CR>)
	 (<NOT ,CARD-APPROVED> <TELL "Der Schlitz gibt die Karte unberührt zurück. Mica muss das aufgeschriebene Versprechen zuerst genehmigen." CR>)
	 (T <MOVE ,CARD ,SLOT> <FSET ,CARD ,NDESCBIT> <SCORE-UPD 7> <SETG PUBLISHED T> <MOVE ,MICA ,BROADCAST>
          <MOVE ,LIGHT-DRIZZLE ,TERRACE> <MOVE ,PUDDLE-SHOWER ,TERRACE>
	 <TELL "Du steckst die Karte in den Schlitz. Sein leises Summen trägt den Weg zum Garten und die Pausenregel durch die Stadt. Mica kommt und hört neben dir zu. „Jetzt“, sagt sie, „soll das Wetter das letzte Wort haben.“ Nimbus wartet auf der Terrasse nördlich der Wetterpost." CR>)> <RTRUE>>
<ROUTINE RAIN-NEXT-STEP ()
	<COND (,CARD-APPROVED <TELL "Mica hat die Karte genehmigt. Stecke sie in den Sendeschlitz östlich der Wetterpost.“" CR>)
	 (,CARD-WRITTEN <TELL "Lass Mica die Karte genehmigen und stecke sie dann in den Sendeschlitz.“" CR>)
	 (T <TELL "Schreib deine Karte, lass Mica sie genehmigen und stecke sie in den Sendeschlitz.“" CR>)>>
<ROUTINE RAIN-ENDING (BIG?)
	<COND (<AND <EQUAL? ,HERE ,HOLLOW> <NOT <IN? ,RIBBON ,CHIME>>>
	 <TELL "Nimbus zieht sich zusammen. Das Windspiel zerreißt seine Antwort in unverständliche Laute. Dämpfe das Windspiel, bevor du um Regen bittest." CR> <RTRUE>)
	 (<NOT ,LISTENED> <TELL "Nimbus zieht sich eng um seinen Regen zusammen. Höre Nimbus zuerst zu; eine weitere Bitte kann warten." CR> <RTRUE>)
	 (<NOT ,APOLOGY> <TELL "Nimbus hält den Regen zurück. Du hast seine Angst gehört, aber gestern steht noch zwischen euch. Finde heraus, was geschehen ist, und zeige, dass du es verstehst." CR> <RTRUE>)
	 (<NOT ,AGREED> <TELL "Nimbus ist bereit zu reden, aber ihr habt noch keine gemeinsame Vorhersage vereinbart. Sprecht über eine Pause und ein Versprechen, bevor ihr den Regen auswählt." CR> <RTRUE>)
	 (<NOT ,PUBLISHED> <TELL "Nimbus wartet. „Unser Versprechen muss zuerst die Stadt erreichen. "> <RAIN-NEXT-STEP> <RTRUE>)>
	<COND (.BIG? <TELL "Du und Nimbus entscheidet euch für einen kleinen Schauer. Runde Tropfen trommeln auf die freie Rinne; die Setzlinge trinken, und eine ausgezeichnete Pfütze wächst. Mittendrin sagt Nimbus: „Pause.“ Der Regen hört sofort auf. Ihr hört beide zu. Ludo stellt einen Stiefel in die Pfütze und hält den anderen wartend darüber. Als Nimbus „Bereit“ sagt, entscheidet ihr euch gemeinsam für einen letzten Spritzer." CR>)
	 (T <TELL "Du und Nimbus entscheidet euch für sanften Nieselregen. Leise fließt der Regen durch die freie Rinne zu jeder wartenden Wurzel. Ludos alte Blume würde sich darunter kaum neigen. Aus dem Garten ruft Ludo: „Pause.“ Nimbus hält sofort an. Diesmal erreicht die leise Stimme alle. Eine Trommlerin des Umzugs fängt ihren Schlägel mitten in der Luft auf. In der Stille hörst du den letzten Tropfen am Ende der Rinne ankommen." CR>)>
	<MOVE ,MICA ,DISPATCH>
	<TELL CR "Mica kehrt zur Wetterpost zurück und läutet einmal die Glocke. In der Vorhersage für morgen ist Platz für die Beobachtungen eines Lehrlings, die Stimme eines Kindes und eine Wolke, die Nein sagen darf. Nimbus faltet sich klein genug, um neben dir zu ruhen, und lässt das Fleckchen Luft über deiner Schulter trocken." CR CR>
	<PW-ROUNDS-EPILOGUE>
	<TELL "ENDE – EINE VORHERSAGE, DIE IHR HALTEN KÖNNT" CR>
	<FINISH> <RTRUE>>
<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
    <TELL "Punktzahl: " N ,SCORE " von " N ,SCORE-MAX " Punkten in " N ,MOVES>
    <COND (<1? ,MOVES> <TELL " Zug.">) (T <TELL " Zügen.">)>
    <CRLF>
    <TELL "Rang: " <GET ,RANKINGS <+ </ ,SCORE 20> 1>> "." CR>
    ,SCORE>
<ROUTINE V-WEATHER-HINT ("AUX" STAGE NEED-PADDING)
	<SET NEED-PADDING <AND <NOT ,AGREED> <NOT <IN? ,RIBBON ,CHIME>>>>
	<SET STAGE <COND (<AND .NEED-PADDING <EQUAL? ,HERE ,ARCH ,HOLLOW>> 4)
		(<NOT ,WIND-KNOWN> 1) (<NOT ,GUTTER-READY> 2) (<NOT ,REPORT-READ> 3) (.NEED-PADDING 4) (<NOT ,LISTENED> 5) (<NOT ,APOLOGY> 6) (<NOT ,PAUSE-KNOWN> 7) (<NOT ,AGREED> 8) (<NOT ,CARD-WRITTEN> 9) (<NOT ,CARD-APPROVED> 10) (<NOT ,PUBLISHED> 11) (T 12)>>
	<COND (<NOT <EQUAL? .STAGE ,HINT-STAGE>> <SETG HINT-STAGE .STAGE> <SETG HINT-LEVEL 0>)>
	<COND (<L? ,HINT-LEVEL 3> <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>
	<TELL "Tipp " N ,HINT-LEVEL " von 3: ">
	<COND
	 (<EQUAL? .STAGE 1> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Wer hält den Wind fest?" CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Aster im Krähennest möchte einen fairen Tausch. Durchsuche: " D ,APRON ,PERIOD>) (T <TELL "GIB KNOPF ZU ASTER, dann DREHE FAHNE auf dem Steg." CR>)>)
	 (<EQUAL? .STAGE 2> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Sieh dir die Wurzeln im Garten an. Wie könnte ein wenig Regen sie alle erreichen?" CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Ein schmaler Löffel kann die Rinne säubern, ohne an den Wurzeln zu ziehen. Hole ihn aus der Küche." CR>) (T <TELL "GRABE RINNE MIT LÖFFEL." CR>)>)
	 (<EQUAL? .STAGE 3> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Was ist gestern geschehen? Suche, was das Wetterbüro abgelegt hat." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Öffne die Wetterkiste im Archiv. Bringe den gefalteten Bericht in die warme Küche." CR>) (T <TELL "DÄMPFE BERICHT MIT KESSEL, dann LIES BERICHT." CR>)>)
	 (<EQUAL? .STAGE 4> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Eine Stimme braucht Platz zwischen den Geräuschen. Höre am Flüsterbogen zu." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Etwas Weiches kann das Windspiel dämpfen. In der Waschschürze steckt ein weiches Band." CR>) (T <TELL "Am Bogen: BINDE BAND UM WINDSPIEL." CR>)>)
	 (<EQUAL? .STAGE 5> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Gib Nimbus Zeit auszureden, bevor du eine weitere Anweisung gibst." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Die Wolkenmulde liegt östlich des Flüsterbogens. Zuhören ist auch eine Handlung." CR>) (T <TELL "HÖRE NIMBUS." CR>)>)
	 (<EQUAL? .STAGE 6> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Nimbus muss wissen, dass du das Geschehen von gestern verstehst." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Ein alter Beweis kann freundlicher sein, als jemandem seine Gefühle auszureden." CR>) (T <TELL "ZEIGE BERICHT ZU NIMBUS." CR>)>)
	 (<EQUAL? .STAGE 7> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Wie könnte die Wolke sicher anhalten und trotzdem ihre Arbeit gut machen?" CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Frage Nimbus, was eine Pause bedeuten würde." CR>) (T <TELL "FRAGE NIMBUS NACH PAUSE." CR>)>)
	 (<EQUAL? .STAGE 8> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Ein Weg, ein vorbereiteter Garten und die Erlaubnis zur Pause können ein Versprechen werden." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Sprich mit Nimbus darüber, dieses Versprechen gemeinsam zu geben." CR>) (T <TELL "FRAGE NIMBUS NACH VERSPRECHEN." CR>)>)
	 (<EQUAL? .STAGE 9> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Die Stadt muss hören, was Nimbus und du vereinbart habt." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Nimm die Wetterkarte aus der Wetterpost. Schreibe das Versprechen auf." CR>) (T <TELL "SCHREIBE KARTE." CR>)>)
	 (<EQUAL? .STAGE 10> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Auch Mica muss das neue Versprechen hören." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Bring die beschriebene Karte zu Mica in der Wetterpost." CR>) (T <TELL "ZEIGE KARTE ZU MICA." CR>)>)
	 (<EQUAL? .STAGE 11> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Aus einem persönlichen Versprechen soll eine gemeinsame Verantwortung werden." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Auf dem Vorhersagebalkon östlich der Wetterpost gibt es einen Sendeschlitz." CR>) (T <TELL "STECKE KARTE IN SCHLITZ." CR>)>)
	 (<EQUAL? .STAGE 12> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Wie stark soll es nach eurem Wunsch regnen?" CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Nimbus wartet auf der Terrasse. Bei beiden Möglichkeiten gilt: " D ,PAUSE ,PERIOD>) (T <TELL "WÄHLE NIESELREGEN oder WÄHLE SCHAUER." CR>)>)
	>>
<ROUTINE V-STEAM () <TELL "Warme feuchte Luft hilft bei einer hartnäckigen Papierfalte, aber nicht dabei." CR>>
<ROUTINE V-WRITE-ON ()
    <COND (<AND <EQUAL? ,PRSO ,PROMISE ,FORECAST> <EQUAL? ,PRSI ,CARD>>
           <PERFORM ,V?WRITE ,CARD>
           <RTRUE>)
          (T <TELL "Auf die Wetterkarte kommt die Vorhersage, die du mit Nimbus vereinbarst." CR>)>>
<ROUTINE V-WRITE ()
	<COND (<EQUAL? ,PRSO ,PROMISE> <PERFORM ,V?WRITE ,CARD> <RTRUE>)
		(,AGREED <TELL "Die Wetterkarte ist für die neue Vorhersage." CR>)
		(T <TELL "Beschreibe deine Wetterkarte, sobald Nimbus und du euch geeinigt habt." CR>)>>
<ROUTINE V-CHOOSE-RAIN ()
	<COND (<AND <IN? ,CLOUD ,HERE> <EQUAL? ,PRSO ,LIGHT-DRIZZLE ,PUDDLE-SHOWER>>
	       <RAIN-ENDING <EQUAL? ,PRSO ,PUDDLE-SHOWER>>)
	      (T <TELL "Wähle mit Nimbus auf der Terrasse Nieselregen oder einen Schauer." CR>)>>
<ROUTINE V-DRIZZLE () <TELL "Über den Regen entscheidest du gemeinsam mit der Wolke Nimbus." CR>>
<ROUTINE V-SHOWER () <TELL "Über den Regen entscheidest du gemeinsam mit der Wolke Nimbus." CR>>

<ROUTINE V-SHOW () <TELL "Das beantwortet die Frage hier nicht. Zeig einen Beweis jemandem, der ihn braucht." CR>>

<ROUTINE OVERHEAD-VANE-F ()
    <COND (<VERB? READ SPIN> <TELL "Der Pfeil ist hoch über dir. Klettere zum Sitzplatz hinauf, um ihn zu erreichen und den Wind abzulesen." CR>)
          (<VERB? EXAMINE>
           <COND (<IN? ,ROOK ,ROOKERY> <TELL "Der Pfeil bleibt stehen, obwohl eine Feder vorbeifliegt. Vom Sitzplatz oben könntest du sehen, was ihn festhält." CR>)
                 (T <TELL "Die Pfeilspitze schwingt frei. Vom Sitzplatz aus könntest du genau ablesen, wohin sie zeigt." CR>)>)>>

<ROUTINE ROOK-WEIGHT-F ()
    <COND (<VERB? RUB> <TELL "Glattes Messing, oben blank gerieben, wo Aster gern steht." CR>)
          (<VERB? PUSH MOVE> <PERFORM ,V?MOVE ,DETAIL-BRASS-PEAR>)
          (<VERB? EXAMINE>
           <COND (<IN? ,ROOK ,ROOKERY> <TELL "Asters Zehen umklammern eine Messingbirne am Ende des Arms. Mit seinem Gewicht darauf kann sich der Pfeil nicht drehen." CR>)
                 (T <TELL "Die Messingbirne schwingt jetzt frei neben dem Sitzplatz. Sie hält den Pfeil am anderen Ende im Gleichgewicht." CR>)>)>>

<ROUTINE CLAPPER-F ()
    <COND (<VERB? RING PUSH> <PERFORM ,V?RING ,CHIME>)
          (<VERB? EXAMINE>
           <COND (<IN? ,RIBBON ,CHIME> <TELL "In der Wolle ist dort eine Delle, wo sie den Rand trifft. Selbst am Ende eines Schwungs berührt nur das Band das Metall." CR>)
                 (T <TELL "Die Spitze glänzt wie ein frisch polierter Löffel. Innen am Rand hat sie eine passende helle Stelle gerieben." CR>)>)
          (<VERB? LISTEN> <PERFORM ,PRSA ,CHIME>)
          (<VERB? TIE> <PAD-CHIME>)
          (<VERB? UNTIE> <UNPAD-CHIME>)>>

<ROUTINE PICTURE-F ()
    <COND (<VERB? READ> <PERFORM ,PRSA ,CHART>)>>

<ROUTINE FORECAST-F ()
    <COND (<VERB? READ> <PERFORM ,V?EXAMINE ,FORECAST>)
          (T <TOPIC-F>)>>

<ROUTINE DETAIL-BRASS-PEAR-F ()
    <COND (<VERB? TAKE MOVE SPIN>
           <COND (<IN? ,ROOK ,ROOKERY> <TELL "Aster krallt seine Zehen fester um die Messingbirne. Der Arm bleibt stehen." CR>)
                 (T <TELL "Die Birne schwingt an ihrem Arm zurück, als du loslässt. Ihr Stiel ist festgeschraubt." CR>)>)>>

<ROUTINE DETAIL-BRASS-LIP-F ()
    <COND (<VERB? OPEN RAISE> <PERFORM ,V?OPEN ,WEATHERBOX>)>>

<ROUTINE DETAIL-WOOL-THREAD-F ()
    <COND (<VERB? MOVE> <TELL "Die Naht zieht sich unter deinem Zug zusammen. Du streichst sie wieder glatt, bevor sich ein Stich löst." CR>)>>

<ROUTINE DETAIL-BUBBLES-F ()
    <COND (<VERB? SMELL> <TELL "Zitronenschale! Die warme Luft trägt den Duft aus der Wäscherei nach oben." CR>)
          (<VERB? RUB> <TELL "Plopp! Ein nasser Kreis ist alles, was von der Blase auf deinem Finger übrig bleibt." CR>)>>

<ROUTINE DETAIL-PLUME-F ()
    <COND (<VERB? RUB> <TELL "Am kühlen Rand der weißen Dampffahne setzt sich ein Wassertropfen auf deine Hand." CR>)>>

<ROUTINE HOLLOW-SCENT-F ()
    <COND (<VERB? SMELL> <TELL "Der erste Atemzug riecht nach nasser Erde. Der nächste trägt den scharfen grünen Geruch eines zerdrückten Blattes." CR>)>>

<ROUTINE ROOKERY-SOAP-F ()
    <COND (<VERB? SMELL> <TELL "Mit jedem warmen Luftstoß steigt ein sauberer Zitronenduft vom Sitzplatz auf." CR>)>>

<ROUTINE TERRACE-TILES-F ()
    <COND (<VERB? EXAMINE>
           <TELL "Die warmen Ziegel liegen wie überlappende Schuppen. Ein schmaler Messingstreifen verläuft unter ihren hohen Kanten bis zur Wetterfahne. Wenn du darübergehst, kippt jeder Ziegel auf den nächsten." CR>)
          (<VERB? CROSS>
           <THIS-IS-IT ,TERRACE-TILES>
           <COND (<EQUAL? ,ROOF-SIGNAL ,ROOF-QUIET>
                  <SETG ROOF-SIGNAL ,ROOF-SET>
                  <TELL "Du gehst über die warmen Ziegel. Unter deinen Schuhen machen sie klick, klick, klack. Über dir rastet eine Feder am Fuß der Wetterfahne mit einem kleinen Ting ein." CR>)
                 (T <TELL "Die warmen Ziegel antworten mit denselben zwei Klicks. Die Feder ist bereits gespannt; von hier unten macht sie kein weiteres Geräusch." CR>)>)
          (<VERB? LISTEN> <TELL "Du verlagerst die Ferse. Klick. Vom nächsten Ziegel antwortet ein leiseres Klick." CR>)
          (<VERB? RUB> <TELL "Die Ziegel sind warm wie frischer Toast und vom Dachstaub ein wenig körnig." CR>)
          (<VERB? KNOCK> <TELL "Tock, tock. Jeder Ziegel hat einen etwas anderen Ton, wie ein sehr flaches Xylofon." CR>)>>

<ROUTINE POST-RAIN-F ()
    <COND (<VERB? RUB> <TELL "Die Tropfen sind kalt. Unter deinem Finger laufen sie zusammen und tropfen vom Rand der Glocke." CR>)
          (<VERB? DRINK EAT> <TELL "Du fängst einen mit der Zunge. Er schmeckt nach Messing und Himmel." CR>)>>

<ROUTINE HOLLOW-BREEZE-F ()
    <COND (<VERB? SMELL> <TELL "Die Brise trägt den kühlen, erdigen Geruch der Mulde zum Garten." CR>)
          (<VERB? LISTEN> <TELL "Sie summt ganz leise durch die Lücken zwischen den Ziegeln." CR>)>>

<ROUTINE COMMA-BISCUITS-F ()
    <COND (<VERB? EAT TAKE> <TELL "„Noch nicht!“, sagt Pip. „Sie sind erst ein Plan. Pläne schmecken nach nichts.“" CR>)
          (<VERB? SMELL> <TELL "Bis jetzt nur Mehl. Pip verspricht, dass sie morgen nach Butter duften werden." CR>)>>

<ROUTINE PIGEONHOLES-F ()
    <COND (<VERB? SEARCH LOOK-INSIDE TAKE> <TELL "In jedem Fach liegt jemandes gefaltete Vorhersage, mit einer Straße als Adresse. Keine ist an dich gerichtet." CR>)
          (<VERB? RUB> <TELL "Die Holzkanten sind von jahrelang schnellen Fingern rund gerieben." CR>)>>

<ROUTINE LADDER-F ()
    <COND (<VERB? CLIMB-ON CLIMB-UP CLIMB-DOWN CLIMB-FOO>
           <COND (<EQUAL? ,HERE ,TERRACE>
                  <COND (<VERB? CLIMB-DOWN> <TELL "Deine Füße stehen schon auf den untersten Ziegeln. Von hier führt die Leiter hinauf." CR>)
                        (T <GOTO ,VANE-DECK>)>)
                 (<VERB? CLIMB-UP> <TELL "Du stehst auf der obersten Sprosse. Von hier führt die Leiter nur hinunter." CR>)
                 (T <GOTO ,TERRACE>)>)
          (<VERB? RUB> <TELL "Die eisernen Sprossen sind sonnenwarm und leicht rau, gut für kleine Hände." CR>)>>

<ROUTINE PERCH-RAIL-F ()
    <COND (<VERB? RUB> <TELL "Das Geländer ist von Krallen und Handschuhen gleichermaßen glatt gerieben." CR>)
          (<VERB? LOOK-UNDER> <TELL "Tief unten sieht eine Katze auf der Terrasse zu dir hinauf und beschließt, dass du nicht interessant bist." CR>)>>

<ROUTINE NESTS-F ()
    <COND (<VERB? SEARCH TAKE LOOK-INSIDE>
           <COND (<IN? ,ROOK ,ROOKERY> <TELL "Du lässt die Schätze der Krähen, wo sie sind. Aster sieht zu, und eine Krähe vergisst nie einen Dieb." CR>)
                 (T <TELL "Aster ist draußen auf dem Sitzplatz. Du entdeckst einen ordentlich unter einer Feder versteckten Flaschendeckel und lässt ihn genau dort." CR>)>)
          (<VERB? SMELL> <TELL "Zweige, Federn und ein wenig Zitronenseife." CR>)>>

<ROUTINE LINES-F ()
    <COND (<VERB? RUB> <TELL "Die Socken auf der Leine sind noch feucht. Eine ist warm, als hätte gerade jemand einen Fuß herausgezogen." CR>)
          (<VERB? SMELL> <TELL "Zitronenschaum und saubere Baumwolle." CR>)
          (<VERB? TAKE> <TELL "Diese Wäsche gehört dem ganzen Wetterbüro. Du lässt sie trocknen." CR>)
          (<VERB? MOVE PUSH> <TELL "Die Leine schnellt zurück, und drei Klammern klicken nacheinander. Eine feuchte Socke gibt deiner Nase einen winzigen Klaps." CR>)>>

<ROUTINE FLOUR-F ()
    <COND (<VERB? RUB> <TELL "Du zeichnest mit einem Finger eine kleine Wolke ins Mehl. Pip nickt zustimmend." CR>)
          (<VERB? SMELL> <TELL "Mehl, Butter und der eiserne Geruch eines heißen Herds." CR>)
          (<VERB? EAT> <TELL "Rohes Mehl schmeckt nach nicht viel. Pip sagt, Kekse seien besser." CR>)>>

<ROUTINE SACKS-F ()
    <COND (<VERB? SEARCH LOOK-INSIDE> <TELL "Samen, Samen und noch mehr Samen: Bohnen, Erbsen und winzige schwarze Mohnkörner. Sonst nichts." CR>)
          (<VERB? SMELL> <TELL "Trocken, staubig und ein wenig süß wie ein Schrank voller Hafer." CR>)
          (<VERB? RUB> <TELL "Die Samen bewegen sich im Sack und rascheln wie Sand." CR>)>>

<ROUTINE ARCH-STONE-F ()
    <COND (<VERB? LISTEN> <COND (<IN? ,RIBBON ,CHIME> <TELL "Der Bogen trägt jedes kleine Geräusch weiter, und aus dem Osten kommt das leise Geräusch von etwas, das langsam atmet." CR>) (T <TELL "Die Steine werfen dir das Scheppern des Windspiels zweimal zurück." CR>)>)
          (<VERB? RUB> <TELL "Die Steine sind kühl und mit Moos bewachsen. Efeuwurzeln halten sich in jedem Riss fest." CR>)>>

<ROUTINE MOSS-F ()
    <COND (<VERB? RUB> <TELL "Das Moos ist durchnässt wie ein Schwamm. Deine Finger sind nass, als du sie zurückziehst." CR>)
          (<VERB? SMELL> <TELL "Grün und erdig wie ein Wald nach einem Schauer." CR>)>>

<ROUTINE DRIP-F ()
    <COND (<VERB? LISTEN> <TELL "Plink. Plink. Plink. Gleichmäßig wie eine Uhr, nie in Eile und nie still." CR>)
          (<VERB? RUB> <TELL "Du findest die Stelle und fängst einen kalten Tropfen auf deiner Fingerspitze. Der nächste kommt genau rechtzeitig." CR>)>>

<ROUTINE BUNTING-F ()
    <COND (<VERB? LISTEN> <TELL "Die Papierfähnchen flattern und knattern, und irgendwo unten stimmt eine Kapelle ihre Instrumente." CR>)
          (<VERB? TAKE RUB> <TELL "Sie hängt weit unter dem Balkon, außer Reichweite." CR>)>>

;"Optional field routes."

;"Adventure-specific optional routes. None gates the main forecast."
<GLOBAL PW-COPPER-DISH-DONE <>>
<GLOBAL PW-DOUBLE-POINTER-DONE <>>
<GLOBAL PW-ROOF-SPYGLASS-DONE <>>
<GLOBAL PW-GREEN-STAMP-DONE <>>

<ROUTINE PW-TIN-PENNANT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-TIN-PENNANT> <TELL "Der Wimpel zeigt auf der windigen Seite einen Pfeil und auf der stillen Seite einen Punkt. Er sollte beides zeigen, statt immer nur zu weisen." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-TIN-PENNANT>
        <TELL "Der Punkt kommt zuerst aus dem Knoten hervor. Einen Moment zeigt er genau auf dich." CR> <RTRUE>)>>

<ROUTINE PW-ROOF-SPYGLASS-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-ROOF-SPYGLASS> <TELL "Durch das Glas siehst du ein Kind, das sich beide Ohren zuhält, während die Trommlerin übt. Vom Nadelhaus aus kannst du eine Warnung senden, die sie sieht." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-ROOF-SPYGLASS>
        <COND (<NOT ,PW-DOUBLE-POINTER-DONE> <TELL "Richte den Doppelzeiger im Nadelhaus auf die Dächer, nachdem du an der Echoschale gelauscht hast. Dann zeigt dir das Fernrohr, wen das Signal erreicht." CR> <RTRUE>)>
        <COND (,PW-ROOF-SPYGLASS-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG PW-ROOF-SPYGLASS-DONE T> <SCORE-UPD 2>)>
        <TELL "Du drehst das Fernrohr hinunter, bis die Trommlerin nicht mehr darin zu sehen ist, das Kind aber noch." CR> <RTRUE>)>>

<ROUTINE PW-WICKER-POUCH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WICKER-POUCH> <TELL "Auf einem Anhänger steht auf beiden Seiten ZU HAUSE. Diese Lieferungen bringen ihre Antworten selbst zurück." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-INSIDE LOOK-UNDER> <THIS-IS-IT ,PW-WICKER-POUCH>
        <TELL "Die winzige Bitte darin ist mit Samenabdrücken geschrieben: mittags weniger Lärm, bitte." CR> <RTRUE>)>>

<ROUTINE PW-COPPER-DISH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-COPPER-DISH> <TELL "Aster hat die Schale angebracht, damit man Signale über die Dächer hinweg hört. Das Messingschild bittet um ein leises Signal, nicht um ein lauteres." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,PW-COPPER-DISH>
        <COND (,PW-COPPER-DISH-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG PW-COPPER-DISH-DONE T> <SCORE-UPD 2>)>
        <TELL "Die Schale wirft ein Klopfen zurück, dann zwei. Das zweite Paar ist eine Antwort, nicht dein Echo." CR> <RTRUE>)>>

<ROUTINE PW-DOUBLE-POINTER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-DOUBLE-POINTER> <TELL "Ein Arm zeigt den Wind; der andere weist zu den Menschen, die STOPP sehen müssen. Die Echoschale verrät dir, ob die zweite Linie sie erreicht." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-DOUBLE-POINTER>
        <COND (<NOT ,PW-COPPER-DISH-DONE> <TELL "Du musst zuerst hören, wie der Schall über die Dächer läuft. Lausche an der Kupferschale auf dem Echogesims, wenn du nicht weißt, wohin der Stoppzeiger weisen soll." CR> <RTRUE>)>
        <COND (,PW-DOUBLE-POINTER-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG PW-DOUBLE-POINTER-DONE T> <SCORE-UPD 2>)>
        <TELL "Du richtest den STOPP-Arm über die Dächer statt in den Himmel." CR> <RTRUE>)>>

<ROUTINE PW-WOODEN-WEDGE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WOODEN-WEDGE> <TELL "Der Keil ist entlang der Maserung geschnitten, damit das Dach im Regen aufquellen kann, ohne das Glas zu zerbrechen." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-WOODEN-WEDGE>
        <TELL "Du schiebst den Keil einen Fingerbreit tiefer. Die Scheibe kann jetzt zittern, ohne zu klappern." CR> <RTRUE>)>>

<ROUTINE PW-ORANGE-BRIDLE-F ()
 <COND (<AND <EQUAL? ,PRSI ,PW-ORANGE-BRIDLE> <VERB? PUT PUT-ON>>
        <COND (<AND <EQUAL? ,PRSO ,PW-BRASS-HOOK> <HELD? ,PW-BRASS-HOOK>>
               <MOVE ,PW-BRASS-HOOK ,PW-ORANGE-BRIDLE>
               <TELL "Du hakst den Haken um beide Windungen der Schlaufe. Unter dem Gestell klappt eine Leiter aus und quietscht bei jeder Sprosse." CR>)
              (T <TELL "Das würde durch die Schlaufe rutschen. Du brauchst etwas Gebogenes, das beide Windungen auseinanderhalten kann." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE> <THIS-IS-IT ,PW-ORANGE-BRIDLE>
        <TELL "Das Dachteam bindet eine weite Schlaufe, die jeder auch mit Fäustlingen findet. Es macht keinen Knoten, den nur eine Person kennt.">
        <COND (<IN? ,PW-BRASS-HOOK ,PW-ORANGE-BRIDLE>
               <TELL " Der Messinghaken hält die Schlaufe auseinander und die Leiter unten.">)
              (T <TELL " Wenn du daran ziehst, fährt eine Leiter hinunter, aber sie schnellt wieder hoch, sobald du loslässt.">)>
        <CRLF> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-ORANGE-BRIDLE>
        <COND (<IN? ,PW-BRASS-HOOK ,PW-ORANGE-BRIDLE>
               <TELL "Der Haken hält die Schlaufe bereits. Du brauchst nicht zu ziehen." CR>)
              (T <TELL "Du ziehst am Auslöseende. Die lockere Schlaufe gleitet ohne Widerstand frei. Unter dem Gestell fährt die zusammengeklappte Leiter hinunter und schnellt gleich wieder zurück." CR>)>
        <RTRUE>)>>

<ROUTINE PW-GREEN-STAMP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-GREEN-STAMP> <TELL "Das ist die Kopie des Stoppsignals für das Dachteam. Der Zeiger im Nadelhaus und die beobachtete Person im Fernrohr müssen übereinstimmen, bevor du sie abstempelst." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-GREEN-STAMP>
        <COND (<NOT ,PW-ROOF-SPYGLASS-DONE> <TELL "Finde zuerst heraus, wer den Stopp braucht, wohin das Signal zeigen soll und ob es zu hören ist." CR> <RTRUE>)>
        <COND (,PW-GREEN-STAMP-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG PW-GREEN-STAMP-DONE T> <SCORE-UPD 2>)>
        <TELL "Ein leuchtend grünes Stoppquadrat erscheint auf dem Papier. Aster betrachtet es auf dem Kopf und trägt die Kopie dann zum Platz." CR> <RTRUE>)>>

<ROUTINE PW-LEAD-SILL-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-LEAD-SILL> <TELL "Das sonnige Ende ist von kleinen Händen glatt gerieben; am schattigen Ende sorgen Rillen für sicheren Halt." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-LEAD-SILL>
        <TELL "Du wischst Sand aus der Rille. Die nächste Person muss sie im Nebel nicht ertasten." CR> <RTRUE>)>>

<ROUTINE PW-BLACK-LINK-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-BLACK-LINK> <TELL "Das schwere Glied hält den größten Teil der Schwingung an diesem Ende zurück, statt sie in die Schreibtische darunter zu leiten." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-BLACK-LINK>
        <TELL "Du legst die Hand um das Glied. Einen Moment lang rollt der Bleistift oben nicht." CR> <RTRUE>)>>

<ROUTINE PW-REED-MAT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-REED-MAT> <TELL "Das Dachteam geht hier auf Schilf statt auf Blech. Das Schwalbennest darunter hat ein ungestörtes Federfutter." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-REED-MAT>
        <TELL "Staub gleitet in einem schmalen Fächer heraus. Du legst die Matte zurück, ohne gegen das Geländer zu stoßen." CR> <RTRUE>)>>

<ROUTINE PW-FELT-STOP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-FELT-STOP> <TELL "Er passt zwischen Klappe und Rahmen. Ein guter Anschlag ist etwas Weiches an genau der richtigen Stelle." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-FELT-STOP>
        <TELL "Die Klappe schließt so leise wie ein großes Buch, das flach abgelegt wird." CR> <RTRUE>)>>
<GLOBAL PW-WHITE-DIPSTICK-DONE <>>
<GLOBAL PW-CARVED-DIVIDER-DONE <>>
<GLOBAL PW-COPPER-DIVERTER-DONE <>>
<GLOBAL PW-TIN-NOTICE-DONE <>>

<GLOBAL PW-SAUCER-TILTED <>>
<GLOBAL PW-TEST-WATER-ON-WAY <>>
<GLOBAL PW-SAUCER-WATER <>>
<GLOBAL PW-WET-BRICK <>>
<GLOBAL PW-BRIDGE-WEDGED <>>

;"The low branch makes a loop. The bead moves even if nobody follows it;
  print only where its landing can actually be heard or seen."
<ROUTINE I-PW-TEST-WATER ()
 <DISABLE <INT I-PW-TEST-WATER>>
 <SETG PW-TEST-WATER-ON-WAY <>>
 <COND (,PW-SAUCER-TILTED
        <SETG PW-SAUCER-WATER T>
        <SETG PW-WET-BRICK <>>
        <COND (<EQUAL? ,HERE ,PW-SILL-OF-TWELVE-SAUCERS>
               <TELL CR "Plink! Ein Wassertropfen fällt in die Untertasse und bleibt dort, rund wie ein Glasknopf" ,PERIOD>
               <RTRUE>)>)
       (T
        <SETG PW-WET-BRICK T>
        <COND (<EQUAL? ,HERE ,PW-SILL-OF-TWELVE-SAUCERS>
               <TELL CR "Plink, platsch! Ein Tropfen trifft die Untertasse, läuft durch den Riss hinaus und färbt den Ziegel dunkel." CR>
               <RTRUE>)>)>
 <COND (<EQUAL? ,HERE ,PW-BURROW-LOOKOUT>
        <TELL CR "Unter der Erde verstummt das Pfeifen. „Hast du gehört, wie er vorbeikam?“, fragt eine sehr kleine Stimme." CR>
        <RTRUE>)>
 <RFALSE>>

<ROUTINE PW-CRACKED-SAUCER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-CRACKED-SAUCER>
        <TELL "Kinder verglichen mit den Ringen, wie viel auf verschiedenen Höhen ankam. Wasser kann nicht erkennen, ob eine Markierung offiziell ist. Die untere Rinne endet direkt über der Untertasse.">
        <COND (,PW-SAUCER-TILTED <TELL " Der Riss zeigt bergauf und liegt über dem Boden der Schale.">)
              (T <TELL " Der Riss zeigt bergab; selbst ein einzelner Tropfen würde hinauslaufen.">)>
        <CRLF> <RTRUE>)
       (<VERB? LOOK-INSIDE SEARCH>
        <COND (,PW-SAUCER-WATER
               <TELL "Ein Tropfen rollt in der weißen Schale umher. Eine Motte mit einer Halskrause wie ein Wollschal hat ihre Zunge zum Trinken ausgerollt." CR>)
              (,PW-WET-BRICK
               <TELL "Die Untertasse ist leer, aber vom Riss zum Ziegel darunter verläuft ein dunkler Streifen." CR>)
              (T <TELL "Nur Staub auf dem Boden. Der Riss reicht bis zum Rand." CR>)>
        <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-CRACKED-SAUCER>
        <COND (,PW-SAUCER-TILTED <TELL "Der Riss zeigt bereits bergauf. Du lässt ihn dort." CR>)
              (T <SETG PW-SAUCER-TILTED T>
                 <TELL "Du drehst den Riss bergauf. Diesmal hält die Untertasse genug Wasser für eine durstige Motte." CR>)>
        <RTRUE>)
       (<VERB? PUSH>
        <COND (,PW-SAUCER-TILTED
               <SETG PW-SAUCER-TILTED <>>
               <COND (,PW-SAUCER-WATER <SETG PW-SAUCER-WATER <>> <SETG PW-WET-BRICK T>
                      <TELL "Du drückst auf den gerissenen Rand. Der Probetropfen läuft auf ein Stück Moos. Niemand muss durstig bleiben." CR>)
                     (T <TELL "Die Untertasse kippt zurück. Ihr gerissener Rand zeigt wieder bergab." CR>)>)
              (T <TELL "Du drückst den gerissenen Rand gegen den Ziegel. Tiefer geht es nicht; dreh die Untertasse, um den Riss anzuheben." CR>)>
        <RTRUE>)>>

<ROUTINE PW-KNOTTED-GRIP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-KNOTTED-GRIP> <TELL "Ein einzelner Knoten bedeutet tiefes Wasser. An der untersten Stufe sind drei Knoten; ein schneller Regen machte die Treppe einmal zu einem kleinen Wasserfall." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-KNOTTED-GRIP>
        <TELL "Der Griff trägt noch das Gewicht einer Hand. Du ziehst sein loses Ende aus dem Sand." CR> <RTRUE>)>>

<ROUTINE PW-WHITE-DIPSTICK-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WHITE-DIPSTICK> <TELL "Die niedrige Kerbe markiert langsames Gießen für Wurzeln. Bei der hohen werden die Eingänge der Baue überschwemmt." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,PW-WHITE-DIPSTICK>
        <COND (,PW-WHITE-DIPSTICK-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG PW-WHITE-DIPSTICK-DONE T> <SCORE-UPD 2>)>
        <TELL "Du reibst gerade genug Schmutz ab, um beide Namen zu lesen. An der hohen Kerbe steht tatsächlich MÄUSE, nicht MAX." CR> <RTRUE>)>>

<ROUTINE PW-WOODEN-FLOAT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WOODEN-FLOAT> <TELL "Der Schwimmer gleitet leicht zum unteren Garten und bleibt auf dem schmalen Rückweg hängen. Dort unten liegt das Gelände tiefer, nicht umgekehrt." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-WOODEN-FLOAT>
        <TELL "Du schickst ihn bis zum Ende seiner Leine. Der untere Abzweig trägt ihn sanft um die Kurve." CR> <RTRUE>)>>

<ROUTINE PW-COPPER-DIVERTER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-COPPER-DIVERTER> <TELL "Stelle ihn niedrig ein, wenn der Messstab Wurzeln zeigt und der Sandtisch eine sichere Richtung. Eine hohe Einstellung überschwemmt den Ausguck an der fernen Biegung." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-COPPER-DIVERTER>
        <COND (<NOT ,PW-CARVED-DIVIDER-DONE> <TELL "Lies zuerst den Messstab am Wurzelmaß und prüfe den Weg am Fluttisch. Rate nicht über jemandes Haustür hinweg." CR> <RTRUE>)>
        <COND (,PW-TEST-WATER-ON-WAY
               <TELL "Er steht bereits an der niedrigen Kerbe. Du siehst den Probetropfen nach Osten unter dem Steg entlangziehen. Er braucht ein wenig Zeit." CR>)
              (,PW-SAUCER-WATER
               <TELL "Der Verteiler steht bereits niedrig. Ein Tropfen genügt; ein weiterer würde die Untertasse überlaufen lassen." CR>)
              (T <SETG PW-COPPER-DIVERTER-DONE T> <SCORE-UPD 2>
                 <SETG PW-TEST-WATER-ON-WAY T>
                 <ENABLE <QUEUE I-PW-TEST-WATER 4>>
                 <TELL "Der Verteiler rastet an der niedrigen Kerbe ein. Nur ein Probetropfen erreicht jeden Abzweig. Der größere gleitet nach Osten unter dem Steg zu den Untertassen." CR>)>
        <RTRUE>)>>

<ROUTINE PW-SHARD-FOOTBRIDGE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-SHARD-FOOTBRIDGE> <TELL "Ein gemalter Zeh auf dem Ziegel markiert den Weg für ein Tier, das klein genug ist, um unter einem Regentropfen zu verschwinden." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-SHARD-FOOTBRIDGE>
        <COND (,PW-BRIDGE-WEDGED <TELL "Das gefaltete Blatt hält den Ziegel noch gerade. Du tätschelst ihn ein letztes Mal." CR>)
              (T <SETG PW-BRIDGE-WEDGED T>
                 <TELL "Der Ziegel sinkt an der nahen Kante. Du schiebst ein trockenes Blatt darunter, und er hält." CR>)>
        <RTRUE>)
       (<VERB? CROSS>
        <COND (<NOT ,PW-BRIDGE-WEDGED>
               <TELL "Die nahe Kante kippt, sobald du einen Zeh daraufsetzt. Du nimmst den Fuß zurück, bevor der Ziegel etwas zerquetschen kann." CR>)
              (T <TELL "Du gehst über den Scherbensteg. Eine kleine Schnecke kriecht darunter in die andere Richtung. Keiner von euch muss anhalten.">
                 <COND (,PW-TEST-WATER-ON-WAY <TELL " Hinter der Schnecke glänzt der Probetropfen in der kleinen Rinne.">)>
                 <TELL " Der Pfad zum Ausguck führt nach Süden." CR>)>
        <RTRUE>)>>

<ROUTINE PW-REED-SNORKEL-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-REED-SNORKEL> <TELL "Oben steht in winzigen Buchstaben eine Tatsache: Unter dieser Linie leben zwei erwachsene Mäuse und ihre Kinderstube." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,PW-REED-SNORKEL>
        <COND (,PW-SAUCER-WATER
               <TELL "„Ein Plink! Kein Platschen“, sagt eine kleine Stimme unter dem Schilf. „Der ist an der Haustür vorbeigekommen. Darf ich jetzt pfeifen?“" CR>)
              (T <TELL "Unten bringt jemand einer kleineren Person das Pfeifen bei. Immer wieder fallen sie einander in die Töne." CR>
                 <COND (,PW-TEST-WATER-ON-WAY <TELL "„Warte“, sagt die Lehrerin. „Hören wir, wo der Tropfen landet.“" CR>)>)>
        <RTRUE>)>>

<ROUTINE PW-UNGLAZED-CUP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-UNGLAZED-CUP> <TELL "Feuchter Ton riecht nach Erde kurz vor dem Regen. Ein unglasierter Becher lässt Wasser langsam hindurch, statt alles auf einmal auszuschütten." CR> <RTRUE>)
       (<VERB? SMELL> <THIS-IS-IT ,PW-UNGLAZED-CUP>
        <TELL "Am inneren Rand findest du den ältesten Geruch: nasse Erde und etwas wie eine reife Birne." CR> <RTRUE>)>>

<ROUTINE PW-SPIDER-LADDER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-SPIDER-LADDER> <TELL "Wenn etwas Wasser vorbeifließt, wird jede der unteren Schnüre straff und locker wie ein anderer Ton." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,PW-SPIDER-LADDER>
        <TELL "Du hörst zwei feine Töne zugleich, als ein Käfer auf die oberen Schnüre klettert." CR> <RTRUE>)>>

<ROUTINE PW-CARVED-DIVIDER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-CARVED-DIVIDER> <TELL "Der Tropfen der letzten Wolke floss über die niedrige Biegung im Vordergrund. Dort hätte die Kinderstube eingezeichnet sein müssen." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-CARVED-DIVIDER>
        <COND (<NOT ,PW-WHITE-DIPSTICK-DONE> <TELL "Die Murmel rollt über den Rand. Irgendetwas stimmt noch nicht damit, wie die Rinnen zusammenlaufen." CR> <RTRUE>)>
        <COND (,PW-CARVED-DIVIDER-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG PW-CARVED-DIVIDER-DONE T> <SCORE-UPD 2>)>
        <TELL "Eine Murmel folgt der linken Rinne und bleibt vor einer Reihe Samenhülsen stehen. Das ist der sichere Weg." CR> <RTRUE>)>>

<ROUTINE PW-TIN-NOTICE-F ()
 <COND (<VERB? EXAMINE READ> <THIS-IS-IT ,PW-TIN-NOTICE> <TELL "Das alte Signal zeigt über die Höhe der Baue. Eine verblasste Zeichnung zeigt den Weg von der Gabelung zur unteren Biegung. Das Schild selbst lässt sich aufrichten." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,PW-TIN-NOTICE>
        <COND (<NOT ,PW-COPPER-DIVERTER-DONE> <TELL "Das Schild rollt hoch, aber der Bach darüber fließt noch in die hohe Rinne. Ein sicheres Schild über einem unsicheren Bach bedeutet nichts." CR> <RTRUE>)>
        <COND (,PW-TIN-NOTICE-DONE <TELL "Es ist bereits eingestellt. Das Blechschild zeigt noch immer auf den niedrigen Weg." CR> <RTRUE>)>
        <SETG PW-TIN-NOTICE-DONE T> <SCORE-UPD 2>
        <TELL "Das Schild rollt sich aufrecht. An der unteren Biegung winkt eine Maus mit beiden Pfoten und taucht wieder unter." CR> <RTRUE>)>>

<ROUTINE PW-TINY-RESERVOIR-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-TINY-RESERVOIR> <TELL "Die kaputte Uhr des Wasserspeichers sammelt Feuchtigkeit einen Tropfen zu spät. Die zusätzliche Zeit lässt Insekten vor dem nächsten Tropfen herauskrabbeln." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,PW-TINY-RESERVOIR>
        <TELL "Du hörst einen einzelnen Tropfen an der gegenüberliegenden Seite einen langen, klaren Ton erzeugen." CR> <RTRUE>)>>
<GLOBAL PW-COOLING-PLATE-DONE <>>
<GLOBAL PW-GLASS-BOB-DONE <>>
<GLOBAL PW-RUBBER-GASKET-DONE <>>
<GLOBAL PW-STRIPED-OVEN-DOOR-DONE <>>

<ROUTINE PW-ASH-POKER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-ASH-POKER> <TELL "Sein Griff ist nur dort sauber, wo eine kleine Hand hinkommt. Jemand, der kleiner ist als du, kümmert sich um diese Kohlen." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-ASH-POKER>
        <TELL "Du findest eine flache daumenförmige Delle am Griff." CR> <RTRUE>)>>

<ROUTINE PW-OILED-WHEEL-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-OILED-WHEEL> <TELL "Das Rad zog einst Brot bergauf. Jetzt lässt es den Bäcker entscheiden, wie schnell die Wärme steigt." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-OILED-WHEEL>
        <TELL "Du drehst es gerade weit genug, um Mehl die Bahn hinunterrieseln zu sehen." CR> <RTRUE>)>>

<ROUTINE PW-COOLING-PLATE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-COOLING-PLATE> <TELL "LAUT macht eine harte Kruste. Ein gleichmäßiger Luftzug macht ein warmes Brot. Darunter steht: anhalten und zuhören, bevor du mehr Wärme gibst." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,PW-COOLING-PLATE>
        <COND (,PW-COOLING-PLATE-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG PW-COOLING-PLATE-DONE T> <SCORE-UPD 2>)>
        <TELL "Die Buchstaben erscheinen im Mehl, als du eine Fingerspitze anfeuchtest und über die Platte ziehst." CR> <RTRUE>)>>

<ROUTINE PW-BRONZE-VALVE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-BRONZE-VALVE> <TELL "Öffne den kühlen Zweig ein Stück und lass den trockenen geschlossen. Jemand hat eine brotförmige Markierung in die Scheibe geritzt." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-BRONZE-VALVE>
        <TELL "Du fühlst einen Impuls unter dem Griff hindurch in das kühle Rohr ziehen." CR> <RTRUE>)>>

<ROUTINE PW-LINEN-CURTAIN-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-LINEN-CURTAIN> <TELL "Ein Saum aus drei verschiedenen Fäden zeigt, dass dies eine Reparatur ist und kein Ersatz. Die alten Löcher sind noch viereckig." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-LINEN-CURTAIN>
        <TELL "Du ziehst das Tuch herüber, ohne am schmalsten Saum hängen zu bleiben." CR> <RTRUE>)>>

<ROUTINE PW-GLASS-BOB-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-GLASS-BOB> <TELL "Der Glaskörper dreht sich, bis Dampf leise am Rand entweicht. Pips Platte erklärt, warum die laute Einstellung nie besser ist." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-GLASS-BOB>
        <COND (<NOT ,PW-COOLING-PLATE-DONE> <TELL "Lies die Kühlplatte. Sie erklärt, was ein Brot von seinem ersten Dampfhauch braucht." CR> <RTRUE>)>
        <COND (,PW-GLASS-BOB-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG PW-GLASS-BOB-DONE T> <SCORE-UPD 2>)>
        <TELL "Du schiebst das Glas zum leisen Rand. Luft gleitet ohne Pfeifen durch die Lücke." CR> <RTRUE>)>>

<ROUTINE PW-WIRE-SIEVE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WIRE-SIEVE> <TELL "Ein zusätzlicher Pflock lässt Krümel hinausgleiten, ohne größere Samen in den Schacht zu schicken." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-WIRE-SIEVE>
        <TELL "Die Krümel rieseln hindurch, aber beide Samen bleiben." CR> <RTRUE>)>>

<ROUTINE PW-RUBBER-GASKET-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-RUBBER-GASKET> <TELL "Die Dichtung hält erst, wenn die Dampfwaage niedrig eingestellt ist. Würdest du sie früher einsetzen, bliebe der Druck eingeschlossen." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-RUBBER-GASKET>
        <COND (<NOT ,PW-GLASS-BOB-DONE> <TELL "Stelle zuerst den Glaskörper an der Dampfwaage ein, bevor du dies festdrückst." CR> <RTRUE>)>
        <COND (,PW-RUBBER-GASKET-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG PW-RUBBER-GASKET-DONE T> <SCORE-UPD 2>)>
        <TELL "Du setzt sie gleichmäßig ein. Aus zwei winzigen Böen wird ein stetiger Atemzug, der das Geländer nicht erschüttert." CR> <RTRUE>)>>

<ROUTINE PW-NOTCHED-PADDLE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-NOTCHED-PADDLE> <TELL "Jede Kerbe ist zu klein für den Daumen eines Bäckers und genau so groß wie eine Kerbe für ein Wolkenband." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-NOTCHED-PADDLE>
        <TELL "Du reibst einen Mehlfleck ab und legst die alte Kerbe darunter frei." CR> <RTRUE>)>>

<ROUTINE PW-SILVER-COIL-FIXTURE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-SILVER-COIL-FIXTURE> <TELL "Die Flüssigkeit, die hier fließt, ist schon wieder kühl. Das Geräusch kommt vom Dampf, der Wärme verliert, nicht von heißer werdendem Gebäck." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,PW-SILVER-COIL-FIXTURE>
        <TELL "Ein leises Ping wandert einmal herum und verstummt." CR> <RTRUE>)>>

<ROUTINE PW-STRIPED-OVEN-DOOR-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-STRIPED-OVEN-DOOR> <TELL "Öffne die flache Lüftung erst, wenn die Dichtung hält. Ein kräftiger Stoß würde den zarten Keks verderben, der die Einstellung bestätigt." CR> <RTRUE>)
       (<VERB? OPEN> <THIS-IS-IT ,PW-STRIPED-OVEN-DOOR>
        <COND (<NOT ,PW-RUBBER-GASKET-DONE> <TELL "Stelle den Glaskörper ein und setze die Dichtung ein, bevor du den Probeofen ausprobierst." CR> <RTRUE>)>
        <COND (,PW-STRIPED-OVEN-DOOR-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG PW-STRIPED-OVEN-DOOR-DONE T> <SCORE-UPD 2>)>
        <TELL "Die Lüftung seufzt einmal, und ein kommaförmiger Keks gleitet auf das Kühlregal." CR> <RTRUE>)>>

<ROUTINE PW-WOODEN-CUP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WOODEN-CUP> <TELL "Der Becher ist aus Holz, weil Metall das Geräusch durch alle zwölf Dachsparren schicken würde." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,PW-WOODEN-CUP>
        <TELL "Du hebst den Becher ein Stück an. Ein Dampfstoß lässt dich ihn rasch zurückstellen." CR> <RTRUE>)>>
<GLOBAL PW-WOOL-BOOKMARK-DONE <>>
<GLOBAL PW-FROSTED-VIEWING-PANE-DONE <>>
<GLOBAL PW-CROOKED-LETTER-DONE <>>
<GLOBAL PW-BRASS-CATCH-DONE <>>

<ROUTINE PW-FOLDED-INTAKE-FORM-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-FOLDED-INTAKE-FORM> <TELL "Hier sind Felder für Wetterkundigen, Zeugen und Datum. Der Himmel ist nur ein Platz für einen Stempel." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,PW-FOLDED-INTAKE-FORM>
        <TELL "Du zeichnest mit Bleistift eine kleine vierte Ecke für Nimbus. Nun kann kaum jemand behaupten, es sei kein Platz gewesen." CR> <RTRUE>)>>

<ROUTINE PW-UNMAILED-TRAY-FIXTURE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-UNMAILED-TRAY-FIXTURE> <TELL "Alle drei Zettel wurden an die Kinder zurückgeschickt, die sie geschrieben hatten. Ihr Inhalt galt als zu klein zum Ablegen." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-INSIDE LOOK-UNDER> <THIS-IS-IT ,PW-UNMAILED-TRAY-FIXTURE>
        <TELL "Bei zweien ist dieselbe Ecke umgefaltet. Wahrscheinlich stammen sie von derselben kleinen Hand." CR> <RTRUE>)>>

<ROUTINE PW-WAX-CARBON-SHEET-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WAX-CARBON-SHEET> <TELL "Die durchgeschriebene Zeile bleibt, auch wenn das oberste Blatt weg ist. Die Zahlen des Stempels kopieren sich schlecht, die Worte aber gut." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-WAX-CARBON-SHEET>
        <TELL "Du legst das letzte Wort frei: Pause. Sein unterer Strich liegt tiefer als die übrigen Buchstaben." CR> <RTRUE>)>>

<ROUTINE PW-FROSTED-VIEWING-PANE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-FROSTED-VIEWING-PANE> <TELL "Eine Milchglasscheibe gleitet über die abgelegten Seiten. Das Archiv sortierte einst nach Größe der Stimme, nicht nach Thema." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-FROSTED-VIEWING-PANE>
        <COND (<NOT ,PW-WOOL-BOOKMARK-DONE> <TELL "Die Scheibe gleitet, aber hinter dem Milchglas sieht nichts deutlich genug zum Vergleichen aus." CR> <RTRUE>)>
        <COND (,PW-FROSTED-VIEWING-PANE-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG PW-FROSTED-VIEWING-PANE-DONE T> <SCORE-UPD 2>)>
        <TELL "Die Scheibe gleitet über das Blatt. Hinter dem Wort VERZÖGERUNG steht die wirkliche Überschrift: BITTE UM PAUSE." CR> <RTRUE>)>>

<ROUTINE PW-CLAY-PAPERWEIGHT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-CLAY-PAPERWEIGHT> <TELL "Die Künstlerin hat unten ein offenes Auge eingeschnitten. Auch eine sehr kleine Wolke verdient zu sehen, wohin ihre Papiere gehen." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,PW-CLAY-PAPERWEIGHT>
        <TELL "Ein trockener Rußring umgibt das Auge. Du drehst die Wolke wieder richtig herum." CR> <RTRUE>)>>

<ROUTINE PW-CROOKED-LETTER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-CROOKED-LETTER> <TELL "Dort ist ein leerer Raum, von links nach rechts zu lesen. Ein umgekehrtes Datum sollte nicht gedruckt werden, als wäre es öffentliche Erinnerung." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-CROOKED-LETTER>
        <COND (<NOT ,PW-FROSTED-VIEWING-PANE-DONE> <TELL "Tinte und Datum auf dem Original stimmen nicht. Sieh nach, was die Sichtscheibe zeigt, bevor du es als öffentlichen Eintrag setzt." CR> <RTRUE>)>
        <COND (,PW-CROOKED-LETTER-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG PW-CROOKED-LETTER-DONE T> <SCORE-UPD 2>)>
        <TELL "Du setzt das Q richtig herum. Der spiegelverkehrte Abdruck auf dem Filz sieht wie ein kleines Ohr aus." CR> <RTRUE>)>>

<ROUTINE PW-BLANK-SPINE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-BLANK-SPINE> <TELL "Die Wetterkundigen stellten früher saubere Kopien vor diejenigen, die einen Fehler zugaben. Das war der Mantel, den sie den Fehlern anzogen." CR> <RTRUE>)
       (<VERB? OPEN> <THIS-IS-IT ,PW-BLANK-SPINE>
        <TELL "Eine alte Vorhersage löst sich. Sie nennt Schluchzen eine kleine Unterbrechung." CR> <RTRUE>)>>

<ROUTINE PW-FRINGE-INDEX-CARD-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-FRINGE-INDEX-CARD> <TELL "Jemand sortierte diesen Stapel nach Auswirkungen: Pflanzen, Menschen und Dinge, die nie ihren Namen auf ein Formular schrieben." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,PW-FRINGE-INDEX-CARD>
        <TELL "Du folgst MENSCHEN bis zum kleingedruckten Hinweis auf das hohe Zeugenregal." CR> <RTRUE>)>>

<ROUTINE PW-WOOL-BOOKMARK-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WOOL-BOOKMARK> <TELL "Das angehängte Blatt ist leicht. Es durch das Archiv zu bewegen, braucht weniger Mut, als es überhaupt zu schreiben." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-WOOL-BOOKMARK>
        <COND (,PW-WOOL-BOOKMARK-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG PW-WOOL-BOOKMARK-DONE T> <SCORE-UPD 2>)>
        <TELL "Das Lesezeichen bringt den Bleistiftbericht des Kindes herunter: ICH BAT DEN REGEN ZU WARTEN. NIEMAND SCHRIEB MICH AUF." CR> <RTRUE>)>>

<ROUTINE PW-INK-ROLLER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-INK-ROLLER> <TELL "Die Druckerin kann die Buchstaben nur spiegelverkehrt sehen; draußen sieht man sie richtig herum." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-INK-ROLLER>
        <TELL "Du rollst einen Tintenfleck auf den letzten Buchstaben. Er hinterlässt eine unregelmäßige Spur wie ein nasser Fäustling." CR> <RTRUE>)>>

<ROUTINE PW-BRASS-CATCH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-BRASS-CATCH> <TELL "Das Archiv nimmt vollständige Korrekturen an, keine Schnipsel peinlicher Geschichte. Schicke die umgekehrte Überschrift und eine richtig platzierte Zeugenaussage in die öffentliche Akte." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-BRASS-CATCH>
        <COND (<NOT ,PW-CROOKED-LETTER-DONE> <TELL "Lies zuerst die Zeugenaussage, lege die ursprüngliche Überschrift frei und setze die Lettern. Dieser Schlitz veröffentlicht alles, was er erhält." CR> <RTRUE>)>
        <COND (,PW-BRASS-CATCH-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG PW-BRASS-CATCH-DONE T> <SCORE-UPD 2>)>
        <TELL "Der Verschluss klickt über der Korrektur zu. Sie trägt die leise Stimme in der obersten Zeile, nicht am unteren Rand." CR> <RTRUE>)>>

<ROUTINE PW-DAMP-BROADSHEET-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-DAMP-BROADSHEET> <TELL "Der zwei Zoll breite leere Platz wurde für einen weiteren Bericht gelassen. Nicht für Werbung und nicht für eine weitere amtliche Unterschrift." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,PW-DAMP-BROADSHEET>
        <TELL "Du findest einen zögernden ersten Satz, seitlich geschrieben: Ich konnte es nicht ganz hören." CR> <RTRUE>)>>
<GLOBAL PW-QUILT-TALLY-DONE <>>
<GLOBAL PW-CORK-KNOCKER-DONE <>>
<GLOBAL PW-OAK-SLIDER-DONE <>>
<GLOBAL PW-GREEN-NAME-PEG-DONE <>>

<ROUTINE PW-WOOL-LINE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WOOL-LINE> <TELL "Die Wolle ist locker gespannt, damit sich keine Vögel darin verfangen und Kinder nicht darübergehoben werden müssen." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-WOOL-LINE>
        <TELL "Bei deiner Berührung senkt sie sich und kommt knapp über deinem Handgelenk zur Ruhe." CR> <RTRUE>)>>

<ROUTINE PW-SHALLOW-HUSH-CUP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-SHALLOW-HUSH-CUP> <TELL "Er trägt Geräusche aus den Räumen darunter und lässt sie etwas später heraus. Hier sollen keine überraschenden Geräusche ankommen." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,PW-SHALLOW-HUSH-CUP>
        <TELL "Ein sehr gedämpfter Schluckauf wandert durch den Becher bis in deinen Daumen." CR> <RTRUE>)>>

<ROUTINE PW-QUILT-TALLY-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-QUILT-TALLY> <TELL "Der Unterstand zählt Besucher mit hellen Stichen. Am letzten hellen Stich steht: vor Donner fragen, auch vor nachgemachtem." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,PW-QUILT-TALLY>
        <COND (,PW-QUILT-TALLY-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG PW-QUILT-TALLY-DONE T> <SCORE-UPD 2>)>
        <TELL "Du fährst den letzten Stich nach. Jemand schrieb BITTE FRAGEN, bevor er seinen Daumenabdruck machte." CR> <RTRUE>)>>

<ROUTINE PW-MINIATURE-DRUM-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-MINIATURE-DRUM> <TELL "Auf der gedämpften Seite ist der Daumenabdruck eines Kindes. Übungsregen kann leise sein, ohne nur gespielt zu sein." CR> <RTRUE>)
       (<VERB? KNOCK> <THIS-IS-IT ,PW-MINIATURE-DRUM>
        <TELL "Du klopfst einen sanften Ton. Hinter der Bühne schreckt nichts zusammen." CR> <RTRUE>)>>

<ROUTINE PW-QUIET-CANOPY-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-QUIET-CANOPY> <TELL "Es ist groß genug, damit eine Gruppe darunter warten kann, und klein genug, um es vor dem Regen abzusenken." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-QUIET-CANOPY>
        <TELL "Du ziehst es herunter und findest einen freien Streifen, wo gestern Menschen begonnen haben zu sitzen." CR> <RTRUE>)>>

<ROUTINE PW-CORK-KNOCKER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-CORK-KNOCKER> <TELL "Die Anweisung unter dem Klopfer sagt: Leise bedeutet nicht still. Dreimal klopfen, wenn du gehört werden möchtest." CR> <RTRUE>)
       (<VERB? KNOCK> <THIS-IS-IT ,PW-CORK-KNOCKER>
        <COND (<NOT ,PW-QUILT-TALLY-DONE> <TELL "Die letzte Markierung auf der Decke sagt dir, ob du klopfen sollst. Lies sie in der Bettnische." CR> <RTRUE>)>
        <COND (,PW-CORK-KNOCKER-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG PW-CORK-KNOCKER-DONE T> <SCORE-UPD 2>)>
        <TELL "Der Kork klopft dreimal leise; eine Hand schiebt innen den Stillriegel ohne plötzliches Geräusch." CR> <RTRUE>)>>

<ROUTINE PW-DRY-MIRROR-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-DRY-MIRROR> <TELL "Wasser hat einen hellen Umriss um eine blanke Stelle hinterlassen. Zuvor war hier ein Gesicht so klein wie das fehlende Spiegelbild." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-DRY-MIRROR>
        <TELL "Du reinigst einen Streifen, gerade genug, um deine Augen zu sehen, und trittst zur Seite, als es zu hell wird." CR> <RTRUE>)>>

<ROUTINE PW-CHALK-MARK-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-CHALK-MARK> <TELL "Hier halten Menschen inne, bevor sie einen Satz beenden. Das Komma ist klein genug, um es zu verwischen und neu zu zeichnen." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-CHALK-MARK>
        <TELL "Du verwischst die äußere Kante mit einem Finger. Die Pause bleibt." CR> <RTRUE>)>>

<ROUTINE PW-OAK-SLIDER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-OAK-SLIDER> <TELL "Ein leiser Besucher schiebt ihn nach dem vereinbarten Klopfen. So wird ein privates Zeichen draußen sichtbar, ohne zur öffentlichen Ankündigung zu werden." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-OAK-SLIDER>
        <COND (<NOT ,PW-CORK-KNOCKER-DONE> <TELL "Klopfe zuerst am weichen Anschlag. Öffne die stille Seite nicht für jemanden, der nicht um Gesellschaft gebeten hat." CR> <RTRUE>)>
        <COND (,PW-OAK-SLIDER-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG PW-OAK-SLIDER-DONE T> <SCORE-UPD 2>)>
        <TELL "Die Eichenstäbe öffnen sich. Ein heller Fleck erreicht den Kinderunterstand langsam genug, dass sich niemand abwendet." CR> <RTRUE>)>>

<ROUTINE PW-CHIPPED-TEAPOT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-CHIPPED-TEAPOT> <TELL "Der Dampf riecht süß. Die Kanne wurde nicht beiseitegestellt, weil sie tropft; sie wurde für alle stehen gelassen, die bleiben möchten." CR> <RTRUE>)
       (<VERB? SMELL> <THIS-IS-IT ,PW-CHIPPED-TEAPOT>
        <TELL "Die Wärme erreicht deine Wange, bevor irgendein Duft deine Nase erreicht." CR> <RTRUE>)>>

<ROUTINE PW-GREEN-NAME-PEG-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-GREEN-NAME-PEG> <TELL "Wenn der Unterstand einverstanden ist und der Pflock eingesetzt wird, heißt das: auf eine Frage warten und Raum für ein Nein lassen. Es heißt nicht, dass stille Besucher keine Besucher möchten." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-GREEN-NAME-PEG>
        <COND (<NOT ,PW-OAK-SLIDER-DONE> <TELL "Hole am Begegnungsplatz die Antwort des stillen Besuchers ein, bevor du den Pflock einsetzt." CR> <RTRUE>)>
        <COND (,PW-GREEN-NAME-PEG-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG PW-GREEN-NAME-PEG-DONE T> <SCORE-UPD 2>)>
        <TELL "Du drehst ihn in den freien Raum zwischen den Zeichnungen. Niemand setzt ihn unter JA oder NEIN." CR> <RTRUE>)>>

<ROUTINE PW-PATCHED-BLANKET-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-PATCHED-BLANKET> <TELL "Ihre Flicken zeigen alle Hände mit den Handflächen nach oben. Die Hände berühren nie den Rand des Bildes: " D ,DETAIL-PICTURE ,PERIOD> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-PATCHED-BLANKET>
        <TELL "Deine Finger finden die Wärme von gestern dort, wo die Decke doppelt lag." CR> <RTRUE>)>>

<ROUTINE PW-ROUNDS-EPILOGUE ()
 <COND (,PW-GREEN-STAMP-DONE <TELL "Aster bringt das Stoppsignal der Dachteams auf den Platz. Drei Kiesel klicken in seinem Schnabel, und die Trommlerin legt ihren Schlägel ab, ohne auf einen Ruf zu warten." CR>)>
 <COND (,PW-TIN-NOTICE-DONE <TELL "Die Teams an der Biegung stellen ihre Untertassen dort auf, wo sich der Weg teilt. Eine ist für die kleinsten Trinkenden, und der letzte Setzling wird nass, bevor jemand nach mehr Regen ruft." CR>)>
 <COND (,PW-STRIPED-OVEN-DOOR-DONE <TELL "Die heißen Schächte können atmen, ohne zu schreien. Pips erster weicher Keks kommt krumm heraus, und Nimbus stupst ihn mit einem Dampfwölkchen sanft an." CR>)>
 <COND (,PW-BRASS-CATCH-DONE <TELL "Mica legt den alten Bericht ab, ohne die leisen Stimmen zu verstecken. Am Morgen ist die Schlagzeile keine Ausrede. Sie ist ein Versprechen, den leisesten Zeugen zuerst zu hören." CR>)>
 <COND (,PW-GREEN-NAME-PEG-DONE <TELL "Nimbus bringt den letzten Tropfen zu den stillen Unterständen, bevor die Wolke zu dir zurückkehrt. Unten lauscht jemand, der Angst vor Donner hatte, auf mehr." CR>)>>

<ROUTINE PW-ROUNDS-CHOICES ()
 <COND
       (<EQUAL? ,HERE ,PW-GUTTER-CROWN>
        <CHOICE "pw.1.1.inspect" "Den Blechwimpel ansehen" "untersuche blechwimpel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.1.action" "Den Blechwimpel drehen" "drehe blechwimpel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.1.north" "Weiter: Traufensternwarte" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.1.east" "Weiter: Fahnen-Nadelhaus" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.1.south" "Weiter: Dachsignaltisch" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.1.west" "Weiter: Schwalbenabsatz" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.1.down" "Weiter: Knopfkrähennest" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-EAVES-OBSERVATORY>
        <CHOICE "pw.1.2.inspect" "Das Dachfernrohr ansehen" "untersuche dachfernrohr" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.2.action" "Das Dachfernrohr drehen" "drehe dachfernrohr" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.2.south" "Weiter: Rinnenkrone" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.2.north" "Weiter: Taubenpost" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.2.west" "Weiter: Schürzenregal" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-PIGEON-POST>
        <CHOICE "pw.1.3.inspect" "Den Weidenbeutel ansehen" "untersuche weidenbeutel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.3.action" "Den Weidenbeutel durchsuchen" "durchsuche weidenbeutel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.3.south" "Weiter: Traufensternwarte" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.3.east" "Weiter: Echogesims" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-ECHO-CORNICE>
        <CHOICE "pw.1.4.inspect" "Die Kupferschale ansehen" "untersuche kupferschale" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.4.action" "An der Kupferschale lauschen" "höre kupferschale" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.4.west" "Weiter: Taubenpost" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.4.south" "Weiter: Fahnen-Nadelhaus" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-VANE-NEEDLEHOUSE>
        <CHOICE "pw.1.5.inspect" "Den Doppelzeiger ansehen" "untersuche doppelzeiger" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.5.action" "Den Doppelzeiger drehen" "drehe doppelzeiger" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.5.north" "Weiter: Echogesims" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.5.west" "Weiter: Rinnenkrone" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.5.east" "Weiter: Dachfensterbiegung" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SKYLIGHT-TURN>
        <CHOICE "pw.1.6.inspect" "Den Holzkeil ansehen" "untersuche holzkeil" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.6.action" "Den Holzkeil drücken" "drücke holzkeil" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.6.west" "Weiter: Fahnen-Nadelhaus" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.6.south" "Weiter: Drachenboden" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-KITE-LOFT>
        <CHOICE "pw.1.7.inspect" "Das orange Zaumseil ansehen" "untersuche zaumseil" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.7.action" "Das orange Zaumseil ziehen" "ziehe zaumseil" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.7.north" "Weiter: Dachfensterbiegung" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.7.west" "Weiter: Dachsignaltisch" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-ROOF-SIGNAL-DESK>
        <CHOICE "pw.1.8.inspect" "Den grünen Stempel ansehen" "untersuche stempel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.8.action" "Den grünen Stempel drücken" "drücke stempel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.8.east" "Weiter: Drachenboden" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.8.north" "Weiter: Rinnenkrone" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.8.south" "Weiter: Möwenstufe" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-GULL-STEP>
        <CHOICE "pw.1.9.inspect" "Die Bleischwelle ansehen" "untersuche bleischwelle" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.9.action" "Die Bleischwelle abtasten" "berühre bleischwelle" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.9.north" "Weiter: Dachsignaltisch" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.9.west" "Weiter: Stiller Wartungsweg" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-QUIET-SERVICE-WALK>
        <CHOICE "pw.1.10.inspect" "Das schwarze Kettenglied ansehen" "untersuche kettenglied" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.10.action" "Das schwarze Kettenglied berühren" "berühre kettenglied" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.10.east" "Weiter: Möwenstufe" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.10.north" "Weiter: Schwalbenabsatz" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SWALLOW-LANDING>
        <CHOICE "pw.1.11.inspect" "Die Schilfmatte ansehen" "untersuche schilfmatte" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.11.action" "Die Schilfmatte bewegen" "bewege schilfmatte" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.11.south" "Weiter: Stiller Wartungsweg" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.11.east" "Weiter: Rinnenkrone" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.11.north" "Weiter: Schürzenregal" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-APRON-SHELF>
        <CHOICE "pw.1.12.inspect" "Den Filzanschlag ansehen" "untersuche filzanschlag" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.12.action" "Den Filzanschlag drücken" "drücke filzanschlag" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.12.south" "Weiter: Schwalbenabsatz" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.12.east" "Weiter: Traufensternwarte" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SILL-OF-TWELVE-SAUCERS>
        <CHOICE "pw.2.1.inspect" "Die gesprungene Untertasse ansehen" "untersuche untertasse" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.1.action" "Die gesprungene Untertasse drehen" "drehe untertasse" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.1.north" "Weiter: Gusstreppe" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.1.east" "Weiter: Bauausguck" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.1.nw" "Weiter: Biegungshinweis" "nordwesten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.1.up" "Weiter: Fingerhut-Regengarten" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-DOWNPOUR-STAIR>
        <CHOICE "pw.2.2.inspect" "Den geknoteten Griff ansehen" "untersuche griff" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.2.action" "Den geknoteten Griff ziehen" "ziehe griff" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.2.south" "Weiter: Schwelle der zwölf Untertassen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.2.up" "Weiter: Wurzelmaß" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-ROOT-MEASURE>
        <CHOICE "pw.2.3.inspect" "Den weißen Messstab ansehen" "untersuche messstab" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.3.action" "Den weißen Messstab lesen" "lies messstab" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.3.down" "Weiter: Gusstreppe" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.3.east" "Weiter: Flechtensteg" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-LICHEN-DOCK>
        <CHOICE "pw.2.4.inspect" "Den Holzschwimmer ansehen" "untersuche holzschwimmer" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.4.action" "Den Holzschwimmer drücken" "drücke holzschwimmer" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.4.west" "Weiter: Wurzelmaß" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.4.down" "Weiter: Rinnenverzweigung" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-RUNNEL-FORK>
        <CHOICE "pw.2.5.inspect" "Den Kupferverteiler ansehen" "untersuche kupferverteiler" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.5.action" "Den Kupferverteiler drehen" "drehe kupferverteiler" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.5.up" "Weiter: Flechtensteg" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.5.east" "Weiter: Schneckenrand" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SLUG-VERGE>
        <CHOICE "pw.2.6.inspect" "Den Scherbensteg ansehen" "untersuche scherbensteg" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.6.action" "Den Scherbensteg berühren" "berühre scherbensteg" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.6.west" "Weiter: Rinnenverzweigung" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.6.south" "Weiter: Bauausguck" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-BURROW-LOOKOUT>
        <CHOICE "pw.2.7.inspect" "Den Schilfschnorchel ansehen" "untersuche schilfschnorchel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.7.action" "Am Schilfschnorchel lauschen" "höre schilfschnorchel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.7.north" "Weiter: Schneckenrand" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.7.south" "Weiter: Tropfenofen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.7.west" "Weiter: Schwelle der zwölf Untertassen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-DROPLET-KILN>
        <CHOICE "pw.2.8.inspect" "Den unglasierten Becher ansehen" "untersuche becher" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.8.action" "An den unglasierten Becher riechen" "rieche becher" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.8.north" "Weiter: Bauausguck" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.8.west" "Weiter: Netzsteg" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-WEB-TOLL>
        <CHOICE "pw.2.9.inspect" "Die Spinnenleiter ansehen" "untersuche spinnenleiter" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.9.action" "An der Spinnenleiter lauschen" "höre spinnenleiter" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.9.east" "Weiter: Tropfenofen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.9.north" "Weiter: Fluttisch" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-FLOOD-TABLE>
        <CHOICE "pw.2.10.inspect" "Die geschnitzte Trennwand ansehen" "untersuche trennwand" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.10.action" "Die geschnitzte Trennwand drücken" "drücke trennwand" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.10.south" "Weiter: Netzsteg" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.10.west" "Weiter: Biegungshinweis" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-BEND-NOTICE>
        <CHOICE "pw.2.11.inspect" "Das Blechschild ansehen" "untersuche blechschild" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.11.action" "Das Blechschild anheben" "hebe blechschild" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.11.east" "Weiter: Fluttisch" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.11.south" "Weiter: Sonnentaubecken" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.11.se" "Weiter: Schwelle der zwölf Untertassen" "südosten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SUNDEW-BASIN>
        <CHOICE "pw.2.12.inspect" "Den winzigen Wasserspeicher ansehen" "untersuche wasserspeicher" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.12.action" "Am Wasserspeicher lauschen" "höre wasserspeicher" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.12.north" "Weiter: Biegungshinweis" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-CINDER-VESTIBULE>
        <CHOICE "pw.3.1.inspect" "Den Schürhaken ansehen" "untersuche schürhaken" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.1.action" "Den Schürhaken abtasten" "berühre schürhaken" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.1.west" "Weiter: Teigrampe" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.1.north" "Weiter: Dampfwaage" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.1.east" "Weiter: Knetsims" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.1.up" "Weiter: Dampfküche" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-DOUGH-RAMP>
        <CHOICE "pw.3.2.inspect" "Das geölte Rad ansehen" "untersuche rad" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.2.action" "Das geölte Rad drehen" "drehe rad" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.2.east" "Weiter: Aschevorraum" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.2.west" "Weiter: Brotlabor" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-LOAF-LABORATORY>
        <CHOICE "pw.3.3.inspect" "Die Kühlplatte ansehen" "untersuche kühlplatte" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.3.action" "Die Kühlplatte lesen" "lies kühlplatte" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.3.east" "Weiter: Teigrampe" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.3.north" "Weiter: Rauchgabel" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-FLUE-FORK>
        <CHOICE "pw.3.4.inspect" "Das Bronzeventil ansehen" "untersuche bronzeventil" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.4.action" "Das Bronzeventil drehen" "drehe bronzeventil" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.4.south" "Weiter: Brotlabor" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.4.north" "Weiter: Butterschlupf" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-BUTTER-SHELTER>
        <CHOICE "pw.3.5.inspect" "Den Leinenvorhang ansehen" "untersuche leinenvorhang" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.5.action" "Den Leinenvorhang ziehen" "ziehe leinenvorhang" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.5.south" "Weiter: Rauchgabel" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.5.east" "Weiter: Dampfwaage" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-STEAM-BALANCE>
        <CHOICE "pw.3.6.inspect" "Den Glaskörper ansehen" "untersuche glaskörper" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.6.action" "Den Glaskörper drehen" "drehe glaskörper" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.6.west" "Weiter: Butterschlupf" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.6.east" "Weiter: Krümelrutsche" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.6.north" "Weiter: Kessellauschplatz" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.6.south" "Weiter: Aschevorraum" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-CRUMB-CHUTE>
        <CHOICE "pw.3.7.inspect" "Das Drahtsieb ansehen" "untersuche drahtsieb" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.7.action" "Das Drahtsieb bewegen" "bewege drahtsieb" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.7.west" "Weiter: Dampfwaage" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.7.south" "Weiter: Gehgalerie" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-PROOFING-GALLERY>
        <CHOICE "pw.3.8.inspect" "Die Gummidichtung ansehen" "untersuche gummidichtung" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.8.action" "Die Gummidichtung drücken" "drücke gummidichtung" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.8.north" "Weiter: Krümelrutsche" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.8.south" "Weiter: Knetsims" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-KNEADING-LEDGE>
        <CHOICE "pw.3.9.inspect" "Das eingekerbte Schaufelbrett ansehen" "untersuche schaufelbrett" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.9.action" "Das eingekerbte Schaufelbrett abtasten" "berühre schaufelbrett" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.9.north" "Weiter: Gehgalerie" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.9.east" "Weiter: Silberspirale" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.9.west" "Weiter: Aschevorraum" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SILVER-COIL>
        <CHOICE "pw.3.10.inspect" "Die Silberspirale ansehen" "untersuche silberspirale" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.10.action" "An der Silberspirale lauschen" "höre silberspirale" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.10.west" "Weiter: Knetsims" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.10.north" "Weiter: Versuchsofen" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-TEST-OVEN>
        <CHOICE "pw.3.11.inspect" "Die gestreifte Ofentür ansehen" "untersuche ofentür" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.11.action" "Die gestreifte Ofentür öffnen" "öffne ofentür" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.11.south" "Weiter: Silberspirale" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.11.nw" "Weiter: Kessellauschplatz" "nordwesten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-KETTLE-LISTENING-STOP>
        <CHOICE "pw.3.12.inspect" "Den Holzbecher ansehen" "untersuche holzbecher" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.12.action" "Den Holzbecher anheben" "hebe holzbecher" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.12.se" "Weiter: Versuchsofen" "südosten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.12.south" "Weiter: Dampfwaage" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-INTAKE-RAIL>
        <CHOICE "pw.4.1.inspect" "Das gefaltete Annahmeformular ansehen" "untersuche annahmeformular" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.1.action" "Das gefaltete Annahmeformular lesen" "lies annahmeformular" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.1.east" "Weiter: Ablage unversandter Schreiben" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.1.nw" "Weiter: Stilles Register" "nordwesten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.1.south" "Weiter: Fußnotenpresse" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.1.sw" "Weiter: Korrekturbank" "südwesten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.1.down" "Weiter: Archiv des gefalteten Gestern" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-UNMAILED-TRAY>
        <CHOICE "pw.4.2.inspect" "Die Ablage unversandter Schreiben ansehen" "untersuche ablage" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.2.action" "Die Ablage unversandter Schreiben durchsuchen" "durchsuche ablage" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.2.west" "Weiter: Annahmegeländer" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.2.north" "Weiter: Kohletreppe" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-CARBON-STAIR>
        <CHOICE "pw.4.3.inspect" "Den Wachsdurchschlag ansehen" "untersuche wachsdurchschlag" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.3.action" "Den Wachsdurchschlag abtasten" "berühre wachsdurchschlag" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.3.south" "Weiter: Ablage unversandter Schreiben" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.3.east" "Weiter: Wasserzeichenschacht" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-WATERMARK-WELL>
        <CHOICE "pw.4.4.inspect" "Die matte Sichtscheibe ansehen" "untersuche sichtscheibe" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.4.action" "Die matte Sichtscheibe drehen" "drehe sichtscheibe" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.4.west" "Weiter: Kohletreppe" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.4.up" "Weiter: Gewichtsregal" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-WEIGHT-SHELF>
        <CHOICE "pw.4.5.inspect" "Den Briefbeschwerer aus Ton ansehen" "untersuche briefbeschwerer" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.5.action" "Den Briefbeschwerer aus Ton anheben" "hebe briefbeschwerer" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.5.down" "Weiter: Wasserzeichenschacht" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.5.west" "Weiter: Satzkäfig" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-TYPESET-CAGE>
        <CHOICE "pw.4.6.inspect" "Den schiefen Buchstaben ansehen" "untersuche buchstabe" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.6.action" "Den schiefen Buchstaben drücken" "drücke buchstabe" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.6.east" "Weiter: Gewichtsregal" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.6.west" "Weiter: Ungedrucktes Regal" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-UNISSUED-SHELF>
        <CHOICE "pw.4.7.inspect" "Den unbeschrifteten Buchrücken ansehen" "untersuche buchrücken" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.7.action" "Den unbeschrifteten Buchrücken öffnen" "öffne buchrücken" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.7.east" "Weiter: Satzkäfig" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.7.down" "Weiter: Stilles Register" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-QUIET-INDEX>
        <CHOICE "pw.4.8.inspect" "Die Registerkarte mit Fransen ansehen" "untersuche registerkarte" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.8.action" "Die Registerkarte mit Fransen lesen" "lies registerkarte" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.8.up" "Weiter: Ungedrucktes Regal" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.8.south" "Weiter: Hohes Zeugenregal" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.8.se" "Weiter: Annahmegeländer" "südosten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-HIGH-WITNESS-SHELF>
        <CHOICE "pw.4.9.inspect" "Das Lesezeichen aus Wolle ansehen" "untersuche lesezeichen" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.9.action" "Das Lesezeichen aus Wolle ziehen" "ziehe lesezeichen" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.9.north" "Weiter: Stilles Register" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.9.west" "Weiter: Fußnotenpresse" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-FOOTNOTE-PRESS>
        <CHOICE "pw.4.10.inspect" "Die Farbwalze ansehen" "untersuche farbwalze" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.10.action" "Die Farbwalze drehen" "drehe farbwalze" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.10.east" "Weiter: Hohes Zeugenregal" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.10.up" "Weiter: Korrekturschlitz" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.10.north" "Weiter: Annahmegeländer" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-CORRECTION-SLOT>
        <CHOICE "pw.4.11.inspect" "Den Messingverschluss ansehen" "untersuche messingverschluss" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.11.action" "Den Messingverschluss ziehen" "ziehe messingverschluss" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.11.down" "Weiter: Fußnotenpresse" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.11.west" "Weiter: Korrekturbank" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-PROOF-BENCH>
        <CHOICE "pw.4.12.inspect" "Das feuchte Großblatt ansehen" "untersuche grossblatt" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.12.action" "Das feuchte Großblatt lesen" "lies grossblatt" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.12.east" "Weiter: Korrekturschlitz" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.12.ne" "Weiter: Annahmegeländer" "nordosten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-HUSH-WALK>
        <CHOICE "pw.5.1.inspect" "Die Wollleine ansehen" "untersuche wollleine" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.1.action" "Die Wollleine berühren" "berühre wollleine" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.1.south" "Weiter: Schlafgeländer" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.1.north" "Weiter: Unterstandsküche" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.1.east" "Weiter: Pausenbogen" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.1.west" "Weiter: Westlicher Deckenplatz" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.1.down" "Weiter: Wolkenmulde" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SLEEPING-RAIL>
        <CHOICE "pw.5.2.inspect" "Den flachen Lauschbecher ansehen" "untersuche lauschbecher" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.2.action" "Am Lauschbecher lauschen" "höre lauschbecher" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.2.north" "Weiter: Stiller Weg" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.2.east" "Weiter: Bettnische" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-COT-ALCOVE>
        <CHOICE "pw.5.3.inspect" "Die Deckenzählung ansehen" "untersuche deckenzählung" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.3.action" "Die Deckenzählung lesen" "lies deckenzählung" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.3.west" "Weiter: Schlafgeländer" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.3.up" "Weiter: Papierwettertheater" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-PAPER-WEATHER-THEATER>
        <CHOICE "pw.5.4.inspect" "Die winzige Trommel ansehen" "untersuche trommel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.4.action" "An die winzige Trommel klopfen" "klopfe auf trommel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.4.down" "Weiter: Bettnische" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.4.west" "Weiter: Schattenrahmen" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SHADE-FRAME>
        <CHOICE "pw.5.5.inspect" "Das stille Schutzdach ansehen" "untersuche schutzdach" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.5.action" "Das stille Schutzdach ziehen" "ziehe schutzdach" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.5.east" "Weiter: Papierwettertheater" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.5.north" "Weiter: Leiser Klopfplatz" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SOFT-KNOCK-STOP>
        <CHOICE "pw.5.6.inspect" "Den Korkklopfer ansehen" "untersuche korkklopfer" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.6.action" "An den Korkklopfer klopfen" "klopfe auf korkklopfer" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.6.south" "Weiter: Schattenrahmen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.6.east" "Weiter: Regenvorsprung" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-RAIN-MANTEL>
        <CHOICE "pw.5.7.inspect" "Den trockenen Spiegel ansehen" "untersuche spiegel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.7.action" "Den trockenen Spiegel abtasten" "berühre spiegel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.7.west" "Weiter: Leiser Klopfplatz" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.7.down" "Weiter: Pausenbogen" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-CAESURA-ARCH>
        <CHOICE "pw.5.8.inspect" "Die Kreidemarke ansehen" "untersuche kreidemarke" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.8.action" "Die Kreidemarke abtasten" "berühre kreidemarke" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.8.up" "Weiter: Regenvorsprung" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.8.north" "Weiter: Begegnungsplatz" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.8.west" "Weiter: Stiller Weg" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-PAIRING-PLACE>
        <CHOICE "pw.5.9.inspect" "Den Eichenschieber ansehen" "untersuche eichenschieber" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.9.action" "Den Eichenschieber drücken" "drücke eichenschieber" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.9.south" "Weiter: Pausenbogen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.9.west" "Weiter: Unterstandsküche" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SHELTER-KITCHENETTE>
        <CHOICE "pw.5.10.inspect" "Die angeschlagene Teekanne ansehen" "untersuche teekanne" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.10.action" "An die angeschlagene Teekanne riechen" "rieche teekanne" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.10.east" "Weiter: Begegnungsplatz" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.10.west" "Weiter: Einverständnistafel" "westen" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.10.south" "Weiter: Stiller Weg" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-CONSENT-BOARD>
        <CHOICE "pw.5.11.inspect" "Den grünen Namenspflock ansehen" "untersuche namenspflock" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.11.action" "Den grünen Namenspflock drehen" "drehe namenspflock" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.11.east" "Weiter: Unterstandsküche" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.11.south" "Weiter: Westlicher Deckenplatz" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-WEST-BLANKET-STOP>
        <CHOICE "pw.5.12.inspect" "Die geflickte Decke ansehen" "untersuche decke" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.12.action" "Die geflickte Decke berühren" "berühre decke" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.12.north" "Weiter: Einverständnistafel" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.12.east" "Weiter: Stiller Weg" "osten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>>

; Die Haupthandlung bietet dieselben Handlungen wie die Texteingabe.
<ROUTINE PW-MAIN-CHOICES ()
 <COND
  (<EQUAL? ,HERE ,DISPATCH>
   <COND (<IN? ,CARD ,DISPATCH> <CHOICE "main.card" "Die Wetterkarte nehmen" "nimm wetterkarte" ,CHOICE-INVESTIGATE 99>)>
   <COND (<AND ,CARD-WRITTEN <NOT ,CARD-APPROVED>> <CHOICE "main.approve" "Mica die Wetterkarte zeigen" "zeige karte zu mica" ,CHOICE-INVESTIGATE 99>)>
   <CHOICE "main.dispatch.archive" "Zum Archiv" "süden" ,CHOICE-RETURN 80>
   <CHOICE "main.dispatch.kitchen" "In die Küche" "westen" ,CHOICE-RETURN 80>
   <CHOICE "main.dispatch.terrace" "Zur Terrasse" "norden" ,CHOICE-RETURN 80>
   <CHOICE "main.dispatch.broadcast" "Zum Wetterbalkon" "osten" ,CHOICE-RETURN 80>)
  (<EQUAL? ,HERE ,ARCHIVE>
   <COND (<IN? ,REPORT ,WEATHERBOX>
          <CHOICE "main.box" "Die Wetterkiste durchsuchen" "durchsuche wetterkiste" ,CHOICE-INVESTIGATE 99>
          <COND (<FSET? ,WEATHERBOX ,OPENBIT> <CHOICE "main.report" "Den Bericht nehmen" "nimm bericht" ,CHOICE-INVESTIGATE 98>)>)>
   <CHOICE "main.archive.post" "Zur Wetterpost" "norden" ,CHOICE-RETURN 80>)
  (<EQUAL? ,HERE ,KITCHEN>
   <COND (<IN? ,SPOON ,KITCHEN> <CHOICE "main.spoon" "Den Löffel nehmen" "nimm löffel" ,CHOICE-INVESTIGATE 99>)>
   <COND (<AND <HELD? ,REPORT> <NOT ,REPORT-SOFT>> <CHOICE "main.steam" "Den Bericht in den Dampf halten" "halt bericht über kessel" ,CHOICE-EXPERIMENT 99>)>
   <COND (<AND <HELD? ,REPORT> ,REPORT-SOFT <NOT ,REPORT-READ>> <CHOICE "main.read" "Den Bericht lesen" "lies bericht" ,CHOICE-INVESTIGATE 98>)>
   <CHOICE "main.kitchen.laundry" "Zur Wäscherei" "westen" ,CHOICE-RETURN 80>
   <CHOICE "main.kitchen.post" "Zur Wetterpost" "osten" ,CHOICE-RETURN 80>)
  (<EQUAL? ,HERE ,LAUNDRY>
   <COND (<FSET? ,BUTTON ,INVISIBLE> <CHOICE "main.apron" "Die Schürze untersuchen" "untersuche schürze" ,CHOICE-INVESTIGATE 99>)>
   <COND (<AND <IN? ,BUTTON ,LAUNDRY> <NOT <FSET? ,BUTTON ,INVISIBLE>>> <CHOICE "main.button" "Den Messingknopf nehmen" "nimm knopf" ,CHOICE-INVESTIGATE 98>)>
   <COND (<AND <IN? ,RIBBON ,LAUNDRY> <NOT <FSET? ,RIBBON ,INVISIBLE>>> <CHOICE "main.ribbon" "Das weiche Band nehmen" "nimm band" ,CHOICE-INVESTIGATE 97>)>
   <CHOICE "main.laundry.rookery" "Zum Krähennest" "norden" ,CHOICE-RETURN 80>
   <CHOICE "main.laundry.kitchen" "Zur Küche" "osten" ,CHOICE-RETURN 80>)
  (<EQUAL? ,HERE ,ROOKERY>
   <COND (<AND <HELD? ,BUTTON> <IN? ,ROOK ,ROOKERY>> <CHOICE "main.trade" "Aster den Knopf geben" "gib knopf zu aster" ,CHOICE-INVESTIGATE 99>)>
   <CHOICE "main.rookery.vane" "Zum Wetterhahn" "osten" ,CHOICE-RETURN 80>
   <CHOICE "main.rookery.laundry" "Zur Wäscherei" "süden" ,CHOICE-RETURN 80>)
  (<EQUAL? ,HERE ,VANE-DECK>
   <COND (<NOT ,WIND-KNOWN> <CHOICE "main.wind" "Die Wetterfahne drehen" "drehe fahne" ,CHOICE-EXPERIMENT 99>)>
   <CHOICE "main.vane.terrace" "Zur Terrasse hinunter" "unten" ,CHOICE-RETURN 80>
   <CHOICE "main.vane.rookery" "Zum Krähennest" "westen" ,CHOICE-RETURN 80>)
  (<EQUAL? ,HERE ,TERRACE>
   <COND (<AND ,AGREED <NOT ,CARD-WRITTEN> <HELD? ,CARD>> <CHOICE "main.write" "Das Versprechen auf die Karte schreiben" "schreib das versprechen auf die karte" ,CHOICE-INVESTIGATE 99>)>
   <COND (,PUBLISHED <CHOICE "main.drizzle" "Mit Nimbus Nieselregen wählen" "wähle nieselregen" ,CHOICE-EXPERIMENT 99>
                    <CHOICE "main.shower" "Mit Nimbus einen Schauer wählen" "wähle schauer" ,CHOICE-EXPERIMENT 98>)>
   <CHOICE "main.terrace.vane" "Zum Wetterhahn hinauf" "oben" ,CHOICE-RETURN 80>
   <CHOICE "main.terrace.garden" "Zum Regengarten" "osten" ,CHOICE-RETURN 80>
   <CHOICE "main.terrace.arch" "Zum Flüsterbogen" "norden" ,CHOICE-RETURN 80>
   <CHOICE "main.terrace.post" "Zur Wetterpost" "süden" ,CHOICE-RETURN 80>)
  (<EQUAL? ,HERE ,GARDEN>
   <COND (<NOT ,GUTTER-READY> <CHOICE "main.gutter" "Die Rinne mit dem Löffel säubern" "grabe rinne mit löffel" ,CHOICE-EXPERIMENT 99>)>
   <CHOICE "main.garden.terrace" "Zur Terrasse" "westen" ,CHOICE-RETURN 80>)
  (<EQUAL? ,HERE ,ARCH>
   <COND (<NOT <IN? ,RIBBON ,CHIME>> <CHOICE "main.chime" "Das Windspiel mit dem Band dämpfen" "binde band um windspiel" ,CHOICE-EXPERIMENT 99>)>
   <CHOICE "main.arch.hollow" "Zur Wolkenmulde" "osten" ,CHOICE-RETURN 80>
   <CHOICE "main.arch.terrace" "Zur Terrasse" "süden" ,CHOICE-RETURN 80>)
  (<EQUAL? ,HERE ,HOLLOW>
   <COND (<NOT ,LISTENED> <CHOICE "main.listen" "Nimbus zuhören" "höre nimbus" ,CHOICE-INVESTIGATE 99>)>
   <COND (<AND ,REPORT-READ <NOT ,APOLOGY>> <CHOICE "main.show" "Nimbus den Bericht zeigen" "zeige bericht zu nimbus" ,CHOICE-INVESTIGATE 98>)>
   <COND (<AND ,APOLOGY <NOT ,PAUSE-KNOWN>> <CHOICE "main.pause" "Nimbus nach der Pause fragen" "rede mit nimbus über die pause" ,CHOICE-INVESTIGATE 97>)>
   <COND (<AND ,PAUSE-KNOWN <NOT ,AGREED>> <CHOICE "main.promise" "Mit Nimbus über ein Versprechen sprechen" "frage nimbus nach versprechen" ,CHOICE-INVESTIGATE 96>)>
   <CHOICE "main.hollow.arch" "Zum Flüsterbogen" "westen" ,CHOICE-RETURN 80>)
  (<EQUAL? ,HERE ,BROADCAST>
   <COND (<AND ,CARD-APPROVED <NOT ,PUBLISHED>> <CHOICE "main.publish" "Die Karte in den Sendeschlitz stecken" "steck die karte in den schlitz" ,CHOICE-INVESTIGATE 99>)>
   <CHOICE "main.broadcast.post" "Zur Wetterpost" "westen" ,CHOICE-RETURN 80>)>>

<ROUTINE SUGGEST-ACTIONS () <PW-MAIN-CHOICES> <PW-ROUNDS-CHOICES>>

;"Book state."

<GLOBAL SCORE-MAX 80>
<GLOBAL RANKINGS
    <LTABLE "Schönwetterfreund"
         "Regenbeobachter"
         "Wolkenflüsterer"
         "Sturmlehrling"
         "Wetterbüro-Prognostiker">>

<GLOBAL HINT-STAGE 0>
<GLOBAL HINT-LEVEL 0>
<GLOBAL WIND-KNOWN <>>
<GLOBAL GUTTER-READY <>>
<GLOBAL REPORT-SOFT <>>
<GLOBAL REPORT-READ <>>
<GLOBAL LISTENED <>>
<GLOBAL APOLOGY <>>
<GLOBAL PAUSE-KNOWN <>>
<GLOBAL AGREED <>>
<GLOBAL CARD-WRITTEN <>>
<GLOBAL CARD-APPROVED <>>
<GLOBAL PUBLISHED <>>

;"A mechanical rinse under the laundry. The water goes on without the player."
<GLOBAL PW-RINSE-IN-TRANSIT <>>
<GLOBAL PW-RINSE-ARRIVED <>>

<ROUTINE V-PW-STAND-ON ()
 <TELL "Du bleibst, wo du bist." CR> <RTRUE>>

<ROUTINE PW-RINSE-LANDING-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Eine gestreifte Spülmatte liegt quer über einem Riss zwischen den Ziegeln.">
        <COND (<IN? ,PW-CORNER-TILE ,PW-RINSE-MAT> <TELL " Der Ziegel hält die Ecke der Matte flach.">)
              (T <TELL " Ihre lose Ecke rollt sich wie ein Hundeohr auf.">)>
        <TELL " Die Treppe führt hinauf zur Wäscherei; der trockene Laufsteg führt nach Westen zum Ärmelsteg, die Auffangschale liegt im Norden." CR>
        <COND (,PW-RINSE-IN-TRANSIT <TELL "Die nasse Spur wandert den Riss hinunter." CR>)
              (,PW-RINSE-ARRIVED <TELL "Jetzt sind nur noch die äußeren Quasten nass." CR>)>)>>

<ROUTINE PW-SPAN-WALK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Alte Leinen hängen hier so tief, dass sie deine Ohren streifen. Darunter ist ein schräger Ärmeldraht gespannt, der sich nach Norden zur Schale senkt. Der Spülabsatz liegt im Osten." CR>)>>

<ROUTINE PW-RINSE-TRAY-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Eine flache Spülschale steht unter dem Draht. Auf ihrem Boden liegt ein besticktes Leinenetikett; jeder erhabene Buchstabe fängt etwas Licht ein. Der trockene Steg liegt im Westen. Im Süden siehst du die Ränder der gestreiften Matte." CR>
        <COND (,PW-RINSE-ARRIVED <TELL "Das Etikett ist jetzt vom Wasser dunkel." CR>)>)>>

<ROUTINE I-PW-RINSE-BEAD ()
 <DISABLE <INT I-PW-RINSE-BEAD>>
 <SETG PW-RINSE-IN-TRANSIT <>>
 <SETG PW-RINSE-ARRIVED T>
 <COND (<EQUAL? ,HERE ,PW-RINSE-TRAY>
        <TELL CR "Tipp! Das Spülwasser landet in der zweiten Schale. Nasse Buchstaben erscheinen auf dem Leinenetikett." CR> <RTRUE>)
       (<EQUAL? ,HERE ,PW-SPAN-WALK>
        <TELL CR "Der Ärmeldraht gibt einen winzigen Ton von sich, als der letzte Tropfen loslässt." CR> <RTRUE>)>
 <RFALSE>>

<ROUTINE PW-RINSE-MAT-F ()
 <COND (<EQUAL? ,PRSI ,PW-RINSE-MAT>
        <COND (<VERB? PUT-UNDER>
               <COND (<EQUAL? ,PRSO ,PW-CORNER-TILE>
                      <MOVE ,PW-CORNER-TILE ,PW-MAT-UNDERSIDE>
                      <FSET ,PW-CORNER-TILE ,INVISIBLE>
                      <TELL "Du schiebst den Ziegel unter die lose Ecke. Etwas Hartes unter der Matte ist nicht dasselbe wie ein Gewicht darauf." CR>)
                     (T <TELL "Etwas Weicheres würde darunter nass bleiben. Du behältst es." CR>)>
               <RTRUE>)
              (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSO ,PW-CORNER-TILE> <HELD? ,PW-CORNER-TILE>>
               <MOVE ,PW-CORNER-TILE ,PW-RINSE-MAT>
               <TELL "Du setzt die Kerbe des Ziegels über den Saum. Die eingerollte Ecke liegt flach." CR>
               <RTRUE>)>
        <RFALSE>)
       (<VERB? EXAMINE>
        <THIS-IS-IT ,PW-RINSE-MAT>
        <TELL "Es ist eine Fußmatte, die etwas leistet. Die Streifen sind genähte Täler und führen ausgepresstes Wasser in eine Kupferrinne.">
        <COND (<IN? ,PW-CORNER-TILE ,PW-RINSE-MAT> <TELL " Der eingekerbte Ziegel hält die lose Ecke flach.">)
              (T <TELL " Eine Ecke rollt sich aus der Rinne. Ihre Unterseite klickt hart, als du daraufdrückst.">)>
        <CRLF> <RTRUE>)
       (<VERB? LOOK-ON>
        <COND (<IN? ,PW-CORNER-TILE ,PW-RINSE-MAT>
               <TELL "Der Eckziegel hält die Ecke unten" ,PERIOD> <RTRUE>)>
        <RFALSE>)
       (<VERB? LOOK-UNDER SEARCH>
        <COND (<FIRST? ,PW-RINSE-MAT>
               <TELL "Auf der Matte liegt etwas. Hebe zuerst die Last herunter, wenn du die ganze Unterseite sehen möchtest." CR>)
              (<IN? ,PW-CORNER-TILE ,PW-MAT-UNDERSIDE>
               <FCLEAR ,PW-CORNER-TILE ,INVISIBLE>
               <MOVE ,PW-CORNER-TILE ,HERE>
               <THIS-IS-IT ,PW-CORNER-TILE>
               <TELL "Du hebst eine Ecke an. Ein eingekerbter Ziegel fällt heraus; er hat ein helles Quadrat in der nassen Wolle hinterlassen. Darunter führt eine Kupferrinne zur Schale." CR>)
              (T <TELL "Die Unterseite ist gerippt, mit einem hellen Quadrat dort, wo etwas Hartes lag." CR>)>
        <RTRUE>)
       (<VERB? CROSS PW-STAND-ON>
        <COND (,PW-RINSE-IN-TRANSIT
               <TELL "Das Wasser ist bereits unterwegs. Es macht keinen Unterschied, wie oft du hier auftrittst." CR>)
              (,PW-RINSE-ARRIVED
               <TELL "Die ausgewrungene Wolle quietscht leise und trocken." CR>)
              (<NOT <IN? ,PW-CORNER-TILE ,PW-RINSE-MAT>>
               <TELL "Die lose Ecke rollt zu deinem Fuß. Du trittst zurück. Der Saum hat eine Kerbe, als gehöre dort ein Gewicht hin." CR>)
              (<VERB? PW-STAND-ON>
               <TELL "Ein Streifen wird unter deinem Fuß dunkel. Das Wasser kann nirgendwohin, solange du nicht über die ganze Matte gehst, statt nur auf den Rand zu treten." CR>)
              (T
               <SETG PW-RINSE-IN-TRANSIT T>
               <ENABLE <QUEUE I-PW-RINSE-BEAD 4>>
               <TELL "Du gehst über die Spülmatte. Jeder Streifen senkt sich nacheinander und schickt einen Tropfen durch die Rinne zur zweiten Spülschale." CR>)>
        <RTRUE>)
       (<VERB? TAKE> <TELL "Das andere Ende ist an die Treppe genäht, wo nasse Füße sonst ausrutschen würden." CR> <RTRUE>)>>

<ROUTINE PW-CORNER-TILE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "An einer Kante ist eine Kerbe für eine dicke Naht, ohne die Wolle einzuklemmen. Auf der Matte würde ein Ziegel dieser Größe die Ecke flach halten." CR> <RTRUE>)
       (<VERB? RUB> <TELL "Die Mitte ist kalt, aber der Rand bewahrt noch ein wenig Wärme aus der Wäscherei." CR> <RTRUE>)>>

<ROUTINE PW-SLEEVE-WIRE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Das Spülwasser steigt aus der Ziegelrinne auf den Draht, läuft nach Norden und lässt an der letzten Biegung los." CR> <RTRUE>)
       (<VERB? RUB LISTEN>
        <COND (,PW-RINSE-IN-TRANSIT <TELL "Ein feines Zittern läuft am Draht entlang. Das Wasser ist nah." CR>)
              (T <TELL "Der Draht ist still. Ein einzelner Tropfen würde genügen, um ihn klingen zu lassen." CR>)>
        <RTRUE>)>>

<ROUTINE PW-SECOND-TRAY-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (,PW-RINSE-ARRIVED <TELL "Ein klarer Tropfen hat sich an der Stickerei des Etiketts verteilt und färbt die Buchstaben von unten nach oben dunkel." CR>)
              (T <TELL "Die Schale ist trocken. Ihr breiter Rand lässt Wasser Platz, sich zu verteilen, ohne das Tuch zu überfluten." CR>)>
        <RTRUE>)
       (<VERB? LISTEN> <TELL "Du hältst dein Ohr an das kalte Blech. Ab und zu hörst du über dir Wäscheklammern klicken." CR> <RTRUE>)>>

<ROUTINE PW-LINEN-TAG-F ()
 <COND (<VERB? EXAMINE READ>
        <COND (,PW-RINSE-ARRIVED
               <TELL "Jetzt sind alle Worte dunkel: ERSTES WASSER FÜR DAS TUCH. ZWEITES WASSER FÜR DIE WURZELN. Jemand hat einen kleinen Pfeil von WURZELN zum Regengarten gestickt. Die Wäscherei hat nicht immer alles Wasser weggeworfen." CR>)
              (T <TELL "Im trockenen Faden kannst du nur ERSTES WASSER und einen Pfeil lesen. Der Rest ist weiß auf weiß gestickt." CR>)>
        <RTRUE>)
       (<VERB? RUB> <TELL "Unter einer Fingerspitze fühlst du zwei Reihen kurzer Stiche." CR> <RTRUE>)>>

;"The departing carriage is absent at both stops until it docks."
<GLOBAL PW-SHADE-DESTINATION <>>
<GLOBAL PW-SHADE-EAST T>
<GLOBAL PW-SHADE-OVER-CENTER <>>

<ROUTINE PW-SHADE-BOARD ()
 <COND (<IN? ,PW-SHADE-BODY ,HERE> <RETURN ,PW-SHADE-CABIN>)
       (,PW-SHADE-DESTINATION <TELL "Die Leine zittert. Der Schattenwagen ist noch zwischen den Haltestellen." CR> <RFALSE>)
       (T <TELL "Der Schattenwagen ist nicht hier. Folge den Brettern zu Fuß; die Leine führt nach: " D <LOC ,PW-SHADE-BODY> ,PERIOD> <RFALSE>)>>

<ROUTINE PW-SHADE-EXIT ()
 <COND (,PW-SHADE-DESTINATION
        <TELL "Unter deinen Füßen ist nur Luft. Warte, bis die Räder stillstehen, bevor du aussteigst." CR> <RFALSE>)
       (T <RETURN <LOC ,PW-SHADE-BODY>>)>>

<ROUTINE PW-SHADE-DOCK (ROOM)
 <MOVE ,PW-SHADE-BODY .ROOM>
 <SETG PW-SHADE-DESTINATION <>>
 <SETG PW-SHADE-OVER-CENTER <>>
 <COND (<EQUAL? .ROOM ,PW-HALFWAY-BRACKET>
        <COND (<EQUAL? ,HERE ,PW-SHADE-CABIN ,PW-HALFWAY-BRACKET>
               <TELL CR "Die Filzbacken fangen die Räder mit einem leisen Wumm. Die kleine Zwischenplattform liegt daneben." CR> <RTRUE>)>)
       (<EQUAL? .ROOM ,PW-BELL-DOCK>
        <COND (<EQUAL? ,HERE ,PW-SHADE-CABIN ,PW-BELL-DOCK>
               <TELL CR "Tinng. Das vordere Rad küsst die Glocke, und der Schattenwagen kommt neben den östlichen Brettern zur Ruhe." CR> <RTRUE>)>)
       (<EQUAL? ,HERE ,PW-SHADE-CABIN ,PW-SPOOL-DOCK>
        <TELL CR "Die Holzspule klopft einmal, und die Bretter der westlichen Station gleiten unter deine Füße." CR> <RTRUE>)>
 <RFALSE>>

<ROUTINE I-PW-SHADE-CENTER ()
 <DISABLE <INT I-PW-SHADE-CENTER>>
 <COND (<NOT <FSET? ,PW-CANVAS-SAIL ,OPENBIT>> <RETURN <PW-SHADE-DOCK ,PW-HALFWAY-BRACKET>>)>
 <SETG PW-SHADE-OVER-CENTER T>
 <ENABLE <QUEUE I-PW-SHADE-ARRIVAL 4>>
 <COND (<EQUAL? ,HERE ,PW-SHADE-CABIN>
        <TELL CR "Der Schattenwagen schaukelt einmal über der mittleren Halterung. Unter dir gleiten die Schornsteine in einer Reihe vorbei." CR>
        <COND (,PW-SHADE-EAST
               <TELL "„Wenn dir ein Knopf herunterfällt, ruf“, kommt Tansys Stimme von unten. „Nach dem Abendessen nähe ich keine Dächer mehr an.“" CR>)
              (T <TELL "Von unten ruft Tansy: „Wenn eine Elster auf dem Geländer sitzt, muss sie wie alle anderen eine Fahrkarte kaufen.“" CR>)>
        <RTRUE>)
       (<EQUAL? ,HERE ,PW-SHADOW-WALK>
        <TELL CR "Ein Schattenstreifen gleitet über die hellen Ziegel und lässt sie wieder in der Sonne zurück." CR> <RTRUE>)
       (<EQUAL? ,HERE ,PW-STITCH-ROOM>
        <TELL CR "Der Faden zittert, als der Schattenwagen darüber vorbeifährt. Tansy legt zwei Finger auf ihre Nadel, damit sie nicht herunterrollt." CR> <RTRUE>)>
 <RFALSE>>

<ROUTINE I-PW-SHADE-ARRIVAL ()
 <DISABLE <INT I-PW-SHADE-ARRIVAL>>
 <PW-SHADE-DOCK ,PW-SHADE-DESTINATION>>

<ROUTINE PW-SHADE-CABIN-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Unter einem gespannten Dach verläuft eine flache Bank; durch deinen Mantel fühlt sich das Holz warm an. Die graue Startschnur hängt neben einem wendbaren Segeltuchsegel. Ein Schlitz im Sitz zeigt gerade nach unten.">
        <COND (,PW-SHADE-DESTINATION
               <TELL " Die Seile summen. Du kannst erst aussteigen, wenn die Räder stehen.">)
              (T <TELL " Der Schattenwagen steht hier: " D <LOC ,PW-SHADE-BODY> ". Du kannst auf die Plattform aussteigen.">)>
        <CRLF>)>>

<ROUTINE PW-SHADE-DESC (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<IN? ,PW-SHADE-BODY ,PW-HALFWAY-BRACKET>
               <TELL "Der Schattenwagen lehnt in den Filzbacken. Seine Bank ist auf Höhe der kleinen Plattform." CR>)
              (<IN? ,PW-SHADE-BODY ,PW-BELL-DOCK>
               <TELL "Der Schattenwagen steht neben der Glocke, ein Rad nah genug, um die helle Stelle an ihrem Rand zu verdecken." CR>)
              (T <TELL "Der Schattenwagen liegt bündig an der Station; seine Bank ist mit einem Schritt erreichbar." CR>)>
        <RTRUE>)>>

<ROUTINE PW-SHADE-BODY-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Das Dach auf Rädern beschattet eine Bank, die tief genug für ein müdes Kind ist. Die nahe Kante liegt bündig an den Brettern, damit du ohne Sprung einsteigen kannst." CR> <RTRUE>)
       (<VERB? BOARD THROUGH>
        <GOTO ,PW-SHADE-CABIN> <RTRUE>)
       (<VERB? TAKE> <TELL "Die Räder halten ihn an der oberen Schiene, auch während er fährt." CR> <RTRUE>)>>

<ROUTINE PW-HEM-FLAG-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "Die graue Fahne schlägt, als würde sie gleich zerreißen. Ihre beiden losen Enden zeigen tatsächlich in verschiedene Richtungen: eines über die Station, das andere unter den Dachsaum." CR> <RTRUE>)
       (<VERB? RUB TOUCH>
        <TELL "Ein Ende ist kälter. Die untere Luft kommt aus dem Schatten unter dem Dach, nicht von den sonnigen Ziegeln." CR> <RTRUE>)>>

<ROUTINE PW-BRAKE-SPOOL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Leine läuft einmal um die Spule, bevor sie über das Dach zurückführt. Sie ist keine Winde: Ihr breiter Rand hält den Draht am Ende davon ab, abzuspringen." CR> <RTRUE>)
       (<VERB? RUB>
        <TELL "Die breiteste Rille ist blank wie ein Handlauf. Die beiden Wickelrillen sind trocken und rau." CR> <RTRUE>)
       (<VERB? SPIN TURN>
        <TELL "Die Station hält die Spule fest. Nur der fahrende Wagen kann genug Draht ziehen, um sie zu drehen." CR> <RTRUE>)>>

<ROUTINE PW-TANSY-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Tansy zählt die Löcher mit dem Daumen, nie mit der Nadel. Der Wind zog das Segel einmal aus den Händen eines Kindes, bevor sie die dicke rote Linie darübernähte." CR> <RTRUE>)
       (<VERB? TELL>
        <COND (,PW-LINING-PENDING
               <TELL "Tansy schüttelt den Kopf, ohne von der Nadel aufzusehen. „Schließ den Boden nicht, um die Wärme zu halten. Feuchter Stoff muss seine Nässe loswerden können.“" CR>)
              (,PW-LINING-DRY
               <TELL "Tansy beißt einen kurzen Faden durch. „Der Stoff ist getrocknet, ohne sich zu verziehen. Gut. Ich muss das Segel nicht verkleinern, damit es passt.“" CR>)
              (,PW-LINING-STICKY
               <TELL "Tansy schüttelt das Schnittmuster aus Papier aus. „Zwei nasse Falten kleben noch zusammen. Das Segel behält seine Form, wenn die Luft entweichen kann, nicht wenn du fester ziehst.“" CR>)
              (,PW-SHADE-DESTINATION
               <TELL "Tansy neigt den Kopf zur Leine, ohne die Nadel zu heben. „Hörst du das? Solange der Draht klingt, bewegt sich der Sitz noch.“" CR>)
              (<IN? ,PW-SHADE-BODY ,PW-HALFWAY-BRACKET>
               <TELL "„Die Zwischenstation ist zum Umentscheiden da“, sagt Tansy. Sie zieht einen Stich fest. „Nicht alle wollen ganz hinüber, nur weil der Wind es tut.“" CR>)
              (T <TELL "„Ich habe das Segel wendbar gemacht“, sagt Tansy. Sie prüft den Faden zwischen zwei Fingern. „Du darfst wählen, auf welchen Wind du hörst.“" CR>)>
        <RTRUE>)
       (<VERB? LISTEN> <TELL "Ihr Fingerhut tickt dreimal gegen die Bank. Das vierte Geräusch ist der Faden, der hindurchgleitet." CR> <RTRUE>)>>

<ROUTINE PW-PATTERN-CUSHION-F ()
 <COND (<VERB? EXAMINE READ> <TELL "Der rote Stich markiert die Zwischenstation. Ein grauer Faden führt darüber hinaus zu beiden Stationen. Eine Lücke zeigt, wo jemand unterwegs anhalten und das Segel schließen musste." CR> <RTRUE>)
       (<VERB? RUB TOUCH> <TELL "Du kannst den Stichen folgen, ohne hinzusehen. Der rote Halt ist der einzige Knoten, der dick genug ist, um ihn durch einen Fäustling zu spüren." CR> <RTRUE>)>>

<ROUTINE PW-SHADOW-RAIL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Kerben auf dem oberen Geländer liegen unter den Haltestellen. Weiter oben senkt sich die Leine an den Filzbacken. Zu Fuß über die Bretter ist es langsamer, aber du brauchst keinen Wind." CR> <RTRUE>)
       (<VERB? LISTEN>
        <COND (,PW-SHADE-DESTINATION <TELL "Der hängende Draht ist ein wenig lauter als der Wind." CR>)
              (T <TELL "Über dir bewegt sich nichts. Hinter den Ziegeln hörst du jemanden mit einem Fingerhut klopfen." CR>)>
        <RTRUE>)>>

<ROUTINE PW-DOCK-BELL-F ()
 <COND (<VERB? EXAMINE> <TELL "Es gibt keinen Klöppel. Das vorbeifahrende Rad hinterlässt hoch am linken Rand eine glänzende Stelle, wo es einmal gegen die Glocke tippt." CR> <RTRUE>)
       (<VERB? RING PUSH> <TELL "Du gibst der Glocke einen Stoß. Sie schwingt nur. Ein Rad auf der Schiene würde die blanke Stelle treffen." CR> <RTRUE>)
       (<VERB? LISTEN> <TELL "Ein Geräusch aus der Stadt kommt am breiten Ende hinein und klingt beim Herauskommen kleiner." CR> <RTRUE>)>>

<ROUTINE PW-FELT-JAWS-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Filz bremst die Räder, ohne Dellen zu hinterlassen. Ein volles Segel zieht den Wagen daran vorbei; bei gefaltetem Segel kommen die Räder in der Senke zur Ruhe." CR> <RTRUE>)
       (<VERB? RUB TOUCH>
        <COND (<IN? ,PW-SHADE-BODY ,PW-HALFWAY-BRACKET>
               <TELL "Der Filz ist dort warm, wo er die Räder berührt hat." CR>)
              (T <TELL "Der Filz federt unter deinem Daumen zurück. Die Backen sind leer." CR>)>
        <RTRUE>)>>

<ROUTINE PW-CANVAS-SAIL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die beiden Seiten fangen die zwei verschiedenen Luftzüge am Dach ein. Die rote Naht zeigt ">
        <COND (,PW-SHADE-EAST <TELL "nach Osten zur Glockenstation.">) (T <TELL "nach Westen zur Spulenstation.">)>
        <COND (<FSET? ,PW-CANVAS-SAIL ,OPENBIT> <TELL " Das Segeltuch ist ausgebreitet.">)
              (T <TELL " Das Segeltuch ist gefaltet, damit der Wind daran vorbeigeht.">)>
        <CRLF> <RTRUE>)
       (<VERB? SPIN TURN>
        <COND (,PW-SHADE-DESTINATION <TELL "Das Segel zieht gegen die Schiene. Du kannst es falten, aber nicht wenden, solange sich die Räder bewegen." CR>)
              (T <SETG PW-SHADE-EAST <NOT ,PW-SHADE-EAST>>
                 <TELL "Du wendest das Segeltuch. Die rote Naht zeigt ">
                 <COND (,PW-SHADE-EAST <TELL "jetzt nach Osten." CR>) (T <TELL "jetzt nach Westen." CR>)>)>
        <RTRUE>)
       (<VERB? OPEN>
        <COND (<FSET? ,PW-CANVAS-SAIL ,OPENBIT> <TELL "Das Segel ist bereits ausgebreitet." CR>)
              (T <FSET ,PW-CANVAS-SAIL ,OPENBIT> <TELL "Das Segeltuch öffnet sich mit einem Geräusch wie ein ausgeschütteltes Bettlaken." CR>)>
        <RTRUE>)
       (<VERB? CLOSE>
        <COND (<NOT <FSET? ,PW-CANVAS-SAIL ,OPENBIT>> <TELL "Das Segel ist bereits gefaltet." CR>)
              (T <FCLEAR ,PW-CANVAS-SAIL ,OPENBIT>
                 <TELL "Du faltest das Segeltuch. Der Luftzug gleitet daran ab.">
                 <COND (,PW-SHADE-OVER-CENTER <TELL " Die mittlere Halterung liegt bereits hinter dir.">)>
                 <CRLF>)>
        <RTRUE>)>>

<ROUTINE PW-SHADE-START ()
 <COND (,PW-SHADE-DESTINATION <TELL "Die Bremse ist bereits gelöst. Die Räder bewegen sich." CR>)
       (<NOT <FSET? ,PW-CANVAS-SAIL ,OPENBIT>> <TELL "Die Räder lösen sich, bewegen sich aber nicht. Das gefaltete Segeltuch lässt beide Luftzüge vorbei." CR>)
       (<OR <AND ,PW-SHADE-EAST <IN? ,PW-SHADE-BODY ,PW-BELL-DOCK>>
            <AND <NOT ,PW-SHADE-EAST> <IN? ,PW-SHADE-BODY ,PW-SPOOL-DOCK>>>
        <TELL "Der Schattenwagen drückt gegen seinen Endanschlag. Das Segel zeigt nach außen, nicht entlang der Leine." CR>)
       (T <COND (,PW-SHADE-EAST <SETG PW-SHADE-DESTINATION ,PW-BELL-DOCK>)
                (T <SETG PW-SHADE-DESTINATION ,PW-SPOOL-DOCK>)>
          <REMOVE ,PW-SHADE-BODY>
          <COND (<EQUAL? ,HERE ,PW-SHADE-CABIN>
                 <TELL "Die Bremse hebt sich. Das Segel bläht sich, die Leine summt, und die Station gleitet davon." CR>)
                (T <TELL "Der Pflock hebt die Bremse des leeren Schattenwagens. Der Sitz fährt ohne dich los; im Segeltuch bleibt eine kleine Mulde." CR>)>
          <ENABLE <QUEUE I-PW-SHADE-CENTER 4>>)>
 <RTRUE>>

<ROUTINE PW-SHADE-RELEASE-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Zug löst die Bremse des Schattenwagens. Die Schnur kann keinen Wind erzeugen; sie lässt die Räder nur fahren, wenn Wind da ist." CR> <RTRUE>)
       (<VERB? MOVE PUSH> <PW-SHADE-START>)>>

<ROUTINE PW-BRAKE-PEG-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Der Pflock löst die Wagenbremse von der Station aus. Jemand hat eine Hand daneben gezeichnet, keine fahrende Person: Du kannst den Schattenwagen leer hinüberschicken." CR> <RTRUE>)
       (<VERB? MOVE PUSH>
        <COND (<IN? ,PW-SHADE-BODY ,PW-SPOOL-DOCK> <PW-SHADE-START>)
              (T <TELL "Der Pflock hebt sich nutzlos. Er kann keine Bremse lösen, die nicht in Reichweite ist." CR> <RTRUE>)>)>>

<ROUTINE PW-SEAT-SLIT-F ()
 <COND (<VERB? EXAMINE LOOK-THROUGH LOOK-INSIDE>
        <COND (,PW-SHADE-OVER-CENTER <TELL "Hinter dem Filzanschlag verläuft das Dach in schmalen Streifen unter dir." CR>)
              (,PW-SHADE-DESTINATION <TELL "Zwischen den Sitzleisten siehst du die Filzbacken näherkommen." CR>)
              (T <TELL "Die Kante von " D <LOC ,PW-SHADE-BODY> " steht still unter dem Schlitz." CR>)>
        <RTRUE>)>>

;"A spoken observation can be missed; the devices need no introduction."
<GLOBAL PW-NERI-CUE-STAGED <>>
<GLOBAL PW-NERI-SAW-THIMBLE <>>

<ROUTINE I-PW-NERI-CUE ()
 <DISABLE <INT I-PW-NERI-CUE>>
 <COND (<NOT <IN? ,PW-NERI ,PW-GLOVE-BENCH>> <RFALSE>)
       (<IN? ,PW-WORK-THIMBLE ,PW-CHIMNEY-WIRE>
        <COND (<EQUAL? ,HERE ,PW-LISTEN-POCKET ,PW-GLOVE-BENCH>
               <TELL CR "„So ist es besser“, sagt Neri, gerade leise genug, um es nicht zu stören." CR> <RTRUE>)>
        <RFALSE>)
       (<EQUAL? ,HERE ,PW-LISTEN-POCKET ,PW-GLOVE-BENCH>
        <TELL CR "Neri zieht ihren Faden kurz. „Es soll nicht schreien. Jemand hat das kleine blaue Ding aus seiner Kerbe genommen.“" CR> <RTRUE>)
       (<EQUAL? ,HERE ,PW-THUMB-LADDER>
        <TELL CR "„Wenn du zurückkommst“, ruft Neri von der Bank, „bring deine Ohren mit. Und wenn du einen kleinen blauen Becher mit einer Kerbe findest, bring ihn auch mit.“" CR> <RTRUE>)>
 <RFALSE>>

<ROUTINE PW-NERI-F ()
 <COND (<AND <VERB? SHOW GIVE> <EQUAL? ,PRSI ,PW-NERI>>
        <COND (<NOT <EQUAL? ,PRSO ,PW-WORK-THIMBLE>>
               <TELL "Neri blickt über ihre Brille. „Das gehört dir. Meiner ist blau und hat am Rand eine Kerbe, die ich zu tief gefeilt habe.“" CR>)
              (<NOT <HELD? ,PRSO>>
               <TELL "„Bring ihn her, damit ich den Rand sehen kann.“" CR>)
              (<VERB? SHOW>
               <SETG PW-NERI-SAW-THIMBLE T>
               <TELL "Neri dreht deine Hand ins Licht, ohne den Fingerhut zu nehmen. „Ich habe ganz durch den Rand gefeilt. Die Lücke lässt genug Platz für ein Flüstern auf unserem Kamindraht.“" CR>)
              (T
               <SETG PW-NERI-SAW-THIMBLE T>
               <MOVE ,PW-WORK-THIMBLE ,PW-THUMB-CUP>
               <TELL "Neri rollt den Fingerhut in ihre Daumenmulde und legt ihn an den Rand der Bank. „Den habe ich vermisst. Aber hier drin nützt er niemandem. Nimm ihn wieder mit, wenn du hören willst, was der Kamin zu sagen hat.“" CR>)>
        <RTRUE>)
       (<VERB? TELL>
        <COND (<IN? ,PW-WORK-THIMBLE ,PW-CHIMNEY-WIRE>
               <TELL "Neri lächelt, ohne aufzusehen. „Das ist die richtige Größe für ein Flüstern. Alles Größere weckt Leute, die gar nichts hören wollten.“" CR>)
              (,PW-NERI-SAW-THIMBLE
               <TELL "„Die Kerbe zur Wand“, sagt Neri. Mit einem Daumen hält sie eine Naht offen. „Nichts sollte sich ganz schließen, wenn jemand vielleicht hindurch sprechen muss.“" CR>)
              (T <TELL "„Manche bitten um eine Minute Ruhe“, sagt Neri und streicht einen losen Stich glatt. „Das ist etwas anderes, als alle zum Schweigen zu bringen.“" CR>)>
        <RTRUE>)
       (<VERB? EXAMINE LISTEN>
        <TELL "Neri versieht Handschuhe mit neuen Daumen, aber nie mit neuen Fingern. Die Finger, sagt sie, erinnern sich an das Wetter, um das sie herum gewachsen sind." CR> <RTRUE>)>>

<ROUTINE PW-CROOKED-TUBE-F ()
 <COND (<VERB? EXAMINE>
        <COND (<NOT ,PW-NERI-CUE-STAGED>
               <SETG PW-NERI-CUE-STAGED T>
               <ENABLE <QUEUE I-PW-NERI-CUE 4>>)>
        <TELL "Der Lautsprecher ist für ein kleines Ohr gemacht. Seine Öffnung zeigt zu den Schlafenden, nicht zurück zu der Person, die die Kaminkappe dreht. Du kannst zuhören, ohne zu sprechen." CR> <RTRUE>)
       (<VERB? LISTEN>
        <COND (<IN? ,PW-WORK-THIMBLE ,PW-CHIMNEY-WIRE>
               <TELL "Das Summen hat sich in eine leise Lücke im Wind gelegt. Hinter dem Wollvorhang fragt ein Kind: „Bleibst du bitte, bis ich eingeschlafen bin?“ Ein Stuhl rückt scharrend näher." CR>)
              (T <TELL "Ein schrilles Surren des Drahts übertönt alles andere. Du kannst die Unterkunft hören, aber nicht, was dort gesagt wird." CR>)>
        <RTRUE>)>>

<ROUTINE PW-CHIMNEY-WIRE-F ()
 <COND (<AND <EQUAL? ,PRSI ,PW-CHIMNEY-WIRE> <VERB? PUT PUT-ON>>
        <COND (<AND <EQUAL? ,PRSO ,PW-WORK-THIMBLE> <HELD? ,PRSO>>
               <MOVE ,PW-WORK-THIMBLE ,PW-CHIMNEY-WIRE>
               <TELL "Die Kerbe des Fingerhuts fasst beide Zinken, ohne das Rohr zu verstopfen. Du spürst an den Fingerspitzen, wie der Draht aufhört zu klappern." CR>)
              (T <TELL "Das würde entweder abfallen oder die ganze Öffnung verschließen. Die Gabel braucht einen sehr kleinen Rand mit einer Kerbe." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE RUB LISTEN>
        <COND (<IN? ,PW-WORK-THIMBLE ,PW-CHIMNEY-WIRE>
               <TELL "Die Kerbe sitzt über beiden Zinken. Sie lässt einen Spalt frei, gerade so breit wie der Fingernagel eines Kindes." CR>)
              (T <TELL "Die beiden Zinken sind an den Enden glatt abgenutzt. Sie sollten etwas berühren, das gerade groß genug ist, um ihr Zusammenklappern zu verhindern." CR>)>
        <RTRUE>)>>

<ROUTINE PW-FELT-SEAM-F ()
 <COND (<VERB? EXAMINE>
        <COND (<FSET? ,PW-WORK-THIMBLE ,INVISIBLE>
               <TELL "Ein kleiner runder Knubbel verzieht die Naht. Wäre die Naht richtig glatt gezogen, hätte man ihn nicht gesehen." CR>)
              (T <TELL "Die leere Naht hat die Form eines Daumens in einem Fäustling." CR>)> <RTRUE>)
       (<VERB? SEARCH LOOK-UNDER PULL MOVE>
        <COND (<FSET? ,PW-WORK-THIMBLE ,INVISIBLE>
               <FCLEAR ,PW-WORK-THIMBLE ,INVISIBLE>
               <TELL "Der blaue Fingerhut rollt ins Licht. Jemand hat ihn vermisst, während genau diese Naht geflickt wurde." CR>)
              (T <TELL "Du drehst die Naht um; die Falte innen ist leer." CR>)>
        <RTRUE>)>>

<ROUTINE PW-WORK-THIMBLE-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "Der Rand ist an einer Stelle gefeilt. Über der Kerbe ist die blaue Emaille abgenutzt, und innen ist ein flaches N eingeritzt." CR> <RTRUE>)
       (<VERB? RUB> <TELL "Die Emaille ist kalt. Die gefeilte Stelle ist glatt genug, dass kein Faden hängen bleibt." CR> <RTRUE>)>>

<ROUTINE PW-THUMB-RAIL-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "Die Spuren liegen innen am Geländer, wo ein kletterndes Kind sich mit beiden Händen festhalten kann, ohne sich die Daumen aufzuschürfen." CR> <RTRUE>)
       (<VERB? LISTEN> <TELL "Die alte Leiter ächzt nur, wenn du dein Gewicht von ihr nimmst." CR> <RTRUE>)>>

<ROUTINE PW-THUMB-CUP-F ()
 <COND (<VERB? EXAMINE> <TELL "Neri legt Werkzeuge hier ab, wenn ein Kind sie vielleicht ausleihen möchte. Die Schale ist flach genug, um blind darin zu suchen." CR> <RTRUE>)
       (<VERB? RUB> <TELL "Innen fühlt es sich an wie in einem Handschuh: hell und abgenutzt, wo Hände gesucht haben." CR> <RTRUE>)>>

;"The hook is visible before it is reachable. Losing the first opportunity
  leaves the same physical object in one of two reachable catch places."
<GLOBAL PW-KITE-WATCH-STARTED <>>
<GLOBAL PW-KITE-HOOK-IN-GRILLE <>>
<GLOBAL PW-KITE-BOARD-SET <>>

<ROUTINE PW-KITE-LEDGE-F (RARG)
 <COND (<EQUAL? .RARG ,M-ENTER>
        <COND (<NOT ,PW-KITE-WATCH-STARTED>
               <SETG PW-KITE-WATCH-STARTED T>
               <ENABLE <QUEUE I-PW-HOOK-SLIPS 5>>)>
        <RFALSE>)
       (<EQUAL? .RARG ,M-LOOK>
        <TELL "Der Drachenboden liegt im Westen. Bretter führen im Osten um eine Lücke zum niedrigen Geländer. Im Norden sind die Läden, Stufen führen hinunter zu den Sparren.">
        <COND (<IN? ,PW-BRASS-HOOK ,PW-HOOK-RAILING>
               <TELL " Ein Messinghaken blitzt an der Leine, knapp außerhalb deiner Reichweite.">)
              (,PW-KITE-HOOK-IN-GRILLE <TELL " Hinter dem fernen Kaminstegitter bewegt sich ein Messingblitz.">)>
        <CRLF>)>>

<ROUTINE I-PW-HOOK-SLIPS ()
 <DISABLE <INT I-PW-HOOK-SLIPS>>
 <FSET ,PW-HOOK-GLINT ,INVISIBLE>
 <COND (<NOT <IN? ,PW-BRASS-HOOK ,PW-HOOK-RAILING>> <RFALSE>)>
 <MOVE ,PW-BRASS-HOOK ,PW-TIN-FLUTE>
 <SETG PW-KITE-HOOK-IN-GRILLE T>
 <ENABLE <QUEUE I-PW-HOOK-DROPS 4>>
 <COND (<EQUAL? ,HERE ,PW-KITE-LEDGE ,PW-HOOK-RAILING>
        <TELL CR "Der Haken löst sich vom niedrigen Eisenpfosten und gleitet auf der Leine nach Osten zum Kamin." CR> <RTRUE>)
       (<EQUAL? ,HERE ,PW-BREAD-TIN-ROOF>
        <TELL CR "Moss fängt einen Laden auf, bevor er fällt. „Da ist der Haken. Steck nicht gleich den ganzen Arm nach einem kleinen Ding aus.“" CR> <RTRUE>)
       (<EQUAL? ,HERE ,PW-TIN-FLUTE>
        <TELL CR "Ein Messinghaken klappert das Gitter hinauf. Für den Schlitz ist er zu tief hinabgefallen." CR> <RTRUE>)>
 <RFALSE>>

<ROUTINE I-PW-HOOK-DROPS ()
 <DISABLE <INT I-PW-HOOK-DROPS>>
 <SETG PW-KITE-HOOK-IN-GRILLE <>>
 <COND (,PW-KITE-BOARD-SET
        <MOVE ,PW-BRASS-HOOK ,PW-LAMP-SLING>
        <COND (<EQUAL? ,HERE ,PW-CATCH-BENCH>
               <TELL CR "Die Lampenschlinge zuckt einmal. Der Messinghaken ist mit der Spitze zuerst hindurchgekommen, ohne den Stoff zu zerreißen." CR> <RTRUE>)>)
       (T
        <MOVE ,PW-BRASS-HOOK ,PW-BARE-RAFTER>
        <COND (<EQUAL? ,HERE ,PW-RAFTER-RUN>
               <TELL CR "Klick! Der Messinghaken bleibt an einem Nagel im kahlen Sparren hängen." CR> <RTRUE>)>)>
 <RFALSE>>

<ROUTINE PW-BRIDLE-DOWN ()
 <COND (<IN? ,PW-BRASS-HOOK ,PW-ORANGE-BRIDLE> <RETURN ,PW-RAFTER-RUN>)
       (T <TELL "Die Leiter ist hochgeklappt und außer Reichweite. Halte zuerst das orange Zaumzeug offen." CR> <RFALSE>)>>

<ROUTINE PW-BRIDLE-UP ()
 <COND (<IN? ,PW-BRASS-HOOK ,PW-ORANGE-BRIDLE> <RETURN ,PW-KITE-LOFT>)
       (T <TELL "Die zusammengeklappte Leiter reicht nicht bis zu deinen Füßen. Die flachen Stufen im Norden sind immer offen." CR> <RFALSE>)>>

<ROUTINE PW-HOOK-GLINT-F ()
 <COND (<VERB? TAKE RUB REACH>
        <TELL "Du siehst das offene Ende, doch die Lücke liegt selbst außerhalb deiner Fingerspitzen. Am niedrigen Geländer im Osten wärst du nahe genug." CR> <RTRUE>)
       (<VERB? EXAMINE>
        <TELL "Er hat eine breite Rundung und ein schmales Ende. Er ist nirgends festgebunden. Jedes Zucken der Leine schiebt ihn ein Stück weiter hinab." CR> <RTRUE>)>>

<ROUTINE PW-BRASS-HOOK-F ()
 <COND (<VERB? EXAMINE>
        <COND (,PW-KITE-HOOK-IN-GRILLE
               <TELL "Er blitzt unter dem schmalen Schlitz. Von dieser Seite des Gitters kommst du nicht an ihn heran." CR>)
              (T <TELL "Beide Enden sind stumpf. Ein Ende ist breit genug, um zwei Windungen einer Schnur auseinanderzuhalten, wie es das Zaumzeug auf dem Boden braucht." CR>)>
        <RTRUE>)
       (<VERB? RUB>
        <COND (,PW-KITE-HOOK-IN-GRILLE <TELL "Von hier aus kannst du nur das Gitter ertasten." CR>)
              (T <TELL "An der Innenseite der Rundung findest du eine abgenutzte Stelle. Sie hat gegen eine Schnur gedrückt, nicht gegen Stoff." CR>)>
        <RTRUE>)
       (<VERB? TAKE>
        <COND (,PW-KITE-HOOK-IN-GRILLE
               <TELL "Er liegt unter deiner Hand; durch das Gitter würdest du ihn nur weiter wegschieben." CR> <RTRUE>)
              (<IN? ,PW-BRASS-HOOK ,PW-ORANGE-BRIDLE>
               <MOVE ,PW-BRASS-HOOK ,WINNER>
               <TELL "Du löst den Haken. Mit einem Klick kommt er frei; die Leiter klappt unter dem Gestell zusammen." CR> <RTRUE>)
              (<IN? ,PW-BRASS-HOOK ,PW-HOOK-RAILING>
               <MOVE ,PW-BRASS-HOOK ,WINNER>
               <FSET ,PW-BRASS-HOOK ,TOUCHBIT>
               <FSET ,PW-HOOK-GLINT ,INVISIBLE>
               <DISABLE <INT I-PW-HOOK-SLIPS>>
               <TELL "Gerade bevor die Leine wieder zuckt, bekommst du den Finger durch die breite Rundung." CR> <RTRUE>)>)>>

<ROUTINE PW-SNAG-POST-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "Die niedrige Seite des Pfostens ist beinahe blank gerieben. Etwas Kleines würde sich beim nächsten Zug an der Leine davon lösen." CR> <RTRUE>)
       (<VERB? KNOCK>
        <TELL "Das Eisen gibt einen dumpfen Ton von sich. Die Leine antwortet weiter hinten, wo sie auf den Kamin trifft." CR> <RTRUE>)>>

<ROUTINE PW-MOSS-F ()
 <COND (<AND <VERB? SHOW> <EQUAL? ,PRSI ,PW-MOSS> <EQUAL? ,PRSO ,PW-BRASS-HOOK>>
        <TELL "Moss probiert den Haken an einem Laden und gibt ihn gleich zurück. „Dafür ist er zu kräftig. Deine orange Schlaufe auf dem Drachenboden wird weniger dagegen haben.“" CR> <RTRUE>)
       (<VERB? TELL>
        <COND (,PW-KITE-HOOK-IN-GRILLE
               <TELL "„Das Gitter gibt nicht nach.“ Moss legt mit zwei Fingern einen Laden flach. „Wenn er nicht in der Schlinge landet, versuch es mit dem kahlen Sparren.“" CR>)
              (<IN? ,PW-BRASS-HOOK ,PW-ORANGE-BRIDLE>
               <TELL "Moss hört einen Moment auf, Läden auszubalancieren. „Früher brauchte man für die Leiter zwei Leute. Jetzt kann jemand mit einer freien Hand hinaufklettern.“" CR>)
              (T
               <TELL "„Alles, was sich löst, landet irgendwo.“ Moss fängt einen Laden an der Kante. „Hör zuerst hin. Dann kletterst du nicht in die falsche Richtung.“" CR>)>
        <RTRUE>)
       (<VERB? EXAMINE>
        <TELL "Ein Hemdknopf ersetzt eine von Moss’ Schnallen. Hier oben scheint nichts lange seine erste Aufgabe zu behalten." CR> <RTRUE>)>>

<ROUTINE PW-DRYING-SHUTTERS-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Kanten tragen winzige Striche, einen für jedes Mal, wenn ein Laden an ein anderes Fenster versetzt wurde." CR> <RTRUE>)
       (<VERB? LISTEN> <TELL "Klopf. Klopf-klopf. Der kleinste Laden verursacht all die Unterbrechungen." CR> <RTRUE>)>>

<ROUTINE PW-LEANING-BOARD-F ()
 <COND (<VERB? EXAMINE>
        <COND (,PW-KITE-BOARD-SET <TELL "Das Brett trifft nun wie eine kleine Rutsche auf die Leine und zeigt hinunter zur Lampenschlinge." CR>)
              (T <TELL "Das Brett liegt nicht mehr im Weg. Ein loser Gegenstand könnte geradewegs zum kahlen Sparren unter dem Gestell fallen." CR>)>
        <RTRUE>)
       (<VERB? PUSH>
        <COND (,PW-KITE-BOARD-SET <TELL "Das Brett liegt schon quer über der Bahn." CR>)
              (T <SETG PW-KITE-BOARD-SET T> <TELL "Du legst das Brett quer über die Bahn. Alles Kleine, das aus dem Gitter kommt, wird zur Schlinge abgelenkt." CR>)>
        <RTRUE>)
       (<VERB? MOVE>
        <COND (,PW-KITE-BOARD-SET <SETG PW-KITE-BOARD-SET <>>
               <TELL "Du ziehst das Brett zurück. Die offene Bahn führt wieder zu den Sparren." CR>)
              (T <TELL "Das Brett liegt bereits außerhalb der Bahn." CR>)>
        <RTRUE>)>>

<ROUTINE PW-FLUTE-GRILLE-F ()
 <COND (<VERB? LISTEN EXAMINE>
        <COND (,PW-KITE-HOOK-IN-GRILLE <TELL "Ein leises Klopfen unterbricht den Klang des Drahts. Der Messinghaken klappert durch das Gitter." CR>)
              (T <TELL "Der obere Schlitz pfeift nur, wenn die Leine gespannt ist. Darunter fallen lose Dinge dorthin, wo das Kaminrohr endet." CR>)>
        <RTRUE>)>>

<ROUTINE PW-LAMP-SLING-F ()
 <COND (<VERB? SEARCH EXAMINE LOOK-INSIDE>
        <COND (<IN? ,PW-BRASS-HOOK ,PW-LAMP-SLING>
               <TELL "Eine breite Messingrundung drückt sich durch die Falten. Du kannst den Haken aufheben, ohne ein Loch in die Schlinge zu stechen." CR> <RTRUE>)
              (<FIRST? ,PW-LAMP-SLING> <RFALSE>)
              (T <TELL "Die Schlinge hängt offen da, leer wie ein Mantel, der auf seinen Besitzer wartet." CR> <RTRUE>)>)>>

<ROUTINE PW-BARE-RAFTER-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-ON>
        <COND (<IN? ,PW-BRASS-HOOK ,PW-BARE-RAFTER>
               <TELL "Ein kleiner Messinghaken hängt an der härtesten Stelle des Sparrens fest. Weiter kann er nicht fallen." CR> <RTRUE>)
              (<FIRST? ,PW-BARE-RAFTER> <RFALSE>)
              (T <TELL "Ein Nagel ist zur ankommenden Leine hin gebogen, sodass er herabfallende Dinge auffängt, ohne sie zu zerbrechen." CR> <RTRUE>)>)>>

<ROUTINE PW-RACK-LADDER-F ()
 <COND (<VERB? EXAMINE>
        <COND (<IN? ,PW-BRASS-HOOK ,PW-ORANGE-BRIDLE>
               <TELL "Das Seil ist gespannt. Die Sprossen reichen jetzt bis zu den Sparren." CR>)
              (T <TELL "Die Sprossen falten sich wie eine Papierpuppe ineinander. Zum Klettern bräuchtest du beide Hände, aber jemand oder etwas muss das Zaumzeug offen halten." CR>)>
        <RTRUE>)
       (<VERB? CLIMB-FOO CLIMB-UP CLIMB-DOWN>
        <COND (<AND <VERB? CLIMB-UP> <EQUAL? ,HERE ,PW-KITE-LOFT>>
               <TELL "Die Sprossen hängen unter dir, nicht über dir." CR>)
              (<AND <VERB? CLIMB-DOWN> <EQUAL? ,HERE ,PW-RAFTER-RUN>>
               <TELL "Diese Sprossen führen von hier nach oben. Deine Füße stehen bereits auf dem Sparren." CR>)
              (<EQUAL? ,HERE ,PW-KITE-LOFT> <DO-WALK ,P?DOWN>)
              (T <DO-WALK ,P?UP>)>
        <RTRUE>)>>

;"Curl responds to a physical refuge, not commands. Food may be retrieved."
<GLOBAL PW-CURL-PENDING <>>
<GLOBAL PW-CURL-CALM <>>
<GLOBAL PW-CURL-SHADE <>>

<ROUTINE PW-CURL-HOME ()
 <COND (<AND ,GUTTER-READY ,PW-CURL-CALM
             <NOT <IN? ,PW-CURL ,GARDEN>>>
        <MOVE ,PW-CURL ,GARDEN>
        <COND (<EQUAL? ,HERE ,GARDEN>
               <TELL "Zwischen zwei Töpfen erscheint eine graue Rundung. Curl folgt der Seite der neuen Rinne und kann oder will nicht schneller gehen, als ihre Füße sie tragen." CR>)
              (<EQUAL? ,HERE ,PW-BEAN-SCREEN-ROOM>
               <TELL "Curl frisst ein wenig und lässt den Rest liegen. Du siehst gerade noch, wie sie zur niedrigen Seite der Gartentöpfe läuft." CR>)>)>>

<ROUTINE PW-CURL-PREPARED? ()
 <AND ,PW-CURL-SHADE <IN? ,PW-SEED-HUSK ,PW-FEEDING-SAUCER>>>

<ROUTINE PW-CURL-OFFER ()
 <COND (<AND <PW-CURL-PREPARED?> <NOT ,PW-CURL-CALM> <NOT ,PW-CURL-PENDING>>
        <SETG PW-CURL-PENDING T>
        <ENABLE <QUEUE I-PW-CURL-WATCH 4>>)>>

<ROUTINE I-PW-CURL-WATCH ()
 <DISABLE <INT I-PW-CURL-WATCH>>
 <SETG PW-CURL-PENDING <>>
 <COND (<NOT <PW-CURL-PREPARED?>> <RFALSE>)>
 <SETG PW-CURL-CALM T>
 <MOVE ,PW-CURL ,PW-BEAN-SCREEN-ROOM>
 <COND (<EQUAL? ,HERE ,PW-BEAN-SCREEN-ROOM>
        <TELL CR "Eine graue Perle hält am Rand des Untertellers an. Sie entfaltet ein Bein nach dem anderen. Während du deine Füße still hältst, zupft Curl eine Flocke von der Hülse." CR>)>
 <PW-CURL-HOME>
 <RTRUE>>

<ROUTINE PW-BEAN-SCREEN-ROOM-F (RARG)
 <COND (<EQUAL? .RARG ,M-ENTER> <PW-CURL-OFFER> <RFALSE>)>>

<ROUTINE PW-CURL-DESC (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<IN? ,PW-CURL ,GARDEN>
               <TELL "Curl schnuppert unter einem der stärker eingerollten Blätter. Auf der fernen Seite der neuen Rinne hat sie ein kleines Erddach unversehrt gelassen." CR>)
              (<IN? ,PW-CURL ,PW-PAPER-ROOT-DEN>
               <TELL "Ein Paar Fühler ragt aus der Papiernaht. Der Rest von Curl liegt fest unter dem Schutz verborgen." CR>)
              (<IN? ,PW-CURL ,PW-BEAN-SCREEN-ROOM>
               <COND (<IN? ,PW-SEED-HUSK ,PW-FEEDING-SAUCER>
                      <TELL "Curl setzt ihre Vorderfüße auf den angeschlagenen Rand des Untertellers und schiebt einen Fetzen Hülse unter ihre Fühler." CR>)
                     (T <TELL "Curl tastet sich um den angeschlagenen Rand des leeren Untertellers." CR>)>)
              (T <TELL "Die Assel Curl hält zwischen zwei hellen Steinen an und hält einen Hinterfuß noch über dem Kies." CR>)>
        <RTRUE>)>>

<ROUTINE PW-CURL-F ()
 <COND (<AND <VERB? GIVE SHOW> <EQUAL? ,PRSI ,PW-CURL>>
        <COND (<EQUAL? ,PRSO ,PW-SEED-HUSK>
               <TELL "Curls Fühler heben sich und falten sich wieder ein. Sie nimmt nichts zwischen zwei Fingern hervor. Leg die Hülse dort ab, wo der Schutz tief reicht." CR>)
              (T <TELL "Curl hält still, bis du deine Hand zurückziehst. Sie beobachtet den Schatten, nicht den Gegenstand in deiner Hand." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE>
        <COND (<IN? ,PW-CURL ,PW-PAPER-ROOT-DEN>
               <TELL "Sie ist eine Perle, aus der ein Paar Fühler ragt. Die Fühler drehen sich zum Eingang; der Rest von Curl bleibt noch lieber drinnen." CR>)
              (,PW-CURL-CALM
               <TELL "Sie läuft auf mehr Füßen, als du auf einmal zählen kannst. Alle paar Schritte hält sie an und ertastet den Schatten vor sich." CR>)
              (T <TELL "Winzige Platten liegen übereinander. Curl prüft die Luft, indem sie den Teil hebt, den du vielleicht eine Nase nennen würdest." CR>)>
        <RTRUE>)
       (<VERB? TAKE RUB PUSH ATTACK KICK>
        <COND (<IN? ,PW-CURL ,PW-PAPER-ROOT-DEN>
               <TELL "Es gibt keine sichere Art, eine Assel mit den Fingern hervorzulocken. Curl zieht ihre letzten beiden Fühler ein." CR>)
              (T <MOVE ,PW-CURL ,PW-PAPER-ROOT-DEN>
                 <TELL "Dein Schatten streicht über ihren Rücken. Curl rollt sich zur Kugel zusammen und huscht dann unter den Töpfen zum Dach aus der Papiertüte." CR>)>
        <SETG PW-CURL-CALM <>>
        <SETG PW-CURL-PENDING <>>
        <DISABLE <INT I-PW-CURL-WATCH>>
        <RTRUE>)
       (<VERB? TELL LISTEN>
        <TELL "Curl ruft nicht und antwortet nicht. Wenn du ganz still hältst, hörst du, wie sie einen Fuß vom Kies hebt." CR> <RTRUE>)>>

<ROUTINE PW-POTTED-BRICKS-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "Jemand hat fingerdicke Lücken zwischen den Ziegeln gelassen. Der Raum unter den Wurzeln bleibt kühl, und die Kinder können hineinschauen, ohne einen Topf zu verschieben." CR> <RTRUE>)
       (<VERB? PUSH>
        <TELL "Ein Topf könnte kippen, wenn du einen Ziegel verschiebst. Du kannst stattdessen an der Westseite herumgehen." CR> <RTRUE>)>>

<ROUTINE PW-PEBBLE-PATTERNS-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Kiesel sind keine Mauer. Ein graues Tierchen könnte zwischen zwei hellen hindurchgehen, ohne je in die Sonne zu geraten." CR> <RTRUE>)
       (<VERB? TOUCH RUB>
        <TELL "Die sichtbaren Seiten sind warm. Die Ritzen dazwischen sind noch kühl genug, um deinen Fingerknöchel abzukühlen." CR> <RTRUE>)>>

<ROUTINE PW-SEED-SIEVE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die guten Samen sind durch die Löcher gefallen. Übrig sind nur Papier und zerbrochene Hülsen." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-INSIDE>
        <COND (<FSET? ,PW-SEED-HUSK ,INVISIBLE>
               <FCLEAR ,PW-SEED-HUSK ,INVISIBLE>
               <TELL "Eine weiche Samenhülse liegt oben auf den Abfällen. Sie ist schwammig, fast verfault: genau das, was eine Assel vor einem lebenden Blatt fressen würde." CR>)
              (T <TELL "Du findest die Stelle, an der die weiche Hülse lag. Die anderen Reste sind so trocken wie die Zeitung vom letzten Jahr." CR>)>
        <RTRUE>)>>

<ROUTINE PW-SEED-HUSK-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "Eine Seite der Hülse ist grün. Sie zerbröckelt in Flocken, statt zu knacken; du könntest sie jemandem mit ausreichend kleinen Zähnen überlassen." CR> <RTRUE>)
       (<VERB? SMELL>
        <TELL "Die Hülse riecht nach Erde, die ein sehr kleiner Schuh aufgewühlt hat." CR> <RTRUE>)>>

<ROUTINE PW-PAPER-ROOF-F ()
 <COND (<VERB? EXAMINE LOOK-UNDER>
        <TELL "Vorn ist nur weich gefaltetes Papier. Nach hinten dringt Licht allein durch einen asselgroßen Riss." CR> <RTRUE>)
       (<VERB? TAKE MOVE>
        <TELL "Du lässt das Papier über dem Loch. Das Dach ist klein; es wegzunehmen würde trotzdem jemanden obdachlos machen." CR> <RTRUE>)>>

<ROUTINE PW-BEAN-THREAD-F ()
 <COND (<VERB? EXAMINE>
        <COND (,PW-CURL-SHADE <TELL "Der Schirm neigt sich über den Unterteller. Die Schatten der Fäden fallen genau auf das Futter." CR>)
              (T <TELL "Der Schirm ist an die Wand geklappt. Der kleine Unterteller liegt im vollen Licht; dreh das Scharnier, wenn du ihn beschatten möchtest." CR>)>
        <RTRUE>)
       (<VERB? SPIN TURN>
        <SETG PW-CURL-SHADE <NOT ,PW-CURL-SHADE>>
        <COND (,PW-CURL-SHADE
               <TELL "Du ziehst den Schirm herunter, bis er einen Schattenstreifen über den Unterteller legt." CR>
               <PW-CURL-OFFER>)
              (T <TELL "Du klappst den Schirm zurück an die Wand. Der Unterteller liegt wieder in der Sonne." CR>
                 <COND (<IN? ,PW-CURL ,PW-BEAN-SCREEN-ROOM>
                        <MOVE ,PW-CURL ,PW-PAPER-ROOT-DEN>
                        <SETG PW-CURL-CALM <>>
                        <TELL "Curl lässt ihr Essen stehen und zwängt sich durch die Naht des Papierdachs." CR>)>)>
        <RTRUE>)>>

<ROUTINE PW-FEEDING-SAUCER-F ()
 <COND (<AND <EQUAL? ,PRSI ,PW-FEEDING-SAUCER> <VERB? PUT PUT-ON>>
        <COND (<AND <EQUAL? ,PRSO ,PW-SEED-HUSK> <HELD? ,PRSO>>
               <MOVE ,PW-SEED-HUSK ,PW-FEEDING-SAUCER>
               <TELL "Du legst die Hülse genau an den niedrigen Rand, wo man sie erreichen kann, ohne auf den Unterteller zu klettern." CR>
               <COND (<NOT ,PW-CURL-SHADE> <TELL "Sie liegt noch immer in der vollen Sonne." CR>)>
               <PW-CURL-OFFER>)
              (T <TELL "Damit wäre der kleine Unterteller nur ausgefüllt. Mit diesem Hindernis könnte niemand daraus fressen." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE LOOK-ON>
        <COND (<IN? ,PW-SEED-HUSK ,PW-FEEDING-SAUCER>
               <TELL "Die Hülse ruht am Rand des Untertellers. Dort, wo sie das Porzellan berührt, ist sie am weichsten." CR> <RTRUE>)
              (T <TELL "Die flache Seite hat einen angeschlagenen Rand, der eine winzige Eingangsstufe bildet." CR> <RTRUE>)>)>>

<ROUTINE PW-STEPPING-STONE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Ein Ende überbrückt die Erde, ohne sie in die Rinne zu stoßen. Du könntest hinübergehen, ohne auf eine der Wurzeln zu treten." CR> <RTRUE>)
       (<VERB? CROSS>
        <TELL "Du gehst hinüber, ohne die lockere Erde zu verstreuen. Unter dem fernen Ende gibt es genug kleine Zwischenräume, damit ein Käfer denselben Weg nehmen kann." CR> <RTRUE>)>>

;"Two jobs can be left running in the same air, with different needs."
<GLOBAL PW-AIR-BREATHING <>>
<GLOBAL PW-AIR-ROUTE 0>
<GLOBAL PW-DOUGH-PENDING <>>
<GLOBAL PW-DOUGH-RISEN <>>
<GLOBAL PW-DOUGH-SANK <>>
<GLOBAL PW-LINING-PENDING <>>
<GLOBAL PW-LINING-DRY <>>
<GLOBAL PW-LINING-STICKY <>>

<ROUTINE PW-AIR-FOR-DOUGH? ()
 <AND ,PW-AIR-BREATHING <NOT <EQUAL? ,PW-AIR-ROUTE 2>>>>

<ROUTINE PW-AIR-FOR-LINING? ()
 <AND ,PW-AIR-BREATHING <NOT <EQUAL? ,PW-AIR-ROUTE 1>> <FSET? ,PW-HIGH-SHUTTER ,OPENBIT>>>

<ROUTINE I-PW-AIR-TAIL ()
 <DISABLE <INT I-PW-AIR-TAIL>>
 <SETG PW-AIR-BREATHING <>>
 <COND (<EQUAL? ,HERE ,PW-BELLOWS-LANDING ,PW-AIR-DIAL ,PW-COLD-CRAWL>
        <TELL CR "Der letzte Rest warmer Luft löst sich vom Rohr. Die Kälte kehrt auf einmal zurück." CR> <RTRUE>)>
 <RFALSE>>

<ROUTINE I-PW-DOUGH-LIFT ()
 <DISABLE <INT I-PW-DOUGH-LIFT>>
 <SETG PW-DOUGH-PENDING <>>
 <COND (<PW-AIR-FOR-DOUGH?>
        <SETG PW-DOUGH-RISEN T>
        <COND (<EQUAL? ,HERE ,PW-DOUGH-NOOK ,PW-WARM-STEP>
               <TELL CR "Die Stoffabdeckung hebt sich um eine Daumenbreite. Darunter ist der Teig aufgegangen, ohne dass seine Haut gerissen ist." CR> <RTRUE>)
              (<EQUAL? ,HERE ,KITCHEN>
               <TELL CR "Pip legt seinen Löffel hin. „Hör mal. Kein Flattern. So geht er gut auf.“" CR> <RTRUE>)>)
       (T <SETG PW-DOUGH-SANK T>
          <COND (<EQUAL? ,HERE ,PW-DOUGH-NOOK ,PW-WARM-STEP>
                 <TELL CR "Die Abdeckung fällt schlaff auf die Schieferplatte. Wenn das Rohr warm ist, lässt sich der Teig erneut zum Aufgehen bringen." CR> <RTRUE>)>)>
 <RFALSE>>

<ROUTINE I-PW-LINING-SETTLES ()
 <DISABLE <INT I-PW-LINING-SETTLES>>
 <SETG PW-LINING-PENDING <>>
 <COND (<PW-AIR-FOR-LINING?>
        <SETG PW-LINING-DRY T>
        <COND (<EQUAL? ,HERE ,PW-CLOTH-LOFT ,PW-SEAM-BRIDGE>
               <TELL CR "Eine Ecke des Futters hebt sich durch ihr eigenes Gewicht und legt sich trocken wieder hin. Aus der Nähstube ruft Tansy: „Eine Handbreit offen lassen, nicht meilenweit.“" CR> <RTRUE>)>)
       (T <SETG PW-LINING-STICKY T>
          <COND (<EQUAL? ,HERE ,PW-CLOTH-LOFT ,PW-SEAM-BRIDGE>
                 <TELL CR "Zwei Falten kleben zusammen. Sie lassen sich noch lösen, aber sie trocknen nicht, solange die warme Luft keinen Weg nach draußen hat." CR> <RTRUE>)>)>
 <RFALSE>>

<ROUTINE PW-WARM-STEP-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Die alten Steine bewahren ihre Backwärme. Ein niedriger Absatz hält die Luft unter deinen Füßen; im Westen siehst du die Teignische und im Osten hörst du den Blasebalg. Die Aschentreppe führt nach Norden.">
        <COND (<PW-AIR-FOR-DOUGH?> <TELL " Der Rand der Stufe fühlt sich durch deine Schuhe warm an.">)
              (T <TELL " Der Absatz fängt derzeit keine Wärme auf.">)>
        <CRLF>)>>

<ROUTINE PW-WARM-STONES-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Steine gehören zum alten Ofen. Sie bleiben warm, nachdem er still geworden ist, aber nur der Blasebalg kann diese Wärme um die Ecke schicken." CR> <RTRUE>)
       (<VERB? RUB>
        <COND (,PW-AIR-BREATHING <TELL "Du spürst, wie warme Luft zwischen zwei Steinen aufsteigt, unabhängig von ihrer Backwärme." CR>)
              (T <TELL "Die Seiten fühlen sich warm an; die Luft dazwischen steht still." CR>)> <RTRUE>)>>

<ROUTINE PW-WHITE-BELLOWS-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Der Blasebalg schiebt Luft außen über die Ofensteine, sicher vom Feuer entfernt. Er kann einen Atemzug geben, bevor sich das Futter wieder schließt." CR> <RTRUE>)
       (<VERB? MOVE PUSH>
        <COND (,PW-AIR-BREATHING
               <TELL "Du probierst den Griff; der Druck ist noch zu hoch für einen weiteren Atemzug." CR>)
              (T <SETG PW-AIR-BREATHING T>
                 <ENABLE <QUEUE I-PW-AIR-TAIL 14>>
                 <TELL "Die weißen Falten öffnen sich und drücken sich wieder zusammen. Ein langer warmer Atemzug nimmt den Weg durch die Tonleitung." CR>)>
        <RTRUE>)>>

<ROUTINE PW-PROOFING-SLATE-F ()
 <COND (<VERB? EXAMINE LOOK-ON>
        <COND (,PW-DOUGH-RISEN <TELL "Der Teig hat das Tuch gehoben, ohne dass seine Haut gerissen ist. Du musst ihn nicht noch einmal anstupsen." CR>)
              (,PW-DOUGH-PENDING <TELL "Der Schiefer hält seine eigene Wärme. Der Teig bewegt sich so langsam, dass du wegsehen und wieder hinsehen musst, um es zu bemerken." CR>)
              (,PW-DOUGH-SANK <TELL "Das Tuch liegt schlaff am Teig. Wenn du ihn warm werden lässt, kann er wieder aufgehen." CR>)
              (T <TELL "Eine Teigkugel liegt unter einem Tuch auf dem kalten Schiefer. Schiebst du die Platte ein Stück näher an die Luft, bekommt sie gerade genug Wärme." CR>)>
        <RTRUE>)
       (<VERB? PUSH>
        <COND (,PW-DOUGH-RISEN <TELL "Der Teig ist fertig. Du lässt ihm den Platz, den er sich geschaffen hat." CR>)
              (,PW-DOUGH-PENDING <TELL "Der Teig tut, was er kann. Ein weiterer Schubs lässt ihn nicht schneller aufgehen." CR>)
              (T <SETG PW-DOUGH-PENDING T>
                 <SETG PW-DOUGH-SANK <>>
                 <ENABLE <QUEUE I-PW-DOUGH-LIFT 4>>
                 <TELL "Du schiebst die Schieferplatte einen Fingerbreit näher ans Rohr. Das Tuch bewegt sich kaum." CR>)>
        <RTRUE>)>>

<ROUTINE PW-CLAY-PIPE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Abzweigungen sind ungleich: Die breite nimmt mehr Luft auf, aber wenn beide offen bleiben, werden beide Räume sanft versorgt." CR> <RTRUE>)
       (<VERB? LISTEN RUB>
        <COND (<AND ,PW-DOUGH-PENDING ,PW-LINING-PENDING>
               <TELL "Der niedrige Abzweig atmet gegen das Gärtuch. Der hohe hebt den Rand des Segels. Du hörst beide zugleich, doch sie halten nicht denselben Takt." CR>)
              (,PW-AIR-BREATHING <TELL "Ein leiser Ton, als würde jemand über eine Tasse blasen, wandert dorthin, wo die Klappe offen ist." CR>)
              (T <TELL "Nur das ferne Ende des Rohrs knackt, während der Ton abkühlt." CR>)> <RTRUE>)>>

<ROUTINE PW-FORKED-DAMPER-F ()
 <COND (<VERB? EXAMINE>
        <COND (<EQUAL? ,PW-AIR-ROUTE 1> <TELL "Nur der Abzweig zum Teig ist offen." CR>)
              (<EQUAL? ,PW-AIR-ROUTE 2> <TELL "Nur der Abzweig zum Boden ist offen." CR>)
              (T <TELL "Beide Abzweigungen sind offen. Jeder erhält etwas von der warmen Luft des Blasebalgs." CR>)> <RTRUE>)
       (<VERB? SPIN TURN>
        <SETG PW-AIR-ROUTE <MOD <+ ,PW-AIR-ROUTE 1> 3>>
        <COND (<EQUAL? ,PW-AIR-ROUTE 1> <TELL "Die Klappe bevorzugt jetzt den Teig. Sie sperrt den Trockenboden aus." CR>)
              (<EQUAL? ,PW-AIR-ROUTE 2> <TELL "Die Klappe bevorzugt jetzt den Boden; zum Teig gelangt nichts." CR>)
              (T <TELL "Du stellst die Gabel mittig. Beide Abzweigungen können etwas vom Atemzug aufnehmen." CR>)>
        <RTRUE>)>>

<ROUTINE PW-HIGH-SHUTTER-F ()
 <COND (<VERB? EXAMINE>
        <COND (<FSET? ,PW-HIGH-SHUTTER ,OPENBIT> <TELL "Er steht über dem Tuch offen. Nur die Feuchtigkeit entweicht; der Rahmen hält das Futter fest." CR>)
              (T <TELL "Der Laden schließt über der Oberkante des Tuchs. Solange er geschlossen ist, kann keine Feuchtigkeit vom Boden entweichen." CR>)> <RTRUE>)
       (<VERB? OPEN>
        <COND (<FSET? ,PW-HIGH-SHUTTER ,OPENBIT> <TELL "Er ist schon bis zum Anschlag offen." CR>)
              (T <FSET ,PW-HIGH-SHUTTER ,OPENBIT>
                 <TELL "Du öffnest den hohen Laden. Ein heller Streifen Himmel erscheint, weit genug vom Futter entfernt." CR>)>
        <RTRUE>)
       (<VERB? CLOSE>
        <COND (<NOT <FSET? ,PW-HIGH-SHUTTER ,OPENBIT>> <TELL "Der Laden ist bereits geschlossen." CR>)
              (T <FCLEAR ,PW-HIGH-SHUTTER ,OPENBIT>
                 <TELL "Du schließt den hohen Laden. Auf dem Boden ist es gemütlich, aber die Feuchtigkeit kann nicht entweichen." CR>)>
        <RTRUE>)>>

<ROUTINE PW-SAIL-LINING-F ()
 <COND (<VERB? EXAMINE RUB>
        <COND (,PW-LINING-DRY <TELL "Das Futter ist durch und durch trocken. Seine weichste Falte liegt flach neben den Stichen." CR>)
              (,PW-LINING-PENDING <TELL "Das gespannte Futter fühlt sich kühl an, wo die Feuchtigkeit noch entweichen muss." CR>)
              (,PW-LINING-STICKY <TELL "Zwei Falten kleben noch zusammen. Lass den Rahmen gespannt und gib der Feuchtigkeit einen Ausweg." CR>)
              (T <TELL "Die Falten sind kühl und kleben zusammen. Wenn du an der langen Kante ziehst, könnte sich der Stoff über den Rahmen spannen." CR>)> <RTRUE>)
       (<VERB? MOVE>
        <COND (,PW-LINING-DRY <TELL "Jetzt gibt es nichts mehr zu ziehen. Die Kante bleibt gerade." CR>)
              (,PW-LINING-PENDING <TELL "Der Stoff ist bereits ausgebreitet. Gib der Luft Zeit, ganz hindurchzuströmen." CR>)
              (T <SETG PW-LINING-PENDING T>
                 <SETG PW-LINING-STICKY <>>
                 <ENABLE <QUEUE I-PW-LINING-SETTLES 6>>
                 <TELL "Du ziehst die lange Kante, bis jede nasse Falte Platz zum Liegen hat." CR>)>
        <RTRUE>)>>

<ROUTINE PW-THREAD-BRIDGE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Naht ist breit genug, dass zwei Personen vorbeikommen, wenn sie einander ihr Kommen ankündigen." CR> <RTRUE>)
       (<VERB? LISTEN>
        <TELL "Du hörst auf der einen Seite einen Löffel und auf der anderen einen Fingerhut. Sie schlagen in unterschiedlichem Takt." CR> <RTRUE>)>>


<ROUTINE PW-STOVE-F ()
 <COND (<AND <EQUAL? ,PRSI ,PW-STOVE> <VERB? PUT PUT-ON>>
        <COND (<EQUAL? ,PRSO ,CARD>
               <TELL "Der Ofen würde die Wetterkarte ansengen. Pip lenkt deine Hand vom heißen Eisen weg." CR>)
              (T <TELL "Pip hält den Ofen frei. Auf das heiße Eisen gehört nur der Kessel." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE>
        <TELL "Das Eisen ist heiß genug, die Kante eines Papierfetzens aufzurollen. Der Kessel belegt die einzige ebene Stelle." CR> <RTRUE>)
       (<VERB? RUB>
        <TELL "Pip hält dir ein gefaltetes Tuch hin. „Vorsicht: Das Eisen bleibt noch lange heiß, nachdem der Kessel heruntergenommen wurde.“" CR> <RTRUE>)>>
