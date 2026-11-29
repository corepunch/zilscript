;"Object actions for the city side routes. No timer runs while you explore."

<GLOBAL MD-X-RIVER-OPEN <>>
<GLOBAL MD-X-RIVER-READY <>>

<ROUTINE MD-X-BOLLARD-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-BOLLARD>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "A bronze cap protects an old timber post with a hollow side." CR>)
       (<VERB? PUSH> <TELL "The cap won't budge; the ferry has been trying all night." CR>)
       (<VERB? LISTEN> <TELL "The loose chain beats in pairs. A single hard knock comes from farther north." CR>)>>

<ROUTINE MD-X-CHAIN-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-CHAIN>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The chain runs below the paving, not into the river." CR>)
       (<VERB? MOVE PULL> <TELL "You lift a fistful of chain. The bollard's ticking stops until you set it back." CR>)
       (<VERB? RUB> <TELL "Black grease comes off on your glove. Somebody oiled this before the rain." CR>)>>

<ROUTINE MD-X-FRAME-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-FRAME>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The line on the frame is worked into one knot and left loose at the other end." CR>)
       (<VERB? SEARCH> <TELL "The only finished knot is a bowline. Someone has marked the loop to show where to pull." CR>)
       (<VERB? MOVE PULL> <TELL "The loose end slips through your hand; the loop holds fast." CR>)>>

<ROUTINE MD-X-SCOOP-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SCOOP>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The scoop is pinned beneath a split bag with a brass rivet." CR>)
       (<VERB? SMELL> <TELL "It smells like a packet of chips left too long open on the pier." CR>)
       (<VERB? PUSH> <TELL "You pack spilled salt back above the wet floor. One less mess for the morning shift." CR>)>>

<ROUTINE MD-X-SLATE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SLATE>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Chalk strokes end at a small drawing of the pump walk." CR>)
       (<VERB? READ> <SETG MD-X-RIVER-READY T> <TELL "The last entry is for a rising tide: lift the red footbolt only after the ferry platform is up." CR>)
       (<VERB? RUB> <TELL "The rainfall washed everything off except the lines deep in the stone." CR>)>>

<ROUTINE MD-X-STAMP-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-STAMP>> <RFALSE>)
       (<AND <VERB? PUT-ON> <EQUAL? ,PRSI ,MD-X-TALLY>>
        <COND (<IN? ,MD-X-STAMP ,WINNER>
               <MOVE ,MD-X-STAMP ,MD-X-TALLY> <TELL "You seat the return stamp in the slot and leave an impression on the first arrival slip. The shelter crew can mark its slips with this tomorrow." CR>)
              (T <TELL "Pick it up first." CR>)>)
       (<VERB? EXAMINE> <TELL "The return stamp has a permanent blot beneath the letter R. Its base fits the slot in the shelter tally tray." CR>)
       (<VERB? PUSH> <TELL "It prints tomorrow's date in two little puddles." CR>)
       (<VERB? SMELL> <TELL "The pad smells of ink, rubber and a little river water." CR>)>>

<ROUTINE MD-X-POINTER-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-POINTER>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The pointer floats at the end of a sealed arm. Its yellow tip follows the water." CR>)
       (<VERB? PUSH> <TELL "It dips and comes straight back up. The river refuses your correction." CR>)
       (<VERB? LISTEN> <TELL "The arm knocks once at the crest and not at the bottom of each swell." CR>)>>

<ROUTINE MD-X-LADDER-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-LADDER>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Every third rung is worn to silver; the others were added later." CR>)
       (<VERB? MOVE PULL> <TELL "The river pulls harder in the other direction. The ladder holds." CR>)
       (<VERB? KNOCK> <TELL "Your knock sounds up the wall. Somewhere above, water answers it." CR>)>>

<ROUTINE MD-X-CRADLE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-CRADLE>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The cradle is an old frame for winding straight lengths of rope." CR>)
       (<VERB? TURN MOVE> <TELL "The loaded spindle unwinds half a turn, then winds itself back." CR>)
       (<VERB? LISTEN> <TELL "The bobbin whirs like an impatient cat." CR>)>>

<ROUTINE MD-X-MAT-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-MAT>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "A spot of orange paint signals where the mat is meant to end." CR>)
       (<VERB? MOVE PULL> <TELL "You haul the damp edge back to the mark. The ropewalk's footing improves by one step." CR>)
       (<VERB? SMELL> <TELL "It smells of new boots warming up after a very long walk." CR>)>>

<ROUTINE MD-X-KETTLE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-KETTLE>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The kettle's bent spout points inland. A dry circle shows it was filled a while ago." CR>)
       (<VERB? LISTEN> <TELL "Water knocks once under the loose lid. There is just enough for the next shift." CR>)
       (<VERB? MOVE PULL> <TELL "The kettle slides into the middle of the trivet, safely away from the window." CR>)>>

<ROUTINE MD-X-TIN-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-TIN>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "This battered tin doesn't match the rest of the kitchen. The lid wears a round dent." CR>)
       (<VERB? OPEN> <COND (<FSET? ,MD-X-TIN ,OPENBIT> <TELL "It is already open." CR>)
                            (T <FSET ,MD-X-TIN ,OPENBIT> <TELL "The lid lifts on a hinge. A survivor of the last tea break lies in the corner, soggy and brave." CR>)>)
       (<VERB? CLOSE>
        <COND (<FSET? ,MD-X-TIN ,OPENBIT>
               <FCLEAR ,MD-X-TIN ,OPENBIT> <TELL "You snap the lid over the brave soggy biscuit." CR>)
              (T <TELL "It is already closed." CR>)>)
       (<VERB? SMELL> <TELL "Butter wins a close contest with wet cardboard." CR>)>>

<ROUTINE MD-X-VANE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-VANE>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The red fin was made to be seen from the pump store." CR>)
       (<VERB? TURN MOVE> <TELL "It swings in its bracket. A beam from the flood yard briefly picks out the pump walk." CR>)
       (<VERB? LISTEN> <TELL "It squeaks on every turn except the one that faces the ferry." CR>)>>

<ROUTINE MD-X-CLAPPER-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-CLAPPER>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The clapper's handle has been shortened, the better to use with mittens." CR>)
       (<VERB? MOVE PULL> <TELL "Two quick knocks answer one from under the quay." CR>)
       (<VERB? KNOCK> <TELL "A gust steals the first knock but leaves the second for the crew." CR>)>>

<ROUTINE MD-X-FOOTBOLT-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-FOOTBOLT>> <RFALSE>)
       (<VERB? EXAMINE> <COND (,MD-X-RIVER-OPEN <TELL "The crossing is open and holding." CR>) (T <TELL "The footbolt holds the pump gate closed. The tide slate in the reading room records when it is safe to lift." CR>)>)
       (<VERB? MOVE PULL USE>
        <COND (,MD-X-RIVER-OPEN <TELL "The crossing is already open." CR>)
              (<NOT ,MD-X-RIVER-READY> <TELL "Check the tide slate in the reading room first." CR>)
              (<NOT ,MD-PLATFORM> <TELL "The ferry platform is still down. If you open the pump walk now, the wash will run across it." CR>)
              (T <SETG MD-X-RIVER-OPEN T> <TELL "The red footbolt rises and stays up. The pump walk is open. Someone from the ferry crew follows your dry route carrying blankets." CR>)>)
       (<VERB? LISTEN> <TELL "Under the gate, you can hear water passing without breaking." CR>)>>

<ROUTINE MD-X-BASKET-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-BASKET>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "An old length of cord holds the basket above the reach of smaller waves." CR>)
       (<VERB? SEARCH> <TELL "Inside there are loose feathers and a single wooden clothes peg. Nothing precious, unless you are a bird." CR>)
       (<VERB? MOVE PULL> <TELL "You draw it out of the spray; the cord runs back as soon as you let go." CR>)>>

<GLOBAL MD-X-CLINIC-OPEN <>>
<GLOBAL MD-X-CLINIC-READY <>>

<ROUTINE MD-X-BOWL-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-BOWL>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The bowl is marked in spoonfuls. None of the marks says 'rain'." CR>)
       (<VERB? PUSH> <TELL "The overflow runs into the drain instead of over the boot marks." CR>)
       (<VERB? LISTEN> <TELL "The drops make a different note each time the wind changes." CR>)>>

<ROUTINE MD-X-SCRAPER-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SCRAPER>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Dry grit is lodged between two steel teeth." CR>)
       (<VERB? RUB> <TELL "You knock out most of the grit. The next pair of boots will be a little quieter." CR>)
       (<VERB? MOVE PULL> <TELL "The scraper shifts between two raised tiles, not enough to lift it out." CR>)>>

<ROUTINE MD-X-PHARMSTAMP-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-PHARMSTAMP>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The stamp is worn where people press on it with their thumbs." CR>)
       (<VERB? PUSH> <TELL "It prints a wobbly cross on the blotter. The ink pad is still good." CR>)
       (<VERB? SMELL> <TELL "It smells reassuringly of rubber." CR>)>>

<ROUTINE MD-X-ORDERS-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-ORDERS>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The box has a thumb notch. All of its orders are still sealed." CR>)
       (<VERB? OPEN> <COND (<FSET? ,MD-X-ORDERS ,OPENBIT> <TELL "It is already open." CR>)
                            (T <FSET ,MD-X-ORDERS ,OPENBIT> <TELL "You lift the lid. The top envelope is marked for the roof shelter, not for opening here." CR>)>)
       (<VERB? CLOSE>
        <COND (<FSET? ,MD-X-ORDERS ,OPENBIT>
               <FCLEAR ,MD-X-ORDERS ,OPENBIT> <TELL "You close the lid over the still-sealed orders." CR>)
              (T <TELL "It is already closed." CR>)>)
       (<VERB? READ> <TELL "The big letters on the lid say KEEP DRY. The little letters supply three reasons why." CR>)>>

<ROUTINE MD-X-HEIGHTMARKS-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-HEIGHTMARKS>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Years of little pencil lines climb the inside wall." CR>)
       (<VERB? READ> <TELL "Someone has written SAME AS THE RABBIT next to the tiniest mark." CR>)
       (<VERB? RUB> <TELL "One loose pencil line fades. The one with the rabbit has been painted over to protect it." CR>)>>

<ROUTINE MD-X-NURSEBUTTON-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-NURSEBUTTON>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "A bell-shaped button sits where a child can reach it." CR>)
       (<VERB? PUSH> <TELL "There is silence, then a voice calls down, 'You're allowed to be scared. Keep talking.'" CR>)
       (<VERB? LISTEN> <TELL "The little speaker keeps an open line. From upstairs comes the sound of someone counting breaths." CR>)>>

<ROUTINE MD-X-TOYTRAM-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-TOYTRAM>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The tram has crooked wheels and its driver is a painted egg." CR>)
       (<VERB? PUSH> <TELL "You send it across the bench. The driver nods at every rail joint." CR>)
       (<VERB? MOVE PULL> <TELL "It rolls home on a piece of elastic. The egg driver takes this in her stride." CR>)>>

<ROUTINE MD-X-SPRINGTIN-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SPRINGTIN>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "A spring trapped in the lid has dented the tin into a smile." CR>)
       (<VERB? OPEN> <COND (<FSET? ,MD-X-SPRINGTIN ,OPENBIT> <TELL "It is already open." CR>)
                            (T <FSET ,MD-X-SPRINGTIN ,OPENBIT> <TELL "The lid jumps, the springs stay put, and for once the tin looks surprised." CR>)>)
       (<VERB? CLOSE>
        <COND (<FSET? ,MD-X-SPRINGTIN ,OPENBIT>
               <FCLEAR ,MD-X-SPRINGTIN ,OPENBIT> <TELL "You press down gently until the smiling lid catches." CR>)
              (T <TELL "It is already closed." CR>)>)
       (<VERB? LISTEN> <TELL "Several small springs settle with a sound like polite applause." CR>)>>

<ROUTINE MD-X-PLAN-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-PLAN>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The plan follows a dry landing to a second route onto the roof." CR>)
       (<VERB? READ> <SETG MD-X-CLINIC-READY T> <TELL "The roof slider should be moved only after the ward all-clear: then companions can rejoin the patients without crossing the ward." CR>)
       (<VERB? SEARCH> <TELL "Someone added a bright mark at the end of the route. That is where the rooftop blanket cots stand." CR>)>>

<ROUTINE MD-X-HOOD-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-HOOD>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Somebody has angled the shade so it doesn't shine straight into children's faces." CR>)
       (<VERB? TURN MOVE> <TELL "You direct the last of the light down the steps. The line of dry treads appears." CR>)
       (<VERB? LISTEN> <TELL "The lamp is quiet. One floor up a blanket is being shaken open." CR>)>>

<ROUTINE MD-X-BEDROLL-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-BEDROLL>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "There are two brackets but only one tightly rolled blanket." CR>)
       (<VERB? SEARCH> <TELL "The lower bracket is warm. Someone came for a blanket very recently." CR>)
       (<VERB? MOVE PULL> <TELL "The lower bracket folds up neatly, out of the path from the stairs." CR>)>>

<ROUTINE MD-X-HUMMINGMUG-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-HUMMINGMUG>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The handle vibrates against the edge of the stand." CR>)
       (<VERB? LISTEN> <TELL "A tiny note comes from the handle whenever the mug shifts." CR>)
       (<VERB? SMELL> <TELL "It smells of mint and a great deal of honey." CR>)>>

<ROUTINE MD-X-GONG-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-GONG>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "A felt pad behind the gong keeps it from ringing through the wards." CR>)
       (<VERB? KNOCK> <TELL "You get a soft note followed by a soft echo, exactly as intended." CR>)
       (<VERB? LISTEN> <TELL "The felt keeps even the storm quiet on this side of the wall." CR>)>>

<ROUTINE MD-X-RIBBON-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-RIBBON>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The strip is pinned to the dry side of a sealed gauge." CR>)
       (<VERB? MOVE PULL> <TELL "You straighten the ribbon. It tends inland in the warm draft." CR>)
       (<VERB? READ> <TELL "The outer end says HOT WALK. The other end has been scorched blank." CR>)>>

<ROUTINE MD-X-SLIDER-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SLIDER>> <RFALSE>)
       (<VERB? EXAMINE> <COND (,MD-X-CLINIC-OPEN <TELL "The crossing is open and holding." CR>) (T <TELL "The slider opens a crossing to the roof. The evacuation plan explains when the ward can give it up." CR>)>)
       (<VERB? PUSH USE>
        <COND (,MD-X-CLINIC-OPEN <TELL "The crossing is already open." CR>)
              (<NOT ,MD-X-CLINIC-READY> <TELL "Read the evacuation plan on the quiet stair first." CR>)
              (<NOT ,MD-CLINIC-REPORT> <TELL "The ward has not sent its all-clear yet. Leave the roof crossing free for Mara." CR>)
              (T <SETG MD-X-CLINIC-OPEN T> <TELL "The slider seats and opens the roof crossing. A commissioner would call it a route; the families simply call to each other." CR>)>)
       (<VERB? MOVE PULL> <TELL "It stops at an end ridge. The useful direction is along the wall, not away from it." CR>)>>

<ROUTINE MD-X-FOLDED-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-FOLDED>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The stretcher is clean, dry and folded small enough for one person to carry here." CR>)
       (<VERB? OPEN> <COND (<FSET? ,MD-X-FOLDED ,OPENBIT> <TELL "It is already open." CR>)
                            (T <FSET ,MD-X-FOLDED ,OPENBIT> <TELL "It unfolds straight away. Both locks click. There is still room to pass with it open." CR>)>)
       (<VERB? CLOSE>
        <COND (<FSET? ,MD-X-FOLDED ,OPENBIT>
               <FCLEAR ,MD-X-FOLDED ,OPENBIT> <TELL "You fold it tight and the catches click." CR>)
              (T <TELL "It is already closed." CR>)>)
       (<VERB? MOVE PULL> <TELL "It comes a finger's width forward, then seats in the safety bracket." CR>)>>

<GLOBAL MD-X-MARKET-OPEN <>>
<GLOBAL MD-X-MARKET-READY <>>

<ROUTINE MD-X-PRICEWHEEL-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-PRICEWHEEL>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Six prices remain on the wheel. Only the one for pears is still legible." CR>)
       (<VERB? TURN MOVE> <TELL "Pears become free for a moment before the spring resets the price." CR>)
       (<VERB? READ> <TELL "The smallest tag says ASK ABOUT BRUISED PEARS. The seller had a practical mind." CR>)>>

<ROUTINE MD-X-SHOPSIGN-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SHOPSIGN>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Two hooks carry a sign painted on a bread board." CR>)
       (<VERB? MOVE PULL> <TELL "The sign swings far enough to cut the wind from your face." CR>)
       (<VERB? READ> <TELL "BACK IN TEN. The letters don't say ten what." CR>)>>

<ROUTINE MD-X-DYERACK-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-DYERACK>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The rack carries one stubborn red strip and one blue strip that has given up." CR>)
       (<VERB? MOVE PULL> <TELL "You move both strips out of the drip. Perhaps by morning they will agree on a color." CR>)
       (<VERB? SMELL> <TELL "The blue cloth smells faintly of blackberries." CR>)>>

<ROUTINE MD-X-CORKTRAY-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-CORKTRAY>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The cork tray is cut with a deep channel." CR>)
       (<VERB? SEARCH> <TELL "You find the start of the channel under a curl of dried cloth. No one is going to lose a spool through it now." CR>)
       (<VERB? PUSH> <TELL "It slides until it catches at the safety lip." CR>)>>

<ROUTINE MD-X-CARBONBOOK-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-CARBONBOOK>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The last carbon leaves the goods unsigned but the cold gallery clearly marked." CR>)
       (<VERB? READ> <SETG MD-X-MARKET-READY T> <TELL "A duplicate docket says that after the stallholders are sheltered, the cold-store catch can open the other end of this bridge." CR>)
       (<VERB? SEARCH> <TELL "Between the carbon sheets is the imprint of a child's palm in red paint." CR>)>>

<ROUTINE MD-X-PAPERWEIGHT-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-PAPERWEIGHT>> <RFALSE>)
       (<AND <VERB? PUT-ON> <EQUAL? ,PRSI ,MD-X-CLOTH>>
        <COND (<IN? ,MD-X-PAPERWEIGHT ,WINNER>
               <MOVE ,MD-X-PAPERWEIGHT ,MD-X-CLOTH> <TELL "You set the brass pear on the cloth. It no longer flaps over the crossing, and the galley can keep its small paper stars." CR>)
              (T <TELL "Pick it up first." CR>)>)
       (<VERB? EXAMINE> <TELL "A pear-shaped weight keeps the blank pages from turning. It looks heavy enough to hold down the frost cloth in the cold gallery." CR>)
       (<VERB? PUSH> <TELL "It rolls half a revolution and stays there. The new pages do not move." CR>)
       (<VERB? RUB> <TELL "You polish one thumb-sized patch. The pear looks almost ripe again." CR>)>>

<ROUTINE MD-X-BIRDBOWL-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-BIRDBOWL>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The bowl is heavy only because the rain got there first." CR>)
       (<VERB? PUSH> <TELL "Enough of it spills to leave a shallow pool. The pigeons will approve." CR>)
       (<VERB? LISTEN> <TELL "One drop hits the rim for every two in the water." CR>)>>

<ROUTINE MD-X-FLUTE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-FLUTE>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Hole after hole in the pipe is uncovered as the rain drains away." CR>)
       (<VERB? LISTEN> <TELL "The pipe plays a very slow two-note tune. It has not learned the end." CR>)
       (<VERB? MOVE PULL> <TELL "The note rises while you stretch its cloth joint, then sinks when you let go." CR>)>>

<ROUTINE MD-X-SIEVE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SIEVE>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "A square of mesh was pressed into an old shallow frame." CR>)
       (<VERB? SEARCH> <TELL "In the corner one dry bean survived the sorting. It is already split and on its way to becoming a plant." CR>)
       (<VERB? PUSH> <TELL "The kernels jump in a shallow wave. The light husks finish on top." CR>)>>

<ROUTINE MD-X-REEL-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-REEL>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The reel is fat on one side where the string was wound in a hurry." CR>)
       (<VERB? TURN MOVE> <TELL "The loose end comes through, not quite in a knot. You rewind it in an even layer." CR>)
       (<VERB? LISTEN> <TELL "The thumb brake gives one sharp click each time string slips past." CR>)>>

<ROUTINE MD-X-PEEL-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-PEEL>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "A broad wooden blade keeps the last trays away from the cooling wall." CR>)
       (<VERB? MOVE PULL> <TELL "It slides cleanly clear of the wall. Flour remains like a faint map on the wood." CR>)
       (<VERB? SMELL> <TELL "The handle still smells of orange buns." CR>)>>

<ROUTINE MD-X-TIMER-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-TIMER>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The timer is smaller than a fist and full of very coarse grains." CR>)
       (<VERB? TURN MOVE> <TELL "The grains fall two at a time. Nobody is going to hurry the baker." CR>)
       (<VERB? LISTEN> <TELL "Between gusts you can hear sand but not the clock downstairs." CR>)>>

<ROUTINE MD-X-WHISTLE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-WHISTLE>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The dark wooden whistle is marked with an old guild symbol." CR>)
       (<VERB? USE> <TELL "A sound like a scolding blackbird goes down the loft. Somebody answers with a laugh." CR>)
       (<VERB? LISTEN> <TELL "The wind catches the slit and sings too low to carry." CR>)>>

<ROUTINE MD-X-BARROW-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-BARROW>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The barrow has wells for soft fruit and wheels made for stairs." CR>)
       (<VERB? PUSH> <TELL "Each wheel climbs a small lip with a bump. You leave it where it will not block the flight." CR>)
       (<VERB? SEARCH> <TELL "A tiny sun is scratched inside each well." CR>)>>

<ROUTINE MD-X-COLDCATCH-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-COLDCATCH>> <RFALSE>)
       (<VERB? EXAMINE> <COND (,MD-X-MARKET-OPEN <TELL "The crossing is open and holding." CR>) (T <TELL "The catch opens the cold store from this side. There is an instruction in the carbon book at Invoice Bridge." CR>)>)
       (<VERB? MOVE PULL USE>
        <COND (,MD-X-MARKET-OPEN <TELL "The crossing is already open." CR>)
              (<NOT ,MD-X-MARKET-READY> <TELL "Read the carbon book at Invoice Bridge first." CR>)
              (<NOT ,MD-MARKET> <TELL "The stallholders are still in the market. Leave this crossing free for their rescue." CR>)
              (T <SETG MD-X-MARKET-OPEN T> <TELL "The catch folds back. The cold-store crossing is clear. The baker rolls her dough through instead of lifting it up the hall steps." CR>)>)
       (<VERB? RUB> <TELL "The paint takes your glove print, then the cold eats the print away." CR>)>>

<ROUTINE MD-X-CLOTH-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-CLOTH>> <RFALSE>)
       (<VERB? EXAMINE>
        <TELL "The cloth keeps the peach crates apart from the cold wall.">
        <COND (<IN? ,MD-X-PAPERWEIGHT ,MD-X-CLOTH>
               <TELL " The brass pear keeps it from moving.">)>
        <CRLF> <RTRUE>)
       (<VERB? MOVE PULL>
        <COND (<IN? ,MD-X-PAPERWEIGHT ,MD-X-CLOTH>
               <TELL "The brass pear holds the cloth flat. Take the pear first if you need to move it." CR>)
              (T <TELL "You catch the corner just long enough to see how easily it could be held down." CR>)>)
       (<VERB? SMELL> <TELL "It smells of peaches, not enough to eat and too much to forget." CR>)>>

<GLOBAL MD-X-CIVIC-OPEN <>>
<GLOBAL MD-X-CIVIC-READY <>>

<ROUTINE MD-X-WALLCHART-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-WALLCHART>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The chart shows three shelter colors and a turn marked in chalk." CR>)
       (<VERB? READ> <SETG MD-X-CIVIC-READY T> <TELL "A yellow route runs from the underpass to the junction. At the other end, lift the shelter bar to let the volunteers point it out." CR>)
       (<VERB? RUB> <TELL "Your glove wipes the glass clean but leaves every route where it belongs." CR>)>>

<ROUTINE MD-X-DRIPCAN-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-DRIPCAN>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The can is round, but the top has gone oval from years of drops." CR>)
       (<VERB? LISTEN> <TELL "You count to four between drops, then a gust changes the count." CR>)
       (<VERB? PUSH> <TELL "You shift it a little to catch where the ceiling has started to drip again." CR>)>>

<ROUTINE MD-X-PLEDGE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-PLEDGE>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The board asks every person leaving shelter to leave one promise." CR>)
       (<VERB? READ> <TELL "PICK UP ROSA is underlined. BRING HER DOG has been drawn around with a heart." CR>)
       (<VERB? KNOCK> <TELL "The old plank gives a comforting dull thud instead of a rattle." CR>)>>

<ROUTINE MD-X-GLASS-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-GLASS>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The lens is fixed to a brass arm that can reach over all of the board." CR>)
       (<VERB? SEARCH> <TELL "A name below the others is small but legible: a resident has volunteered to sweep the crossing in daylight." CR>)
       (<VERB? MOVE PULL> <TELL "The arm follows your hand. It has generous joints and never leaves the board." CR>)>>

<ROUTINE MD-X-TRUMPET-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-TRUMPET>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The copper mouth is aimed at the lower ramp instead of upward." CR>)
       (<VERB? LISTEN> <TELL "You hear the shelter door swing on the far side and the volunteers call, 'One more, plenty of space.'" CR>)
       (<VERB? TURN MOVE> <TELL "The joint pivots just far enough to pick up the river. You set it back toward the voices." CR>)>>

<ROUTINE MD-X-GAUGEDRUM-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-GAUGEDRUM>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Marks on the drum show whether the pipe behind the wall is still draining." CR>)
       (<VERB? TURN MOVE> <TELL "It advances one mark, then returns under its own weight. The flow is steady." CR>)
       (<VERB? KNOCK> <TELL "A tap sounds low and hollow. The floodwater is nowhere near this course yet." CR>)>>

<ROUTINE MD-X-PLANTER-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-PLANTER>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Even the lowest leaves are upright. Something is just breaking the soil by the rim." CR>)
       (<VERB? SEARCH> <TELL "A new shoot has pushed a curled red leaf into the rain. The storm may be the best part of its week." CR>)
       (<VERB? SMELL> <TELL "Wet mint grows strong enough to make you forget the river." CR>)>>

<ROUTINE MD-X-PINWHEEL-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-PINWHEEL>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The blades are dull pottery, painted bright on the outside." CR>)
       (<VERB? TURN MOVE> <TELL "The tail gives the blades one slow turn. One face is the color of the clinic roof." CR>)
       (<VERB? PUSH> <TELL "The stem flexes, then rights itself like a very stubborn tulip." CR>)>>

<ROUTINE MD-X-THERMOS-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-THERMOS>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The thermos is upright in a cutout lest a hurried hand tip the whole thing." CR>)
       (<VERB? OPEN> <COND (<FSET? ,MD-X-THERMOS ,OPENBIT> <TELL "It is already open." CR>)
                            (T <FSET ,MD-X-THERMOS ,OPENBIT> <TELL "The stopper lifts and lets out a curl of steam. The lemon slice floats to the surface." CR>)>)
       (<VERB? CLOSE>
        <COND (<FSET? ,MD-X-THERMOS ,OPENBIT>
               <FCLEAR ,MD-X-THERMOS ,OPENBIT> <TELL "You press the stopper in, saving the heat for the next arrival." CR>)
              (T <TELL "It is already closed." CR>)>)
       (<VERB? SMELL> <TELL "Tea first, then a peel of lemon somebody found in the market." CR>)>>

<ROUTINE MD-X-CUP-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-CUP>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Before the flood this was a paint pot. Its new label is in chalk." CR>)
       (<VERB? SEARCH> <TELL "The cup holds a stub of yellow chalk and two scraps of purple. This explains a great deal about the path markers." CR>)
       (<VERB? PUSH> <TELL "You set it farther in the alcove, where tomorrow's directions can stay dry." CR>)>>

<ROUTINE MD-X-TAGS-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-TAGS>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The two ends of the rail are painted to distinguish dry things from wet." CR>)
       (<VERB? READ> <TELL "One of the tags bears a drawing of a rabbit. There isn't a rule against coats having aliases." CR>)
       (<VERB? MOVE PULL> <TELL "The tags run along their rail in a long uneven line. None has fallen between the boards." CR>)>>

<ROUTINE MD-X-RUG-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-RUG>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The rug has been cut to fit the curve of the ramp." CR>)
       (<VERB? MOVE PULL> <TELL "You put the corner back under its clip. No one else needs to trip on the way to a warm room." CR>)
       (<VERB? SMELL> <TELL "Wool, rain, and just a trace of lemon from the tea stand." CR>)>>

<ROUTINE MD-X-SHELTERBAR-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SHELTERBAR>> <RFALSE>)
       (<VERB? EXAMINE> <COND (,MD-X-CIVIC-OPEN <TELL "The crossing is open and holding." CR>) (T <TELL "The bar holds the junction shortcut shut. There is a wall chart at the Covered Cut." CR>)>)
       (<VERB? MOVE PULL USE>
        <COND (,MD-X-CIVIC-OPEN <TELL "The crossing is already open." CR>)
              (<NOT ,MD-X-CIVIC-READY> <TELL "Read the wall chart at the Covered Cut first." CR>)
              (T <SETG MD-X-CIVIC-OPEN T> <TELL "The shelter bar settles above your head. The junction shortcut is open, and the volunteers start bringing people through the dry cut." CR>)>)
       (<VERB? KNOCK> <TELL "The knock carries to the junction. Someone taps back once, then waits." CR>)>>

<ROUTINE MD-X-TALLY-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-TALLY>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The tray is shallow enough for damp slips to dry one at a time." CR>)
       (<VERB? SEARCH>
        <COND (<IN? ,MD-X-STAMP ,MD-X-TALLY>
               <TELL "Every slip now has a little rabbit beside the date." CR>)
              (T <TELL "There are fresh paper impressions but no names yet. The volunteers take the names inside, out of the rain." CR>)>)
       (<VERB? PUSH> <TELL "It fits the edge of the opening exactly. You leave room for at least one wet set of mittens." CR>)>>

<GLOBAL MD-X-HEIGHTS-OPEN <>>
<GLOBAL MD-X-HEIGHTS-READY <>>

<ROUTINE MD-X-PEGBELL-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-PEGBELL>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Six iron pegs let this bell ring down the slope but not into the circuit rooms." CR>)
       (<VERB? KNOCK> <TELL "A single tidy note slides through the louvers. The storm does not bother to answer." CR>)
       (<VERB? LISTEN> <TELL "The iron gives its note back to the hill, a little late and a little flat." CR>)>>

<ROUTINE MD-X-BAFFLE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-BAFFLE>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Thick old felt softens the sound that travels toward the Heights houses." CR>)
       (<VERB? MOVE PULL> <TELL "An extra note slips through before you set it back." CR>)
       (<VERB? RUB> <TELL "The felt feels driest at the corners, where the sound hardly reaches." CR>)>>

<ROUTINE MD-X-SURVEYTAB-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SURVEYTAB>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The tablet's last line is darker than the rest. Someone reprinted it by hand." CR>)
       (<VERB? READ> <SETG MD-X-HEIGHTS-READY T> <TELL "Open the counter gate only after the drum passes its transfer test. Then the Signal Watch can come down the loft route instead of crossing the exposed span." CR>)
       (<VERB? RUB> <TELL "Ink comes away from the engraved date, but not from the more recent correction." CR>)>>

<ROUTINE MD-X-PRISM-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-PRISM>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "Three sides throw back the row of lit rooms below. The fourth is blank." CR>)
       (<VERB? TURN MOVE> <TELL "For a heartbeat the fourth side finds a point of yellow on a roof below. Meridian is starting to answer itself." CR>)
       (<VERB? SEARCH> <TELL "Below the frame are tiny repairs in three different colors of glass." CR>)>>

<ROUTINE MD-X-COMB-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-COMB>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The white teeth were put here to keep signal runs apart." CR>)
       (<VERB? KNOCK> <TELL "The long tooth rings at a different pitch. It was made in another kiln." CR>)
       (<VERB? RUB> <TELL "Each tooth gives up a white streak. The new dust is only chalk." CR>)>>

<ROUTINE MD-X-SPARKJAR-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SPARKJAR>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The sealed jar picks up stray changes in the air and is quite safe to leave alone." CR>)
       (<VERB? LISTEN> <TELL "A crackle sounds exactly when the next gust hits the roof." CR>)
       (<VERB? RUB> <TELL "The glass picks up a bright thumbprint and immediately forgets it." CR>)>>

<ROUTINE MD-X-CHRONOMETER-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-CHRONOMETER>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "A chain drives both hands off a gutter. Time here has very little to do with minutes." CR>)
       (<VERB? LISTEN> <TELL "It marks a gust by hurrying its ticking, then slows right down." CR>)
       (<VERB? READ> <TELL "The largest graduation doesn't say twelve. It says ENOUGH." CR>)>>

<ROUTINE MD-X-SIGNALCUP-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SIGNALCUP>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The cup works well in the hand and makes a much better bell upside down." CR>)
       (<VERB? TURN MOVE> <TELL "You turn it right side up. Whoever set it here was saving the last drops for themselves." CR>)
       (<VERB? KNOCK> <TELL "The cup answers like a doorbell in the house next door." CR>)>>

<ROUTINE MD-X-MONITOR-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-MONITOR>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "One hairline splits the paint. Three squares record when to check it again." CR>)
       (<VERB? READ> <TELL "The last inspection found the crack had stopped moving after the city built the dry service walk." CR>)
       (<VERB? LISTEN> <TELL "From here the rain sounds farther away than it really is." CR>)>>

<ROUTINE MD-X-SHIELD-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SHIELD>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The shield is shaped to carry a clap out toward the hill without troubling the loft." CR>)
       (<VERB? KNOCK> <TELL "The knock throws a modest echo as far as the opposite wall." CR>)
       (<VERB? MOVE PULL> <TELL "The lower rim moves only against old felt. It is not meant to swing." CR>)>>

<ROUTINE MD-X-SHUTTERFLAG-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-SHUTTERFLAG>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The patchwork flag flashes a different color depending on which side faces the wind." CR>)
       (<VERB? MOVE PULL> <TELL "A flap of blue catches a reflected light. The clinic is below you, not behind you." CR>)
       (<VERB? READ> <TELL "The stitches read SIGHT FROM SHELF. No one likes explaining directions in a storm." CR>)>>

<ROUTINE MD-X-REED-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-REED>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "This thin strip sings best in the slot cut in its case." CR>)
       (<VERB? LISTEN> <TELL "A steady note meets one from the roof below. They never quite match." CR>)
       (<VERB? PUSH> <TELL "The pitch sharpens and the shadow of the sound falls out of step." CR>)>>

<ROUTINE MD-X-DOG-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-DOG>> <RFALSE>)
       (<VERB? EXAMINE> <COND (,MD-X-HEIGHTS-OPEN <TELL "The crossing is open and holding." CR>) (T <TELL "The dog is a little pivot that closes the link to the line walk. The survey tablet explains when to open the link." CR>)>)
       (<VERB? TURN MOVE USE>
        <COND (,MD-X-HEIGHTS-OPEN <TELL "The crossing is already open." CR>)
              (<NOT ,MD-X-HEIGHTS-READY> <TELL "Read the survey tablet in the survey loft first." CR>)
              (<NOT ,MD-TRANSFER> <TELL "The transfer has not passed its test. Wait for clearance before opening the shortcut." CR>)
              (T <SETG MD-X-HEIGHTS-OPEN T> <TELL "The gate dog swings clear. The line-walk shortcut is open. The Watch can now walk an enclosed route to the line." CR>)>)
       (<VERB? LISTEN> <TELL "The dog knocks in its socket on each gust; it is not locked by power." CR>)>>

<ROUTINE MD-X-CAPSTAN-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-CAPSTAN>> <RFALSE>)
       (<VERB? EXAMINE> <TELL "The capstan is loose enough to turn but bolted into a rack so it cannot roll away." CR>)
       (<VERB? TURN MOVE> <TELL "It advances on its loose pin and turns backward when released." CR>)
       (<VERB? KNOCK> <TELL "The hub is hollow on one side. You can hear the joint through it." CR>)>>

<ROUTINE MD-EXTRA-ENDING ()
 <COND (,MD-X-RIVER-OPEN <TELL "Below the bridge, the ferry crew strings blankets all the way along the dry pump walk." CR>)>
 <COND (,MD-X-CLINIC-OPEN <TELL "At the roof crossing, a parent calls a child by the only name loud enough to reach over the rain." CR>)>
 <COND (,MD-X-MARKET-OPEN <TELL "On the cold-store crossing somebody carries bread high. From here it looks like a lantern." CR>)>
 <COND (,MD-X-CIVIC-OPEN <TELL "A line of little chalk suns leads the shelter volunteers up to the junction." CR>)>
 <COND (<IN? ,MD-X-STAMP ,MD-X-TALLY>
        <TELL "The first shelter slip has two blurry ears stamped next to the date." CR>)>
 <COND (<IN? ,MD-X-PAPERWEIGHT ,MD-X-CLOTH>
        <TELL "The baker leaves a paper star on the brass pear in the cold gallery." CR>)>
 <COND (,MD-X-HEIGHTS-OPEN <TELL "The Signal Watch answers from the enclosed line walk; they never had to cross the open span." CR>)>>
