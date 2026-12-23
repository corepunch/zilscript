<SYNTAX TELL OBJECT (FIND ACTORBIT) (IN-ROOM) FROM OBJECT = V-TELL>
<SYNTAX GIVE OBJECT (MANY HELD HAVE) AN OBJECT (FIND ACTORBIT) (ON-GROUND) = V-GIVE PRE-GIVE>
<SYNTAX LOOK AN OBJECT (HELD CARRIED ON-GROUND IN-ROOM MANY) = V-EXAMINE>
<SYNTAX BENUTZE OBJECT (HELD HAVE) = V-PW-USE>
<SYNTAX BENUTZE OBJECT (HELD HAVE) AN OBJECT = V-PW-USE>
<SYNTAX BENUTZE OBJECT (HELD HAVE) IN OBJECT = V-PW-USE>
<SYNONYM BENUTZE BENUTZ>
<SYNONYM DRIZZLE GIESSE GIEßE GIESS GIEß>

<ROUTINE V-PW-USE ()
 <COND (<AND <EQUAL? ,PRSO ,SPOON> <EQUAL? ,HERE ,GARDEN>
              <OR <NOT ,PRSI> <EQUAL? ,PRSI ,GUTTER>>>
        <PERFORM ,V?DIG ,GUTTER ,SPOON> <RTRUE>)
       (<AND <EQUAL? ,PRSO ,SPOON> <NOT ,PRSI>>
        <TELL "Wo willst du mit dem schmalen Backlöffel graben? Der Regengarten liegt östlich der Terrasse." CR>)
       (T <TELL "Sag genauer, was du damit tun willst." CR>)>>

<ROUTINE PW-STEG-F ()
 <COND (<VERB? EXAMINE> <TELL "Der schmale Steg trägt die Wetterfahne. Die Leiter führt zur Terrasse hinunter, das Krähennest liegt im Westen." CR>)>>

<ROUTINE PW-STEG-WIND-F ()
 <COND (<VERB? EXAMINE LISTEN> <PERFORM ,V?EXAMINE ,VANE> <RTRUE>)>>

<ROUTINE PW-TERRACE-SKY-F ()
 <COND (<VERB? EXAMINE> <TELL "Über der Terrasse weht der Wind am Messinghahn vorbei. Von hier unten ist sein Pfeil schwer zu erkennen." CR>)>>

<SYNTAX SHOW OBJECT (HAVE) TO OBJECT (FIND ACTORBIT) = V-SHOW>
<SYNTAX SHOW OBJECT (HAVE) AN OBJECT (FIND ACTORBIT) = V-SHOW>
<SYNTAX SHOW OBJECT (FIND ACTORBIT) (IN-ROOM) OBJECT (HAVE) = V-PW-ZEIGEN>
<ROUTINE V-PW-ZEIGEN () <PERFORM ,V?SHOW ,PRSI ,PRSO> <RTRUE>>
<SYNTAX HINT = V-WEATHER-HINT>
<SYNONYM HINT HINTS HELP>
<SYNTAX TURN OBJECT = V-SPIN>
<SYNTAX TIE OBJECT AROUND OBJECT = V-TIE>
<SYNTAX TIE OBJECT AN OBJECT = V-TIE>
<SYNTAX WRAP OBJECT AROUND OBJECT = V-TIE>
<SYNTAX STEAM OBJECT OVER OBJECT = V-STEAM>
<SYNTAX CLEAR OBJECT WITH OBJECT (HELD CARRIED HAVE) = V-DIG>
<SYNTAX REINIGE OBJECT WITH OBJECT (HELD CARRIED HAVE) = V-DIG>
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
<SYNONYM HINT TIPP HILFE HINWEIS>
<SYNONYM STEAM DÄMPFE DAEMPFE>
<SYNONYM WRITE SCHREIBE SCHREIB BESCHREIBE>
<SYNONYM CHOOSE WÄHLE WAEHLE>
<SYNONYM TIE BINDE BIND WICKLE WICKEL>
<SYNONYM CLEAR RÄUME RAEUME>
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
	<TELL "Deine erste Wettervorhersage ist davongelaufen. Nimbus versteckt sich. Vor dem Umzug braucht die Postmeisterin eine Wetterkarte. Wo darf es regnen und wie hört es wieder auf?" CR CR>
	<TELL D ,HERE CR>
	<V-LOOK> <MAIN-LOOP> <AGAIN>>
<ROUTINE DISPATCH-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "Auf der Glocke der Wetterpost perlt Regen.">
	 <COND (<AND ,AGREED <IN? ,MICA ,DISPATCH>> <TELL " Mica wartet auf deine überarbeitete Vorhersage.">)
	       (<IN? ,MICA ,DISPATCH> <TELL " Mica steht neben einer unfertigen Vorhersage und wippt ungeduldig mit dem Fuß.">)
	       (T <TELL " Die Postmeisterin ist gerade unterwegs.">)>
	 <TELL " Im Norden liegt die Terrasse. Aus der Küche im Westen duftet es nach Gebäck. Südlich geht es zum Archiv hinunter, östlich zum Vorhersagebalkon." CR>)>>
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
	 <TELL " Die Leiter führt zur Terrasse hinunter, das Krähennest liegt im Westen." CR>)>>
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
	 <TELL " Die Küche liegt im Osten, das Krähennest oben im Norden." CR>)>>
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
        <TELL "Rinnen führen hinunter zur Schwelle der zwölf Untertassen." CR>)>>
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
	 <TELL " Im Norden führen Stufen hinauf zur Wetterpost." CR>)>>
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
	 <TELL "Aster nimmt den Messingknopf an. Er lässt das Gegengewicht los und hüpft nach Osten auf den Steg. „Ein fairer Tausch!“ Die Wetterfahne knarrt und schwingt ein Stück." CR>)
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
    <COND (<EQUAL? ,HERE ,TERRACE> <OVERHEAD-VANE-F>)
          (<VERB? EXAMINE READ>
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
	 (<VERB? TIE STEAM> <PAD-CHIME>)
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
	 (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSO ,SPOON> <EQUAL? ,PRSI ,GUTTER>>
         <PERFORM ,V?DIG ,GUTTER ,SPOON> <RTRUE>)
         (<VERB? DIG>
	 <COND (,GUTTER-READY <TELL "Die Rinne ist schon frei. Die Wurzeln brauchen keine weitere Störung." CR>)
	 (<NOT <EQUAL? ,PRSI ,SPOON>>
	 <TELL "Damit kannst du die benötigte schmale, sanfte Rinne nicht graben. ">
	 <COND (<AND <HELD? ,SPOON> <ACCESSIBLE? ,SPOON>> <TELL "Grabe mit dem schmalen Löffel, den du bei dir trägst." CR>)
	 (T <TELL "Ein schmaler Backlöffel würde funktionieren. Bring ihn in Reichweite und halte ihn beim Graben fest." CR>)>)
	 (<NOT <AND <HELD? ,SPOON> <ACCESSIBLE? ,SPOON>>> <TELL "Du musst den Löffel griffbereit in der Hand halten." CR>)
	 (T <COND (<NOT ,GUTTER-READY> <SCORE-UPD 3>)> <SETG GUTTER-READY T> <TELL "Du schaufelst die trockene Erde mit dem Löffel beiseite und formst eine gewundene Rinne um die Setzlinge. Keine Wurzel bricht. Nun erreicht schon wenig Regen alle Pflanzen." CR>
         <PW-DRIP> <PW-CURL-HOME>)> <RTRUE>)>>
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
	<COND (<AND <VERB? TAKE> <NOT <FSET? ,REPORT ,TOUCHBIT>> <NOT <HELD? ,REPORT>>>
        <COND (<EQUAL? <ITAKE> T> <TELL "Du nimmst den gefalteten Bericht. Das Papier knistert spröde an der Falte." CR>)> <RTRUE>)
       (<VERB? EXAMINE> <TELL "Das alte Papier ist so fest gefaltet, dass es sich an die Falte erinnert. ">
	 <COND (,REPORT-SOFT <TELL "Es ist jetzt weich genug zum Lesen." CR>)
	 (T <TELL "Trockenes Öffnen würde es zerreißen. Die Falte fühlt sich trocken an wie ein Blatt im Herbst. Bei Pips Kessel in der Küche steigt ständig warmer Dampf auf." CR>)>)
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
	<COND (<AND <VERB? SHOW> <EQUAL? ,PRSI ,PIP> <EQUAL? ,PRSO ,SPOON>> <TELL "„Behalt ihn erst mal“, sagt Pip. „Er ist schmal genug für die Gartenrinne. Damit kannst du sie freimachen, ohne die Setzlinge auszureißen.“" CR>)
	      (<VERB? PLAY> <TELL "Pip lässt dich ein Stückchen Teig formen. Du machst eine kleine Wolke, und er legt sie neben die richtigen Kekse aufs Blech." CR>)
	      (<VERB? LISTEN> <COND (,REPORT-READ <TELL "Pip ist still, aber seine Finger klopfen noch einen leisen, nachdenklichen Takt auf den Tisch." CR>) (T <TELL "Pip summt eine Melodie, die hauptsächlich aus falschen Tönen an genau den richtigen Stellen besteht." CR>)>)
	 (<VERB? SMELL> <TELL "Pip riecht nach warmer Butter und Mehl. Das tut er immer." CR>)
	 (<VERB? RUB> <TELL "Pip tätschelt deine Hand und hinterlässt einen mehligen Abdruck. „So. Jetzt gehörst du zur Küche.“" CR>)
	 (<VERB? EXAMINE>
	 <COND (,AGREED <TELL "Pips Hände bereiten schon die Feier für morgen vor. Er wartet nie auf perfektes Wetter, um freundlich zu sein." CR>)
	 (,REPORT-READ <TELL "Pip hat seine Arbeit beiseitegelegt. „Wir dachten, Gehorchen wäre genug. Wir hätten zuhören sollen.“" CR>)
	 (T <TELL "Pip misst sehr kleine Dinge mit großer Sorgfalt ab.">
	 <COND (<IN? ,SPOON ,KITCHEN> <TELL " Du darfst dir den Löffel ausleihen.">)>
	 <TELL " Frag ihn nach der Vorhersage, gestern oder einem Versprechen." CR>)>)
	 (<AND <VERB? TELL> <EQUAL? ,PRSO ,PIP>>
	 <COND (<EQUAL? ,PRSI ,YESTERDAY>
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
	<COND (<AND <VERB? GIVE> <EQUAL? ,PRSI ,CLOUD>> <TELL "Nimbus schwebt ein Stück zurück. „Bei mir würde das ganz nass. Behalte es lieber.“" CR>)
	      (<VERB? PLAY> <TELL "Du pustest sanft. Nimbus schwebt ein wenig zurück und kommt dann näher, als würdet ihr Fangen spielen. Ein einzelner Tropfen landet auf deiner Nase." CR>)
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
	 (<AND <VERB? TELL> <EQUAL? ,PRSO ,CLOUD>>
	 <COND (<AND <EQUAL? ,HERE ,HOLLOW> <NOT <IN? ,RIBBON ,CHIME>>> <TELL "Das Windspiel zerschlägt jeden Satz. Dämpfe es vor einem Gespräch." CR>)
	 (<EQUAL? ,PRSI ,PW-GARDEN-TOPIC>
          <TELL "„Der Garten könnte etwas Regen brauchen“, sagt Nimbus. „Aber ich möchte aufhören können, bevor die Setzlinge unter Wasser stehen.“" CR>)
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
    <COND (<AND <VERB? TAKE> <NOT <FSET? ,CARD ,TOUCHBIT>> <NOT <HELD? ,CARD>>>
        <COND (<EQUAL? <ITAKE> T> <TELL "Du nimmst die Wetterkarte. Sie hat Platz für den Regenplan, den du mit Nimbus vereinbarst. Am Rand ist ein Feld für Micas Siegel frei." CR>)> <RTRUE>)
       (<VERB? EXAMINE READ>
     <COND (,PUBLISHED <TELL "Es sind deine Worte. Jetzt wiederholt sie jedes Dach: PAUSE, WENN JEMAND DARUM BITTET. AUCH DIE WOLKE." CR>)
           (,CARD-APPROVED <TELL "Mica hat deine Karte genehmigt: Regen im Garten, so viel wie nötig; Pause auf Wunsch; auch Nimbus darf pausieren. Sie gehört in den Sendeschlitz östlich der Wetterpost." CR>)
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
	<COND (<AND <VERB? TELL> <EQUAL? ,PRSO ,MICA> <EQUAL? ,PRSI ,PW-PARADE-TOPIC>> <TELL "„Unter dem Balkon stellen sie schon Stühle auf“, sagt Mica. „Wenn es irgendwo regnen muss, dann dort, wo der Regen gebraucht wird.“" CR>)
	      (<VERB? PLAY> <TELL "Mica beginnt fast ein Spiel „Ich sehe was, was du nicht siehst“, dann erinnert sie sich an den Umzug. „Später“, sagt sie und lächelt beinahe." CR>)
	      (<VERB? LISTEN> <COND (,PUBLISHED <TELL "Mica summt zur Sendung mit, ein wenig daneben." CR>) (T <TELL "Tipp, tipp, tipp macht Micas Fuß. Sie zählt die Minuten bis zum Umzug." CR>)>)
	 (<VERB? SMELL> <TELL "Mica riecht nach Tinte, Siegellack und dem Regen auf ihren Ärmeln." CR>)
	 (<VERB? EXAMINE>
	 <COND (,PUBLISHED <TELL "Mica wirkt kleiner ohne eine fertige Antwort und dafür viel hilfreicher. „Du hast zugehört, bis eine bessere Vorhersage entstand.“" CR>)
	 (,CARD-APPROVED <TELL "Micas Finger sind ausnahmsweise still. „Genehmigt. Der Sendeschlitz liegt östlich der Wetterpost.“" CR>)
	 (,CARD-WRITTEN <TELL "Mica hört zu, ohne zu unterbrechen. „Zeig mir die Karte. Ich sollte lernen, ein Versprechen zu unterschreiben, das ich mir nicht selbst ausgedacht habe.“" CR>)
	 (,AGREED <TELL "Mica hört zu, ohne zu unterbrechen. „Schreib die Karte. Ich sollte lernen, ein Versprechen zu unterschreiben, das ich mir nicht selbst ausgedacht habe.“" CR>)
	 (T <TELL "Micas Finger klopfen einen ungeduldigen Rhythmus und halten an, als du hinsiehst. Frag nach der Vorhersage, gestern oder einem Versprechen." CR>)>)
	 (<AND <VERB? TELL> <EQUAL? ,PRSO ,MICA>>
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
    <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,SLOT>> <PUBLISH-CARD>)
          (<VERB? EXAMINE LOOK-INSIDE>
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
    <TELL "Rang: " <GET ,RANKINGS <+ </ <* ,SCORE 4> ,SCORE-MAX> 1>> "." CR>
    ,SCORE>
<ROUTINE V-WEATHER-HINT ("AUX" STAGE NEED-PADDING)
	<SET NEED-PADDING <AND <NOT ,AGREED> <NOT <IN? ,RIBBON ,CHIME>>>>
	<SET STAGE <COND (<AND .NEED-PADDING <EQUAL? ,HERE ,ARCH ,HOLLOW>> 4)
		(<NOT ,WIND-KNOWN> <COND (<IN? ,BUTTON ,ROOK> 13) (T 1)>) (<NOT ,GUTTER-READY> 2) (<NOT ,REPORT-READ> 3) (.NEED-PADDING 4) (<NOT ,LISTENED> 5) (<NOT ,APOLOGY> 6) (<NOT ,PAUSE-KNOWN> 7) (<NOT ,AGREED> 8) (<NOT ,CARD-WRITTEN> 9) (<NOT ,CARD-APPROVED> 10) (<NOT ,PUBLISHED> 11) (T 12)>>
	<COND (<NOT <EQUAL? .STAGE ,HINT-STAGE>> <SETG HINT-STAGE .STAGE> <SETG HINT-LEVEL 0>)>
	<COND (<L? ,HINT-LEVEL 3> <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>
	<TELL "Tipp " N ,HINT-LEVEL " von 3: ">
	<COND
	 (<EQUAL? .STAGE 1> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Wer hält den Wind fest?" CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Aster im Krähennest möchte einen fairen Tausch. Die Taschen der Waschschürze in der Kleinen Wäscherei sind ausgebeult." CR>) (T <TELL "Für den glänzenden Knopf lässt Aster das Gegengewicht los. Dann kann die Fahne auf dem Steg den Wind anzeigen." CR>)>)
	 (<EQUAL? .STAGE 2> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Die Pflanzen im Garten haben Durst. Wie könnte ein wenig Regen sie alle erreichen?" CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Westlich von der Wetterpost liegt die Dampfküche. Auf einer Untertasse neben dem Kessel liegt ein schmaler Backlöffel." CR>) (T <TELL "Im Regengarten östlich der Terrasse ist die Rinne voller trockener Erde. Ein schmaler Backlöffel passt genau in die Rinne, ohne die Wurzeln zu berühren." CR>)>)
	 (<EQUAL? .STAGE 3> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Das Wetterbüro hat aufgeschrieben, was gestern geschehen ist." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "In der Wetterkiste liegt ein Bericht mit einer steifen Falte. Die Luft in der Küche ist warm und feucht." CR>) (T <TELL "Über dem Kessel steigt warmer Dampf auf. Er kann die harte Falte im Papier aufweichen." CR>)>)
	 (<EQUAL? .STAGE 4> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Das Windspiel am Flüsterbogen übertönt eine Stimme." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Etwas Weiches kann das Windspiel dämpfen. In der Waschschürze steckt ein weiches Band." CR>) (T <TELL "Das Wollband aus der Schürze ist lang genug, um den Klöppel am Flüsterbogen zu polstern." CR>)>)
	 (<EQUAL? .STAGE 5> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Nimbus hat etwas zu sagen, bevor das Wetterbüro wieder Anweisungen gibt." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Die Wolkenmulde liegt östlich des Flüsterbogens. Zuhören ist auch eine Handlung." CR>) (T <TELL "Wenn das Windspiel leiser wird, kannst du Nimbus in der Wolkenmulde endlich verstehen." CR>)>)
	 (<EQUAL? .STAGE 6> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Nimbus muss wissen, dass du das Geschehen von gestern verstehst." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Ein alter Beweis kann freundlicher sein, als jemandem seine Gefühle auszureden." CR>) (T <TELL "Der alte Bericht hält fest, wer gestern um eine Pause bat. Wenn Nimbus ihn selbst lesen kann, erfährt die Wolke, wie Ludo den Regen erlebt hat." CR>)>)
	 (<EQUAL? .STAGE 7> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Wie könnte die Wolke sicher anhalten und trotzdem ihre Arbeit gut machen?" CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Nimbus erinnert sich daran, was geschah, als Ludo darum bat, dass der Regen aufhört." CR>) (T <TELL "Gestern konnte Ludo keine Pause einlegen. Welche Abmachung würde Nimbus heute Sicherheit geben?" CR>)>)
	 (<EQUAL? .STAGE 8> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Ein Weg, ein vorbereiteter Garten und die Erlaubnis zur Pause können ein Versprechen werden." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Nimbus hat selbst eine Vorstellung davon, wie das Versprechen funktionieren kann." CR>) (T <TELL "Nimbus kennt den sicheren Weg zum Garten, dort ist die Rinne frei, und ihr wisst beide, was eine Pause bedeutet. Das sind die Teile eures Versprechens." CR>)>)
	 (<EQUAL? .STAGE 9> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Die Stadt muss hören, was Nimbus und du vereinbart habt." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "In der Wetterpost liegen leere Karten für eine neue Vorhersage." CR>) (T <TELL "Die leere Wetterkarte bietet Platz für euer Versprechen und die Pausenregel." CR>)>)
	 (<EQUAL? .STAGE 10> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Auch Mica muss das neue Versprechen hören." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Mica wartet mit dem Siegel des Wetterbüros in der Wetterpost." CR>) (T <TELL "Auf der beschriebenen Karte fehlt noch Micas Siegel. Sie wartet in der Wetterpost." CR>)>)
	 (<EQUAL? .STAGE 11> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Aus einem persönlichen Versprechen soll eine gemeinsame Verantwortung werden." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Auf dem Vorhersagebalkon östlich der Wetterpost gibt es einen Sendeschlitz." CR>) (T <TELL "Der Sendeschlitz auf dem Balkon hat genau die Breite der unterschriebenen Wetterkarte." CR>)>)
	 (<EQUAL? .STAGE 13> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Seit Aster das Gegengewicht losgelassen hat, kann sich die Wetterfahne bewegen." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Der Wetterhahnsteg liegt gleich östlich vom Nest. Von der Terrasse führt eine Leiter hinauf." CR>) (T <TELL "Die freie Fahne lässt sich behutsam drehen. Wenn du sie loslässt, richtet der Wind den Pfeil aus." CR>)>)
	 (<EQUAL? .STAGE 12> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Wie stark soll es nach eurem Wunsch regnen?" CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Nimbus wartet auf der Terrasse. Bei beiden Möglichkeiten gilt: " D ,PAUSE ,PERIOD>) (T <TELL "Nimbus wartet auf der Terrasse. Nieselregen fällt sanft, ein kurzer Schauer füllt die Rinne schneller." CR>)>)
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
    <COND (<VERB? READ SPIN PUSH MOVE RUB TAKE> <TELL "Der Pfeil ist hoch über dir. Klettere zum Sitzplatz hinauf, um ihn zu erreichen und den Wind abzulesen." CR>)
          (<VERB? EXAMINE>
           <COND (<IN? ,ROOK ,ROOKERY> <TELL "Der Pfeil bleibt stehen, obwohl eine Feder vorbeifliegt. Vom Sitzplatz oben könntest du sehen, was ihn festhält." CR>)
                 (T <TELL "Die Pfeilspitze schwingt frei. Vom Sitzplatz aus könntest du genau ablesen, wohin sie zeigt." CR>)>)>>

<ROUTINE ROOK-WEIGHT-F ()
    <COND (<AND <EQUAL? ,HERE ,VANE-DECK> <VERB? EXAMINE> <NOT <IN? ,ROOK ,ROOKERY>>>
           <TELL "Das Gegengewicht ist frei. Sein Arm senkt sich, sobald ein Windstoß den Pfeil hebt." CR> <RTRUE>)
          (<EQUAL? ,HERE ,VANE-DECK> <TELL "Der Arm ragt durch einen Schlitz nach Westen. Vom Krähennest aus erreichst du das Messinggewicht." CR> <RTRUE>)
          (<VERB? RUB> <TELL "Glattes Messing, oben blank gerieben, wo Aster gern steht." CR>)
          (<VERB? PUSH TAKE MOVE SPIN>
           <COND (<IN? ,ROOK ,ROOKERY> <TELL "Aster krallt seine Zehen fester um die Messingbirne. Der Arm bleibt stehen." CR>)
                 (T <TELL "Die Birne schwingt an ihrem Arm zurück, als du loslässt. Ihr Stiel ist festgeschraubt." CR>)>)
          (<VERB? EXAMINE>
           <COND (<IN? ,ROOK ,ROOKERY> <TELL "Asters Zehen umklammern eine Messingbirne am Ende des Arms. Mit seinem Gewicht darauf kann sich der Pfeil nicht drehen." CR>)
                 (T <TELL "Die Messingbirne schwingt jetzt frei neben dem Sitzplatz. Sie hält den Pfeil am anderen Ende im Gleichgewicht." CR>)>)>>

<ROUTINE CLAPPER-F ()
    <COND (<VERB? RING PUSH> <PERFORM ,V?RING ,CHIME>)
          (<VERB? EXAMINE>
           <COND (<IN? ,RIBBON ,CHIME> <TELL "In der Wolle ist dort eine Delle, wo sie den Rand trifft. Selbst am Ende eines Schwungs berührt nur das Band das Metall." CR>)
                 (T <TELL "Die Spitze glänzt wie ein frisch polierter Löffel. Innen am Rand hat sie eine passende helle Stelle gerieben." CR>)>)
          (<VERB? LISTEN> <PERFORM ,PRSA ,CHIME>)
          (<VERB? TIE STEAM> <PAD-CHIME>)
          (<VERB? UNTIE> <UNPAD-CHIME>)>>

<ROUTINE PICTURE-F ()
    <COND (<VERB? READ> <PERFORM ,PRSA ,CHART>)>>

<ROUTINE FORECAST-F ()
    <COND (<VERB? READ> <PERFORM ,V?EXAMINE ,FORECAST>)
          (T <TOPIC-F>)>>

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
<GLOBAL PW-ROOF-SPYGLASS-DONE <>>

<ROUTINE PW-TIN-PENNANT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-TIN-PENNANT> <TELL "Der Wimpel zeigt auf der windigen Seite einen Pfeil und auf der stillen Seite einen Punkt. Er sollte beides zeigen, statt immer nur zu weisen." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-TIN-PENNANT>
        <TELL "Der Punkt kommt zuerst aus dem Knoten hervor. Einen Moment zeigt er genau auf dich." CR> <RTRUE>)>>

<ROUTINE PW-ROOF-SPYGLASS-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-ROOF-SPYGLASS> <TELL "Durch das Glas siehst du ein Kind, das sich beide Ohren zuhält, während die Trommlerin übt." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-ROOF-SPYGLASS>
        <COND (,PW-ROOF-SPYGLASS-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG PW-ROOF-SPYGLASS-DONE T> <SCORE-UPD 2>)>
        <TELL "Du drehst das Fernrohr hinunter, bis die Trommlerin nicht mehr darin zu sehen ist, das Kind aber noch." CR> <RTRUE>)>>

<GLOBAL PW-SAUCER-TILTED <>>
<GLOBAL PW-SAUCER-WATER <>>
<GLOBAL PW-WET-BRICK <>>

<GLOBAL PW-DRIP-PENDING <>>
<GLOBAL PW-MOTH-DRANK <>>

<ROUTINE PW-DRIP ()
 <COND (<AND ,GUTTER-READY <NOT ,PW-DRIP-PENDING> <NOT ,PW-SAUCER-WATER>>
        <SETG PW-DRIP-PENDING T>
        <ENABLE <QUEUE I-PW-TEST-DROP 3>>)>>

<ROUTINE I-PW-TEST-DROP ()
 <DISABLE <INT I-PW-TEST-DROP>>
 <SETG PW-DRIP-PENDING <>>
 <COND (,PW-SAUCER-TILTED
        <SETG PW-SAUCER-WATER T>
        <COND (<NOT ,PW-MOTH-DRANK> <SETG PW-MOTH-DRANK T> <SCORE-UPD 2>)>
        <COND (<EQUAL? ,HERE ,PW-SILL-OF-TWELVE-SAUCERS>
               <TELL CR "Plipp. Ein Tautropfen hat es durch die ganze Rinne geschafft. Eine Motte landet auf dem trockenen Rand und tunkt ihren Rüssel ein." CR> <RTRUE>)>)
       (T <SETG PW-WET-BRICK T>
          <COND (<EQUAL? ,HERE ,PW-SILL-OF-TWELVE-SAUCERS>
                 <TELL CR "Ein Tautropfen rinnt durch den Riss. Eine Motte versucht, vom nassen Ziegel zu trinken." CR> <RTRUE>)>)>
 <RFALSE>>

<ROUTINE PW-CRACKED-SAUCER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-CRACKED-SAUCER>
        <TELL "Kinder verglichen mit den Ringen, wie viel auf verschiedenen Höhen ankam. Die untere Rinne endet direkt über der Untertasse.">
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
              (T <SETG PW-SAUCER-TILTED T> <PW-DRIP>
                 <TELL "Du drehst den Riss bergauf. Neben der Rinne wartet eine Motte auf einen Tropfen aus dem Garten." CR>)>
        <RTRUE>)
       (<VERB? PUSH>
        <COND (,PW-SAUCER-TILTED
               <SETG PW-SAUCER-TILTED <>>
               <COND (,PW-SAUCER-WATER <SETG PW-SAUCER-WATER <>> <SETG PW-WET-BRICK T>
                      <TELL "Du drückst auf den gerissenen Rand. Der Probetropfen läuft auf ein Stück Moos. Niemand muss durstig bleiben." CR>)
                     (T <TELL "Die Untertasse kippt zurück. Ihr gerissener Rand zeigt wieder bergab." CR>)>)
              (T <TELL "Du drückst den gerissenen Rand gegen den Ziegel. Tiefer geht es nicht; dreh die Untertasse, um den Riss anzuheben." CR>)>
        <RTRUE>)>>

<GLOBAL PW-GLASS-BOB-DONE <>>

<ROUTINE PW-ASH-POKER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-ASH-POKER> <TELL "Sein Griff ist nur dort sauber, wo eine kleine Hand hinkommt. Jemand, der kleiner ist als du, kümmert sich um diese Kohlen." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-ASH-POKER>
        <TELL "Du findest eine flache daumenförmige Delle am Griff." CR> <RTRUE>)>>

<ROUTINE PW-GLASS-BOB-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-GLASS-BOB> <TELL "Der Glaskörper dreht sich, bis Dampf leise am Rand entweicht." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-GLASS-BOB>
        <COND (,PW-GLASS-BOB-DONE <TELL "Es ist bereits eingestellt. ">) (T <SETG PW-GLASS-BOB-DONE T> <SCORE-UPD 2>)>
        <TELL "Du schiebst das Glas zum leisen Rand. Luft gleitet ohne Pfeifen durch die Lücke." CR> <RTRUE>)>>

<ROUTINE PW-WOOL-LINE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WOOL-LINE> <TELL "Die Wolle ist locker gespannt, damit sich keine Vögel darin verfangen und Kinder nicht darübergehoben werden müssen." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-WOOL-LINE>
        <TELL "Bei deiner Berührung senkt sie sich und kommt knapp über deinem Handgelenk zur Ruhe." CR> <RTRUE>)>>

<ROUTINE PW-ROUNDS-EPILOGUE ()
 <COND (,PW-LINING-DRY <TELL "Oben auf dem Dachboden fängt das trockene Futter den Wind und bläht sich auf wie ein Segel." CR>)>
 <COND (,PW-MOTH-DRANK <TELL "Über der Untertasse faltet eine Motte die Flügel zu einem kleinen Dach." CR>)>
 <COND (<IN? ,PW-CURL ,GARDEN> <TELL "Unter einem Blatt wartet Curl den Regen ab. Vierzehn Füße bleiben trocken." CR>)>
 <COND (,PW-ROOF-SPYGLASS-DONE <TELL "Von der Traufe aus ist die Paradestrecke bis zur letzten Türöffnung frei. Alle können den Moment sehen, wenn der Regen den Garten findet." CR>)>
 <COND (,PW-GLASS-BOB-DONE <TELL "Die Dampfwaage beruhigt sich zu einem gleichmäßigen Flüstern. Pip nickt von der Küchentür: Ein guter Atemzug ist besser als ein lauter." CR>)>>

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

<ROUTINE PW-ROUNDS-CHOICES ()
 <COND
       (<EQUAL? ,HERE ,PW-GUTTER-CROWN>
        <CHOICE "pw.1.1.inspect" "Den Blechwimpel ansehen" "untersuche blechwimpel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.1.action" "Den Blechwimpel drehen" "drehe blechwimpel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.1.north" "Weiter: Traufensternwarte" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.1.down" "Weiter: Knopfkrähennest" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-EAVES-OBSERVATORY>
        <CHOICE "pw.1.2.inspect" "Das Dachfernrohr ansehen" "untersuche dachfernrohr" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.2.action" "Das Dachfernrohr drehen" "drehe dachfernrohr" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.2.south" "Weiter: Rinnenkrone" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SILL-OF-TWELVE-SAUCERS>
        <CHOICE "pw.2.1.search" "In die Untertasse sehen" "durchsuche Untertasse" ,CHOICE-INVESTIGATE 81>
        <CHOICE "pw.2.1.inspect" "Die gesprungene Untertasse ansehen" "untersuche untertasse" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.1.action" "Die gesprungene Untertasse drehen" "drehe untertasse" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.1.up" "Weiter: Fingerhut-Regengarten" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-CINDER-VESTIBULE>
        <CHOICE "pw.3.1.inspect" "Den Schürhaken ansehen" "untersuche schürhaken" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.1.action" "Den Schürhaken abtasten" "berühre schürhaken" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.1.north" "Weiter: Dampfwaage" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.1.up" "Weiter: Dampfküche" "oben" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-STEAM-BALANCE>
        <CHOICE "pw.3.6.inspect" "Den Glaskörper ansehen" "untersuche glaskörper" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.6.action" "Den Glaskörper drehen" "drehe glaskörper" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.6.north" "Weiter: Tuchdachboden" "norden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.6.south" "Weiter: Aschevorraum" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-HUSH-WALK>
        <CHOICE "pw.5.1.inspect" "Die Wollleine ansehen" "untersuche wollleine" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.1.action" "Die Wollleine berühren" "berühre wollleine" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.1.down" "Weiter: Wolkenmulde" "unten" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-PEBBLE-SHELF>
        <COND (<IN? ,PW-CURL ,HERE>
               <CHOICE "pw.6.1.listen" "Stillhalten und Curl lauschen" "höre Curl" ,CHOICE-INTERACT 85>)>
        <CHOICE "pw.6.1.inspect" "Die Kieselsteine ansehen" "untersuche kieselsteine" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.6.1.south" "Weiter: Samenschuppen" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-CLOTH-LOFT>
        <CHOICE "pw.7.1.inspect" "Das Segelfutter ansehen" "untersuche segelfutter" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.7.1.action" "Den hohen Fensterladen öffnen" "öffne fensterladen" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.7.1.south" "Weiter: Dampfwaage" "süden" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>>

<ROUTINE SUGGEST-ACTIONS () <PW-MAIN-CHOICES> <PW-ROUNDS-CHOICES>>

;"Book state."

; The forecast earns 40; five optional observations earn 2 each.
<GLOBAL SCORE-MAX 50>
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

<ROUTINE V-PW-STAND-ON ()
 <TELL "Du bleibst, wo du bist." CR> <RTRUE>>

;"Curl antwortet auf körperlichen Schutz, nicht auf Befehle."
<GLOBAL PW-CURL-CALM <>>
<GLOBAL PW-CURL-PENDING <>>
<ROUTINE I-PW-CURL-UNROLLS ()
 <DISABLE <INT I-PW-CURL-UNROLLS>>
 <SETG PW-CURL-PENDING <>>
 <SETG PW-CURL-CALM T>
 <PW-CURL-HOME>
 <COND (<EQUAL? ,HERE ,PW-PEBBLE-SHELF>
        <COND (<IN? ,PW-CURL ,GARDEN>
               <TELL CR "Erst ein Bein, dann ganz viele auf einmal. Curl huscht im Schatten der Töpfe zum Garten." CR>)
              (T <TELL CR "Curl streckt ein Bein nach dem anderen aus. Am Ende des Schattens versperrt eine Erdkruste den Weg zu den Setzlingen." CR>)> <RTRUE>)>
 <RFALSE>>

<ROUTINE PW-CURL-HOME ()
 <COND (<AND ,GUTTER-READY ,PW-CURL-CALM
             <NOT <IN? ,PW-CURL ,GARDEN>>>
        <MOVE ,PW-CURL ,GARDEN> <SCORE-UPD 2>
        <COND (<EQUAL? ,HERE ,GARDEN>
               <TELL "Zwischen zwei Töpfen erscheint eine graue Rundung. Curl folgt der Seite der neuen Rinne." CR>)>)>>

<ROUTINE PW-CURL-DESC (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<AND ,PW-CURL-CALM <IN? ,PW-CURL ,PW-PEBBLE-SHELF>>
               <TELL "Curl wartet am Rand des Schattens und schaut zu den Setzlingen." CR>)
              (<IN? ,PW-CURL ,GARDEN>
               <TELL "Curl schnuppert unter einem der stärker eingerollten Blätter. Auf der fernen Seite der neuen Rinne hat sie ein kleines Erddach unversehrt gelassen." CR>)
              (T <TELL "Die Assel Curl hält zwischen zwei hellen Steinen an und hält einen Hinterfuß noch über dem Kies." CR>)>
        <RTRUE>)>>

<ROUTINE PW-CURL-F ()
 <COND (<AND <VERB? GIVE SHOW> <EQUAL? ,PRSI ,PW-CURL>>
        <TELL "Curl hält still, bis du deine Hand zurückziehst. Sie beobachtet den Schatten, nicht den Gegenstand in deiner Hand." CR> <RTRUE>)
       (<VERB? EXAMINE>
        <COND (,PW-CURL-CALM
               <TELL "Sie läuft auf mehr Füßen, als du auf einmal zählen kannst. Alle paar Schritte hält sie an und ertastet den Schatten vor sich." CR>)
              (T <TELL "Winzige Platten liegen übereinander. Curl prüft die Luft, indem sie den Teil hebt, den du vielleicht eine Nase nennen würdest." CR>)>
        <RTRUE>)
       (<VERB? TAKE RUB PUSH ATTACK KICK>
        <TELL "Dein Schatten streicht über ihren Rücken. Curl rollt sich zur Kugel zusammen und zwängt sich unter die Töpfe." CR>
        <COND (,PW-CURL-PENDING
               <DISABLE <INT I-PW-CURL-UNROLLS>> <SETG PW-CURL-PENDING <>>)>
        <SETG PW-CURL-CALM <>>
        <RTRUE>)
       (<VERB? TELL LISTEN>
        <COND (<AND <NOT ,PW-CURL-CALM> <NOT ,PW-CURL-PENDING>>
               <SETG PW-CURL-PENDING T> <ENABLE <QUEUE I-PW-CURL-UNROLLS 3>>)>
        <TELL "Curl ruft nicht und antwortet nicht. Wenn du ganz still hältst, hörst du, wie sie einen Fuß vom Kies hebt." CR> <RTRUE>)>>

<ROUTINE PW-PEBBLE-PATTERNS-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Kiesel sind keine Mauer. Ein graues Tierchen könnte zwischen zwei hellen hindurchgehen, ohne je in die Sonne zu geraten." CR> <RTRUE>)
       (<VERB? TOUCH RUB>
        <TELL "Die sichtbaren Seiten sind warm. Die Ritzen dazwischen sind noch kühl genug, um deinen Fingerknöchel abzukühlen." CR> <RTRUE>)>>

;"Das Futter braucht den hohen Laden offen, um zu trocknen."
<GLOBAL PW-LINING-PENDING <>>
<GLOBAL PW-LINING-DRY <>>
<GLOBAL PW-LINING-STICKY <>>

<ROUTINE I-PW-LINING-SETTLES ()
 <DISABLE <INT I-PW-LINING-SETTLES>>
 <SETG PW-LINING-PENDING <>>
 <COND (<FSET? ,PW-HIGH-SHUTTER ,OPENBIT>
        <SETG PW-LINING-DRY T> <SCORE-UPD 2>
        <COND (<EQUAL? ,HERE ,PW-CLOTH-LOFT>
               <TELL CR "Eine Ecke des Futters hebt sich durch ihr eigenes Gewicht und legt sich trocken wieder hin." CR> <RTRUE>)>)
       (T <SETG PW-LINING-STICKY T>
          <COND (<EQUAL? ,HERE ,PW-CLOTH-LOFT>
                 <TELL CR "Zwei Falten kleben zusammen. Sie lassen sich noch lösen, aber sie trocknen nicht, solange die warme Luft keinen Weg nach draußen hat." CR> <RTRUE>)>)>
 <RFALSE>>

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
