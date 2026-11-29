;"Companion choices use the same verbs and exits as typed play."

<ROUTINE MD-CITY-CHOICES ()
 <COND
       (<EQUAL? ,HERE ,MD-RIVER-STAIRS>
        <COND (<NOT ,MD-GAUGE> <CHOICE "md.river-stairs.gauge" "Check the upper flood mark" "read flood gauge" ,CHOICE-PROGRESS 120>)>
        <COND (<NOT ,MD-FERRY> <CHOICE "md.river-stairs.yard" "Go to the floodgate yard" "north" ,CHOICE-PROGRESS 110>)>
        <COND (,MD-FERRY <CHOICE "md.river-stairs.quay" "Head toward the quay shelter" "west" ,CHOICE-PROGRESS 110>)>
        <CHOICE "md.river-stairs.go-east" "Go east to Meridian Bridge" "east" ,CHOICE-PROGRESS 79>
        <COND (<NOT ,MD-FERRY> <CHOICE "md.river-stairs.go-west" "Go west to Quay Shelter" "west" ,CHOICE-PROGRESS 79>)>
        <COND (<NOT <NOT ,MD-FERRY>> <CHOICE "md.river-stairs.go-north" "Go north to Floodgate Yard" "north" ,CHOICE-PROGRESS 79>)>)
       (<EQUAL? ,HERE ,MD-FLOOD-YARD>
        <COND (<NOT ,MD-PLATFORM> <CHOICE "md.flood-yard.wheel" "Raise the ferry platform" "turn yard wheel" ,CHOICE-PROGRESS 120>)>
        <COND (<AND <NOT <IN? ,MD-FERRY-HOOK ,WINNER>> <NOT ,MD-LINE>> <CHOICE "md.flood-yard.store" "Find a hook in the pump store" "west" ,CHOICE-PROGRESS 110>)>
        <COND (,MD-PLATFORM <CHOICE "md.flood-yard.landing" "Cross to the ferry landing" "north" ,CHOICE-PROGRESS 108>)>
        <CHOICE "md.flood-yard.go-south" "Go south to River Stairs" "south" ,CHOICE-PROGRESS 79>
        <COND (<NOT <AND <NOT <IN? ,MD-FERRY-HOOK ,WINNER>> <NOT ,MD-LINE>>> <CHOICE "md.flood-yard.go-west" "Go west to Pump Store" "west" ,CHOICE-PROGRESS 79>)>
        <COND (<AND ,MD-PLATFORM <NOT ,MD-PLATFORM>> <CHOICE "md.flood-yard.go-north" "Go north to Ferry Landing" "north" ,CHOICE-PROGRESS 79>)>)
       (<EQUAL? ,HERE ,MD-PUMP-STORE>
        <COND (<NOT <FSET? ,MD-PUMP-CHEST ,OPENBIT>> <CHOICE "md.pump-store.open" "Open the pump chest" "open pump chest" ,CHOICE-PROGRESS 120>)>
        <COND (<AND <FSET? ,MD-PUMP-CHEST ,OPENBIT> <IN? ,MD-FERRY-HOOK ,MD-PUMP-CHEST>> <CHOICE "md.pump-store.hook" "Take the ferry hook" "take ferry hook" ,CHOICE-PROGRESS 119>)>
        <COND (<OR <IN? ,MD-FERRY-HOOK ,WINNER> ,MD-LINE> <CHOICE "md.pump-store.yard" "Take the hook back to the yard" "east" ,CHOICE-PROGRESS 110>)>
        <COND (<NOT <OR <IN? ,MD-FERRY-HOOK ,WINNER> ,MD-LINE>> <CHOICE "md.pump-store.go-east" "Go east to Floodgate Yard" "east" ,CHOICE-PROGRESS 79>)>)
       (<EQUAL? ,HERE ,MD-FERRY-LANDING>
        <COND (<AND <NOT ,MD-LINE> <IN? ,MD-FERRY-HOOK ,WINNER>> <CHOICE "md.ferry-landing.line" "Secure the ferry line" "put ferry hook in ferry line" ,CHOICE-PROGRESS 120>)>
        <COND (<AND ,MD-PLATFORM ,MD-LINE <NOT ,MD-FERRY>> <CHOICE "md.ferry-landing.rescue" "Help the deckhand ashore" "rescue deckhand" ,CHOICE-PROGRESS 120>)>
        <COND (,MD-FERRY <CHOICE "md.ferry-landing.cabin" "Go to the signal cabin" "west" ,CHOICE-PROGRESS 110>)>
        <COND (,MD-PLATFORM <CHOICE "md.ferry-landing.go-south" "Go south to Floodgate Yard" "south" ,CHOICE-RETURN 85>)>
        <COND (<NOT ,MD-FERRY> <CHOICE "md.ferry-landing.go-west" "Go west to Signal Cabin" "west" ,CHOICE-PROGRESS 79>)>)
       (<EQUAL? ,HERE ,MD-SIGNAL-CABIN>
        <COND (<AND ,MD-FERRY <NOT ,MD-CREW>> <CHOICE "md.signal-cabin.clinic" "Send Inez and her crew to the clinic" "pull clinic lever" ,CHOICE-PROGRESS 121>)>
        <COND (<AND ,MD-FERRY <NOT ,MD-CREW>> <CHOICE "md.signal-cabin.market" "Send Inez and her crew to the market" "pull market lever" ,CHOICE-PROGRESS 120>)>
        <COND (,MD-CREW <CHOICE "md.signal-cabin.quay" "Check the manifest at the quay shelter" "south" ,CHOICE-PROGRESS 110>)>
        <COND (<NOT ,MD-FERRY> <CHOICE "md.signal-cabin.rescue" "Go to the ferry landing" "east" ,CHOICE-PROGRESS 110>)>
        <COND (<NOT <NOT ,MD-FERRY>> <CHOICE "md.signal-cabin.go-east" "Go east to Ferry Landing" "east" ,CHOICE-PROGRESS 79>)>
        <COND (<NOT ,MD-CREW> <CHOICE "md.signal-cabin.go-south" "Go south to Quay Shelter" "south" ,CHOICE-PROGRESS 79>)>)
       (<EQUAL? ,HERE ,MD-QUAY>
        <COND (<AND ,MD-CREW <NOT ,MD-MANIFEST-READ>> <CHOICE "md.quay.manifest" "Check the district names on Inez’s manifest" "read quay manifest" ,CHOICE-PROGRESS 120>)>
        <COND (<AND ,MD-FERRY <NOT ,MD-CREW>> <CHOICE "md.quay.signal" "Go to the signal cabin" "north" ,CHOICE-PROGRESS 110>)>
        <COND (<NOT ,MD-FERRY> <CHOICE "md.quay.stairs" "Return toward the ferry rescue" "east" ,CHOICE-PROGRESS 110>)>
        <COND (,MD-MANIFEST-READ <CHOICE "md.quay.footway" "Follow the footway to Triage Junction" "west" ,CHOICE-PROGRESS 110>)>
        <COND (<NOT <AND ,MD-FERRY <NOT ,MD-CREW>>> <CHOICE "md.quay.go-north" "Go north to Signal Cabin" "north" ,CHOICE-PROGRESS 79>)>
        <COND (<NOT <NOT ,MD-FERRY>> <CHOICE "md.quay.go-east" "Go east to River Stairs" "east" ,CHOICE-PROGRESS 79>)>
        <COND (<NOT ,MD-MANIFEST-READ> <CHOICE "md.quay.go-west" "Go west to Footway Arch" "west" ,CHOICE-PROGRESS 79>)>)
       (<EQUAL? ,HERE ,MD-FOOTWAY>
        <CHOICE "md.footway.sign" "Read the streets marked on the detour board" "read detour board" ,CHOICE-PROGRESS 93>
        <COND (,MD-MANIFEST-READ <CHOICE "md.footway.triage" "Go to Triage Junction" "west" ,CHOICE-PROGRESS 110>)>
        <COND (<NOT ,MD-MANIFEST-READ> <CHOICE "md.footway.quay" "Return to the quay shelter" "east" ,CHOICE-PROGRESS 110>)>
        <COND (<NOT <NOT ,MD-MANIFEST-READ>> <CHOICE "md.footway.go-east" "Go east to Quay Shelter" "east" ,CHOICE-PROGRESS 79>)>
        <COND (<NOT ,MD-MANIFEST-READ> <CHOICE "md.footway.go-west" "Go west to Triage Junction" "west" ,CHOICE-PROGRESS 79>)>)
       (<EQUAL? ,HERE ,MD-TRIAGE>
        <CHOICE "md.triage.board" "Check the crew and both roofs" "read incident board" ,CHOICE-PROGRESS 93>
        <COND (<NOT ,MD-MANIFEST-READ> <CHOICE "md.triage.manifest" "Go back for Inez’s manifest" "east" ,CHOICE-PROGRESS 115>)>
        <COND (<OR <NOT ,MD-CLINIC-REPORT> <AND <NOT <IN? ,MD-INSULATED-LINK ,WINNER>> <NOT ,MD-LINK>>> <CHOICE "md.triage.clinic" "Go to the clinic for the ward rescue or link" "north" ,CHOICE-PROGRESS 114>)>
        <COND (<OR <NOT ,MD-MARKET-REPORT> <AND <NOT <IN? ,MD-BUFFER-CELL ,WINNER>> <NOT ,MD-BUFFER>>> <CHOICE "md.triage.market" "Go to the market for the stallholders or cell" "west" ,CHOICE-PROGRESS 113>)>
        <COND (,MD-ROOFS <CHOICE "md.triage.heights" "Take the steps up to the Heights" "up" ,CHOICE-PROGRESS 111>)>
        <COND (<NOT <NOT ,MD-MANIFEST-READ>> <CHOICE "md.triage.go-east" "Go east to Footway Arch" "east" ,CHOICE-PROGRESS 79>)>
        <COND (<NOT <OR <NOT ,MD-CLINIC-REPORT> <AND <NOT <IN? ,MD-INSULATED-LINK ,WINNER>> <NOT ,MD-LINK>>>> <CHOICE "md.triage.go-north" "Go north to Ambulance Bay" "north" ,CHOICE-PROGRESS 79>)>
        <COND (<NOT <OR <NOT ,MD-MARKET-REPORT> <AND <NOT <IN? ,MD-BUFFER-CELL ,WINNER>> <NOT ,MD-BUFFER>>>> <CHOICE "md.triage.go-west" "Go west to Market Arcade" "west" ,CHOICE-PROGRESS 79>)>
        <COND (<AND ,MD-ROOFS <NOT ,MD-ROOFS>> <CHOICE "md.triage.go-up" "Go up to Heights Steps" "up" ,CHOICE-PROGRESS 79>)>)
       (<EQUAL? ,HERE ,MD-AMBULANCE-BAY>
        <COND (<AND <EQUAL? ,MD-CREW 1> <NOT ,MD-RAMP>> <CHOICE "md.ambulance-bay.intercom" "Ask Inez’s crew to raise the ramp" "use bay intercom" ,CHOICE-PROGRESS 120>)>
        <COND (<NOT ,MD-RAMP> <CHOICE "md.ambulance-bay.pump" "Raise the receiving ramp by hand" "turn hand pump" ,CHOICE-PROGRESS 119>)>
        <COND (<AND ,MD-RAMP <OR <NOT ,MD-CLINIC-REPORT> <AND <NOT <IN? ,MD-INSULATED-LINK ,WINNER>> <NOT ,MD-LINK>>>> <CHOICE "md.ambulance-bay.clinic" "Cross the open receiving ramp" "north" ,CHOICE-PROGRESS 110>)>
        <COND (,MD-CLINIC-REPORT <CHOICE "md.ambulance-bay.triage" "Return to Triage Junction" "south" ,CHOICE-PROGRESS 112>)>
        <COND (<NOT ,MD-CLINIC-REPORT> <CHOICE "md.ambulance-bay.go-south" "Go south to Triage Junction" "south" ,CHOICE-PROGRESS 79>)>
        <COND (<AND ,MD-RAMP <NOT <AND ,MD-RAMP <OR <NOT ,MD-CLINIC-REPORT> <AND <NOT <IN? ,MD-INSULATED-LINK ,WINNER>> <NOT ,MD-LINK>>>>>> <CHOICE "md.ambulance-bay.go-north" "Go north to Receiving Ramp" "north" ,CHOICE-PROGRESS 79>)>)
       (<EQUAL? ,HERE ,MD-RECEIVING-RAMP>
        <COND (<NOT ,MD-RAIL> <CHOICE "md.receiving-ramp.rail" "Check which side of the ramp has a guard" "examine ramp rail" ,CHOICE-PROGRESS 120>)>
        <COND (<OR <NOT ,MD-CLINIC-REPORT> <AND <NOT <IN? ,MD-INSULATED-LINK ,WINNER>> <NOT ,MD-LINK>>> <CHOICE "md.receiving-ramp.switch" "Go to the switch hall" "north" ,CHOICE-PROGRESS 110>)>
        <COND (,MD-CLINIC-REPORT <CHOICE "md.receiving-ramp.exit" "Walk down to the ambulance bay" "south" ,CHOICE-PROGRESS 112>)>
        <COND (<NOT ,MD-CLINIC-REPORT> <CHOICE "md.receiving-ramp.go-south" "Go south to Ambulance Bay" "south" ,CHOICE-PROGRESS 79>)>
        <COND (<NOT <OR <NOT ,MD-CLINIC-REPORT> <AND <NOT <IN? ,MD-INSULATED-LINK ,WINNER>> <NOT ,MD-LINK>>>> <CHOICE "md.receiving-ramp.go-north" "Go north to Switch Hall" "north" ,CHOICE-PROGRESS 79>)>)
       (<EQUAL? ,HERE ,MD-SWITCH-HALL>
        <COND (<NOT ,MD-WARD-CARD-READ> <CHOICE "md.switch-hall.card" "Read Mara’s evacuation instructions" "read ward card" ,CHOICE-PROGRESS 120>)>
        <COND (<AND ,MD-CLINIC <AND <NOT <IN? ,MD-INSULATED-LINK ,WINNER>> <NOT ,MD-LINK>>> <CHOICE "md.switch-hall.link" "Go to the linen store for the clinic link" "west" ,CHOICE-PROGRESS 116>)>
        <COND (<NOT ,MD-CLINIC-REPORT> <CHOICE "md.switch-hall.ward" "Go to the ward" "north" ,CHOICE-PROGRESS 114>)>
        <COND (,MD-CLINIC-REPORT <CHOICE "md.switch-hall.exit" "Return to the receiving ramp" "south" ,CHOICE-PROGRESS 113>)>
        <COND (<NOT ,MD-CLINIC-REPORT> <CHOICE "md.switch-hall.go-south" "Go south to Receiving Ramp" "south" ,CHOICE-PROGRESS 79>)>
        <COND (<NOT <AND ,MD-CLINIC <AND <NOT <IN? ,MD-INSULATED-LINK ,WINNER>> <NOT ,MD-LINK>>>> <CHOICE "md.switch-hall.go-west" "Go west to Linen Store" "west" ,CHOICE-PROGRESS 79>)>
        <COND (<NOT <NOT ,MD-CLINIC-REPORT>> <CHOICE "md.switch-hall.go-north" "Go north to Isolation Ward" "north" ,CHOICE-PROGRESS 79>)>)
       (<EQUAL? ,HERE ,MD-LINEN-STORE>
        <COND (<AND ,MD-CLINIC <NOT <FSET? ,MD-SUPPLY-CABINET ,OPENBIT>>> <CHOICE "md.linen-store.cabinet" "Open the clinic supply cabinet" "open supply cabinet" ,CHOICE-PROGRESS 120>)>
        <COND (<AND <FSET? ,MD-SUPPLY-CABINET ,OPENBIT> <IN? ,MD-INSULATED-LINK ,MD-SUPPLY-CABINET>> <CHOICE "md.linen-store.link" "Take the insulated link" "take insulated link" ,CHOICE-PROGRESS 120>)>
        <CHOICE "md.linen-store.switch" "Return to the switch hall" "east" ,CHOICE-PROGRESS 110>)
       (<EQUAL? ,HERE ,MD-CLINIC-WARD>
        <COND (<AND ,MD-RAIL <NOT ,MD-TROLLEY>> <CHOICE "md.clinic-ward.trolley" "Set the trolley catch" "push ward trolley" ,CHOICE-PROGRESS 120>)>
        <COND (<AND ,MD-TROLLEY ,MD-WARD-CARD-READ ,MD-MANIFEST-READ <NOT ,MD-CLINIC>> <CHOICE "md.clinic-ward.rescue" "Bring the patients upstairs" "rescue clinic patients" ,CHOICE-PROGRESS 120>)>
        <COND (<AND ,MD-CLINIC <AND <NOT <IN? ,MD-INSULATED-LINK ,WINNER>> <NOT ,MD-LINK>>> <CHOICE "md.clinic-ward.link" "Go back for the clinic link" "south" ,CHOICE-PROGRESS 117>)>
        <COND (<AND ,MD-CLINIC <NOT ,MD-CLINIC-REPORT>> <CHOICE "md.clinic-ward.roof" "Follow the patients up the roof stairs" "north" ,CHOICE-PROGRESS 113>)>
        <COND (,MD-CLINIC-REPORT <CHOICE "md.clinic-ward.exit" "Return to the switch hall" "south" ,CHOICE-PROGRESS 112>)>
        <COND (<NOT <OR <AND ,MD-CLINIC <AND <NOT <IN? ,MD-INSULATED-LINK ,WINNER>> <NOT ,MD-LINK>>> ,MD-CLINIC-REPORT>> <CHOICE "md.clinic-ward.go-south" "Go south to Switch Hall" "south" ,CHOICE-PROGRESS 79>)>
        <COND (<NOT <AND ,MD-CLINIC <NOT ,MD-CLINIC-REPORT>>> <CHOICE "md.clinic-ward.go-north" "Go north to Clinic Roof Stairs" "north" ,CHOICE-PROGRESS 79>)>)
       (<EQUAL? ,HERE ,MD-CLINIC-STAIRS>
        <COND (<AND ,MD-CLINIC <NOT ,MD-WARD-CALL>> <CHOICE "md.clinic-stairs.call" "Send the ward’s all-clear upstairs" "push ward repeater" ,CHOICE-PROGRESS 120>)>
        <COND (<AND ,MD-WARD-CALL <NOT ,MD-CLINIC-REPORT>> <CHOICE "md.clinic-stairs.roof" "Go up to the clinic roof" "north" ,CHOICE-PROGRESS 110>)>
        <COND (,MD-CLINIC-REPORT <CHOICE "md.clinic-stairs.exit" "Go down to the ward" "south" ,CHOICE-PROGRESS 112>)>
        <COND (<NOT ,MD-CLINIC-REPORT> <CHOICE "md.clinic-stairs.go-south" "Go south to Isolation Ward" "south" ,CHOICE-PROGRESS 79>)>
        <COND (<NOT <AND ,MD-WARD-CALL <NOT ,MD-CLINIC-REPORT>>> <CHOICE "md.clinic-stairs.go-north" "Go north to Clinic Roof" "north" ,CHOICE-PROGRESS 79>)>)
       (<EQUAL? ,HERE ,MD-CLINIC-ROOF>
        <CHOICE "md.clinic-roof.read" "Read the markings on the roof plate" "read roof plate" ,CHOICE-INVESTIGATE 92>
        <COND (<AND ,MD-WARD-CALL <NOT ,MD-CLINIC-REPORT>> <CHOICE "md.clinic-roof.plate" "Forward the clinic’s all-clear to the Heights" "use roof plate" ,CHOICE-PROGRESS 120>)>
        <CHOICE "md.clinic-roof.stairs" "Go down the clinic roof stairs" "south" ,CHOICE-PROGRESS 110>)
       (<EQUAL? ,HERE ,MD-MARKET-ARCADE>
        <COND (<NOT ,MD-LOAD> <CHOICE "md.market-arcade.loads" "Read how to brace the market cart" "read load board" ,CHOICE-PROGRESS 120>)>
        <COND (<OR <NOT ,MD-MARKET-REPORT> <AND <NOT <IN? ,MD-BUFFER-CELL ,WINNER>> <NOT ,MD-BUFFER>>> <CHOICE "md.market-arcade.court" "Go to the service court" "north" ,CHOICE-PROGRESS 110>)>
        <COND (,MD-MARKET-REPORT <CHOICE "md.market-arcade.triage" "Return to Triage Junction" "east" ,CHOICE-PROGRESS 112>)>
        <COND (<NOT ,MD-MARKET-REPORT> <CHOICE "md.market-arcade.go-east" "Go east to Triage Junction" "east" ,CHOICE-PROGRESS 79>)>
        <COND (<NOT <OR <NOT ,MD-MARKET-REPORT> <AND <NOT <IN? ,MD-BUFFER-CELL ,WINNER>> <NOT ,MD-BUFFER>>>> <CHOICE "md.market-arcade.go-north" "Go north to Service Court" "north" ,CHOICE-PROGRESS 79>)>)
       (<EQUAL? ,HERE ,MD-SERVICE-COURT>
        <COND (<AND <NOT ,MD-CART> <IN? ,MD-WHEEL-CHOCK ,WINNER>> <CHOICE "md.service-court.chock" "Seat the chock under the cart" "put wheel chock under market cart" ,CHOICE-PROGRESS 120>)>
        <COND (<AND ,MD-LOAD <NOT ,MD-CART> <OR <EQUAL? ,MD-CREW 2> <IN? ,MD-WHEEL-CHOCK ,MD-MARKET-CART>>> <CHOICE "md.service-court.brake" "Release the cart brake while its load is held" "pull cart brake" ,CHOICE-PROGRESS 119>)>
        <COND (<AND <NOT ,MD-CART> <NOT <EQUAL? ,MD-CREW 2>> <NOT <IN? ,MD-WHEEL-CHOCK ,WINNER>> <NOT <IN? ,MD-WHEEL-CHOCK ,MD-MARKET-CART>>> <CHOICE "md.service-court.tool" "Fetch a wheel chock from the tool stall" "west" ,CHOICE-PROGRESS 110>)>
        <COND (<AND ,MD-CART <OR <NOT ,MD-MARKET-REPORT> <AND <NOT <IN? ,MD-BUFFER-CELL ,WINNER>> <NOT ,MD-BUFFER>>>> <CHOICE "md.service-court.passage" "Follow the cleared stock passage" "north" ,CHOICE-PROGRESS 110>)>
        <COND (,MD-MARKET-REPORT <CHOICE "md.service-court.exit" "Go back to the market arcade" "south" ,CHOICE-PROGRESS 112>)>
        <COND (<NOT ,MD-MARKET-REPORT> <CHOICE "md.service-court.go-south" "Go south to Market Arcade" "south" ,CHOICE-PROGRESS 79>)>
        <COND (<NOT <AND <NOT ,MD-CART> <NOT <EQUAL? ,MD-CREW 2>> <NOT <IN? ,MD-WHEEL-CHOCK ,WINNER>> <NOT <IN? ,MD-WHEEL-CHOCK ,MD-MARKET-CART>>>> <CHOICE "md.service-court.go-west" "Go west to Tool Stall" "west" ,CHOICE-PROGRESS 79>)>
        <COND (<AND ,MD-CART <NOT <AND ,MD-CART <OR <NOT ,MD-MARKET-REPORT> <AND <NOT <IN? ,MD-BUFFER-CELL ,WINNER>> <NOT ,MD-BUFFER>>>>>> <CHOICE "md.service-court.go-north" "Go north to Stock Passage" "north" ,CHOICE-PROGRESS 79>)>)
       (<EQUAL? ,HERE ,MD-TOOL-STALL>
        <CHOICE "md.tool-stall.court" "Take the chock to the service court" "east" ,CHOICE-PROGRESS 110>)
       (<EQUAL? ,HERE ,MD-STOCK-PASSAGE>
        <COND (<NOT ,MD-AWNING> <CHOICE "md.stock-passage.strap" "Tie the loose awning back" "pull awning strap" ,CHOICE-PROGRESS 120>)>
        <COND (<OR <NOT ,MD-MARKET-REPORT> <AND <NOT <IN? ,MD-BUFFER-CELL ,WINNER>> <NOT ,MD-BUFFER>>> <CHOICE "md.stock-passage.hall" "Follow the clear path to the market hall" "north" ,CHOICE-PROGRESS 110>)>
        <COND (,MD-MARKET-REPORT <CHOICE "md.stock-passage.exit" "Go back to the service court" "south" ,CHOICE-PROGRESS 112>)>
        <COND (<NOT ,MD-MARKET-REPORT> <CHOICE "md.stock-passage.go-south" "Go south to Service Court" "south" ,CHOICE-PROGRESS 79>)>
        <COND (<NOT <OR <NOT ,MD-MARKET-REPORT> <AND <NOT <IN? ,MD-BUFFER-CELL ,WINNER>> <NOT ,MD-BUFFER>>>> <CHOICE "md.stock-passage.go-north" "Go north to Market Hall" "north" ,CHOICE-PROGRESS 79>)>)
       (<EQUAL? ,HERE ,MD-MARKET-HALL>
        <COND (<NOT ,MD-BENCH> <CHOICE "md.market-hall.bench" "Set the bench beneath the stalled vendors" "push rescue bench" ,CHOICE-PROGRESS 120>)>
        <COND (<AND ,MD-AWNING ,MD-BENCH ,MD-MANIFEST-READ <NOT ,MD-MARKET>> <CHOICE "md.market-hall.rescue" "Help the stallholders down" "rescue stallholders" ,CHOICE-PROGRESS 120>)>
        <COND (<AND ,MD-MARKET <AND <NOT <IN? ,MD-BUFFER-CELL ,WINNER>> <NOT ,MD-BUFFER>>> <CHOICE "md.market-hall.cell" "Go to the cold store for the buffer cell" "west" ,CHOICE-PROGRESS 117>)>
        <COND (<AND ,MD-MARKET <NOT ,MD-MARKET-REPORT>> <CHOICE "md.market-hall.roof" "Go to the market roof to signal" "north" ,CHOICE-PROGRESS 113>)>
        <COND (,MD-MARKET-REPORT <CHOICE "md.market-hall.exit" "Go back to the stock passage" "south" ,CHOICE-PROGRESS 112>)>
        <COND (<NOT ,MD-MARKET-REPORT> <CHOICE "md.market-hall.go-south" "Go south to Stock Passage" "south" ,CHOICE-PROGRESS 79>)>
        <COND (<NOT <AND ,MD-MARKET <AND <NOT <IN? ,MD-BUFFER-CELL ,WINNER>> <NOT ,MD-BUFFER>>>> <CHOICE "md.market-hall.go-west" "Go west to Cold Store" "west" ,CHOICE-PROGRESS 79>)>
        <COND (<NOT <AND ,MD-MARKET <NOT ,MD-MARKET-REPORT>>> <CHOICE "md.market-hall.go-north" "Go north to Market Roof" "north" ,CHOICE-PROGRESS 79>)>)
       (<EQUAL? ,HERE ,MD-COLD-STORE>
        <COND (<AND ,MD-MARKET <NOT <FSET? ,MD-BATTERY-LOCKER ,OPENBIT>>> <CHOICE "md.cold-store.locker" "Open the battery locker" "open battery locker" ,CHOICE-PROGRESS 120>)>
        <COND (<AND <FSET? ,MD-BATTERY-LOCKER ,OPENBIT> <IN? ,MD-BUFFER-CELL ,MD-BATTERY-LOCKER>> <CHOICE "md.cold-store.cell" "Take the charged buffer cell" "take buffer cell" ,CHOICE-PROGRESS 120>)>
        <CHOICE "md.cold-store.hall" "Go back to the market hall" "east" ,CHOICE-PROGRESS 110>)
       (<EQUAL? ,HERE ,MD-MARKET-ROOF>
        <COND (<AND ,MD-MARKET <NOT ,MD-MARKET-REPORT>> <CHOICE "md.market-roof.beacon" "Send the market’s all-clear to the Heights" "pull roof beacon" ,CHOICE-PROGRESS 120>)>
        <CHOICE "md.market-roof.hall" "Go back to the market hall" "south" ,CHOICE-PROGRESS 110>)
       (<EQUAL? ,HERE ,MD-HEIGHTS-STEPS>
        <COND (<NOT ,MD-LEDGER> <CHOICE "md.heights-steps.ledger" "Read where the district parts fit" "read circuit ledger" ,CHOICE-PROGRESS 120>)>
        <CHOICE "md.heights-steps.booster" "Go to the booster gallery" "north" ,CHOICE-PROGRESS 110>
        <CHOICE "md.heights-steps.go-down" "Go down to Triage Junction" "down" ,CHOICE-PROGRESS 79>)
       (<EQUAL? ,HERE ,MD-BOOSTER-GALLERY>
        <COND (<AND <NOT ,MD-LINK> ,MD-LEDGER <IN? ,MD-INSULATED-LINK ,WINNER>> <CHOICE "md.booster-gallery.link" "Seat the clinic’s insulated link" "put insulated link in booster mount" ,CHOICE-PROGRESS 120>)>
        <COND (<NOT ,MD-BUFFER> <CHOICE "md.booster-gallery.buffer" "Go to the accumulator hall" "north" ,CHOICE-PROGRESS 110>)>
        <CHOICE "md.booster-gallery.go-south" "Go south to Heights Steps" "south" ,CHOICE-PROGRESS 79>
        <COND (<NOT <NOT ,MD-BUFFER>> <CHOICE "md.booster-gallery.go-north" "Go north to Accumulator Hall" "north" ,CHOICE-PROGRESS 79>)>
        <CHOICE "md.booster-gallery.go-east" "Go east to Heights Lookout" "east" ,CHOICE-PROGRESS 79>)
       (<EQUAL? ,HERE ,MD-ACCUMULATOR>
        <COND (<AND <NOT ,MD-BUFFER> ,MD-LEDGER <IN? ,MD-BUFFER-CELL ,WINNER>> <CHOICE "md.accumulator.cell" "Seat the market’s buffer cell" "put buffer cell in buffer socket" ,CHOICE-PROGRESS 120>)>
        <COND (,MD-BUFFER <CHOICE "md.accumulator.lookout" "Go to the lookout to hear both crews" "north" ,CHOICE-PROGRESS 110>)>
        <CHOICE "md.accumulator.go-south" "Go south to Booster Gallery" "south" ,CHOICE-PROGRESS 79>
        <COND (<NOT ,MD-BUFFER> <CHOICE "md.accumulator.go-north" "Go north to Heights Lookout" "north" ,CHOICE-PROGRESS 79>)>)
       (<EQUAL? ,HERE ,MD-LOOKOUT>
        <COND (<AND ,MD-LINK ,MD-BUFFER <NOT ,MD-HORN>> <CHOICE "md.lookout.horn" "Listen for both roofs to answer" "listen to crossover horn" ,CHOICE-PROGRESS 120>)>
        <COND (,MD-HORN <CHOICE "md.lookout.transfer" "Go to the transfer house" "north" ,CHOICE-PROGRESS 110>)>
        <CHOICE "md.lookout.go-south" "Go south to Accumulator Hall" "south" ,CHOICE-PROGRESS 79>
        <CHOICE "md.lookout.go-west" "Go west to Booster Gallery" "west" ,CHOICE-PROGRESS 79>
        <COND (<NOT ,MD-HORN> <CHOICE "md.lookout.go-north" "Go north to Transfer House" "north" ,CHOICE-PROGRESS 79>)>)
       (<EQUAL? ,HERE ,MD-TRANSFER-HOUSE>
        <COND (<AND ,MD-HORN <NOT ,MD-TRANSFER>> <CHOICE "md.transfer-house.drum" "Transfer the circuit to the main feeder" "turn transfer drum" ,CHOICE-PROGRESS 120>)>
        <COND (,MD-TRANSFER <CHOICE "md.transfer-house.line" "Go to the line walk" "east" ,CHOICE-PROGRESS 110>)>
        <CHOICE "md.transfer-house.go-south" "Go south to Heights Lookout" "south" ,CHOICE-PROGRESS 79>
        <COND (<NOT ,MD-TRANSFER> <CHOICE "md.transfer-house.go-east" "Go east to Line Walk" "east" ,CHOICE-PROGRESS 79>)>)
       (<EQUAL? ,HERE ,MD-LINE-WALK>
        <COND (<AND ,MD-TRANSFER <NOT ,MD-LATCH>> <CHOICE "md.line-walk.latch" "Lift the latch to open the feeder path" "pull inspection latch" ,CHOICE-PROGRESS 120>)>
        <COND (,MD-LATCH <CHOICE "md.line-walk.feeder" "Go to the feeder landing" "east" ,CHOICE-PROGRESS 110>)>
        <CHOICE "md.line-walk.go-west" "Go west to Transfer House" "west" ,CHOICE-PROGRESS 79>
        <COND (<AND ,MD-LATCH <NOT ,MD-LATCH>> <CHOICE "md.line-walk.go-east" "Go east to Feeder Landing" "east" ,CHOICE-PROGRESS 79>)>)
       (<EQUAL? ,HERE ,MD-FEEDER-LANDING>
        <COND (<NOT ,MD-CLEAR> <CHOICE "md.feeder-landing.handset" "Send clearance down to the relay" "use feeder handset" ,CHOICE-PROGRESS 120>)>
        <COND (,MD-CLEAR <CHOICE "md.feeder-landing.relay" "Go down to the relay console" "down" ,CHOICE-PROGRESS 110>)>
        <CHOICE "md.feeder-landing.go-west" "Go west to Line Walk" "west" ,CHOICE-PROGRESS 79>
        <COND (<AND ,MD-CLEAR <NOT ,MD-CLEAR>> <CHOICE "md.feeder-landing.go-down" "Go down to the relay" "down" ,CHOICE-PROGRESS 79>)>)>
 <COND (<AND <NOT ,MD-LINE> <IN? ,MD-FERRY-HOOK ,HERE>>
        <CHOICE "md.pickup.ferry-hook" "Pick up the ferry hook" "take ferry hook" ,CHOICE-PROGRESS 125>)>
 <COND (<AND <NOT ,MD-CART> <IN? ,MD-WHEEL-CHOCK ,HERE>>
        <CHOICE "md.pickup.wheel-chock" "Pick up the wheel chock" "take wheel chock" ,CHOICE-PROGRESS 125>)>
 <COND (<AND <NOT ,MD-LINK> <IN? ,MD-INSULATED-LINK ,HERE>>
        <CHOICE "md.pickup.insulated-link" "Pick up the insulated link" "take insulated link" ,CHOICE-PROGRESS 125>)>
 <COND (<AND <NOT ,MD-BUFFER> <IN? ,MD-BUFFER-CELL ,HERE>>
        <CHOICE "md.pickup.buffer-cell" "Pick up the buffer cell" "take buffer cell" ,CHOICE-PROGRESS 125>)>>
