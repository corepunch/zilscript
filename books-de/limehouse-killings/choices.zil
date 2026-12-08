<ROUTINE LH-CHOICE-MOVE (ID LABEL COMMAND)
	<CHOICE .ID .LABEL .COMMAND ,CHOICE-RETURN 70>
	<CHOICE-DETAILS "group" "move">>

<ROUTINE SUGGEST-ACTIONS ()
	<LH-MANOR-CHOICES>
	<LH-EVIDENCE-CHOICES>>

<ROUTINE LH-MANOR-CHOICES ()
	<COND
		(<EQUAL? ,HERE ,ASHWORTH-MANOR-GATE>
		 <CHOICE "lh.gate.telegram" "Das Telegramm lesen" "lies das Telegramm" ,CHOICE-INVESTIGATE 90>
		 <LH-CHOICE-MOVE "lh.gate.hall" "In die Eingangshalle gehen" "norden">
		 <LH-CHOICE-MOVE "lh.gate.ferry" "Zum Nebelsteg gehen" "süden">)
		(<EQUAL? ,HERE ,ASHWORTH-ENTRANCE-HALL>
		 <CHOICE "lh.hall.table" "Den Hallentisch untersuchen" "untersuche den Hallentisch" ,CHOICE-INVESTIGATE 85>
		 <COND (<IN? ,MAGNIFYING-GLASS ,HERE>
		        <CHOICE "lh.hall.lens" "Die Lupe mitnehmen" "nimm die Lupe" ,CHOICE-INTERACT 85>)>
		 <COND (<FSET? ,STUDY-DOOR ,OPENBIT>
		        <LH-CHOICE-MOVE "lh.hall.study" "Ins Arbeitszimmer gehen" "norden">)
		       (T <CHOICE "lh.hall.door" "Die Tür zum Arbeitszimmer prüfen" "öffne die Arbeitszimmertür" ,CHOICE-INVESTIGATE 85>)>
		 <COND (<IN? ,DR-MORIARTY ,HERE>
		        <CHOICE "lh.hall.moriarty" "Moriarty nach dem Gift fragen" "frage Moriarty nach Gift" ,CHOICE-INVESTIGATE 90>)>
		 <COND (,INSPECTOR-PRESENT
		        <COND (<AND <HELD? ,DEAD-LETTER> <NOT ,LETTER-PRESENTED>>
		               <CHOICE "lh.hall.letter" "Lestrade den Brief zeigen" "konfrontiere Lestrade mit dem Brief" ,CHOICE-PROGRESS 95>)>
		        <COND (<AND <HELD? ,POISON-BOTTLE> <NOT ,POISON-PRESENTED>>
		               <CHOICE "lh.hall.poison" "Lestrade die Giftflasche zeigen" "konfrontiere Lestrade mit der Giftflasche" ,CHOICE-PROGRESS 95>)>
		        <COND (<AND <HELD? ,BANK-STATEMENT> <NOT ,MOTIVE-PRESENTED>>
		               <CHOICE "lh.hall.statement" "Lestrade den Kontoauszug zeigen" "konfrontiere Lestrade mit dem Kontoauszug" ,CHOICE-PROGRESS 95>)>
		        <COND (<AND <IN? ,DR-MORIARTY ,HERE> ,LETTER-PRESENTED ,POISON-PRESENTED ,MOTIVE-PRESENTED>
		               <CHOICE "lh.hall.accuse.letter" "Moriarty beschuldigen und mit dem Brief beginnen" "beschuldige Moriarty mit dem Brief" ,CHOICE-PROGRESS 100>
		               <CHOICE "lh.hall.accuse.poison" "Moriarty beschuldigen und mit dem Gift beginnen" "beschuldige Moriarty mit der Giftflasche" ,CHOICE-PROGRESS 100>)>)>
		 <LH-CHOICE-MOVE "lh.hall.library" "In die Bibliothek gehen" "osten">
		 <LH-CHOICE-MOVE "lh.hall.dining" "Ins Speisezimmer gehen" "westen">
		 <LH-CHOICE-MOVE "lh.hall.kitchen" "In die Küche hinuntergehen" "hinab">
		 <LH-CHOICE-MOVE "lh.hall.gate" "Zum Tor zurückgehen" "süden">)
		(<EQUAL? ,HERE ,LIBRARY>
		 <CHOICE "lh.library.desk" "Das Lesepult untersuchen" "untersuche das Lesepult" ,CHOICE-INVESTIGATE 90>
		 <CHOICE "lh.library.ribbons" "Die farbigen Bänder untersuchen" "untersuche die Bänder" ,CHOICE-INVESTIGATE 85>
		 <COND (<NOT <FSET? ,TORN-PAGE ,INVISIBLE>>
		        <CHOICE "lh.library.page" "Die ausgerissene Seite lesen" "lies die Seite" ,CHOICE-INVESTIGATE 90>)>
		 <COND (<NOT <FSET? ,SECRET-LEDGER ,INVISIBLE>>
		        <CHOICE "lh.library.ledger" "Das Kontobuch lesen" "lies das Kontobuch" ,CHOICE-PROGRESS 90>)>
		 <COND (<IN? ,DR-MORIARTY ,HERE>
		        <CHOICE "lh.library.moriarty" "Moriarty nach dem Gift fragen" "frage Moriarty nach Gift" ,CHOICE-INVESTIGATE 90>)>
		 <COND (,CIPHER-SOLVED
		        <LH-CHOICE-MOVE "lh.library.passage" "In den Geheimgang gehen" "osten">)
		       (T
		        <CHOICE "lh.library.red" "Gegen das rote Buch drücken" "drücke rotes Buch" ,CHOICE-INTERACT 80>
		        <CHOICE "lh.library.yellow" "Gegen das gelbe Buch drücken" "drücke gelbes Buch" ,CHOICE-INTERACT 80>
		        <CHOICE "lh.library.green" "Gegen das grüne Buch drücken" "drücke grünes Buch" ,CHOICE-INTERACT 80>
		        <CHOICE "lh.library.blue" "Gegen das blaue Buch drücken" "drücke blaues Buch" ,CHOICE-INTERACT 80>)>
		 <LH-CHOICE-MOVE "lh.library.hall" "In die Eingangshalle zurückgehen" "westen">)
		(<EQUAL? ,HERE ,SECRET-PASSAGE>
		 <CHOICE "lh.passage.dust" "Die Spuren im Staub untersuchen" "untersuche den Staub" ,CHOICE-INVESTIGATE 80>
		 <LH-CHOICE-MOVE "lh.passage.library" "In die Bibliothek zurückgehen" "westen">
		 <LH-CHOICE-MOVE "lh.passage.study" "Ins Arbeitszimmer hinaufsteigen" "hinauf">)
		(<EQUAL? ,HERE ,STUDY>
		 <CHOICE "lh.study.desk" "Den Mahagonischreibtisch durchsuchen" "untersuche den Mahagonischreibtisch" ,CHOICE-INVESTIGATE 90>
		 <COND (<AND <NOT ,DEAD-LETTER-FOUND> <NOT <FSET? ,DEAD-LETTER ,INVISIBLE>>>
		        <CHOICE "lh.study.letter" "Den Brief lesen" "lies den Brief" ,CHOICE-PROGRESS 95>)>
		 <CHOICE "lh.study.fireplace" "Den Steinkamin untersuchen" "untersuche den Steinkamin" ,CHOICE-INVESTIGATE 85>
		 <COND (<AND <NOT <HELD? ,POISON-BOTTLE>> <IN? ,POISON-BOTTLE ,HERE>>
		        <CHOICE "lh.study.poison" "Das Etikett der Giftflasche lesen" "lies die Giftflasche" ,CHOICE-PROGRESS 95>)>
		 <CHOICE "lh.study.box" "Das Kästchen untersuchen" "untersuche das Kästchen" ,CHOICE-INVESTIGATE 85>
		 <COND (<AND ,BOX-CLUE-SEEN <NOT ,LOCKED-BOX-OPENED>>
		        <CHOICE "lh.study.lock.hudson" "Die Scheibe auf Hudson drehen" "stell das Kästchen auf Hudson" ,CHOICE-INTERACT 80>
		        <CHOICE "lh.study.lock.ashworth" "Die Scheibe auf Lady Ashworth drehen" "stell das Kästchen auf Lady Ashworth" ,CHOICE-INTERACT 80>
		        <CHOICE "lh.study.lock.moriarty" "Die Scheibe auf Moriarty drehen" "stell das Kästchen auf Moriarty" ,CHOICE-INTERACT 80>)>
		 <COND (<AND <FSET? ,LOCKED-BOX ,OPENBIT> <IN? ,BANK-STATEMENT ,LOCKED-BOX>>
		        <CHOICE "lh.study.bank" "Den Kontoauszug lesen" "lies den Kontoauszug" ,CHOICE-PROGRESS 95>)
		       (<AND ,LOCKED-BOX-OPENED <NOT <FSET? ,LOCKED-BOX ,OPENBIT>>>
		        <CHOICE "lh.study.reopen" "Das entriegelte Kästchen wieder öffnen" "öffne das Kästchen" ,CHOICE-INTERACT 80>)>
		 <COND (<FSET? ,LOCKED-BOX ,OPENBIT>
		        <CHOICE "lh.study.close" "Den Deckel des Kästchens schließen" "schließe das Kästchen" ,CHOICE-INTERACT 75>)>
		 <COND (<FSET? ,STUDY-DOOR ,OPENBIT>
		        <LH-CHOICE-MOVE "lh.study.hall" "In die Eingangshalle gehen" "süden">)
		       (T <CHOICE "lh.study.door" "Die Tür zur Eingangshalle öffnen" "öffne die Arbeitszimmertür" ,CHOICE-INTERACT 85>)>
		 <COND (<FSET? ,WINDOW ,OPENBIT>
		        <LH-CHOICE-MOVE "lh.study.garden" "Durchs Fenster in den Garten steigen" "südwesten">)
		       (<HELD? ,LOCKPICK-SET>
		        <CHOICE "lh.study.window" "Das Fenster mit den Dietrichen öffnen" "öffne das Fenster mit den Dietrichen" ,CHOICE-INTERACT 80>)>
		 <COND (,CIPHER-SOLVED <LH-CHOICE-MOVE "lh.study.passage" "Die geheime Treppe hinabsteigen" "hinab">)>)
		(<EQUAL? ,HERE ,DINING-ROOM>
		 <CHOICE "lh.dining.alibi" "Lady Ashworth nach ihrem Alibi fragen" "frage Lady Ashworth nach dem Alibi" ,CHOICE-INVESTIGATE 90>
		 <COND (<HELD? ,DEAD-LETTER>
		        <CHOICE "lh.dining.letter" "Lady Ashworth den Brief zeigen" "konfrontiere Lady Ashworth mit dem Brief" ,CHOICE-INTERACT 90>)>
		 <LH-CHOICE-MOVE "lh.dining.hall" "In die Eingangshalle zurückgehen" "osten">
		 <LH-CHOICE-MOVE "lh.dining.pantry" "In die Speisekammer gehen" "norden">)
		(<EQUAL? ,HERE ,KITCHEN>
		 <CHOICE "lh.kitchen.drawer" "Die Küchenschublade öffnen" "öffne die Schublade" ,CHOICE-INTERACT 85>
		 <COND (<AND <FSET? ,DRAWER ,OPENBIT> <IN? ,LEATHER-ROLL ,DRAWER>>
		        <CHOICE "lh.kitchen.tools" "Die Lederrolle nehmen" "nimm die Lederrolle" ,CHOICE-INTERACT 85>)>
		 <LH-CHOICE-MOVE "lh.kitchen.garden" "In den Garten gehen" "westen">
		 <LH-CHOICE-MOVE "lh.kitchen.hall" "In die Eingangshalle hinaufgehen" "hinauf">)
		(<EQUAL? ,HERE ,GARDEN>
		 <CHOICE "lh.garden.hedges" "Die Hecken durchsuchen" "untersuche die Hecken" ,CHOICE-INVESTIGATE 85>
		 <COND (<AND <NOT <FSET? ,BLOOD-STAINED-KNIFE ,INVISIBLE>> <IN? ,BLOOD-STAINED-KNIFE ,HERE>>
		        <CHOICE "lh.garden.knife" "Das blutige Messer nehmen" "nimm das Messer" ,CHOICE-PROGRESS 90>)>
		 <LH-CHOICE-MOVE "lh.garden.greenhouse" "Ins Gewächshaus gehen" "norden">
		 <LH-CHOICE-MOVE "lh.garden.hudson" "Ins Dienerquartier gehen" "süden">
		 <LH-CHOICE-MOVE "lh.garden.kitchen" "In die Küche gehen" "osten">
		 <LH-CHOICE-MOVE "lh.garden.wall" "Zur Unteren Mauer hinabgehen" "hinab">
		 <COND (<FSET? ,WINDOW ,OPENBIT> <LH-CHOICE-MOVE "lh.garden.study" "Ins Arbeitszimmer hineinsteigen" "nordosten">)>)
		(<EQUAL? ,HERE ,GREENHOUSE>
		 <CHOICE "lh.glass.labels" "Die Pflanzenetiketten lesen" "lies die Pflanzenetiketten" ,CHOICE-INVESTIGATE 85>
		 <COND (<HELD? ,POISON-BOTTLE>
		        <CHOICE "lh.glass.compare" "Die Pflanzen mit der Giftflasche vergleichen" "vergleiche Giftflasche mit Pflanzen" ,CHOICE-PROGRESS 95>)>
		 <LH-CHOICE-MOVE "lh.glass.garden" "In den Garten zurückgehen" "süden">)
		(<EQUAL? ,HERE ,SERVANTS-QUARTERS>
		 <CHOICE "lh.hudson.alibi" "Hudson nach seinem Alibi fragen" "frage Hudson nach dem Alibi" ,CHOICE-INVESTIGATE 90>
		 <CHOICE "lh.hudson.keys" "Hudson nach dem Schlüssel fragen" "frage Hudson nach dem Schlüssel" ,CHOICE-INTERACT 80>
		 <COND (<HELD? ,DEAD-LETTER>
		        <CHOICE "lh.hudson.letter" "Hudson den Brief zeigen" "konfrontiere Hudson mit dem Brief" ,CHOICE-INTERACT 85>)>
		 <LH-CHOICE-MOVE "lh.hudson.garden" "In den Garten zurückgehen" "norden">)>>

<ROUTINE LH-EVIDENCE-CHOICES ()
	<COND
		(<EQUAL? ,HERE ,LH-MOORING-QUAY>
		 <CHOICE "lh.ferry.list" "Die Fährliste lesen" "lies die Fährliste" ,CHOICE-INVESTIGATE 90>
		 <LH-CHOICE-MOVE "lh.ferry.ramp" "Zur Kohlenrampe gehen" "osten">
		 <LH-CHOICE-MOVE "lh.ferry.landing" "Zum Nebelsteg gehen" "norden">
		 <LH-CHOICE-MOVE "lh.ferry.winch" "Zur Windenböschung gehen" "süden">)
		(<EQUAL? ,HERE ,LH-TICKET-BENCH>
		 <COND (<IN? ,LH-TICKET-BENCH-PROP ,HERE>
		        <CHOICE "lh.ferry.ticket" "Die Fährkarte mitnehmen" "nimm die Fährkarte" ,CHOICE-INTERACT 85>)>
		 <LH-CHOICE-MOVE "lh.ferry.winch" "Zur Windenböschung gehen" "westen">
		 <LH-CHOICE-MOVE "lh.ferry.office" "Zum Uferbüro gehen" "osten">)
		(<EQUAL? ,HERE ,LH-STRAND-OFFICE>
		 <CHOICE "lh.ferry.receipt" "Die Quittungsmappe lesen" "lies die Quittungsmappe" ,CHOICE-INVESTIGATE 90>
		 <LH-CHOICE-MOVE "lh.ferry.bench" "Zur Fahrkartenbank gehen" "westen">
		 <LH-CHOICE-MOVE "lh.ferry.candle" "Zum Kerzenkai gehen" "norden">
		 <LH-CHOICE-MOVE "lh.ferry.coach" "Zur Kutscheneinfahrt hinuntergehen" "hinab">)
		(<EQUAL? ,HERE ,LH-DOSAGE-ROOM>
		 <CHOICE "lh.drug.sheet" "Das Merkblatt lesen" "lies das Merkblatt" ,CHOICE-INVESTIGATE 90>
		 <LH-CHOICE-MOVE "lh.drug.rinse" "Zur Flaschenspüle gehen" "westen">
		 <LH-CHOICE-MOVE "lh.drug.office" "In Coles Büro gehen" "osten">)
		(<EQUAL? ,HERE ,LH-COLE-S-OFFICE>
		 <COND (<IN? ,LH-COLE-S-OFFICE-PROP ,HERE>
		        <CHOICE "lh.drug.stub" "Den Bestellabschnitt mitnehmen" "nimm den Bestellabschnitt" ,CHOICE-INTERACT 85>)>
		 <LH-CHOICE-MOVE "lh.drug.dose" "In die Dosierkammer gehen" "westen">
		 <LH-CHOICE-MOVE "lh.drug.counter" "Zur Glastheke gehen" "norden">
		 <LH-CHOICE-MOVE "lh.drug.bond" "Ins Zolllager gehen" "süden">)
		(<EQUAL? ,HERE ,LH-BOND-CELL>
		 <CHOICE "lh.drug.ledger" "Das Apothekenbuch lesen" "lies das Apothekenbuch" ,CHOICE-INVESTIGATE 90>
		 <LH-CHOICE-MOVE "lh.drug.sealer" "In die Nebenkammer der Siegler gehen" "westen">
		 <LH-CHOICE-MOVE "lh.drug.office" "In Coles Büro gehen" "norden">
		 <LH-CHOICE-MOVE "lh.drug.rates" "Ins Abgabenamt hinaufgehen" "hinauf">)
		(<EQUAL? ,HERE ,LH-COPY-LEDGER-ROOM>
		 <COND (<IN? ,LH-COPY-LEDGER-ROOM-PROP ,HERE>
		        <CHOICE "lh.stair.copy" "Die Abschrift der Vermessung mitnehmen" "nimm die Abschrift" ,CHOICE-INTERACT 85>)>
		 <LH-CHOICE-MOVE "lh.stair.plans" "In den Planspeicher gehen" "osten">
		 <LH-CHOICE-MOVE "lh.stair.seals" "Zur Siegelpresse gehen" "norden">)
		(<EQUAL? ,HERE ,LH-PLANS-WELL>
		 <CHOICE "lh.stair.roll" "Die Planrolle drehen" "drehe die Planrolle" ,CHOICE-INVESTIGATE 90>
		 <LH-CHOICE-MOVE "lh.stair.copies" "In die Buchabschriftenkammer gehen" "westen">
		 <LH-CHOICE-MOVE "lh.stair.debts" "Zum Schuldenschreiber gehen" "osten">)
		(<EQUAL? ,HERE ,LH-DEBT-CLERK>
		 <CHOICE "lh.stair.ledger" "Die Schuldenliste lesen" "lies die Schuldenliste" ,CHOICE-INVESTIGATE 90>
		 <LH-CHOICE-MOVE "lh.stair.plans" "In den Planspeicher gehen" "westen">
		 <LH-CHOICE-MOVE "lh.stair.inquest" "Zum Vernehmungstisch gehen" "norden">
		 <LH-CHOICE-MOVE "lh.stair.market" "Zum Markteingang gehen" "süden">)
		(<EQUAL? ,HERE ,LH-COMMON-TABLE>
		 <COND (<IN? ,LH-COMMON-TABLE-PROP ,HERE>
		        <CHOICE "lh.witness.statement" "Die versiegelte Aussage mitnehmen" "nimm die Aussage" ,CHOICE-INTERACT 85>)>
		 <LH-CHOICE-MOVE "lh.witness.bench" "Zur Werkbank gehen" "westen">
		 <LH-CHOICE-MOVE "lh.witness.delivery" "Zur Liefertreppe gehen" "osten">)
		(<EQUAL? ,HERE ,LH-DELIVERY-STAIR>
		 <CHOICE "lh.witness.file" "Den Zeugenkasten öffnen" "öffne den Zeugenkasten" ,CHOICE-INVESTIGATE 90>
		 <LH-CHOICE-MOVE "lh.witness.common" "Zum Gemeinschaftstisch gehen" "westen">
		 <LH-CHOICE-MOVE "lh.witness.flat" "Zur Wohnung am Säulengang gehen" "norden">
		 <LH-CHOICE-MOVE "lh.witness.ferry" "Zur Bough-Fähre hinuntergehen" "hinab">)
		(<EQUAL? ,HERE ,LH-WAITING-ROOM>
		 <CHOICE "lh.nell.talk" "Nell nach ihrer Zeugenaussage fragen" "frage Nell nach der Zeugenaussage" ,CHOICE-INVESTIGATE 90>
		 <LH-CHOICE-MOVE "lh.nell.arcade" "In die Backsteinarkade gehen" "westen">
		 <LH-CHOICE-MOVE "lh.nell.curtain" "In die Tuchnische gehen" "süden">)
		(<EQUAL? ,HERE ,LH-CLOTH-RECESS>
		 <COND (<FSET? ,LH-COURT-BLIND ,OPENBIT>
		        <CHOICE "lh.nell.lower" "Das Rollo senken" "senke das Segeltuchrollo" ,CHOICE-INTERACT 85>)
		       (T <CHOICE "lh.nell.raise" "Das Rollo heben" "hebe das Segeltuchrollo" ,CHOICE-INTERACT 85>)>
		 <LH-CHOICE-MOVE "lh.nell.wait" "In den Warteraum gehen" "norden">
		 <LH-CHOICE-MOVE "lh.nell.inner" "Zum Inneren Bogen gehen" "osten">)>>
