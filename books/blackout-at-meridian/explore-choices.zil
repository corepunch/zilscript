;"Typed and companion play share the same links and object actions."

<ROUTINE MD-EXTRA-CHOICES ()
 <COND
       (<EQUAL? ,HERE ,MD-X-TIDE-ARCADE>
        <CHOICE "mdx.x-tide-arcade.east" "Go east to Net Loft" "east" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-tide-arcade.north" "Go north to Drowned Reading Room" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-tide-arcade.up" "Go up to the river stairs" "up" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-tide-arcade.bollard" "Push mooring bollard" "push mooring bollard" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-tide-arcade.chain" "Pull mooring chain" "pull mooring chain" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-NET-LOFT>
        <CHOICE "mdx.x-net-loft.west" "Go west to Tide Arcade" "west" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-net-loft.north" "Go north to Eel Steps" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-net-loft.frame" "Search knot frame" "search knot frame" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-net-loft.scoop" "Smell salt scoop" "smell salt scoop" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-DROWNED-READING-ROOM>
        <CHOICE "mdx.x-drowned-reading-room.south" "Go south to Tide Arcade" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-drowned-reading-room.east" "Go east to Eel Steps" "east" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-drowned-reading-room.north" "Go north to Ropewalk" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-drowned-reading-room.slate" "Read tide slate" "read tide slate" ,CHOICE-INVESTIGATE 83>
        <COND (<OR <IN? ,MD-X-STAMP ,HERE> <IN? ,MD-X-STAMP ,WINNER>>
               <CHOICE "mdx.x-drowned-reading-room.stamp" "Push return stamp" "push return stamp" ,CHOICE-INVESTIGATE 83>)>
        <COND (<IN? ,MD-X-STAMP ,HERE> <CHOICE "mdx.x-drowned-reading-room.take" "Take the return stamp" "take return stamp" ,CHOICE-INVESTIGATE 84>)>)
       (<EQUAL? ,HERE ,MD-X-EEL-STEPS>
        <CHOICE "mdx.x-eel-steps.south" "Go south to Net Loft" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-eel-steps.west" "Go west to Drowned Reading Room" "west" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-eel-steps.north" "Go north to Sluice Kitchen" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-eel-steps.pointer" "Push depth pointer" "push depth pointer" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-eel-steps.ladder" "Pull iron ladder" "pull iron ladder" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-ROPEWALK>
        <CHOICE "mdx.x-ropewalk.south" "Go south to Drowned Reading Room" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-ropewalk.east" "Go east to Sluice Kitchen" "east" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-ropewalk.north" "Go north to Marker Balcony" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-ropewalk.cradle" "Turn bobbin cradle" "turn bobbin cradle" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-ropewalk.mat" "Pull tar mat" "pull tar mat" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-SLUICE-KITCHEN>
        <CHOICE "mdx.x-sluice-kitchen.south" "Go south to Eel Steps" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-sluice-kitchen.west" "Go west to Ropewalk" "west" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-sluice-kitchen.north" "Go north to Pump Walk" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-sluice-kitchen.kettle" "Listen to tin kettle" "listen to tin kettle" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-sluice-kitchen.tin" "Open biscuit tin" "open biscuit tin" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-MARKER-BALCONY>
        <CHOICE "mdx.x-marker-balcony.south" "Go south to Ropewalk" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-marker-balcony.east" "Go east to Pump Walk" "east" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-marker-balcony.vane" "Turn sight vane" "turn sight vane" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-marker-balcony.clapper" "Pull wooden clapper" "pull wooden clapper" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-PUMP-WALK>
        <CHOICE "mdx.x-pump-walk.south" "Go south to Sluice Kitchen" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-pump-walk.west" "Go west to Marker Balcony" "west" ,CHOICE-RETURN 80>
        <COND (,MD-X-RIVER-OPEN <CHOICE "mdx.x-pump-walk.north" "Take the open crossing north" "north" ,CHOICE-RETURN 80>)>
        <COND (<AND ,MD-X-RIVER-READY <NOT ,MD-X-RIVER-OPEN> ,MD-PLATFORM> <CHOICE "mdx.x-pump-walk.footbolt" "Open the river route crossing" "pull red footbolt" ,CHOICE-PROGRESS 100>)>
        <CHOICE "mdx.x-pump-walk.inspect-crossing" "Examine the red footbolt" "examine red footbolt" ,CHOICE-INVESTIGATE 84>
        <CHOICE "mdx.x-pump-walk.basket" "Search wicker basket" "search wicker basket" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-RAIN-PORCH>
        <CHOICE "mdx.x-rain-porch.east" "Go east to Night Pharmacy" "east" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-rain-porch.north" "Go north to Children's Hall" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-rain-porch.west" "Go west to the ambulance bay" "west" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-rain-porch.bowl" "Push dosing bowl" "push dosing bowl" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-rain-porch.scraper" "Rub boot scraper" "rub boot scraper" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-NIGHT-PHARMACY>
        <CHOICE "mdx.x-night-pharmacy.west" "Go west to Rain Porch" "west" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-night-pharmacy.north" "Go north to Toy Repair Room" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-night-pharmacy.pharmstamp" "Push supply stamp" "push supply stamp" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-night-pharmacy.orders" "Open order box" "open order box" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-CHILDRENS-HALL>
        <CHOICE "mdx.x-childrens-hall.south" "Go south to Rain Porch" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-childrens-hall.east" "Go east to Toy Repair Room" "east" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-childrens-hall.north" "Go north to Quiet Stair" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-childrens-hall.heightmarks" "Read height marks" "read height marks" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-childrens-hall.nursebutton" "Push call button" "push call button" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-TOY-REPAIR-ROOM>
        <CHOICE "mdx.x-toy-repair-room.south" "Go south to Night Pharmacy" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-toy-repair-room.west" "Go west to Children's Hall" "west" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-toy-repair-room.north" "Go north to Recovery Nook" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-toy-repair-room.toytram" "Push wooden tram" "push wooden tram" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-toy-repair-room.springtin" "Open spring tin" "open spring tin" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-QUIET-STAIR>
        <CHOICE "mdx.x-quiet-stair.south" "Go south to Children's Hall" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-quiet-stair.east" "Go east to Recovery Nook" "east" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-quiet-stair.north" "Go north to Boiler Walk" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-quiet-stair.plan" "Read evacuation plan" "read evacuation plan" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-quiet-stair.hood" "Turn hooded lamp" "turn hooded lamp" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-RECOVERY-NOOK>
        <CHOICE "mdx.x-recovery-nook.south" "Go south to Toy Repair Room" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-recovery-nook.west" "Go west to Quiet Stair" "west" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-recovery-nook.north" "Go north to Roof Annex" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-recovery-nook.bedroll" "Search bedroll stand" "search bedroll stand" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-recovery-nook.hummingmug" "Listen to humming mug" "listen to humming mug" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-BOILER-WALK>
        <CHOICE "mdx.x-boiler-walk.south" "Go south to Quiet Stair" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-boiler-walk.east" "Go east to Roof Annex" "east" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-boiler-walk.gong" "Knock on spill gong" "knock on spill gong" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-boiler-walk.ribbon" "Pull pressure ribbon" "pull pressure ribbon" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-ROOF-ANNEX>
        <CHOICE "mdx.x-roof-annex.south" "Go south to Recovery Nook" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-roof-annex.west" "Go west to Boiler Walk" "west" ,CHOICE-RETURN 80>
        <COND (,MD-X-CLINIC-OPEN <CHOICE "mdx.x-roof-annex.east" "Take the open crossing east" "east" ,CHOICE-RETURN 80>)>
        <COND (<AND ,MD-X-CLINIC-READY <NOT ,MD-X-CLINIC-OPEN> ,MD-CLINIC-REPORT> <CHOICE "mdx.x-roof-annex.slider" "Open the clinic wing crossing" "push roof slider" ,CHOICE-PROGRESS 100>)>
        <CHOICE "mdx.x-roof-annex.inspect-crossing" "Examine the roof slider" "examine roof slider" ,CHOICE-INVESTIGATE 84>
        <CHOICE "mdx.x-roof-annex.folded" "Open folded stretcher" "open folded stretcher" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-SIGN-RAIL>
        <CHOICE "mdx.x-sign-rail.east" "Go east to Dyer's Balcony" "east" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-sign-rail.north" "Go north to Invoice Bridge" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-sign-rail.down" "Go down to the market arcade" "down" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-sign-rail.pricewheel" "Turn price wheel" "turn price wheel" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-sign-rail.shopsign" "Pull painted sign" "pull painted sign" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-DYERS-BALCONY>
        <CHOICE "mdx.x-dyers-balcony.west" "Go west to Sign Rail" "west" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-dyers-balcony.north" "Go north to Pigeon Eaves" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-dyers-balcony.dyerack" "Pull dye rack" "pull dye rack" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-dyers-balcony.corktray" "Search cork tray" "search cork tray" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-INVOICE-BRIDGE>
        <CHOICE "mdx.x-invoice-bridge.south" "Go south to Sign Rail" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-invoice-bridge.east" "Go east to Pigeon Eaves" "east" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-invoice-bridge.north" "Go north to Packing Nursery" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-invoice-bridge.carbonbook" "Read carbon book" "read carbon book" ,CHOICE-INVESTIGATE 83>
        <COND (<OR <IN? ,MD-X-PAPERWEIGHT ,HERE> <IN? ,MD-X-PAPERWEIGHT ,WINNER>>
               <CHOICE "mdx.x-invoice-bridge.paperweight" "Push brass paperweight" "push brass paperweight" ,CHOICE-INVESTIGATE 83>)>
        <COND (<IN? ,MD-X-PAPERWEIGHT ,HERE> <CHOICE "mdx.x-invoice-bridge.take" "Take the brass paperweight" "take brass paperweight" ,CHOICE-INVESTIGATE 84>)>)
       (<EQUAL? ,HERE ,MD-X-PIGEON-EAVES>
        <CHOICE "mdx.x-pigeon-eaves.south" "Go south to Dyer's Balcony" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-pigeon-eaves.west" "Go west to Invoice Bridge" "west" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-pigeon-eaves.north" "Go north to Bakery Flue" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-pigeon-eaves.birdbowl" "Push bird bowl" "push bird bowl" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-pigeon-eaves.flute" "Listen to rain flute" "listen to rain flute" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-PACKING-NURSERY>
        <CHOICE "mdx.x-packing-nursery.south" "Go south to Invoice Bridge" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-packing-nursery.east" "Go east to Bakery Flue" "east" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-packing-nursery.north" "Go north to Broker's Landing" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-packing-nursery.sieve" "Search seed sieve" "search seed sieve" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-packing-nursery.reel" "Turn twine reel" "turn twine reel" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-BAKERY-FLUE>
        <CHOICE "mdx.x-bakery-flue.south" "Go south to Pigeon Eaves" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-bakery-flue.west" "Go west to Packing Nursery" "west" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-bakery-flue.north" "Go north to Cold Gallery" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-bakery-flue.peel" "Pull cooling peel" "pull cooling peel" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-bakery-flue.timer" "Turn brick timer" "turn brick timer" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-BROKERS-LANDING>
        <CHOICE "mdx.x-brokers-landing.south" "Go south to Packing Nursery" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-brokers-landing.east" "Go east to Cold Gallery" "east" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-brokers-landing.whistle" "Use trade whistle" "use trade whistle" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-brokers-landing.barrow" "Push fruit barrow" "push fruit barrow" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-COLD-GALLERY>
        <CHOICE "mdx.x-cold-gallery.south" "Go south to Bakery Flue" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-cold-gallery.west" "Go west to Broker's Landing" "west" ,CHOICE-RETURN 80>
        <COND (,MD-X-MARKET-OPEN <CHOICE "mdx.x-cold-gallery.north" "Take the open crossing north" "north" ,CHOICE-RETURN 80>)>
        <COND (<AND ,MD-X-MARKET-READY <NOT ,MD-X-MARKET-OPEN> ,MD-MARKET> <CHOICE "mdx.x-cold-gallery.coldcatch" "Open the market galleries crossing" "pull painted catch" ,CHOICE-PROGRESS 100>)>
        <CHOICE "mdx.x-cold-gallery.inspect-crossing" "Examine the painted catch" "examine painted catch" ,CHOICE-INVESTIGATE 84>
        <COND (<IN? ,MD-X-PAPERWEIGHT ,WINNER>
               <CHOICE "mdx.x-cold-gallery.aid" "Hold the cloth down with the brass pear" "put brass paperweight on frost cloth" ,CHOICE-INVESTIGATE 85>)>
        <CHOICE "mdx.x-cold-gallery.cloth" "Pull frost cloth" "pull frost cloth" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-COVERED-CUT>
        <CHOICE "mdx.x-covered-cut.east" "Go east to Notice Vault" "east" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-covered-cut.north" "Go north to Listening Post" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-covered-cut.up" "Go up to the footway" "up" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-covered-cut.wallchart" "Read wall chart" "read wall chart" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-covered-cut.dripcan" "Listen to drip can" "listen to drip can" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-NOTICE-VAULT>
        <CHOICE "mdx.x-notice-vault.west" "Go west to Covered Cut" "west" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-notice-vault.north" "Go north to Pocket Garden" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-notice-vault.pledge" "Read pledge board" "read pledge board" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-notice-vault.glass" "Search brass magnifier" "search brass magnifier" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-LISTENING-POST>
        <CHOICE "mdx.x-listening-post.south" "Go south to Covered Cut" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-listening-post.east" "Go east to Pocket Garden" "east" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-listening-post.north" "Go north to Tea Corner" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-listening-post.trumpet" "Listen to ear trumpet" "listen to ear trumpet" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-listening-post.gaugedrum" "Turn gauge drum" "turn gauge drum" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-POCKET-GARDEN>
        <CHOICE "mdx.x-pocket-garden.south" "Go south to Notice Vault" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-pocket-garden.west" "Go west to Listening Post" "west" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-pocket-garden.north" "Go north to Coat Ramp" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-pocket-garden.planter" "Search stone planter" "search stone planter" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-pocket-garden.pinwheel" "Turn pottery pinwheel" "turn pottery pinwheel" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-TEA-CORNER>
        <CHOICE "mdx.x-tea-corner.south" "Go south to Listening Post" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-tea-corner.east" "Go east to Coat Ramp" "east" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-tea-corner.north" "Go north to Junction Shelter" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-tea-corner.thermos" "Open tea thermos" "open tea thermos" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-tea-corner.cup" "Search chalk cup" "search chalk cup" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-COAT-RAMP>
        <CHOICE "mdx.x-coat-ramp.south" "Go south to Pocket Garden" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-coat-ramp.west" "Go west to Tea Corner" "west" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-coat-ramp.tags" "Read tag rail" "read tag rail" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-coat-ramp.rug" "Pull drip rug" "pull drip rug" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-JUNCTION-SHELTER>
        <CHOICE "mdx.x-junction-shelter.south" "Go south to Tea Corner" "south" ,CHOICE-RETURN 80>
        <COND (,MD-X-CIVIC-OPEN <CHOICE "mdx.x-junction-shelter.north" "Take the open crossing north" "north" ,CHOICE-RETURN 80>)>
        <COND (<AND ,MD-X-CIVIC-READY <NOT ,MD-X-CIVIC-OPEN>> <CHOICE "mdx.x-junction-shelter.shelterbar" "Open the shelter route crossing" "pull shelter bar" ,CHOICE-PROGRESS 100>)>
        <CHOICE "mdx.x-junction-shelter.inspect-crossing" "Examine the shelter bar" "examine shelter bar" ,CHOICE-INVESTIGATE 84>
        <COND (<IN? ,MD-X-STAMP ,WINNER>
               <CHOICE "mdx.x-junction-shelter.aid" "Leave the return stamp with the shelter tally" "put return stamp on tally tray" ,CHOICE-INVESTIGATE 85>)>
        <CHOICE "mdx.x-junction-shelter.tally" "Search tally tray" "search tally tray" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-BELL-SHELF>
        <CHOICE "mdx.x-bell-shelf.east" "Go east to Survey Loft" "east" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-bell-shelf.north" "Go north to Insulator Maze" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-bell-shelf.down" "Go down to the heights steps" "down" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-bell-shelf.pegbell" "Knock on peg bell" "knock on peg bell" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-bell-shelf.baffle" "Pull felt baffle" "pull felt baffle" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-SURVEY-LOFT>
        <CHOICE "mdx.x-survey-loft.west" "Go west to Bell Shelf" "west" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-survey-loft.north" "Go north to Watch Alcove" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-survey-loft.surveytab" "Read survey tablet" "read survey tablet" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-survey-loft.prism" "Turn wind prism" "turn wind prism" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-INSULATOR-MAZE>
        <CHOICE "mdx.x-insulator-maze.south" "Go south to Bell Shelf" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-insulator-maze.east" "Go east to Watch Alcove" "east" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-insulator-maze.north" "Go north to Lightning Cloister" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-insulator-maze.comb" "Knock on ceramic comb" "knock on ceramic comb" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-insulator-maze.sparkjar" "Listen to spark jar" "listen to spark jar" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-WATCH-ALCOVE>
        <CHOICE "mdx.x-watch-alcove.south" "Go south to Survey Loft" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-watch-alcove.west" "Go west to Insulator Maze" "west" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-watch-alcove.north" "Go north to Siren Landing" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-watch-alcove.chronometer" "Listen to rain chronometer" "listen to rain chronometer" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-watch-alcove.signalcup" "Turn signal cup" "turn signal cup" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-LIGHTNING-CLOISTER>
        <CHOICE "mdx.x-lightning-cloister.south" "Go south to Insulator Maze" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-lightning-cloister.east" "Go east to Siren Landing" "east" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-lightning-cloister.north" "Go north to Counter Landing" "north" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-lightning-cloister.monitor" "Read crack monitor" "read crack monitor" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-lightning-cloister.shield" "Knock on thunder shield" "knock on thunder shield" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-SIREN-LANDING>
        <CHOICE "mdx.x-siren-landing.south" "Go south to Watch Alcove" "south" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-siren-landing.west" "Go west to Lightning Cloister" "west" ,CHOICE-RETURN 80>
        <CHOICE "mdx.x-siren-landing.shutterflag" "Pull shutter flag" "pull shutter flag" ,CHOICE-INVESTIGATE 83>
        <CHOICE "mdx.x-siren-landing.reed" "Listen to tuning reed" "listen to tuning reed" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-X-COUNTER-LANDING>
        <CHOICE "mdx.x-counter-landing.south" "Go south to Lightning Cloister" "south" ,CHOICE-RETURN 80>
        <COND (,MD-X-HEIGHTS-OPEN <CHOICE "mdx.x-counter-landing.down" "Take the open crossing down" "down" ,CHOICE-RETURN 80>)>
        <COND (<AND ,MD-X-HEIGHTS-READY <NOT ,MD-X-HEIGHTS-OPEN> ,MD-TRANSFER> <CHOICE "mdx.x-counter-landing.dog" "Open the heights lofts crossing" "turn gate dog" ,CHOICE-PROGRESS 100>)>
        <CHOICE "mdx.x-counter-landing.inspect-crossing" "Examine the gate dog" "examine gate dog" ,CHOICE-INVESTIGATE 84>
        <CHOICE "mdx.x-counter-landing.capstan" "Turn spare capstan" "turn spare capstan" ,CHOICE-INVESTIGATE 83>)
       (<EQUAL? ,HERE ,MD-RIVER-STAIRS>
        <CHOICE "mdx.river-stairs.down" "Explore toward Tide Arcade" "down" ,CHOICE-INVESTIGATE 46>)
       (<EQUAL? ,HERE ,MD-PUMP-STORE>
        <COND (,MD-X-RIVER-OPEN <CHOICE "mdx.pump-store.south" "Explore toward Pump Walk" "south" ,CHOICE-INVESTIGATE 46>)>)
       (<EQUAL? ,HERE ,MD-AMBULANCE-BAY>
        <CHOICE "mdx.ambulance-bay.east" "Explore toward Rain Porch" "east" ,CHOICE-INVESTIGATE 46>)
       (<EQUAL? ,HERE ,MD-CLINIC-ROOF>
        <COND (,MD-X-CLINIC-OPEN <CHOICE "mdx.clinic-roof.west" "Explore toward Roof Annex" "west" ,CHOICE-INVESTIGATE 46>)>)
       (<EQUAL? ,HERE ,MD-MARKET-ARCADE>
        <CHOICE "mdx.market-arcade.up" "Explore toward Sign Rail" "up" ,CHOICE-INVESTIGATE 46>)
       (<EQUAL? ,HERE ,MD-COLD-STORE>
        <COND (,MD-X-MARKET-OPEN <CHOICE "mdx.cold-store.south" "Explore toward Cold Gallery" "south" ,CHOICE-INVESTIGATE 46>)>)
       (<EQUAL? ,HERE ,MD-FOOTWAY>
        <CHOICE "mdx.footway.down" "Explore toward Covered Cut" "down" ,CHOICE-INVESTIGATE 46>)
       (<EQUAL? ,HERE ,MD-TRIAGE>
        <COND (,MD-X-CIVIC-OPEN <CHOICE "mdx.triage.south" "Explore toward Junction Shelter" "south" ,CHOICE-INVESTIGATE 46>)>)
       (<EQUAL? ,HERE ,MD-HEIGHTS-STEPS>
        <CHOICE "mdx.heights-steps.up" "Explore toward Bell Shelf" "up" ,CHOICE-INVESTIGATE 46>)
       (<EQUAL? ,HERE ,MD-LINE-WALK>
        <COND (,MD-X-HEIGHTS-OPEN <CHOICE "mdx.line-walk.up" "Explore toward Counter Landing" "up" ,CHOICE-INVESTIGATE 46>)>)>>
