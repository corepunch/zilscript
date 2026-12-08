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
 <COND (,LX-SERVICE-CUT <TELL "Der Zeugenausschnitt hält das Testgerät immer noch frei." CR>)
       (T <SETG LX-SERVICE-CUT T>
        <TELL "Die alte Schaltung fällt mit einem Klick aus. Der kurze Weg vom Test Rack zur Transfer Recess ist klar. Dieser Ausschnitt hat nichts mit der Luke unter dem Büro zu tun." CR>)>>

<ROUTINE LX-SEAL-AUDIT ()
 <COND (,LX-MARKED-ACCOUNTS <TELL "Die Ausrüstung unter einem Dach ist bereits auf dem Arbeiterexemplar." CR>)
       (T <SETG LX-MARKED-ACCOUNTS T>
        <TELL "Man drückt das Gerät in unbenutztes Wachs und markiert dann die Kopie des Besitzers mit Bleistift, damit sie nicht umgeschaltet werden können. Die Kohleklemme im Duplizierraum kann sie nun nebeneinander halten." CR>)>>

<ROUTINE LX-READ-AUDIT ()
 <COND (<NOT ,LX-MARKED-ACCOUNTS> <TELL "Die Kopien sind optisch identisch. Markieren Sie die Kopie des Arbeiters zuerst mit dem Paketstempel, oder ein Umschlag könnte den gesamten Vergleich rückgängig machen." CR>)
       (,LX-AUDITED <TELL "Die beiden Spalten unterscheiden sich voneinander, so dass die eingeklemmten Beweise nicht gestört werden müssen." CR>)
       (T <SETG LX-AUDITED T>
        <TELL "Die andere Spalte ist klar. Das ist kein Lohn, der nie verdient wurde: Die Arbeit eines Mannes wird auf einem Blatt gutgeschrieben und auf dem anderen Vane bezahlt. Sie merken die Zahl für die Männer selbst, getrennt vom Mord." CR>)>>

<ROUTINE LX-REGISTER-LISTENER ()
 <COND (,LX-SECOND-WITNESS <TELL "Sie haben bereits die Beobachtung des Zuhörers kopiert, ohne sie als Sichtung zu behandeln." CR>)
       (T <SETG LX-SECOND-WITNESS T>
        <TELL "Sie schreiben den genauen Satz eines Festland-Hörers auf: \"Ich habe sie durch den ganzen Aufruf gehört.\" Dann die Notiz in einer kleineren Hand: \"Ich habe nicht gesagt, dass ich sie gesehen habe.\" Beides wird gebraucht." CR>)>>

<ROUTINE LX-CLEAR-RISER ()
 <COND (,LX-RISER-OPEN <TELL "Der Fang ist klar und die schmale Treppe ist offen." CR>)
       (T <SETG LX-RISER-OPEN T>
        <TELL "Die schmale Treppe verbindet nun den öffentlichen Baumstamm und das Dach, ohne den Stockraum zu passieren." CR>)>>

<ROUTINE LX-SEAL-COPIES ()
 <COND (<NOT <AND ,LX-AUDITED ,LX-MONITOR-HEARD>>
        <TELL "Testen Sie die Wiederholung bei Witness Playback und vergleichen Sie die beiden Pay-Kopien im Duplicating Room, bevor Sie sie versiegeln." CR>)
       (,LX-SEALED <TELL "Beide Decken halten. Sie könnten sie wieder öffnen, wenn ein Zeuge hier ist, aber Sie müssen es nicht." CR>)
       (T <SETG LX-SEALED T> <SCORE-UPD 3>
        <TELL "Eine Abdeckung nimmt den Monitor, die andere nimmt das Duplikat der Arbeiter. Keine braucht sich hinter der anderen zu verstecken. Sie können Saint Bride in anderen Händen lassen." CR>)>>

<ROUTINE LX-CODA ()
 <COND (,LX-SEALED
        <TELL "Beim ersten Licht sammelt die Genossenschaft ihr gestempeltes Paket. Der Polizist nimmt ein anderes. Sie fragt, wer die Papiere sortiert hat. Zwei Leute sagen, sie haben es getan, und beide haben Recht." CR>)>>

<ROUTINE LX-EBB-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Eine Bleiskala mit handgeschnittenen Kerben. An jeder Kerbe ist der Draht beiseitegebürstet, außer an der Marke für 9:20 Uhr." CR>)
       (<VERB? READ> <TELL "Der Wachmann maß um 9:20 Uhr einen Wasserstand von zwei Fuß über normal. Mit einem gewöhnlichen Lotsenboot hätte zu dieser Zeit niemand den Sender erreichen können." CR>)>>

<ROUTINE LX-BOATHOOK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Schaft liegt mit dem dünnen Ende zur Helling, damit er jemandem unten gereicht werden kann." CR>)
       (<VERB? RUB> <TELL "Der Teer verwischt, aber die frische Verschnürung bleibt sauber. Der Haken hat heute Abend niemanden an Bord gezogen." CR>)
       (<VERB? TAKE MOVE>
        <TELL "Der Bootshaken ist an zwei Stellen an der Ablage festgebunden. Er lässt sich über die Helling schwenken, aber nicht mitnehmen." CR>)>>

<ROUTINE LX-BOATHOOK-RACK-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <TELL "Ablage und Stütze bilden ein Gestell. Ein neues Seil hält den geteerten Bootshaken an zwei Stellen fest; sein dünnes Ende zeigt die Helling hinunter." CR>)
       (<VERB? RUB MOVE TAKE>
        <TELL "Das Gestell ist an die Wand geschraubt. Die neue Verschnürung ist straff; das Salz hatte noch keine Zeit, in das Seil einzudringen." CR>)>>

<ROUTINE LX-DRYSLIP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Block ist auf beiden Seiten an die Laufbahnen gekettet; kein Boot kann zu Wasser gelassen werden, ohne eine zweite Kette zu bewegen." CR>)
       (<VERB? MOVE> <TELL "Die beiden Ketten klingen in unterschiedlichen Tonhöhen. Ihre Vorhängeschlösser wurden bei trockenem Wetter vor dem Sturm angebracht." CR>)>>

<ROUTINE LX-CREEK-PROP-F ("OPTIONAL" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<FSET? ,LX-CREEK-PROP ,OPENBIT>
               <TELL "Die beschwerte Klappe ist zurückgekippt und gibt die Sprechöffnung frei." CR>)
              (T <TELL "Eine beschwerte Klappe verschließt die Sprechöffnung." CR>)>)
       (.CONTEXT <RFALSE>)
       (<VERB? EXAMINE>
        <TELL "Eine eiserne Anschlagplatte an der Innenseite verhindert, dass die Klappe im Wind zuschlägt." CR>)
       (<VERB? OPEN>
        <COND (<FSET? ,LX-CREEK-PROP ,OPENBIT> <TELL "Die Klappe ist bereits zurückgekippt." CR>)
              (T <FSET ,LX-CREEK-PROP ,OPENBIT>
                 <TELL "Der Wind dringt in kurzen, unregelmäßigen Stößen herein. Das klingt ganz anders als das gleichmäßige Rauschen während des Aufrufs." CR>)>)
       (<VERB? CLOSE>
        <COND (<FSET? ,LX-CREEK-PROP ,OPENBIT> <FCLEAR ,LX-CREEK-PROP ,OPENBIT>
               <TELL "Eisen trifft auf Stein. Das Geräusch in der Sprechöffnung verstummt." CR>)
              (T <TELL "Die Klappe verschließt die Öffnung bereits." CR>)>)
       (<VERB? LISTEN>
        <COND (<FSET? ,LX-CREEK-PROP ,OPENBIT>
               <TELL "Drei raue Windstöße dringen durch die Sprechöffnung, dann folgt eine Pause, in der ein Wort Platz hätte. Nichts daran gleicht dem gleichmäßigen Rauschen des Aufrufs." CR>)
              (T <TELL "Die geschlossene Klappe dämpft den Wind zu einem Schaben am Stein. Du hörst keine Luft durch die Öffnung strömen." CR>)>)
       (<VERB? LOOK-INSIDE SEARCH>
        <COND (<FSET? ,LX-CREEK-PROP ,OPENBIT>
               <TELL "Hinter der offenen Klappe führt ein kurzer Schacht durch das Mauerwerk. Frische Gischt sammelt sich an seiner Unterkante." CR>)
              (T <TELL "Die Klappe sitzt bündig in ihrem eisernen Rahmen. Solange sie geschlossen ist, kannst du nicht in die Öffnung sehen." CR>)>)>>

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
 <COND (<VERB? EXAMINE> <TELL "Der Stift wurde gefesselt und nicht angebracht. Seine Karte gibt ein Limit und zeichnet dann zwei geschorene Vorgänger auf." CR>)
       (<VERB? READ> <TELL "Die letzte Pause wird um 9:23 protokolliert. Was auch immer zuvor entlang der Kabelroute abgekratzt wurde, hat diese Pumpe nicht gestoppt." CR>)>>

<ROUTINE LX-PLASTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die von der Nut hinterlassenen Flocken sind alt und leicht zu zerbröckeln. Eine Kante hat einen sauberen Diagonalchip." CR>)
       (<VERB? RUB> <TELL "Weißer Staub fällt vom größten Teil der Wand, aber der diagonale Chip wird in rotem Lack gehalten. Dieser Korridor könnte eine Schulter quetschen, nicht die Wunde im Obergeschoss erzeugen." CR>)>>

<ROUTINE LX-LOOP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Kabel werden gerade so frei gehalten, dass sie sich unter ihrer eigenen Wärme verschieben können." CR>)
       (<VERB? RUB> <TELL "Die langen hellen Streifen sind in Taillenhöhe, als ob jemand hier ein langes Objekt steadied, während die Ecke abgerundet." CR>)>>

<ROUTINE LX-SPLICE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Diese Zunge lässt einen eisernen Brandschutz durch den Durchgang fallen, wenn ein Gummiseil zündet." CR>)
       (<VERB? MOVE> <TELL "Sie spüren, wie sich der Bildschirm durch den Griff zurückdrängt. Er wird durch ein Vorhängeschloss eines Versicherers nach oben gesperrt, und das ist keine Verbesserung." CR>)>>

<ROUTINE LX-RACK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die beiden Servicedrähte haben unterschiedlich farbige Fäden und treffen auf gegenüberliegenden Seiten auf die Bürouhr." CR>)
       (<VERB? READ> <TELL "Die Aufzeichnungslinie ist rot; das Tuch zeigt durch den kurzen Spannungsabfall blaue Flusen; sie können nicht als Beweis für denselben Fehler behandelt werden." CR>)>>

<ROUTINE LX-WALLCODE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Ende des Nagels fluchtet mit einer geschnittenen Linie, die der Schreiner hinterlassen hat." CR>)
       (<VERB? RUB> <TELL "Die aufgezeichnete Drehung ist kleiner als die Breite des Rauschens bei elf Volt. Die Treppe hat sich heute Abend nicht beruhigt, so dass die Büroluke normal betrieben werden kann." CR>)>>

<ROUTINE LX-ROLLUP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Es ist eine gelbe Kopie, die nach der Übergabe eines Werkzeugs entfernt werden soll." CR>)
       (<VERB? LOOK-UNDER> <TELL "Um zwanzig nach neun wurde der Schraubenschlüssel zurückgesetzt; anfängliche M. Die oberste Zahl wurde durchgestrichen, nicht diese. Jemand erwartet, dass der lange weiße Eintrag die ganze Aufmerksamkeit erhält." CR>)>>

<ROUTINE LX-RETURNKEY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Grundriss bedeutet eine kurze Umdrehung durch die Übergabeausnehmung auf dieser Seite." CR>)
       (<VERB? PUSH>  <LX-RELEASE-RUN>)>>

<ROUTINE LX-CHARTROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Index zeichnet das Geld nach Zimmernummer und Familie auf, nicht nach Mitarbeiterzahl." CR>)
       (<VERB? READ> <TELL "Der Betrag für Mercers Vater ging nie in die bezahlte Spalte. Seine Zimmernummer stimmt mit der neueren Wartungsliste überein." CR>)>>

<ROUTINE LX-FLAPDOOR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Vorderseite ist an einer alten Schraube durch das Gesicht befestigt, die einzelne Linie entlang entspricht einer Innentasche." CR>)
       (<VERB? MOVE> <TELL "Hinter der Lippe ist ein nummerierter Pay-Docket. Ein kleiner Druck brachte es heraus, keinen Schlüssel; also könnte die falsche Person es auch gefunden haben." CR>)>>

<ROUTINE LX-DESKAPRON-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die beiden miteinander verknüpften Platten ermöglichen es einem Arbeiter, gleichzeitig Kopien anzufertigen, ohne Zeugen auszutauschen." CR>)
       (<VERB? SPIN> <TELL "Ein von links zugeführtes Blatt geht in die Schublade des Besitzers, eines von rechts geht zur Genossenschaft, der rechte Anschlag wurde zuerst aufgestellt." CR>)>>

<ROUTINE LX-SACK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein Konto zahlt durch den Container, das andere durch die Stunden, die es brauchte, um es zu reparieren." CR>)
       (<VERB? READ> <TELL "Vanes Anweisungen weisen den Halter an, beide Beträge in Rechnung zu stellen, aber nur den ersten zu bezahlen." CR>)>>

<ROUTINE LX-UNIONSEAL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Gesicht zeigt ein Zahnrad unter einem Dach, das Siegel, das die Arbeiter für gemeinsame Einkäufe verwendeten." CR>)
       (<VERB? PUSH>  <LX-SEAL-AUDIT>)>>

<ROUTINE LX-FORM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Urkunde enthält eine gesonderte Rückstellung für Geräte zum Schrottwert, wobei der Anlagenplan weniger Namen als die Zimmer hat." CR>)
       (<VERB? READ> <TELL "Die Station sollte nicht sofort schweigen, der Käufer wollte, dass die Arbeiter die unbezahlte Rückforderung des Kupfers unter dem alten Wochenlohn beenden." CR>)>>

<ROUTINE LX-ENAMEL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Tablett hat eine Delle am inneren Rand. Die Außenschwelle ist Teil der Warteschlange, nicht des Büros." CR>)
       (<VERB? LOOK-UNDER> <TELL "Fingernagelkratzer zeigen die Anzahl der Wochen, in denen normale Arbeiter nichts erhielten. Niemand schrieb einen Namen, bei dem der Besitzer ihn von innen lesen konnte." CR>)>>

<ROUTINE LX-PLAIN-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Klemme kann die beiden Pay-Exemplare nebeneinander halten, ohne die Spalten zu mischen." CR>)
       (<VERB? OPEN>  <LX-READ-AUDIT>)>>

<ROUTINE LX-CANVAS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der klare Schlitz ist der Landung und den Wellen zugewandt. Seine Ränder zeigen, wo eine Person ihn während einer langen Wache offen gehalten hat." CR>)
       (<VERB? OPEN> <TELL "Die Hauptlandung ist von hier aus sichtbar, aber die Bürofenster sind es nicht. Ein Inselbewohner hätte wahrheitsgemäß das ganze Ufer sehen und eine Überfahrt in Innenräumen verpasst." CR>)>>

<ROUTINE LX-QUERY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Für die nächtliche Berufung wurde keine Rufnummer vergeben, der Zopf ist zu sauber, um zu einem alten Serviceticket zu gehören." CR>)
       (<VERB? READ> <TELL "Die Fahrkarte ist auf dem Festland mit der Aufschrift \"WISSEN\" gekennzeichnet. Ein Zuhörer auf dem Festland hörte alles, was losging; sie sahen genau nichts." CR>)>>

<ROUTINE LX-KETTLE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Reihe der Dellen fluchtet mit den nassen Mänteln, die im Unterstand hängen." CR>)
       (<VERB? RUB> <TELL "Zwei sind tief genug, um eine Haarnadel einzufangen. Dieser kleine Ort war eine Schlange und ein Unterschlupf, kein Tisch, der ein Treffen verschleiern sollte." CR>)>>

<ROUTINE LX-PAD-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein gerader Schlitz neben der Naht wurde umgefaltet, um die Füllung zu verbergen." CR>)
       (<VERB? LOOK-UNDER> <TELL "Die Naht wird mit weißem Operationsfaden repariert. Die Freundlichkeit der Ärztin hinterließ die gleichen deutlichen Spuren, ob sie ein Geheimnis versteckte oder nicht." CR>)>>

<ROUTINE LX-WICKETS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Es wurde für Nachrichten verwendet, die die Leute satt hatten, den ganzen Weg nach oben zu nehmen." CR>)
       (<VERB? SEARCH> <TELL "Eine Kreidezahl überlebt an ihrem gebogenen Ende: Ein Umschlag für Tomas, bevor das Festland rief, kein einziges Wort darüber, wen er anrief." CR>)>>

<ROUTINE LX-WASH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Lumpen wurden ohne Seife gespült, der unterste wird gefaltet, damit seine Kante den Boden nicht berührt." CR>)
       (<VERB? RUB> <TELL "Der gespülte Rand ist leicht klebrig. Das war gewöhnliche Dressing-Arbeit, nicht jemand, der ein Metallgerät in Eile wusch." CR>)>>

<ROUTINE LX-ENVELOPE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Es wurde an die Praxis des Arztes adressiert und dann zur Wand gedreht." CR>)
       (<VERB? LOOK-BEHIND> <TELL "Dahinter ist ein sauberes, blödes Halbblatt. Ruths Initialen sind im Eindruck; die Enthüllung war bereits geschrieben worden, als sie die Küche verließ." CR>)>>

<ROUTINE LX-WITNESSLIST-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Geschrieben in zwei Spalten: gehört und gesehen. Letzteres ist sehr dünn." CR>)
       (<VERB? READ>  <LX-REGISTER-LISTENER>)>>

<ROUTINE LX-WALKFAST-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Stollen nimmt ein Kerlseil in einem flachen Winkel, wo Salz normalerweise die Farbe aus dem Metall hebt." CR>)
       (<VERB? RUB> <TELL "Das Blei wurde nicht hinzugefügt, um das Dach zu verstärken, es war ein Geräuschdämpfer, um diesen Daumen aus dem Schneideraum zu halten." CR>)>>

<ROUTINE LX-ICECHUTE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Becher ist an der Außenseite abgestuft. Seine Markierungen sind groß genug, um von der Signalplattform gelesen zu werden." CR>)
       (<VERB? READ> <TELL "Bei neun wäre das Messgerät übergelaufen. Ein leiser Husten in der Aufzeichnung hätte von keinem offenen Fenster auf diesem Deck hörbar sein können." CR>)>>

<ROUTINE LX-LATTICE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Baumwolle, die durch drei Löcher gezogen wird, bietet eine Richtungskontrolle, ohne den losen Draht der Schaufel zu betrachten." CR>)
       (<VERB? RUB> <TELL "Der Außenstreifen springt nach Westen, aber der Innenteil rührt sich kaum, der Wind auf dem Monitorstromkreis kommt von einer anderen Quelle." CR>)>>

<ROUTINE LX-CONDOR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Ferrule hat lose gearbeitet, aber die Linie bleibt schnell. Sie können ihre Bewegung von unter Deck hören." CR>)
       (<VERB? LISTEN> <TELL "Es klickt nur einmal unter einer Last, dann klingelt es nach unten. Die Wiederholung unter dem Aufruf war keine kämpfende Antenne." CR>)>>

<ROUTINE LX-LEVER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Eine Feder schließt das Tor über der Lampe und kann auch einen unbeleuchteten Raum schützen, ohne ein Schiff vor der Küste zu signalisieren." CR>)
       (<VERB? PUSH> <TELL "Der Blitz geht über den überdachten Gang. Aus dem Etagenraum hätte jemand die Lampe verfolgen können, ohne zu sehen, wer auf der Plattform stand." CR>)>>

<ROUTINE LX-RAINRAIL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Im flachen Teil der Reparatur ist Platz für einen Stiefel. Eine Person, die zu schnell geht, hinterlässt einen Fersenkratzer." CR>)
       (<VERB? RUB> <TELL "Die Reparatur ist glatt, bis auf einen frischen Halbmond. Sie passt zu einem Stiefel, der sich dreht, anstatt ein Instrument, das vom Dach gefallen ist." CR>)>>

<ROUTINE LX-RISER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Dieser Fang kontrolliert den Verschluss der schmalen Treppe hinter dem öffentlichen Protokoll, nicht die Mordpassage." CR>)
       (<VERB? MOVE>  <LX-CLEAR-RISER>)>>

<ROUTINE LX-SOAK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Block ist leicht genug, um als Klangstück für Bewegungen entlang der Drähte zu dienen." CR>)
       (<VERB? KNOCK> <TELL "Der dünne Klang von hier reist zur Mülltreppe, nicht zum Studio; Die Station hat Möglichkeiten, wie sich Menschen bewegen können, ohne an einem Mikrofon vorbeizugehen." CR>)>>

<ROUTINE LX-SPINE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Bindemittel trennt eine freiwillige Aussage von unabhängigen Messungen." CR>)
       (<VERB? READ> <TELL "Die wiederverwendete Karte sagt Behauptung zuerst, Zeit zweite. Der nummerierte Index, den Sie zusammengebaut haben, hat die Reihenfolge umgekehrt." CR>)>>

<ROUTINE LX-TAGSTAMP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Würfel markiert ein Paket als versiegelt, ohne dass jemand seinen Inhalt lesen muss." CR>)
       (<VERB? PUSH> <TELL "Sie testen den festen Teil des Siegels. Es macht einen ordentlichen Ring: Die Polizeikopie könnte hier geschlossen bleiben, während die Arbeiterkopie lesbar bleibt." CR>)>>

<ROUTINE LX-LIFTBENCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Die Stütze kann zur Tür hinaus schwingen. Sie wurde für jeden positioniert, der in Eile gehen musste." CR>)
       (<VERB? MOVE> <TELL "Es kommt ohne Quietschen. Von hier aus braucht niemand durch die Räume im Obergeschoss geführt zu werden, nur um die Wahrheit zu sagen." CR>)>>

<ROUTINE LX-ROPECROSS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Das Kabel stellt zwei separate Zettel für jeden zur Verfügung, der Beweise einreicht, während die Arbeit läuft." CR>)
       (<VERB? MOVE> <TELL "Sie ziehen genug Kabel für zwei Abdeckungen heraus. Eine wird grau vor Staub. Die frische kann für die Polizei in die Packung gehen." CR>)>>

<ROUTINE LX-BOXSLOT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Ein offener Slot liest WISSEN. Der andere ist mit ACCOUNTS gekennzeichnet. Es gibt genug Platz, um Fakten aufzuzeichnen, ohne sie an die gleiche Anschuldigung zu binden." CR>)
       (<VERB? OPEN>  <LX-SEAL-COPIES>)>>

<ROUTINE LX-SLAT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Wortlaut fragt den Zeugen separat, was er getan, gehört und gesehen hat. Es gibt keinen Platz, um auszufüllen, was sich jemand anderes erinnert." CR>)
       (<VERB? READ> <TELL "Auf der Rückseite hat ein Fremder geschrieben: \"Ich weiß, wie eine Stimme klingt, wenn sie aus einem Sprecher kommt.\" Es ist die Regel, auf die sich heute Abend Lügen stützen." CR>)>>

<ROUTINE LX-COLDWALK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Der Schild isoliert die Luft und lässt Vibrationen durch den Boden. Er ist alt genug, um benutzt worden zu sein, bevor die Station lief." CR>)
       (<VERB? RUB> <TELL "Der Umriss dahinter hält das gleiche schwache Summen auf beiden Seiten. Nicht alles, was am Ohr blockiert ist, ist auf der Linie blockiert." CR>)>>

<ROUTINE LX-RAINCHECK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Dieser Capstan bewegt ein Paket nur zum nächsten Rand. Die Seeseite kann nicht vor der Morgenwache erreicht werden." CR>)
       (<VERB? SPIN> <TELL "Das Seil hebt sich einen Zentimeter und bleibt. Es kauft Platz, um die Papiere trocken zu halten, keine offensichtliche Flucht für jeden, der heute Abend auf Saint Bride erwischt wird." CR>)>>

<ROUTINE LX-ANNEX-CHOICES ()
 <COND
 (<EQUAL? ,HERE ,LX-EBB>
  <CHOICE "last-broadcast.annex.ebb.examine" "Die Pegelmarke untersuchen" "untersuche pegelmarke" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.ebb.act" "Die Pegelmarke ablesen" "lies pegelmarke" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.ebb.west" "Zum Anleger von Saint Bride gehen" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.ebb.east" "Zur Bootshakenablage gehen" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.ebb.south" "Zum östlichen Wellenbrecher gehen" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-BOATHOOK>
  <CHOICE "last-broadcast.annex.boathook.examine" "Den Bootshaken untersuchen" "untersuche bootshaken" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.boathook.act" "Den Bootshaken berühren" "berühre bootshaken" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.boathook.rack" "Die Ablage untersuchen" "untersuche gestell" ,CHOICE-INVESTIGATE 60>
  <CHOICE "last-broadcast.annex.boathook.west" "Zur Ebbetreppe gehen" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.boathook.north" "Zur trockenen Helling gehen" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.boathook.south" "Zum Lampendurchlass gehen" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.boathook.east" "Zu den Ölzeugstufen gehen" "osten" ,CHOICE-RETURN 60> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-DRYSLIP>
  <CHOICE "last-broadcast.annex.dryslip.examine" "Den Lagerblock untersuchen" "untersuche lagerblock" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.dryslip.act" "Am Lagerblock ziehen" "ziehe lagerblock" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.dryslip.south" "Zur Bootshakenablage gehen" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.dryslip.east" "Zum östlichen Wellenbrecher gehen" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.dryslip.west" "Zum Schutzraum Reliance gehen" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-CREEK>
  <CHOICE "last-broadcast.annex.creek.examine" "Die Klappe untersuchen" "untersuche klappe" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.creek.listen" "An der Sprechöffnung lauschen" "höre sprechöffnung" ,CHOICE-INVESTIGATE 65>
  <COND (<FSET? ,LX-CREEK-PROP ,OPENBIT>
         <CHOICE "last-broadcast.annex.creek.close" "Die Klappe schließen" "schließe klappe" ,CHOICE-INTERACT 60>)
        (T <CHOICE "last-broadcast.annex.creek.act" "Die Klappe öffnen" "öffne klappe" ,CHOICE-INTERACT 60>)>
  <CHOICE "last-broadcast.annex.creek.west" "Zur trockenen Helling gehen" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.creek.south" "Zum Haus des Pegelschreibers gehen" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.creek.north" "Zur Ebbetreppe gehen" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.creek.east" "Zum Überspielgang gehen" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-TIDEHOUSE>
  <CHOICE "last-broadcast.annex.tidehouse.examine" "Den Gezeitenstreifen untersuchen" "untersuche gezeitenstreifen" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.tidehouse.act" "Den Gezeitenstreifen lesen" "lies gezeitenstreifen" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.tidehouse.north" "Zum Wellenbrecher zurückgehen" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.tidehouse.south" "Zur Spulentreppe gehen" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.tidehouse.ne" "Zur Sturmbank gehen" "nordosten" ,CHOICE-RETURN 60> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-STEPS>
  <CHOICE "last-broadcast.annex.steps.examine" "Die Drahttrommel untersuchen" "untersuche drahttrommel" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.steps.act" "Die Drahttrommel drehen" "drehe drahttrommel" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.steps.north" "Zum Haus des Pegelschreibers gehen" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.steps.west" "Zum Lampendurchlass gehen" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.steps.east" "Zur Sortierbucht gehen" "osten" ,CHOICE-RETURN 60> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-MORTAR>
  <CHOICE "last-broadcast.annex.mortar.examine" "Die Lampennische untersuchen" "untersuche lampennische" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.mortar.act" "Hinter die Lampennische schauen" "schau hinter lampennische" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.mortar.east" "Zur Spulentreppe gehen" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.mortar.west" "Zur Fischerkehre gehen" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.mortar.north" "Zur Bootshakenablage gehen" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-DRYSTEP>
  <CHOICE "last-broadcast.annex.drystep.examine" "Die Festmacheröse untersuchen" "untersuche öse" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.drystep.act" "An die Festmacheröse klopfen" "klopfe an öse" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.drystep.east" "Zum Lampendurchlass gehen" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.drystep.west" "Zum Putzgang gehen" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.drystep.south" "Zum Netzbogen gehen" "süden" ,CHOICE-RETURN 60> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-DUBBING>
  <CHOICE "last-broadcast.annex.dubbing.examine" "Die Ebonitbuchse untersuchen" "untersuche ebonitbuchse" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.dubbing.act" "Die Ebonitbuchse abtasten" "berühre ebonitbuchse" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.dubbing.south" "Weiter: Sendestudio" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.dubbing.north" "Weiter: Binsenkorbraum" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.dubbing.west" "Weiter: Östlicher Wellenbrecher" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.dubbing.east" "Weiter: Leitungswählerraum" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-RUSH>
  <CHOICE "last-broadcast.annex.rush.examine" "Den geflochtenen Schalldämpfer untersuchen" "untersuche schalldämpfer" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.rush.act" "Den geflochtenen Schalldämpfer durchsuchen" "durchsuche schalldämpfer" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.rush.south" "Weiter: Überspielgang" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.rush.east" "Weiter: Rillenbank" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-SILENCE>
  <CHOICE "last-broadcast.annex.silence.examine" "Den Lackrohling untersuchen" "untersuche lackrohling" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.silence.act" "Den Lackrohling drehen" "drehe lackrohling" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.silence.west" "Weiter: Binsenkorbraum" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.silence.south" "Weiter: Leitungswählerraum" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-SELECTOR>
  <CHOICE "last-broadcast.annex.selector.examine" "Den Abhörwähler untersuchen" "untersuche abhörwähler" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.selector.act" "Den Abhörwähler drehen" "drehe abhörwähler" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.selector.north" "Weiter: Rillenbank" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.selector.south" "Weiter: Stille Mikrofonkammer" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.selector.west" "Weiter: Überspielgang" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-ECHO>
  <CHOICE "last-broadcast.annex.echo.examine" "Die Filzhaube untersuchen" "untersuche filzhaube" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.echo.act" "Die Filzhaube anheben" "ziehe filzhaube" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.echo.north" "Weiter: Leitungswählerraum" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.echo.east" "Weiter: Testpfeifenraum" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.echo.south" "Weiter: Ansaugsumpf" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-REED>
  <CHOICE "last-broadcast.annex.reed.examine" "Die Testpfeife untersuchen" "untersuche testpfeife" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.reed.act" "An der Testpfeife lauschen" "höre testpfeife" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.reed.west" "Weiter: Stille Mikrofonkammer" "westen" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.reed.north" "Weiter: Verbindungstisch" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-JOIN>
  <CHOICE "last-broadcast.annex.join.examine" "Den Lotrest untersuchen" "untersuche lotrest" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.join.act" "Den Lotrest abtasten" "berühre lotrest" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.join.south" "Weiter: Testpfeifenraum" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.join.north" "Weiter: Zeugenwiedergabe" "norden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.join.east" "Weiter: Beweisnische" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-ECHOPORT>
  <CHOICE "last-broadcast.annex.echoport.examine" "Die Hörmuschel untersuchen" "untersuche hörmuschel" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.echoport.act" "An der Hörmuschel lauschen" "höre hörmuschel" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.echoport.south" "Weiter: Verbindungstisch" "süden" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.echoport.east" "Weiter: Überdachter Dachvorsprung" "osten" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-SUMP>
  <CHOICE "last-broadcast.annex.sump.examine" "Examine the shear pin" "examine shear pin" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.sump.act" "Read the shear pin" "read shear pin" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.sump.west" "Go to Generator Room" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.sump.east" "Go to Plaster Run" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.sump.north" "Go to Dead Microphone Nook" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.sump.ne" "Go to Splice Well" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-PLASTER>
  <CHOICE "last-broadcast.annex.plaster.examine" "Examine the lime flake" "examine lime flake" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.plaster.act" "Rub the lime flake" "rub lime flake" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.plaster.west" "Go to Intake Sump" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.plaster.north" "Go to Cable Bend" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.plaster.east" "Go to Fisherman's Turn" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-LOOP>
  <CHOICE "last-broadcast.annex.loop.examine" "Examine the cable shoe" "examine cable shoe" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.loop.act" "Rub the cable shoe" "rub cable shoe" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.loop.south" "Go to Plaster Run" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.loop.west" "Go to Splice Well" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-SPLICE>
  <CHOICE "last-broadcast.annex.splice.examine" "Examine the fire tongue" "examine fire tongue" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.splice.act" "Pull the fire tongue" "pull fire tongue" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.splice.east" "Go to Cable Bend" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.splice.north" "Go to Dry Relay Cut" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.splice.sw" "Go to Intake Sump" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-RACK>
  <CHOICE "last-broadcast.annex.rack.examine" "Examine the cable tag" "examine cable tag" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.rack.act" "Read the cable tag" "read cable tag" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.rack.south" "Go to Splice Well" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.rack.east" "Go to Cavity Stair" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-WALLCODE>
  <CHOICE "last-broadcast.annex.wallcode.examine" "Examine the nail witness" "examine nail witness" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.wallcode.act" "Touch the nail witness" "touch nail witness" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.wallcode.west" "Go to Dry Relay Cut" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.wallcode.north" "Go to Tool Return Bay" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.wallcode.ne" "Go to Pay Desk" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-ROLLUP>
  <CHOICE "last-broadcast.annex.rollup.examine" "Examine the peg slip" "examine peg slip" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.rollup.act" "Look under the peg slip" "look under peg slip" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.rollup.south" "Go to Cavity Stair" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.rollup.west" "Go to Test Rack" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.rollup.ne" "Go to Evidence Recess" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-RETURNKEY>
  <CHOICE "last-broadcast.annex.returnkey.examine" "Examine the witness cutout" "examine witness cutout" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.returnkey.act" "Push the witness cutout" "push witness cutout" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.returnkey.east" "Go to Tool Return Bay" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (,LX-SERVICE-CUT <CHOICE "last-broadcast.annex.returnkey.west" "Go to Transfer Recess" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>)
 (<EQUAL? ,HERE ,LX-CHARTROOM>
  <CHOICE "last-broadcast.annex.chartroom.examine" "Examine the wages index" "examine wages index" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.chartroom.act" "Read the wages index" "read wages index" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.chartroom.west" "Go to Service Workshop" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.chartroom.north" "Go to Numbered Drawers" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.chartroom.sw" "Go to Cavity Stair" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.chartroom.south" "Go to Duplicating Room" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-FLAPDOOR>
  <CHOICE "last-broadcast.annex.flapdoor.examine" "Examine the drawer lip" "examine drawer lip" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.flapdoor.act" "Pull the drawer lip" "pull drawer lip" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.flapdoor.south" "Go to Pay Desk" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.flapdoor.east" "Go to Docket Alcove" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-DESKAPRON>
  <CHOICE "last-broadcast.annex.deskapron.examine" "Examine the docket press" "examine docket press" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.deskapron.act" "Turn the docket press" "turn docket press" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.deskapron.west" "Go to Numbered Drawers" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.deskapron.south" "Go to Stores Office" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.deskapron.ne" "Go to Errand Stair" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-SACK>
  <CHOICE "last-broadcast.annex.sack.examine" "Examine the repair account" "examine repair account" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.sack.act" "Read the repair account" "read repair account" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.sack.north" "Go to Docket Alcove" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.sack.east" "Go to Parcel Room" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-UNIONSEAL>
  <CHOICE "last-broadcast.annex.unionseal.examine" "Examine the parcel stamp" "examine parcel stamp" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.unionseal.act" "Push the parcel stamp" "push parcel stamp" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.unionseal.west" "Go to Stores Office" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.unionseal.south" "Go to Sale Forms Office" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.unionseal.north" "Go to Storm Statement Room" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-FORM>
  <CHOICE "last-broadcast.annex.form.examine" "Examine the unsigned deed" "examine unsigned deed" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.form.act" "Read the unsigned deed" "read unsigned deed" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.form.north" "Go to Parcel Room" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.form.west" "Go to Counting House Porch" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.form.east" "Go to Investigator's Shelf" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-ENAMEL>
  <CHOICE "last-broadcast.annex.enamel.examine" "Examine the pay tray" "examine pay tray" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.enamel.act" "Look under the pay tray" "look under pay tray" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.enamel.east" "Go to Sale Forms Office" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.enamel.west" "Go to Duplicating Room" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-PLAIN>
  <CHOICE "last-broadcast.annex.plain.examine" "Examine the carbon clamp" "examine carbon clamp" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.plain.act" "Open the carbon clamp" "open carbon clamp" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.plain.east" "Go to Counting House Porch" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.plain.north" "Go to Pay Desk" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.plain.ne" "Go to Reliance Shelter" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-CANVAS>
  <CHOICE "last-broadcast.annex.canvas.examine" "Examine the storm shutter" "examine storm shutter" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.canvas.act" "Open the storm shutter" "open storm shutter" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.canvas.south" "Go to Telegraph Room" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.canvas.north" "Go to Callers' Booth" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.canvas.east" "Go to Dry Slip" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.canvas.sw" "Go to Duplicating Room" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-QUERY>
  <CHOICE "last-broadcast.annex.query.examine" "Examine the inquiry ticket" "examine inquiry ticket" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.query.act" "Read the inquiry ticket" "read inquiry ticket" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.query.south" "Go to Reliance Shelter" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.query.east" "Go to Second Kettle Room" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.query.ne" "Go to Covered Eave" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-KETTLE>
  <CHOICE "last-broadcast.annex.kettle.examine" "Examine the tea counter" "examine tea counter" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.kettle.act" "Touch the tea counter" "touch tea counter" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.kettle.west" "Go to Callers' Booth" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.kettle.north" "Go to Seating Gallery" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-PAD>
  <CHOICE "last-broadcast.annex.pad.examine" "Examine the seat pad" "examine seat pad" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.pad.act" "Look under the seat pad" "look under seat pad" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.pad.south" "Go to Second Kettle Room" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.pad.east" "Go to Errand Stair" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-WICKETS>
  <CHOICE "last-broadcast.annex.wickets.examine" "Examine the errand hook" "examine errand hook" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.wickets.act" "Search the errand hook" "search errand hook" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.wickets.west" "Go to Seating Gallery" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.wickets.south" "Go to Clean Rag Room" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.wickets.sw" "Go to Docket Alcove" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-WASH>
  <CHOICE "last-broadcast.annex.wash.examine" "Examine the rag rack" "examine rag rack" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.wash.act" "Touch the rag rack" "touch rag rack" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.wash.north" "Go to Errand Stair" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.wash.east" "Go to Unused Envelope Shelf" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.wash.south" "Go to Top of the Rack" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-ENVELOPE>
  <CHOICE "last-broadcast.annex.envelope.examine" "Examine the sealed envelope" "examine sealed envelope" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.envelope.act" "Look behind the sealed envelope" "look behind sealed envelope" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.envelope.west" "Go to Clean Rag Room" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.envelope.south" "Go to Public Listener's Log" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-WITNESSLIST>
  <CHOICE "last-broadcast.annex.witnesslist.examine" "Examine the listener log" "examine listener log" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.witnesslist.act" "Read the listener log" "read listener log" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.witnesslist.north" "Go to Unused Envelope Shelf" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (,LX-RISER-OPEN <CHOICE "last-broadcast.annex.witnesslist.west" "Go to Roof Service Riser" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>)
 (<EQUAL? ,HERE ,LX-WALKFAST>
  <CHOICE "last-broadcast.annex.walkfast.examine" "Examine the rain cleat" "examine rain cleat" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.walkfast.act" "Rub the rain cleat" "rub rain cleat" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.walkfast.south" "Go to Aerial Platform" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.walkfast.east" "Go to Spill Roof" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.walkfast.west" "Go to Witness Playback" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.walkfast.sw" "Go to Callers' Booth" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-ICECHUTE>
  <CHOICE "last-broadcast.annex.icechute.examine" "Examine the rain cup" "examine rain cup" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.icechute.act" "Read the rain cup" "read rain cup" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.icechute.west" "Go to Covered Eave" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.icechute.north" "Go to Wind Screen" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.icechute.ne" "Go to Auxiliary Lamp Cabinet" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-LATTICE>
  <CHOICE "last-broadcast.annex.lattice.examine" "Examine the wind strip" "examine wind strip" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.lattice.act" "Touch the wind strip" "touch wind strip" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.lattice.south" "Go to Spill Roof" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.lattice.east" "Go to Aerial Anchor" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-CONDOR>
  <CHOICE "last-broadcast.annex.condor.examine" "Examine the anchor sleeve" "examine anchor sleeve" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.condor.act" "Listen to the anchor sleeve" "listen to anchor sleeve" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.condor.west" "Go to Wind Screen" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.condor.south" "Go to Auxiliary Lamp Cabinet" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-LEVER>
  <CHOICE "last-broadcast.annex.lever.examine" "Examine the flash gate" "examine flash gate" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.lever.act" "Push the flash gate" "push flash gate" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.lever.north" "Go to Aerial Anchor" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.lever.east" "Go to Slate Walk" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.lever.west" "Go to Mail Capstan" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.lever.sw" "Go to Spill Roof" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-RAINRAIL>
  <CHOICE "last-broadcast.annex.rainrail.examine" "Examine the slate tie" "examine slate tie" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.rainrail.act" "Touch the slate tie" "touch slate tie" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.rainrail.west" "Go to Auxiliary Lamp Cabinet" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.rainrail.south" "Go to Roof Service Riser" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-RISER>
  <CHOICE "last-broadcast.annex.riser.examine" "Examine the service catch" "examine service catch" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.riser.act" "Pull the service catch" "pull service catch" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.riser.north" "Go to Slate Walk" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.riser.west" "Go to Top of the Rack" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (,LX-RISER-OPEN <CHOICE "last-broadcast.annex.riser.east" "Go to Public Listener's Log" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>)
 (<EQUAL? ,HERE ,LX-SOAK>
  <CHOICE "last-broadcast.annex.soak.examine" "Examine the insulation block" "examine insulation block" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.soak.act" "Knock on the insulation block" "knock on insulation block" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.soak.east" "Go to Roof Service Riser" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.soak.north" "Go to Clean Rag Room" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.soak.south" "Go to Witness Chair" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-SPINE>
  <CHOICE "last-broadcast.annex.spine.examine" "Examine the file spine" "examine file spine" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.spine.act" "Read the file spine" "read file spine" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.spine.south" "Go to Staff Bunkroom" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.spine.east" "Go to Insurance Landing" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.spine.west" "Go to Jointing Desk" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.spine.sw" "Go to Tool Return Bay" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.spine.ne" "Go to Quiet Cut" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-TAGSTAMP>
  <CHOICE "last-broadcast.annex.tagstamp.examine" "Examine the report die" "examine report die" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.tagstamp.act" "Push the report die" "push report die" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.tagstamp.west" "Go to Evidence Recess" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.tagstamp.north" "Go to Witness Chair" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.tagstamp.ne" "Go to Investigator's Shelf" "ne" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-LIFTBENCH>
  <CHOICE "last-broadcast.annex.liftbench.examine" "Examine the folded handrail" "examine folded handrail" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.liftbench.act" "Pull the folded handrail" "pull folded handrail" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.liftbench.south" "Go to Insurance Landing" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.liftbench.east" "Go to Transfer Recess" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.liftbench.north" "Go to Top of the Rack" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-ROPECROSS>
  <CHOICE "last-broadcast.annex.ropecross.examine" "Examine the proof cord" "examine proof cord" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.ropecross.act" "Pull the proof cord" "pull proof cord" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.ropecross.west" "Go to Witness Chair" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.ropecross.south" "Go to Investigator's Shelf" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <COND (,LX-SERVICE-CUT <CHOICE "last-broadcast.annex.ropecross.east" "Go to Test Rack" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>)
 (<EQUAL? ,HERE ,LX-BOXSLOT>
  <CHOICE "last-broadcast.annex.boxslot.examine" "Examine the seal box" "examine seal box" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.boxslot.act" "Open the seal box" "open seal box" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.boxslot.north" "Go to Transfer Recess" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.boxslot.east" "Go to Storm Statement Room" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.boxslot.west" "Go to Sale Forms Office" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.boxslot.sw" "Go to Insurance Landing" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-SLAT>
  <CHOICE "last-broadcast.annex.slat.examine" "Examine the statement card" "examine statement card" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.slat.act" "Read the statement card" "read statement card" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.slat.west" "Go to Investigator's Shelf" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.slat.north" "Go to Quiet Cut" "north" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.slat.south" "Go to Parcel Room" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-COLDWALK>
  <CHOICE "last-broadcast.annex.coldwalk.examine" "Examine the acoustic shield" "examine acoustic shield" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.coldwalk.act" "Touch the acoustic shield" "touch acoustic shield" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.coldwalk.south" "Go to Storm Statement Room" "south" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.coldwalk.east" "Go to Mail Capstan" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.coldwalk.sw" "Go to Evidence Recess" "sw" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)
 (<EQUAL? ,HERE ,LX-RAINCHECK>
  <CHOICE "last-broadcast.annex.raincheck.examine" "Examine the hand capstan" "examine hand capstan" ,CHOICE-INVESTIGATE 70>
  <CHOICE "last-broadcast.annex.raincheck.act" "Turn the hand capstan" "turn hand capstan" ,CHOICE-INTERACT 60>
  <CHOICE "last-broadcast.annex.raincheck.west" "Go to Quiet Cut" "west" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">
  <CHOICE "last-broadcast.annex.raincheck.east" "Go to Auxiliary Lamp Cabinet" "east" ,CHOICE-PROGRESS 80> <CHOICE-DETAILS "group" "move">)>
 <RFALSE>>

;"Main station and investigation."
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
		(<HERE? LB-RECEIVER-HOOD> <LB-PROOF-LISTEN>)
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
			(T <TELL "Ihre Arzttasche ist verschlossen.">)>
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
		<TELL "Salz hat den Rand aufgehellt, aber das Glas versiegelt immer noch das Gesicht. Die Stationsuhr läuft: 9:35. Ihre Federbewegung hängt nicht vom Generator ab. Um 9:17 hörten Sie den Aufruf beginnen; um 9:21 fand Ruth Vane. Sie schrieben beide Male in Ihr Fallbuch." CR>
		<RTRUE>)
		(<VERB? LISTEN> <TELL "Unter dem Wind kann man es ticken hören, ruhig wie ein Puls. Wer es wund hält, hat es durch schlimmere Nächte als diese hindurchgehen lassen." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Die Salzkruste ist körnig unter den Fingern und schuppen vom Rand weg. Das Glas darunter ist kalt und innen perfekt trocken." CR> <RTRUE>)
		(<VERB? KNOCK> <TELL "Das Glas gibt einen stumpfen Hahn zurück. Der zweite Zeiger gerät nicht so sehr ins Wanken." CR> <RTRUE>)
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
	<TELL "Du bist gekommen, um den Sender von Saint Bride zu schätzen. Jetzt ist Vane tot, und ein Sturm hat die Insel abgeschnitten. Die letzte Sendung hast du in deinem Fallbuch notiert." CR CR>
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
<SYNONYM USE BENUTZE VERWENDE>
<SYNONYM RECONSTRUCT REKONSTRUIERE>
<SYNONYM ACCUSE BESCHULDIGE>
<SYNONYM HINT HILFE>

<ROUTINE V-USE-WITH () <TELL "Dieses Werkzeug passt nicht zu diesem Mechanismus." CR>>
<ROUTINE V-USE-ON () <TELL "Das ist nicht das richtige Werkzeug für diesen Job." CR>>
<ROUTINE V-COMPARE () <LB-COMPARE>>

<GLOBAL HINT-KEY 0>
<GLOBAL HINT-LEVEL 0>

<ROUTINE SHOW-HINT (KEY ATTENTION DIRECTION ACTION COMMAND)
    <COND (<EQUAL? ,HINT-KEY .KEY>
           <COND (<L? ,HINT-LEVEL 4>
                  <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>)
          (T
           <SETG HINT-KEY .KEY>
           <SETG HINT-LEVEL 1>)>
    <COND (<EQUAL? ,HINT-LEVEL 1> <TELL .ATTENTION CR>)
          (<EQUAL? ,HINT-LEVEL 2> <TELL .DIRECTION CR>)
          (<EQUAL? ,HINT-LEVEL 3> <TELL .ACTION CR>)
          (T <TELL .COMMAND CR>)>
    <RTRUE>>

<ROUTINE V-HINTS ()
 <COND (<NOT ,LB-CLOCK>
        <SHOW-HINT 1
           "Die stehen gebliebene Bürouhr könnte ein anderes Ereignis festhalten."
           "Im Generatorraum liegt ein Spannungsdiagramm."
           "Vergleiche das Diagramm mit der Bürouhr, um die elektrische Störung zu datieren."
           "NIMM DIAGRAMM im Generatorraum; VERGLEICHE UHR MIT DIAGRAMM im Büro.">)
       (<NOT ,LB-SOUND>
        <SHOW-HINT 2
           "Du hast den sechsminütigen Aufruf gehört, aber noch nicht untersucht."
           "Im Archiv über dem Studio liegt eine Plattenhülle."
           "Finde die Platte und eine Abtastnadel und spiele die Platte auf dem Grammofon im Kontrollraum."
           "ÖFFNE HÜLLE; NIMM LACKPLATTE; NIMM NADEL in der Werkstatt; BENUTZE NADEL AUF GRAMMOFON; STECKE LACKPLATTE IN GRAMMOFON; SPIELE GRAMMOFON.">)
       (<NOT ,LB-PROVENANCE>
        <SHOW-HINT 3
           "Wer hat die Platte aufgenommen?"
           "Der Schneideraum führt ein Register aller Aufnahmen."
           "Nimm die Platte zum Schneideregister und vergleiche beide."
           "VERGLEICHE REGISTER MIT LACKPLATTE im Schneideraum.">)
       (<NOT ,LB-ROUTE>
        <SHOW-HINT 4
           "Jemand erreichte das Büro, ohne durch das Studio zu gehen."
           "Eine verschraubte Luke verbindet zwei Räume."
           "Benutze den Wartungsschlüssel aus der Werkstatt an der Luke und gehe hindurch."
           "BENUTZE LUKE MIT SCHLÜSSEL im Büro oder im Wartungsgang; gehe durch die Luke.">)
       (<NOT ,LB-WEAPON>
        <SHOW-HINT 5
           "Vane wurde mit einem schweren, runden Gegenstand geschlagen."
           "Im Schneideraum steht eine Maschine mit beweglichen Teilen."
           "Untersuche die Schneidemaschine; nimm ihr loses Gegengewicht zur Leiche und vergleiche es mit der Wunde."
           "UNTERSUCHE MASCHINE; NIMM GEWICHT; VERGLEICHE LEICHE MIT GEWICHT.">)
       (<NOT ,LB-TRACE>
        <SHOW-HINT 6
           "Blut markiert den Wartungsgang."
           "Eine Zeugin besitzt reparierte Stiefel."
           "Bring die Stiefel in den Gang und vergleiche die Absatzreparatur mit dem Abdruck."
           "UNTERSUCHE FLECK; NIMM STIEFEL; VERGLEICHE FLECK MIT STIEFEL im Gang.">)
       (<NOT ,LB-RUTH-CLEARED>
        <SHOW-HINT 7
           "Ruth war am Mikrofon, aber es war nicht ihre Stimme."
           "Zeige ihr, was du gehört hast."
           "Zeige Ruth die Platte und prüfe ihre Aussage über die rote Lampe."
           "ZEIGE LACKPLATTE ZU RUTH.">)
       (<NOT ,LB-EDITH-CLEARED>
        <SHOW-HINT 8
           "Edith behandelte einen Schnitt. Wessen Blut ist auf dem Verband?"
           "Öffne ihre Arzttasche."
           "Untersuche den Verband darin und zeige ihn Edith."
           "ÖFFNE TASCHE; NIMM VERBAND; UNTERSUCHE VERBAND; ZEIGE VERBAND ZU EDITH.">)
       (<NOT ,LB-TOMAS-CLEARED>
        <SHOW-HINT 9
           "Tomas war am Telegrafen. Jemand war am anderen Ende."
           "Ein Beleg nennt einen Kontakt auf dem Festland."
           "Lies den Telegrafenbeleg und zeige ihn Tomas."
           "NIMM BELEG; UNTERSUCHE BELEG; ZEIGE BELEG ZU TOMAS.">)
       (<NOT ,LB-MOTIVE>
        <SHOW-HINT 10
           "Ada hat einen Grund, aber ein Grund ist kein Beweis."
           "Das Lohnbuch im Archiv erzählt eine Geschichte."
           "Lies das Lohnbuch und zeige es Ada."
           "NIMM LOHNBUCH; UNTERSUCHE LOHNBUCH; ZEIGE LOHNBUCH ZU ADA.">)
       (T
        <SHOW-HINT 11
           "Die Beweise sind vollständig."
           "Das Fallbuch kann rekonstruiert werden."
           "Rekonstruiere das Fallbuch und konfrontiere eine verdächtige Person."
           "REKONSTRUIERE FALLBUCH; dann BESCHULDIGE die verdächtige Person.">)>>
<ROUTINE V-RECONSTRUCT () <TELL "Rekonstruieren Sie die Beweise in Ihrem Fallbuch." CR>>
<ROUTINE V-SHOW () <TELL "Diese Ausstellung beantwortet nicht die Schwierigkeit dieser Person." CR>>
<ROUTINE V-ACCUSE () <LB-ACCUSE>>

<ROUTINE LB-SLEEVE-F ()
	<COND (<VERB? EXAMINE READ>
		<TELL "Eine steife Hülle, mit Bleistift als PROBE beschriftet. ">
		<COND (<FSET? ,LB-SLEEVE ,OPENBIT>
			<TELL "Seine Klappe ist offen. ">
			<COND (<IN? ,LB-DISC ,LB-SLEEVE> <TELL "Eine Lackscheibe befindet sich im Inneren.">) (T <TELL "Es ist leer.">)>)
			(T <TELL "Ihre Lasche ist fest zugefaltet.">)>
		<COND (<AND <IN? ,LB-LEDGER ,LB-ARCHIVE> <NOT <FSET? ,LB-LEDGER ,TOUCHBIT>>>
		       <TELL " Unter der Hülle ragt die Ecke eines Lohnbuchs hervor.">)>
		<CRLF> <RTRUE>)
		(<VERB? SMELL> <TELL "Feuchte Karton- und Bleistiftspäne." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Steife Karte, an den Ecken durch Handhabung erweicht." CR> <RTRUE>)
		(<VERB? LOOK-UNDER> <COND (<AND <IN? ,LB-LEDGER ,LB-ARCHIVE> <NOT <FSET? ,LB-LEDGER ,TOUCHBIT>>> <TELL "Unter dem Ärmel sticht die Ecke eines Lohnbuches heraus." CR>) (T <TELL "Nichts als die vernarbte Spitze von " THE ,LB-READING-TABLE ,PERIOD>)> <RTRUE>)>>
<ROUTINE LB-DISC-F ()
	<COND
		(<AND <VERB? ATTACK KICK> <EQUAL? ,PRSO ,LB-DISC>> <TELL "Es gibt nur eine Kopie dieser sechs Minuten. Sie halten sie intakt." CR> <RTRUE>)
		(<VERB? EXAMINE READ>
		<TELL "Eine Lackscheibe auf Aluminiumbasis mit einem Durchmesser von sechzehn Zoll, Randzahl A17, ein durchgehendes Band, etwa sechs Minuten bei der angegebenen Geschwindigkeit. Sie benötigt das Kontrollraum-Gramphon und einen Abspielstift. Die Kante ist gechipt, die Rinne ist gesund." CR>
		<RTRUE>)
		(<VERB? PLAY> <LB-PLAY>)
		(<VERB? COMPARE> <LB-COMPARE>)
		(<VERB? SHOW> <LB-SHOW>)
		(<VERB? SMELL> <TELL "schwach lackiert und der Karton seiner Hülse." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Man hält es an der Kante, wie jeder Ingenieur es tun würde. Ein Daumen auf der Nut würde einen Abdruck für die Nadel hinterlassen, um zu spielen." CR> <RTRUE>)
		(<VERB? LISTEN>
			<COND (<IN? ,LB-DISC ,LB-PLAYER> <LB-PLAY>)
				(T <TELL "Die Nut ist leise. Sie braucht eine Nadel und einen Drehteller." CR> <RTRUE>)>)
		(<VERB? SHAKE> <TELL "Man schüttelt nicht sechzehn Zoll Lack. Es würde wie Eis auf einem Teich knacken." CR> <RTRUE>)>>
<ROUTINE LB-WORKBENCH-F ()
	<COND (<VERB? EXAMINE SEARCH>
		<TELL "Ein Schrott schwarzen Filzes bedeckt eine Ecke, weit weg von den Lötverbrennungen.">
		<COND (<AND <IN? ,LB-STYLUS ,LB-WORKSHOP> <NOT <FSET? ,LB-STYLUS ,TOUCHBIT>>>
		       <TELL " Ein Saphir-Wiedergabe-Stylus glitzert gegen den Filz.">)>
		<CRLF> <RTRUE>)
		(<VERB? SMELL> <TELL "Kolophoniumflussmittel und angesengter Lack." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Das Holz ist mit kleinen Kratern entsteint, in denen heißes Lot gefallen ist." CR> <RTRUE>)
		(<VERB? KNOCK> <TELL "Werkzeuge springen und rasseln auf der Bank entlang. Der Filz in der Ecke rührt sich kaum." CR> <RTRUE>)
		(<VERB? LOOK-UNDER> <TELL "Unter der Bank befinden sich Kisten von Ersatzventilen, die in Stroh verpackt sind." CR> <RTRUE>)>>
<ROUTINE LB-STYLUS-F ()
	<COND (<VERB? EXAMINE>
		<TELL "Ein Saphir-Wiedergabestift, der vom Schneider getrennt gehalten wird, um eine kostspielige Verwirrung zu vermeiden. Sein Saphir passt zum Kontrollraum-Gramphonabnehmer. Er ist klein genug, um ein Vermögen zu verlieren." CR> <RTRUE>)
		(<VERB? USE-ON>
			<COND (<EQUAL? ,PRSI ,LB-PLAYER> <LB-MOUNT>)
				(T <TELL "Der Stylus gehört auf das Kontrollraum-Gramphon, nicht dort." CR> <RTRUE>)>)
		(<VERB? RUB> <TELL "Man hält den Daumen von der Saphirspitze. Der Stahlschaft ist kühl und fein gemacht." CR> <RTRUE>)
		(<VERB? SHAKE> <TELL "Es ist so leicht, dass man kaum spüren kann, wie es sich bewegt." CR> <RTRUE>)>>
<ROUTINE LB-PLAYER-F ()
	<COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
		<TELL "Ein federgetriebenes Broadcast-Gramphon. Der Senderzulauf ist abgeschaltet, so dass jedes Experiment in diesem Raum bleibt." CR>
		<COND (<IN? ,LB-STYLUS ,LB-PLAYER> <TELL "Der Saphirstift wird am Pickup angebracht." CR>)
			(T <TELL "Der Pickup ist nackt; er nimmt den Abspielstylus aus der Werkstatt." CR>)>
		<COND (<IN? ,LB-DISC ,LB-PLAYER> <TELL "Die Lackscheibe ruht auf ihrer Platte." CR>)
			(T <TELL "Die Platte ist leer; sie will die Archiv-Disc." CR>)>
		<COND (<AND <IN? ,LB-STYLUS ,LB-PLAYER> <IN? ,LB-DISC ,LB-PLAYER>> <TELL "Es ist bereit zu spielen." CR>)>
		<RTRUE>)
		(<VERB? USE-ON USE-WITH>
			<COND (<OR <AND <VERB? USE-ON> <EQUAL? ,PRSO ,LB-STYLUS>> <AND <VERB? USE-WITH> <EQUAL? ,PRSI ,LB-STYLUS>>> <LB-MOUNT>)
				(T <TELL "Nur der Workshop-Wiedergabe-Stylus passt zum Pickup." CR> <RTRUE>)>)
		(<VERB? PLAY LISTEN> <LB-PLAY>)
		(<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,LB-PLAYER> <EQUAL? ,PRSO ,LB-STYLUS>> <LB-MOUNT>)
		(<AND <VERB? PUT-ON> <EQUAL? ,PRSI ,LB-PLAYER> <EQUAL? ,PRSO ,LB-DISC>> <PERFORM ,V?PUT ,LB-DISC ,LB-PLAYER> <RTRUE>)
		(<VERB? PUT PUT-ON>
			<COND (<EQUAL? ,PRSI ,LB-PLAYER>
				<COND (<NOT <EQUAL? ,PRSO ,LB-DISC>> <TELL "Nur die Scheibe gehört auf diese Platte." CR> <RTRUE>)>)>)
		(<VERB? OPEN CLOSE> <TELL "Die Platte bleibt offen; die Scheibe muss flach darauf liegen." CR> <RTRUE>)
		(<VERB? SPIN> <TELL "Man drückt die Platte. Sie dreht sich frei auf ihrer Spindel und kommt langsam zur Ruhe." CR> <RTRUE>)
		(<VERB? WIND> <TELL "Man gibt der Kurbel ein paar Umdrehungen, bis die Feder fest ist. Der Motor ist bereit, wann immer eine Aufzeichnung ist." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Maschinenöl und die schwache, staubige Süße von Schellack." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Der Plattentellerfilz ist weich und sauber. Jemand kümmert sich um diese Maschine." CR> <RTRUE>)>>
<ROUTINE LB-MOUNT ()
	<COND (<IN? ,LB-STYLUS ,LB-PLAYER> <TELL "Der Pickup ist bereits montiert." CR>)
		(<NOT <AND <HELD? ,LB-STYLUS> <ACCESSIBLE? ,LB-STYLUS> <ACCESSIBLE? ,LB-PLAYER>>>
		<TELL "Sie brauchen den Stylus in Ihrer Hand, neben dem Grammophon, um es zu passen." CR>)
		(T <MOVE ,LB-STYLUS ,LB-PLAYER> <TELL "Du befestigst die Saphirnadel am Tonabnehmer. Sie bleibt am Grammofon, bis du sie wieder abnimmst. ">
			<COND (<IN? ,LB-DISC ,LB-PLAYER> <TELL "Das Grammofon ist abspielbereit." CR>)
				(T <TELL "Das Grammophon ist bereit für die Archivdisc." CR>)>)>
	<RTRUE>>
<ROUTINE LB-PLAY ()
	<COND (<NOT <ACCESSIBLE? ,LB-PLAYER>> <TELL "Das Wiedergabegerät befindet sich im Kontrollraum." CR>)
		(<NOT <IN? ,LB-DISC ,LB-PLAYER>> <TELL "Legen Sie die Archiv-Disc zuerst in das Grammophon." CR>)
		(<AND <NOT <IN? ,LB-STYLUS ,LB-PLAYER>> <HELD? ,LB-STYLUS>> <TELL "Der Tonabnehmer ist kahl. Sie tragen den Abspielstift; passen Sie ihn zuerst an das Grammophon." CR>)
		(<NOT <IN? ,LB-STYLUS ,LB-PLAYER>> <TELL "Der Pickup ist nackt. Bringen Sie den Stift aus der Werkstatt und passen Sie ihn an " THE ,LB-PLAYER ,PERIOD>)
		(T <COND (<NOT ,LB-SOUND> <SCORE-UPD 3>)> <SETG LB-SOUND T>
		<TELL "Die Platte dreht sich. Adas Stimme bittet das Festland um Hilfe. Eine Möwe hustet zweimal; Ada sagt: „Selbst diese alte Insel kann sprechen lernen.“|Zwei Huster, dann dieser Satz: die Folge, die du im Fallbuch notiert hast, dreht sich nun unter einer Nadel. Später wiederholt ein Hänger die erste Silbe mit mechanischer Geduld. Diesen Aufruf gab es schon als Rille auf einer Platte, bevor er angeblich live gesprochen wurde.|In der Mitte markiert ein Bleistiftstrich den Beginn um 9:17 Uhr. Sechs Minuten würden die Stimme bis nach 9:22 Uhr tragen. Ruth im Studio könnte die Probe erkennen; das Schneideregister kann ihre Herkunft belegen." CR>)>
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
		<COND (,LB-CLOCK <TELL "Das Spannungsdiagramm hat es erklärt: Die Hände datieren den 9:12-Stromfehler, nicht den Tod." CR>)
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
		<COND (,LB-WEAPON <TELL "Das eingekerbte Messing-Gegengewicht hat es geschafft. ">)
			(T <TELL "Was immer ihn verursachte, hatte eine entsprechende Kerbe am Rand. ">)>
		<COND (,LB-CLOCK <TELL "Die Bürouhr zeichnet den elektrischen Fehler auf; die Wunde gehört zum späteren Intervall." CR>)
			(T <TELL "Noch ist nicht erklärt, warum die Zeiger der Bürouhr stillstehen." CR>)>
		<RTRUE>)
		(<VERB? COMPARE> <LB-COMPARE>)
		(<VERB? SMELL> <TELL "Bay Rum und Zigarrenrauch, und darunter der flache, kupferhaltige Geruch, den Sie von der Tür bemerkt haben." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Seine Hand ist kalt, und die Finger haben begonnen sich zu versteifen." CR> <RTRUE>)
		(<VERB? MOVE PUSH> <TELL "Sie werden ihn nicht bewegen, die Polizei wird ihn wollen, wie er gefunden wurde, und Sie auch." CR> <RTRUE>)
		(<VERB? LOOK-UNDER> <TELL "Unter dem Stuhl befindet sich nur ein fallengelassener Füllfederhalter, dessen Kappe noch an ist." CR> <RTRUE>)
		(<VERB? KICK ATTACK MUNG STRIKE KISS> <TELL "Was auch immer du von julian vane denkst, er hat es geschafft, dafür zu antworten." CR> <RTRUE>)
		(<VERB? PUT-ON PUT> <COND (<EQUAL? ,PRSI ,LB-BODY> <TELL "Man legt nichts auf ihn, hält ein Exponat bis zur Wunde und vergleicht es stattdessen." CR> <RTRUE>)>)>>

<ROUTINE LB-MICROPHONE-F ()
	<COND
		(<VERB? LOOK-BEHIND> <TELL "Das Kabel schlängelt sich durch ein Loch im Boden zurück. Die Lampe an ihrem Kragen sagt Ihnen nichts darüber, was am anderen Ende passiert ist." CR> <RTRUE>)
		(<VERB? EXAMINE>
		<TELL "Der Filz um das Mikrofon riecht nach altem Tabak. Das Mikrofon trägt eine rote Vorratslampe. Seine kleine Platte sagt HEATER, nicht ON AIR. Es zeigt, dass das Mikrofon warm ist, nicht, dass seine Stimme den Sender erreicht. Ruth behandelt die beiden als Synonyme." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Man lehnt sich dicht an. Das Mikrofon gibt einem nichts zurück als eine schwache Zecke aus seinem warmen Gehäuse." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Das Gehäuse ist warm unter den Fingern, wärmer als alles andere im Studio." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Heißer Staub und gesungener Filz, der Geruch eines kleinen Elements blieb stundenlang bestehen." CR> <RTRUE>)
		(<VERB? KNOCK>
			<TELL "Sie klopfen auf den Kühlergrill. ">
			<COND (,LB-RUTH-CLEARED
				<TELL "Ruth wartet darauf, dass die Rassel stirbt. „Sie und ich haben das gehört. Wenn Sie wissen wollen, ob das Festland es getan hat, fragen Sie das Festland." CR>)
				(T <TELL "Ruth hebt einen Finger, so wie sie es getan haben muss, um die Gäste zum Schweigen zu bringen. „Der Kühlergrill ist warm. Das war früher genug für mich. Sie dreht den Kragen, bis der Teller Ihnen zugewandt ist." CR>)>
			<RTRUE>)>>

<ROUTINE LB-SWITCH-F ()
	<COND
		(<VERB? LOOK-BEHIND> <TELL "Zwei mit Tüchern bedeckte Leitungen verschwinden in dem Rack, mit Bleistift markiert. Verschiedene Quellen, der gleiche Draht ins Meer hinaus." CR> <RTRUE>)
		(<VERB? EXAMINE READ>
		<TELL "Der Routing-Schalter wählt MIC oder DISC unabhängig von der roten Heizlampe des Mikrofons. Es wurde bei DISC gefunden. Ein Wachstupfer unter seiner Wache zeichnet diese Position auf; wenn man es jetzt dreht, sagt man nichts darüber. Das Grammophon liefert den zweiten Feed." CR> <RTRUE>)
		(<VERB? TURN SPIN PUSH MOVE> <TELL "Der Sender ist isoliert. Man testet den Routinghebel, ohne das Wachs-Zeugenzeichen zu stören: MIC und DISC sind unabhängig von der Studioheizlampe." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Der Bakelithebel ist glatt und kühl. Unter der Wache fühlt sich das Wachs spröde an; ein unvorsichtiger Schub würde es zerbröckeln lassen." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Irgendwo im Rack dahinter tickt ein Relais einmal, dann ist es ruhig." CR> <RTRUE>)>>

<ROUTINE LB-CUTTER-F ()
	<COND (<VERB? EXAMINE SEARCH>
		<FSET ,LB-CUTTER ,OPENBIT>
		<COND (<IN? ,LB-WEIGHT ,LB-CUTTER> <TELL "Unter der geöffneten Abdeckung ruht ein loses Messinggegengewicht in einer Halterung." CR>)>
		<TELL "Die Schneidemaschine graviert Lack auf eine Aluminiumunterlage. Ihre Inspektionsabdeckung lässt sich ohne Werkzeug abheben. Das Register verzeichnet jede Aufnahme mit Randnummer und Dauer." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Warmes Maschinenöl und Lack, am stärksten um den Drehteller herum." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Der Motor wird an der Wand ausgeschaltet." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Das Stahlbett des Drehtellers ist kalt und glatt poliert." CR> <RTRUE>)
		(<VERB? SPIN> <TELL "Der schwere Drehteller bewegt sich ein Viertel des Weges unter der Hand und stoppt." CR> <RTRUE>)>>

<ROUTINE LB-REGISTER-F ()
	<COND (<VERB? EXAMINE READ>
		<TELL "Das Register liegt auf einem schrägen Pult neben der Schneidemaschine. Es enthält zwei Einträge: 8:10 Uhr, R. Bell, B03, zweiminütiger Mikrofontest, vernichtet; 8:40 Uhr, A. Mercer, A17, sechsminütiger Aufruf, abgeschlossen. Beide wurden geschnitten, bevor der Sturm die Antenne erreichte. ">
		<COND (,LB-PROVENANCE <TELL "Der A17-Eintrag wurde mit der Disc abgestimmt, die Sie gehört haben." CR>)
			(T <TELL "Vergleiche die Platte nach dem Anhören mit diesem Register." CR>)>
		<RTRUE>)
		(<VERB? COMPARE> <LB-COMPARE>)
		(<VERB? RUB> <TELL "Gutes schweres Papier, rot regiert. Die Bleistifteinträge sind nicht verschmutzt." CR> <RTRUE>)
		(<VERB? LOOK-UNDER> <TELL "Unter dem Ständer befindet sich nur eine Schachtel mit Aluminiumrohlingen, die noch in ihrer Umhüllung sind." CR> <RTRUE>)>>

<ROUTINE LB-GENERATOR-F ()
	<COND
		(<VERB? LAMP-OFF> <TELL "Sie lassen das Schwungrad laufen. Die letzte Person, die das Licht in diesem Gebäude verloren hat, ist immer noch oben." CR> <RTRUE>)
		(<VERB? EXAMINE>
		<TELL "Der Generator schaudert auf seinen Gummifüßen, versorgt die Lichter und Uhren. Akkumulatoren puffern den Sender; ein kleiner Spannungsdurchhang kann eine Bürouhr stoppen, ohne die Station zum Schweigen zu bringen. Sein mechanischer Recorder stempelt die Spannungskarte unabhängig von den elektrischen Uhren." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Ein tiefes, stetiges Schlagen, so regelmäßig, dass man aufhört, es zu hören, bis man zuhört. Darunter tickt das Aufzeichnungsgerät die Minuten ab." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Das Gehäuse ist heiß und zitternd. Ihre Hand kommt grau mit öligem Ruß weg." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Diesel, heißes Öl und verbrannter Gummi." CR> <RTRUE>)
		(<VERB? KICK> <TELL "Du würdest nur deinen Fuß verletzen, und jedes Licht in der Station hängt an diesem Motor." CR> <RTRUE>)>>

<ROUTINE LB-CHART-F ()
	<COND (<VERB? EXAMINE READ>
		<TELL "Das Spannungsdiagramm zeichnet einen kurzen Abfall unter die Taktspannung bei 9:12 und die normale Versorgung bei 9:13 auf. Jede spätere Minute ist konstant. Der mechanische Recorder und die Stationsuhr stimmen über die Minute überein. Die Büroangestellten haben eine andere Geschichte zu erzählen." CR> <RTRUE>)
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
		(<VERB? RUB KICK> <TELL "Man hält sich davon fern. Ein verunreinigter Druck nützt niemandem." CR> <RTRUE>)>>

<ROUTINE LB-TABLE-F ()
	<COND (<VERB? EXAMINE SEARCH>
		<TELL "Glasstaub von einem zerbrochenen Becher klammert sich an das geschrubbte Korn des Tisches. Zwei Tassen sind kalt geworden. Edith schaut immer wieder auf die Tasse gegenüber; sie und Ruth waren während des Aufrufs hier zusammen. Ihre medizinische Tasche ist in Reichweite, mit der Erlaubnis, sie zu inspizieren." CR> <RTRUE>)
		(<VERB? KNOCK> <TELL "Solider Deal, weiß geschrubbt. Die Becher springen in ihren Untertassen und Edith hält sie fest, ohne zu schauen." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Das Korn ist rauh vom Schrubben, und hier und da fängt sich etwas an deiner Fingerspitze wie Körnung." CR> <RTRUE>)
		(<VERB? LOOK-UNDER> <TELL "Nur die Fahnensteine, immer noch feucht von einem kürzlichen Wischen." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Carbolische Seife und gedünsteter Tee." CR> <RTRUE>)>>

<ROUTINE LB-BAG-F ()
	<COND
		(<VERB? OPEN SEARCH LOOK-INSIDE>
		<COND (<NOT <FSET? ,LB-BAG ,OPENBIT>>
			<FSET ,LB-BAG ,OPENBIT> <TELL "Edith öffnet für dich den Verschluss. ">)>
		<COND (<IN? ,LB-DRESSING ,LB-BAG>
			<TELL "Unter einer Reserverolle Mull liegt ein blutiger Verband." CR>
			<THIS-IS-IT ,LB-DRESSING>)
			(T <TELL "Edith hält die Tasche offen. Spare Gaze und eine Rolle Instrumente, sonst nichts von heute Abend." CR>)>
		<RTRUE>)
		(<VERB? EXAMINE>
		<TELL "Eine medizinische Tasche, privat gehalten und nicht verschlossen. Edith hat die Erlaubnis erteilt, sie zu inspizieren. ">
		<COND (<FSET? ,LB-BAG ,OPENBIT>
			<TELL "Sie steht jetzt offen. ">
			<COND (<IN? ,LB-DRESSING ,LB-BAG> <TELL "Ein blutiges Dressing ruht drinnen.">) (T <TELL "Die Beweise wurden entfernt.">)>)
			(T <TELL "Es ist immer noch geschlossen.">)>
		<CRLF> <RTRUE>)
		(<VERB? SMELL> <TELL "Carbolic, Jod und altes Leder." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Gutes Leder, viel gemäht. Der Verschluss wird glatt mit Gebrauch getragen." CR> <RTRUE>)>>
<ROUTINE LB-DRESSING-F ()
	<COND (<VERB? EXAMINE READ>
		<COND (<NOT ,LB-DRESSING-SEEN> <SCORE-UPD 2>)> <SETG LB-DRESSING-SEEN T> <TELL "Der blutige Verband trägt die Uhrzeit 9:17 und die Initialen R. B. in Ediths ordentlicher Handschrift. Drei winzige Glassplitter haften daran. Es ist ein oberflächlicher Schnitt, keine Kopfwunde. ">
		<COND (,LB-EDITH-CLEARED <TELL "Edith hat den Patienten benannt: Ruth Bell." CR>)
			(T <TELL "Zeige ihn Edith und frage, wessen Blut sie diskret behandeln wollte." CR>)>
		<RTRUE>)
		(<VERB? SHOW> <LB-SHOW>)
		(<VERB? SMELL> <TELL "Jod und die abgestandene Süße des getrockneten Blutes." CR> <RTRUE>)>>

<ROUTINE LB-TELEGRAPH-F ()
	<COND (<VERB? EXAMINE>
		<TELL "Der Telegraph ist ein Zwei-Wege-Festnetz. Nachrichten werden von Minute zu Minute mit unvorhersehbaren Antwortgruppen herausgefordert; das Festland stempelt seine Bestätigung auf den Empfang. Keine aufgezeichnete lokale Aufführung könnte diese Herausforderungen beantworten." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Der Sounder klickt in kurzen Stößen: eine Küstenstation, die das Wetter passiert, eine Stille, dann mehr." CR> <RTRUE>)
		(<VERB? RUB PUSH> <TELL "Man hält die Hand vom Schlüssel. Eine unvorsichtige Berührung würde Unsinn auf das Festland unter dem Namen Tomas schicken." CR> <RTRUE>)>>

<ROUTINE LB-RECEIPT-F ()
	<COND (<VERB? EXAMINE READ>
		<COND (<NOT ,LB-RECEIPT-SEEN> <SCORE-UPD 2>)> <SETG LB-RECEIPT-SEEN T> <TELL "Der Telegrafenbeleg zeigt die Prüfgruppen vom Festland und Tomas’ richtige Antworten für jede Minute von 9:16 bis 9:22 Uhr. Die Stempel der Gegenstelle sind unversehrt. Dazwischen bittet eine ausgehende Nachricht einen Buchmacher um eine weitere Woche. ">
		<COND (,LB-TOMAS-CLEARED <TELL "Tomas hat beide seiten des streifens besessen." CR>)
			(T <TELL "Zeige ihn Tomas; die beschämende Nachricht und das Alibi stehen auf demselben Streifen." CR>)>
		<RTRUE>)
		(<VERB? SHOW> <LB-SHOW>)
		(<VERB? RUB> <TELL "Dünnes Papierband wird auf eine Unterlage aufgeklebt. Die Stempel des Festlandes werden tief hineingedrückt." CR> <RTRUE>)>>

<ROUTINE LB-AERIAL-F ()
	<COND (<VERB? EXAMINE>
		<TELL "Die Antenne singt durch den Regen. Die Möwen sind gegangen. Der doppelte Husten, den Sie hinter dem Appell gehört haben, fehlt in diesem nassen Eisen. Irgendwo hat eine Stimme besseres Wetter in den Sturm getragen." CR> <RTRUE>)
		(<VERB? LISTEN> <TELL "Die Drähte summen eine niedrige Note, die immer dann aufsteigt, wenn eine Böe kommt." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Man hält die Hände für sich. Eine sendende Antenne ist nichts, was man im Regen packen kann." CR> <RTRUE>)
		(<VERB? CLIMB-FOO CLIMB-UP> <TELL "Nicht in diesem Wind und nicht ohne Geschirr." CR> <RTRUE>)>>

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
		(<VERB? SMELL> <TELL "Nassleder und Dubbin, und etwas Saures in der Nähte." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Das Leder ist immer noch feucht, obwohl der Etagenraum trocken ist." CR> <RTRUE>)
		(<VERB? LOOK-INSIDE> <TELL "Nichts im Inneren, sondern eine abgenutzte Einlegesohle, die von Jahren von Adas Füßen geformt wurde." CR> <RTRUE>)
		(<VERB? WEAR> <TELL "Sie sind zu klein für euch, und sie sind Beweise." CR> <RTRUE>)>>

<ROUTINE LB-ROSTER-F ()
	<COND (<VERB? EXAMINE READ>
		<TELL "Der Wartungsplan weist Ada die Inspektion unter dem Büro um 9:15 Uhr zu. Die Wartungsluke hat eine Vierkantspindel; der Werkstattschlüssel kann sie von beiden Seiten bedienen. Ada hat den Schlüssel um 9:20 Uhr zurückgegeben und abgezeichnet. Ruth und Edith sind der Küche zugeteilt, Tomas der Festnetzleitung. Der Plan nennt Pflichten; er beweist nicht, dass sie eingehalten wurden." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Billiges Papier mit einem einzigen Zeichenstift, dessen Initialen in mehreren Händen liegen." CR> <RTRUE>)
		(<VERB? LOOK-BEHIND> <TELL "Man hebt die Ecke hoch. Dahinter ist nur Staupe, ein wenig blasser, wo das Licht nie ankommt." CR> <RTRUE>)>>

<ROUTINE LB-LEDGER-F ()
	<COND (<VERB? EXAMINE READ>
		<COND (<NOT ,LB-LEDGER-SEEN> <SCORE-UPD 3>)> <SETG LB-LEDGER-SEEN T> <TELL "Das Lohnbuch verzeichnet elf Jahre lang Abzüge für Senderanteile, die nie ausgegeben wurden. Mercer, H.: verstorben; Saldo übertragen. Adas Vater starb und zahlte noch immer für einen Sender, der ihm nicht gehörte. Vane hat die Konten zur Vernichtung nach dem morgigen Verkauf vorgemerkt. Ada ist die überlebende Mercer. Diese Zahlen geben ihr etwas, wofür sie sich im Namen ihres Vaters einsetzen kann." CR> <RTRUE>)
		(<VERB? SHOW> <LB-SHOW>)
		(<VERB? SMELL> <TELL "Mildew und alte Tinte. Seit Jahren wird er irgendwo feucht gehalten." CR> <RTRUE>)
		(<VERB? SHAKE> <TELL "Nichts fällt zwischen die Seiten." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Der Stoffbezug wird an der Wirbelsäule durchgezogen." CR> <RTRUE>)>>

<ROUTINE LB-VANE-F ()
	<COND (<VERB? EXAMINE>
		<TELL "Vane besaß Saint Bride und behandelte seine Bewohner als austauschbare Komponenten. Jeder der vier Überlebenden hat einen Grund, ihn zu hassen. Ein Grund ist kein Weg durch eine Büromauer." CR> <RTRUE>)>>

<ROUTINE LB-BROADCAST-F ()
	<COND (<VERB? EXAMINE>
		<TELL "Um 9:17 Uhr begann Adas Stimme den sechsminütigen Aufruf. Ruth fand Vane um 9:21 Uhr. Die Untersuchung muss die anhaltende Stimme von der anhaltenden Anwesenheit ihres Besitzers unterscheiden. Ihr Fallbuch kann die Beweise nach Abschluss der Experimente rekonstruieren." CR> <RTRUE>)>>

<ROUTINE LB-SPANNER-F ()
	<COND (<VERB? EXAMINE> <TELL "Ein Vierkant-Socket-Spannschlüssel, für die Büroluke gemacht. Es gibt nur einen; er ist ziemlich groß genug, um auffällig abwesend zu sein." CR> <RTRUE>)
		(<VERB? USE-ON>
			<COND (<EQUAL? ,PRSI ,LB-HATCH> <LB-OPEN-HATCH>)
				(T <TELL "Der spanner bedient die serviceluke, nicht das." CR> <RTRUE>)>)
		(<VERB? SHAKE> <TELL "Es ist schwer und gut ausbalanciert. Im Inneren ist die quadratische Steckdose hell getragen." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Der Griff ist mit getrocknetem Öl körnig." CR> <RTRUE>)
		(<VERB? SMELL> <TELL "Maschinenöl und Eisen." CR> <RTRUE>)>>
<ROUTINE LB-HATCH-F ()
	<COND (<VERB? EXAMINE>
		<COND (<FSET? ,LB-HATCH ,OPENBIT> <TELL "Die Luke steht offen. Frisches Blut ist an der Unterseite seiner quadratischen Spindel getrocknet, wo eine Hand oder eine Ferse es gebürstet hat. Der Durchgang und das Büro sind jetzt verbunden." CR>)
			(T <TELL "Eine bündige Serviceluke mit einer quadratischen Spindel. Gewöhnliche Finger können sie nicht drehen. Der Serviceschlüssel in der Werkstatt wurde für den Job gemacht." CR>)> <RTRUE>)
		(<VERB? USE-ON USE-WITH OPEN UNLOCK>
			<COND (<OR <AND <VERB? USE-ON> <EQUAL? ,PRSO ,LB-SPANNER>> <AND <VERB? USE-WITH OPEN UNLOCK> <EQUAL? ,PRSI ,LB-SPANNER>>> <LB-OPEN-HATCH>)
				(<FSET? ,LB-HATCH ,OPENBIT> <TELL "Die Luke ist bereits geöffnet." CR> <RTRUE>)
				(T <TELL "Nur der quadratische Serviceschlüssel passt; die Luke wird ohne ihn nicht geöffnet." CR> <RTRUE>)>)
		(<VERB? CLOSE>
			<COND (<FSET? ,LB-HATCH ,OPENBIT> <FCLEAR ,LB-HATCH ,OPENBIT> <TELL "Man senkt die Luke. Der Vierkantbolzen fällt nach Hause." CR>)
				(T <TELL "Die Luke ist bereits zugeschraubt." CR>)>
			<RTRUE>)
		(<VERB? KNOCK>
			<COND (<FSET? ,LB-HATCH ,OPENBIT>
				<TELL "Der Rand gibt einen scharfen Wasserhahn. Durch die Öffnung kann man hören, wie er auf der anderen Seite wegfällt." CR>)
				(<HERE? LB-PASSAGE>
				<TELL "Ihre Knöchel klingeln an der eisernen Unterseite. Nichts rührt sich im Büro darüber." CR>)
				(T <TELL "Die Luke gibt einen hohlen Ausleger zurück, und irgendwo unter dem Schall läuft entlang eines Tunnels davon." CR>)>
			<RTRUE>)
		(<VERB? LISTEN> <LB-HATCH-AUDIO>)
		(<VERB? RUB> <TELL "Das Bügeleisen ist kalt. Die quadratische Spindel steht stolz auf die Platte, ihre Ecken sind hell abgenutzt." CR> <RTRUE>)>>
<ROUTINE LB-PEN-F ()
	<COND (<VERB? EXAMINE>
		<TELL "Ein schwarzer Füllfederhalter an einer kurzen Schreibtischkette. Der Fleck hat eine Filzrille, die die richtige Größe dafür hat. ">
		<COND (,LB-PEN-STILL <TELL "Der Stift ruht im Filz." CR>)
			(T <TELL "Der Boden zittert und stößt seinen Lauf gegen den Tintenkasten. Die angehaltene Uhr hat nichts mit dieser Zecke zu tun." CR>)>)
		(<VERB? LISTEN>
			<COND (,LB-PEN-STILL <TELL "Das Filz schluckt den Klang." CR>)
				(T <TELL "Das Ticken ist der Lauf, der Messing berührt, nicht eine Uhr, die sich bewegt." CR>)>)
		(<VERB? TOUCH RUB>
			<COND (,LB-PEN-STILL <TELL "Weicher Filz greift den Lauf. Er kann sich nicht von selbst zum Messing zurückrollen." CR>)
				(T <TELL "Das Fass verstummt unter dem Finger. Sobald man loslässt, tickt es wieder gegen den Rand." CR>)>)
		(<VERB? PUSH>
			<COND (,LB-PEN-STILL <TELL "Der Stift ist bereits ruhig in seiner Filzrille." CR>)
				(T <SETG LB-PEN-STILL T>
				   <TELL "Man rollt den Stift in die Filzrille. Das Ticken bleibt stehen; die Dielen zittern geradewegs." CR>)>)
		(<VERB? MOVE RAISE>
			<COND (,LB-PEN-STILL <SETG LB-PEN-STILL <>>
				<TELL "Man hebt den Stift aus dem Filz. Gegen den Messingrand beginnt er wieder zu ticken." CR>)
				(T <TELL "Die Schreibtischkette gibt Ihnen gerade genug Platz, um den Stift zwischen dem Filz und dem Messingrand zu bewegen." CR>)>)
		(<VERB? TAKE>
			<TELL "Die Schreibtischkette ist zu kurz, um sie zu nehmen, aber es gibt Raum, um sie vom Tintenschacht in den Filz zu bewegen." CR>)
		(T <RFALSE>)>
	<RTRUE>>

<ROUTINE LB-HATCH-AUDIO ()
	<COND (<HERE? LB-OFFICE>
		<COND (<FSET? ,LB-HATCH ,OPENBIT>
			<TELL "Der Impuls des Diesels kommt durch den offenen Platz so deutlich, als ob er neben dem Schreibtisch stünde. In der Halle würde man nie wissen, dass es einen Durchgang unter diesem Stockwerk gibt." CR>)
			(T <COND (<NOT ,LB-PEN-STILL>
				<TELL "Ein Stift tickt gegen den Messing-Farbkasten, während die Dielen zittern. ">)>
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
			(T <TELL "Der kleine Ticking-Overhead hört damit auf, dann wird der große Klang unten und der kleine darüber wieder aufgenommen." CR>)>
		<RTRUE>)>
	<RFALSE>>

<ROUTINE LB-OPEN-HATCH ()
	<COND (<NOT <AND <HELD? ,LB-SPANNER> <ACCESSIBLE? ,LB-SPANNER> <ACCESSIBLE? ,LB-HATCH>>>
		<TELL "Halten Sie den Serviceschlüssel in Reichweite der Luke." CR>)
		(<FSET? ,LB-HATCH ,OPENBIT> <TELL "Die Luke ist bereits geöffnet." CR>)
		(T <FSET ,LB-HATCH ,OPENBIT> <TELL "Der Riegel dreht sich. Du hebst die Luke an ihren ausbalancierten Scharnieren an. Warme Luft steigt auf und trägt den Geruch von Öl und nassem Ziegel mit sich." CR>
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
		<COND (<NOT ,LB-SOUND> <TELL "Die Übereinstimmung mit der Zahl reicht nicht aus: Hören Sie, was diese Disc tatsächlich enthält, bevor Sie sie als übertragenen Aufruf identifizieren." CR>)
			(T <COND (<NOT ,LB-PROVENANCE> <SCORE-UPD 5>)> <SETG LB-PROVENANCE T> <TELL "A17, sechs Minuten, Ada Mercer, 8:40 Uhr. Nummer, Dauer und das zweimalige Husten der Möwe stimmen überein. Ruths zweiminütiger Test kann nicht diese Platte sein. Der Eintrag belegt, dass Ada den vollständigen Aufruf vor der geplanten Sendung aufnahm. Das Register beweist die Vorbereitung, aber nicht, wer die Wiedergabe startete oder wohin jemand ging." CR>)>)
		(<LB-PAIR? ,LB-BOOTS ,LB-STAIN>
		<COND (<NOT ,LB-STAIN-SEEN> <TELL "Untersuchen Sie den Fleck genau, bevor Sie auswählen, was zu vergleichen ist." CR>)
			(T <COND (<NOT ,LB-TRACE> <SCORE-UPD 5>)> <SETG LB-TRACE T> <TELL "Die quadratische Absatzreparatur füllt die rautenförmige Aussparung genau aus. Blut steckt in den Nähten der Reparatur und ist nicht auf die Sohle gestrichen: Mit diesen Stiefeln ging jemand vom Büro weg durch nasses Blut. Die passende Wischspur an der Luke liegt darüber. Die Messungen beschreiben einen Weg, erklären ihn aber nicht." CR>)>)
		(T <TELL "Für einen Vergleich sind Zeiten, Abmessungen oder markante Markierungen erforderlich, wobei beide physikalischen Exponate in Reichweite sind." CR>)>
	<RTRUE>>

<ROUTINE LB-RUTH-F ()
	<COND (<LB-MANNERS ,LB-RUTH> <RTRUE>)
		(<VERB? EXAMINE>
		<TELL "Ruth Bell hat die trainierte Stille eines Sprechers, dessen nächste Zeile jemanden ruinieren wird. Frag sie nach dem Mikrofon, der Sendung oder Vane." CR>
		<COND (<HELD? ,LB-BLUE-CUP> <TELL "Sie fängt den blauen Becher aus den Augen und legt ihre freie Hand flach auf den Filzleisten." CR>)>
		<COND (,LB-RUTH-CLEARED <TELL "Sie hat aufgehört, die rote Lampe zu sehen, und wenn Sie bereit sind, wird sie heute Abend die erste ehrliche Ankündigung des Senders machen." CR>)> <RTRUE>)
		(<VERB? TELL>
			<COND (<EQUAL? ,PRSI ,LB-TEA-TOPIC ,LB-BLUE-CUP> <LB-RUTH-TEA-TOPIC>)
				(<EQUAL? ,PRSI ,LB-MICROPHONE>
				<TELL "„Ada bat mich, die Lampe an zu lassen. Ich tat es. Vane wollte nicht kommen: um 9:16 ließ ich ihn leben, dann brach ich ein Glas in der Küche. Edith zog meine Hand an.“ Ruth reibt einen Filzfleck von der gestanzten Platte. „Ich dachte, das Rot meinte live. Es steht HEATER. Lustig, wie klein ein Wort werden kann, wenn man es nicht lesen will.“" CR>)
				(<EQUAL? ,PRSI ,LB-DISC ,LB-BROADCAST>
					<COND (,LB-RUTH-CLEARED <TELL "Ruth lehnt sich an den Kühlergrill und geht davon weg. „Sechs Minuten ihrer Stimme. Ich habe sie während des Aufrufs nie am Mikrofon gesehen; ich habe sie nur gehört. Das lässt ihr genug Zeit, um nach unten zu gehen und zurückzukommen. Setzen Sie das in Ihre Notizen, nicht ‚Ruth sah Ada‘." CR>)
						(T <TELL "„Ich habe Ada während des gesamten Aufrufs gehört.“ Ruth dreht sich zum Mikrofon, als ob jemand kurz davor wäre, hinein zu sprechen. „Ich war in der Küche. Wenn Sie mir die Aufnahme bringen, fragen Sie mich, was ich erkenne. Fragen Sie mich nicht, wo sie saß.“" CR>)>)
				(<EQUAL? ,PRSI ,LB-VANE> <TELL "\"Um 9:16 ließ ich ihn lebend im Büro zurück. Edith sah mich sofort in die Küche kommen. Um 9:21 ließ ich sie dort stehen und fand ihn tot vor. Er schuldete uns Löhne. Das macht das, was passiert ist, nicht zu einer Lohnerhöhung.\"" CR>)
				(T <TELL "\"Fragen Sie mich nach dem Mikrofon, der Sendung oder Vane. Ich kann Ihnen sagen, was ich gesehen habe. Was ich gehört habe, erscheint lästiger.\"" CR>)> <RTRUE>)
		(<AND <VERB? SHOW GIVE> <EQUAL? ,PRSO ,LB-BLUE-CUP> <EQUAL? ,PRSI ,LB-RUTH>>
		 <LB-RUTH-CUP>)
		(<VERB? SHOW GIVE> <LB-SHOW>)
		(<VERB? ACCUSE> <LB-ACCUSE>)
		(<VERB? LISTEN>
			<COND (,LB-RUTH-CLEARED
				<TELL "Ruth beginnt den Bahnhofsanruf, hält an, versucht dann eine erste Zeile, die nicht die des Bahnhofs ist. „Ich war in der Küche, sagt sie leise. Die rote Lampe brennt an." CR>)
				(T <TELL "Ruth murmelt den Bahnhofsruf unter ihrem Atem, immer und immer wieder, als ob sie ihre Stimme in Ordnung halten wollte: \"Heilige Braut ruft. Heilige Braut ruft.\"" CR>)>
			<RTRUE>)
		(<VERB? RUB> <TELL "Ruth tritt zurück, bevor deine Hand ihren Ärmel erreicht. „Ich bin ziemlich ruhig, danke." CR> <RTRUE>)>>
<ROUTINE LB-EDITH-F ()
	<COND (<LB-MANNERS ,LB-EDITH> <RTRUE>)
		(<VERB? EXAMINE>
		<COND (<EQUAL? ,LB-TEA-SCENE 3>
			<TELL "Beide Hände von Edith liegen offen auf dem Tisch, der leere Stuhl ist ausgezogen." CR>)
			(T <TELL "Edith Shaw wäscht sich die Hände, indem sie sie aneinander reibt, ohne Wasser." CR>)>
		<TELL "Ihre medizinische Tasche ist in Reichweite. Fragen Sie nach der Tasche, der Sendung, Vane oder dem Tee." CR>
		<COND (,LB-EDITH-CLEARED <TELL "Jetzt, da die Patientin benannt ist, hat sie die schlichte Ungeduld eines Arztes von nützlicher Arbeit ferngehalten." CR>)> <RTRUE>)
		(<VERB? TELL>
			<COND (<EQUAL? ,PRSI ,DETAIL-CUPS ,LB-BLUE-CUP> <LB-EDITH-TEA-TOPIC>)
				(<EQUAL? ,PRSI ,LB-BAG ,LB-DRESSING>
				<COND (,LB-EDITH-CLEARED <TELL "\"Ruths Hand geschnitten, von 9:16 bis 9:21. Sie war während der gesamten Berufung neben mir, bis sie Vane holte. Wir hatten beide Angst, er würde sie entlassen, weil er das Glas zerbrochen hatte. Ein herrlicher Standard für einen Arbeitgeber.\"" CR>)
					(T <TELL "\"Das Blut in meiner Tasche gehört einem Patienten. Sie können es inspizieren. Ich werde die medizinische Privatsphäre nicht weniger misstrauisch aussehen lassen, nur um Ihnen zu entsprechen.\"" CR>)>)
				(<EQUAL? ,PRSI ,LB-BROADCAST> <TELL "\"Ich hörte den Appell aus der Küche. Ruth kam um 9:16 Uhr, bevor es begann, und blieb bis 9:21 Uhr. Eine Stimme durch eine Wand ist keine medizinische Beobachtung ihres Besitzers.\"" CR>)
				(<EQUAL? ,PRSI ,LB-VANE> <TELL "\"Er drohte, meine Behandlung von Gewerkschaftsmännern, die nicht bezahlen konnten, zu entlarven. Es war nichts Ungesetzliches, sie zu behandeln; er brauchte nur ihre nächsten Arbeitgeber zu wissen. Er lebte, als Ruth ihn um 9:16 verließ. Die Uhr ist für die Wunde irrelevant.\"" CR>)
				(T <TELL "\"Fragen Sie nach der medizinischen Tasche, der Sendung oder Vane. Sie können die Tasche untersuchen. Ich würde eine Tatsache einer Unterstellung vorziehen.\"" CR>)> <RTRUE>)
		(<AND <VERB? SHOW GIVE> <EQUAL? ,PRSO ,LB-BLUE-CUP> <EQUAL? ,PRSI ,LB-EDITH>>
		 <LB-EDITH-CUP>)
		(<VERB? SHOW GIVE> <LB-SHOW>)
		(<VERB? ACCUSE> <LB-ACCUSE>)
		(<VERB? LISTEN> <TELL "Sie atmet langsam und absichtlich, so wie sie es einem verängstigten Patienten sagen würde." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Edith schaut auf deine Hand, bis du sie zurücknimmst. \"Wenn jemandes Puls nehmen will, kann ich es selbst schaffen.\"" CR> <RTRUE>)>>
<ROUTINE LB-TOMAS-F ()
	<COND (<LB-MANNERS ,LB-TOMAS> <RTRUE>)
		(<VERB? EXAMINE>
		<TELL "Tomas Vale hält seine Hände flach, als ob sie sonst ein Geständnis übermitteln könnten. Fragen Sie nach dem Empfang, der Sendung oder Vane." CR>
		<COND (,LB-TOMAS-CLEARED <TELL "Er hat aufgehört, die ausgehende Seite der Quittung zu verbergen, es ist eine kleine, vernünftige Revolution." CR>)> <RTRUE>)
		(<VERB? TELL>
			<COND (<EQUAL? ,PRSI ,LB-RECEIPT>
				<COND (,LB-TOMAS-CLEARED <TELL "„Der Buchmacher weiß es. Sie wissen es. Vane wusste es. Seltsamerweise ist die dritte nicht mehr die schlimmste davon. Ich werde die Insel verlassen, weil ich einem gewöhnlichen Tier eine gewöhnliche Summe schulde." CR>)
					(T <TELL "„Das Festland kann meine Zeiten überprüfen. Bitte lesen Sie selbst die Quittung. Ich würde lieber des Mordes verdächtigt werden, als die Nachricht auf der anderen Seite zu diskutieren.“ Er hält inne. „Das kam schlecht ans Licht.“" CR>)>)
				(<EQUAL? ,PRSI ,LB-BROADCAST> <TELL "„Ich hörte Ada von 9:17. Ich beantwortete Herausforderungsgruppen auf diesem Telegraphen von 9:16 bis 9:22. Eine Aufzeichnung kann nicht wissen, welche Zahlen das Festland als nächstes wählen wird." CR>)
				(<EQUAL? ,PRSI ,LB-RELIEF-TOPIC> <LB-TOMAS-RELIEF>)
				(<EQUAL? ,PRSI ,LB-VANE> <TELL "\"Er kaufte meine Spielschulden. Dann belastete er mich jeden Zahltag für den Gefallen. Ich wollte gehen und nicht ein Mörder werden, der ständig hier wohnt.\"" CR>)
				(T <TELL "\"Fragen Sie nach dem Empfang, der Sendung oder Vane. Ich habe kein Talent, unschuldig auszusehen. Der Telegraph ist besser darin.\"" CR>)> <RTRUE>)
		(<VERB? SHOW GIVE> <LB-SHOW>)
		(<VERB? ACCUSE> <LB-ACCUSE>)
		(<VERB? LISTEN> <TELL "Unter dem Klick des Sounders zählt er sanft zu sich selbst, die Art und Weise, wie Operator Codegruppen zählen." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Tomas schleicht, als ob du einen Draht berührt hättest. \"Entschuldigung. Nerven.\"" CR> <RTRUE>)>>
<ROUTINE LB-ADA-F ()
	<COND (<LB-MANNERS ,LB-ADA> <RTRUE>)
		(<VERB? EXAMINE>
		<TELL "Ada Mercer blickt auf den Raum zwischen ihren Händen. Sie spricht präzise; ihr Atem ist weniger ruhig. Frag sie nach den Stiefeln, der Sendung, Vane oder dem Dienstplan." CR>
		<COND (,LB-TRACE <TELL "Wenn Sie die Fersenreparatur erwähnen, zieht sie ihre nackten Füße unter den Stuhl." CR>)
			(,LB-MOTIVE <TELL "Sie spricht nicht mehr vom Besitzer, nur von Vane." CR>)> <RTRUE>)
		(<VERB? TELL>
			<COND (<EQUAL? ,PRSI ,LB-BOOTS ,LB-ROSTER>
				<COND (,LB-TRACE <TELL "\"Ich hätte sie verbrennen sollen.\" Ada fängt die Worte zu spät. \"Weil sie abgenutzt sind. Du kannst die Version entfernen, die du bevorzugst.\"" CR>)
					(T <TELL "\"Ich habe die Ferse selbst repariert. Ich inspiziere jeden Abend die Kabelpassage; es ist meine Route auf dem Dienstplan. Nehmen Sie die Stiefel, wenn Sie müssen. Ich habe genug vom Stehen.\"" CR>)>)
				(<EQUAL? ,PRSI ,LB-DISC> <LB-ADA-EXHIBIT ,LB-DISC>)
				(<EQUAL? ,PRSI ,LB-WEIGHT> <LB-ADA-EXHIBIT ,LB-WEIGHT>)
				(<EQUAL? ,PRSI ,LB-BROADCAST>
					<COND (,LB-PROVENANCE <LB-ADA-EXHIBIT ,LB-DISC>)
						(T <TELL "\"Jeder hörte mich sprechen. Fragen Sie Ruth. Das Aufnahmegerät existiert für Notfälle; eine Insel ist eine Reihe von Notfällen mit Wasser zwischen ihnen.\"" CR>)>)
				(<EQUAL? ,PRSI ,LB-STAIN>
					<COND (,LB-TRACE <LB-ADA-EXHIBIT ,LB-BOOTS>)
						(T <TELL "\"Es ist eine Dienststelle. Sie müssen eine Spur von Routinearbeit von etwas unterscheiden, das heute Abend passiert ist.\"" CR>)>)
				(<EQUAL? ,PRSI ,LB-VANE ,LB-LEDGER>
					<COND (,LB-MOTIVE <TELL "\"Mein Vater dachte, die Aktien würden mich nach seinem Tod sicher hier halten. Stattdessen haben sie uns beide bezahlt. Ich wollte, dass der Beweis länger lebt als Vanes Besitz.\"" CR>)
						(T <TELL "\"Die Konten sind im Archiv. Wenn Sie diese Station verstehen wollen, lesen Sie sie. Die Leute sind lauter als Zahlen und im Allgemeinen weniger genau.\"" CR>)>)
				(T <TELL "\"Fragen Sie nach meinen Stiefeln, dem Dienstplan, der Sendung oder Vane. Bitte stellen Sie eine Frage, deren Antwort Sie hören wollen.\"" CR>)> <RTRUE>)
		(<VERB? SHOW GIVE> <LB-SHOW>)
		(<VERB? ACCUSE> <LB-ACCUSE>)
		(<VERB? LISTEN> <TELL "Ihr atmen ist schnell und flach, obwohl ihre stimme, wenn sie spricht, perfekt eben bleibt." CR> <RTRUE>)
		(<VERB? RUB> <TELL "Ada bewegt sich nicht weg. Sie wartet einfach, bis du deine Hand zurücknimmst." CR> <RTRUE>)>>

<ROUTINE LB-MANNERS (WHO)
	<COND (<OR <VERB? ATTACK MUNG KICK STRIKE> <AND <VERB? THROW> <EQUAL? ,PRSI .WHO>>>
		<TELL "Heute Abend wurde bereits ein Schlag gegen Saint Bride geschlagen, und Sie sind gekommen, um darüber Rechenschaft abzulegen, nicht um einen weiteren hinzuzufügen, und " D .WHO " weiß es." CR>)
		(<VERB? HELLO> <TELL D .WHO " Antwortet mit einem kurzen Nicken. Niemand in der Station hat heute Abend viel Nutzen für Annehmlichkeiten." CR>)
		(<VERB? KISS> <TELL "Kaum der Moment und kaum das Verhalten eines Versicherungsdetektivs." CR>)
		(<VERB? TAKE PUSH MOVE> <TELL D .WHO " ist ein Zeuge, kein Ausstellungsstück. Man lässt jeden genau dort, wo er ist." CR>)
		(<VERB? FOLLOW> <TELL "Niemand geht heute Abend irgendwo hin. Der Sturm hat dafür gesorgt." CR>)
		(T <RFALSE>)>>

<ROUTINE LB-SHOW ()
	<COND (<NOT <AND <HELD? ,PRSO> <ACCESSIBLE? ,PRSO> <ACCESSIBLE? ,PRSI>>>
		<TELL "Nimm zuerst die Ausstellung in die Hand; ein Zeuge antwortet auf das, was ihnen entgegengehalten wird." CR>)
		(<AND <EQUAL? ,PRSI ,LB-ADA> <OR <EQUAL? ,PRSO ,LB-DISC ,LB-BOOTS> <EQUAL? ,PRSO ,LB-WEIGHT>>>
			<LB-ADA-EXHIBIT ,PRSO>)
		(<AND <EQUAL? ,PRSO ,LB-DISC> <EQUAL? ,PRSI ,LB-RUTH>>
		<COND (<NOT ,LB-SOUND> <TELL "\"Es ist eine Scheibe\", sagt Ruth. \"Wir haben Dutzende. Hören Sie es zuerst; sagen Sie mir, ob es die ist, die Sie heute Abend gehört haben.\"" CR>)
			(T <COND (<NOT ,LB-RUTH-CLEARED> <SCORE-UPD 5>)> <SETG LB-RUTH-CLEARED T> <TELL "Ruth legt ihren Daumennagel knapp vor die Zeitmarkierung und ahmt das zweimalige trockene Husten der Möwe nach. „Die Probe. Um 8:40 Uhr war ich im Schneideraum. Ada nahm alle sechs Minuten auf. Sie sagte mir, ich solle heute Abend die Mikrofonheizung anlassen, und ich dachte, das bedeute, sie wäre live auf Sendung.“ Sie nimmt die Hand von der Platte. „Um 9:16 Uhr kam ich in die Küche, schnitt mich an einem Glas und blieb bis 9:21 Uhr bei Edith. Ada brauchte mich nicht zum Lügen. Sie brauchte nur, dass ich es falsch verstand.“|Der kleine Glasschnitt ist noch sichtbar. Du kannst sowohl die Aussage zur Aufnahme als auch die medizinische Aussage prüfen." CR>)>)
		(<AND <EQUAL? ,PRSO ,LB-DRESSING> <EQUAL? ,PRSI ,LB-EDITH>>
		<COND (<NOT ,LB-DRESSING-SEEN> <TELL "Edith schaut auf deine Hände. Sie kann nicht erkennen, was sie nicht untersucht hat." CR>)
			(T <COND (<NOT ,LB-EDITH-CLEARED> <SCORE-UPD 5>)> <SETG LB-EDITH-CLEARED T> <TELL "„Ruth Bell. Drei Glassplitter, hier, hier und hier.“ Edith zeigt darauf, ohne sie zu berühren. „Sie kam um 9:16 Uhr herein; ich datierte den Verband auf 9:17 Uhr, während der Aufruf begann. Bis 9:21 Uhr saß sie bei mir. Wir können für den ganzen Zeitraum füreinander einstehen. Ich habe den Namen einer Patientin verschwiegen, nicht Vanes Tod.“|Der passende kleine Schnitt an Ruths Hand erklärt das Blut. Er passt nicht zur stumpfen Kopfwunde." CR>)>)
		(<AND <EQUAL? ,PRSO ,LB-RECEIPT> <EQUAL? ,PRSI ,LB-TOMAS>>
		<COND (<NOT ,LB-RECEIPT-SEEN> <TELL "Tomas schaut auf die Quittung. Ohne die Briefmarken zu lesen, kann man nicht sagen, was sie beweist." CR>)
			(T <COND (<NOT ,LB-TOMAS-CLEARED> <SCORE-UPD 5>)> <SETG LB-TOMAS-CLEARED T> <TELL "Tomas dreht den Beleg um. „Ein Buchmacher. Siebenundvierzig Pfund. Vane wollte es meiner Mutter erzählen; vielleicht findest du das lustig, wenn du sie nicht kennst.“|Die unvorhersehbaren Prüfgruppen vom Festland verlangten von 9:16 bis 9:22 Uhr jede Minute seine Hand am Telegrafenschlüssel. Für den Weg ins Büro bleibt keine Zeit. Er hat eine Schuld verborgen, keinen Aufbruch." CR>)>)
		(<AND <EQUAL? ,PRSO ,LB-LEDGER> <EQUAL? ,PRSI ,LB-ADA>>
		<COND (<NOT ,LB-LEDGER-SEEN> <TELL "Ada wartet. Sie haben nicht gelesen, was Sie von ihr verlangen zu antworten." CR>)
			(T <COND (<NOT ,LB-MOTIVE> <SCORE-UPD 5>)> <SETG LB-MOTIVE T> <TELL "Ada berührt den Namen ihres Vaters. „Er versprach uns Anteile statt Lohn. Dann verkaufte er den Sender, als hätte keiner von uns dafür bezahlt. Morgen wollte er die Konten verbrennen. Das sagte er mir um Viertel nach neun.“|Ihr Zorn ist unübersehbar; er allein beweist keinen Mord. Doch das Lohnbuch erklärt, warum eine vorbereitete Aufnahme mehr als eine Absicherung gegen ein ausgefallenes Mikrofon werden konnte. „Lass nicht zu, dass sie ihn einen großzügigen Mann nennen“, sagt sie." CR>)>)
		(T <TELL "Diese Ausstellung löst den Widerspruch dieses Zeugen nicht auf. Jeder Überlebende hat etwas Bestimmtes zu erklären." CR>)>
	<RTRUE>>

<ROUTINE LB-NEXT ()
	<COND (<NOT ,LB-CLOCK> <TELL "Die Bürouhr kann einen Stromfehler datieren. Bringen Sie das Spannungsdiagramm des Generatorraums dazu und vergleichen Sie sie." CR>)
		(<NOT ,LB-SOUND> <TELL "Testen Sie die Stimme, öffnen Sie die Archivhülse, bringen Sie die Disc und den Werkstattstift in den Kontrollraum, passen Sie den Stift an, stecken Sie die Disc in das Grammophon und spielen Sie es ab." CR>)
		(<NOT ,LB-PROVENANCE> <TELL "Authentifizieren Sie die gehörte Aufzeichnung: Nehmen Sie die Disc in das Schneidregister und vergleichen Sie sie." CR>)
		(<NOT ,LB-ROUTE> <TELL "Testen Sie die Serviceroute. Verwenden Sie den Werkstattschlüssel auf der Büroluke und gehen Sie dann durch, um zu überprüfen, wohin die Passage führt." CR>)
		(<NOT ,LB-WEAPON> <TELL "Untersuchen Sie den Scheibenschneider und nehmen Sie sein loses Gegengewicht zum Körper, vergleichen Sie den Messingrand mit der Wunde." CR>)
		(<NOT ,LB-TRACE> <TELL "Untersuchen Sie den Durchgangsfleck. Bringen Sie Adas Stiefel dorthin und vergleichen Sie ihre Fersenreparatur mit dem Aufdruck." CR>)
		(<NOT ,LB-RUTH-CLEARED> <TELL "Zeigen Sie Ruth die gehörte Scheibe. Testen Sie ihre Interpretation der roten Lampe des Mikrofons." CR>)
		(<NOT ,LB-EDITH-CLEARED> <TELL "Öffne Ediths medizinische Tasche, untersuche ihr Dressing und zeige sie ihr." CR>)
		(<NOT ,LB-TOMAS-CLEARED> <TELL "Lesen Sie den Telegraphenbeleg und zeigen Sie ihn Tomas. Ein entfernter Zeuge kann ein lokales Alibi überprüfen." CR>)
		(<NOT ,LB-MOTIVE> <TELL "Lesen Sie das Archiv-Lohnbuch und zeigen Sie es Ada. Ihre Antwort gehört zu dem Fall, obwohl ein Motiv allein es nie tut." CR>)
		(T <TELL "Die Beweise sind ausreichend. Rekonstruieren Sie das Fallbuch, dann konfrontieren Sie einen Verdächtigen persönlich. Eine falsche Anschuldigung wird die Untersuchung nicht abschließen." CR> <RFALSE>)>
	<RTRUE>>
<ROUTINE LB-COMPLETE? ()
	<AND ,LB-CLOCK ,LB-SOUND ,LB-PROVENANCE ,LB-ROUTE ,LB-WEAPON ,LB-TRACE
		,LB-RUTH-CLEARED ,LB-EDITH-CLEARED ,LB-TOMAS-CLEARED ,LB-MOTIVE>>
<ROUTINE LB-RECONSTRUCT ()
	<COND (<NOT <LB-COMPLETE?>>
		<TELL "Es gibt immer noch eine Lücke in der Rekonstruktion. Das Fallbuch zeichnet etablierte Beobachtungen auf; eine unbeantwortete Messung oder ein ungetesteter Zeuge kann nicht zu einer Tatsache werden, indem er ordentlich geschrieben wird. Der optionale Hinweis des Fallbuchs gibt eine explizite Anleitung, wenn Sie es wollen." CR>)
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
			<COND (<NOT ,LB-RECONSTRUCTED> <TELL "Ada wartet. Eine Theorie braucht eine rekonstruierte Sequenz, keine Ansammlung von Verdächtigungen. Konsultieren Sie Ihr Fallbuch und rekonstruieren Sie es, bevor Sie diese Anklage erheben." CR>)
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
		<COND (<FSET? ,LB-HATCH ,OPENBIT> <TELL "Warme Luft steigt durch die offene Wartungsluke auf.">)
			(T <TELL "Die Wartungsluke ist zugeschraubt.">)>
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


<ROUTINE SUGGEST-ACTIONS () <LX-ANNEX-CHOICES>>

;"Isolated return-line demonstration. None of this writes case evidence."
<GLOBAL LB-RETURN-COUPLED <>>
<GLOBAL LB-RETURN-PENDING <>>
<GLOBAL LB-RETURN-MARK 0>
<GLOBAL LB-RETURN-OPEN-SEEN <>>
<GLOBAL LB-RETURN-CLOSED-SEEN <>>

<ROUTINE LB-JOB-BOARD-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "Pike's Bleistift-Job: BEWEISE ZURÜCKZÜHLEN MIT KÜHLEN OBEN UND SCHUTZ. Kurbelglocke sollte in beide Richtungen schlagen. Akzeptiere niemals einen sauberen Ring ohne seine passende Markierung. Keine Verbindung zur Antenne." CR>
        <RTRUE>)>>

<ROUTINE LB-PIKE-F ()
 <COND (<LB-MANNERS ,LB-PIKE> <RTRUE>)
       (<VERB? EXAMINE>
        <TELL "Pike zieht ein Stück Papier durch die Kontakte, bis der graue Streifen aufhört. Sie schaut sich das Papier an, nicht Sie. Sie könnte Ihnen von der Federkurbel oder der Sendung erzählen." CR>
        <RTRUE>)
       (<VERB? TELL>
        <COND (<EQUAL? ,PRSI ,LB-PROVING-CRANK>
               <COND (<AND ,LB-RETURN-OPEN-SEEN ,LB-RETURN-CLOSED-SEEN>
                      <TELL "Hecht schließt den Deckel ihrer Öldose. „Zwei Markierungen, wenn sie geschlossen ist. Eine, wenn sie geöffnet ist. Die erste war nur, dass unsere eigene Glocke laut war. Schreibe den Unterschied auf, bevor jemand sie zu einer Stimme befördert." CR>)
                     (T <TELL "Hecht rollt einen fettigen Faden von der Spindel. „Wind die Kurbel. Es ist Zeit, nebenan zu gehen, bevor sie herunterläuft. Lassen Sie den Ausschnitt zuerst offen. Ich möchte wissen, was am anderen Ende mit nichts verbunden ist." CR>)>)
              (<EQUAL? ,PRSI ,LB-BROADCAST>
               <TELL "Pike hält einen Kontakt bis zum Licht. „Ich habe den Aufruf genauso gehört wie Sie. Von der Landung, klar wie eine Kirchenglocke. Wenn Sie jemanden wollen, der sie gesehen hat, setzen Sie nicht meinen Namen darunter." CR>)
              (T <TELL "\"Die Kurbel? Die Sendung?\" Pike wischt sich die Finger an der Unterseite der Bank. \"Fahren Sie weiter. Ich habe zwei Hände, eine kann weiterarbeiten.\"" CR>)>
        <RTRUE>)
       (<VERB? ACCUSE>
        <TELL "Pike stellt den Kontakt her. „Wenn Sie eine Zeit und einen Ort haben, beginnen Sie mit diesen. Sie haben nichts, was sie in die Nähe des Büros bringt; die Untersuchung bleibt offen." CR>
        <RTRUE>)
       (<VERB? LISTEN>
        <COND (,LB-RETURN-PENDING
               <TELL "\"Zähle es nicht in deinem Kopf\", sagt Pike. Sie beugt ihr Ohr in Richtung der sich verlangsamenden Feder. \"Unsere Uhren sind nicht in diesem Kreislauf.\"" CR>)
              (T <TELL "Pike zählt die Kontakte, während sie sie reinigt und immer um zwei anhält." CR>)>
        <RTRUE>)>>

<ROUTINE LB-PROVING-CRANK-F ()
 <COND (<VERB? EXAMINE>
        <COND (,LB-RETURN-PENDING <TELL "Der Frühling läuft ab, er hat die Prüfung noch nicht bestanden." CR>)
              (T <TELL "Die Uhrfeder lässt Zeit, um den Empfänger zu erreichen, nachdem Sie ihn aufgezogen haben. Seine Welle trifft auch mechanisch auf die lokale Glocke, ohne Draht überhaupt." CR>)>
        <RTRUE>)
       (<VERB? SPIN WIND PUSH MOVE>
        <COND (,LB-RETURN-PENDING
               <TELL "Der Fang fällt bereits. Wenn er wieder aufgezogen wird, wird er nicht früher ankommen." CR>)
              (T <SETG LB-RETURN-PENDING T>
                 <TELL "Du ziehst den Frühling auf und spürst, wie die Ratsche greift. Pike reißt den Faden von den Zähnen. \"Fahren Sie weiter, dann klingeln Sie zuerst. Es ist der andere, für den wir bezahlen.\"" CR>
                 <ENABLE <QUEUE I-LB-RETURN-STRIKE 4>>)>
        <RTRUE>)>>

<ROUTINE LB-RETURN-CUTOUT-F ()
 <COND (<VERB? EXAMINE>
        <COND (,LB-RETURN-COUPLED <TELL "Der Hebel ist geschlossen und überbrückt die Kontakte. Der Empfänger kann nun einen Impuls annehmen, aber nichts kann die Antenne erreichen." CR>)
              (T <TELL "Der angehobene Hebel hinterlässt eine Lücke zwischen den Kontakten, die lokale Glocke schlägt immer noch, aber der Rückleitungsdraht kann keinen Impuls tragen." CR>)>
        <RTRUE>)
       (<VERB? CLOSE PUSH>
        <COND (,LB-RETURN-COUPLED <TELL "Der Hebel ist bereits geschlossen." CR>)
              (T <SETG LB-RETURN-COUPLED T> <TELL "Man schließt den Hebel. Beide Kupferenden berühren jetzt die gleiche Klinge." CR>)>
        <RTRUE>)
       (<VERB? OPEN MOVE RAISE>
        <COND (,LB-RETURN-COUPLED
               <SETG LB-RETURN-COUPLED <>>
               <TELL "Man hebt die Klinge frei. Die lokale Glocke ist immer noch an die Feder gebunden; der Rückseil ist es nicht." CR>)
              (T <TELL "Der Hebel ist bereits geöffnet." CR>)>
        <RTRUE>)>>

<ROUTINE LB-PROOF-BELLS-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Eine Stange aus der Feder erreicht die CRANK-Glocke durch die Wand. Die RETURN-Glocke hat keine Stange; ein Elektromagnet trägt seinen kleinen Hammer." CR>
        <RTRUE>)
       (<VERB? LISTEN> <LB-PROOF-LISTEN>)
       (<VERB? KNOCK>
        <TELL "Ein Fingernagel verleiht dem Messing eine hohe Zecke. Es klingt überraschend offiziell; es ist immer noch nur dein Fingernagel." CR>
        <RTRUE>)>>

<ROUTINE LB-PROOF-LISTEN ()
 <COND (,LB-RETURN-PENDING <TELL "Die Hämmer sind noch nicht gefallen. Warten Sie hier; sie sind nah genug, um nach dem Ohr auseinander zu unterscheiden." CR>)
       (T <TELL "Die Glocken sind still. Der Papierstreifen kann Ihnen sagen, was passiert ist, während Sie weg waren." CR>)>
 <RTRUE>>

<ROUTINE LB-PROOF-STRIP-F ()
 <COND (<VERB? EXAMINE READ>
        <COND (<EQUAL? ,LB-RETURN-MARK 0>
               <TELL "Das Papier ist leer. Jeder Hammer stempelt seine Spur, wenn er fällt, auch wenn niemand hier ist, um zuzuhören." CR>)
              (<EQUAL? ,LB-RETURN-MARK 1>
               <SETG LB-RETURN-OPEN-SEEN T>
               <TELL "Die letzte Reihe hat einen Punkt unter CRANK. Die RETURN-Spur ist unberührt. Etwas klingelte in Ordnung; nichts kam zurück in den Draht." CR>)
              (T <SETG LB-RETURN-CLOSED-SEEN T>
                 <TELL "Die letzte Reihe hat zwei Punkte, einen unter CRANK und einen unter RETURN. Der zweite Hammer antwortete auf einen Puls; der erste wäre ohne einen gefallen." CR>)>
        <RTRUE>)>>

<ROUTINE I-LB-RETURN-STRIKE ()
 <SETG LB-RETURN-PENDING <>>
 <SETG LB-RETURN-MARK <COND (,LB-RETURN-COUPLED 2) (T 1)>>
 <COND (<HERE? LB-RECEIVER-HOOD>
        <TELL CR "Die linke Glocke gibt eine harte Note. ">
        <COND (,LB-RETURN-COUPLED
               <TELL "Eine zweite, dünnere Note kommt von rechts. Etwas hat durch den Draht geantwortet." CR>)
              (T <TELL "Sie warten auf die rechte Glocke. Ihr Hammer hebt sich nie." CR>)>
        <RTRUE>)
       (<HERE? LB-RETURN-BENCH>
        <TELL CR "Hecht fängt die Kurbel, als die Feder loslässt. „Frag mich nicht, welche Glocke. Frag den Streifen. Die Filz-Trennwand gibt nichts zurück, worauf du schwören könntest." CR>
        <RTRUE>)>
 <RFALSE>>

;"Roof watch: a direct sight, an apparent second light, and a reversible check.
  These observations belong to the roof and never enter the murder casebook."

<GLOBAL LB-LOW-WET-SEEN <>>
<GLOBAL LB-LOW-DRY-SEEN <>>
<GLOBAL LB-WATCH-ENTERED <>>

<ROUTINE LB-LOW-SLOT-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE LOOK-UNDER>
        <COND (<NOT <FSET? ,LB-ROOF-HOOD ,OPENBIT>>
               <TELL "Kein gelbes Licht erreicht den Schlitz, noch tickt etwas leise auf dem Dach: Es ist Regen, der Teer trifft." CR>)
              (<FSET? ,LB-SCUPPER ,OPENBIT>
               <SETG LB-LOW-DRY-SEEN T>
               <TELL "Ein gelbes Licht bleibt am Ende des Schlitzes stabil, darunter folgt Regen auf separaten dunklen Spuren zum offenen Speichel; keiner macht ein zweites Licht." CR>)
              (T <SETG LB-LOW-WET-SEEN T>
                 <TELL "Zwei gelbe Lichter liegen übereinander. Das obere ist stabil. Wenn ein Regentropfen unten landet, bricht das untere in Stücke und kommt zurück." CR>)>)
       (<VERB? TOUCH RUB>
        <TELL "Das Messing ist glänzend, wo Generationen von Wächtern eine Hand ausstrecken, um sich zu beruhigen." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-SCUPPER-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE SEARCH>
        <COND (<FSET? ,LB-SCUPPER ,OPENBIT>
               <TELL "Der angehobene Pfropfen legt eine Reihe von Ziegeln frei. Regen geht durch die Lücken schnell genug, dass er keine flache Oberfläche bilden kann." CR>)
              (T <TELL "Ein schwarzer Pool liegt hinter dem sitzenden Stecker. Die Felge des Rades ist im Uhrzeigersinn geöffnet. Es ist nicht viel von einem Abfluss mit dem Stecker nach unten." CR>)>)
       (<VERB? SPIN OPEN PUSH>
        <COND (<FSET? ,LB-SCUPPER ,OPENBIT> <TELL "Der Stecker ist schon auf. Regen geht weiter durch." CR>)
              (T <FSET ,LB-SCUPPER ,OPENBIT>
                 <TELL "Sie drehen das Rad. Der Stopfen steigt. Eine Kiefernnadel knickt, während sie durchgeht. Das Becken schwindet zu kleinen Strömen zwischen den Ziegeln." CR>)>)
       (<VERB? CLOSE MOVE>
        <COND (<FSET? ,LB-SCUPPER ,OPENBIT>
               <FCLEAR ,LB-SCUPPER ,OPENBIT>
               <TELL "Sie setzen den Stopfen. Wasser von zwei Dächern schließt sich dahinter an; eine einzelne flache Haut kehrt zum Boden des Tals zurück." CR>)
              (T <TELL "Der Stecker sitzt bereits." CR>)>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-HIGH-FRAME-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (<FSET? ,LB-ROOF-HOOD ,OPENBIT>
               <TELL "Aus diesem Blickwinkel ist die eine Lampe deutlich sichtbar. Ihre Flamme ist still. Sie können auch den Talboden sehen, aber keine zweite Leuchte steht dort." CR>)
              (T <TELL "Eine Lampe ist von oben deutlich sichtbar, die Schieferhaube schneidet das Licht nach außen; eine helle Haarlinie zeigt noch, wo sich ihre Seiten anschließen." CR>)>)
       (<VERB? MOVE RUB>
        <TELL "Du spürst die Köpfe von drei Schrauben im Eisen. Es gibt nur einen Winkel, den dir dieser Rahmen geben kann." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-ROOF-HOOD-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
        <COND (<FSET? ,LB-ROOF-HOOD ,OPENBIT>
               <TELL "Die Haube wird angehoben. Das Licht einer Lampe fällt geradewegs durch das Tal und hinunter auf das, was ihren Boden bedeckt." CR>)
              (T <TELL "Die Haube ist unten. Die warme Naht darunter sagt, dass die Lampe selbst noch brennt." CR>)>)
       (<VERB? OPEN MOVE RAISE>
        <COND (<FSET? ,LB-ROOF-HOOD ,OPENBIT> <TELL "Die Haube ist bereits angehoben." CR>)
              (T <FSET ,LB-ROOF-HOOD ,OPENBIT> <TELL "Du hebst die Haube an; das Licht erreicht die weit entfernte Wand wieder." CR>)>)
       (<VERB? CLOSE PUSH>
        <COND (<FSET? ,LB-ROOF-HOOD ,OPENBIT>
               <FCLEAR ,LB-ROOF-HOOD ,OPENBIT>
               <TELL "Schiefer trifft auf Schiefer. Die Lampe wärmt immer noch das Innere der Haube, aber das Tal wird dunkel." CR>)
              (T <TELL "Die Haube ist schon unten." CR>)>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-BEAM-GAUGE-F ()
 <COND (<VERB? EXAMINE READ>
        <COND (<FSET? ,LB-ROOF-HOOD ,OPENBIT>
               <TELL "Auf der Kreide liegt ein gleichbleibendes gelbes Quadrat; die Öffnung ist an der Wand befestigt; eine vorbeigehende Reflexion würde diese scharfe Kante nicht machen." CR>)
              (T <TELL "Die Kreide hat die Farbe eines alten Knochens. Kein Quadrat fällt hier, während die Lampe vermummt ist." CR>)>)
       (<VERB? TOUCH RUB>
        <TELL "Kreide kommt an deiner Fingerspitze weg. Es reibt leicht heraus; das Licht ist keine Markierung, die jemand gezeichnet hat." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-WATCH-SHEET-F ()
 <COND (<VERB? EXAMINE READ>
        <COND (,LB-WATCH-ENTERED
               <TELL "LIGHTS COUNTED (Nassdach): 2. LAMPS CONFIRMED: 1. Die 2 ist klein geschrieben, aber Mabel hat sie nicht ausgerieben." CR>)
              (T <TELL "Die gedruckten Kästen unterscheiden LIGHTS COUNTED von LAMPS CONFIRMED. Mabels Bleistift stoppt zwischen ihnen. Sie könnten den niedrigen Schlitz oder den hohen Rahmen überprüfen, ohne irgendeine Box in ihrem Namen zu füllen." CR>)>
        <RTRUE>)>>

<ROUTINE LB-FEN-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Mabel ringt den Handschuh in die Richtung, in der sich die Finger biegen. Sie könnte die Lampen oder das Uhrenblatt erklären." CR>
        <RTRUE>)
       (<VERB? TELL>
        <COND (<EQUAL? ,PRSI ,LB-MARKER-TOPIC>
               <COND (,LB-WATCH-ENTERED
                      <TELL "Mabel legt einen sauberen Handschuh über den Bleistift, damit er nicht rollt. „Ich habe die erste Nummer drinnen gelassen. Niemand lernt viel von einem perfekten Blatt." CR>)
                     (<AND ,LB-LOW-WET-SEEN ,LB-LOW-DRY-SEEN>
                      <SETG LB-WATCH-ENTERED T>
                      <TELL "Mabel legt den nassen Handschuh über die Schwelle und schreibt in zwei separate Boxen. „Zwei Lichter, eine passend. Mein Relief sollte nicht raten müssen, was ich meinte." CR>)
                     (T <TELL "Mabel schüttelt eine Regenperle von ihrem kleinen Finger. „Von Low Sight habe ich zwei gezählt. High Sight soll mir sagen, wie viele an etwas angeschraubt sind. Probieren Sie es selbst aus, bevor ich eine Zahl schreibe, wo die andere hingeht." CR>)>)
              (<EQUAL? ,PRSI ,LB-WATCH-SHEET>
               <TELL "„Die gedruckten Boxen sind der gute Teil“, sagt Mabel. Sie legt den Finger auf die erste. „Mein Vorgänger benutzte die gleiche Box für eine Lampe und für jeden Glanz, der wie eine aussah.“" CR>)
              (T <TELL "\"Das Blatt oder die Lampen?\" Sie arbeitet ein Miniaturbild in eine Naht. \"Wenn es um das Büro geht, war ich nicht alle unter dem Dach Schicht.\"" CR>)>
        <RTRUE>)
       (<VERB? ACCUSE>
        <TELL "Mabel lässt den Bleistift flach auf der Schwelle stehen. „Welche dieser Stufen bringt mich ins Büro? Sie haben keine. Die Untersuchung bleibt offen." CR>
        <RTRUE>)
       (T <LB-MANNERS ,LB-FEN>)>>

<ROUTINE LB-WATCH-RECESS-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,LB-WATCH-ENTERED
               <TELL "Mabel Fen hat einen nassen Handschuh über die Schwelle gelegt. Ihr Uhrenblatt hat jetzt zwei sehr unterschiedliche Nummern in benachbarten Boxen.">)
              (T <TELL "Mabel Fen kneift Wasser von den Enden eines nassen Handschuhs. Sie hat eine Bleistiftlinie über ein Uhrenblatt gezogen, aber kurz vor der Box mit der Überschrift LAMPS angehalten.">)>
        <TELL " Low Sight liegt im Westen, Beam Gauge Walk im Osten und High Sight im Norden." CR>
        <RTRUE>)>>

;"Gear for the shore crew. Showing an object and handing it over are different acts."

<GLOBAL LB-COAT-BRUSHED <>>
<GLOBAL LB-COAT-MENDED <>>
<GLOBAL LB-COAT-PENDING <>>
<GLOBAL LB-COAT-ISSUED <>>

<ROUTINE LB-GEAR-ROSTER-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "NOLL, SHORE ROUND. Die Zeile für seinen Ersatzmantel ist leer. Jemand schrieb darunter in kleinen Buchstaben: NICHT DER RACK, DER MANN. Einen Mantel an das Gestell zu verleihen hat ihn nie trocken gehalten." CR>
        <RTRUE>)>>

<ROUTINE LB-COAT-PEG-F ()
 <COND (<VERB? EXAMINE>
        <COND (<IN? ,LB-OILSKIN ,LB-PEG-PORCH>
               <TELL "Der Stift hat eine tiefe Rinne, in der eine Schleife seit Jahren ruht. Hier haben Sie den Ersatz gefunden." CR>)
              (T <TELL "Der kleine Pflock ist kahl. Seine Rinne hält einen dunklen Halbmond Öl aus der hängenden Schleife des Mantels." CR>)>)
       (<VERB? RUB TOUCH>
        <TELL "Der Rillen ist glatt getragen. Ein Kind, das diesen Pflock einmal erreichen konnte, muss sehr stolz darauf gewesen sein." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-OILSKIN-F ()
 <COND (<VERB? EXAMINE>
        <COND (,LB-COAT-MENDED
               <TELL "Eine enge Reihe frischer Stiche läuft hinter dem Split; die alten weißen Initialen sitzen immer noch auf dem Patch draußen." CR>)
              (,LB-COAT-BRUSHED
               <TELL "Ohne Salz sieht man den Spalt nach einer abgenutzten Falte in der Manschette. Die weißen Initialen S.G. sind auf älterem Tuch, nicht im zerrissenen Teil." CR>)
              (T <TELL "Salz hat eine Spaltung in der gelben Manschette versteift. Ein darauf genähter Schrott trägt die Initialen S.G.; was auch immer zerrissen wird, ist unter der weißen Kruste." CR>)>)
       (<AND <VERB? USE-WITH> <EQUAL? ,PRSI ,LB-SALT-BRUSH>>
        <LB-BRUSH-COAT>)
       (<VERB? RUB TOUCH>
        <COND (,LB-COAT-MENDED <TELL "Die Unterseite der Reparatur liegt flach. Der alte Fleck ist draußen noch rau." CR>)
              (,LB-COAT-BRUSHED <TELL "Die kleinen gerissenen Kanten sind wieder weich." CR>)
              (T <TELL "Das Salz kratzt wie Glas. Eine weiche Bürste würde es lockern, ohne den Riss zu vergrößern." CR>)>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-SALT-BRUSH-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Krawatten um den Pinsel herum sind voller feiner weißer Körnung. Die Borsten sind viel weicher als das Salz, das sie herausziehen." CR>)
       (<AND <VERB? USE-ON> <EQUAL? ,PRSI ,LB-OILSKIN>>
        <LB-BRUSH-COAT>)
       (<VERB? RUB TOUCH>
        <TELL "Die Enden des Rosshaars beugen sich über deinen Daumen und springen wieder geradeaus." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-BRUSH-COAT ()
 <COND (<NOT <AND <HELD? ,LB-SALT-BRUSH> <ACCESSIBLE? ,LB-OILSKIN>>>
        <TELL "Halten Sie den Pinsel mit dem Mantel in Reichweite zuerst." CR>)
       (,LB-COAT-MENDED <TELL "Die Manschette ist sauber, und das Reiben an den neuen Stichen wird sie nicht verbessern." CR>)
       (,LB-COAT-BRUSHED <TELL "Es kommt kein Salz mehr ab." CR>)
       (T <SETG LB-COAT-BRUSHED T>
          <TELL "Salz kommt in kleinen weißen Fällen heraus. Man stoppt kurz vor dem alten Fleck. Das zerrissene Tuch darunter kann sich wieder biegen." CR>)>
 <RTRUE>>

<ROUTINE LB-SEAM-ROOM-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (<IN? ,LB-ELLEN ,LB-SEAM-ROOM>
               <TELL "Ellen Gill streckt eine gebogene Nadel zwischen ihren Zähnen, dann sieht sie sie entlang. Der Eichennahtblock ruht auf beiden Knien.">)
              (T <TELL "Ellens Hocker ist leer. Ein sauberer Faden hängt am Rand ihres Blocks.">)>
        <TELL " Die Oil Steps liegen im Westen, der Salt Store im Süden und die Issue Landing im Osten." CR>
        <RTRUE>)>>

<ROUTINE LB-SEAM-BLOCK-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Ein Ende der Eiche ist auf die Form eines Handgelenks abgerundet, an dem sich keine Messerspuren befinden." CR>)
       (<VERB? RUB TOUCH>
        <TELL "Sie könnten eine nasse Manschette über dieses Holz ziehen, ohne auch nur einen losen Faden zu fangen." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-ELLEN-F ()
 <COND (<VERB? EXAMINE>
        <COND (,LB-COAT-MENDED
               <TELL "Ellen hält das lose Ende ihres Fadens, wo sie ihn finden kann, ohne hinzuschauen." CR>)
              (,LB-COAT-PENDING
               <TELL "Ellen hat die Manschette flach auf ihrem Handgelenkblock. Sie folgt der inneren Falte und lässt den alten Fleck frei." CR>)
              (<HELD? ,LB-OILSKIN>
               <TELL "Ellen stoppt mit der Spitze der Nadel in ihrem Ärmel. Sie hat die gelbe Manschette in deiner Hand gesehen. \"Zeig mir, welche Seite gegangen ist.\"" CR>)
              (T <TELL "Ellen windet das Ende ihres Fadens zweimal um einen Finger, bevor sie ihn einfädelt. Sie wird über die Landausrüstung sprechen, wenn sie gefragt wird." CR>)>
        <RTRUE>)
       (<AND <VERB? TELL> <EQUAL? ,PRSI ,LB-OILSKIN ,LB-COAT-TOPIC>>
        <COND (,LB-COAT-MENDED <TELL "\"Mein Bruder hat diese Initialen dort hingelegt, weil er seinen Mantel immer im falschen Haus gelassen hat. Ich habe nie gedacht, dass sie das Öl überdauern würden.\"" CR>)
              (T <TELL "\"Reiße den alten Pflaster nicht aus. Die Falte unter ihm hat sich geteilt, nicht der Pflaster selbst. Putze das Salz aus; dann kann ich es nehmen.\"" CR>)>
        <RTRUE>)
       (<AND <VERB? SHOW GIVE> <EQUAL? ,PRSI ,LB-ELLEN> <EQUAL? ,PRSO ,LB-OILSKIN>>
        <COND (<NOT <HELD? ,LB-OILSKIN>>
               <TELL "Ellen wartet; sie braucht dich, um zuerst den Mantel zu halten." CR>)
              (<VERB? SHOW>
               <TELL "Ellen hält die Manschette mit einer Fingerspitze fest, lässt sie aber in deiner Hand. „Das ist das alte Tuch. Halte es außerhalb der neuen Naht." CR>)
              (,LB-COAT-MENDED
               <TELL "\"Dass man mich nicht mehr braucht.\" Ellen faltet ihre Nadel in ein Tuch. \"Lass Noll es anprobieren.\"" CR>)
              (<NOT ,LB-COAT-BRUSHED>
               <TELL "Ellen hält beide Hände unter dem Block. „Salz zuerst, Faden an zweiter Stelle. Es gibt einen Pinsel im Laden. Du hast immer noch den Mantel." CR>)
              (T <MOVE ,LB-OILSKIN ,LB-ELLEN>
                 <SETG LB-COAT-PENDING T>
                 <TELL "Ellen nimmt den Mantel direkt aus deiner Hand. „Halten Sie einen Moment den Atem, das ist alles. Ich bringe ihn durch, wenn sich die Naht hinlegt." CR>
                 <ENABLE <QUEUE I-LB-COAT-HANDOFF 4>>)>
        <RTRUE>)
       (T <LB-MANNERS ,LB-ELLEN>)>>

<ROUTINE I-LB-COAT-HANDOFF ()
 <COND (,LB-COAT-PENDING
        <SETG LB-COAT-PENDING <>>
        <COND (<IN? ,LB-OILSKIN ,LB-ELLEN>
               <SETG LB-COAT-MENDED T>
               <MOVE ,LB-ELLEN ,LB-ISSUE-LANDING>
               <MOVE ,LB-OILSKIN ,LB-ISSUE-RACK>
               <COND (<HERE? LB-SEAM-ROOM>
                      <TELL CR "Ellen beißt durch den Faden, sammelt den Mantel und geht nach Osten. \"Ich lasse ihn dort, wo er beide Arme ausprobieren kann.\"" CR>
                      <RTRUE>)
                     (<HERE? LB-ISSUE-LANDING>
                      <TELL CR "Ellen kommt von Westen, ein gelber Ärmel, der aus ihrem Bündel herausragt. „Es gibt einen Unterschied zwischen Fixed und Fitting, erzählt sie Noll und legt den Mantel auf das Gestell." CR>
                      <RTRUE>)>)>)>
 <RFALSE>>

<ROUTINE LB-ISSUE-LANDING-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Der letzte Schritt hat hohl getragen, wo Männer auf Mäntel warteten, bevor sie ausgingen. ">
        <COND (,LB-COAT-ISSUED
               <TELL "Noll befestigt seinen Schultergurt über einem gelben Ärmel.">)
              (T <TELL "Noll verkürzt seinen Schultergurt neben einem hölzernen Ausgabegestell.">)>
        <COND (<IN? ,LB-ELLEN ,LB-ISSUE-LANDING>
               <TELL " Ellen Gill steht unter der Tropfkante und wickelt ihren Faden vom Regen weg.">)>
        <TELL " Der Seam Room liegt im Westen; die Storm Bench liegt im Süden." CR>
        <RTRUE>)>>

<ROUTINE LB-ISSUE-RACK-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (<IN? ,LB-OILSKIN ,LB-ISSUE-RACK>
               <TELL "Der Ersatzmantel ist auf dem Ausgabegestell. Eine Manschette ist immer noch zurückgeklappt, wo Ellen die Naht beendet hat." CR>)
              (T <TELL "Regen streicht die beiden Lamellen. Ein Issue Rack beweist nicht, dass jemand jemals passend war." CR>)>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,LB-ISSUE-RACK> <EQUAL? ,PRSO ,LB-OILSKIN>>
        <COND (<NOT <HELD? ,LB-OILSKIN>> <TELL "Nimm zuerst den Mantel." CR>)
              (<NOT ,LB-COAT-MENDED> <TELL "Legen Sie es auf das Rack, wenn der Spalt repariert wird, nicht, während das feuchte Holz hineinkommen kann." CR>)
              (T <MOVE ,LB-OILSKIN ,LB-ISSUE-RACK> <TELL "Du legst den Mantel ab. Noll nimmt ihn nicht, solange du noch Geschäfte damit hast." CR>)>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-NOLL-F ()
 <COND (<VERB? EXAMINE>
        <COND (,LB-COAT-ISSUED <TELL "Noll hat eine Hand auf halbem Weg aus einer gelben Manschette. Er bewegt sein Handgelenk einmal, den ganzen Weg herum und legt seinen Schultergurt gegen das Tuch." CR>)
              (T <TELL "Noll zieht den Riemen mit einer bloßen Hand fest. Er schaut ständig auf den Regen auf den Stufen." CR>)>
        <RTRUE>)
       (<AND <VERB? TELL> <EQUAL? ,PRSI ,LB-OILSKIN ,LB-COAT-TOPIC>>
        <COND (,LB-COAT-ISSUED <TELL "\"Die Manschette dreht sich\", sagt Noll. \"Der letzte hat es nicht. Das findet man nur auf halbem Weg die Schiene runter.\"" CR>)
              (T <TELL "\"Ich habe nichts gegen einen alten Mantel. Ich habe etwas dagegen, auf halbem Weg die Schiene hinunter zu finden, dass ich mein Handgelenk nicht drehen kann.\"" CR>)>
        <RTRUE>)
       (<AND <VERB? SHOW GIVE> <EQUAL? ,PRSI ,LB-NOLL> <EQUAL? ,PRSO ,LB-OILSKIN>>
        <COND (<NOT <HELD? ,LB-OILSKIN>>
               <TELL "Noll wartet darauf, dass du es in seine Reichweite bringst." CR>)
              (<NOT ,LB-COAT-MENDED>
               <TELL "Noll berührt die Spaltung, ohne einen Finger durch sie zu stecken. „Es wird sich an der Schiene verfangen. Ich brauche die Hand in dieser Manschette. Er lässt sie bei dir." CR>)
              (<VERB? SHOW>
               <TELL "Noll rutscht einen Finger entlang der frischen Innennaht, ohne den Mantel zu nehmen. „Kein Haken. Das könnte ich benutzen." CR>)
              (T <SETG LB-COAT-ISSUED T>
                 <MOVE ,LB-OILSKIN ,LB-NOLL>
                 <TELL "Noll nimmt den Mantel und versucht die Manschette, bevor er einen einzigen Knopf festhält. „Gut genug für die Schiene, sagt er. Er schaut nicht auf die Initialen. Seine Hand passt." CR>)>
        <RTRUE>)
       (T <LB-MANNERS ,LB-NOLL>)>>

<ROUTINE LB-WEATHER-STRAP-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Regenperlen auf dem ungebrochenen Teil des Riemens, an dem aufgeschlitzten Ende hat sich das Öl angehoben, und Wasser saugt geradeaus ein." CR>)
       (<VERB? RUB TOUCH>
        <TELL "Eine Seite rutscht unter den Fingern weg; beim Schnitt fangen sich die nassen Fasern ein. Jetzt wissen Sie, warum eine zerrissene Manschette wichtig ist." CR>)
       (T <RFALSE>)>
 <RTRUE>>

;"The loose board travels in the world, not in a narration-only queue."
<GLOBAL LB-BOARD-WASH 0>

<ROUTINE LB-SORTING-TALLY-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "Die Streifen sortieren das Packmaterial danach, wo es passt, nicht danach, wem es gehört. RED: ACROSS THE CUT. Strainer löscht sich vom Netzbogen, wenn das Wasser ein Stück nimmt." CR>
        <RTRUE>)>>

<ROUTINE LB-RUNNEL-LIP-F (RARG)
 <COND (<EQUAL? .RARG ,M-ENTER>
        <COND (<AND <EQUAL? ,LB-BOARD-WASH 0> <IN? ,LB-DRIFT-BOARD ,LB-RUNNEL-LIP>>
               <SETG LB-BOARD-WASH 1> <ENABLE <QUEUE I-LB-BOARD-DRIFT 4>>)>)
       (<EQUAL? .RARG ,M-LOOK>
        <TELL "Der Boden fällt weg in einen weißen Runnel. Er fließt in Richtung Netzbogen. Die Sortierbucht liegt im Süden; der Near Socket liegt im Osten." CR>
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
               <TELL "Das seichte Wasser ist schnell, und das Brett ist direkt hinter deiner Hand. Ein Haken könnte durch die Eisenschiene gelangen." CR>)
              (T <TELL "Wasser umreißt die nahe Lippe und dreht sich dann scharf in Richtung eines Eisensiebes stromabwärts." CR>)>
        <RTRUE>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,LB-RUNNEL-PROP>>
        <TELL "Es gibt keinen Grund, dem Sturm ein zweites Stück Ausrüstung zu geben." CR>
        <RTRUE>)>>

<ROUTINE LB-RUNNEL-CONT ()
 <COND (<AND <EQUAL? ,PRSO ,LB-DRIFT-BOARD> <VERB? TAKE>>
        <TELL "Sie können den Streifen sehen, aber Ihre Finger werden nicht erreichen. Die Eisenschiene wird einen langen Haken nehmen, nicht eine Person." CR>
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
        <TELL "Sie können es sehen, aber die äußere Schiene hält Ihren Arm zurück. Öffnen Sie den Klapprahmen oder fischen Sie ihn mit dem Greifhaken." CR>
        <RTRUE>)>>

<ROUTINE LB-RECOVER-BOARD ()
 <COND (<NOT <AND <HELD? ,LB-REACH-HOOK> <ACCESSIBLE? ,LB-DRIFT-BOARD>>>
        <TELL "Halten Sie den Reach-Haken zuerst neben dem Board." CR>)
       (<OR <IN? ,LB-DRIFT-BOARD ,LB-RUNNEL-PROP> <IN? ,LB-DRIFT-BOARD ,LB-DRAIN-STRAINER>>
        <MOVE ,LB-DRIFT-BOARD ,HERE>
        <TELL "Der Haken findet einen kleinen Schlitz am gestreiften Ende. Man zieht das Korkbrett über die Schiene auf den Trockenpflaster. Jetzt ist es sicher zu nehmen." CR>)
       (T <TELL "Man braucht es nicht von hier aus zu fischen, man kann es direkt nehmen." CR>)>
 <RTRUE>>

<ROUTINE LB-REACH-HOOK-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Der Griff ist gerade lang genug, um durch eine der beiden Eisenschienen zu arbeiten. Seine Spitze ist breiter als ein Fischhaken und schmaler als der Schlitz in einem Brett." CR>)
       (<VERB? RUB TOUCH>
        <TELL "Der Griff wird durch Regen und Hände poliert. Am anderen Ende fängt dir eine kleine Wendung im Eisen den Daumen." CR>)
       (<AND <VERB? USE-ON> <EQUAL? ,PRSI ,LB-DRIFT-BOARD>> <LB-RECOVER-BOARD>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-DRIFT-BOARD-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Cork hält dieses Brett auf dem Wasser, seine nahe Kante hat einen Hebeschlitz und seine beiden Enden tragen den gleichen roten Streifen wie die sich kreuzenden Steckdosen." CR>)
       (<VERB? RUB TOUCH>
        <TELL "Der Kork beugt sich leicht unter dem Finger. Seine beiden Endplatten tun es nicht; diese sind so gemacht, dass sie das Gewicht einer Person aufnehmen." CR>)
       (<AND <VERB? USE-WITH> <EQUAL? ,PRSI ,LB-REACH-HOOK>> <LB-RECOVER-BOARD>)
       (<VERB? CROSS> <LB-CROSS-FROM-HERE>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-SPANNED? ()
 <OR <IN? ,LB-DRIFT-BOARD ,LB-NEAR-SILL> <IN? ,LB-DRIFT-BOARD ,LB-FAR-SILL>>>

<ROUTINE LB-SILL-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (<LB-SPANNED?>
               <TELL "Der Streifen kreuzt den Schlitz an beiden Ufern. Das Brett ruht genau auf beiden Steinfängen." CR>)
              (T <TELL "Ein roter Streifen kommt an jede scharfe Kante, aber nichts füllt die Lücke. Ein Brett mit diesem Streifen würde in beiden Steinfängen ruhen." CR>)>)
       (<VERB? RUB TOUCH>
        <TELL "Die Farbe ist grob, so dass jemand, der ein Brett setzt, im Dunkeln den richtigen Platz fühlen kann." CR>)
       (<VERB? CROSS> <LB-CROSS-FROM-HERE>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,LB-NEAR-SILL ,LB-FAR-SILL>>
        <COND (<NOT <EQUAL? ,PRSO ,LB-DRIFT-BOARD>> <TELL "Nur das markierte Brett kann Ihr Gewicht über den Schnitt tragen." CR>)
              (<NOT <HELD? ,LB-DRIFT-BOARD>> <TELL "Nehmen Sie das Board, bevor Sie versuchen, es zu legen." CR>)
              (T <MOVE ,LB-DRIFT-BOARD ,PRSI>
                 <TELL "Das Brett fällt in diesen Fang. Sein anderes Ende setzt sich in der gegenüberliegenden Steckdose ein. Der Hebeschlitz bleibt auf dieser Bank; das Brett nimmt dein Gewicht von beiden Seiten." CR>)>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-SOCKET-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Ein schmaler Schnitt trennt zwei Steinpfannen. ">
        <COND (<LB-SPANNED?>
               <TELL "Ein roter Streifen verläuft über beide Banken auf dem Brett. ">
               <COND (<OR <AND <HERE? LB-NEAR-SOCKET> <IN? ,LB-DRIFT-BOARD ,LB-NEAR-SILL>>
                          <AND <HERE? LB-FAR-SOCKET> <IN? ,LB-DRIFT-BOARD ,LB-FAR-SILL>>>
                      <TELL "Auf dieser Seite befindet sich der Hubschlitz. ">)
                     (T <TELL "Dieses Ende ist glatt; der Hebeschlitz ist über den Schnitt. ">)>)
              (T <TELL "Sie können die gegenüberliegende Steckdose sehen, aber es gibt nichts, auf das Sie treten können. ">)>
        <COND (<HERE? LB-NEAR-SOCKET>
               <TELL "Runnel Lip liegt im Westen, Tool Peg im Süden und die Kreuzung im Osten." CR>)
              (T <TELL "Store Stairs sind Süden, Strainer Landing Norden, und die Kreuzung Westen." CR>)>
        <RTRUE>)>>

<ROUTINE LB-BOARD-EAST ()
 <COND (<LB-SPANNED?> ,LB-FAR-SOCKET)
       (T <TELL "Es gibt nichts, auf das man treten kann. Die Store Stairs erreichen das weite Ufer ohne Board." CR> <RFALSE>)>>

<ROUTINE LB-BOARD-WEST ()
 <COND (<LB-SPANNED?> ,LB-NEAR-SOCKET)
       (T <TELL "Es gibt nichts, auf das man treten kann. Gehen Sie durch die Store Stairs oder Net Arch herum." CR> <RFALSE>)>>

<ROUTINE LB-STAIR-RAIL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Die Markierungen sind an beiden Ecken nach oben geneigt. Die Bretter wurden oft genug um die Treppe gebracht, um ihre eigene Route zu verlassen, wenn der Schnitt keine Kreuzung hatte." CR>)
       (<VERB? TOUCH RUB>
        <TELL "Die abgenutzte Spannweite fühlt sich glatt an, bis man die weite Kurve erreicht. Die Treppen sind immer noch trocken genug, um hinüber zu kommen, ohne etwas zu nehmen." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE LB-SEINE-ROLL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Ein Knoten umhüllt den ältesten Teil des Netzes, wo er den geringsten Schaden anrichten kann. Vom Bogen aus kann man hinunterschauen, wo die Rinde am Sieb anhält." CR>)
       (<VERB? TOUCH RUB>
        <TELL "Das Netz ist oben trocken und unten gesalzen. Jemand hat es hier gebunden, um das nächste hohe Wasser davon abzuhalten, es zu einem zweiten Sieb zu machen." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<SYNTAX WALK ACROSS OBJECT = V-CROSS>

<ROUTINE LB-CROSS-FROM-HERE ()
 <COND (<AND <HERE? LB-NEAR-SOCKET> <EQUAL? ,PRSO ,LB-NEAR-SILL ,LB-DRIFT-BOARD>>
        <DO-WALK ,P?EAST>)
       (<AND <HERE? LB-FAR-SOCKET> <EQUAL? ,PRSO ,LB-FAR-SILL ,LB-DRIFT-BOARD>>
        <DO-WALK ,P?WEST>)
       (T <TELL "Dort gibt es keine vorbereitete Überfahrt." CR> <RTRUE>)>>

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
              (T <TELL "Das gefühl ist da, so dass ein ansager etwas niederlegen kann, ohne den ton zu senden." CR>)>
        <RTRUE>)>>

<ROUTINE LB-TEA-CODA ()
 <COND (<AND <EQUAL? ,LB-TEA-SCENE 3> <IN? ,LB-BLUE-CUP ,LB-KITCHEN>>
        <TELL "Nach der Ankündigung setzt Edith den Wasserkocher wieder auf die Range. Sie verlässt den blauen Becher mit dem Griff zum leeren Stuhl." CR CR>)>>

;"Bess wants the name kept; Len wants the warmth dispatched. Neither needs
  to be told anything about Vane. Two acceptable outcomes, no case flags."
<GLOBAL LB-BESS-PERMISSION <>>
<GLOBAL LB-RELIEF-SENT 0>

<ROUTINE LB-TOMAS-RELIEF ()
 <COND (<G? ,LB-RELIEF-SENT 0>
        <TELL "Tomas schiebt den Telegraphenvorsprung beiseite, so dass ein Tropfen zwischen ihn und das Regal fallen kann. „Wenn Len ihn in die Schlinge stecken würde, gäbe es nichts mehr zu schicken. Es gibt Haushalte, die ich niemals hätte auf eine Liste setzen müssen." CR>)
       (T <TELL "\"Als der Sturm den Weg zum ersten Mal bahnte, bat ich um eine Liste, wer kalt war\", sagt Tomas. \"Bess schickte mir ein Paket, das warm war. Ich habe nicht noch einmal gefragt.\"" CR>)>>

<ROUTINE LB-BESS-F ()
 <COND (<VERB? EXAMINE>
        <COND (<IN? ,LB-NAME-STRIP ,LB-BESS>
               <TELL "Bess schlingt den Streifen über zwei Finger, während sie in ihrer eigenen Manschette nach der Öffnung sucht." CR>)
              (<G? ,LB-RELIEF-SENT 0>
               <TELL "Bess fädelt die leere Nadel endlich." CR>)
              (T <TELL "Bess hat ihr Daumenpolster gestochen. Sie drückt es immer wieder auf ein Stück braunes Papier, um zu sehen, ob die Markierung aufgehört hat zu wachsen." CR>)>
        <RTRUE>)
       (<AND <EQUAL? ,PRSO ,LB-BESS> <VERB? TELL>
             <EQUAL? ,PRSI ,LB-RELIEF-TOPIC ,LB-WOOL-PARCEL ,LB-NAME-STRIP>>
        <COND (<EQUAL? ,LB-RELIEF-SENT 2>
               <TELL "\"Die Carters können es selbst abholen, wenn sie wollen\", sagt Bess. \"Das ist eine bessere Sache, als es Ihnen vorlesen zu lassen.\"" CR>)
              (<IN? ,LB-NAME-STRIP ,LB-BESS>
               <TELL "\"Meine Schwester ist jetzt Nora Carter. Aber als sie das genäht hat, dachte sie, sie wäre immer Nora Dunn. Ich werfe keinen der beiden Namen raus.\"" CR>)
              (T <SETG LB-BESS-PERMISSION T>
                 <TELL "\"Len will Wolle. Ich will, dass die Nähte meiner Schwester aus der Übergabe herausgehalten werden. Bringen Sie mir den Streifen, wenn Sie möchten. Oder stecken Sie ihn tief und schließen Sie das Paket; Nora kann ihn selbst finden, wenn sie warm ist. Geben Sie ihn nicht auf. \"" CR>)>
        <RTRUE>)
       (<AND <EQUAL? ,PRSI ,LB-BESS> <VERB? SHOW GIVE>
             <EQUAL? ,PRSO ,LB-NAME-STRIP>>
        <COND (<VERB? SHOW>
               <TELL "Bess fängt an, den Namen zu sagen, dann berührt sie nur ein loses rotes Ende. „Da ist sie. Sie lässt den Streifen in deiner Hand." CR>)
              (<NOT <HELD? ,LB-NAME-STRIP>>
               <TELL "Sie müssen den Streifen zuerst aus seiner Umhüllung nehmen." CR>)
              (T <MOVE ,LB-NAME-STRIP ,LB-BESS>
                 <TELL "Bess hält den Streifen an ihre Manschette, um seine Länge zu überprüfen. „Vertrauen Sie Wolle, um zuerst dorthin zu gelangen“, sagt sie. „Danke.“" CR>)>
        <RTRUE>)
       (<AND <EQUAL? ,PRSO ,LB-BESS> <VERB? HELLO>>
        <TELL "Bess klopft zweimal mit dem Daumen auf das Papier. „Wenn es für die Verteilung ist, sprich mit Len. Wenn es darum geht, wie wir Dinge gepackt haben, sprich mit mir." CR>
        <RTRUE>)>>

<ROUTINE LB-LEN-F ()
 <COND (<VERB? EXAMINE>
        <COND (<G? ,LB-RELIEF-SENT 0>
               <TELL "Lens hände sind leer, aber sie fallen immer noch die entfernung, die sie mit der schlinge zwischen ihnen gemacht haben." CR>)
              (T <TELL "Len bewegt jeden Knoten einen halben Zoll mit seinem Daumen. Beim zweiten Mal findet er keinen, der sich bewegt." CR>)>
        <RTRUE>)
       (<AND <EQUAL? ,PRSO ,LB-LEN> <VERB? TELL>
             <EQUAL? ,PRSI ,LB-RELIEF-TOPIC ,LB-WOOL-PARCEL ,LB-NAME-STRIP>>
        <COND (<G? ,LB-RELIEF-SENT 0>
               <TELL "\"Ich lege es in ihre Küche, nicht auf die Stufe\", sagt Len. \"Häuser fühlen sich wärmer an, wenn drinnen etwas wartet.\"" CR>)
              (T <TELL "\"Gib mir die Wolle oder lege das Paket in die Schlinge. Ich nehme es am Hüttenweg. Wenn es einen Namensstreifen gibt, beende es zuerst mit Bess. Muss nicht zu meinen Gunsten öffnen.\"" CR>)>
        <RTRUE>)
       (<AND <EQUAL? ,PRSI ,LB-LEN> <VERB? SHOW GIVE>>
        <COND (<EQUAL? ,PRSO ,LB-WOOL-PARCEL>
               <COND (<VERB? SHOW>
                      <TELL "Len lässt beide Hände an der Schlinge. „Das sieht trocken aus. Zeigst du es mir, oder übergibst du es? Du kannst es in die Schlinge legen, wenn es für die Hütten ist." CR>
                      <RTRUE>)
                     (T <LB-RELIEF-DELIVER>)>)
              (<EQUAL? ,PRSO ,LB-NAME-STRIP>
               <TELL "Len schirmt das Tuch mit seinem Unterarm vom offenen Ende des Bootsraumes ab. „Das muss ich nicht lesen. Frag Bess, wo es hingehört." CR>
               <RTRUE>)>)>>

<ROUTINE LB-RELIEF-DELIVER ()
 <COND (<G? ,LB-RELIEF-SENT 0> <TELL "Len hat diese Last bereits gebunden." CR>)
       (<NOT <HELD? ,LB-WOOL-PARCEL>> <TELL "Nehmen Sie das Paket, bevor Sie es an Len übergeben." CR>)
       (<FSET? ,LB-WOOL-PARCEL ,OPENBIT>
        <TELL "Len legt seine Handfläche über das offene Ende, ohne zu schauen. \"Schließen Sie das Paket zuerst. Es wird auf der Schlinge so hängen, und ich brauche nicht zu sehen, was drin ist.\"" CR>)
       (<AND <IN? ,LB-NAME-STRIP ,LB-WOOL-PARCEL> ,LB-BESS-PERMISSION>
        <SETG LB-RELIEF-SENT 2>
        <MOVE ,LB-WOOL-PARCEL ,LB-LOAD-SLING>
        <TELL "Len zieht die Schlinge um die eingewickelte Wolle. \"Kein Name drauf.\" Er steckt die Öffnung gegen seine Brust. \"Braucht keine, wo sie hingeht.\"" CR>)
       (<IN? ,LB-NAME-STRIP ,LB-BESS>
        <SETG LB-RELIEF-SENT 1>
        <MOVE ,LB-WOOL-PARCEL ,LB-LOAD-SLING>
        <TELL "Len setzt das Paket tief in der Schlinge. „Gut. Das Ding, das geht, ist weg. Das Ding, das bleibt, ist geblieben. Er bindet einen Hebeknoten mit einem Zug." CR>)
       (T <TELL "Len hält seine Hände auf den Knoten. \"Bess will sagen, was mit dem Namensstreifen passiert. Wir haben eine Minute. Geh und frag sie nach der Erleichterung.\"" CR>)>
 <RTRUE>>

<ROUTINE LB-WOOL-PARCEL-F ()
 <COND (<AND <EQUAL? ,PRSI ,LB-WOOL-PARCEL> <VERB? PUT PUT-ON>
             <NOT <EQUAL? ,PRSO ,LB-NAME-STRIP>>>
        <TELL "Diese Wolle ist für jemandes Bett gedacht. Lass andere Dinge aus ihr heraus." CR>
        <RTRUE>)
       (<AND <G? ,LB-RELIEF-SENT 0> <VERB? OPEN TAKE UNWRAP EMPTY>>
        <TELL "Die Hebeknoten halten jetzt das ganze Paket zusammen. Len ruht seine Hand darauf; es ist für die Hütten gepackt." CR>
        <RTRUE>)
       (<VERB? SEARCH LOOK-INSIDE>
        <COND (<NOT <FSET? ,LB-WOOL-PARCEL ,OPENBIT>>
               <TELL "Die gefaltete Wolle hält das, was innen ist, außer Sichtweite." CR>)
              (<IN? ,LB-NAME-STRIP ,LB-WOOL-PARCEL>
               <TELL CA ,LB-NAME-STRIP " ruht zwischen den Falten, unter einem losen roten Ende." CR>)
              (T <TELL "Nur die trockenen Wollfalten berühren einander." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE>
        <TELL "Die Wolle ist noch warm vom Trocknen. Ihre beiden gefalteten Ränder treffen sich wie ein Mund.">
        <COND (<FSET? ,LB-WOOL-PARCEL ,OPENBIT>
               <TELL ", offen unter einer losen Schleife">
               <COND (<IN? ,LB-NAME-STRIP ,LB-WOOL-PARCEL>
                      <TELL "; ein roter Faden ragt heraus, immer noch an einem bestickten Streifen befestigt">)>)
              (T <TELL ", durch seine Schleife geschlossen">)>
        <TELL ,PERIOD>
        <RTRUE>)
       (<VERB? OPEN CLOSE>
        <COND (<VERB? CLOSE>
               <COND (<FSET? ,LB-WOOL-PARCEL ,OPENBIT>
                      <FCLEAR ,LB-WOOL-PARCEL ,OPENBIT>
                      <TELL "Sie falten die warme Kante nach innen und ziehen die Schleife darüber." CR>)
                     (T <TELL "Die gefaltete Kante ist bereits unter der Schlaufe gefangen." CR>)>)
              (<FSET? ,LB-WOOL-PARCEL ,OPENBIT> <TELL "Die Schleife ist schon schlaff." CR>)
              (T <FSET ,LB-WOOL-PARCEL ,OPENBIT>
                 <TELL "Die Schlaufe rutscht zur Seite und die gefaltete Kante öffnet sich." CR>)>
        <RTRUE>)>>

<ROUTINE LB-NAME-STRIP-F ()
 <COND (<AND <VERB? TAKE> <IN? ,LB-NAME-STRIP ,LB-BESS>>
        <TELL "Bess hat nicht angeboten, es zurückzugeben." CR>
        <RTRUE>)
       (<VERB? READ EXAMINE>
        <TELL "Der Streifen liest NORA DUNN in rot. Der Schwanz des letzten N ist ein Baum mit drei Zweigen. Es ist keine Markierung, die irgendjemand in ein Inventar setzen würde." CR>
        <RTRUE>)>>

<ROUTINE LB-PACKING-LESSON-F ()
 <COND (<VERB? READ EXAMINE>
        <TELL "Die Lektion ist in Wolle genäht, nicht geschrieben: eine lockere Schleife auf der einen Seite; eine enge auf der anderen. Kleine bestickte Hände zeigen, wie man ein Paket schließt, ohne zu zeigen, was drin ist." CR>
        <RTRUE>)
       (<VERB? TOUCH RUB>
        <TELL "Die Enden des Fadens sind an der Vorderseite verknotet. Wer auch immer das gemacht hat, wollte, dass Kinder spüren, wohin die Finger gehen." CR>
        <RTRUE>)>>

<ROUTINE LB-RELIEF-GRILLE-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE LOOK-BEHIND>
        <COND (<HERE? LB-PARCEL-STORE>
               <TELL "Sie können den Tisch im Wechselzähler durch die Balken sehen. Das Regal berührt sie nicht; selbst eine kleine Hand konnte keine Seite erreichen." CR>)
              (<IN? ,LB-WOOL-PARCEL ,LB-RELIEF-SHELF>
               <TELL "Ein Stück Wolle sitzt auf dem niedrigen Regal hinter dem Kühlergrill. Der nahe Rand des Regals ist hinter massiven Ziegeln. Um etwas daran zu berühren, müsste man die Ladentür am Side Entry benutzen." CR>)
              (T <TELL "Ein Quadrat auf dem Regal ist heller als der Rest. Nichts ist nah genug, um sich durch den Kühlergrill zu berühren." CR>)>
        <RTRUE>)
       (<VERB? TOUCH RUB PUSH MOVE OPEN TAKE ENTER THROUGH>
        <COND (<HERE? LB-PARCEL-STORE> <TELL "Die Bars sind aus Ziegeln gemauert. Der Side Entry ist östlich." CR>)
              (T <TELL "Die Balken sind aus Ziegeln gemauert. Ihre Finger berühren weder Regal noch Riegel. Der Side Entry ist nördlich." CR>)>
        <RTRUE>)
       (<AND <EQUAL? ,PRSI ,LB-RELIEF-GRILLE> <VERB? PUT PUT-ON THROW>>
        <COND (<EQUAL? ,PRSO ,LB-NAME-STRIP>
               <TELL "Das Tuch würde passen, aber man kann nicht weit genug reichen, um es auf irgendetwas zu setzen. Es würde direkt zu Boden fallen." CR>)
              (T <TELL "Das ist zu breit für die Lücke. Es gibt eine Tür durch den Seiteneingang." CR>)>
        <RTRUE>)>>

<ROUTINE LB-RELIEF-SHELF-F ("OPTIONAL" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<FIRST? ,LB-RELIEF-SHELF>
               <TELL "am " THE ,LB-RELIEF-SHELF " Sie sehen ">
               <PRINT-CONTENTS ,LB-RELIEF-SHELF>
               <TELL ".">)
              (T <TELL "Ein sauberes Quadrat in den Staubmarken " THE ,LB-RELIEF-SHELF ".">)>
        <CRLF> <RTRUE>)
       (.CONTEXT <RFALSE>)
       (<VERB? EXAMINE>
        <COND (<IN? ,LB-WOOL-PARCEL ,LB-RELIEF-SHELF>
               <TELL "Das Regal teilt den Raum in der Höhe, die ein Kind erreichen kann. Ein Wollpaket ruht auf dem unteren Teil." CR>)
              (T <TELL "Es sieht genau so aus, wie ein Regal sollte, nachdem es seine Arbeit getan hat." CR>)>
        <RTRUE>)>>

<ROUTINE LB-LOAD-SLING-F ("OPTIONAL" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<IN? ,LB-WOOL-PARCEL ,LB-LOAD-SLING>
               <TELL "Len hat eine Last, die in " THE ,LB-LOAD-SLING ": " THE ,LB-WOOL-PARCEL ", weit zurück von der Feuchtigkeit. Seine Knoten heben sich von den Brettern ab." CR>)
              (T <TELL CA ,LB-LOAD-SLING " liegt schlaff zu lens füßen, mit nichts darin." CR>)>
        <RTRUE>)
       (.CONTEXT <RFALSE>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,LB-LOAD-SLING>>
        <COND (<EQUAL? ,PRSO ,LB-WOOL-PARCEL> <LB-RELIEF-DELIVER>)
              (T <TELL "Len hält die Schlinge. \"Nur diese Ladung, bitte. Es gibt einen langen Weg, bevor jemand sie ablegen kann.\"" CR>
                 <RTRUE>)>)
       (<VERB? EXAMINE LOOK-INSIDE>
        <COND (<IN? ,LB-WOOL-PARCEL ,LB-LOAD-SLING>
               <TELL "Die Schlinge umarmt die Wolle an beiden Seiten. Die tragenden Knoten stehen bereit für eine Hand." CR>)
              (T <TELL "Die Mitte der Schlinge ist tief genug, um ein Wollpaket zu verhindern, das herausrutscht; der Rand ist breit genug, um es zu ziehen." CR>)>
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

<ROUTINE LB-EXCHANGE-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Bess Dunn steht hinter einem Bock. ">
        <COND (<IN? ,LB-NAME-STRIP ,LB-BESS>
               <TELL "Sie hat ihre nadel eingefädelt und rutscht einen roten streifen in ihre manschette. ">)
              (<G? ,LB-RELIEF-SENT 0>
               <TELL "Sie hat ihre Nadel wieder eingefädelt. Was auch immer sie ausbessert, die Stiche sehen hinein. ">)
              (T <TELL "Sie hält eine gewindelose Nadel wie einen Zeiger und bewegt sie von Angesicht zu Angesicht, wenn Menschen vorbeigehen. ">)>
        <TELL "Neben der Theke hängt eine Packstunde. Die Felt Lane liegt östlich, die Peep Grille west und die Drying Gallery north." CR>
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
