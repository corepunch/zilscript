;"Annex mechanisms and choices."
;"Optional corroboration and protection of the accounts. None of this
  evidence replaces the instrument comparison or the witness interviews."

<ROUTINE LX-TIDE-TRACE ()
 <COND (,LX-TIDE-NOTED <TELL "Der Gezeiteneintrag steht bereits am Rand deines Fallbuchs." CR>)
       (T <SETG LX-TIDE-NOTED T>
        <TELL "Du ziehst eine Linie von der Hochwasserkerbe bis 9:20 Uhr. Ein Boot in der Nähe des Anlegers hätte Hilfe an der Helling gebraucht; deren Siegel sind unversehrt." CR>)>>

<ROUTINE LX-ISOLATE-MONITOR ()
 <COND (,LX-MONITOR-OFF <TELL "Der Wähler steht weiterhin auf dem isolierten Wiedergaberücklauf." CR>)
       (T <SETG LX-MONITOR-OFF T>
        <TELL "Du drehst den Wähler an MIKROFON vorbei bis WIEDERGABERÜCKLAUF. Auf Sendung ändert sich nichts; an der Zeugenwiedergabe kannst du nun den Wiedergabekreis allein hören." CR>)>>

<ROUTINE LX-HEAR-MONITOR ()
 <COND (<NOT ,LX-MONITOR-OFF>
        <TELL "Du hörst nur das Summen des laufenden Mikrofons. Wähle im Leitungswählerraum den WIEDERGABERÜCKLAUF; diese Hörmuschel dient nur zum Abhören." CR>)
       (,LX-MONITOR-HEARD <TELL "Das Husten ist noch immer zu hören, dann der gleiche Schlag eine Umdrehung später." CR>)
       (T <SETG LX-MONITOR-HEARD T>
        <TELL "Eine alte Testplatte dreht sich auf dem Leitungsständer. Ein Husten und ein leises Tippen mit der Schuhspitze wiederholen sich genau eine Umdrehung später, obwohl das offene Mikrofon abgeschaltet ist. Du notierst, wie ein vollkommen zuverlässiger Zeuge eines Geräuschs über die Anwesenheit im Raum nichts aussagen kann." CR>)>>

<ROUTINE LX-RELEASE-RUN ()
 <COND (,LX-SERVICE-CUT <TELL "Der Prüftrennschalter hält das Prüfgerät weiterhin getrennt." CR>)
       (T <SETG LX-SERVICE-CUT T>
        <TELL "Die alte Schaltung schaltet mit einem Klick ab. Der kurze Weg vom Prüfständer zur Übergabenische ist frei. Der Schalter hat nichts mit der Luke unter dem Büro zu tun." CR>)>>

<ROUTINE LX-SEAL-AUDIT ()
 <COND (,LX-MARKED-ACCOUNTS <TELL "Das Zahnrad unter dem Dach steht bereits auf dem Exemplar der Arbeiter." CR>)
       (T <SETG LX-MARKED-ACCOUNTS T>
        <TELL "Du drückst den Stempel in unbenutztes Wachs und markierst dann das Exemplar des Besitzers mit Bleistift, damit die beiden nicht vertauscht werden können. Die Klemme im Vervielfältigungsraum kann sie nun nebeneinander halten." CR>)>>

<ROUTINE LX-READ-AUDIT ()
 <COND (<NOT ,LX-MARKED-ACCOUNTS> <TELL "Die Kopien sehen gleich aus. Markiere zuerst das Exemplar der Arbeiter mit dem Paketstempel; ein vertauschter Umschlag könnte sonst den ganzen Vergleich zunichtemachen." CR>)
       (,LX-AUDITED <TELL "Die beiden Spalten sind klar zu unterscheiden. Die eingespannte Beweissicherung muss nicht gestört werden." CR>)
       (T <SETG LX-AUDITED T>
        <TELL "Die andere Spalte wird lesbar. Das ist kein nie verdienter Lohn: Auf einem Blatt ist die Arbeit eines Mannes gutgeschrieben, auf dem anderen wird Vane dafür bezahlt. Du notierst die Zahl für die Arbeiter, getrennt vom Mordfall." CR>)>>

<ROUTINE LX-REGISTER-LISTENER ()
 <COND (,LX-SECOND-WITNESS <TELL "Du hast die Aussage bereits notiert, ohne das Gehörte als Sichtung auszugeben." CR>)
       (T <SETG LX-SECOND-WITNESS T>
        <TELL "Du notierst den genauen Satz einer Person auf dem Festland: \"Ich habe sie durch den ganzen Aufruf gehört.\" Darunter steht in kleinerer Schrift: \"Ich habe nicht gesagt, dass ich sie gesehen habe.\" Beides ist wichtig." CR>)>>

<ROUTINE LX-CLEAR-RISER ()
 <COND (,LX-RISER-OPEN <TELL "Der Verschluss ist gelöst und die schmale Treppe offen." CR>)
       (T <SETG LX-RISER-OPEN T>
        <TELL "Die schmale Treppe verbindet nun das Hörerprotokoll mit dem Dach, ohne durch den Schlafraum zu führen." CR>)>>

<ROUTINE LX-SEAL-COPIES ()
 <COND (<NOT <AND ,LX-AUDITED ,LX-MONITOR-HEARD>>
        <TELL "Die beiden Fächer warten auf unabhängige Untersuchungen. Prüfe die Wiedergabe in der Zeugenabhöre und vergleiche die Lohnkopien im Vervielfältigungsraum, bevor du sie versiegelst." CR>)
       (,LX-SEALED <TELL "Beide Umschläge halten. Du könntest sie im Beisein eines Zeugen wieder öffnen, musst es aber nicht." CR>)
       (T <SETG LX-SEALED T> <SCORE-UPD 3>
        <TELL "Ein Umschlag nimmt das Ergebnis der Abhörprüfung auf, der andere den Durchschlag der Arbeiter. Keines muss sich hinter dem anderen verstecken. Beide können Saint Bride in verschiedenen Händen verlassen." CR>)>>

<ROUTINE LX-CODA ()
 <COND (,LX-SEALED
        <TELL "Beim ersten Licht holt die Genossenschaft ihr gestempeltes Paket ab. Die Polizistin nimmt ein anderes. Sie fragt, wer die Papiere sortiert hat. Zwei Menschen sagen, dass sie es waren, und beide haben recht." CR>)>>

<ROUTINE LX-EBB-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Eine Bleiskala mit handgeschnittenen Kerben. An jeder Kerbe ist der Draht beiseitegebürstet, außer an der Marke für 9:20 Uhr." CR>)
       (<VERB? READ> <TELL "Der Wachmann maß um 9:20 Uhr einen Wasserstand von zwei Fuß über normal. Mit einem gewöhnlichen Lotsenboot hätte zu dieser Zeit niemand den Sender erreichen können." CR>)>>



<ROUTINE LX-BOATHOOK-RACK-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <TELL "Ablage und Stütze bilden ein Gestell. Ein neues Seil hält den geteerten Bootshaken an zwei Stellen fest; sein dünnes Ende zeigt die Helling hinunter." CR>)
       (<VERB? RUB MOVE TAKE>
        <TELL "Das Gestell ist an die Wand geschraubt. Die neue Verschnürung ist straff; das Salz hatte noch keine Zeit, in das Seil einzudringen." CR>)>>

<ROUTINE LX-DRYSLIP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Block ist auf beiden Seiten an die Laufbahnen gekettet; kein Boot kann zu Wasser gelassen werden, ohne eine zweite Kette zu bewegen." CR>)
       (<VERB? MOVE> <TELL "Die beiden Ketten klingen in unterschiedlichen Tonhöhen. Ihre Vorhängeschlösser wurden bei trockenem Wetter vor dem Sturm angebracht." CR>)>>


<ROUTINE LX-TIDEHOUSE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Rollen beschreiben einen Gezeitenstreifen mit einer unabhängigen Uhr. Auf dieser Spur ist der Wasserstand vom Geräusch getrennt erfasst." CR>)
       (<VERB? READ>  <LX-TIDE-TRACE>)>>

<ROUTINE LX-STEPS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Auf der Trommel liegt gewöhnlicher Kupferdraht, der den Gezeitenschreiber mit dem Sender verbindet." CR>)
       (<VERB? SPIN> <TELL "Hier läuft nichts auf Lack. Die Trommel gibt einen leisen Glockenton von sich, als ihre lose Rastnase die Stütze passiert." CR>)>>

<ROUTINE LX-MORTAR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Absatz ist schmal. Die Lampe konnte nur jemand bedienen, der auf dem überdachten Gang stand." CR>)
       (<VERB? LOOK-BEHIND> <TELL "Eine Kerbe lässt das Lampenkabel hindurch, ohne dass der Verschluss offen bleiben muss. Vom Wasser aus verrät ein grünes Licht kaum, wer ein Gesicht erkennen kann." CR>)>>

<ROUTINE LX-DRYSTEP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Öse ist kräftig genug für ein Boot, das doppelt so groß ist wie das übliche Postboot. Der Bolzen ist neu, die Farbe abgenutzt." CR>)
       (<VERB? KNOCK> <TELL "Der Klang wandert durch den trockenen Felsabsatz. Wer hier ein Boot heranzog, konnte sich im Lager bemerkbar machen, aber nicht über ein offenes Studiomikrofon." CR>)>>

<ROUTINE LX-DUBBING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Kontakt trägt die Gravur AUX. Er glänzt, der Studiokontakt darüber nicht." CR>)
       (<VERB? RUB> <TELL "Weiße Farbe von den Buchstaben bleibt an deinem Ärmel. Die neuere Gravur lautet WIEDERGABERÜCKLAUF: der Rückweg für ein Grammofon, nicht für eine sprechende Person." CR>)>>

<ROUTINE LX-RUSH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Rahmen hält altes Rosshaar, mit dem sich ein Ventil oder eine ungünstig platzierte Uhr dämpfen lässt." CR>)
       (<VERB? SEARCH> <TELL "Zwischen Rahmen und Rosshaar liegt ein blauer Papierring. Er markiert ein Einsatzzeichen, das sich bei jeder Drehung im gleichen Winkel wiederholt." CR>)>>

<ROUTINE LX-SILENCE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Lackrohling ohne Etikett in der Mitte. Der gefederte Finger ist ein Bleistift; eine Nadel würde viel feinere Spuren hinterlassen." CR>)
       (<VERB? SPIN> <TELL "Die flache Rille zieht den Bleistift jedes Mal um genau dasselbe Stück herum. So ließe sich bei beliebig vielen Wiedergaben eine Unterbrechung an genau derselben Stelle wiederholen." CR>)>>

<ROUTINE LX-SELECTOR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die leere Stellung ist stumm. Damit lässt sich das Wiedergabegeräusch mit dem Raumgeräusch vergleichen, ohne etwas zu senden." CR>)
       (<VERB? SPIN>  <LX-ISOLATE-MONITOR>)>>

<ROUTINE LX-ECHO-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das stromlose Mikrofon in der Haube kann in diesem Zustand kein Signal in die Leitung geben." CR>)
       (<VERB? MOVE> <TELL "Du hebst die Haube an. Darunter führt ein Kabel direkt zu sich selbst zurück. Der Weg für eine übertragene Stimme muss anderswo liegen." CR>)>>

<ROUTINE LX-REED-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Auf dem Schaft sind zwei Stimmmarken aufgedruckt. Das ist keine Schiffspfeife; sie prüft das schmale Sprachfrequenzband." CR>)
       (<VERB? LISTEN> <TELL "Eine Zunge im gegenüberliegenden Rohr antwortet auf den Wind, die Pfeife selbst aber nicht. Das Geräusch unter dem Aufruf muss nicht von einem Mikrofon gekommen sein." CR>)>>

<ROUTINE LX-JOIN-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Lotrest blieb zurück, als ein loser Draht dauerhaft befestigt wurde. Auf einer Seite trägt er die orange Farbe der Bauarbeiter von letzter Woche." CR>)
       (<VERB? RUB> <TELL "Er ist vom heutigen Strom noch warm. Das andere Ende dieser Leitung wird vom Antrieb des Aufnahmegeräts gespeist, nicht vom Schrankverstärker." CR>)>>

<ROUTINE LX-ECHOPORT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Über die befestigte Hörmuschel lässt sich jede gewählte Quelle abhören, ohne sie zu senden. Ihre Rücklaufbuchse ist mit MONITOR beschriftet." CR>)
       (<VERB? LISTEN>  <LX-HEAR-MONITOR>)>>

<ROUTINE LX-SUMP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Stift wurde festgebunden statt eingebaut. Seine Karte nennt eine Belastungsgrenze und verzeichnet zwei abgescherten Vorgänger." CR>)
       (<VERB? READ> <TELL "Der letzte Bruch wurde um 9:23 Uhr vermerkt. Was vorher am Kabelweg entlangschrammte, hat diese Pumpe nicht angehalten." CR>)>>

<ROUTINE LX-PLASTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Kalksplitter an der Rille sind alt und bröckeln leicht. An einer Kante sitzt ein sauberer diagonaler Splitter." CR>)
       (<VERB? RUB> <TELL "Von fast der ganzen Wand fällt weißer Staub; nur der diagonale Splitter hängt in rotem Lack fest. An diesem Gang könnte man sich eine Schulter stoßen, aber nicht die Wunde oben zuziehen." CR>)>>

<ROUTINE LX-LOOP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die stromführenden Kabel haben gerade genug Spiel, um sich durch ihre eigene Wärme zu verschieben." CR>)
       (<VERB? RUB> <TELL "Die langen hellen Streifen liegen auf Hüfthöhe, als hätte jemand hier beim Abbiegen einen langen Gegenstand abgestützt." CR>)>>

<ROUTINE LX-SPLICE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Diese Zunge lässt eine eiserne Brandschutzwand in den Durchgang fallen, wenn ein Gummikabel Feuer fängt." CR>)
       (<VERB? MOVE> <TELL "Du spürst am Griff, wie die Brandschutzwand dagegenhält. Ein Vorhängeschloss der Versicherung hält sie oben fest; das ist keine Verbesserung." CR>)>>

<ROUTINE LX-RACK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die beiden Wartungsdrähte tragen verschiedenfarbige Fäden und treffen an gegenüberliegenden Seiten der Bürouhr ein." CR>)
       (<VERB? READ> <TELL "Die Aufnahmeleitung ist rot; das Tuch beim kurzen Spannungseinbruch trägt blaue Fasern. Beides kann nicht denselben Fehler belegen." CR>)>>

<ROUTINE LX-WALLCODE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Nagelende steht auf einer vom Schreiner eingeritzten Linie." CR>)
       (<VERB? RUB> <TELL "Die gemessene Verdrehung ist kleiner als die Breite des Rauschens bei elf Volt. Die Treppe hat sich heute Abend nicht gesetzt; die Büroluke lässt sich normal bedienen." CR>)>>

<ROUTINE LX-ROLLUP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die gelbe Kopie soll nach der Rückgabe eines Werkzeugs entfernt werden." CR>)
       (<VERB? LOOK-UNDER> <TELL "Um zwanzig nach neun wurde der Schlüssel zurückgelegt; daneben steht das Kürzel M. Die oberste Zahl wurde durchgestrichen, diese nicht. Jemand erwartet offenbar, dass der lange weiße Eintrag alle Aufmerksamkeit bekommt." CR>)>>

<ROUTINE LX-RETURNKEY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Er trennt das Prüfgerät, ohne den Sender stillzulegen. Der Grundriss zeigt auf dieser Seite einen kurzen Weg durch die Übergabenische." CR>)
       (<VERB? PUSH>  <LX-RELEASE-RUN>)>>

<ROUTINE LX-CHARTROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Verzeichnis führt geschuldete Beträge nach Zimmernummer und Familie auf, nicht nach Personalnummer." CR>)
       (<VERB? READ> <TELL "Der Betrag für Mercers Vater wurde nie in die Spalte der bezahlten Löhne übertragen. Seine Zimmernummer steht auch im jüngeren Wartungsplan." CR>)>>

<ROUTINE LX-FLAPDOOR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Front ist mit einer alten Schraube befestigt. Die einzelne Linie darauf entspricht einer Tasche an der Innenseite." CR>)
       (<VERB? MOVE> <TELL "Hinter der Leiste liegt ein nummerierter Lohnbeleg. Ein wenig Druck genügte, um ihn hervorzubringen; man brauchte keinen Schlüssel. Auch die falsche Person hätte ihn finden können." CR>)>>

<ROUTINE LX-DESKAPRON-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die beiden verbundenen Platten erlauben es, gleichzeitig Kopien anzufertigen, ohne die Zeugen auszutauschen." CR>)
       (<VERB? SPIN> <TELL "Ein links eingelegtes Blatt gelangt in die Schublade des Besitzers, eines von rechts zur Genossenschaft. Der rechte Anschlag wurde zuerst eingerichtet." CR>)>>

<ROUTINE LX-SACK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Eine Rechnung berechnet den Behälter, die andere die Stunden für seine Reparatur." CR>)
       (<VERB? READ> <TELL "Die Reparaturrechnung ist noch nicht unterschrieben. Vane wies den Verwalter an, beide Beträge in Rechnung zu stellen, aber nur den ersten zu bezahlen." CR>)>>

<ROUTINE LX-UNIONSEAL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Stempelfläche zeigt ein Zahnrad unter einem Dach: das Siegel, mit dem die Arbeiter gemeinsame Einkäufe kennzeichneten." CR>)
       (<VERB? PUSH>  <LX-SEAL-AUDIT>)>>

<ROUTINE LX-FORM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Urkunde enthält eine eigene Bestimmung für Geräte zum Schrottwert. Der Geräteplan nennt weniger Namen als die Zimmer." CR>)
       (<VERB? READ> <TELL "Der Sender sollte nicht sofort verstummen. Der Käufer wollte, dass die Arbeiter die Rückgewinnung des Kupfers unbezahlt zu Ende bringen, unter dem alten Wochenlohn." CR>)>>

<ROUTINE LX-ENAMEL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Schale hat eine Delle am inneren Rand. Der äußere Sims gehört zum Wartebereich, nicht zum Büro." CR>)
       (<VERB? LOOK-UNDER> <TELL "Fingernagelkratzer zählen die Wochen, in denen gewöhnliche Arbeiter nichts erhielten. Niemand schrieb einen Namen dorthin, wo der Besitzer ihn von innen lesen konnte." CR>)>>

<ROUTINE LX-PLAIN-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Klemme kann beide Lohnkopien nebeneinander halten, ohne die Spalten zu vermischen." CR>)
       (<VERB? OPEN>  <LX-READ-AUDIT>)>>

<ROUTINE LX-CANVAS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der freie Schlitz zeigt zum Anleger und zu den Wellen. An seinen Rändern siehst du, wo jemand ihn während einer langen Wache offen gehalten hat." CR>)
       (<VERB? OPEN> <TELL "Von hier sieht man den Hauptanleger, aber nicht die Bürofenster. Eine Person könnte wahrheitsgemäß das ganze Ufer beobachtet und einen Weg durchs Gebäude übersehen haben." CR>)>>

<ROUTINE LX-QUERY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Für den nächtlichen Aufruf wurde keine Rufnummer ausgegeben. Die Kordel ist zu sauber für einen alten Wartungszettel." CR>)
       (<VERB? READ> <TELL "Auf dem Zettel steht: AM EMPFÄNGER BEZEUGT. Eine Person auf dem Festland hörte alles, was gesendet wurde; gesehen hat sie überhaupt nichts." CR>)>>

<ROUTINE LX-KETTLE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Dellen liegen auf einer Linie mit den nassen Mänteln, die im Schutzraum hängen." CR>)
       (<VERB? RUB> <TELL "Zwei Dellen sind tief genug, um eine Haarnadel festzuhalten. Hier warteten Menschen und suchten Schutz; der Tisch sollte kein Treffen verbergen." CR>)>>

<ROUTINE LX-PAD-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein gerader Schlitz neben der Naht wurde umgefaltet, um die Füllung zu verbergen." CR>)
       (<VERB? LOOK-UNDER> <TELL "Die Naht wurde mit weißem Operationsfaden geflickt. Die Hilfsbereitschaft der Ärztin hinterließ dieselben deutlichen Spuren, ob sie nun ein Geheimnis verbarg oder nicht." CR>)>>

<ROUTINE LX-WICKETS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Hier hingen Nachrichten, die niemand mehr die ganze Treppe hinauftragen wollte." CR>)
       (<VERB? SEARCH> <TELL "Am gebogenen Ende ist eine Kreidezahl erhalten: Ein Umschlag wartete für Tomas, bevor das Festland anrief. Darüber, wen er anrief, steht dort kein Wort." CR>)>>

<ROUTINE LX-WASH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Tücher wurden ohne Seife ausgespült. Das unterste ist so gefaltet, dass sein Rand den Boden nicht berührt." CR>)
       (<VERB? RUB> <TELL "Der ausgespülte Rand klebt leicht. Hier wurde gewöhnliches Verbandsmaterial gereinigt, nicht hastig ein Metallinstrument abgewaschen." CR>)>>

<ROUTINE LX-ENVELOPE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Umschlag wurde an die Praxis der Ärztin adressiert und dann zur Wand gedreht." CR>)
       (<VERB? LOOK-BEHIND> <TELL "Dahinter liegt ein sauberes halbes Blatt Löschpapier. Ruths Initialen sind im Abdruck zu sehen; die Mitteilung war schon geschrieben, als sie die Küche verließ." CR>)>>

<ROUTINE LX-WITNESSLIST-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Zwei Spalten tragen die Überschriften „gehört“ und „gesehen“. Die zweite ist fast leer." CR>)
       (<VERB? READ>  <LX-REGISTER-LISTENER>)>>

<ROUTINE LX-WALKFAST-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Klampe hält ein Abspannseil in flachem Winkel, wo Salz gewöhnlich die Farbe vom Metall löst." CR>)
       (<VERB? RUB> <TELL "Das Blei verstärkt nicht das Dach. Es dämpft das Klopfen, damit es im Schneideraum nicht zu hören ist." CR>)>>

<ROUTINE LX-ICECHUTE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Becher trägt außen eine Skala. Die Markierungen sind groß genug, um sie von der Signalplattform abzulesen." CR>)
       (<VERB? READ> <TELL "Um neun wäre der Messbecher übergelaufen. Ein leiser Huster auf der Aufnahme konnte durch kein offenes Fenster auf diesem Deck hörbar gewesen sein." CR>)>>

<ROUTINE LX-LATTICE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Baumwolle ist durch drei Löcher gezogen und zeigt die Windrichtung, ohne dass man den losen Draht der Wetterfahne betrachten muss." CR>)
       (<VERB? RUB> <TELL "Der äußere Streifen springt nach Westen, doch der innere bewegt sich kaum. Der Wind im Abhörkreis kommt von einer anderen Quelle." CR>)>>

<ROUTINE LX-CONDOR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Hülse hat sich gelöst, aber die Leitung hält. Ihre Bewegung ist unter Deck zu hören." CR>)
       (<VERB? LISTEN> <TELL "Unter Belastung klickt sie nur einmal und klingt dann aus. Die Wiederholung unter dem Aufruf kam nicht von einer schlingernden Antenne." CR>)>>

<ROUTINE LX-LEVER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Eine Feder schließt die Blende über der Lampe. Sie kann auch einen dunklen Bereich schützen, ohne einem Schiff draußen ein Signal zu geben." CR>)
       (<VERB? PUSH> <TELL "Der Lichtblitz streicht über den überdachten Gang. Vom Schlafraum aus konnte jemand die Lampe beobachten, ohne zu sehen, wer auf der Antennenplattform stand." CR>)>>

<ROUTINE LX-RAINRAIL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Auf dem flachen Teil der Reparatur ist Platz für einen Stiefel. Wer zu schnell geht, hinterlässt eine Schleifspur mit dem Absatz." CR>)
       (<VERB? RUB> <TELL "Die Reparatur ist glatt bis auf eine frische halbmondförmige Spur. Sie passt zu einem sich drehenden Stiefel, nicht zu einem vom Dach gefallenen Instrument." CR>)>>

<ROUTINE LX-RISER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Dieser Verschluss steuert den Laden der schmalen Treppe hinter dem öffentlichen Hörerprotokoll, nicht den Mordgang." CR>)
       (<VERB? MOVE>  <LX-CLEAR-RISER>)>>

<ROUTINE LX-SOAK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Klotz ist leicht genug, um Bewegungen an den Drähten hörbar zu machen." CR>)
       (<VERB? KNOCK> <TELL "Der dünne Klang trägt von hier zur Abfalltreppe, nicht zum Studio. Auf dem Sender gibt es Wege, die an keinem Mikrofon vorbeiführen." CR>)>>

<ROUTINE LX-SPINE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Ordner trennt eine freiwillige Aussage von unabhängigen Messungen." CR>)
       (<VERB? READ> <TELL "Auf der wiederverwendeten Karte steht die Behauptung vor der Zeit. Dein nummeriertes Verzeichnis hält es umgekehrt." CR>)>>

<ROUTINE LX-TAGSTAMP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Stempel kennzeichnet ein Paket als versiegelt, ohne dass jemand seinen Inhalt lesen muss." CR>)
       (<VERB? PUSH> <TELL "Du prüfst den festen Teil des Siegels. Er hinterlässt einen sauberen Ring: Die Kopie für die Polizei könnte hier verschlossen bleiben, während die der Arbeiter lesbar bleibt." CR>)>>

<ROUTINE LX-LIFTBENCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Stütze lässt sich zur Tür ausschwenken. Sie wurde für jemanden bereitgestellt, der rasch hinausmuss." CR>)
       (<VERB? MOVE> <TELL "Sie hebt sich ohne Quietschen. Von hier muss niemand durch die oberen Räume geführt werden, nur um die Wahrheit zu sagen." CR>)>>

<ROUTINE LX-ROPECROSS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Schnur ermöglicht zwei getrennte Bündel für Menschen, die während der Arbeit Beweise ablegen." CR>)
       (<VERB? MOVE> <TELL "Du ziehst genug Schnur für zwei Umschläge heraus. Eine wird vom Staub grau. Die frische kann um das Paket für die Polizei." CR>)>>

<ROUTINE LX-BOXSLOT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein offenes Fach ist mit ZEUGE beschriftet, das andere mit KONTEN. Hier können Tatsachen festgehalten werden, ohne sie an dieselbe Anschuldigung zu binden." CR>)
       (<VERB? OPEN>  <LX-SEAL-COPIES>)>>

<ROUTINE LX-SLAT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Formular fragt getrennt danach, was eine Person getan, gehört und gesehen hat. Für Erinnerungen anderer gibt es kein Feld." CR>)
       (<VERB? READ> <TELL "Auf der Rückseite schrieb eine fremde Hand: „Ich weiß, wie eine Stimme aus einem Lautsprecher klingt.“ Auf diese Annahme verließen sich die Lügen von heute Abend." CR>)>>

<ROUTINE LX-COLDWALK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Schallschutz hält Luft ab und lässt Schwingungen durch den Boden. Er ist älter als der Senderbetrieb." CR>)
       (<VERB? RUB> <TELL "Die Kontur dahinter trägt auf beiden Seiten dasselbe schwache Summen. Nicht alles, was das Ohr nicht hört, wird auch in der Leitung blockiert." CR>)>>

<ROUTINE LX-RAINCHECK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Winde bewegt ein Paket nur zum nächsten Vorsprung. Die Seeseite ist erst bei der Morgenwache erreichbar." CR>)
       (<VERB? SPIN> <TELL "Das Seil hebt sich einen Zoll und bleibt stehen. So lassen sich die Papiere trocken halten; für niemanden auf Saint Bride ist das heute Nacht ein Fluchtweg." CR>)>>

<ROUTINE LX-ANNEX-CHOICES ()
 <COND
 (<EQUAL? ,HERE ,LX-SPINE>
  <CHOICE "last-broadcast.annex.spine.examine" "Den Aktenrücken untersuchen" "untersuche aktenrücken" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.spine.act" "Den Aktenrücken lesen" "lies aktenrücken" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.spine.south" "Zum Schlafraum gehen" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>
 <RFALSE>>


;"Main station and investigation."
<SYNTAX TELL OBJECT (FIND ACTORBIT) (IN-ROOM) FROM OBJECT = V-TELL>
<SYNTAX TURN OBJECT = V-SPIN>
<SYNTAX LISTEN = V-LB-LISTEN>
<SYNTAX LOOK THROUGH OBJECT = V-LOOK-INSIDE>
<GLOBAL LB-PEN-STILL <>>

<ROUTINE V-LB-LISTEN ()
	<COND (<HERE? LB-LANDING>
		<TELL "Eine Welle läuft zwischen den Planken aus. In den wenigen Sekunden vor der nächsten hören Sie " THE ,LB-STATION-CLOCK " Ticken." CR>)
		(<HERE? LB-HALL>
		<TELL "Tropfen fallen von den Ölfellen. Der Hallenlautsprecher, der Adas Stimme trug, ist jetzt still." CR>)
		(<HERE? LB-STUDIO>
		<TELL "Ruth schluckt ihre Stimme einen Schritt von ihren Lippen. Sie können Ihren eigenen Atem besser hören als das Meer." CR>)
		(<HERE? LB-CONTROL>
		<TELL "Die Racks geben ein dünnes elektrisches Brummen ab. Nichts kommt vom Grammophonlautsprecher." CR>)
		(<HERE? LB-OFFICE LB-PASSAGE> <LB-HATCH-AUDIO>)
		(<HERE? LB-GENERATOR>
		<TELL "Der Diesel prallt stetig, ein loser Kragen am Kabelkanal klappert, während der Regler die Last aufnimmt. Der Schall läuft entlang des Kanals nach Norden." CR>)
		(T <TELL "Man hält einen Moment still. Nichts erhebt sich über die gewöhnlichen Geräusche der Station." CR>)>
	<RTRUE>>

<ROUTINE LB-KITCHEN-LOOK (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Edith Shaw sitzt am Küchentisch der Station. ">
		<COND (<NOT <IN? ,LB-BLUE-CUP ,LB-KITCHEN>>
		       <TELL "Der Becher hinterließ einen blassen Ring im Holz. ">)>
		<COND (<FSET? ,LB-BAG ,OPENBIT> <TELL "Ihre Arzttasche steht neben ihr offen.">)
			(T <TELL "Ihre Arzttasche ist geschlossen.">)>
		<TELL " Im Osten liegt die Halle, im Westen der Telegrafenraum." CR> <RTRUE>)>>

<ROUTINE LB-ARCHIVE-LOOK (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Regale voller nummerierter Platten riechen nach feuchtem Karton. Auf dem Lesetisch liegt ">
		<COND (<FSET? ,LB-SLEEVE ,OPENBIT> <TELL "eine offene Plattenhülle abseits der anderen.">)
			(T <TELL "eine einzelne Plattenhülle abseits der anderen.">)>
		<TELL " Der einzige Ausgang führt nach Westen zurück in den Schneideraum." CR> <RTRUE>)>>

<ROUTINE LB-CUTTING-LOOK (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Warmer Lack riecht nach Birnenbonbons. ">
		<COND (<FSET? ,LB-CUTTER ,OPENBIT> <TELL "Die Inspektionsabdeckung der Schneidemaschine steht offen.">)
			(T <TELL "Die Schneidemaschine steht unter ihrer Inspektionsabdeckung.">)>
		<TELL " Das Register steht neben einem Lackspan. Im Süden liegt der Kontrollraum; eine Tür im Osten führt ins Archiv." CR> <RTRUE>)>>

<ROUTINE LB-CONTROL-LOOK (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
		<TELL "Orange glühende Röhren erwärmen die Luft. ">
		<COND (<AND <IN? ,LB-STYLUS ,LB-PLAYER> <IN? ,LB-DISC ,LB-PLAYER>>
			<TELL "Neben dem Umschalter steht das abspielbereite Grammofon.">)
			(T <TELL "Das Grammofon steht neben dem Umschalter.">)>
		<TELL " Das Studio liegt im Westen. Türen führen nach Norden in den Schneideraum und nach Süden in die Werkstatt." CR> <RTRUE>)>>

<ROUTINE LB-STATION-CLOCK-F ()
	<COND (<VERB? EXAMINE READ>
		<TELL "Salz hat den Rand aufgehellt, aber das Glas schützt noch das Zifferblatt. Die Stationsuhr läuft: 9:35 Uhr. Ihr Federwerk hängt nicht vom Generator ab. Um 9:17 Uhr hörtest du den Aufruf beginnen; um 9:21 Uhr fand Ruth Vane. Beide Zeiten stehen in deinem Fallbuch." CR>
		<RTRUE>)
		(<VERB? LISTEN> <TELL "Unter dem Wind hörst du sie ticken, gleichmäßig wie einen Puls. Wer sie aufzieht, hat sie schon durch schlimmere Nächte gebracht." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Die Salzkruste ist körnig unter den Fingern und schuppen vom Rand weg. Das Glas darunter ist kalt und innen perfekt trocken." CR> <RTRUE>)
		(<VERB? KNOCK> <TELL "Das Glas antwortet mit einem dumpfen Klopfen. Der Sekundenzeiger stockt nicht einmal." CR> <RTRUE>)
		(<VERB? SPIN WIND> <TELL "Es gibt keinen Schlüssel in dem Gehäuse, und die Uhr braucht keine Hilfe von Ihnen." CR> <RTRUE>)>>
<ROUTINE LB-CASEBOOK-F ()
	<COND (<VERB? EXAMINE READ>
		<TELL "Das Fallbuch hat zwei Spalten: gehört und gesehen. Um 9:17 Uhr begann der Aufruf; um 9:21 Uhr wurde Vane gefunden. Deine Hörnotiz lautet: zwei Huster, dann „Selbst diese alte Insel kann sprechen lernen.“" CR>
		<COND (,LB-CLOCK <TELL "Gemessen: Die Bürouhr zeigt eine Spannungsstörung an, keinen Todeszeitpunkt." CR>)>
		<COND (,LB-SOUND <TELL "Erneut gehört: Der Aufruf ist in einer Plattenrille erhalten." CR>)>
		<COND (,LB-PROVENANCE <TELL "Bestätigt: Randnummer, Dauer und Registereintrag identifizieren die Aufnahme." CR>)>
		<COND (,LB-ROUTE <TELL "Begangen: Der Wartungsweg führt am Studio vorbei." CR>)>
		<COND (,LB-WEAPON <TELL "Verglichen: Ein Messingrand, seine Kerbe und die Wunde stimmen überein." CR>)>
		<COND (,LB-TRACE <TELL "Verglichen: Blut in einem reparierten Absatz und der Abdruck im Gang stimmen überein." CR>)>
		<COND (,LB-RUTH-CLEARED <TELL "Geprüft: Die Sprecherin hielt die Heizungsleuchte für ein Zeichen der Liveübertragung." CR>)>
		<COND (,LB-EDITH-CLEARED <TELL "Geprüft: Der blutige Verband der Ärztin und die Aussage ihrer Patientin zum Zeitraum stimmen überein." CR>)>
		<COND (,LB-TOMAS-CLEARED <TELL "Geprüft: Die Prüfgruppen vom Festland belegen, dass der Telegrafist am Schlüssel war." CR>)>
		<COND (,LB-MOTIVE <TELL "Gelesen und beantwortet: Löhne, nie ausgegebene Anteile und die drohende Vernichtung der Konten." CR>)>
		<TELL "Die Notizen halten Beobachtungen fest, keine Urteile. Eine Rekonstruktion ordnet die gesicherten Fakten." CR> <RTRUE>)
		(<VERB? RECONSTRUCT> <LB-RECONSTRUCT>)>>
<ROUTINE GO ()
	<V-VERSION> <CRLF>
	<SETG COMPACT-ROOM-LISTS T>
	<SETG HERE ,LB-LANDING> <SETG VERBOSE T> <SETG LIT T>
	<SETG FUMBLE-PROB 0>
	<SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER>
	<MOVE ,WINNER ,HERE>
	<TELL "Ein Sturm hat Saint Bride abgeschnitten. Im Büro liegt Vane tot neben einer stehen gebliebenen Uhr. In deinem Fallbuch steht die Zeit seiner letzten Sendung." CR CR>
	<TELL D ,HERE CR>
	<V-LOOK> <MAIN-LOOP>>

<SYNTAX USE OBJECT ON OBJECT = V-USE-ON>
<SYNTAX USE OBJECT WITH OBJECT = V-USE-WITH>
<SYNTAX COMPARE OBJECT WITH OBJECT = V-COMPARE>
<SYNTAX RECONSTRUCT OBJECT = V-RECONSTRUCT>
<SYNTAX HINT = V-HINTS>
<SYNONYM HINT HINTS HELP>
<SYNTAX ACCUSE OBJECT (FIND ACTORBIT) (IN-ROOM) = V-ACCUSE>
<SYNTAX SHOW OBJECT TO OBJECT (FIND ACTORBIT) = V-SHOW>
<SYNTAX SHOW OBJECT AN OBJECT (FIND ACTORBIT) = V-SHOW>
<SYNTAX SHOW OBJECT (FIND ACTORBIT) (IN-ROOM) OBJECT = V-LB-SHOW-TO>
<SYNTAX TELL OBJECT (FIND ACTORBIT) (IN-ROOM) NACH OBJECT = V-TELL>
<SYNTAX CLIMB OBJECT (HELD HAVE) IN OBJECT = V-PUT PRE-PUT>
<SYNONYM USE BENUTZE VERWENDE>
<SYNONYM RECONSTRUCT REKONSTRUIERE>
<SYNONYM ACCUSE BESCHULDIGE>
<SYNONYM HINT HILFE TIPP HINWEIS>

<ROUTINE V-USE-WITH () <TELL "Dieses Werkzeug passt nicht zu diesem Mechanismus." CR>>
<ROUTINE V-USE-ON () <TELL "Das ist nicht das richtige Werkzeug für diesen Job." CR>>
<ROUTINE V-COMPARE () <LB-COMPARE>>

<GLOBAL HINT-KEY 0>
<GLOBAL HINT-LEVEL 0>

<ROUTINE SHOW-HINT (KEY ATTENTION DIRECTION INFERENCE)
    <COND (<EQUAL? ,HINT-KEY .KEY>
           <COND (<L? ,HINT-LEVEL 3>
                  <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>)
          (T
           <SETG HINT-KEY .KEY>
           <SETG HINT-LEVEL 1>)>
    <COND (<EQUAL? ,HINT-LEVEL 1> <TELL .ATTENTION CR>)
          (<EQUAL? ,HINT-LEVEL 2> <TELL .DIRECTION CR>)
          (T <TELL .INFERENCE CR>)>
    <RTRUE>>

<ROUTINE V-HINTS ()
 <COND (<AND <NOT ,LB-CLOCK> <HELD? ,LB-CHART>>
        <TELL "Die Kerbe im Spannungsdiagramm und die stehen gebliebenen Zeiger der Bürouhr könnten denselben Moment festhalten." CR>)
       (<NOT ,LB-CLOCK>
        <SHOW-HINT 1
           "Die Uhr auf dem Anleger läuft noch. In Vanes Büro steht eine andere Uhr still."
           "Im Generatorraum unter der Werkstatt zeichnet ein Gerät jede Spannungsschwankung auf."
           "Eine elektrische Uhr kann bei einem Stromausfall stehen bleiben. Das Spannungsdiagramm hält den Ausfall fest.">)
       (<AND <NOT ,LB-SOUND> <IN? ,LB-DISC ,LB-PLAYER> <IN? ,LB-STYLUS ,LB-PLAYER>>
        <TELL "Die Lackplatte liegt auf dem Teller. Die Abtastnadel sitzt im Tonabnehmer. Das Grammofon ist abspielbereit." CR>)
       (<NOT ,LB-SOUND>
        <SHOW-HINT 2
           "Du hast den sechsminütigen Aufruf gehört, aber noch nicht untersucht."
           "Östlich vom Schneideraum liegt das Archiv mit den Aufnahmen des Senders."
           "In der Plattenhülle im Archiv steckt eine Lackplatte. Auf der Werkbank liegt eine Abtastnadel für das Grammofon im Kontrollraum.">)
       (<NOT ,LB-PROVENANCE>
        <SHOW-HINT 3
           "Wer hat die Platte aufgenommen?"
           "Der Schneideraum führt ein Register aller Aufnahmen."
           "Die Nummer und die Laufzeit am Plattenrand haben eine Entsprechung im Aufnahmeregister.">)
       (<NOT ,LB-ROUTE>
         <COND (<FSET? ,LB-HATCH ,OPENBIT> <TELL "Unter der offenen Luke im Büro verläuft ein Gang, der am Studio vorbeiführt." CR>)
              (T <SHOW-HINT 4
           "Jemand erreichte das Büro, ohne durch das Studio zu gehen."
           "Eine verschraubte Luke verbindet zwei Räume."
           "Der Riegel der Luke hat vier Kanten wie die Öffnung im Wartungsschlüssel.">)>)
       (<NOT ,LB-WEAPON>
        <SHOW-HINT 5
           "Vane wurde mit einem schweren, runden Gegenstand geschlagen."
           "Im Schneideraum steht eine Maschine mit beweglichen Teilen."
           "Unter der Abdeckung der Schneidemaschine sitzt ein loses Gegengewicht. Sein Messingrand ist so breit wie Vanes Wunde.">)
       (<NOT ,LB-TRACE>
        <SHOW-HINT 6
           "Blut markiert den Wartungsgang."
           "Eine Zeugin besitzt reparierte Stiefel."
           "Am Rand des Abdrucks zeichnet sich der Umriss eines geflickten Absatzes ab.">)
       (<NOT ,LB-RUTH-CLEARED>
        <SHOW-HINT 7
           "Ruth war am Mikrofon, aber es war nicht ihre Stimme."
           "Ihre Aussage beruht auf einer roten Lampe neben dem Mikrofon."
           "An der Stimme und den zwei Hustern auf der Platte würde Ruth eine Probe wiedererkennen.">)
       (<NOT ,LB-EDITH-CLEARED>
        <SHOW-HINT 8
           "Edith behandelte einen Schnitt. Wessen Blut ist auf dem Verband?"
           "Ihre Arzttasche steht noch neben ihr."
           "Der blutige Verband in ihrer Tasche trägt eine Uhrzeit, aber keinen Namen. Edith weiß, wem die Wunde gehört.">)
       (<NOT ,LB-TOMAS-CLEARED>
        <SHOW-HINT 9
           "Tomas war am Telegrafen. Jemand war am anderen Ende."
           "Ein Beleg nennt einen Kontakt auf dem Festland."
           "Die Stempel auf dem Telegrafenbeleg decken den Zeitraum ab, in dem Tomas am Schlüssel gewesen sein will.">)
       (<NOT ,LB-MOTIVE>
        <SHOW-HINT 10
           "Ada hat einen Grund, aber ein Grund ist kein Beweis."
           "Das Lohnbuch im Archiv erzählt eine Geschichte."
           "Im Lohnbuch steht ein Name, der Ada mehr bedeutet als den anderen Zeugen.">)
       (,LB-RECONSTRUCTED <TELL "Die Rekonstruktion steht im Fallbuch. Wer Zugang, Tatwaffe und das Zeitfenster zusammenbringt, muss sich persönlich verantworten." CR>)
       (T
        <SHOW-HINT 11
           "Die Beweise sind vollständig."
           "Das Fallbuch kann rekonstruiert werden."
           "Im Fallbuch steht jetzt alles, was du für eine zusammenhängende Rekonstruktion brauchst.">)>>
<ROUTINE V-RECONSTRUCT () <TELL "Rekonstruieren Sie die Beweise in Ihrem Fallbuch." CR>>
<ROUTINE V-LB-SHOW-TO () <PERFORM ,V?SHOW ,PRSI ,PRSO> <RTRUE>>
<ROUTINE V-SHOW () <TELL "Du brauchst einen Zeugen, dem du das Beweisstück zeigen kannst." CR>>
<ROUTINE V-ACCUSE () <LB-ACCUSE>>

<ROUTINE LB-SLEEVE-F ()
	<COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,LB-SLEEVE> <NOT <EQUAL? ,PRSO ,LB-DISC>>>
               <TELL "In die Hülle passt genau eine flache Platte. Alles andere würde die Pappe knicken. Die Kante würde auf den Lack drücken." CR> <RTRUE>)
        (<VERB? EXAMINE READ SEARCH>
		<TELL "Eine steife Hülle, mit Bleistift als PROBE beschriftet. ">
		<COND (<FSET? ,LB-SLEEVE ,OPENBIT>
			<TELL "Ihre Klappe ist offen. ">
			<COND (<FIRST? ,LB-SLEEVE>
                       <TELL "Darin liegt: "> <PRINT-CONTENTS ,LB-SLEEVE> <TELL ".">)
                      (T <TELL "Sie ist leer.">)>)
			(T <TELL "Ihre Lasche ist fest zugefaltet.">)>
		<COND (<AND <IN? ,LB-LEDGER ,LB-ARCHIVE> <NOT <FSET? ,LB-LEDGER ,TOUCHBIT>>>
		       <TELL " Unter der Hülle ragt die Ecke eines Lohnbuchs hervor.">)>
		<CRLF> <RTRUE>)
		(<VERB? SMELL> <TELL "Feuchte Karton- und Bleistiftspäne." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Steife Karte, an den Ecken durch Handhabung erweicht." CR> <RTRUE>)
		(<VERB? LOOK-UNDER> <COND (<AND <IN? ,LB-LEDGER ,LB-ARCHIVE> <NOT <FSET? ,LB-LEDGER ,TOUCHBIT>>> <TELL "Unter der Hülle ragt die Ecke eines Lohnbuchs hervor." CR>) (T <TELL "Nichts als die vernarbte Spitze von " THE ,LB-READING-TABLE ,PERIOD>)> <RTRUE>)>>
<ROUTINE LB-DISC-F ()
	<COND (<AND <VERB? TAKE> <IN? ,LB-DISC ,LB-PLAYER>> <LB-STOP-PLATTER>)
		(<AND <VERB? ATTACK KICK> <EQUAL? ,PRSO ,LB-DISC>> <TELL "Es gibt nur eine Kopie dieser sechs Minuten. Sie halten sie intakt." CR> <RTRUE>)
		(<VERB? EXAMINE READ>
		<TELL "Eine Lackplatte auf Aluminium, sechzehn Zoll im Durchmesser. Randnummer A17; ein durchgehendes Band, etwa sechs Minuten bei der angegebenen Geschwindigkeit. Sie braucht das Grammofon im Kontrollraum und eine Abtastnadel. Der Rand ist abgesplittert, die Rille unbeschädigt." CR>
		<RTRUE>)
		(<VERB? PLAY> <LB-PLAY>)
		(<VERB? COMPARE> <LB-COMPARE>)
		(<VERB? SHOW> <LB-SHOW>)
		(<VERB? SMELL> <TELL "Ein schwacher Geruch nach Lack und nach dem Karton ihrer Hülle." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Du hältst sie am Rand, wie es jede Technikerin tun würde. Ein Daumen auf der Rille hinterließe einen Abdruck, den die Nadel abspielen würde." CR> <RTRUE>)
		(<VERB? LISTEN>
			<COND (<IN? ,LB-DISC ,LB-PLAYER> <LB-PLAY>)
				(T <TELL "Die Nut ist leise. Sie braucht eine Nadel und einen Drehteller." CR> <RTRUE>)>)
		(<VERB? SHAKE> <TELL "Man schüttelt nicht sechzehn Zoll Lack. Es würde wie Eis auf einem Teich knacken." CR> <RTRUE>)>>
<ROUTINE LB-WORKBENCH-F ()
	<COND (<VERB? EXAMINE SEARCH>
		<TELL "Ein Stück schwarzer Filz bedeckt eine Ecke, weit entfernt von den Brandspuren des Lötens.">
		<COND (<AND <IN? ,LB-STYLUS ,LB-WORKSHOP> <NOT <FSET? ,LB-STYLUS ,TOUCHBIT>>>
		       <TELL " Eine Saphir-Abtastnadel glitzert auf dem Filz.">)>
		<CRLF> <RTRUE>)
		(<VERB? SMELL> <TELL "Kolophoniumflussmittel und angesengter Lack." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Kleine Krater zeichnen das Holz dort, wo heißes Lot darauf gefallen ist." CR> <RTRUE>)
		(<VERB? KNOCK> <TELL "Werkzeuge springen und rasseln auf der Bank entlang. Der Filz in der Ecke rührt sich kaum." CR> <RTRUE>)
		(<VERB? LOOK-UNDER> <TELL "Unter der Bank befinden sich Kisten von Ersatzventilen, die in Stroh verpackt sind." CR> <RTRUE>)>>
<ROUTINE LB-STYLUS-F ()
	<COND (<AND <VERB? TAKE> <IN? ,LB-STYLUS ,LB-PLAYER>> <LB-STOP-PLATTER>)
          (<AND <VERB? TAKE> <NOT <FSET? ,PRSO ,TOUCHBIT>>>
           <COND (<EQUAL? <ITAKE> T> <TELL "Du hebst die Abtastnadel am Schaft auf. Die Spitze aus Saphir ist unversehrt." CR>)>
           <RTRUE>)
          (<VERB? EXAMINE>
		<TELL "Eine Saphir-Abtastnadel, getrennt von der Schneidnadel aufbewahrt, um eine kostspielige Verwechslung zu vermeiden. Ihr Saphir passt zum Tonabnehmer des Grammofons im Kontrollraum. Sie ist klein genug, um ein Vermögen zu verlieren." CR> <RTRUE>)
		(<VERB? USE-ON>
			<COND (<EQUAL? ,PRSI ,LB-PLAYER> <LB-MOUNT>)
				(T <TELL "Die Abtastnadel gehört an das Grammofon im Kontrollraum, nicht dorthin." CR> <RTRUE>)>)
		(<VERB? RUB> <TELL "Man hält den Daumen von der Saphirspitze. Der Stahlschaft ist kühl und fein gemacht." CR> <RTRUE>)
		(<VERB? SHAKE> <TELL "Es ist so leicht, dass man kaum spüren kann, wie es sich bewegt." CR> <RTRUE>)>>
<GLOBAL LB-RUNOUT <>>
<ROUTINE I-LB-RUNOUT ()
    <SETG LB-RUNOUT <>>
    <COND (<NOT <AND <IN? ,LB-DISC ,LB-PLAYER> <IN? ,LB-STYLUS ,LB-PLAYER>>> <RFALSE>)
          (<HERE? LB-CONTROL>
           <TELL "Die Nadel erreicht die Auslaufrille. Ein leises Klicken bei jeder Umdrehung. Die Feder arbeitet weiter, lange nachdem Ada verstummt ist." CR>)
          (<HERE? LB-STUDIO>
           <TELL "Durch die Tür zum Kontrollraum dringt ein Klicken, dann noch eins. Ruth zählt mit der Fingerspitze mit. „Die Seite ist zu Ende.“" CR>)
          (T <RFALSE>)>>

<ROUTINE LB-STOP-PLATTER ()
    <COND (,LB-RUNOUT
           <SETG LB-RUNOUT <>> <DISABLE <INT I-LB-RUNOUT>>
           <TELL "Sie heben den Tonabnehmer an und bremsen den Plattenteller, bevor Sie die Platte berühren." CR>)>
    <RFALSE>>

<ROUTINE LB-PLAYER-F ()
	<COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
		<TELL "Ein federgetriebenes Sendegrammofon. Die Leitung zum Sender ist getrennt, sodass jedes Experiment in diesem Raum bleibt." CR>
		<COND (<IN? ,LB-STYLUS ,LB-PLAYER> <TELL "Die Saphirnadel ist am Tonabnehmer befestigt." CR>)
			(T <TELL "Der Tonabnehmer ist leer; er nimmt die Abtastnadel aus der Werkstatt auf." CR>)>
		<COND (<IN? ,LB-DISC ,LB-PLAYER> <TELL "Die Lackplatte liegt auf dem Plattenteller." CR>)
			(T <TELL "Der Plattenteller ist leer; die Platte aus dem Archiv gehört darauf." CR>)>
		<COND (<AND <IN? ,LB-STYLUS ,LB-PLAYER> <IN? ,LB-DISC ,LB-PLAYER>> <TELL "Es ist abspielbereit." CR>)>
		<RTRUE>)
		(<VERB? USE-ON USE-WITH>
			<COND (<OR <AND <VERB? USE-ON> <EQUAL? ,PRSO ,LB-STYLUS>> <AND <VERB? USE-WITH> <EQUAL? ,PRSI ,LB-STYLUS>>> <LB-MOUNT>)
				(T <TELL "Nur die Abtastnadel aus der Werkstatt passt zum Tonabnehmer." CR> <RTRUE>)>)
		(<VERB? PLAY LISTEN> <LB-PLAY>)
		(<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,LB-PLAYER> <EQUAL? ,PRSO ,LB-STYLUS>> <LB-MOUNT>)
		(<AND <VERB? PUT-ON> <EQUAL? ,PRSI ,LB-PLAYER> <EQUAL? ,PRSO ,LB-DISC>> <PERFORM ,V?PUT ,LB-DISC ,LB-PLAYER> <RTRUE>)
		(<VERB? PUT PUT-ON>
			<COND (<EQUAL? ,PRSI ,LB-PLAYER>
				<COND (<NOT <EQUAL? ,PRSO ,LB-DISC>> <TELL "Nur die Scheibe gehört auf diese Platte." CR> <RTRUE>)>)>)
		(<VERB? OPEN CLOSE> <TELL "Die Platte bleibt offen; die Scheibe muss flach darauf liegen." CR> <RTRUE>)
		(<VERB? SPIN> <TELL "Man drückt die Platte. Sie dreht sich frei auf ihrer Spindel und kommt langsam zur Ruhe." CR> <RTRUE>)
		(<VERB? WIND> <TELL "Man gibt der Kurbel ein paar Umdrehungen, bis die Feder fest ist. Der Motor ist bereit, sobald eine Platte bereitliegt." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Maschinenöl und die schwache, staubige Süße von Schellack." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Der Plattentellerfilz ist weich und sauber. Jemand kümmert sich um diese Maschine." CR> <RTRUE>)>>
<ROUTINE LB-MOUNT ()
	<COND (<IN? ,LB-STYLUS ,LB-PLAYER> <TELL "Die Abtastnadel ist bereits montiert." CR>)
		(<NOT <AND <HELD? ,LB-STYLUS> <ACCESSIBLE? ,LB-STYLUS> <ACCESSIBLE? ,LB-PLAYER>>>
		<TELL "Du musst die Abtastnadel in der Hand halten und neben dem Grammofon stehen, um sie zu befestigen." CR>)
		(T <MOVE ,LB-STYLUS ,LB-PLAYER> <TELL "Du befestigst die Saphirnadel am Tonabnehmer. Sie bleibt am Grammofon, bis du sie wieder abnimmst. ">
			<COND (<IN? ,LB-DISC ,LB-PLAYER> <TELL "Das Grammofon ist abspielbereit." CR>)
				(T <TELL "Das Grammofon ist bereit für die Platte aus dem Archiv." CR>)>)>
	<RTRUE>>
<ROUTINE LB-PLAY ()
	<COND (<NOT <ACCESSIBLE? ,LB-PLAYER>> <TELL "Das Wiedergabegerät befindet sich im Kontrollraum." CR>)
		(<NOT <IN? ,LB-DISC ,LB-PLAYER>> <TELL "Lege zuerst die Platte aus dem Archiv auf das Grammofon." CR>)
		(<AND <NOT <IN? ,LB-STYLUS ,LB-PLAYER>> <HELD? ,LB-STYLUS>> <TELL "Der Tonabnehmer ist leer. Du trägst die Abtastnadel bei dir; befestige sie zuerst am Grammofon." CR>)
		(<NOT <IN? ,LB-STYLUS ,LB-PLAYER>> <TELL "Der Tonabnehmer ist leer. Hole die Abtastnadel aus der Werkstatt und befestige sie an " THE ,LB-PLAYER ,PERIOD>)
		(T <COND (<NOT ,LB-SOUND> <SCORE-UPD 3>)> <SETG LB-SOUND T>
        <SETG LB-RUNOUT T> <ENABLE <QUEUE I-LB-RUNOUT 2>>
		<TELL "Die Platte dreht sich. Adas Stimme bittet das Festland um Hilfe. Eine Möwe hustet zweimal; Ada sagt: „Selbst diese alte Insel kann sprechen lernen.“|Zwei Huster, dann dieser Satz: die Folge, die du im Fallbuch notiert hast, dreht sich nun unter einer Nadel. Später wiederholt ein Hänger die erste Silbe mit mechanischer Geduld. Diesen Aufruf gab es schon als Rille auf einer Platte, bevor er angeblich live gesprochen wurde.|In der Mitte markiert ein Bleistiftstrich den Beginn um 9:17 Uhr. Sechs Minuten würden die Stimme bis nach 9:22 Uhr tragen. Ruth im Studio könnte die Probe erkennen; das Aufnahmeregister kann ihre Herkunft belegen." CR>)>
	<RTRUE>>

<ROUTINE LB-BOARD-F ()
	<COND (<VERB? EXAMINE READ>
		<TELL "Die Sendetafel riecht nach frischem Lack. Sie nennt die Reihenfolge für heute Abend: 9:12 Uhr Stromtest; 9:16 Uhr Ruth verlässt das Büro; 9:17 Uhr Ada spricht; 9:21 Uhr Ruth findet Vane. Ruth schrieb den letzten Eintrag mit einer Hand, die nicht mehr zum Senden taugt. Die beiden öffentlichen Zeiten stimmen mit deinem Fallbuch überein." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Turpentin und neuer Lack. Die Tafel wurde heute beschriftet." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Der Lack ist immer noch schwach klebrig. Ihre Fingerspitze hinterlässt einen Abdruck neben der Zeile 9:17, und Sie wischen ihn mit Ihrem Taschentuch weg." CR> <RTRUE>)
		(<VERB? KNOCK> <TELL "Dünnes Sperrholz, hohl wie eine Trommel. Es klappert auf seinem Nagel." CR> <RTRUE>)
		(<VERB? LOOK-BEHIND> <TELL "Man kippt das Brett auf seinen Nagel. Dahinter ist nur ein blasserer Wandabschnitt, an dem früher ein älterer Hinweis hängte." CR> <RTRUE>)>>

<ROUTINE LB-OFFICE-CLOCK-F ()
	<COND (<VERB? EXAMINE READ>
		<TELL "Die Bürouhr zeigt 9:12 Uhr. Darunter steht: SYNCHRONUHR – NACH UNTERSPANNUNG VON HAND NEU STARTEN. Der Aufziehknopf ist unschuldig; diese Uhr hatte nie eine Feder. ">
		<COND (,LB-CLOCK <TELL "Das Spannungsdiagramm hat es erklärt: Die Zeiger datieren den Stromausfall um 9:12 Uhr, nicht den Tod." CR>)
			(T <TELL "Für ihre Zeit brauchst du einen unabhängigen Zeugen." CR>)>
		<RTRUE>)
		(<VERB? COMPARE> <LB-COMPARE>)
		(<VERB? LISTEN> <TELL "Eine elektrische Uhr wie diese sollte schwach summen, während sie läuft; diese ist still." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Das Bakelit-Gehäuse ist kühl und glatt unter der Hand." CR> <RTRUE>)
		(<VERB? KNOCK> <TELL "Man klopft auf das Glas. Die Hände rühren sich nicht." CR> <RTRUE>)
		(<VERB? SPIN> <TELL "Man lässt die Hände genau dort, wo sie sind. Bis etwas sie erklärt, sind sie Beweise." CR> <RTRUE>)>>

<ROUTINE LB-BODY-F ()
	<COND (<VERB? EXAMINE SEARCH>
		<TELL "Ein Schlag hinter das Ohr. Kein Kampf, keine lange Verfolgung. Der Körper ist in der Haltung eines Menschen erstarrt, der die Zukunft eines anderen unterschreibt. Ein Halbmond aus Messingstaub zeichnet die Wunde nach. Eine schmale Lücke unterbricht ihn. ">
		<COND (,LB-WEAPON <TELL "Das eingekerbte Messinggegengewicht hat die Spur hinterlassen. ">)
			(T <TELL "Was immer ihn verursachte, hatte eine entsprechende Kerbe am Rand. ">)>
		<COND (,LB-CLOCK <TELL "Die Bürouhr zeichnet den elektrischen Fehler auf; die Wunde gehört zum späteren Intervall." CR>)
			(T <TELL "Noch ist nicht erklärt, warum die Zeiger der Bürouhr stillstehen." CR>)>
		<RTRUE>)
		(<VERB? COMPARE> <LB-COMPARE>)
		(<VERB? SMELL> <TELL "Bay Rum und Zigarrenrauch, und darunter der flache, kupferhaltige Geruch, den Sie von der Tür bemerkt haben." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Seine Hand ist kalt, und die Finger haben begonnen sich zu versteifen." CR> <RTRUE>)
		(<VERB? MOVE PUSH> <TELL "Sie werden ihn nicht bewegen, die Polizei wird ihn wollen, wie er gefunden wurde, und Sie auch." CR> <RTRUE>)
		(<VERB? LOOK-UNDER> <TELL "Unter dem Stuhl befindet sich nur ein fallengelassener Füllfederhalter, dessen Kappe noch an ist." CR> <RTRUE>)
		(<VERB? KICK ATTACK MUNG STRIKE KISS> <TELL "Was immer du von Julian Vane hältst: Er kann sich dafür nicht mehr verantworten." CR> <RTRUE>)
		(<VERB? PUT-ON PUT> <COND (<EQUAL? ,PRSI ,LB-BODY> <TELL "Man legt nichts auf ihn, hält ein Exponat bis zur Wunde und vergleicht es stattdessen." CR> <RTRUE>)>)>>

<ROUTINE LB-MICROPHONE-F ()
	<COND
		(<VERB? LOOK-BEHIND> <TELL "Das Kabel führt durch ein Loch im Boden zurück. Die Lampe am Mikrofonkragen verrät dir nichts darüber, was am anderen Ende geschah." CR> <RTRUE>)
		(<VERB? EXAMINE>
		<TELL "Der Filz um das Mikrofon riecht nach altem Tabak. Eine rote Lampe leuchtet am Mikrofon. Ihr kleines Schild trägt die Aufschrift HEATER, nicht ON AIR. Sie zeigt an, dass das Mikrofon warm ist, nicht, dass eine Stimme den Sender erreicht. Ruth hat beides gleichgesetzt." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Du beugst dich näher. Aus dem warmen Gehäuse des Mikrofons kommt nur ein schwaches Ticken." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Das Gehäuse ist warm unter den Fingern, wärmer als alles andere im Studio." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Heißer Staub und angesengter Filz: der Geruch eines kleinen Heizelements, das stundenlang eingeschaltet blieb." CR> <RTRUE>)
		(<VERB? KNOCK>
			<TELL "Du klopfst auf das Schutzgitter. ">
			<COND (,LB-RUTH-CLEARED
				<TELL "Ruth wartet, bis das Klappern verstummt. „Du und ich haben das gehört. Wenn du wissen willst, ob das Festland es auch gehört hat, frag dort nach.“" CR>)
				(T <TELL "Ruth hebt einen Finger, wie sie wohl ihre Gäste zum Schweigen brachte. „Das Gitter ist warm. Früher genügte mir das.“ Sie dreht den Kragen, bis das Schild zu dir zeigt." CR>)>
			<RTRUE>)>>

<ROUTINE LB-SWITCH-F ()
	<COND
		(<VERB? LOOK-BEHIND> <TELL "Zwei stoffummantelte, mit Bleistift beschriftete Leitungen verschwinden im Gestell. Verschiedene Quellen, derselbe Draht hinaus aufs Meer." CR> <RTRUE>)
		(<VERB? EXAMINE READ>
		<TELL "Der Umschalter wählt MIC oder DISC unabhängig von der roten Heizlampe des Mikrofons. Er stand auf DISC. Ein Wachstupfer unter dem Schutzbügel belegt diese Stellung; ihn jetzt zu drehen verriete nichts über damals. Das Grammofon liefert die zweite Quelle." CR> <RTRUE>)
		(<VERB? TURN SPIN PUSH MOVE> <TELL "Der Sender ist getrennt. Du prüfst den Umschalthebel, ohne die Wachsmarke zu beschädigen: MIC und DISC sind unabhängig von der Heizlampe im Studio." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Der Bakelithebel ist glatt und kühl. Unter dem Schutzbügel fühlt sich das Wachs spröde an; ein unvorsichtiger Stoß würde es zerbröckeln." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Irgendwo im Rack dahinter tickt ein Relais einmal, dann ist es ruhig." CR> <RTRUE>)>>

<ROUTINE LB-CUTTER-F ()
	<COND (<VERB? EXAMINE SEARCH>
		<FSET ,LB-CUTTER ,OPENBIT>
		<COND (<IN? ,LB-WEIGHT ,LB-CUTTER> <TELL "Unter der geöffneten Abdeckung ruht ein loses Messinggegengewicht in einer Halterung." CR>)>
		<TELL "Die Schneidemaschine graviert Lack auf eine Aluminiumunterlage. Ihre Inspektionsabdeckung lässt sich ohne Werkzeug abheben. Das Register verzeichnet jede Aufnahme mit Randnummer und Dauer." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Warmes Maschinenöl und Lack, am stärksten um den Drehteller herum." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Stille. Der Motor ist an der Wand ausgeschaltet." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Das Stahlbett des Drehtellers ist kalt und glatt poliert." CR> <RTRUE>)
		(<VERB? SPIN> <TELL "Der schwere Drehteller bewegt sich ein Viertel des Weges unter der Hand und stoppt." CR> <RTRUE>)>>

<ROUTINE LB-REGISTER-F ()
	<COND (<VERB? EXAMINE READ>
		<TELL "Das Register liegt auf einem schrägen Pult neben der Schneidemaschine. Es enthält zwei Einträge: 8:10 Uhr, R. Bell, B03, zweiminütiger Mikrofontest, vernichtet; 8:40 Uhr, A. Mercer, A17, sechsminütiger Aufruf, abgeschlossen. Beide wurden geschnitten, bevor der Sturm die Antenne erreichte. ">
		<COND (,LB-PROVENANCE <TELL "Der Eintrag A17 stimmt mit der Platte überein, die du gehört hast." CR>)
			(T <TELL "Vergleiche die Platte nach dem Anhören mit diesem Register." CR>)>
		<RTRUE>)
		(<VERB? COMPARE> <LB-COMPARE>)
		(<VERB? RUB> <TELL "Gutes schweres Papier, rot liniert. Die Bleistifteinträge sind nicht verwischt." CR> <RTRUE>)
		(<VERB? LOOK-UNDER> <TELL "Unter dem Ständer befindet sich nur eine Schachtel mit Aluminiumrohlingen, die noch in ihrer Umhüllung sind." CR> <RTRUE>)>>

<ROUTINE LB-GENERATOR-F ()
	<COND
		(<VERB? LAMP-OFF> <TELL "Sie lassen das Schwungrad laufen. Die letzte Person, die das Licht in diesem Gebäude verloren hat, ist immer noch oben." CR> <RTRUE>)
		(<VERB? EXAMINE>
		<TELL "Der Generator vibriert auf seinen Gummifüßen und versorgt Lichter und Uhren. Akkumulatoren puffern den Sender; ein kurzer Spannungseinbruch kann eine Bürouhr anhalten, ohne den Sender verstummen zu lassen. Sein mechanisches Schreibgerät zeichnet die Spannung unabhängig von den elektrischen Uhren auf." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Ein tiefes, stetiges Schlagen, so regelmäßig, dass man aufhört, es zu hören, bis man zuhört. Darunter tickt das Aufzeichnungsgerät die Minuten ab." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Das Gehäuse ist heiß und vibriert. Deine Hand ist danach grau von öligem Ruß." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Diesel, heißes Öl und verbrannter Gummi." CR> <RTRUE>)
		(<VERB? KICK> <TELL "Du würdest nur deinen Fuß verletzen, und jedes Licht in der Station hängt an diesem Motor." CR> <RTRUE>)>>

<ROUTINE LB-CHART-F ()
	<COND (<AND <VERB? TAKE> <NOT <FSET? ,PRSO ,TOUCHBIT>>>
           <COND (<EQUAL? <ITAKE> T> <TELL "Du nimmst das Diagramm. In der Spannungskurve ist eine einzige tiefe Kerbe." CR>)>
           <RTRUE>)
          (<VERB? EXAMINE READ>
		<TELL "Das Spannungsdiagramm verzeichnet um 9:12 Uhr einen kurzen Abfall unter die Betriebsspannung der Uhr und um 9:13 Uhr wieder normale Versorgung. Danach bleibt sie konstant. Das mechanische Schreibgerät und die Stationsuhr stimmen überein. Die Zeiger im Büro erzählen eine andere Geschichte." CR> <RTRUE>)
		(<VERB? COMPARE> <LB-COMPARE>)
		(<VERB? SMELL> <TELL "Violette Schreibertinte und warmes Maschinenöl." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Das Papier ist glasiert, so dass die Tinte auf der Oberfläche liegt. Die Spur ist ziemlich trocken." CR> <RTRUE>)>>

<ROUTINE LB-STAIN-F ()
	<COND (<VERB? EXAMINE SEARCH>
		<COND (<NOT ,LB-STAIN-SEEN> <SCORE-UPD 2>)> <SETG LB-STAIN-SEEN T> <TELL "Aus der Nähe riecht der feuchte Stein nach heißem Gummi. Der Fleck ist ein Absatzabdruck in verdünntem Blut und weist von der Büroluke weg. Eine quadratische Reparatur verläuft schräg über seinen Rand und hinterlässt eine charakteristische rautenförmige Aussparung. ">
		<COND (,LB-TRACE <TELL "Die reparierte Ferse von Adas Stiefeln füllt sie genau aus." CR>)
			(T <TELL "Die Spur ist genau genug, um sie mit einem echten Absatz zu vergleichen, statt sich nur eine ähnliche Form vorzustellen." CR>)>
		<RTRUE>)
		(<VERB? COMPARE> <LB-COMPARE>)
		(<VERB? SMELL> <TELL "Nasser Stein, und darunter etwas schwach Metallisches." CR> <RTRUE>)
		(<VERB? RUB KICK> <TELL "Du hältst Abstand. Ein verwischter Abdruck nützt niemandem." CR> <RTRUE>)>>

<ROUTINE LB-TABLE-F ()
	<COND (<VERB? EXAMINE SEARCH>
		<TELL "Glasstaub von einem zerbrochenen Becher haftet an der sauber geschrubbten Maserung des Tisches. Zwei Tassen sind kalt geworden. Edith schaut immer wieder auf die Tasse gegenüber; sie und Ruth waren während des Aufrufs hier zusammen. Ihre Arzttasche steht in Reichweite. Du darfst sie untersuchen." CR> <RTRUE>)
		(<VERB? KNOCK> <TELL "Massives, weiß geschrubbtes Nadelholz. Die Tassen springen in ihren Untertassen; Edith hält sie fest, ohne hinzusehen." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Die Maserung ist vom Schrubben rau. Hier und da bleibt etwas Körniges an deiner Fingerspitze hängen." CR> <RTRUE>)
		(<VERB? LOOK-UNDER> <TELL "Nur die Steinplatten, noch feucht vom letzten Wischen." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Karbolseife und lange gezogener Tee." CR> <RTRUE>)>>

<ROUTINE LB-BAG-F ()
	<COND
		(<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,LB-BAG> <NOT <EQUAL? ,PRSO ,LB-DRESSING>>>
               <TELL "Edith hält den Verschluss fest. „Nachsehen, ja. Aber Ihre Beweisstücke gehören nicht zwischen meine Instrumente.“" CR> <RTRUE>)
        (<VERB? OPEN SEARCH LOOK-INSIDE>
		<COND (<NOT <FSET? ,LB-BAG ,OPENBIT>>
			<FSET ,LB-BAG ,OPENBIT> <TELL "Edith öffnet für dich den Verschluss. ">)>
		<COND (<IN? ,LB-DRESSING ,LB-BAG>
			<TELL "Unter einer Reserverolle Mull liegt ein blutiger Verband." CR>
			<THIS-IS-IT ,LB-DRESSING>)
			(T <TELL "Edith hält die Tasche offen. Ersatzmull und ein Instrumentenwickel, sonst nichts von heute Abend." CR>)>
		<RTRUE>)
		(<VERB? EXAMINE>
		<TELL "Eine medizinische Tasche, privat gehalten und nicht verschlossen. Edith hat die Erlaubnis erteilt, sie zu inspizieren. ">
		<COND (<FSET? ,LB-BAG ,OPENBIT>
			<TELL "Sie steht jetzt offen. ">
			<COND (<IN? ,LB-DRESSING ,LB-BAG> <TELL "Ein blutiger Verband liegt darin.">) (T <TELL "Die Beweise wurden entfernt.">)>)
			(T <TELL "Es ist immer noch geschlossen.">)>
		<CRLF> <RTRUE>)
		(<VERB? SMELL> <TELL "Karbol, Jod und altes Leder." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Gutes Leder, oft geflickt. Der Verschluss ist vom Gebrauch glatt geworden." CR> <RTRUE>)>>
<ROUTINE LB-DRESSING-F ()
	<COND (<VERB? EXAMINE READ>
		<COND (<NOT ,LB-DRESSING-SEEN> <SCORE-UPD 2>)> <SETG LB-DRESSING-SEEN T> <TELL "Der blutige Verband trägt die Uhrzeit 9:17 und die Initialen R. B. in Ediths ordentlicher Handschrift. Drei winzige Glassplitter haften daran. Es ist ein oberflächlicher Schnitt, keine Kopfwunde. ">
		<COND (,LB-EDITH-CLEARED <TELL "Edith hat die Patientin benannt: Ruth Bell." CR>)
			(T <TELL "Zeige ihn Edith und frage, wessen Blut sie diskret behandeln wollte." CR>)>
		<RTRUE>)
		(<VERB? SHOW> <LB-SHOW>)
		(<VERB? SMELL> <TELL "Jod und die abgestandene Süße des getrockneten Blutes." CR> <RTRUE>)>>

<ROUTINE LB-TELEGRAPH-F ()
	<COND (<VERB? EXAMINE>
		<TELL "Der Telegraf ist eine bidirektionale Festnetzverbindung. Das Festland fordert minütlich unvorhersehbare Antwortgruppen an und stempelt die Bestätigung auf den Beleg. Eine vorher aufgezeichnete Sendung vor Ort könnte darauf nicht antworten." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Der Telegrafenklopfer klickt in kurzen Folgen: Eine Küstenstation gibt das Wetter durch, dann eine Pause und weitere Zeichen." CR> <RTRUE>)
		(<VERB? RUB PUSH> <TELL "Man hält die Hand vom Schlüssel. Eine unvorsichtige Berührung würde Unsinn auf das Festland unter dem Namen Tomas schicken." CR> <RTRUE>)>>

<ROUTINE LB-RECEIPT-F ()
	<COND (<VERB? EXAMINE READ>
		<COND (<NOT ,LB-RECEIPT-SEEN> <SCORE-UPD 2>)> <SETG LB-RECEIPT-SEEN T> <TELL "Der Telegrafenbeleg zeigt die Prüfgruppen vom Festland und Tomas’ richtige Antworten für jede Minute von 9:16 bis 9:22 Uhr. Die Stempel der Gegenstelle sind unversehrt. Dazwischen bittet eine ausgehende Nachricht einen Buchmacher um eine weitere Woche. ">
		<COND (,LB-TOMAS-CLEARED <TELL "Tomas hat beide Seiten des Streifens eingestanden." CR>)
			(T <TELL "Zeige ihn Tomas; die beschämende Nachricht und das Alibi stehen auf demselben Streifen." CR>)>
		<RTRUE>)
		(<VERB? SHOW> <LB-SHOW>)
		(<VERB? RUB> <TELL "Dünnes Papierband klebt auf einem Träger. Die Stempel des Festlands sind tief eingedrückt." CR> <RTRUE>)>>

<ROUTINE LB-AERIAL-F ()
	<COND (<VERB? EXAMINE>
		<TELL "Die Antenne singt durch den Regen. Die Möwen sind gegangen. Der doppelte Husten, den Sie hinter dem Appell gehört haben, fehlt in diesem nassen Eisen. Irgendwo hat eine Stimme besseres Wetter in den Sturm getragen." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Die Drähte summen eine niedrige Note, die immer dann aufsteigt, wenn eine Böe kommt." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Man hält die Hände für sich. Eine sendende Antenne ist nichts, was man im Regen packen kann." CR> <RTRUE>)
		(<VERB? CLIMB-FOO CLIMB-UP> <TELL "Nicht bei diesem Wind und nicht ohne Sicherungsgurt." CR> <RTRUE>)>>

<ROUTINE LB-LAMP-F ()
	<COND
		(<VERB? LISTEN> <TELL "Jeder Regentropfen macht ein trockenes kleines Zischen. Die Lampe hat keine Möglichkeit, Ihnen zu sagen, wessen Stimme auf dem Träger ist." CR> <RTRUE>)
		(<VERB? EXAMINE READ>
		<TELL "Die grüne Signallampe folgt dem Senderträger. Sie kann keine Live-Stimme von einer Schallplatte unterscheiden, oder die Wahrheit von einem Mann, der dafür bezahlt wird, sie zu lesen. Von hier aus ist die rote Lampe des Studios unsichtbar: kein äußerer Zeuge hätte sie sehen können." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Das Glas ist heiß. Regentropfen zischen und verschwinden, wo sie es treffen." CR> <RTRUE>)
		(<VERB? LOOK-BEHIND> <TELL "Sein Kabel läuft den Mast hinunter zum Sender unten." CR> <RTRUE>)>>

<ROUTINE LB-BOOTS-F ()
	<COND (<VERB? EXAMINE SEARCH>
		<TELL "Adas Lederstiefel, widerwillig überlassen. Der linke Absatz trägt eine quadratische Lederreparatur, die schräg über den Rand verläuft. Rostrote Feuchtigkeit steckt noch in den Nähten. Eine bewusste Reparatur, keine gewöhnliche Absatzform. Ada erlaubt dir, die Stiefel mitzunehmen; ihre Erlaubnis klingt wie eine Herausforderung." CR> <RTRUE>)
		(<VERB? COMPARE> <LB-COMPARE>)
		(<VERB? SMELL> <TELL "Nasses Leder und Lederfett, dazu etwas Säuerliches in den Nähten." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Das Leder ist noch feucht, obwohl der Schlafraum trocken ist." CR> <RTRUE>)
		(<VERB? LOOK-INSIDE> <TELL "Im Inneren liegt nur eine abgenutzte Einlegesohle, die sich über Jahre an Adas Füße angepasst hat." CR> <RTRUE>)
		(<VERB? WEAR> <TELL "Sie sind dir eine Nummer zu klein und außerdem Beweisstücke." CR> <RTRUE>)>>

<ROUTINE LB-ROSTER-F ()
	<COND (<VERB? EXAMINE READ>
		<TELL "Der Wartungsplan weist Ada die Inspektion unter dem Büro um 9:15 Uhr zu. Die Wartungsluke hat eine Vierkantspindel; der Werkstattschlüssel kann sie von beiden Seiten bedienen. Ada hat den Schlüssel um 9:20 Uhr zurückgegeben und abgezeichnet. Ruth und Edith sind der Küche zugeteilt, Tomas der Festnetzleitung. Der Plan nennt Pflichten; er beweist nicht, dass sie eingehalten wurden." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Billiges Papier, mit einer einzelnen Reißzwecke befestigt. Die Initialen stammen von mehreren Händen." CR> <RTRUE>)
		(<VERB? LOOK-BEHIND> <TELL "Man hebt die Ecke hoch. Dahinter ist nur Staupe, ein wenig blasser, wo das Licht nie ankommt." CR> <RTRUE>)>>

<ROUTINE LB-LEDGER-F ()
	<COND (<VERB? EXAMINE READ>
		<COND (<NOT ,LB-LEDGER-SEEN> <SCORE-UPD 3>)> <SETG LB-LEDGER-SEEN T> <TELL "Das Lohnbuch verzeichnet elf Jahre lang Abzüge für Senderanteile, die nie ausgegeben wurden. Mercer, H.: verstorben; Saldo übertragen. Adas Vater starb und zahlte noch immer für einen Sender, der ihm nicht gehörte. Vane hat die Konten zur Vernichtung nach dem morgigen Verkauf vorgemerkt. Ada ist die überlebende Mercer. Diese Zahlen geben ihr etwas, wofür sie sich im Namen ihres Vaters einsetzen kann." CR> <RTRUE>)
		(<VERB? SHOW> <LB-SHOW>)
		(<VERB? SMELL> <TELL "Schimmel und alte Tinte. Das Buch wurde jahrelang irgendwo feucht aufbewahrt." CR> <RTRUE>)
		(<VERB? SHAKE> <TELL "Nichts fällt zwischen die Seiten." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Der Stoffeinband ist am Rücken durchgescheuert." CR> <RTRUE>)>>

<ROUTINE LB-VANE-F ()
	<COND (<VERB? EXAMINE>
		<TELL "Vane besaß Saint Bride und behandelte seine Bewohner als austauschbare Komponenten. Jeder der vier Überlebenden hat einen Grund, ihn zu hassen. Ein Grund ist kein Weg durch eine Büromauer." CR> <RTRUE>)>>

<ROUTINE LB-BROADCAST-F ()
	<COND (<AND <HERE? LB-STUDIO> <VERB? LISTEN>>
		<TELL "Im Studio hörst du nur Ruth und den Sturm. Das Grammofon steht hinter der Glastür im Kontrollraum östlich." CR>)
	(<VERB? EXAMINE>
		<TELL "Um 9:17 Uhr begann Adas Stimme den sechsminütigen Aufruf. Ruth fand Vane um 9:21 Uhr. Die Untersuchung muss die anhaltende Stimme von der anhaltenden Anwesenheit ihres Besitzers unterscheiden. Ihr Fallbuch kann die Beweise nach Abschluss der Experimente rekonstruieren." CR> <RTRUE>)>>

<ROUTINE LB-SPANNER-F ()
	<COND (<AND <VERB? TAKE> <NOT <FSET? ,PRSO ,TOUCHBIT>>>
           <COND (<EQUAL? <ITAKE> T> <TELL "Du nimmst den Wartungsschlüssel. Innen ist seine quadratische Öffnung blank gescheuert." CR>)>
           <RTRUE>)
          (<VERB? EXAMINE> <TELL "Ein Wartungsschlüssel mit Vierkantaufnahme, passend für die Büroluke. Es gibt nur einen; er ist groß genug, dass sein Fehlen auffiele." CR> <RTRUE>)
		(<VERB? USE-ON>
			<COND (<EQUAL? ,PRSI ,LB-HATCH> <LB-OPEN-HATCH>)
				(T <TELL "Der Schlüssel bedient die Wartungsluke, nicht das." CR> <RTRUE>)>)
		(<VERB? SHAKE> <TELL "Er ist schwer und gut ausbalanciert. Innen ist die Vierkantaufnahme blank gescheuert." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Der Griff ist mit getrocknetem Öl körnig." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Maschinenöl und Eisen." CR> <RTRUE>)>>
<ROUTINE LB-HATCH-F ()
	<COND (<VERB? EXAMINE>
		<COND (<FSET? ,LB-HATCH ,OPENBIT> <TELL "Die Luke steht offen. An der Unterseite ihrer Vierkantspindel ist frisches Blut getrocknet, wo eine Hand oder ein Absatz sie streifte. Gang und Büro sind nun verbunden." CR>)
			(T <TELL "Eine bündige Serviceluke mit einer quadratischen Spindel. Gewöhnliche Finger können sie nicht drehen. Die quadratische Öffnung des Wartungsschlüssels passt genau auf die Spindel." CR>)> <RTRUE>)
		(<VERB? USE-ON USE-WITH OPEN UNLOCK>
			<COND (<OR <AND <VERB? USE-ON> <EQUAL? ,PRSO ,LB-SPANNER>> <AND <VERB? USE-WITH OPEN UNLOCK> <EQUAL? ,PRSI ,LB-SPANNER>>> <LB-OPEN-HATCH>)
				(<FSET? ,LB-HATCH ,OPENBIT> <TELL "Die Luke ist bereits geöffnet." CR> <RTRUE>)
				(T <TELL "Der Vierkantriegel rührt sich nicht. Er greift nur mit einem Schlüssel, der genau über die Spindel passt." CR> <RTRUE>)>)
		(<VERB? CLOSE>
			<COND (<FSET? ,LB-HATCH ,OPENBIT> <FCLEAR ,LB-HATCH ,OPENBIT> <TELL "Du senkst die Luke. Der Vierkantbolzen fällt in seine Fassung." CR>)
				(T <TELL "Die Luke ist bereits zugeschraubt." CR>)>
			<RTRUE>)
		(<VERB? KNOCK>
			<COND (<FSET? ,LB-HATCH ,OPENBIT>
				<TELL "Der Rand gibt einen scharfen Klopfton von sich. Durch die Öffnung hörst du, wie er auf der anderen Seite verklingt." CR>)
				(<HERE? LB-PASSAGE>
				<TELL "Deine Fingerknöchel lassen die eiserne Unterseite erklingen. Im Büro darüber rührt sich nichts." CR>)
				(T <TELL "Die Luke antwortet mit einem hohlen Dröhnen, das irgendwo darunter durch einen Tunnel davonläuft." CR>)>
			<RTRUE>)
		(<VERB? LISTEN> <LB-HATCH-AUDIO>)
		(<VERB? RUB> <TELL "Das Eisen ist kalt. Die Vierkantspindel ragt aus der Platte; ihre Ecken sind blank gescheuert." CR> <RTRUE>)>>
<ROUTINE LB-DESK-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Auf der Löschunterlage liegt ein angeketteter Füllfederhalter in einer Filzrille." CR>)>>

<ROUTINE LB-PEN-F ()
	<COND (<VERB? EXAMINE>
		<TELL "Ein schwarzer Füllfederhalter an einer kurzen Schreibtischkette. Die Löschunterlage hat eine Filzrille, genau groß genug dafür. ">
		<COND (,LB-PEN-STILL <TELL "Der Stift ruht im Filz." CR>)
			(T <TELL "Der Boden zittert und stößt den Schaft gegen das Tintenfass. Die angehaltene Uhr hat mit diesem Ticken nichts zu tun." CR>)>)
		(<VERB? LISTEN>
			<COND (,LB-PEN-STILL <TELL "Der Filz schluckt den Klang." CR>)
				(T <TELL "Das Ticken stammt vom Schaft, der das Messing berührt, nicht von einer laufenden Uhr." CR>)>)
		(<VERB? TOUCH RUB>
			<COND (,LB-PEN-STILL <TELL "Weicher Filz hält den Schaft fest. Er kann nicht von selbst zum Messing zurückrollen." CR>)
				(T <TELL "Der Schaft verstummt unter deinem Finger. Sobald du loslässt, tickt er wieder gegen den Rand." CR>)>)
		(<VERB? PUSH>
			<COND (,LB-PEN-STILL <TELL "Der Stift ist bereits ruhig in seiner Filzrille." CR>)
				(T <SETG LB-PEN-STILL T>
				   <TELL "Du rollst den Stift in die Filzrille. Das Ticken verstummt; die Dielen zittern weiter." CR>)>)
		(<VERB? MOVE RAISE>
			<COND (,LB-PEN-STILL <SETG LB-PEN-STILL <>>
				<TELL "Man hebt den Stift aus dem Filz. Gegen den Messingrand beginnt er wieder zu ticken." CR>)
				(T <TELL "Die Schreibtischkette gibt Ihnen gerade genug Platz, um den Stift zwischen dem Filz und dem Messingrand zu bewegen." CR>)>)
		(<VERB? TAKE>
			<TELL "Die Schreibtischkette ist zu kurz, um den Stift mitzunehmen. Du kannst ihn aber vom Tintenfass in den Filz bewegen." CR>)
		(T <RFALSE>)>
	<RTRUE>>

<ROUTINE LB-HATCH-AUDIO ()
	<COND (<HERE? LB-OFFICE>
		<COND (<FSET? ,LB-HATCH ,OPENBIT>
			<TELL "Der Schlag des Diesels dringt durch die offene Luke, als stünde der Motor neben dem Schreibtisch. In der Halle würdest du nicht ahnen, dass unter diesem Boden ein Gang verläuft." CR>)
			(T <COND (<NOT ,LB-PEN-STILL>
				<TELL "Ein Stift tickt gegen das Messingtintenfass, während die Dielen zittern. ">)>
			<TELL "Durch die geschlossene Luke spüren Sie den Motor mehr als Sie ihn hören." CR>)>)
		(<FSET? ,LB-HATCH ,OPENBIT>
			<TELL "Der Diesel schlägt hinter dir. ">
			<COND (,LB-PEN-STILL <TELL "Das Klopfen im Obergeschoss hat aufgehört, aber der Diesel läuft weiter." CR>)
				(T <TELL "Darüber kommt ein schwaches Ticken durch die Öffnung: Etwas Kleines auf dem Schreibtisch wird von etwas zwei Räumen entfernt geschüttelt." CR>)>)
		(T <TELL "Wasser tropft aus dem Kanal. Im Süden ist der langsame Dieselschlag; die geschlossene Platte schneidet das Büro komplett aus." CR>)>
	<RTRUE>>

;"A single governor change is audible only where the open route carries it.
  It changes no evidence, and closing the iron restores the original test."
<ROUTINE I-LB-GOVERNOR ()
	<COND (<AND <HERE? LB-OFFICE LB-PASSAGE> <FSET? ,LB-HATCH ,OPENBIT>>
		<TELL CR "Als sich die Last ändert, setzt der Diesel einen halben Schlag aus. ">
		<COND (,LB-PEN-STILL
			<TELL "Diesmal hört man nur den Motor. Das andere Geräusch war nie eine zweite Maschine." CR>)
			(<HERE? LB-OFFICE>
			<TELL "In diesem Augenblick hört der Füllfederhalter auf dem Schreibtisch auf zu ticken. Dann setzen beide Geräusche gleichzeitig wieder ein." CR>)
			(T <TELL "Das leise Ticken über dir verstummt zugleich. Dann setzen das laute Geräusch unten und das leise oben gemeinsam wieder ein." CR>)>
		<RTRUE>)>
	<RFALSE>>

<ROUTINE LB-OPEN-HATCH ()
	<COND (<NOT <AND <HELD? ,LB-SPANNER> <ACCESSIBLE? ,LB-SPANNER> <ACCESSIBLE? ,LB-HATCH>>>
		<TELL "Halte den Wartungsschlüssel in Reichweite der Luke." CR>)
		(<FSET? ,LB-HATCH ,OPENBIT> <TELL "Die Luke ist bereits geöffnet." CR>)
		(T <FSET ,LB-HATCH ,OPENBIT> <TELL "Der Riegel dreht sich. Du hebst die Luke an ihren ausbalancierten Scharnieren an. Eine Leiter verbindet Vanes Büro mit dem Kabelgang." CR>
		   <ENABLE <QUEUE I-LB-GOVERNOR 3>>)>
	<RTRUE>>

;"Both direct and indirect evidence objects expose the verb for reader menus."
<ROUTINE LB-PAIR? (A B)
	<AND <OR <AND <EQUAL? ,PRSO .A> <EQUAL? ,PRSI .B>> <AND <EQUAL? ,PRSO .B> <EQUAL? ,PRSI .A>>>
		<ACCESSIBLE? .A> <ACCESSIBLE? .B>>>
<ROUTINE LB-COMPARE ()
	<COND (<LB-PAIR? ,LB-WEIGHT ,LB-BODY>
		<COND (<NOT ,LB-WEAPON> <SCORE-UPD 5>)> <SETG LB-WEAPON T>
		<TELL "Der halbmondförmige Messingrand passt zur Wunde. Eine kleine abgebrochene Kerbe entspricht der Unterbrechung im Bluterguss; hinter der Haltelasche des Gewichts ist Blut geblieben. Das ist die Waffe: Sie wurde aus dem Schneideraum geholt und nach dem Schlag zurückgelegt. Du hältst den Befund als Messung im Fallbuch fest, nicht als Ausschmückung." CR>)
		(<LB-PAIR? ,LB-CHART ,LB-OFFICE-CLOCK>
		<COND (<NOT ,LB-CLOCK> <SCORE-UPD 3>)> <SETG LB-CLOCK T>
		<TELL "9:12 Uhr stimmt genau überein: Die Spannung fiel ab, die synchrone Bürouhr blieb stehen und niemand stellte sie neu. Die angehaltenen Zeiger belegen eine elektrische Störung, keinen Mordzeitpunkt. Der Mord muss zwischen 9:16 Uhr, als Ruth Vane lebend verließ, und 9:21 Uhr liegen, als sie ihn fand. Du trägst den neuen Zeitraum ins Fallbuch ein." CR>)
		(<LB-PAIR? ,LB-DISC ,LB-REGISTER>
		<COND (<NOT ,LB-SOUND> <TELL "Die Nummer allein genügt nicht: Höre zuerst, was die Platte enthält, bevor du sie als den gesendeten Aufruf identifizierst." CR>)
			(T <COND (<NOT ,LB-PROVENANCE> <SCORE-UPD 5>)> <SETG LB-PROVENANCE T> <TELL "A17, sechs Minuten, Ada Mercer, 8:40 Uhr. Nummer, Dauer und das zweimalige Husten der Möwe stimmen überein. Ruths zweiminütiger Test kann nicht diese Platte sein. Der Eintrag belegt, dass Ada den vollständigen Aufruf vor der geplanten Sendung aufnahm. Das Register beweist die Vorbereitung, aber nicht, wer die Wiedergabe startete oder wohin jemand ging." CR>)>)
		(<LB-PAIR? ,LB-BOOTS ,LB-STAIN>
		<COND (<NOT ,LB-STAIN-SEEN> <TELL "Untersuche den Fleck genau, bevor du ihn vergleichst." CR>)
			(T <COND (<NOT ,LB-TRACE> <SCORE-UPD 5>)> <SETG LB-TRACE T> <TELL "Die quadratische Absatzreparatur füllt die rautenförmige Aussparung genau aus. Blut steckt in den Nähten der Reparatur und ist nicht auf die Sohle gestrichen: Mit diesen Stiefeln ging jemand vom Büro weg durch nasses Blut. Die passende Wischspur an der Luke liegt darüber. Die Messungen beschreiben einen Weg, erklären ihn aber nicht." CR>)>)
		(T <TELL "Diese Dinge haben kein brauchbares gemeinsames Maß. Ein Vergleich braucht passende Zeiten, Abmessungen oder besondere Merkmale; beide Beweisstücke müssen erreichbar sein." CR>)>
	<RTRUE>>

<ROUTINE LB-RUTH-F ()
	<COND (<LB-MANNERS ,LB-RUTH> <RTRUE>)
		(<VERB? EXAMINE>
		<TELL "Ruth Bell hat die trainierte Stille eines Sprechers, dessen nächste Zeile jemanden ruinieren wird. Frag sie nach dem Mikrofon, der Sendung oder Vane." CR>
		<COND (<HELD? ,LB-BLUE-CUP> <TELL "Sie erblickt den blauen Becher und legt ihre freie Hand flach auf den Filzrand." CR>)>
		<COND (,LB-RUTH-CLEARED <TELL "Sie schaut nicht mehr auf die rote Lampe. Wenn du bereit bist, wird sie heute Abend die erste ehrliche Durchsage des Senders machen." CR>)> <RTRUE>)
		(<VERB? TELL>
			<COND (<EQUAL? ,PRSI ,LB-TEA-TOPIC ,LB-BLUE-CUP> <LB-RUTH-TEA-TOPIC>)
				(<EQUAL? ,PRSI ,LB-MICROPHONE>
				<TELL "„Ada bat mich, die Lampe an zu lassen. Ich tat es. Vane wollte nicht kommen: Um 9:16 ließ ich ihn lebend zurück, dann zerbrach ich in der Küche ein Glas. Edith verband meine Hand.“ Ruth reibt einen Filzfleck von der gestanzten Platte. „Ich dachte, das Rot meinte live. Es steht HEATER. Lustig, wie klein ein Wort werden kann, wenn man es nicht lesen will.“" CR>)
				(<EQUAL? ,PRSI ,LB-EDITH>
				 <TELL "„Edith hat mir in der Küche die Hand verbunden. Die Glasscherben steckten noch drin.“ Ruth schließt die Finger." CR>)
				(<EQUAL? ,PRSI ,LB-LEDGER>
				 <TELL "„Vane schuldete uns allen Geld. Ada hat die Zahlen im Lohnbuch gesehen. Fragen Sie sie, was er ihr dazu gesagt hat.“" CR>)
				(<EQUAL? ,PRSI ,LB-DISC ,LB-BROADCAST ,LB-ADA>
					<COND (,LB-RUTH-CLEARED <TELL "Ruth beugt sich zum Schutzgitter und tritt dann zurück. „Sechs Minuten ihrer Stimme. Ich habe sie während des Aufrufs nie am Mikrofon gesehen; ich habe sie nur gehört. Das lässt ihr genug Zeit, um nach unten zu gehen und zurückzukommen. Schreib das in deine Notizen, nicht „Ruth sah Ada“." CR>)
						(T <TELL "„Ich habe Ada während des gesamten Aufrufs gehört.“ Ruth dreht sich zum Mikrofon, als ob jemand kurz davor wäre, hinein zu sprechen. „Ich war in der Küche. Wenn Sie mir die Aufnahme bringen, fragen Sie mich, was ich erkenne. Fragen Sie mich nicht, wo sie saß.“" CR>)>)
				(<EQUAL? ,PRSI ,LB-VANE> <TELL "\"Um 9:16 ließ ich ihn lebend im Büro zurück. Edith sah mich sofort in die Küche kommen. Um 9:21 ließ ich sie dort stehen und fand ihn tot vor. Er schuldete uns Löhne. Das macht das, was passiert ist, nicht zu einer Lohnerhöhung.\"" CR>)
				(T <TELL "\"Fragen Sie mich nach dem Mikrofon, der Sendung oder Vane. Ich kann Ihnen sagen, was ich gesehen habe. Was ich gehört habe, erscheint lästiger.\"" CR>)> <RTRUE>)
		(<AND <VERB? SHOW GIVE> <EQUAL? ,PRSO ,LB-BLUE-CUP> <EQUAL? ,PRSI ,LB-RUTH>>
		 <LB-RUTH-CUP>)
		(<VERB? SHOW GIVE> <LB-SHOW>)
		(<VERB? ACCUSE> <LB-ACCUSE>)
		(<VERB? LISTEN>
			<COND (,LB-RUTH-CLEARED
				<TELL "Ruth beginnt das Rufzeichen des Senders, hält inne und versucht dann einen eigenen ersten Satz. „Ich war in der Küche“, sagt sie leise. Die rote Lampe brennt weiter." CR>)
				(T <TELL "Ruth murmelt immer wieder das Rufzeichen, als wollte sie ihre Stimme in Übung halten: \"Saint Bride ruft. Saint Bride ruft.\"" CR>)>
			<RTRUE>)
		(<VERB? RUB> <TELL "Ruth tritt zurück, bevor deine Hand ihren Ärmel erreicht. „Ich bin ziemlich ruhig, danke." CR> <RTRUE>)>>
<ROUTINE LB-EDITH-F ()
	<COND (<LB-MANNERS ,LB-EDITH> <RTRUE>)
		(<VERB? EXAMINE>
		<COND (<EQUAL? ,LB-TEA-SCENE 3>
			<TELL "Beide Hände von Edith liegen offen auf dem Tisch, der leere Stuhl ist ausgezogen." CR>)
			(T <TELL "Edith Shaw wäscht sich die Hände, indem sie sie aneinander reibt, ohne Wasser." CR>)>
		<TELL "Ihre medizinische Tasche ist in Reichweite. Fragen Sie nach der Tasche, der Sendung, Vane oder dem Tee." CR>
		<COND (,LB-EDITH-CLEARED <TELL "Nun, da die Patientin benannt ist, zeigt sie die schlichte Ungeduld einer Ärztin, die von nützlicher Arbeit abgehalten wird." CR>)> <RTRUE>)
		(<VERB? TELL>
			<COND (<EQUAL? ,PRSI ,DETAIL-CUPS ,LB-BLUE-CUP> <LB-EDITH-TEA-TOPIC>)
				(<EQUAL? ,PRSI ,LB-BAG ,LB-DRESSING>
				<COND (,LB-EDITH-CLEARED <TELL "\"Ruths Schnitt an der Hand, von 9:16 bis 9:21. Während des ganzen Aufrufs war sie bei mir, bis sie Vane holen ging. Wir hatten beide Angst, er würde sie entlassen, weil sie das Glas zerbrochen hatte. Ein wunderbarer Maßstab für einen Arbeitgeber.\"" CR>)
					(T <TELL "\"Das Blut in meiner Tasche gehört einem Patienten. Sie können es inspizieren. Ich werde die medizinische Privatsphäre nicht weniger misstrauisch aussehen lassen, nur um Ihnen zu entsprechen.\"" CR>)>)
				(<EQUAL? ,PRSI ,LB-BROADCAST> <TELL "\"Ich hörte den Appell aus der Küche. Ruth kam um 9:16 Uhr, bevor es begann, und blieb bis 9:21 Uhr. Eine Stimme durch eine Wand ist keine medizinische Beobachtung ihres Besitzers.\"" CR>)
				(<EQUAL? ,PRSI ,LB-VANE> <TELL "\"Er drohte, meine Behandlung von Gewerkschaftsmännern, die nicht bezahlen konnten, zu entlarven. Es war nichts Ungesetzliches, sie zu behandeln; er brauchte nur ihre nächsten Arbeitgeber zu wissen. Er lebte, als Ruth ihn um 9:16 verließ. Die Uhr ist für die Wunde irrelevant.\"" CR>)
				(T <TELL "\"Fragen Sie nach der medizinischen Tasche, der Sendung oder Vane. Sie können die Tasche untersuchen. Ich würde eine Tatsache einer Unterstellung vorziehen.\"" CR>)> <RTRUE>)
		(<AND <VERB? SHOW GIVE> <EQUAL? ,PRSO ,LB-BLUE-CUP> <EQUAL? ,PRSI ,LB-EDITH>>
		 <LB-EDITH-CUP>)
		(<VERB? SHOW GIVE> <LB-SHOW>)
		(<VERB? ACCUSE> <LB-ACCUSE>)
		(<VERB? LISTEN> <TELL "Sie atmet langsam und absichtlich, so wie sie es einem verängstigten Patienten sagen würde." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Edith schaut auf deine Hand, bis du sie zurücknimmst. \"Falls jemandem der Puls gefühlt werden muss, kann ich das selbst übernehmen.\"" CR> <RTRUE>)>>
<ROUTINE LB-TOMAS-F ()
	<COND (<LB-MANNERS ,LB-TOMAS> <RTRUE>)
		(<VERB? EXAMINE>
		<TELL "Tomas Vale hält seine Hände flach, als ob sie sonst ein Geständnis übermitteln könnten. Frag nach dem Beleg, der Sendung oder Vane." CR>
		<COND (,LB-TOMAS-CLEARED <TELL "Er verbirgt die ausgehende Nachricht auf dem Beleg nicht mehr. Es ist eine kleine, vernünftige Revolution." CR>)> <RTRUE>)
		(<VERB? TELL>
			<COND (<EQUAL? ,PRSI ,LB-RECEIPT>
				<COND (,LB-TOMAS-CLEARED <TELL "„Der Buchmacher weiß es. Sie wissen es. Vane wusste es. Seltsamerweise ist der Dritte nicht mehr das Schlimmste daran. Ich werde die Insel verlassen und einem gewöhnlichen Schläger eine gewöhnliche Summe schulden." CR>)
					(T <TELL "„Das Festland kann meine Zeiten überprüfen. Bitte lesen Sie selbst die Quittung. Ich würde lieber des Mordes verdächtigt werden, als die Nachricht auf der anderen Seite zu diskutieren.“ Er hält inne. „Das klang jetzt nicht gut.“" CR>)>)
				(<EQUAL? ,PRSI ,LB-BROADCAST> <TELL "„Ich hörte Ada ab 9:17 Uhr. Von 9:16 bis 9:22 beantwortete ich die Prüfgruppen an diesem Telegrafen. Eine Aufzeichnung kann nicht wissen, welche Zahlen das Festland als nächstes wählen wird." CR>)
				(<EQUAL? ,PRSI ,LB-VANE> <TELL "\"Er kaufte meine Spielschulden. Dann belastete er mich jeden Zahltag für den Gefallen. Ich wollte gehen und nicht ein Mörder werden, der ständig hier wohnt.\"" CR>)
				(T <TELL "\"Fragen Sie nach dem Empfang, der Sendung oder Vane. Ich habe kein Talent, unschuldig auszusehen. Der Telegraph ist besser darin.\"" CR>)> <RTRUE>)
		(<VERB? SHOW GIVE> <LB-SHOW>)
		(<VERB? ACCUSE> <LB-ACCUSE>)
		(<VERB? LISTEN> <TELL "Unter dem Klicken des Telegrafenklopfers zählt er leise vor sich hin, wie Funker es bei Zeichengruppen tun." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Tomas zuckt zusammen, als hättest du einen stromführenden Draht berührt. \"Entschuldigung. Nerven.\"" CR> <RTRUE>)>>
<ROUTINE LB-ADA-F ()
	<COND (<LB-MANNERS ,LB-ADA> <RTRUE>)
		(<VERB? EXAMINE>
		<TELL "Ada Mercer blickt auf den Raum zwischen ihren Händen. Sie spricht präzise; ihr Atem ist weniger ruhig. Frag sie nach den Stiefeln, der Sendung, Vane oder dem Dienstplan." CR>
		<COND (,LB-TRACE <TELL "Wenn Sie die Fersenreparatur erwähnen, zieht sie ihre nackten Füße unter den Stuhl." CR>)
			(,LB-MOTIVE <TELL "Sie spricht nicht mehr vom Besitzer, nur von Vane." CR>)> <RTRUE>)
		(<VERB? TELL>
			<COND (<EQUAL? ,PRSI ,LB-BOOTS ,LB-ROSTER>
				<COND (,LB-TRACE <TELL "\"Ich hätte sie verbrennen sollen.\" Ada fängt die Worte zu spät. \"Weil sie abgenutzt sind. Du kannst die Version aufschreiben, die dir lieber ist.\"" CR>)
					(T <TELL "\"Ich habe die Ferse selbst repariert. Ich inspiziere jeden Abend die Kabelpassage; es ist meine Route auf dem Dienstplan. Nehmen Sie die Stiefel, wenn Sie müssen. Ich habe genug vom Stehen.\"" CR>)>)
				(<EQUAL? ,PRSI ,LB-DISC> <LB-ADA-EXHIBIT ,LB-DISC>)
				(<EQUAL? ,PRSI ,LB-WEIGHT> <LB-ADA-EXHIBIT ,LB-WEIGHT>)
				(<EQUAL? ,PRSI ,LB-BROADCAST>
					<COND (,LB-PROVENANCE <LB-ADA-EXHIBIT ,LB-DISC>)
						(T <TELL "\"Jeder hörte mich sprechen. Fragen Sie Ruth. Das Aufnahmegerät existiert für Notfälle; eine Insel ist eine Reihe von Notfällen mit Wasser zwischen ihnen.\"" CR>)>)
				(<EQUAL? ,PRSI ,LB-STAIN>
					<COND (,LB-TRACE <LB-ADA-EXHIBIT ,LB-BOOTS>)
						(T <TELL "\"Das ist ein Wartungsgang. Du musst eine Spur der täglichen Arbeit von etwas unterscheiden, das heute Abend geschah.\"" CR>)>)
				(<EQUAL? ,PRSI ,LB-VANE ,LB-LEDGER>
					<COND (,LB-MOTIVE <TELL "\"Mein Vater dachte, die Aktien würden mich nach seinem Tod sicher hier halten. Stattdessen haben wir beide dafür bezahlt. Ich wollte, dass der Beweis länger lebt als Vanes Besitz.\"" CR>)
						(T <TELL "\"Die Konten sind im Archiv. Wenn Sie diese Station verstehen wollen, lesen Sie sie. Die Leute sind lauter als Zahlen und im Allgemeinen weniger genau.\"" CR>)>)
				(T <TELL "\"Fragen Sie nach meinen Stiefeln, dem Dienstplan, der Sendung oder Vane. Bitte stellen Sie eine Frage, deren Antwort Sie hören wollen.\"" CR>)> <RTRUE>)
		(<VERB? SHOW GIVE> <LB-SHOW>)
		(<VERB? ACCUSE> <LB-ACCUSE>)
		(<VERB? LISTEN> <TELL "Ihr Atem geht schnell und flach, obwohl ihre Stimme beim Sprechen vollkommen ruhig bleibt." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Ada bewegt sich nicht weg. Sie wartet einfach, bis du deine Hand zurücknimmst." CR> <RTRUE>)>>

<ROUTINE LB-MANNERS (WHO)
	<COND (<OR <VERB? ATTACK MUNG KICK STRIKE> <AND <VERB? THROW> <EQUAL? ,PRSI .WHO>>>
		<TELL "Heute Abend wurde bereits ein Schlag gegen Saint Bride geschlagen, und Sie sind gekommen, um darüber Rechenschaft abzulegen, nicht um einen weiteren hinzuzufügen, und " D .WHO " weiß es." CR>)
		(<VERB? HELLO> <TELL D .WHO " nickt dir kurz zu. Heute Abend ist hier niemandem nach einem Plausch zumute." CR>)
		(<VERB? KISS> <TELL "Kaum der Moment und kaum das Verhalten eines Versicherungsdetektivs." CR>)
		(<VERB? TAKE PUSH MOVE> <TELL D .WHO " ist ein Zeuge, kein Ausstellungsstück. Man lässt jeden genau dort, wo er ist." CR>)
		(<VERB? FOLLOW> <TELL "Niemand geht heute Abend irgendwo hin. Der Sturm hat dafür gesorgt." CR>)
		(T <RFALSE>)>>

<ROUTINE LB-SHOW ()
	<COND (<NOT <AND <HELD? ,PRSO> <ACCESSIBLE? ,PRSO> <ACCESSIBLE? ,PRSI>>>
		<TELL "Nimm das Beweisstück zuerst in die Hand; ein Zeuge kann nur auf das antworten, was du ihm zeigst." CR>)
		(<AND <EQUAL? ,PRSI ,LB-ADA> <OR <EQUAL? ,PRSO ,LB-DISC ,LB-BOOTS> <EQUAL? ,PRSO ,LB-WEIGHT>>>
			<LB-ADA-EXHIBIT ,PRSO>)
		(<AND <EQUAL? ,PRSO ,LB-DISC> <EQUAL? ,PRSI ,LB-RUTH>>
		<COND (<NOT ,LB-SOUND> <TELL "\"Es ist eine Scheibe\", sagt Ruth. \"Wir haben Dutzende. Hören Sie es zuerst; sagen Sie mir, ob es die ist, die Sie heute Abend gehört haben.\"" CR>)
			(T <COND (<NOT ,LB-RUTH-CLEARED> <SCORE-UPD 5>)> <SETG LB-RUTH-CLEARED T> <TELL "Ruth legt ihren Daumennagel knapp vor die Zeitmarkierung und ahmt das zweimalige trockene Husten der Möwe nach. „Die Probe. Um 8:40 Uhr war ich im Schneideraum. Ada nahm alle sechs Minuten auf. Sie sagte mir, ich solle heute Abend die Mikrofonheizung anlassen, und ich dachte, das bedeute, sie wäre live auf Sendung.“ Sie nimmt die Hand von der Platte. „Um 9:16 Uhr kam ich in die Küche, schnitt mich an einem Glas und blieb bis 9:21 Uhr bei Edith. Ada brauchte mich nicht zum Lügen. Sie brauchte nur, dass ich es falsch verstand.“|Der kleine Glasschnitt ist noch sichtbar. Du kannst sowohl die Aussage zur Aufnahme als auch die medizinische Aussage prüfen." CR>)>)
		(<AND <EQUAL? ,PRSO ,LB-DRESSING> <EQUAL? ,PRSI ,LB-EDITH>>
		<COND (<NOT ,LB-DRESSING-SEEN> <TELL "Edith schaut auf deine Hände. Sie kann nicht erkennen, was sie nicht untersucht hat." CR>)
			(T <COND (<NOT ,LB-EDITH-CLEARED> <SCORE-UPD 5>)> <SETG LB-EDITH-CLEARED T> <TELL "„Ruth Bell. Drei Glassplitter, hier, hier und hier.“ Edith zeigt darauf, ohne sie zu berühren. „Sie kam um 9:16 Uhr herein; ich datierte den Verband auf 9:17 Uhr, während der Aufruf begann. Bis 9:21 Uhr saß sie bei mir. Wir können für den ganzen Zeitraum füreinander einstehen. Ich habe den Namen einer Patientin verschwiegen, nicht Vanes Tod.“|Der passende kleine Schnitt an Ruths Hand erklärt das Blut. Er passt nicht zur stumpfen Kopfwunde." CR>)>)
		(<AND <EQUAL? ,PRSO ,LB-RECEIPT> <EQUAL? ,PRSI ,LB-TOMAS>>
		<COND (<NOT ,LB-RECEIPT-SEEN> <TELL "Tomas schaut auf die Quittung. Ohne die Stempel zu lesen, kannst du nicht sagen, was er beweist." CR>)
			(T <COND (<NOT ,LB-TOMAS-CLEARED> <SCORE-UPD 5>)> <SETG LB-TOMAS-CLEARED T> <TELL "Tomas dreht den Beleg um. „Ein Buchmacher. Siebenundvierzig Pfund. Vane wollte es meiner Mutter erzählen; vielleicht findest du das lustig, wenn du sie nicht kennst.“|Die unvorhersehbaren Prüfgruppen vom Festland verlangten von 9:16 bis 9:22 Uhr jede Minute seine Hand am Telegrafenschlüssel. Für den Weg ins Büro bleibt keine Zeit. Er hat eine Schuld verborgen, keinen Aufbruch." CR>)>)
		(<AND <EQUAL? ,PRSO ,LB-LEDGER> <EQUAL? ,PRSI ,LB-ADA>>
		<COND (<NOT ,LB-LEDGER-SEEN> <TELL "Ada wartet. Sie haben nicht gelesen, was Sie von ihr verlangen zu antworten." CR>)
			(T <COND (<NOT ,LB-MOTIVE> <SCORE-UPD 5>)> <SETG LB-MOTIVE T> <TELL "Ada berührt den Namen ihres Vaters. „Er versprach uns Anteile statt Lohn. Dann verkaufte er den Sender, als hätte keiner von uns dafür bezahlt. Morgen wollte er die Konten verbrennen. Das sagte er mir um Viertel nach neun.“|Ihr Zorn ist unübersehbar; er allein beweist keinen Mord. Doch das Lohnbuch erklärt, warum eine vorbereitete Aufnahme mehr als eine Absicherung gegen ein ausgefallenes Mikrofon werden konnte. „Lass nicht zu, dass sie ihn einen großzügigen Mann nennen“, sagt sie." CR>)>)
		(T <TELL "Dieses Beweisstück löst den Widerspruch bei diesem Zeugen nicht auf. Jeder Überlebende hat etwas Bestimmtes zu erklären." CR>)>
	<RTRUE>>

<ROUTINE LB-COMPLETE? ()
	<AND ,LB-CLOCK ,LB-SOUND ,LB-PROVENANCE ,LB-ROUTE ,LB-WEAPON ,LB-TRACE
		,LB-RUTH-CLEARED ,LB-EDITH-CLEARED ,LB-TOMAS-CLEARED ,LB-MOTIVE>>
<ROUTINE LB-RECONSTRUCT ()
	<COND (<NOT <LB-COMPLETE?>>
		<TELL "Es gibt immer noch eine Lücke in der Rekonstruktion. Das Fallbuch zeichnet etablierte Beobachtungen auf; eine unbeantwortete Messung oder ein ungetesteter Zeuge kann nicht zu einer Tatsache werden, indem er ordentlich geschrieben wird. Die leere Stelle bleibt im Fallbuch sichtbar." CR>
		<COND (<AND ,LB-LEDGER-SEEN <NOT ,LB-MOTIVE>> <TELL "Der Eintrag unter Mercer hält die Abzüge fest. Ada weiß vielleicht noch, was Vane ihr über die Konten gesagt hat." CR>)>)
		(T <COND (<NOT ,LB-RECONSTRUCTED> <SCORE-UPD 5>)> <SETG LB-RECONSTRUCTED T>
		<TELL "Du ziehst zwei Zeilen im Fallbuch: TON und PERSON.|Fest steht: Die Bürouhr blieb um 9:12 Uhr aus einem elektrischen Grund stehen. Vane lebte um 9:16 Uhr und wurde um 9:21 Uhr gefunden. Ein sechsminütiger Aufruf begann um 9:17 Uhr; die Aufnahme existierte schon vor diesem Zeitraum.|Physische Fakten: Der eingekerbte Messingrand passt zur Wunde. Blut gelangte vom Büro weg in die Nähte eines auffällig reparierten Absatzes und durch den Wartungsgang. Dieser Weg führt nicht ins Studio.|Zeugen: Ein datierter Verband überprüft die Aussagen der beiden Frauen in der Küche; unvorhersehbare Prüfgruppen vom Festland überprüfen die Aussage des Telegrafisten. Die Lohnkonten erklären, was auf dem Spiel stand, aber Zorn allein identifiziert keine Täterhand.|Lass die letzte Zeile frei. Wessen behauptete Anwesenheit besteht nur als Ton, während die physischen Beweise diese Person anderswo zeigen? Entscheide, welcher Name dorthin gehört. Beschuldige die Person direkt; das Fallbuch wird dir die Wahl nicht abnehmen." CR>)>
	<RTRUE>>
<ROUTINE LB-ACCUSE ()
	<COND (<EQUAL? ,PRSO ,LB-RUTH>
		<COND (<AND ,LB-RUTH-CLEARED ,LB-EDITH-CLEARED>
			<TELL "Ruth hat die Probe erklärt, die sie miterlebt hat, und die datierte Dressing bestätigt ihre Küchenpause mit Edith. Das ist ein getesteter Bericht, keine unerklärliche Abreise. Die Anschuldigung scheitert; die Untersuchung bleibt offen." CR>)
			(T <TELL "Ruth bittet Sie, zu unterscheiden, was sie gesehen hat von dem, was sie gehört hat. Sie haben ihr volles Intervall nicht getestet oder sie physisch mit der Wunde in Verbindung gebracht." CR>)>)
		(<EQUAL? ,PRSO ,LB-EDITH>
		<COND (,LB-EDITH-CLEARED
			<TELL "Das datierte Dressing gehört zu einem Glasschnitt, und der Patient und der Arzt erklären sich während des Intervalls gegenseitig. Ihre Anklage erklärt nicht die getesteten Beweise. Die Anklage scheitert; die Untersuchung bleibt offen." CR>)
			(T <TELL "Edith wartet auf eine Tatsache, die sie an die Wunde bringt, anstatt auf einen Verdacht über ihre Art. Sie haben ihr Intervall nicht getestet. Die Anschuldigung scheitert; sie bleibt für Fragen verfügbar." CR>)>)
		(<EQUAL? ,PRSO ,LB-TOMAS>
		<COND (,LB-TOMAS-CLEARED
			<TELL "Das Festland forderte Tomas 'Telegrafenhand während 9:16-9:22 heraus. Ihre Theorie verlangt ihn sowohl am Schlüssel als auch im Büro. Die Anklage scheitert, ohne Sie Beweise zu kosten; setzen Sie die Untersuchung fort." CR>)
			(T <TELL "Ein nervöser Operator ist keine gemessene Abwesenheit. Sie haben sein angegebenes Intervall nicht getestet oder ihn physisch mit dem Töten in Verbindung gebracht. Die Anschuldigung ist fehlgeschlagen; Sie können weitermachen." CR>)>)
		(<EQUAL? ,PRSO ,LB-ADA>
			<COND (<NOT ,LB-RECONSTRUCTED> <TELL "Ada wartet. Eine Theorie braucht eine rekonstruierte Sequenz, keine Ansammlung von Verdächtigungen. Die Beobachtungen im Fallbuch ergeben noch keinen Ablauf, für den sie sich verantworten muss." CR>)
				(T <SETG LB-WON T> <SCORE-UPD 10>
				<TELL "„Die Stimme blieb hier“, sagst du. „Du nicht.“|Ada blickt einmal auf den reparierten Absatz. „Ich habe einen Aufruf aufgenommen, um den Sender zu retten. Dann sagte er, er würde den Namen meines Vaters mit den Konten verbrennen. Ich startete die Platte, weil ich wusste, was ich vorhatte. Nicht, weil die Maschine versagte. Sondern weil sie funktionierte.“|Sie beschreibt das Gegengewicht, die Luke und den Schraubenschlüssel, den sie um zwanzig nach neun zurücklegte. Du schreibst das Geständnis unter die Fakten, die es möglich gemacht haben. Das Lohnbuch geht an die Beschäftigten, der Rest an die Polizei. Sorgfältig trennst du den Durchschlag an der Perforation ab; Adas Geständnis bleibt bei den Beweisen. Keines von beidem hebt das andere auf.|Ruth macht eine letzte Durchsage. Keine Musik, keine Probe: Julian Vane ist tot; der Sender bleibt bis zum Morgen still. Draußen sind die Möwen zurückgekehrt. Sie haben nichts vorbereitet.||DIE LETZTE SENDUNG – FALL GELÖST.||" >
				<LB-TEA-CODA> <LX-CODA> <FINISH>)>)
		(T <TELL "Beschuldigen Sie eine Person, mit ausreichenden Beweisen, um einer Antwort standzuhalten." CR>)>
	<RTRUE>>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
	<TELL "Punktzahl: " N ,SCORE " von " N ,SCORE-MAX " Punkten in " N ,MOVES>
	<COND (<1? ,MOVES> <TELL " Zug.">) (T <TELL " Zügen.">)>
	<CRLF>
	<TELL "Rang: " <GET ,RANKINGS <+ </ ,SCORE 17> 1>> "." CR>
	,SCORE>
<ROUTINE LB-RECORD-CROSSING ()
	<COND (<NOT ,LB-ROUTE>
		<SETG LB-ROUTE T> <SCORE-UPD 2>
		<TELL "Das Büro und der Wartungsgang sind unmittelbar verbunden. Jemand könnte zwischen ihnen wechseln, ohne das Studio zu betreten." CR CR>)>
	<RFALSE>>

<ROUTINE LB-OFFICE-F (RARG)
	<COND (<AND <EQUAL? .RARG ,M-ENTER> <VERB? WALK> <EQUAL? ,PRSO ,P?UP>>
		<LB-RECORD-CROSSING>)
		(<EQUAL? .RARG ,M-LOOK>
		<TELL "Vanes Leiche ist unter der Bürouhr zusammengesunken. Ein angeketteter Füllfederhalter liegt auf dem Schreibtisch. ">
		<COND (<FSET? ,LB-HATCH ,OPENBIT> <TELL "Warme Luft steigt durch die offene Büroluke auf.">)
			(T <TELL "Die Büroluke ist zugeschraubt.">)>
		<TELL " Im Süden geht es zurück in die Halle." CR> <RTRUE>)>>
<ROUTINE LB-PASSAGE-F (RARG)
	<COND (<AND <EQUAL? .RARG ,M-ENTER> <VERB? WALK> <EQUAL? ,PRSO ,P?DOWN>>
		<LB-RECORD-CROSSING>)
		(<EQUAL? .RARG ,M-LOOK>
		<TELL "Über einem dunklen Fleck auf dem Boden schwitzen Rohre. ">
		<COND (<FSET? ,LB-HATCH ,OPENBIT> <TELL "Lampenlicht fällt durch die offene Luke über dir.">)
			(T <TELL "Über dir ist die Büroluke geschlossen.">)>
		<TELL " Der Tunnel führt nach Süden zurück zum Generatorraum." CR> <RTRUE>)>>

<ROUTINE LB-WEIGHT-F ()
	<COND
		(<VERB? LOOK-BEHIND SEARCH> <TELL "Man kippt das Messing im Licht, ohne den Rand zu reiben. Ein dunkler Fleck hat sich hinter der Lasche eingeklemmt, jenseits der Reichweite eines schnellen Wischens." CR> <RTRUE>)
		(<AND <VERB? ATTACK KICK> <EQUAL? ,PRSO ,LB-WEIGHT>> <TELL "Sie halten das Gewicht unmarkiert. Sie haben bereits einen Schlag zu erklären." CR> <RTRUE>)
		(<VERB? EXAMINE>
		<TELL "Ein loses Messinggegengewicht, schwer genug, um den Schneidarm auszubalancieren. Sein Rand trägt eine abgebrochene Kerbe und eine feuchte, glatt polierte Halbmondspur. Hinter der Haltelasche ist etwas Dunkles geblieben. Der Rand bildet einen unvollständigen Halbmond." CR> <RTRUE>)
		(<VERB? COMPARE> <LB-COMPARE>)
		(<VERB? SMELL> <TELL "Messing und Lack, und schwach etwas wie Eisen." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Du berührst nur das saubere Gesicht. Der Rest hat vielleicht mehr zu sagen, als deine Finger darauf hinterlassen würden." CR> <RTRUE>)
		(<VERB? SHAKE> <TELL "Es ist schwer für seine Größe, ein solides Pfund oder mehr Messing." CR> <RTRUE>)>>

<ROUTINE LB-ADA-EXHIBIT (EXHIBIT)
	<COND (<EQUAL? .EXHIBIT ,LB-DISC>
		<COND (,LB-PROVENANCE
			<TELL "„Ein Reservat“, sagt Ada. „Ich schneide den Aufruf ab, falls der Live-Feed fehlschlägt. Die Vorbereitung auf einen Fehler ist meine Aufgabe.“ Sie schaut immer wieder auf das Label, nicht auf Sie. „Sie haben bewiesen, als diese Stimme hergestellt wurde. Sie haben nicht bewiesen, wo ich stand, als sie gespielt wurde." CR>)
			(,LB-SOUND <TELL "\"Meine Stimme, ja. Eine Reserveaufnahme. Sie können hören, was darauf ist; seine Kante und der schneidende Eintrag können Ihnen den Rest erzählen.\" Ada zieht ihre Hände von der Scheibe weg." CR>)
			(T <TELL "\"Eine Scheibe ist noch keine Anschuldigung. Haben Sie darauf gehört?\" Ada greift nicht danach." CR>)>)
		(<EQUAL? .EXHIBIT ,LB-BOOTS>
		<COND (,LB-TRACE
			<TELL "\"Innerhalb der Nähte?\" wiederholt Ada. Sie fängt an, \"routinemäßige Inspektion\" zu sagen, dann hört sie auf. Die Reparatur ist ihre eigene Arbeit; jetzt wird sie sie nicht anschauen. \"Sie haben es gemessen. Ich kann eine Messung nicht verbessern, indem ich spreche.\"" CR>)
			(T <TELL "\"Ich repariere meine eigenen Sohlen. Dieser quadratische Fleck ist meins. Wenn Sie denken, dass die Stiefel Ihnen sagen, wohin ich gegangen bin, messen Sie sie gegen etwas. Bitten Sie mich nicht, den Boden zu liefern.\"" CR>)>)
		(<EQUAL? .EXHIBIT ,LB-WEIGHT>
		<COND (,LB-WEAPON
			<TELL "Ada fängt an, das Gegengewicht zu drehen, hält dann an, bevor ihr Daumen die dunkle Haltelasche erreicht. „Ich habe die Maschine jeden Morgen gereinigt. Nicht heute Abend. Ihre Stimme hat ihre Sendepräzision verloren. „Jeder könnte sie heben. Das ist alles, was ich darüber sagen kann." CR>)
			(T <TELL "\"Das Gegengewicht des Schneiders. Los, durch Design. Es soll einen Arm ausbalancieren, nicht eine Theorie beweisen. Worauf haben Sie seine Kante abgestimmt?\"" CR>)>)>
	<RTRUE>>

<ROUTINE LB-HEEL-REPAIR-F ()
    <COND (<VERB? EXAMINE>
           <SETG LB-STAIN-SEEN T>
           <TELL "Eine Ecke des Diamanten liegt direkt auf der Kurve der Ferse. Entlang der gegenüberliegenden Kante hinterließen die Stiche eine Reihe winziger Punkte." CR>)
		(<VERB? RUB> <TELL "Sie berühren den Druck nicht. Das Muster ist zu nützlich, um es zu verderben." CR> <RTRUE>)>>

<ROUTINE DETAIL-WINDING-KNOB-F ()
    <COND (<VERB? READ> <TELL "SET. Es gibt keine Wickelmarke." CR>)
          (<VERB? SPIN> <TELL "Der Minutenzeiger zittert unter deinem Daumen. Du lässt los, bevor du die Lesart änderst. Dieser Knopf legt die Hände." CR>)>>

<ROUTINE DETAIL-HEATER-PLATE-F ()
    <COND (<VERB? READ> <TELL "HEATER. Der mit Bleistift versehene Pfeil zeigt auf die Lampe, die anzeigt, wenn das Mikrofon warm ist." CR>)
		(<VERB? RUB> <TELL "Die gestanzten Buchstaben sind scharfkantig unter dem Daumen. Der bleistiftige Pfeil verschmutzt nicht." CR> <RTRUE>)>>

<ROUTINE LB-ARCHIVE-PAPERS-F ()
    <COND (<VERB? READ> <TELL "ANFORDERUNG. Darunter sind Leerzeichen für ein Datum, einen Gegenstand und eine Unterschrift. Die Zeilen sind leer." CR>)
		(<VERB? SEARCH> <TELL "Sie blättern durch sie. Jedes Blatt ist ein leeres Requisitionsformular, das sich in der Feuchtigkeit zusammenrollt." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Das Papier ist kalt und schlaff mit Feuchtigkeit." CR> <RTRUE>)
		(<VERB? LOOK-UNDER> <TELL "Nur die vernarbte Spitze des " THE ,LB-READING-TABLE ,PERIOD> <RTRUE>)>>

<ROUTINE DETAIL-WAX-DAB-F ()
    <COND (<VERB? RUB> <TELL "Du berührst das Wachs auf der Wache. Seine gebrochene Kante passt zu dem Stück auf dem Schalter bei DISC." CR>)
		(<VERB? SMELL> <TELL "Gewöhnliches Kerzenwachs, das in jeder Schublade auf der Insel für Stromausfälle aufbewahrt wird." CR> <RTRUE>)>>

<ROUTINE LB-COVERED-WALK-F ()
    <COND (<VERB? CROSS>
           <COND (<EQUAL? ,HERE ,LB-PLATFORM> <DO-WALK ,P?EAST>)
                 (T <DO-WALK ,P?WEST>)>)
		(<VERB? LISTEN> <TELL "Regentrommeln auf der gewellten Dose wie Kies auf ein Dach geworfen." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Die Bretter sind an den Rändern glatt und trocknen in der Mitte aus." CR> <RTRUE>)>>

<ROUTINE LB-HALL-STAIRS-F ()
    <COND (<VERB? CLIMB-FOO CLIMB-UP> <DO-WALK ,P?UP>)
		(<VERB? RUB> <TELL "Der Handlauf ist fettig mit jahrelangen Händen, und die abgenutzten Laufflächen sind so glatt wie Seife." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Nichts bewegt sich nach oben als der Regen auf den Schiefern." CR> <RTRUE>)>>

<ROUTINE LB-TELEGRAPH-STAIRS-F ()
    <COND (<VERB? CLIMB-FOO CLIMB-UP> <DO-WALK ,P?UP>)
		(<VERB? RUB> <TELL "Das Eisen ist nass und kalt genug, um zu schmerzen." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Regentrommeln auf der Falltür oben." CR> <RTRUE>)>>

<ROUTINE LB-HALL-LIGHT-F ()
	<COND
		(<VERB? RUB> <TELL "Von hier aus kann man es nicht erreichen. Es schwingt gut in der Tür, aus dem Regen heraus." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Seine Halterung knarrt am Ende jeder Schaukel, ein kleines Geräusch, das der Wind verliert." CR> <RTRUE>)>>

<ROUTINE LB-CONTROL-LIGHT-F ()
	<COND
		(<VERB? RUB> <TELL "Das Glas ist warm. Es leuchtet so stetig unter dem Finger wie zuvor." CR> <RTRUE>)
		(<VERB? LOOK-BEHIND> <TELL "Von der Lampe läuft ein Paar gewebebedeckter Drähte in das Sendegestell." CR> <RTRUE>)>>

<ROUTINE LB-LACQUER-CURL-F ()
	<COND
		(<VERB? RUB> <TELL "Es ist weich und schwach klebrig, und es klammert sich an deinen Finger, bis du es zurück auf die Bank schickst." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Scharf und süß, wie Birnentropfen." CR> <RTRUE>)>>

<ROUTINE DETAIL-CUTTING-NEEDLE-F ()
	<COND
		(<VERB? RUB> <TELL "Man hält kurz vor dem Punkt. Es wurde gemacht, um einen Groove ein Haar breit zu schnitzen, und es würde Sie ebenso gerne schnitzen." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Heißlack, schwach, aber scharf." CR> <RTRUE>)>>

<ROUTINE DETAIL-BLACK-FELT-F ()
	<COND
		(<VERB? RUB> <TELL "Weich und glatt abgenutzt, wie das Tuch eines Billardtisches." CR> <RTRUE>)
		(<VERB? LOOK-UNDER> <TELL "Man hebt die Kante an. Da ist nur die vernarbte Bank darunter." CR> <RTRUE>)>>

<ROUTINE DETAIL-CUPS-F ()
	<COND
		(<AND <VERB? EXAMINE> <EQUAL? ,LB-TEA-SCENE 3> <IN? ,LB-BLUE-CUP ,LB-KITCHEN>>
		 <TELL "Ediths Löffel ist immer noch in ihrem Becher. Der blaue ist leer, mit dem Griff zum ausgezogenen Stuhl gedreht." CR> <RTRUE>)
		(<AND <VERB? EXAMINE> <EQUAL? ,LB-TEA-SCENE 2> <IN? ,LB-BLUE-CUP ,LB-KITCHEN>>
		 <TELL "Ihr eigener Tee ist unberührt. Der leere blaue Becher ist in der Nähe, wo man ihn hinstellt." CR> <RTRUE>)
		(<AND <VERB? EXAMINE> <NOT <IN? ,LB-BLUE-CUP ,LB-KITCHEN>>>
		 <TELL "Ein Löffel steht in Ediths kaltem Tee. Der blasse Ring daneben gehört zur blauen Tasse." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Eingetrockneter Tee, kalt und bitter geworden." CR> <RTRUE>)
		(<VERB? DRINK DRINK-FROM TAKE> <TELL "Kalt, gedünstet und nicht deins. Du lässt Ediths Tee dort, wo er ist." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Steinkalt, beide." CR> <RTRUE>)>>

<ROUTINE DETAIL-BRASS-DUST-F ()
	<COND
		(<VERB? RUB> <TELL "Das Muster ist der einzige Zeuge, den die Wunde hat." CR> <RTRUE>)>>

<ROUTINE LB-DOORS-F ()
	<COND
		(<VERB? KNOCK> <TELL "Man rappt am Rahmen. Niemand antwortet; jeder in der Station ist schon da, wo er sein will." CR> <RTRUE>)
		(<VERB? OPEN CLOSE> <TELL "Man lässt es so, wie es ist. Bei diesem Wetter knallt eine geschlossene Tür nur." CR> <RTRUE>)>>

<ROUTINE LB-SEA-F ()
	<COND
		(<VERB? EXAMINE> <TELL "Wasser klettert auf die Außenseite des Wellenbrechers, faltet sich über die Oberseite und kommt durch die Lücken in den Planken." CR> <RTRUE>)
		(<VERB? CROSS ENTER> <TELL "Die nächste Welle nimmt die gesamte Spitze davon. Sie treten zurück, bis die Sohlen Ihrer Schuhe aufhören zu rutschen." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Das Meer dringt gegen den Stein, und die Planken schaudern unter deinen Füßen." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Salz, Unkraut und Kälte." CR> <RTRUE>)>>

<ROUTINE LB-COATS-F ()
	<COND
		(<VERB? WEAR TAKE> <TELL "Man hebt einen schweren Ärmel. Regen läuft auf die Manschette runter. Jemand braucht sein Ölfell, wenn das Boot zurückkommt." CR> <RTRUE>)
		(<VERB? SHAKE> <TELL "Eine Dusche von kalten Tropfen landet in der Pfütze. Alle vier Besitzer müssen durchnässt gekommen sein." CR> <RTRUE>)
		(<VERB? SEARCH LOOK-INSIDE> <TELL "Sie gehen durch die Taschen: Streichhölzer, eine Pfeife, ein Gezeitentisch, ein Busticket auf dem Festland. Nichts, was heute Abend gehört." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Nassgummierte Baumwolle und Schafwolle." CR> <RTRUE>)>>

<ROUTINE LB-CABINETS-F ()
	<COND
		(<VERB? LOOK-BEHIND> <TELL "Die Rücken sind gegen die Wand geklemmt. Blasse Streifen im Staub zeigen, dass sie seit Jahren nicht mehr bewegt wurden." CR> <RTRUE>)
		(<VERB? OPEN SEARCH> <TELL "Jede Schublade ist verschlossen. Die Polizei kann die Schlüssel haben; die Beweise von heute Abend sind deutlicher sichtbar." CR> <RTRUE>)
		(<VERB? KNOCK> <TELL "Der Stahl gibt einen stumpfen, vollen Klang zurück. Nichts darin ist leer." CR> <RTRUE>)>>

<ROUTINE LB-FELT-F ()
	<COND
		(<VERB? SMELL> <TELL "Zigaretten und feuchte Wolle. Der Filz hat mehr als nur Klang aufgesaugt." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Weich und staubig. Es schluckt das Geräusch Ihrer Hand vollständig." CR> <RTRUE>)
		(<VERB? KNOCK> <TELL "Dein Klopfen macht überhaupt keinen Ton, was der Punkt ist." CR> <RTRUE>)>>

<ROUTINE LB-VALVES-F ()
	<COND
		(<VERB? LISTEN> <TELL "Ein niedriges, gleichmäßiges Summen und hin und wieder die Zecke von heißem Metall." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Warm durch das Netz. Man nimmt die Hand weg, bevor es heiß wird." CR> <RTRUE>)>>

<ROUTINE LB-SHELVES-F ()
	<COND
		(<VERB? SEARCH> <TELL "Du läufst mit dem Finger über die Zahlen. Nichts in den Regalen ist in Ordnung." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Deine Fingerspitze kommt grau vor Staub." CR> <RTRUE>)>>

<ROUTINE LB-READING-TABLE-F ()
	<COND
		(<VERB? LOOK-UNDER> <TELL "Nichts darunter als Staub und ein fallen gelassener Bleistiftstummel." CR> <RTRUE>)
		(<VERB? KNOCK> <TELL "Der Tisch rockt auf einem kurzen Bein und lässt sich nieder." CR> <RTRUE>)>>

<ROUTINE LB-WORKSHOP-SHELVES-F ()
	<COND
		(<VERB? SEARCH> <TELL "Ersatzteile, jedes einzelne, sortiert nach Größe. Nichts gehört heute Abend hier." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Ihre Hand riecht nach Gummiisolierung." CR> <RTRUE>)>>

<ROUTINE LB-LADDER-F ()
	<COND
		(<VERB? CLIMB-FOO CLIMB-UP CLIMB-DOWN> <COND (<EQUAL? ,HERE ,LB-WORKSHOP> <DO-WALK ,P?DOWN>) (T <DO-WALK ,P?UP>)>)
		(<VERB? RUB> <TELL "Die Sprossen sind warm und schwach fettig vom Motor unten." CR> <RTRUE>)>>

<ROUTINE LB-PIPES-F ()
	<COND
		(<VERB? RUB> <TELL "Kalt und nass. Ein Tropfen läuft über dein Handgelenk." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Wasser zeckt irgendwo drinnen " THE ,LB-PIPES ,PERIOD> <RTRUE>)>>

<ROUTINE LB-RANGE-F ()
	<COND
		(<VERB? SMELL> <TELL "Heißes Eisen und der schwache bittere Geruch eines Kessels, der einmal zu oft trocken gekocht hat." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Warm wie eine schlafende Katze. Man hält die Hand länger da, als man es eigentlich wollte." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Der Kessel tickt und setzt sich nieder, und das Feuer verschiebt sich im Rost." CR> <RTRUE>)>>

<ROUTINE LB-KITCHEN-WINDOW-F ()
	<COND
		(<VERB? OPEN> <TELL "Sie würden den Sturm in den einzigen warmen Raum auf der Insel lassen." CR> <RTRUE>)
		(<VERB? KNOCK> <TELL "Das Glas zittert in seinem Rahmen. Edith schaut nach oben, dann weg." CR> <RTRUE>)>>

<ROUTINE LB-BATTERIES-F ()
	<COND
		(<VERB? SMELL> <TELL "Ein scharfer, saurer Hauch von Säure." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Sie denken besser. Batteriesäure frisst durch Tweed." CR> <RTRUE>)>>

<ROUTINE LB-BUNKS-F ()
	<COND
		(<VERB? LOOK-UNDER SEARCH> <TELL "Nur gefegte Bretter und eine geschnallte Kitbag." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Die Decken sind grobe graue Wolle und kalt." CR> <RTRUE>)
		(<VERB? CLIMB-ON> <TELL "Sie sitzen am Rand der nächsten Koje. Die Federn beschweren sich, und Ada bietet Ihnen ihren Stuhl nicht an." CR> <RTRUE>)>>

<ROUTINE LB-STATION-F ()
	<COND
		(<VERB? THROUGH ENTER WALK-TO> <DO-WALK ,P?NORTH> <RTRUE>)
		(<VERB? LISTEN> <TELL "Über dem Wind kann man hören, wie der Generator irgendwo darunter schlägt, ruhig wie ein Schiffsmotor." CR> <RTRUE>)>>


<ROUTINE LB-MAIN-CHOICES ()
 <COND
 (<EQUAL? ,HERE ,LB-LANDING>
  <CHOICE "last-broadcast.main.landing.case" "Das Fallbuch untersuchen" "untersuche fallbuch" ,CHOICE-INTERACT 70>
  <CHOICE "last-broadcast.main.landing.north" "Zur Eingangshalle gehen" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.main.landing.east" "Zur Ebbetreppe gehen" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LB-HALL>
  <CHOICE "last-broadcast.main.hall.board" "Den Sendeplan untersuchen" "untersuche sendeplan" ,CHOICE-INTERACT 70>
  <CHOICE "last-broadcast.main.hall.north" "Zum Büro gehen" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.main.hall.east" "Zum Sendestudio gehen" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.main.hall.west" "Zur Küche gehen" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.main.hall.up" "Zum Schlafraum gehen" "oben" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.main.hall.south" "Zum Anleger gehen" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LB-OFFICE>
  <CHOICE "last-broadcast.main.office.body" "Die Leiche untersuchen" "untersuche leiche" ,CHOICE-INTERACT 70>
  <CHOICE "last-broadcast.main.office.clock" "Die Uhr untersuchen" "untersuche uhr" ,CHOICE-INTERACT 70>
  <COND (<AND <HELD? ,LB-CHART> <NOT ,LB-CLOCK>> <CHOICE "last-broadcast.main.office.time" "Uhr und Diagramm vergleichen" "vergleiche uhr mit diagramm" ,CHOICE-INTERACT 70>)>
  <COND (<AND <HELD? ,LB-WEIGHT> <NOT ,LB-WEAPON>> <CHOICE "last-broadcast.main.office.weapon" "Leiche und Gewicht vergleichen" "vergleiche leiche mit gewicht" ,CHOICE-INTERACT 70>)>
  <COND (<AND <HELD? ,LB-SPANNER> <NOT <FSET? ,LB-HATCH ,OPENBIT>>> <CHOICE "last-broadcast.main.office.hatch" "Die Luke mit dem Schlüssel öffnen" "benutze luke mit schlüssel" ,CHOICE-INTERACT 70>)>
  <CHOICE "last-broadcast.main.office.south" "Zur Eingangshalle gehen" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (<FSET? ,LB-HATCH ,OPENBIT> <CHOICE "last-broadcast.main.office.down" "Durch die Luke hinabsteigen" "unten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>)
 (<EQUAL? ,HERE ,LB-STUDIO>
  <COND (<AND <HELD? ,LB-DISC> ,LB-SOUND <NOT ,LB-RUTH-CLEARED>> <CHOICE "last-broadcast.main.studio.ruth" "Ruth die Aufnahme zeigen" "zeige lackplatte zu ruth" ,CHOICE-INTERACT 70>)>
  <CHOICE "last-broadcast.main.studio.west" "Zur Eingangshalle gehen" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.main.studio.east" "Zum Kontrollraum gehen" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.main.studio.north" "Zum Überspielgang gehen" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LB-CONTROL>
  <COND (<HELD? ,LB-DISC> <CHOICE "last-broadcast.main.control.disc" "Die Lackplatte auflegen" "stecke lackplatte in grammofon" ,CHOICE-INTERACT 70>)>
  <COND (<HELD? ,LB-STYLUS> <CHOICE "last-broadcast.main.control.stylus" "Die Nadel am Grammofon befestigen" "benutze nadel auf grammofon" ,CHOICE-INTERACT 70>)>
  <COND (<AND <IN? ,LB-DISC ,LB-PLAYER> <IN? ,LB-STYLUS ,LB-PLAYER>> <CHOICE "last-broadcast.main.control.play" "Die Aufnahme abspielen" "spiele grammofon" ,CHOICE-INTERACT 70>)>
  <COND (<IN? ,LB-DISC ,LB-PLAYER> <CHOICE "last-broadcast.main.control.take-disc" "Die Lackplatte nehmen" "nimm lackplatte" ,CHOICE-INTERACT 70>)>
  <CHOICE "last-broadcast.main.control.west" "Zum Sendestudio gehen" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.main.control.north" "Zum Scheibenschneideraum gehen" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.main.control.south" "Zur Werkstatt gehen" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LB-CUTTING>
  <CHOICE "last-broadcast.main.cutting.machine" "Die Maschine untersuchen" "untersuche maschine" ,CHOICE-INTERACT 70>
  <CHOICE "last-broadcast.main.cutting.register" "Das Register untersuchen" "untersuche register" ,CHOICE-INTERACT 70>
  <COND (<AND <IN? ,LB-WEIGHT ,LB-CUTTER> <FSET? ,LB-CUTTER ,OPENBIT>> <CHOICE "last-broadcast.main.cutting.weight" "Das Gegengewicht nehmen" "nimm gewicht" ,CHOICE-INTERACT 70>)>
  <COND (<AND <HELD? ,LB-DISC> ,LB-SOUND <NOT ,LB-PROVENANCE>> <CHOICE "last-broadcast.main.cutting.provenance" "Register und Lackplatte vergleichen" "vergleiche register mit lackplatte" ,CHOICE-INTERACT 70>)>
  <CHOICE "last-broadcast.main.cutting.south" "Zum Kontrollraum gehen" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.main.cutting.east" "Zum Archiv gehen" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LB-ARCHIVE>
  <CHOICE "last-broadcast.main.archive.sleeve" "Die Hülle untersuchen" "untersuche hülle" ,CHOICE-INTERACT 70>
  <COND (<NOT <FSET? ,LB-SLEEVE ,OPENBIT>> <CHOICE "last-broadcast.main.archive.open" "Die Hülle öffnen" "öffne hülle" ,CHOICE-INTERACT 70>)>
  <COND (<AND <IN? ,LB-DISC ,LB-SLEEVE> <FSET? ,LB-SLEEVE ,OPENBIT>> <CHOICE "last-broadcast.main.archive.disc" "Die Lackplatte nehmen" "nimm lackplatte" ,CHOICE-INTERACT 70>)>
  <COND (<IN? ,LB-LEDGER ,LB-ARCHIVE> <CHOICE "last-broadcast.main.archive.ledger" "Das Lohnbuch nehmen" "nimm lohnbuch" ,CHOICE-INTERACT 70>)>
  <CHOICE "last-broadcast.main.archive.west" "Zum Scheibenschneideraum gehen" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LB-WORKSHOP>
  <COND (<IN? ,LB-STYLUS ,LB-WORKSHOP> <CHOICE "last-broadcast.main.workshop.stylus" "Die Abtastnadel nehmen" "nimm nadel" ,CHOICE-INTERACT 70>)>
  <COND (<IN? ,LB-SPANNER ,LB-WORKSHOP> <CHOICE "last-broadcast.main.workshop.spanner" "Den Wartungsschlüssel nehmen" "nimm schlüssel" ,CHOICE-INTERACT 70>)>
  <CHOICE "last-broadcast.main.workshop.north" "Zum Kontrollraum gehen" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.main.workshop.down" "Zum Generatorraum hinabsteigen" "unten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.main.workshop.east" "Zum Lohnbüro gehen" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LB-GENERATOR>
  <COND (<IN? ,LB-CHART ,LB-GENERATOR> <CHOICE "last-broadcast.main.generator.chart" "Das Spannungsdiagramm nehmen" "nimm diagramm" ,CHOICE-INTERACT 70>)>
  <CHOICE "last-broadcast.main.generator.up" "Zur Werkstatt hinaufsteigen" "oben" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.main.generator.north" "Zur Kabeldurchführung gehen" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.main.generator.east" "Zum Einlasssumpf gehen" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LB-PASSAGE>
  <CHOICE "last-broadcast.main.passage.stain" "Den Fleck untersuchen" "untersuche fleck" ,CHOICE-INTERACT 70>
  <COND (<AND <HELD? ,LB-SPANNER> <NOT <FSET? ,LB-HATCH ,OPENBIT>>> <CHOICE "last-broadcast.main.passage.hatch" "Die Luke mit dem Schlüssel öffnen" "benutze luke mit schlüssel" ,CHOICE-INTERACT 70>)>
  <COND (<AND <HELD? ,LB-BOOTS> <NOT ,LB-TRACE>> <CHOICE "last-broadcast.main.passage.trace" "Fleck und Stiefel vergleichen" "vergleiche fleck mit stiefel" ,CHOICE-INTERACT 70>)>
  <CHOICE "last-broadcast.main.passage.south" "Zum Generatorraum gehen" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (<FSET? ,LB-HATCH ,OPENBIT> <CHOICE "last-broadcast.main.passage.up" "Durch die Luke hinaufsteigen" "oben" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>)
 (<EQUAL? ,HERE ,LB-KITCHEN>
  <COND (<NOT <FSET? ,LB-BAG ,OPENBIT>> <CHOICE "last-broadcast.main.kitchen.bag" "Die Arzttasche öffnen" "öffne tasche" ,CHOICE-INTERACT 70>)>
  <COND (<AND <IN? ,LB-DRESSING ,LB-BAG> <FSET? ,LB-BAG ,OPENBIT>> <CHOICE "last-broadcast.main.kitchen.dressing" "Den Verband nehmen" "nimm verband" ,CHOICE-INTERACT 70>)>
  <COND (<HELD? ,LB-DRESSING> <CHOICE "last-broadcast.main.kitchen.inspect" "Den Verband untersuchen" "untersuche verband" ,CHOICE-INTERACT 70>)>
  <COND (<AND <HELD? ,LB-DRESSING> ,LB-DRESSING-SEEN <NOT ,LB-EDITH-CLEARED>> <CHOICE "last-broadcast.main.kitchen.edith" "Edith den Verband zeigen" "zeige verband zu edith" ,CHOICE-INTERACT 70>)>
  <CHOICE "last-broadcast.main.kitchen.east" "Zur Eingangshalle gehen" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.main.kitchen.west" "Zum Telegrafenraum gehen" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LB-TELEGRAPH>
  <COND (<IN? ,LB-RECEIPT ,LB-TELEGRAPH> <CHOICE "last-broadcast.main.telegraph.receipt" "Den Beleg nehmen" "nimm beleg" ,CHOICE-INTERACT 70>)>
  <COND (<HELD? ,LB-RECEIPT> <CHOICE "last-broadcast.main.telegraph.inspect" "Den Beleg untersuchen" "untersuche beleg" ,CHOICE-INTERACT 70>)>
  <COND (<AND <HELD? ,LB-RECEIPT> ,LB-RECEIPT-SEEN <NOT ,LB-TOMAS-CLEARED>> <CHOICE "last-broadcast.main.telegraph.tomas" "Tomas den Beleg zeigen" "zeige beleg zu tomas" ,CHOICE-INTERACT 70>)>
  <CHOICE "last-broadcast.main.telegraph.east" "Zur Küche gehen" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.main.telegraph.up" "Zur Antennenplattform steigen" "oben" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.main.telegraph.north" "Zum Schutzraum gehen" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LB-PLATFORM>
  <CHOICE "last-broadcast.main.platform.down" "Zum Telegrafenraum hinabsteigen" "unten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.main.platform.east" "Zum Schlafraum gehen" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.main.platform.north" "Zum Dachvorsprung gehen" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LB-BUNKROOM>
  <CHOICE "last-broadcast.main.bunkroom.ada" "Ada untersuchen" "untersuche ada" ,CHOICE-INTERACT 70>
  <CHOICE "last-broadcast.main.bunkroom.schedule" "Den Dienstplan untersuchen" "untersuche dienstplan" ,CHOICE-INTERACT 70>
  <COND (<IN? ,LB-BOOTS ,LB-BUNKROOM> <CHOICE "last-broadcast.main.bunkroom.boots" "Die Stiefel nehmen" "nimm stiefel" ,CHOICE-INTERACT 70>)>
  <COND (<HELD? ,LB-BOOTS> <CHOICE "last-broadcast.main.bunkroom.inspect" "Die Stiefel untersuchen" "untersuche stiefel" ,CHOICE-INTERACT 70>)>
  <COND (<HELD? ,LB-LEDGER> <CHOICE "last-broadcast.main.bunkroom.ledger" "Das Lohnbuch untersuchen" "untersuche lohnbuch" ,CHOICE-INTERACT 70>)>
  <COND (<AND <HELD? ,LB-LEDGER> ,LB-LEDGER-SEEN <NOT ,LB-MOTIVE>> <CHOICE "last-broadcast.main.bunkroom.motive" "Ada das Lohnbuch zeigen" "zeige lohnbuch zu ada" ,CHOICE-INTERACT 70>)>
  <COND (,LB-RECONSTRUCTED <CHOICE "last-broadcast.main.bunkroom.accuse" "Ada beschuldigen" "beschuldige ada" ,CHOICE-INTERACT 70>)>
  <CHOICE "last-broadcast.main.bunkroom.down" "Zur Eingangshalle hinabsteigen" "unten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.main.bunkroom.west" "Zur Antennenplattform gehen" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.main.bunkroom.north" "Zur Beweisnische gehen" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 >
 <COND (<AND <LB-COMPLETE?> <NOT ,LB-RECONSTRUCTED>>
  <CHOICE "last-broadcast.main.reconstruct" "Den Fall rekonstruieren" "rekonstruiere fallbuch" ,CHOICE-INTERACT 90>)>
>









<ROUTINE SUGGEST-ACTIONS () <LB-MAIN-CHOICES> <LX-ANNEX-CHOICES>>

;"Isolated return-line demonstration. None of this writes case evidence."
<GLOBAL LB-RETURN-COUPLED <>>
<GLOBAL LB-RETURN-PENDING <>>
<GLOBAL LB-RETURN-MARK 0>
<GLOBAL LB-RETURN-OPEN-SEEN <>>
<GLOBAL LB-RETURN-CLOSED-SEEN <>>

<ROUTINE LB-JOB-BOARD-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "Pikes Arbeitsauftrag in Bleistift: RÜCKLEITUNG BEI OFFENEM UND GESCHLOSSENEM TRENNHEBEL PRÜFEN. Die Kurbelglocke muss in beiden Fällen schlagen. Niemals einen klaren Glockenton ohne die zugehörige Markierung als Beweis nehmen. Keine Verbindung zur Antenne." CR>
        <RTRUE>)>>



<ROUTINE LB-PROVING-CRANK-F ()
 <COND (<VERB? EXAMINE>
        <COND (,LB-RETURN-PENDING <TELL "Die Feder läuft ab. Der Prüfschlag ist noch nicht erfolgt." CR>)
              (T <TELL "Nach dem Aufziehen bleibt genug Zeit, den Empfänger zu erreichen. Die Federwelle schlägt außerdem rein mechanisch auf die Glocke vor Ort, ganz ohne Draht." CR>)>
        <RTRUE>)
       (<VERB? SPIN WIND PUSH MOVE>
        <COND (,LB-RETURN-PENDING
               <TELL "Die Auslösung läuft bereits. Nochmaliges Aufziehen beschleunigt sie nicht." CR>)
              (T <SETG LB-RETURN-PENDING T>
                 <TELL "Du ziehst die Feder auf und spürst, wie die Ratsche greift. Pike löst den Faden aus den Zähnen. „Nur zu. Zuerst kommt die Kurbelglocke. Auf die andere kommt es uns an.“" CR>
                 <ENABLE <QUEUE I-LB-RETURN-STRIKE 4>>)>
        <RTRUE>)>>

<ROUTINE LB-RETURN-CUTOUT-F ()
 <COND (<VERB? EXAMINE>
        <COND (,LB-RETURN-COUPLED <TELL "Der Hebel ist geschlossen und überbrückt die Kontakte. Der Empfänger kann nun auf einen Impuls antworten, doch die Antenne bleibt getrennt." CR>)
              (T <TELL "Der angehobene Hebel lässt eine Lücke zwischen den Kontakten. Die Glocke vor Ort schlägt trotzdem, aber die Rückleitung kann keinen Impuls tragen." CR>)>
        <RTRUE>)
       (<VERB? CLOSE PUSH>
        <COND (,LB-RETURN-COUPLED <TELL "Der Hebel ist bereits geschlossen." CR>)
              (T <SETG LB-RETURN-COUPLED T> <TELL "Du schließt den Hebel. Beide Kupferenden berühren nun dieselbe Klinge." CR>)>
        <RTRUE>)
       (<VERB? OPEN MOVE RAISE>
        <COND (,LB-RETURN-COUPLED
               <SETG LB-RETURN-COUPLED <>>
               <TELL "Du hebst die Klinge heraus. Die Glocke vor Ort bleibt mit der Feder verbunden, die Rückleitung nicht." CR>)
              (T <TELL "Der Hebel ist bereits offen." CR>)>
        <RTRUE>)>>

<ROUTINE LB-PROOF-BELLS-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Eine Stange führt von der Feder durch die Wand zur Glocke CRANK. Die Glocke RETURN hat keine Stange; ein Elektromagnet trägt ihren kleinen Hammer." CR>
        <RTRUE>)
       (<VERB? LISTEN> <LB-PROOF-LISTEN>)
       (<VERB? KNOCK>
        <TELL "Dein Fingernagel erzeugt einen hohen Ton auf dem Messing. Er klingt überraschend offiziell; es ist aber nur dein Fingernagel." CR>
        <RTRUE>)>>

<ROUTINE LB-PROOF-LISTEN ()
 <COND (,LB-RETURN-PENDING <TELL "Die Hämmer sind noch nicht gefallen. Warte hier; sie sind nah genug, um sie am Klang zu unterscheiden." CR>)
       (T <TELL "Die Glocken schweigen. Der Papierstreifen zeigt, was in deiner Abwesenheit geschah." CR>)>
 <RTRUE>>

<ROUTINE LB-PROOF-STRIP-F ()
 <COND (<VERB? EXAMINE READ>
        <COND (<EQUAL? ,LB-RETURN-MARK 0>
               <TELL "Das Papier ist leer. Jeder Hammer markiert beim Fallen seine Spur, auch wenn niemand hier zuhört." CR>)
              (<EQUAL? ,LB-RETURN-MARK 1>
               <SETG LB-RETURN-OPEN-SEEN T>
               <TELL "Die letzte Reihe hat einen Punkt unter CRANK. Die Spur unter RETURN ist unberührt. Es hat zwar geklingelt, aber durch den Draht kam nichts zurück." CR>)
              (T <SETG LB-RETURN-CLOSED-SEEN T>
                 <TELL "Die letzte Reihe hat zwei Punkte, einen unter CRANK und einen unter RETURN. Der zweite Hammer antwortete auf einen Impuls; der erste wäre auch ohne ihn gefallen." CR>)>
        <RTRUE>)>>

<ROUTINE I-LB-RETURN-STRIKE ()
 <SETG LB-RETURN-PENDING <>>
 <SETG LB-RETURN-MARK <COND (,LB-RETURN-COUPLED 2) (T 1)>>
 <RFALSE>>
;"Roof watch: a direct sight, an apparent second light, and a reversible check.
  These observations belong to the roof and never enter the murder casebook."

<GLOBAL LB-LOW-WET-SEEN <>>
<GLOBAL LB-LOW-DRY-SEEN <>>
<GLOBAL LB-WATCH-ENTERED <>>











<ROUTINE LB-WATCH-SHEET-F ()
 <COND (<VERB? EXAMINE READ>
        <COND (,LB-WATCH-ENTERED
               <TELL "GEZÄHLTE LICHTER (nasses Dach): 2. BESTÄTIGTE LAMPEN: 1. Die 2 steht klein daneben, doch Mabel hat sie nicht ausradiert." CR>)
              (T <TELL "Die gedruckten Kästchen unterscheiden GEZÄHLTE LICHTER von BESTÄTIGTEN LAMPEN. Mabels Bleistift hält dazwischen inne. Du könntest den unteren Schlitz oder den oberen Rahmen prüfen, ohne für sie ein Kästchen auszufüllen." CR>)>
        <RTRUE>)>>

<ROUTINE LB-FEN-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Mabel wringt den Handschuh in Richtung der Finger aus. Sie könnte die Lampen oder das Wachblatt erklären." CR>
        <RTRUE>)
       (<VERB? TELL>
        <COND (<EQUAL? ,PRSI ,LB-MARKER-TOPIC>
               <COND (,LB-WATCH-ENTERED
                      <TELL "Mabel legt einen sauberen Handschuh auf den Bleistift, damit er nicht wegrollt. „Ich habe die erste Zahl stehen lassen. Von einem perfekten Blatt lernt niemand viel.“" CR>)
                     (<AND ,LB-LOW-WET-SEEN ,LB-LOW-DRY-SEEN>
                      <SETG LB-WATCH-ENTERED T>
                      <TELL "Mabel legt den nassen Handschuh auf den Sims und schreibt in zwei getrennte Kästchen. „Zwei Lichter, eine Leuchte. Meine Ablösung soll nicht raten müssen, was ich meinte.“" CR>)
                     (T <TELL "Mabel schüttelt einen Regentropfen vom kleinen Finger. „Unten habe ich zwei gezählt. Oben soll ich sehen, wie viele tatsächlich angeschraubt sind. Sieh selbst nach, bevor ich eine Zahl ins falsche Kästchen schreibe.“" CR>)>)
              (<EQUAL? ,PRSI ,LB-WATCH-SHEET>
               <TELL "„Die gedruckten Kästchen sind das Gute daran“, sagt Mabel und legt einen Finger auf das erste. „Mein Vorgänger verwendete dasselbe Kästchen für Lampen und für jeden Schimmer, der wie eine aussah.“" CR>)
              (T <TELL "„Das Blatt oder die Lampen?“ Sie schiebt den Daumennagel in eine Naht. „Falls es um das Büro geht: Ich war die ganze Schicht nicht unterhalb des Dachs.“" CR>)>
        <RTRUE>)
       (<VERB? ACCUSE>
        <TELL "Mabel legt den Bleistift auf den Sims. „Welche dieser Stufen bringt mich ins Büro?“ Du hast keine Antwort darauf; die Untersuchung bleibt offen." CR>
        <RTRUE>)
       (T <LB-MANNERS ,LB-FEN>)>>

<ROUTINE LB-WATCH-RECESS-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,LB-WATCH-ENTERED
               <TELL "Mabel Fen hat einen nassen Handschuh auf den Sims gelegt. Auf ihrem Wachblatt stehen nun zwei sehr unterschiedliche Zahlen in benachbarten Kästchen.">)
              (T <TELL "Mabel Fen drückt Wasser aus den Fingerspitzen eines nassen Handschuhs. Sie hat einen Bleistiftstrich über das Wachblatt gezogen, aber kurz vor dem Feld LAMPEN angehalten.">)>
        <TELL " Im Westen liegt der untere Ausguck, im Osten der Lichtmesssteg und im Norden der obere Ausguck." CR>
        <RTRUE>)>>

;"Gear for the shore crew. Showing an object and handing it over are different acts."

<GLOBAL LB-COAT-BRUSHED <>>
<GLOBAL LB-COAT-MENDED <>>
<GLOBAL LB-COAT-PENDING <>>
<GLOBAL LB-COAT-ISSUED <>>

<ROUTINE LB-GEAR-ROSTER-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "NOLL, UFERRUNDE. Die Zeile für seinen Ersatzmantel ist leer. Darunter schrieb jemand klein: NICHT DAS GESTELL, DER MENSCH. Ein Mantel am Gestell hat ihn noch nie trocken gehalten." CR>
        <RTRUE>)>>











<ROUTINE LB-SEAM-BLOCK-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Ein Ende des Eichenholzes ist wie ein Handgelenk abgerundet. In seiner Nähe sind keine Messerkerben." CR>)
       (<VERB? RUB TOUCH>
        <TELL "Du könntest eine nasse Manschette über das Holz ziehen, ohne selbst einen losen Faden daran hängen zu lassen." CR>)
       (T <RFALSE>)>
 <RTRUE>>











<ROUTINE LB-WEATHER-STRAP-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Auf dem unbeschädigten Teil des Riemens perlt der Regen ab. Am eingeschnittenen Ende hat sich das Öl gelöst, und Wasser dringt sofort ein." CR>)
       (<VERB? RUB TOUCH>
        <TELL "Eine Seite gleitet unter deinen Fingern weg; am Schnitt bleiben die nassen Fasern hängen. Nun weißt du, warum ein Riss in der Manschette wichtig ist." CR>)
       (T <RFALSE>)>
 <RTRUE>>

;"The loose board travels in the world, not in a narration-only queue."
<GLOBAL LB-BOARD-WASH 0>

<ROUTINE LB-SORTING-TALLY-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "Die Streifen sortieren das Packmaterial danach, wo es passt, nicht danach, wem es gehört. ROT: ÜBER DEN SCHNITT. Der Klapprahmen löst sich vom Netzbogen, wenn das Wasser ein Stück nimmt." CR>
        <RTRUE>)>>

<ROUTINE LB-RUNNEL-LIP-F (RARG)
 <COND (<EQUAL? .RARG ,M-ENTER>
        <COND (<AND <EQUAL? ,LB-BOARD-WASH 0> <IN? ,LB-DRIFT-BOARD ,LB-RUNNEL-LIP>>
               <SETG LB-BOARD-WASH 1> <ENABLE <QUEUE I-LB-BOARD-DRIFT 4>>)>)
       (<EQUAL? .RARG ,M-LOOK>
        <TELL "Der Boden fällt weg in einen weißen Rinnenkanal, der zum Sieb abfließt. Der Anleger von Saint Bride liegt oben und die Siebtreppe im Osten." CR>
        <COND (<IN? ,LB-DRIFT-BOARD ,LB-RUNNEL-PROP>
               <TELL "Das rot gestreifte Brett stößt entlang der inneren Lippe, immer noch sichtbar, aber hinter den Fingern." CR>)>
        <RTRUE>)>>

<ROUTINE I-LB-BOARD-DRIFT ()
 <COND (<EQUAL? ,LB-BOARD-WASH 1>
        <COND (<IN? ,LB-DRIFT-BOARD ,LB-RUNNEL-LIP>
               <MOVE ,LB-DRIFT-BOARD ,LB-RUNNEL-PROP>
               <SETG LB-BOARD-WASH 2>
               <ENABLE <QUEUE I-LB-BOARD-DRIFT 4>>
               <COND (<HERE? LB-RUNNEL-LIP>
                      <TELL CR "Wasser hebt das rot gestreifte Ende und bringt das Brett an der trockenen Kante vorbei. Man sieht es immer noch, braucht aber etwas länger als einen Arm." CR>
                      <RTRUE>)>)
              (T <SETG LB-BOARD-WASH 3>)>)
       (<EQUAL? ,LB-BOARD-WASH 2>
        <SETG LB-BOARD-WASH 3>
        <COND (<IN? ,LB-DRIFT-BOARD ,LB-RUNNEL-PROP>
               <MOVE ,LB-DRIFT-BOARD ,LB-DRAIN-STRAINER>
               <COND (<HERE? LB-RUNNEL-LIP>
                      <TELL CR "Der Streifen rutscht um die Biegung zum Eisensieb am Netzbogen. Das Wasser hier ist jetzt frei davon." CR>
                      <RTRUE>)
                     (<HERE? LB-STRAINER-LANDING>
                      <TELL CR "Das rot gestreifte Brett trifft auf das Sieb und bleibt stehen, das Wasser klettert zwischen den Balken und fällt auf die andere Seite." CR>
                      <RTRUE>)>)>)>
 <RFALSE>>

<ROUTINE LB-RUNNEL-PROP-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (<IN? ,LB-DRIFT-BOARD ,LB-RUNNEL-PROP>
               <TELL "Das seichte Wasser fließt schnell. Der rote Streifen treibt mit der Strömung zum Sieb." CR>)
              (T <TELL "Wasser umreißt die nahe Lippe und dreht sich dann scharf in Richtung eines Eisensiebes stromabwärts." CR>)>
        <RTRUE>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,LB-RUNNEL-PROP>>
        <TELL "Es gibt keinen Grund, dem Sturm ein zweites Stück Ausrüstung zu geben." CR>
        <RTRUE>)>>

<ROUTINE LB-RUNNEL-CONT ()
 <COND (<AND <EQUAL? ,PRSO ,LB-DRIFT-BOARD> <VERB? TAKE>>
        <TELL "Das Brett ist über die trockene Kante hinausgetrieben." CR>
        <RTRUE>)>>

<ROUTINE LB-DRAIN-STRAINER-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (<IN? ,LB-DRIFT-BOARD ,LB-DRAIN-STRAINER>
               <TELL "Die Korkplatte wird hier durch den Strom verpinnt, ihr Streifen geht unter das Scharnier." CR>)
              (T <TELL "Regen zieht Rindenfragmente durch die Riegel. Nichts von der Breite eines Brettes würde es darunter schaffen." CR>)>
        <COND (<FSET? ,LB-DRAIN-STRAINER ,ONBIT>
               <TELL "Der schwenkbare Rahmen ist genug gekippt, um nach innen zu gelangen." CR>)
              (T <TELL "Sie könnten den klappbaren Rahmen durch das lockere Gegengewicht öffnen." CR>)>
        <RTRUE>)
       (<VERB? OPEN MOVE>
        <COND (<FSET? ,LB-DRAIN-STRAINER ,ONBIT> <TELL "Der Rahmen ist bereits auf sein Gewicht." CR>)
              (T <FSET ,LB-DRAIN-STRAINER ,ONBIT>
                 <TELL "Man nimmt die Spielräume des Gegengewichts und die Klapprahmen kippen. Ein Brett, das hier gefangen ist, wäre jetzt in Reichweite." CR>)>
        <RTRUE>)
       (<VERB? CLOSE PUSH>
        <COND (<FSET? ,LB-DRAIN-STRAINER ,ONBIT>
               <FCLEAR ,LB-DRAIN-STRAINER ,ONBIT>
               <TELL "Man entspannt den Rahmen nach unten. Seine äußere Schiene ist zu breit, um herumzugreifen." CR>)
              (T <TELL "Der Rahmen ist bereits unten." CR>)>
        <RTRUE>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,LB-DRAIN-STRAINER>>
        <TELL "Das Sieb ist eine Möglichkeit, Dinge wiederherzustellen, kein Speicher für sie." CR>
        <RTRUE>)>>

<ROUTINE LB-STRAINER-CONT ()
 <COND (<AND <EQUAL? ,PRSO ,LB-DRIFT-BOARD> <VERB? TAKE> <NOT <FSET? ,LB-DRAIN-STRAINER ,ONBIT>>>
        <TELL "Sie können es sehen, aber die äußere Schiene hält Ihren Arm zurück. Öffnen Sie den Klapprahmen, um es zu erreichen." CR>
        <RTRUE>)>>

<ROUTINE LB-DRIFT-BOARD-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Ein roter Streifen verläuft über ein dickes Korkbrett, an einem Ende sind Wasserspuren. Die Strömung trug es stromabwärts bis zum Eisensieb." CR>)
       (<VERB? RUB TOUCH>
        <TELL "Der Kork gibt unter dem Finger leicht nach. Der Streifen ist noch frisch genug, um im Regen sichtbar zu sein." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-SEINE-ROLL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Ein Knoten umhüllt den ältesten Teil des Netzes, wo er den geringsten Schaden anrichten kann. Vom Bogen aus kann man hinunterschauen, wo die Rinde am Sieb anhält." CR>)
       (<VERB? TOUCH RUB>
        <TELL "Das Netz ist oben trocken und unten gesalzen. Jemand hat es hier gebunden, um das nächste hohe Wasser davon abzuhalten, es zu einem zweiten Sieb zu machen." CR>)
       (T <RFALSE>)>
 <RTRUE>>

;"Edith's kitchen and Ruth's studio. This exchange has no evidence effects."
<GLOBAL LB-TEA-SCENE 0>

<ROUTINE LB-BLUE-CUP-F ("OPTIONAL" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<AND <HERE? LB-KITCHEN> <EQUAL? ,LB-TEA-SCENE 3>>
               <TELL "Der " D ,LB-BLUE-CUP " steht wieder neben Ediths Becher, leer und mit dem Griff zum freien Stuhl gedreht." CR>)
              (<AND <HERE? LB-KITCHEN> <EQUAL? ,LB-TEA-SCENE 2>>
               <TELL "Der " D ,LB-BLUE-CUP " steht ebenfalls hier, leer. Ein dunkles Teeblatt klebt am Boden." CR>)
              (<HERE? LB-KITCHEN>
               <TELL "Ein " D ,LB-BLUE-CUP " steht in deiner Reichweite. Sein Tee ist kalt geworden." CR>)
              (T <TELL "Ein " D ,LB-BLUE-CUP " steht dort, wo du ihn zurückgelassen hast." CR>)>
        <RTRUE>)
       (.CONTEXT <RFALSE>) (<VERB? EXAMINE>
        <COND (<G? ,LB-TEA-SCENE 1>
               <TELL "Am Boden des leeren Bechers befindet sich ein Fleck in Form eines kleinen Landes, um den Griff herum hat sich die Glasur bis zum Ton abgenutzt." CR>)
              (T <TELL "Eine blaue Tasse mit einem Chip gegenüber dem Griff. Der Tee darin ist kalt geworden. Wer ihn normalerweise hält, hat eine daumengroße Mulde in der Glasur getragen." CR>)>)
       (<VERB? TOUCH RUB>
        <TELL "Der Chip ist rauh. Drehen Sie den Griff in die andere Richtung und Ihre Lippe würde ihn nie finden." CR>)
       (<VERB? DRINK DRINK-FROM>
        <COND (<G? ,LB-TEA-SCENE 1> <TELL "Der Becher ist leer." CR>)
              (T <TELL "Der Tee ist kalt und nicht deiner. Du trinkst ihn nicht." CR>)>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-EDITH-TEA-TOPIC ()
 <COND (<EQUAL? ,LB-TEA-SCENE 3>
        <TELL "Edith dreht den blauen Griff in Richtung des leeren Stuhls. „Ich werde den Wasserkocher wieder anziehen, wenn sie sie ablassen. Ich kann warten, bis sie fragt." CR>)
       (<EQUAL? ,LB-TEA-SCENE 2>
        <TELL "\"Hat sie es selbst gehalten?\" Edith nimmt ihre Hand vom Beutelverschluss. \"Gut. Ich wollte gehen und sehen. Ich wollte nicht, dass sie gesehen wird.\"" CR>)
       (T <TELL "Edith rührt sich einmal, obwohl der Zucker schon lange untergegangen ist. „Blau gehört Ruth. Sie sagte, sie müsse zurück zum Mikrofon. Ich legte es dort hin, wo ihre Hand es finden würde. Sie schaut auf den stillen Becher. „Sie wurde nicht gebeten, es zu verlassen." CR>)>
 <RTRUE>>

<ROUTINE LB-RUTH-TEA-TOPIC ()
 <COND (<G? ,LB-TEA-SCENE 1>
        <TELL "\"Ich war nicht durstig\", sagt Ruth. Dann, viel ruhiger, \"Sag Edith, dass ich runterkomme, wenn ich hier fertig bin. Ich werde es nicht als gesehen bezeichnen.\"" CR>)
       (<EQUAL? ,LB-TEA-SCENE 1>
        <TELL "Ruth nimmt ihre Hand vom Mikrofonständer. „Wenn du sie für mich mitgebracht hast, ist die Leiste in Ordnung. Ich kann sie abholen. Du musst mich nicht sehen." CR>)
       (T <TELL "\"Ich habe meine verlassen, wo Edith sie hingestellt hat\", sagt Ruth. Ihre Hand schließt sich um nichts herum. \"Sie hat einen Chip. Sie dreht ihn immer nach hinten.\"" CR>)>
 <RTRUE>>

<ROUTINE LB-RUTH-CUP ()
 <COND (<NOT <HELD? ,LB-BLUE-CUP>>
        <TELL "Der Becher müsste zuerst in deiner Hand sein." CR>)
       (<VERB? SHOW>
        <COND (<G? ,LB-TEA-SCENE 1>
               <TELL "Ruth lächelt, ohne ihre Zähne zu zeigen. \"Es ist die richtige Tasse. Es war vorher die richtige Tasse.\"" CR>)
              (T <SETG LB-TEA-SCENE 1>
                 <TELL "Ruth dreht den Chip von sich weg. \"Muss der Becher auch sagen, wo ich war?\" Sie sieht, wie deine Hand ihn immer noch hält. \"Wenn du ihn mir gebracht hast, ist der Vorsprung in Ordnung.\"" CR>)>)
       (T <LB-SET-TEA-DOWN>)>
 <RTRUE>>

<ROUTINE LB-SET-TEA-DOWN ()
 <COND (<NOT <AND <HELD? ,LB-BLUE-CUP> <HERE? LB-STUDIO>>>
        <TELL "Nehmen Sie zuerst den Becher und bringen Sie ihn in Reichweite der Leiste." CR>)
       (<G? ,LB-TEA-SCENE 1>
        <MOVE ,LB-BLUE-CUP ,LB-STUDIO-LEDGE>
        <TELL "Du legst die leere Tasse neben sie. Diesmal nickt sie nur." CR>)
       (T <MOVE ,LB-BLUE-CUP ,LB-STUDIO-LEDGE>
          <COND (<EQUAL? ,LB-TEA-SCENE 1>
                 <TELL "Sie lassen den Becher auf dem Filz liegen, mit dem Chip nach hinten. Ruth wartet, bis Ihre Hand weg ist. ">)
                (<EQUAL? ,PRSI ,LB-RUTH>
                 <TELL "Ruth nimmt den blauen Becher in ihre freie Hand und legt ihn auf den Filz. Die andere Hand kommt vom Standplatz weg. ">)
                (T <TELL "Du legst den blauen Becher auf den Filz. Ausnahmsweise klickt nichts im Raum. ">)>
          <SETG LB-TEA-SCENE 2>
          <TELL "Sie rutscht einen Finger durch den Griff, dann einen zweiten. „Sie drehte es so, auch wenn ich sie nicht brauchte. Es bleibt nur noch eine Schwalbe übrig. Sie beendet sie und lässt den Becher dort, wo sie war. „Sag ihr, dass ich nach unten kommen werde, wenn ich fertig bin." CR>)>
 <RTRUE>>

<ROUTINE LB-EDITH-CUP ()
 <COND (<NOT <HELD? ,LB-BLUE-CUP>>
        <TELL "Nimm zuerst den Becher in die Hand." CR>)
       (<VERB? SHOW>
        <COND (<G? ,LB-TEA-SCENE 1>
               <TELL "Edith schaut auf den leeren Becher. „Das ist Ruths. Ich weiß. Sie können es mir geben, wenn sie fertig ist." CR>)
              (T <TELL "\"Es ist nur ihr Tee\", sagt Edith. Sie dreht den Chip mit der Spitze ihres Löffels von dir weg." CR>)>)
       (T <MOVE ,LB-BLUE-CUP ,LB-KITCHEN>
          <COND (<EQUAL? ,LB-TEA-SCENE 2>
                 <SETG LB-TEA-SCENE 3>
                 <TELL "Edith legt den Becher neben ihren eigenen. Sie geben an, dass Ruth nach unten kommen wird, wenn sie fertig ist. Edith zieht den leeren Stuhl mit ihrem Fuß heraus, nur einen kleinen Kratzer. „Dann setze ich mich hier. Sie berührt ihre Tasche nicht." CR>)
                (T <TELL "Edith nimmt den Becher und legt seinen Chip in Richtung Wand. \"Es kann hier warten.\"" CR>)>)>
 <RTRUE>>

<ROUTINE LB-STUDIO-LEDGE-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,LB-STUDIO-LEDGE> <EQUAL? ,PRSO ,LB-BLUE-CUP>>
        <LB-SET-TEA-DOWN>)
       (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (<IN? ,LB-BLUE-CUP ,LB-STUDIO-LEDGE>
               <TELL "Der blaue Becher steht auf dem Filz, sein Chip zur Wand gedreht." CR>)
              (T <TELL "Der Filz dämpft jedes Klappern, wenn Ruth neben dem offenen Mikrofon etwas ablegt." CR>)>
        <RTRUE>)>>

<ROUTINE LB-TEA-CODA ()
 <COND (<AND <EQUAL? ,LB-TEA-SCENE 3> <IN? ,LB-BLUE-CUP ,LB-KITCHEN>>
        <TELL "Nach der Ankündigung setzt Edith den Wasserkocher wieder auf die Range. Sie verlässt den blauen Becher mit dem Griff zum leeren Stuhl." CR CR>)>>

;"Bess wants the name kept; Len wants the warmth dispatched. Neither needs
  to be told anything about Vane. Two acceptable outcomes, no case flags."













<ROUTINE LB-PACKING-LESSON-F ()
 <COND (<VERB? READ EXAMINE>
        <TELL "Die Lektion ist in Wolle genäht, nicht geschrieben: eine lockere Schleife auf der einen Seite; eine enge auf der anderen. Kleine bestickte Hände zeigen, wie man ein Paket schließt, ohne zu zeigen, was drin ist." CR>
        <RTRUE>)
       (<VERB? TOUCH RUB>
        <TELL "Die Enden des Fadens sind an der Vorderseite verknotet. Wer auch immer das gemacht hat, wollte, dass Kinder spüren, wohin die Finger gehen." CR>
        <RTRUE>)>>







<ROUTINE LB-RELIEF-BASIN-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
        <TELL "Das Wasser bildet zwei kleine Ringe an der Kupferdehnung, dann einen großen. Das Becken wird in die Schwelle eingeklemmt und hält die zerbrochene Rinne vom Weg ab." CR>
        <RTRUE>)
       (<VERB? LISTEN>
        <TELL "Die Delle beantwortet einen fallenden Tropfen wie die kurze Note eines Holzlöffels auf einer Pfanne." CR>
        <RTRUE>)
       (<VERB? TOUCH TAKE MOVE>
        <TELL "Der Rand gibt keinen Kauf. Unterhalb geht der kleine Weg trocken zum Schlingenboden." CR>
        <RTRUE>)>>

<ROUTINE LB-RELIEF-HATCH-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Ein Schornstein hält es aufrecht. Das Scharnier trägt eine helle Sichel, wo hundert Stiefel neben ihm hinuntergingen." CR>
        <RTRUE>)
       (<VERB? ENTER THROUGH CLIMB-FOO CLIMB-DOWN>
        <DO-WALK ,P?DOWN>
        <RTRUE>)
       (<VERB? CLOSE>
        <TELL "Sein Ende würde direkt in den Schornstein stürzen. Die Route nach unten ist offen." CR>
        <RTRUE>)>>



<ROUTINE LB-BOAT-ROOM-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Ein Rettungsboot sitzt unter dem Dach. Len Sayer stellt Lasten für die Hüttenwege her. Der Schlingenboden ist östlich." CR>
        <RTRUE>)>>

<ROUTINE LB-FELT-FOOTPRINTS-F ()
 <COND (<VERB? EXAMINE FOLLOW>
        <TELL "Die Drucke liefen schräg nach Westen bis zur Theke. Sie wurden mit Strumpffüßen hergestellt; wer das Kind anhob, hatte keine Zeit, seine Schuhe zu finden." CR> <RTRUE>)
       (<VERB? TOUCH RUB>
        <TELL "Der Filz ist weich unter den Fingern, außer wenn das Tuch dünn unter den Fersen getragen hat." CR> <RTRUE>)>>

<ROUTINE LB-DRYING-SAUCERS-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
        <TELL "Die Hälfte der Untertassen hält Wasser und die Hälfte nur ein wenig Flusen. Die mit einem Löwen darauf sitzt ohne Knöpfe unter einem Kinderhemd." CR> <RTRUE>)
       (<VERB? LOOK-UNDER>
        <TELL "Jemand drehte jede Untertasse so, dass der Chip in Richtung Wand war. Unterhalb ist nichts schicker als drei trockene Füße Glasur." CR> <RTRUE>)
       (<VERB? TAKE MOVE>
        <TELL "Wenn Sie die Untertassen bewegen, werden die Hemden weiter tropfen. Die nackten Bretter sind rutschig genug ohne das." CR> <RTRUE>)>>

<ROUTINE LB-LOW-DOOR-F ()
 <COND (<VERB? EXAMINE TOUCH RUB>
        <TELL "In der Grundierung befindet sich ein Daumenabdruck in der Höhe des Riegels. Ein sehr kleiner Daumen könnte Sie in den Laden lassen." CR> <RTRUE>)
       (<VERB? ENTER THROUGH> <DO-WALK ,P?WEST> <RTRUE>)
       (<VERB? OPEN>
        <TELL "Es steht offen. Alles, was Sie tun müssen, ist einen Schritt nach Westen." CR> <RTRUE>)>>

<ROUTINE LB-MEASUREMENTS-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "Die Markierungen sind in drei Händen. Jede Hand hat unten einen Bleistift hinzugefügt: MIT Schuhen, BOOTS, OHNE. Sie brauchten den ganzen Morgen, um sich auf eine Größe für die Treppe zu einigen." CR> <RTRUE>)
       (<VERB? TOUCH RUB>
        <TELL "Der Schornstein ist kühl, aber schwarzer Staub kommt immer noch am Rand des Bandes weg. Der Streifen wird festgehalten." CR> <RTRUE>)>>

<ROUTINE LB-WASHER-WALL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Das Pflaster hat die Farbe eines gehackten Eies. Alle Korbgriffe trugen es in der gleichen Höhe. Wer seine Ladung auf diese Weise trägt, hat nur Platz zum Drehen." CR> <RTRUE>)
       (<VERB? TOUCH RUB>
        <TELL "Es ist trocken, wenn man mit der Schulter darüber läuft. Die Rinne läuft die andere Seite des Spaziergangs hinunter." CR> <RTRUE>)>>

<ROUTINE LB-STRETCHER-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Größe eines Kindes ist an einem Ende und der eines Erwachsenen am anderen Ende verkreidet. Es gibt eine einzige Schleife, so dass jeder, der nur eine gute Hand hat, von beiden Enden aus festhalten kann." CR> <RTRUE>)
       (<VERB? TAKE MOVE>
        <TELL "Es ist hier für den Fall, dass jemand die Kurve nicht aufrecht machen kann, besser, es dort zu lassen, wo zwei Leute es erreichen können." CR> <RTRUE>)
       (<VERB? SIT LIE-DOWN ENTER>
        <TELL "Die Leinwand versenkt sich in einen Sitz, aber die Querstange ist für jemanden konzipiert, der still liegt und nicht bequem wartet." CR> <RTRUE>)>>


<ROUTINE LB-BEAM-GAUGE-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "In der dünnen Lichtmessblende fehlt ein Quadrat. Grauer Himmel scheint durch den Ausschnitt; das ist eine Öffnung im Rahmen, keine zweite Lampe." CR>)
       (<VERB? TOUCH RUB>
        <TELL "Die Kanten des Ausschnitts sind sauber und absichtlich geschnitten. Der Rahmen misst eine Lücke; dahinter ist nichts verborgen." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-LANDING-STEPS-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Nasse Stufen führen vom Anleger hinunter zur Rinnenkante." CR>)
       (<VERB? CLIMB CLIMB-FOO CLIMB-DOWN>
        <DO-WALK ,P?DOWN>)>>

<ROUTINE LB-STATION-CLOCK-LOCATION-F ()
 <COND (<VERB? EXAMINE FIND>
        <TELL "Die Stationsuhr steht draußen am Anleger. Die Tür dorthin liegt im Süden." CR>)>>

<ROUTINE LB-STUDIO-LOCATION-F ()
 <COND (<VERB? EXAMINE FIND>
        <COND (<HERE? LB-HALL> <TELL "Der Eingang zum Studio liegt im Osten." CR>)
              (T <TELL "Vom Büro kommst du nach Süden in die Halle. Dort liegt das Studio im Osten." CR>)>)>>

<ROUTINE LB-PLAYER-LOCATION-F ()
 <COND (<VERB? EXAMINE FIND LISTEN>
        <TELL "Das Grammofon steht hinter der Glastür im Kontrollraum östlich." CR>)>>
