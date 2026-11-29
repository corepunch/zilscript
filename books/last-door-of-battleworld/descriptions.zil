;"Book messages, description routines and companion choices."

<SYNTAX USE OBJECT = V-USE>
<SYNTAX STOP OBJECT = V-BW-STOP>
<ROUTINE V-BW-STOP () <MSG-THEME>>
<SYNTAX USE OBJECT ON OBJECT = V-BW-FIT>
<SYNTAX FIT OBJECT IN OBJECT = V-BW-FIT>
<SYNONYM FIT INSERT>
<ROUTINE V-BW-FIT () <TELL "Those pieces don't fit together. Try examining them for a mark or a matching shape." CR>>
<SYNTAX ALIGN OBJECT = V-BW-TURN>
<SYNTAX TURN OBJECT = V-MOVE>

<ROUTINE RPG-PRESET-TITLE (INDEX)
 <COND (<==? .INDEX 1> <TELL "Spider-Man">)
       (<==? .INDEX 2> <TELL "Storm">)
       (T <TELL "Iron Man">)>>

<ROUTINE RPG-PRESET-SUMMARY (INDEX)
 <COND (<==? .INDEX 1> <TELL "Catch a falling skiff with web lines. Quick hands and quicker replies.">)
       (<==? .INDEX 2> <TELL "Carry people to safety on a current of air. Calm enough to hear the wind change.">)
       (T <TELL "Put armored flight and precision thrusters to work. There's a tool for almost everything.">)>>

<ROUTINE MSG-SETUP ()
 <TELL "Pick your hero: Spider-Man, Storm or Iron Man. Type 'choose spider-man' or pick a name from the menu." CR>>

<ROUTINE MSG-CAMP ()
 <TELL "Ms. Marvel runs camp in half a schoolyard. A brass beacon crackles beside her. The bridge is north and the sheltered ridge is south." CR>
 <COND (,BW-SIGNAL-ROUTE <TELL "The steps up to the gatehouse are open." CR>)>
 <COND (,BWD-RIDGE-SENT <TELL "Two small knocks come from under the ridge shelter and Ms. Marvel answers from the yard." CR>)>>

<ROUTINE MSG-SPAN ()
 <TELL "A small boat hangs below the broken bridge. Its passengers sit very still. A hand winch grips the rope. The boat blocks the way north to market. Camp is south." CR>>

<ROUTINE MSG-SPAN-BLOCK ()
 <TELL "The boat blocks the bridge. Try ">
 <COND (<NOT ,BW-RESCUE-TRIED> <TELL "'rescue boat' or ">)>
 <TELL "'pull winch'." CR>>

<ROUTINE MSG-SPAN-CLEAR ()
 <TELL "The empty boat taps against the bridge. A red mitten hangs from the rail. The market is now open to the north. Camp is south." CR>>

<ROUTINE MSG-MARKET ()
 <TELL "The market tilts downhill. Tags flap above a mirror and supply chest. The repair shop is east, Doom's tower north, and the bridge south. A stair leads up to the receiving house." CR>
 <MSG-MARKET-SCALES>>

<ROUTINE MSG-MARKET-TAGS ()
 <TELL "One tag says LEFT SOCK. Another says ECHO, BARELY USED. The apples have all rolled into the same corner." CR>>

<ROUTINE MSG-WORKSHOP ()
 <TELL "Chalk outlines show where the tools hang. By the bench, a cable runs from the power socket up to the tower. The market is west and the dispatch yard north." CR>>

<ROUTINE MSG-TOWER ()
 <TELL "The Loom tugs a bright thread from a half-open door. Doctor Doom flickers beside it. The stairs south lead to market. A bridge north leads to Galactus's ship." CR>>

<ROUTINE MSG-HOME-DOOR ()
 <TELL "Through the crack, you see a kitchen table back on Earth. The Loom's thread holds the door fast." CR>>

<ROUTINE MSG-HELPER ()
 <COND (,EVACUATED
        <TELL "Ms. Marvel pours soup for the passengers. 'Doom ran a cable from the repair shop to the tower. Before you open the door, read the passenger board north of the shop and let the village know who's coming.'" CR>)
       (T <TELL "'The rope is holding for now,' says Ms. Marvel. 'Use your power to rescue the boat, or pull the winch. I'll get the soup ready.'" CR>
          <TELL "At the bridge, try 'rescue boat' or 'pull winch'." CR>)>>

<ROUTINE MSG-BEACON ()
 <TELL "Someone has penciled RESCUE ONLY on the brass. The speaker hisses. 'This is Doom. I offer one simple choice: agree now or agree later.' You turn the volume down to a much more useful crackle." CR>>

<ROUTINE MSG-SKIFF ()
 <COND (,EVACUATED
        <TELL "The passengers are safe. Someone tied a red mitten to the empty boat's rail." CR>)
       (T <TELL "The boat tips when anyone moves. 'Boats can't be afraid of heights,' says a girl. 'They don't have knees.' Try 'rescue boat' or 'pull winch'." CR>)>>

<ROUTINE MSG-RESCUE-SUCCESS ()
 <COND (<==? ,RPG-PRESET-INDEX 1>
        <TELL "Two web lines catch the bow. You stretch a third into a handrail, and the passengers cross one by one. 'Please keep your arms inside the ride until it has come to a complete stop.' The girl steps off and asks if she can go again." CR>)
       (<==? ,RPG-PRESET-INDEX 2>
        <TELL "You lift a pocket of air under the hull. The skiff rises on it, steady as a leaf cupped in a hand, until the passengers step onto the stone. Only then do you let the wind out, one soft breath at a time." CR>)
       (T <TELL "You match the skiff's swing and take its weight on both gauntlets. A little sideways thrust sets it down at the edge of the road. 'Arrival at Platform One,' you tell the passengers. One of them claps the way people do when a plane lands." CR>)>>

<ROUTINE MSG-RESCUE-FAIL ()
 <TELL "The boat tips. The rope hits your shoulder. You lose 5 Health, but everyone stays aboard. Try 'pull winch'." CR>>

<ROUTINE MSG-RESCUE-WINCH ()
 <TELL "You lean into the handle. It gives an indignant squeak, then winds the skiff up to the road. The girl puts both boots on the stone. 'It didn't even scream.' Behind her the winch squeaks louder, as if it objects to the record." CR>>

<ROUTINE MSG-RESCUE-ALREADY ()
 <TELL "Everyone is already walking toward the soup pot. Let the boat rock." CR>>

<ROUTINE MSG-WINCH ()
 <COND (,EVACUATED
        <TELL "The winch holds the empty boat in place." CR>)
       (T <TELL "The winch reels in the boat's rope. Try 'pull winch' or 'pull handle'." CR>)>>

<ROUTINE MSG-MIRROR ()
 <TELL "A sun and a tower are painted on the frame. Turn the mirror to line them up and send daylight into the tower." CR>>

<ROUTINE MSG-MIRROR-CLUE ()
 <TELL "The swivel turns, but you have no idea where to aim it. Two painted marks are almost hidden under its lip. Examine the mirror first." CR>>

<ROUTINE MSG-MIRROR-SET ()
 <TELL "Sun meets tower with a little click. A bar of yellow light springs across the square and holds steady on the teeth at the top of the tower. Way up above, something gives a bright and very definite chime." CR>>

<ROUTINE MSG-CACHE ()
 <TELL "One corner of the chest is stenciled EMERGENCY POWER. ">
 <COND (<NOT <FSET? ,CACHE ,OPENBIT>>
        <TELL "Open its lid for a better look." CR>)
       (<IN? ,CELL ,CACHE>
        <TELL "A power cell about the size of a lunchbox fits snugly in its padding." CR>)
       (T <TELL "The padding inside still has a lunchbox-sized dent." CR>)>>

<ROUTINE MSG-CELL ()
 <TELL "The power cell warms the palms. Three brass ribs fit only one way. A strip of tape says REPAIR SHOP, and underneath, in smaller and more emphatic letters: NOT FOR THE KETTLE." CR>>

<ROUTINE MSG-SOCKET ()
 <TELL "Three grooves run into the emergency socket under a crossed-out picture of a kettle. It needs a charged power cell; the matching connector will slot straight in." CR>>

<ROUTINE MSG-SOCKET-SET ()
 <TELL "All three ribs slide home. The cable jumps overhead and the bench's little service light glows green. Someone long ago painted a cheerful OK beside it. For once, it is right." CR>>

<ROUTINE MSG-SOCKET-ALREADY ()
 <TELL "The service light is still green. Unplugging the backup would only make you walk this alley twice." CR>>

<ROUTINE MSG-DOOM ()
 <TELL "'When every doorway leads to the same place, nobody gets lost,' says Doom. Behind him the last door offers you a glimpse of a kitchen table, somewhere with ordinary weather. Doom doesn't turn around. 'I fail to see why you object.'" CR>>

<ROUTINE MSG-DOOM-STRIKE ()
 <TELL "Your blow cuts across Doom's cape and hits nothing. Green light knits back together, button by button. 'If I intended to be punched, I would have attended in person.' The real work is still happening at the Loom." CR>>

<ROUTINE MSG-LOOM ()
 <TELL "Two drawings show how to free the door:" CR "• Turn the market mirror to send sunlight into the tower." CR "• Put a battery in the repair shop socket." CR>
 <COND (<NOT ,BW-EVAC-ROUTE> <MSG-BW-EVACUATION-BLOCK>)>>

<ROUTINE MSG-LOOM-BLOCK ()
 <TELL "The thread is too tight. Try the mirror at the market or the power socket in the repair shop. The stairs south are clear." CR>>

<ROUTINE MSG-WIN-MIRROR ()
 <TELL "You feed the bar of daylight into the Loom's eye. Its needles start walking backward. The last stitch slips loose, then the next, and the doorway swings wide without tearing a single edge. On the far side, a kettle begins to whistle. Doom reaches to mute it, but his green fingers go straight through." CR CR
       "The Loom goes quiet with its thread still on the spool. Whoever eventually repairs these seams will have something to work with." CR>>

<ROUTINE MSG-WIN-CELL ()
 <TELL "You give the backup line one firm pulse. The Loom cuts its own stitch, and the trapped doorway flies open. A shower of loose thread drifts down like gold party streamers. Doom's image tries to finish a sentence and gets as far as 'I alw—' before a tiny spark puts it out." CR CR
       "The old thread burns out as the doorway settles. This time nobody will be able to close it by simply flipping a switch." CR>>

<ROUTINE MSG-END-DIRECT ()
 <TELL "At the doorway Ms. Marvel hands you the red mitten. 'A thank-you gift. Apparently she wants you to keep it in case you have to rescue a cold hand.' Beyond her the skiff passengers are already finding their way home." CR CR
       "THE END: THE LAST DOOR STAYS OPEN" CR>>

<ROUTINE MSG-END-ASSISTED ()
 <TELL "At the doorway Ms. Marvel shows you the chalkboard. Under HEROES, a child's hand has written your name and, underneath it, WINCH. 'I gave it a cup of soup,' says Ms. Marvel. 'It made no promises.'" CR CR
       "THE END: THE LAST DOOR STAYS OPEN" CR>>

<ROUTINE MSG-THEME ()
 <TELL "At a seam between worlds, a loose blue thread trembles as if someone on the other side has just drawn a breath." CR>>

<ROUTINE SUGGEST-ACTIONS ()
 <BW-EARLY-CHOICES>
 <BW-VILLAGE-CHOICES>
 <BW-LATE-CHOICES>
 <BWX-CHOICES>
 <BWD-CHOICES>
 <COND (<AND <NOT ,BW-CHARGED> <IN? ,CELL ,HERE>>
        <CHOICE "bw.cell.retake" "Pick the power cell back up" "take cell" ,CHOICE-PROGRESS 98>)>
 <COND (<==? ,HERE ,SETUP-DESK>
        <CHOICE "bw.profile.spider" "Start as Spider-Man" "choose spider-man" ,CHOICE-PROGRESS 100>
        <CHOICE "bw.profile.storm" "Start as Storm" "choose storm" ,CHOICE-PROGRESS 99>
        <CHOICE "bw.profile.iron" "Start as Iron Man" "choose iron man" ,CHOICE-PROGRESS 98>)
       (<==? ,HERE ,CAMP>
        <CHOICE "bw.camp.ridge" "Return to the sheltered ridge" "south" ,CHOICE-RETURN 60>
        <CHOICE "bw.camp.span" "Go to the bridge" "north" ,CHOICE-PROGRESS 100>
        <CHOICE "bw.camp.helper" "Check in with Ms. Marvel" "examine marvel" ,CHOICE-INVESTIGATE 90>
        <CHOICE "bw.camp.beacon" "Listen to the brass beacon" "examine beacon" ,CHOICE-INVESTIGATE 80>)
       (<==? ,HERE ,SPAN>
        <COND (,EVACUATED
               <CHOICE "bw.span.market" "Cross to the tilted market" "north" ,CHOICE-PROGRESS 100>)
              (T <COND (<NOT ,BW-RESCUE-TRIED>
                          <CHOICE "bw.span.power" "Rescue the boat with your power" "rescue boat" ,CHOICE-PROGRESS 100>)>
                 <CHOICE "bw.span.skiff" "Check the passengers and the rescue line" "examine skiff" ,CHOICE-INVESTIGATE 95>
                 <CHOICE "bw.span.winch" "Haul the skiff in with the winch" "pull winch" ,CHOICE-PROGRESS 90>)>
        <CHOICE "bw.span.camp" "Head back to the rescue camp" "south" ,CHOICE-RETURN 60>)
       (<==? ,HERE ,MARKET>
        <COND (<NOT ,BW-ALIGNED>
               <COND (,BW-MIRROR-SEEN
                      <CHOICE "bw.market.align" "Align the mirror with the tower mark" "turn mirror" ,CHOICE-PROGRESS 100>)
                     (T <CHOICE "bw.market.mirror" "Study the marks on the swiveling mirror" "examine mirror" ,CHOICE-INVESTIGATE 97>)>)>
        <COND (<NOT ,BW-CHARGED>
               <COND (<NOT <FSET? ,CACHE ,OPENBIT>>
                      <CHOICE "bw.market.cache" "Open the emergency supply chest" "open cache" ,CHOICE-INVESTIGATE 96>)
                     (<IN? ,CELL ,CACHE>
                      <CHOICE "bw.market.cell" "Take the power cell" "take cell" ,CHOICE-PROGRESS 98>)>)>
        <CHOICE "bw.market.shop" "Duck into the repair shop" "east" ,CHOICE-INVESTIGATE 90>
        <CHOICE "bw.market.tower" "Climb the stairs to Doom's Loom" "north" ,CHOICE-PROGRESS 92>
        <CHOICE "bw.market.span" "Return to the span" "south" ,CHOICE-RETURN 60>)
       (<==? ,HERE ,WORKSHOP>
        <COND (<AND <NOT ,BW-CHARGED> <IN? ,CELL ,WINNER>>
               <CHOICE "bw.shop.charge" "Power the cable to the tower" "use socket" ,CHOICE-PROGRESS 100>)
              (T <CHOICE "bw.shop.socket" "Check where the emergency cable goes" "examine socket" ,CHOICE-INVESTIGATE 90>)>
        <CHOICE "bw.shop.market" "Go back to the market square" "west" ,CHOICE-RETURN 95>)
       (<==? ,HERE ,TOWER>
        <COND (<AND ,BW-EVAC-ROUTE ,BW-ALIGNED>
               <CHOICE "bw.tower.light" "Use the daylight to unwind the last stitch" "use loom" ,CHOICE-PROGRESS 100>)>
        <COND (<AND ,BW-EVAC-ROUTE ,BW-CHARGED>
               <CHOICE "bw.tower.charge" "Send emergency power through the Loom" "focus loom" ,CHOICE-PROGRESS 99>)>
        <CHOICE "bw.tower.loom" "Read the diagrams on the Loom" "examine loom" ,CHOICE-INVESTIGATE 95>
        <CHOICE "bw.tower.doom" "Hear Doom's argument for closing the exits" "examine doom" ,CHOICE-INVESTIGATE 80>
        <CHOICE "bw.tower.market" "Take the stairs back to the market" "south" ,CHOICE-RETURN 90>)>>

;"Landing and ridge."
<ROUTINE MSG-EARLY-OPENING ()
 <TELL "A machine in Central Park snatched you from Earth. Now you're on Battleworld, and you hear cries for help." CR>>
<ROUTINE MSG-LANDING ()
 <TELL "Grass gives way to red stone on this wide plain. Magneto stands by the wreck. The cries come from beyond the ridge to the north." CR>>
<ROUTINE MSG-MAGNETO ()
 <TELL "'The Beyonder put me on your side,' says Magneto. 'He promised a prize if we beat our enemies. I say we help those people instead.' He points north." CR>>
<ROUTINE MSG-WRECK ()
 <TELL "It's the ring that brought you here. From it you saw two things: pieces of other worlds forming Battleworld, and a blast hurling Doom and Galactus away when they challenged the Beyonder." CR>>
<ROUTINE MSG-COIL ()
 <TELL "It's wire wound in a tight spiral. A tiny shield is stamped on one end." CR>>
<ROUTINE MSG-RIDGE ()
 <TELL "A shield relay stands on the ridge. ">
 <COND (,BW-SHIELD <TELL "A shield covers the path north to camp. ">)
       (T <TELL "Kang's shots hit the rocks on the path north to camp. ">)>
 <TELL "The plain lies south. ">
 <COND (,BW-SHIELD <TELL "The shelter passages are east under the shield." CR>)
       (T <TELL "The exposed way east is unsafe until the relay is fixed." CR>)>>
<ROUTINE MSG-RELAY ()
 <COND (,BW-SHIELD <MSG-RELAY-DONE>)
       (T <TELL "The relay makes a shield when it has power. Its empty slot is just the size of a small coil and has a shield mark." CR>)>>
<ROUTINE MSG-RELAY-FIXED ()
 <TELL "Click! A shield catches Kang's next shot. Magneto lifts a slab out of the way, and people run north to camp." CR> <MSG-EARLY-OBJECTIVE>>
<ROUTINE MSG-RELAY-DONE () <TELL "The shield hums steadily over the path. The camp is open to the north." CR>>
<ROUTINE MSG-ATTACK ()
 <TELL "Kang's shots block the path to camp. Fix the shield relay">
 <COND (<NOT ,BW-SHIELD-POWER-TRIED> <TELL " or type 'focus relay' to use your power">)>
 <TELL "." CR>>
<ROUTINE BW-EARLY-CHOICES ()
 <COND (<EQUAL? ,HERE ,LANDING>
        <CHOICE "bw.landing.magneto" "Talk with Magneto" "examine magneto" ,CHOICE-INVESTIGATE 95>
        <CHOICE "bw.landing.wreck" "Inspect the wreck" "examine wreck" ,CHOICE-INVESTIGATE 85>
        <COND (<IN? ,COIL ,LANDING> <CHOICE "bw.landing.coil" "Pick up the copper coil" "take coil" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.landing.ridge" "Go to the ridge" "north" ,CHOICE-PROGRESS 90>)
       (<EQUAL? ,HERE ,RIDGE> <COND (<NOT ,BW-SHIELD>
                 <COND (<NOT ,BW-SHIELD-POWER-TRIED> <CHOICE "bw.ridge.power" "Protect the path with your power" "focus relay" ,CHOICE-PROGRESS 98>)>
                 <COND (<IN? ,COIL ,RIDGE> <CHOICE "bw.ridge.coil" "Pick up the coil" "take coil" ,CHOICE-PROGRESS 99>)>
                 <CHOICE "bw.ridge.relay" "Inspect the damaged relay" "examine relay" ,CHOICE-INVESTIGATE 95>
                 <COND (<IN? ,COIL ,WINNER> <CHOICE "bw.ridge.fix" "Fit the coil into the relay" "put coil in relay" ,CHOICE-PROGRESS 100>)>)
                (T <CHOICE "bw.ridge.camp" "Follow the sheltered path to camp" "north" ,CHOICE-PROGRESS 100>)>
          <CHOICE "bw.ridge.plain" "Return to the plain" "south" ,CHOICE-RETURN 60>)>>

<ROUTINE MSG-EARLY-OBJECTIVE () <TELL "Doom's face flashes above camp. 'My Loom will stitch shut your last door home!' The path north is safe now." CR>>
<ROUTINE MSG-SHIELD-POWER ()
 <COND (<EQUAL? ,RPG-PRESET-INDEX 1> <TELL "You spin a web canopy between the rocks, catching the incoming shots before they can reach the path." CR>)
       (<EQUAL? ,RPG-PRESET-INDEX 2> <TELL "You summon a circling wind that bends the shots harmlessly into the sky and shelters the path." CR>)
       (T <TELL "You redirect your armor's field into a broad barrier; Kang's shots flare against it and fade." CR>)>>
<ROUTINE MSG-SHIELD-FAIL () <TELL "Kang's shots break through. Try fitting the copper coil from the plain into the relay. There's time." CR>>

;"Village."
<ROUTINE MSG-MARKET-SCALES ()
 <COND (<NOT ,BW-WEIGHED> <TELL "One pan of the market scales hangs crooked. ">)
       (T <TELL "The market scales hang level. ">)>
 <TELL "The village lies west." CR>>
<ROUTINE MSG-FOUND-CLAPPER ()
 <TELL "You lift the crooked pan. A brass clapper rolls out from underneath, wobbling in smaller and smaller circles. Its worn loop is much too big for a grocer's weight." CR>>
<ROUTINE MSG-EMPTY-SCALES () <TELL "The pans hang level now. A single apple sends the needle bobbing." CR>>
<ROUTINE MSG-CLAPPER () <TELL "A loop at one end, a polished spot on either cheek. This little tongue has spent years swinging inside something." CR>>
<ROUTINE MSG-VILLAGE ()
 <TELL "Red dust sweeps through the village. Zsaji stands by a bell. The market is east, the commons north, and Chalk Court west." CR>
 <COND (<EQUAL? ,BW-SIGNAL-ROUTE 1> <TELL "A blue flag is up. People are gathering for Mill Walk." CR>)
       (<EQUAL? ,BW-SIGNAL-ROUTE 2> <TELL "An amber flag is up. People are gathering for the ferry." CR>)>>
<ROUTINE MSG-BELL ()
 <TELL "The bell hangs silent. Inside is an empty hook where its clapper should hang." CR>>
<ROUTINE MSG-BELL-FITTED () <TELL "The brass loop sits snug on the hook. The bell is ready for someone to pull its rope." CR>>
<ROUTINE MSG-ZSAJI ()
 <COND (,BW-BELL-RUNG <TELL "Zsaji shows you how to say welcome in her language. She makes room on the step. That part needs no translation." CR>)
       (T <TELL "Zsaji draws two shepherds in the dust. A faint whistle comes from the hill. She points to the bell: they're lost and need a sound to follow." CR>)>>
<ROUTINE MSG-HEALING () <TELL "Zsaji sees you rubbing the bruise from the skiff line. She offers her hand. Warmth slips under your sleeve and the ache eases. You regain 5 Health." CR>>
<ROUTINE MSG-ANSWERING-BELLS () <TELL "One pull sends a low note rolling out into the dust. Two high whistles answer. A pair of shepherds appear with their sleeves tied together so they can't lose each other. Zsaji ladles supper into both bowls." CR>>
<ROUTINE MSG-ALL-HOME () <TELL "The two shepherds tap their spoons against their empty bowls in time with the bell. Everyone is accounted for." CR>>
<ROUTINE MSG-VILLAGE-FAREWELL () <TELL "From the village, one low bell rings you safely through." CR>>
<ROUTINE BW-VILLAGE-CHOICES ()
 <COND (<==? ,HERE ,MARKET>
        <COND (<NOT ,BW-WEIGHED>
               <CHOICE "bw.market.scales" "See what's tipping the scales" "examine scales" ,CHOICE-INVESTIGATE 89>)>
        <CHOICE "bw.market.village" "Visit the healer's village" "west" ,CHOICE-INVESTIGATE 88>)
       (<==? ,HERE ,VILLAGE>
        <CHOICE "bw.village.healer" "Sit with Zsaji" "examine zsaji" ,CHOICE-INVESTIGATE 93>
        <COND (<IN? ,CLAPPER ,WINNER>
               <CHOICE "bw.village.fit" "Hook the clapper inside the bell" "put clapper in bell" ,CHOICE-PROGRESS 99>)
              (<AND <IN? ,CLAPPER ,BELL> <NOT ,BW-BELL-RUNG>>
               <CHOICE "bw.village.ring" "Ring the shepherds home" "pull bell" ,CHOICE-PROGRESS 100>)
              (T <CHOICE "bw.village.bell" "Inspect the meeting-house bell" "examine bell" ,CHOICE-INVESTIGATE 92>)>
        <CHOICE "bw.village.market" "Follow the lane to the market" "east" ,CHOICE-RETURN 90>)>
 <COND (<IN? ,CLAPPER ,HERE>
        <CHOICE "bw.clapper.take" "Pick up the brass clapper" "take clapper" ,CHOICE-INVESTIGATE 99>)>>

;"Taa II."
<SYNTAX ACCEPT OBJECT = V-BW-ACCEPT>
<SYNTAX REFUSE OBJECT = V-BW-REFUSE>
<SYNONYM TURN REVERSE>

<ROUTINE MSG-BW-OFFER-PRESENCE ()
 <COND (,BW-OFFER-REFUSED <TELL "Doom's rejected offer still glows." CR>)
       (T <TELL "Doom's offer glows on a sign." CR>)>>
<ROUTINE MSG-BW-OFFER ()
 <TELL "'I can send you all home,' says Doom. 'In return, you must always obey me.'" CR "Type 'accept offer' to take the deal and end the story, or 'refuse offer' to keep looking for your own way." CR>>
<ROUTINE MSG-BW-OFFER-FIRST ()
 <TELL "Read Doom's offer before you decide. Try READ INSCRIPTION." CR>>
<ROUTINE MSG-BW-ALREADY-REFUSED () <TELL "You have already refused to surrender your freedom. Doom has heard your answer." CR>>
<ROUTINE MSG-BW-REFUSED () <TELL "'Home isn't a gift if you own the people who live there,' you tell him. Doom's image stiffens. 'Then find your own way.' You intend to do just that." CR>>
<ROUTINE MSG-BW-ACCEPT-END ()
 <TELL "Doom sends everyone home. The passengers run to their families. Then his voice crackles in your ear. 'I have your first orders.'" CR CR "THE END: DOOM'S BARGAIN" CR>>
<ROUTINE MSG-BW-WORLDSHIP ()
 <TELL "Galactus's ship hums like a singing glass. ">
 <COND (,BW-KLAW-FREE <TELL "Klaw stands beside the open prism. ">)
       (T <TELL "Klaw is trapped in a clear prism. ">)>
 <TELL "The converter room is north, the dock landing east, and the tower south. A ladder rises to the records deck." CR>>
<ROUTINE MSG-BW-CONVERTER ()
 <TELL "Huge pipes hum in the converter room. Doom's plans lie beside a lever. The sound gallery is south and the return station east." CR>>
<ROUTINE MSG-BW-KLAW ()
 <COND (,BW-KLAW-FREE <TELL "'Galactus built the converter to drain the planet,' says Klaw. 'Doom meant to steal that power. You can send it back.'" CR>)
       (T <TELL "Klaw is made of sound. In the prism he can barely squeak. 'Doom locked me in. Please open the catch!'" CR>)>>
<ROUTINE MSG-BW-KLAW-STRIKE () <TELL "The prism rings like a struck glass. 'Please don't do that again,' says Klaw. There is a catch on the prism." CR>>
<ROUTINE MSG-BW-PRISM ()
 <TELL "The prism traps every sound Klaw makes. Push the catch marked RELEASE to open it." CR>>
<ROUTINE MSG-BW-PRISM-OPEN () <TELL "The catch is open and Klaw is free. The empty prism gives a tiny, satisfied ping." CR>>
<ROUTINE MSG-BW-FREE ()
 <TELL "The prism opens like a flower. Klaw steps out and plays a thank-you tune. 'Read Doom's plans in the next room. You can give the power back to Battleworld.'" CR>>
<ROUTINE MSG-BW-PLANS ()
 <TELL "Doom planned to steal the power that Galactus drained from Battleworld. The drawing shows a way to send it back: turn the lever to RETURN." CR>>
<ROUTINE MSG-BW-PLANS-HINT () <TELL "The plans are fixed under glass. You can read the diagram without taking them." CR>>
<ROUTINE MSG-BW-REVERSE ()
 <TELL "One marking points toward the planet, the other away. Read Doom's plans to find the right setting." CR>>
<ROUTINE MSG-BW-REVERSE-BLOCK ()
 <TELL "The lever could send the power either way. Read Doom's plans first." CR>>
<ROUTINE MSG-BW-REVERSE-END ()
 <TELL "You turn the control to RETURN. The pipes sing in reverse; the Loom releases its thread and the last door swings open. Across Battleworld, dark windows glow again as the stolen energy returns to homes and shelters." CR CR>
 <COND (,BW-OFFER-REFUSED <TELL "You kept your answer to Doom, and found a way to help without giving up your freedom. ">)>
 <COND (,BW-KLAW-FREE <TELL "Klaw sends a clear note down the docking bridge. Ms. Marvel answers with a cheer. " >)>
 <TELL "The passengers cross home, while the Worldship's lamps settle to a quiet glow. Doom's promise of wishes has lost its power over them: they have chosen their own way home." CR CR "THE END: THE LAST DOOR STAYS OPEN" CR>>
<ROUTINE BW-LATE-CHOICES ()
 <COND (<EQUAL? ,HERE ,TOWER>
        <COND (<NOT ,BW-OFFER-SEEN> <CHOICE "bw.offer.hear" "Read Doom's offer" "read offer" ,CHOICE-INVESTIGATE 98>)
              (<NOT ,BW-OFFER-REFUSED>
               <CHOICE "bw.offer.accept" "Take the deal and end the story" "accept offer" ,CHOICE-PROGRESS 70>
               <CHOICE "bw.offer.refuse" "Refuse Doom's deal" "refuse offer" ,CHOICE-PROGRESS 90>)>
        <CHOICE "bw.tower.ship" "Cross to Galactus's Worldship" "north" ,CHOICE-INVESTIGATE 85>)
       (<EQUAL? ,HERE ,BW-WORLDSHIP>
        <CHOICE "bw.ship.klaw" "Listen to Klaw" "examine klaw" ,CHOICE-INVESTIGATE 90>
        <COND (<NOT ,BW-KLAW-FREE> <CHOICE "bw.ship.prism" "Open the sound prism" "open prism" ,CHOICE-PROGRESS 98>)>
        <CHOICE "bw.ship.converter" "Visit the converter chamber" "north" ,CHOICE-PROGRESS 95>
        <CHOICE "bw.ship.tower" "Return to the tower" "south" ,CHOICE-RETURN 80>)
       (<EQUAL? ,HERE ,BW-CONVERTER>
        <COND (<NOT ,BW-PLAN-READ> <CHOICE "bw.converter.plans" "Read Doom's plans" "read plans" ,CHOICE-INVESTIGATE 99>)
              (,BW-RETURN-READY <CHOICE "bw.converter.reverse" "Return the stolen energy" "turn lever" ,CHOICE-PROGRESS 100>)>
        <CHOICE "bw.converter.gallery" "Return to the sound gallery" "south" ,CHOICE-RETURN 80>)>>
