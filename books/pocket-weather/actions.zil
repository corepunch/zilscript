<SYNTAX SHOW OBJECT (HAVE) TO OBJECT (FIND ACTORBIT) = V-SHOW>
<SYNTAX HINT = V-WEATHER-HINT>
<SYNTAX TURN OBJECT = V-SPIN>
<SYNTAX WRAP OBJECT AROUND OBJECT = V-TIE>
<SYNTAX STEAM OBJECT OVER OBJECT = V-STEAM>
<SYNTAX CLEAR OBJECT WITH OBJECT (HELD CARRIED HAVE) = V-DIG>
<SYNTAX SCOOP OBJECT WITH OBJECT (HELD CARRIED HAVE) = V-DIG>
<SYNTAX WRITE OBJECT = V-WRITE>
<SYNTAX CHOOSE OBJECT = V-CHOOSE-RAIN>
<SYNTAX DRIZZLE OBJECT = V-DRIZZLE>
<SYNTAX SHOWER OBJECT = V-SHOWER>
<SYNTAX WALK ACROSS OBJECT (IN-ROOM ON-GROUND) = V-CROSS>
<SYNTAX STAND ON OBJECT (FIND SURFACEBIT IN-ROOM ON-GROUND) = V-PW-STAND-ON>

;"The terrace's spring carries a knock to the perch. Hearing the approach
  is separate from releasing the catch; neither state runs on a clock."
<CONSTANT ROOF-QUIET 0>
<CONSTANT ROOF-SET 1>
<CONSTANT ROOF-HEARD 2>
<GLOBAL ROOF-SIGNAL ROOF-QUIET>

<ROUTINE V-VERSION ()
	<TELL "The Pocket Weather Bureau|Studio Null, 2026|Release " N ,RELEASEID CR>>

<ROUTINE GO ()
	<V-VERSION> <CRLF>
	<SETG COMPACT-ROOM-LISTS T>
	<SETG HERE ,DISPATCH> <SETG VERBOSE T> <SETG LIT T>
	<SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
	<TELL "You are the newest apprentice at the Pocket Weather Bureau, in a town so small it measures rain in a thimble. This morning your very first forecast got away from you: Nimbus, the town's only rain cloud, has slipped off to hide. The weather vane will not turn, the garden is thirsty, and the Postmaster wants the cloud brought back before the parade." CR CR>
	<TELL D ,HERE CR>
	<V-LOOK> <MAIN-LOOP> <AGAIN>>
<ROUTINE DISPATCH-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "You are in the Dispatch Post, a round office barely wider than a garden shed. The letter pigeonholes go right up to the ceiling, and rain beads on the brass dispatch bell on the counter.">
	 <COND (<AND ,AGREED <IN? ,MICA ,DISPATCH>> <TELL " Mica waits beside the bell for your revised forecast, her fingers still for once.">)
	       (<IN? ,MICA ,DISPATCH> <TELL " Postmaster Mica stands beside the bell with an unfinished forecast, tapping one foot.">)
	       (T <TELL " The Postmaster is out just now.">)>
	 <TELL " The warm terrace is north, and the kitchen, smelling of baking, is west. The archive is down to the south, and the forecast balcony is east." CR>)>>
<ROUTINE TERRACE-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "You are on the Warm Tile Terrace, a flat stretch of red roof behind the post. Warm from the morning, a row of red tiles ticks underfoot, each one answering the last.">
	 <COND (,PUBLISHED
	        <COND (<IN? ,CLOUD ,TERRACE> <TELL " Nimbus the cloud hovers just above them as the revised forecast hums overhead.">)
	              (T <TELL " The revised forecast hums overhead.">)>)
	       (<AND ,AGREED <IN? ,CLOUD ,TERRACE>> <TELL " Nimbus the cloud hovers just above them, ready to choose the rain together.">)
	       (,WIND-KNOWN <TELL " A steady breeze blows from the hollow toward the garden, and the vane overhead swings with it.">)
	       (<IN? ,ROOK ,ROOKERY> <TELL " High overhead, the vane is stuck fast, though the air is moving.">)
       (T <TELL " High overhead, the vane rocks free for the first time today. Up on the perch you could test where the wind will carry the rain.">)>
	 <TELL " The dispatch post is back to the south, and the rain garden lies east. The whisper arch is north, and a short ladder climbs up to the vane perch." CR>)>>
<ROUTINE VANE-DECK-F (RARG)
	<COND (<AND <EQUAL? .RARG ,M-ENTER> <EQUAL? ,ROOF-SIGNAL ,ROOF-SET>>
	       <SETG ROOF-SIGNAL ,ROOF-HEARD>
	       <COND (<IN? ,ROOK ,VANE-DECK>
	              <TELL "Aster leans over the railing. “If that's the roof calling, I'm not in.”" CR>)
	             (<IN? ,ROOK ,ROOKERY>
	              <TELL "From the rookery comes Aster's voice. “If that's the roof calling, I'm not in.”" CR>)>
	       <RFALSE>)
	      (<EQUAL? .RARG ,M-LOOK>
	 <TELL "You are on the Weathercock Perch, a little railed ledge at the very top of the post. The weather vane stands here, a brass rooster riding a long arrow. Far below, the warm tiles of the terrace look like fish scales.">
	 <COND (<IN? ,ROOK ,ROOKERY> <TELL " The arrow does not move at all; something in the rookery seems to be holding its counterweight.">)
	       (T <TELL " Aster the rook sits on the rail beside you, admiring his new treasure.">)>
	 <TELL " The ladder leads down to the terrace, and the rookery is west. A gray flag tugs at the rail further east." CR>)>>
<ROUTINE ROOKERY-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "You are in the Button Rookery, a loft lined with untidy nests. Bottle tops and thimbles are wedged into them, and warm puffs of lemony soap drift up from the laundry below.">
	 <COND (<IN? ,ROOK ,ROOKERY> <TELL " Aster the rook stands with one foot on the vane's counterweight, humming a weather joke he never quite finishes.">)
	       (T <TELL " The nests are empty now, and the vane's counterweight swings free in the draught.">)>
	 <TELL " The vane perch is east, and the laundry is below, to the south." CR>
        <TELL "Above the nests, the roof slates catch the light. You can climb up to Gutter Crown." CR>)>>
<ROUTINE LAUNDRY-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "You are in the Pocket Laundry, a steamy little room criss-crossed with drying lines. Clothes pegs click in the warm air, and a tub of lemon suds stands underneath. A laundry apron hangs from a hook beside it">
	 <COND (<FSET? ,BUTTON ,INVISIBLE> <TELL ", its pockets bulging.">)
	 (T <TELL ", its pockets flat">
	    <COND (<AND <FSET? ,BUTTON ,NDESCBIT> <IN? ,BUTTON ,LAUNDRY>>
		   <TELL ", a brass button">
		   <COND (<AND <FSET? ,RIBBON ,NDESCBIT> <IN? ,RIBBON ,LAUNDRY>> <TELL " and a soft ribbon">)>
		   <TELL " at its foot">)
		  (<AND <FSET? ,RIBBON ,NDESCBIT> <IN? ,RIBBON ,LAUNDRY>> <TELL ", a soft ribbon at its foot">)>
	    <TELL ".">)>
	 <TELL " The kitchen is east, and the rookery is up to the north. Under the dripping lines, three steps lead down to a rinse mat." CR>)>>
<ROUTINE KITCHEN-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "You are in the Steam Kitchen, where the Bureau's biscuits are baked. The air is warm and damp, and a fine dust of flour lies over everything. A steaming kettle puffs away on the stove, and Baker Pip ">
	 <COND (,AGREED <TELL "is planning biscuits shaped like commas: a pause you can eat.">)
	 (,REPORT-READ <TELL "has stopped humming and is quietly thinking.">)
	 (T <TELL "hums beside it very badly, with excellent rhythm.">)>
	 <TELL " The laundry is west, and the dispatch post is back to the east." CR>
        <TELL "Below the stove, warmth comes up on your shoes. There's a way down to Cinder Vestibule." CR>)>>
<ROUTINE GARDEN-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "You are in the Thimble Rain Garden, a patch of soil no bigger than a tablecloth. In the sun the thirsty seedlings curl their leaves into spoons, with nothing to catch.">
	 <COND (,GUTTER-READY <TELL " A freshly cleared gutter curls around their roots, waiting for rain.">)
	 (T <TELL " A narrow gutter winds between them, but a dry crust of soil blocks it.">)>
	 <TELL " The warm terrace is back to the west, and the seed shed stands to the east." CR>
        <TELL "The empty channels all run downhill. You can follow them down to the Sill of Twelve Saucers. A stepping stone leads north along the new green shoots." CR>)>>
<ROUTINE SHED-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK> <TELL "You are in the Seed Shed, a cramped wooden hut that smells of seed sacks and dry earth. A large rain chart is pinned to the back wall, its corners curling in the dry air. Back west is the garden. Between the pots, a low opening goes north." CR>)>>
<ROUTINE ARCH-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "You are beneath the Whisper Arch, a curved stone gateway draped in ivy. A wind chime of hard metal tubes hangs from its keystone.">
	 <COND (<IN? ,RIBBON ,CHIME> <TELL " With its clapper wrapped in the soft ribbon, it makes only a soft wooden chuckle, and you can hear the breeze again.">)
	 (T <TELL " It clangs so hard in every gust that words break against it.">)>
	 <TELL " Through the arch to the east lies Cloud Hollow, and the path runs back south to the terrace." CR>)>>
<ROUTINE HOLLOW-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "You are in Cloud Hollow, a round dip in the hillside carpeted with soft moss. It is cool and damp here, like the inside of a watering can.">
	 <COND (<IN? ,CLOUD ,HOLLOW> <TELL " Nimbus the cloud hangs just above your knees, so full of rain that it trembles.">)
	 (T <TELL " The cloud has gone, but the hollow still smells of rain that has decided where to go.">)>
	 <TELL " The original path runs back west through the whisper arch." CR>
        <TELL "A track of pressed moss climbs out of the hollow toward the quiet shelters. You can follow it up." CR>)>>
<ROUTINE ARCHIVE-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "You are in the Folded Yesterday Archive, a cool cellar where the Bureau keeps its old weather. It smells of old string and damp stone, and somewhere in the dark a drip keeps time.">
	 <COND (<FSET? ,WEATHERBOX ,OPENBIT> <TELL " The brass weatherbox stands open in the middle of the floor.">)
	       (T <TELL " In the middle of the floor sits a brass weatherbox, its corners cold and beaded with damp.">)>
	 <TELL " Steps lead back up north to the dispatch post." CR>
        <TELL "Light leaks from the public intake floor above. Go up if you want to see what the Bureau refused to file." CR>)>>
<ROUTINE BROADCAST-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "You are on the Forecast Balcony, a narrow ledge above the town square. The parade bunting snaps below your knees, where the rows of little roofs begin.">
	 <COND (<AND ,PUBLISHED <IN? ,CARD ,SLOT>> <TELL " Your card hums its forecast from the broadcast slot in the railing">)
	       (,PUBLISHED <TELL " Your forecast hums through the broadcast slot in the railing">)
	       (<HELD? ,CARD> <TELL " Your card grows warm as you near the humming broadcast slot in the railing">)
	       (T <TELL " A broadcast slot in the railing hums softly, waiting for a forecast">)>
	 <COND (<IN? ,MICA ,BROADCAST> <TELL ", and Mica stands beside you, listening">)>
	 <TELL ". The dispatch post is back through the door to the west." CR>)>>

<ROUTINE BELL-F ()
	<COND (<VERB? EXAMINE> <TELL "The small, solid bell smells of wet brass. Its note cannot order anyone about.">
	 <COND (<AND <IN? ,CARD ,DISPATCH> <NOT <FSET? ,CARD ,TOUCHBIT>>>
	        <TELL " One corner of a blank weather card sticks out from under its base.">)>
	 <CRLF>)
	 (<VERB? LISTEN> <TELL "Even sitting still, the bell gives a faint brass hum whenever a door closes somewhere in the post." CR>)
	 (<VERB? SMELL> <TELL "Wet brass and a little rain, like a coin left out in the weather." CR>)
	 (<VERB? RUB> <TELL "The brass is cold and wet with rain beads. Your fingertip leaves a bright, dry stripe across it." CR>)
	 (<VERB? LOOK-UNDER LOOK-BEHIND SEARCH>
	  <COND (<AND <IN? ,CARD ,DISPATCH> <NOT <FSET? ,CARD ,TOUCHBIT>>> <TELL "You tip your head. A blank weather card is tucked under the bell's base, one corner showing." CR>)
	        (T <TELL "Only a ring of dust where the bell has stood for years." CR>)>)
	 (<VERB? PUSH MOVE> <TELL "The heavy bell slides half a finger. Its clapper gives a cross little tick.">
	  <COND (<AND <IN? ,CARD ,DISPATCH> <NOT <FSET? ,CARD ,TOUCHBIT>>> <TELL " A corner of the blank weather card peeks out from under it.">)> <CRLF>)
	 (<VERB? KICK ATTACK> <TELL "A bell is for calling people, not for kicking. You give it a polite nod instead." CR>)
	 (<VERB? RING>
	 <COND (<NOT <IN? ,MICA ,DISPATCH>> <TELL "Ting! The note hangs in the empty post. Mica is listening at the forecast balcony east." CR>)
	 (,AGREED <TELL "Ting! Mica bows. “Apprentice present. Cloud back by choice. A better sort of forecast.”" CR>)
	 (T <TELL "Ting! Mica bows. “Apprentice present. Cloud absent. See the forecast, then follow your observations.”" CR>)>)>>
<ROUTINE APRON-F ()
	<COND (<VERB? SMELL> <TELL "Lemon soap, flour and a little bit of kettle steam. It smells like Pip's busiest mornings." CR>)
	 (<VERB? RUB> <TELL "The cloth is stiff where the soap dried. The pockets feel lumpy under your hand." CR>)
	 (<VERB? TAKE WEAR> <TELL "It is Pip's working apron, and much too big for you. The pockets are another matter." CR>)
	 (<VERB? EXAMINE SEARCH LOOK-INSIDE LOOK-UNDER>
	 <COND (<FSET? ,BUTTON ,INVISIBLE>
	 <MOVE ,DETAIL-WOOL-THREAD ,LAUNDRY> <FCLEAR ,BUTTON ,INVISIBLE> <FCLEAR ,RIBBON ,INVISIBLE> <THIS-IS-IT ,BUTTON>
	 <TELL "The cloth is stiff with dried soap. You turn out the pockets. A brass button and a soft ribbon tumble free. Neither has an owner now. Pip believes in useful pockets." CR>)
	 (T <TELL "The pockets are empty. One has a round sun-faded patch where the button lay, and the other has a loose wool thread caught in its seam." CR>)>)>>
<ROUTINE BUTTON-F ()
	<COND (<VERB? EXAMINE> <TELL "A brass sun small enough for a rook to carry. Its old stitches have been carefully removed." CR>)
	 (<VERB? RUB> <TELL "You polish the button on your sleeve. The little sun shines brighter, as if it had just risen." CR>)
	 (<VERB? SMELL> <TELL "It smells of brass and lemon soap, like a coin that has been through the wash." CR>)
	 (<VERB? EAT> <TELL "It is a button, not a biscuit. Pip would be very disappointed in you." CR>)>>
<ROUTINE ROOK-F ()
	<COND (<VERB? PLAY> <TELL "Aster plays catch with a bottle top, tossing it up and snapping it out of the air. “Your turn,” he says, and keeps it." CR>)
	      (<VERB? EXAMINE> <COND (<IN? ,BUTTON ,ROOK> <TELL "Aster turns the brass button until its tiny sunrise catches his eye. His foot is off the counterweight." CR>)
	 (T <TELL "Aster's foot keeps the vane still. “Wind steals everything. Something shiny that stays mine would be fair exchange.”" CR>)>)
	 (<AND <VERB? GIVE> <EQUAL? ,PRSI ,ROOK>>
	 <COND (<EQUAL? ,PRSO ,BUTTON>
	 <COND (<AND <HELD? ,BUTTON> <ACCESSIBLE? ,BUTTON>>
	 <MOVE ,BUTTON ,ROOK> <MOVE ,ROOK ,VANE-DECK>
	 <TELL "Aster accepts the brass button. He releases the counterweight and hops east to the perch. “A fair exchange! You may turn the vane now.”" CR>)
	 (T <TELL "You must be holding the button to make the trade." CR>)>)
	 (T <TELL "Aster wants something bright, small, and his to keep. He refuses politely." CR>)>)
	 (<VERB? TELL>
	 <COND (<EQUAL? ,PRSI ,JOKE> <TELL "“I wondered whether the weather would weather the weather,” Aster says. “It did. I didn't.” He laughs at the correct volume for seven birds." CR>)
	 (<EQUAL? ,PRSI ,PROMISE> <TELL "“A trade is a promise with two ends,” says Aster. “No grabbing.”" CR>)
	 (T <COND (<IN? ,BUTTON ,ROOK> <TELL "“A fair trade lets things move,” Aster says. “The forecast is yours to check now. Promise kept. Want a joke?”" CR>) (T <TELL "“The forecast says downwind. The vane can't show you downwind while I'm holding it. A promise of a shiny trade might help. Or ask for a joke.”" CR>)>)>)
	 (<AND <VERB? SHOW> <EQUAL? ,PRSO ,BUTTON>> <TELL "Aster leans forward. “Yes. Give it to me, and the wind is yours.”" CR>)
	 (<VERB? LISTEN> <TELL "Aster hums under his breath, tries the first line of a joke, and stops just before the funny part." CR>)
	 (<VERB? RUB> <TELL "Aster lets you stroke one glossy black wing, then shuffles politely out of reach. “Feathers are not for trading.”" CR>)
	 (<VERB? KICK ATTACK> <TELL "Aster gives you a long, offended look. You decide that fair trades work better." CR>)>>
<ROUTINE VANE-F ()
	<COND (<VERB? EXAMINE READ>
	 <COND (,WIND-KNOWN <TELL "The vane shows a steady breeze toward the garden below. A cloud can travel that way without crossing the parade." CR>)
	 (<IN? ,ROOK ,ROOKERY> <TELL "The brass arrow is held perfectly still. Its counterweight reaches into the rookery west, where something is gripping it. Once free, the vane can be turned to test the wind." CR>)
	 (T <TELL "The counterweight is free. Turn the vane gently and let the breeze find its own direction." CR>)>)
	 (<VERB? SPIN>
	 <COND (<IN? ,ROOK ,ROOKERY> <TELL "It will not turn while Aster grips the counterweight in the rookery west." CR>)
	 (T <SETG WIND-KNOWN T> <TELL "You turn the vane gently, then let it find its own answer. The breeze runs from the hollow toward the rain garden, away from the parade. You have measured a safe route." CR>)>)
	 (<VERB? LISTEN> <COND (<NOT <EQUAL? ,ROOF-SIGNAL ,ROOF-QUIET>>
	        <TELL "A thin buzz stops when you lean close, then starts again. The spring catch at the foot of the vane is caught on a tooth; a light touch would let it go." CR>)
	       (<IN? ,ROOK ,ROOKERY> <TELL "Not a creak. The vane is held so still that even its pole is silent." CR>) (T <TELL "The pole gives a soft, thinking squeak, like a door that might open." CR>)>)
	 (<VERB? RUB>
	  <TELL "The brass rooster is warm from the sun on one side and cool on the other. Its tail feathers are worn smooth by years of wind." CR>)
	 (<VERB? PUSH MOVE KICK> <COND (<IN? ,ROOK ,ROOKERY> <TELL "You push. The vane does not budge; something at the other end of its counterweight is holding on tight." CR>) (T <TELL "A shove would only tell you which way you pushed. Better to turn it gently and let the wind answer." CR>)>)>>
<ROUTINE VANE-CATCH-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (<EQUAL? ,ROOF-SIGNAL ,ROOF-QUIET>
               <TELL "A thin brass catch at the foot of the vane, resting clear of the spring" ,PERIOD>)
              (T <TELL "The spring is wound tight against one tooth of " THE ,VANE-CATCH ". A touch would release it" ,PERIOD>)>)
       (<VERB? RUB>
        <COND (<EQUAL? ,ROOF-SIGNAL ,ROOF-QUIET>
               <TELL "The catch moves freely. The spring is at rest" ,PERIOD>)
              (T <SETG ROOF-SIGNAL ,ROOF-QUIET>
                 <TELL "At your touch, the spring catch lets go. The little brass rooster gives two dry clucks without turning its head." CR>
                 <COND (<IN? ,ROOK ,VANE-DECK>
                        <TELL "Aster puts one wing over his button. “That bird can ask for its own breakfast.”" CR>)
                       (<IN? ,ROOK ,ROOKERY>
                        <TELL "From the west, Aster calls, “Two knocks means come in. It does not mean help yourself to my buttons.”" CR>)>)>
        <RTRUE>)>>

<ROUTINE SPOON-F () <COND (<VERB? EXAMINE> <TELL "A narrow baking spoon. It could scoop a tiny channel without tugging any roots." CR>)
	 (<VERB? SMELL> <TELL "Vanilla and cinnamon. Somebody licked this spoon very recently." CR>)
	 (<VERB? RUB> <TELL "The bowl is narrow and smooth, worn thin at the tip from scraping the corners of mixing bowls." CR>)
	 (<VERB? WAVE> <TELL "You give the spoon one brisk circle. Anyone watching would assume you know how to conduct an orchestra of puddings." CR>)>>

<ROUTINE RIBBON-F ()
	<COND (<VERB? RUB> <TELL "The wool is soft and a little fuzzy. It would muffle anything you wrapped it around." CR>)
	 (<VERB? SMELL> <TELL "It smells of sheep and lemon soap." CR>)
	 (<VERB? EXAMINE> <TELL "Soft wool, long enough to pad a clapper. It can be tied and untied without a knot you need teeth for." CR>)
	 (<VERB? WAVE> <TELL "The ribbon makes a little sheep-shaped cloud in the air, then drops straight again." CR>)
	 (<VERB? WEAR> <TELL "You try the ribbon as a sash. It makes a very grand belt for a very small parcel, so you keep it free for useful work." CR>)
	 (<AND <VERB? TAKE> <IN? ,RIBBON ,CHIME>> <UNPAD-CHIME>)
	 (<VERB? TIE> <PAD-CHIME>)
	 (<VERB? UNTIE> <UNPAD-CHIME>)>>
<ROUTINE PAD-CHIME ()
	<COND (<NOT <OR <AND <EQUAL? ,PRSO ,RIBBON> <EQUAL? ,PRSI ,CHIME ,CHIME-CLAPPER>>
	 <AND <EQUAL? ,PRSO ,CHIME ,CHIME-CLAPPER> <EQUAL? ,PRSI ,RIBBON>>>>
	 <TELL "The ribbon can pad the wind chime if you tie those two together." CR>)
	 (<NOT <EQUAL? ,HERE ,ARCH>> <TELL "You need to be beside the chime." CR>)
	 (<IN? ,RIBBON ,CHIME> <TELL "The clapper is already padded. Its soft chuckle leaves room for words." CR>)
	 (<NOT <AND <HELD? ,RIBBON> <ACCESSIBLE? ,RIBBON>>> <TELL "You need the ribbon in your hands." CR>)
	 (T <MOVE ,RIBBON ,CHIME> <FSET ,RIBBON ,NDESCBIT> <TELL "You tie the soft ribbon around the chime's clapper. CLANG becomes tok.">
            <COND (<IN? ,CLOUD ,HOLLOW> <TELL " From the east, a small voice says, “Oh. There you are.”" CR>)
                  (T <TELL " In the quiet, you can hear the warm tiles ticking back to the south." CR>)>)>
	<RTRUE>>
<ROUTINE UNPAD-CHIME ()
	<COND (<AND <VERB? UNTIE>
                    <NOT <OR <AND <NOT ,PRSI> <EQUAL? ,PRSO ,RIBBON ,CHIME ,CHIME-CLAPPER>>
                             <AND <EQUAL? ,PRSO ,RIBBON> <EQUAL? ,PRSI ,CHIME ,CHIME-CLAPPER>>
                             <AND <EQUAL? ,PRSO ,CHIME ,CHIME-CLAPPER> <EQUAL? ,PRSI ,RIBBON>>>>>
               <TELL "Only the ribbon is tied around the clapper. That wouldn't loosen it." CR>)
              (<AND <EQUAL? ,HERE ,ARCH> <IN? ,RIBBON ,CHIME>>
	 <MOVE ,RIBBON ,WINNER> <FCLEAR ,RIBBON ,NDESCBIT> <TELL "You untie the ribbon and take it back. The chime clangs again. You can pad it again whenever you like." CR>)
	 (T <TELL "There is no padded clapper here to untie." CR>)> <RTRUE>>
<ROUTINE CHIME-F ()
	<COND (<VERB? RING>
           <COND (<IN? ,RIBBON ,CHIME> <TELL "You swing the padded clapper. Tok. You can still hear Nimbus." CR>)
                 (T <TELL "You swing the bare clapper. CLANG! The voice beyond the arch vanishes under the ringing." CR>)>)
          (<VERB? EXAMINE LISTEN>
	 <COND (<IN? ,RIBBON ,CHIME> <TELL "The ribbon softens each strike to tok. The clapper swings inside its wool wrap. Nimbus can be heard from east." CR>)
	 (T <TELL "The hard clapper strikes with a CLANG. Something soft tied around it would let you hear the voice beyond, to the east." CR>)>)
	 (<VERB? TIE> <PAD-CHIME>)
	 (<VERB? UNTIE> <UNPAD-CHIME>)
	 (<AND <VERB? TAKE> <EQUAL? ,PRSO ,CHIME>> <TELL "The chime is fixed here. Its clapper needs padding, not taking away." CR>)
	 (<VERB? RUB> <COND (<IN? ,RIBBON ,CHIME> <TELL "You still the tubes with your hand. Under the wool, the clapper gives a muffled bump." CR>) (T <TELL "You steady the tubes with your hand. They go quiet for a moment, then the next gust sets them clanging again." CR>)>)
	 (<VERB? PUSH KICK> <PERFORM ,V?RING ,CHIME>)>>
<ROUTINE GUTTER-F ()
	<COND (<VERB? RUB> <COND (,GUTTER-READY <TELL "The cleared channel is cool and smooth, shaped by the curve of the spoon." CR>) (T <TELL "The crust is hard and cracked, like the top of an overbaked pie. Fingers would only scratch it." CR>)>)
	 (<VERB? KICK> <TELL "A kick would send soil flying over the seedlings. This needs a gentler tool." CR>)
	 (<VERB? EXAMINE SEARCH>
	 <COND (,GUTTER-READY <TELL "A shallow channel curls around the seedlings, not through them. Rain can reach every root." CR>)
	 (T <TELL "Dry soil blocks the little channel. You could dig it clear with a narrow scoop; pulling the roots would hurt them." CR>)>)
	 (<VERB? DIG>
	 <COND (,GUTTER-READY <TELL "The gutter is already clear. The roots need no more disturbance." CR>)
	 (<NOT <EQUAL? ,PRSI ,SPOON>>
	 <TELL "That will not make the narrow, gentle scoop you need. ">
	 <COND (<AND <HELD? ,SPOON> <ACCESSIBLE? ,SPOON>> <TELL "Dig with the narrow spoon you are carrying." CR>)
	 (T <TELL "A narrow baking spoon would work. Bring it into reach and hold it before digging." CR>)>)
	 (<NOT <AND <HELD? ,SPOON> <ACCESSIBLE? ,SPOON>>> <TELL "You need to hold the spoon where you can reach it." CR>)
	 (T <SETG GUTTER-READY T> <TELL "You scoop the dry soil with the spoon, making a winding gutter around the seedlings. No roots break. A very small amount of rain will now reach them all." CR>
         <PW-CURL-HOME>)> <RTRUE>)>>
<ROUTINE SEEDLINGS-F ()
	<COND (<VERB? EXAMINE>
	 <COND (<IN? ,PW-CURL ,GARDEN> <TELL "The little pill bug is not eating the shoots. It is dragging a shred of old husk over the edge of a hollow where the leaves shade the soil." CR>)
         (,GUTTER-READY <TELL "Their roots wait beside your clear gutter. Enough rain to dampen the roots will be plenty; a flood would wash them out." CR>)
	 (T <TELL "Their small roots have lifted the dry soil like knuckles. A narrow gutter could share rain among them without flooding them." CR>)>)
	 (<VERB? TAKE MOVE> <TELL "These are growing things, not equipment. You leave their roots in the soil." CR>)
	 (<VERB? SMELL> <TELL "A green, peppery smell, faint and dry. Watered, they would smell much stronger." CR>)
	 (<VERB? RUB> <TELL "The leaves are soft, but limp and warm from the sun. One perks up a little when your shadow falls on it." CR>)>>
<ROUTINE CHART-F ()
	<COND (<VERB? EXAMINE READ> <TELL "The chart shows rain passing downwind into a winding garden channel. One picture has no words at all: a small hand raised, and rain stopping.">
	 <COND (,WIND-KNOWN <TELL " The vane agrees with the picture: today's wind runs toward the garden." CR>)
	 (T <TELL " You will need to measure today's wind, not just trust a picture." CR>)>)
	 (<VERB? TAKE> <TELL "The chart is fixed here for everyone. Its pictures are easy to remember." CR>)
	 (<VERB? RUB> <TELL "The paper is dry and crackly. Someone long ago traced the garden channel so often that the line is worn shiny." CR>)
	 (<VERB? SMELL> <TELL "Old paper and seed dust. It makes you want to sneeze." CR>)>>
<ROUTINE WEATHERBOX-F ()
	<COND (<VERB? EXAMINE> <TELL "A little brass lip fits over the rim like the brim of a hat. ">
               <COND (<NOT <FSET? ,WEATHERBOX ,OPENBIT>> <TELL "Water runs off before it can reach the papers." CR>)
                     (<IN? ,REPORT ,WEATHERBOX> <TELL "Rain has spotted the lid, but the folded report inside is bone dry." CR>)
                     (T <TELL "A dry patch the size of the report shows where it lay." CR>)>)
	 (<VERB? KNOCK> <COND (<IN? ,REPORT ,WEATHERBOX> <TELL "Tonk. Something papery inside gives a soft shuffle." CR>) (T <TELL "Tonk. The box answers with an empty, hollow ring." CR>)>)
	 (<VERB? RUB> <TELL "The brass is cold and beaded with damp, but the water runs away along the lip instead of soaking in." CR>)
	 (<VERB? SMELL> <TELL "Damp brass outside, and something dry and papery from the gap under the lid." CR>)
	 (<VERB? SEARCH> <FSET ,WEATHERBOX ,OPENBIT> <FSET ,WEATHERBOX ,TOUCHBIT>
	 <COND (<IN? ,REPORT ,WEATHERBOX> <TELL "You open the weatherbox. Inside lies a tightly folded report." CR>)
	 (T <TELL "You open the weatherbox. You already removed its report." CR>)>)>>
<ROUTINE KETTLE-F ()
	<COND (<VERB? EXAMINE> <TELL "The kettle breathes a steady, gentle plume. Warm damp air relaxes a stubborn fold without tearing paper. Pip keeps the hot metal safely out of reach.">
	 <COND (<AND <IN? ,SPOON ,KITCHEN> <NOT <FSET? ,SPOON ,TOUCHBIT>>>
	        <TELL " A narrow spoon hangs by its handle beside the kettle.">)>
	 <COND (<AND <HELD? ,REPORT> <NOT ,REPORT-SOFT>> <TELL " Your folded report could be held over it.">)>
	 <CRLF>)
	 (<VERB? TAKE> <TELL "Pip tends the hot kettle. Bring something to its steam instead." CR>)
	 (<VERB? LISTEN> <TELL "It mutters, rattles its lid, and gives a long soft sigh, like someone settling into a chair." CR>)
	 (<VERB? SMELL> <TELL "Hot water, tin and a hint of peppermint tea." CR>)
	 (<VERB? RUB> <TELL "Pip catches your wrist just in time. “Hot! Steam is for paper, not fingers.”" CR>)>>
<ROUTINE REPORT-F ()
	<COND (<VERB? EXAMINE> <TELL "The old paper is folded so tightly it remembers the fold. ">
	 <COND (,REPORT-SOFT <TELL "It is soft enough to read now." CR>)
	 (T <TELL "Opening it dry would tear it. Warm steam could help: hold the report over the kettle in the kitchen." CR>)>)
	 (<VERB? STEAM> <STEAM-REPORT>)
	 (<VERB? CLOSE>
	  <COND (<FSET? ,REPORT ,OPENBIT> <FCLEAR ,REPORT ,OPENBIT>
	         <TELL "You lay the two halves together like butterfly wings. The soft fold closes without a crackle." CR>)
	        (T <TELL "It is already folded tight enough to hold yesterday in." CR>)>)
	 (<VERB? SMELL> <TELL "Dust and old ink, and faintly, something like a summer garden." CR>)
	 (<VERB? RUB> <COND (,REPORT-SOFT <TELL "The paper is soft and a little warm now, like a page left in the sun." CR>) (T <TELL "The folds are stiff and sharp. The paper crackles a warning under your thumb." CR>)>)
	 (<VERB? READ OPEN LOOK-INSIDE>
	 <COND (<NOT ,REPORT-SOFT> <TELL "The fold resists. Warm steam would relax it; dry pulling would tear the old paper." CR>)
	 (T <SETG REPORT-READ T> <FSET ,REPORT ,OPENBIT>
	 <TELL "The report says: “Yesterday: continuous rain, as ordered. Ludo asked Nimbus to stop. Nimbus said stopping would mean failing the Bureau. The parade went home. Ludo left this to say he wasn't cross with the cloud.”" CR>
	 <COND (<FSET? ,FLOWER ,INVISIBLE> <FCLEAR ,FLOWER ,INVISIBLE> <THIS-IS-IT ,FLOWER>
	 <TELL "A pressed flower slips free inside the opened report. Someone has flattened each blue petal with care." CR>)
	 (T <TELL "The report still remembers a small voice asking for a pause." CR>)>)>)>>
<ROUTINE STEAM-REPORT ()
	<COND (<NOT <AND <EQUAL? ,PRSO ,REPORT> <EQUAL? ,PRSI ,KETTLE>>> <TELL "Use the report and the kettle together; other objects would not gently relax that fold." CR>)
	 (<NOT <EQUAL? ,HERE ,KITCHEN>> <TELL "The kettle is in Pip's kitchen." CR>)
	 (<NOT <AND <HELD? ,REPORT> <ACCESSIBLE? ,REPORT>>> <TELL "You need to hold the report where you can reach it." CR>)
	 (,REPORT-SOFT <TELL "The report is already soft enough to read." CR>)
	 (T <SETG REPORT-SOFT T> <TELL "You hold the report in the kettle's gentle steam, safely above the hot metal. The fold uncurls like a waking leaf. Now you can read it." CR>
	    <TELL "“There,” says " D ,PIP ", turning the kettle handle away from your elbow. “Paper tells you when it’s had enough, if you let it.”" CR>)> <RTRUE>>
<ROUTINE FLOWER-F ()
	<COND (<VERB? EXAMINE> <TELL "A blue flower, pressed flat but carefully kept. A gift can say “I am not cross” long after its voice has gone home." CR>)
	 (<VERB? SMELL> <TELL "Very faintly, it still smells of yesterday's garden." CR>)
	 (<VERB? RUB> <TELL "The petals are thin as tissue. You touch them with one careful fingertip." CR>)
	 (<VERB? EAT> <TELL "This is somebody's gift. You keep it safe instead." CR>)>>
<ROUTINE PIP-F ()
	<COND (<VERB? PLAY> <TELL "Pip lets you shape a scrap of dough. You make a little cloud, and he sets it on the tray beside the real biscuits." CR>)
	      (<VERB? LISTEN> <COND (,REPORT-READ <TELL "Pip is quiet, but his fingers still tap a small, thoughtful beat on the table." CR>) (T <TELL "Pip hums a tune that is mostly wrong notes in exactly the right places." CR>)>)
	 (<VERB? SMELL> <TELL "Pip smells of warm butter and flour. He always does." CR>)
	 (<VERB? RUB> <TELL "Pip pats your hand and leaves a floury print on it. “There. Now you're part of the kitchen.”" CR>)
	 (<VERB? EXAMINE>
	 <COND (,AGREED <TELL "Pip's hands are already making tomorrow's celebration. He never waits for perfect weather to be kind." CR>)
	 (,REPORT-READ <TELL "Pip has set his work aside. “We thought obeying was enough. We should have listened.”" CR>)
	 (T <TELL "Pip measures very small things with great care.">
	 <COND (<IN? ,SPOON ,KITCHEN> <TELL " You may borrow the spoon.">)>
	 <TELL " Ask him about the forecast, yesterday, or a promise." CR>)>)
	 (<VERB? TELL>
	 <COND (<AND <EQUAL? ,PRSI ,FORECAST> ,PW-DOUGH-PENDING>
                 <TELL "Pip opens one hand as if it held a warm stone. “Give the dough a little warmth, not a gale. You can leave some for Tansy, too. Same on the roof: a little rain in the garden, not all the rain everywhere.”" CR>)
                (<AND <EQUAL? ,PRSI ,FORECAST> ,PW-DOUGH-RISEN>
                 <TELL "Pip dusts his fingers on his apron. “The cloth lifted by itself. No need to order it up any farther. The roots don’t need all the rain at once, either.”" CR>)
                (<AND <EQUAL? ,PRSI ,FORECAST> ,PW-DOUGH-SANK>
                 <TELL "Pip sets his bowl upside down. “I can wait. Cold dough isn't going to become bread just because you tell it to hurry. The garden only needs a little rain. We can take enough care to get it there.”" CR>)
                 (<EQUAL? ,PRSI ,YESTERDAY>
	        <COND (,AGREED
	               <TELL "“I baked another batch today,” says " D ,PIP ", counting with a knuckle. “This time I made enough for the cloud.”" CR>)
	              (,REPORT-READ
	               <TELL "“Ludo did ask, then.” " D ,PIP " brushes his hands on his apron, though there’s no flour left on them. “I heard him from the parade and thought he was calling for a biscuit.”" CR>
	               <TELL "“Tell Nimbus the bit about Ludo not being cross. A forecast never tells you that part.”" CR>)
	              (T
	               <TELL "“I took a whole tray out to the parade,” says " D ,PIP ". He flicks a crumb off his thumb. “Came back with a tray of soup.”" CR>
	               <TELL "“Mica kept the report. Try the archive, south of the dispatch post. Paper fares better in rain than biscuits do.”" CR>)>)
         (<AND <EQUAL? ,PRSI ,PAUSE> <IN? ,PW-CURL ,GARDEN>>
          <TELL "Pip draws two feelers in the flour with one finger. “It didn't say stop, did it? You noticed anyway.” He leaves the little picture where it is." CR>)
	 (<OR <EQUAL? ,PRSI ,PROMISE> <EQUAL? ,PRSI ,PAUSE>> <TELL "“Soft things still need boundaries,” Pip says. “A pause isn't a broken promise. It can be part of the promise.”" CR>)
	 (,GUTTER-READY <TELL "“The rain garden needs a little rain. Not all rain, everywhere.” Pip nods at the spoon's work. “Small tools. Careful work.”" CR>)
	 (T <TELL "“The rain garden needs a little rain. Not all rain, everywhere.” Pip nods at the spoon. “Small tools. Careful work.”" CR>)>)
         (<AND <VERB? SHOW> <EQUAL? ,PRSO ,PW-SEED-HUSK> <EQUAL? ,PRSI ,PIP>>
          <TELL "Pip sniffs the husk and takes a step back. “Not a biscuit, whatever it looks like. The small gray thing under the pots would thank you for it, if it thanked anybody.”" CR>)
	 (<AND <VERB? SHOW> <EQUAL? ,PRSO ,REPORT>>
	 <COND (,REPORT-READ <TELL "Pip reads it quietly. “Show Nimbus. Evidence is kinder than telling someone they shouldn't feel that way.”" CR>)
	 (T <TELL "“A fold remembers pressure,” Pip says. “The kettle's steam might persuade it to open. Hold your report over it.”" CR>)>)>>
<ROUTINE TOPIC-F ()
	<COND (<VERB? EXAMINE>
	 <COND (<EQUAL? ,PRSO ,FORECAST> <COND (,PUBLISHED <TELL "The new forecast gives the garden rain and everybody permission to pause." CR>)
	 (,AGREED <TELL "The official forecast still orders continuous rain over the parade. The promise you made with Nimbus must replace it: written on your card, approved by Mica, and broadcast." CR>)
	 (T <TELL "The official forecast orders continuous rain over the parade. Mica wants it delivered. Nimbus does not. You may need a revised forecast, not a captured cloud." CR>)>)
	 (<EQUAL? ,PRSO ,PROMISE>
	 <COND (,AGREED <TELL "You and Nimbus promised rain for the garden, a clear gutter for the roots, and a pause whenever anyone asks." CR>)
	 (T <TELL "A promise should say what you will do, and how someone can ask you to stop. Ask Nimbus about the pause before making one." CR>)>)
	 (<EQUAL? ,PRSO ,PAUSE>
	 <COND (,PAUSE-KNOWN <TELL "A pause means stopping to listen. If anyone says pause, the rain stops, and you decide together whether to go on." CR>)
	 (T <TELL "A pause means stopping to listen. Ask Nimbus what that would mean for the rain." CR>)>)
	 (<EQUAL? ,PRSO ,YESTERDAY>
	 <COND (,REPORT-READ <TELL "Yesterday, Ludo asked for a pause and nobody stopped. The report says he was not cross with the cloud." CR>)
	 (<NOT <IN? ,REPORT ,WEATHERBOX>> <TELL "Yesterday is folded tightly into the report from the archive." CR>)
	 (T <TELL "Yesterday left something folded away in the archive, south of the post." CR>)>)
	 (T <TELL "The tune keeps tripping over two words that sound alike: “whether” and “weather”. Aster is saving the last line. Ask him for it." CR>)>)>>

<ROUTINE CLOUD-F ()
	<COND (<VERB? PLAY> <TELL "You blow gently. Nimbus drifts back a little, then drifts closer, as if playing tag. A single drop lands on your nose." CR>)
	      (<VERB? SMELL> <TELL "The air beside Nimbus smells of rain on dry earth." CR>)
          (<VERB? EXAMINE>
	 <COND (,PUBLISHED <TELL "Nimbus is light around the edges. “Shall we drizzle or make a puddle-sized shower? Either way, anyone may ask for a pause.”" CR>)
	 (,AGREED <TELL "Nimbus floats without curling away. “We have a promise. Now let the whole town hear it through your forecast.”" CR>)
	 (,APOLOGY <TELL "Nimbus no longer hides its face. It wants to hear how tomorrow can be different. Ask about a pause, then talk about a promise." CR>)
	 (T <TELL "Rain hangs inside Nimbus like held breath. It is not a fierce cloud. It is a very full one. Listen before giving it another forecast." CR>)>)
	 (<VERB? LISTEN>
	 <COND (<AND <EQUAL? ,HERE ,HOLLOW> <NOT <IN? ,RIBBON ,CHIME>>> <TELL "The chime beyond the hollow shatters Nimbus's words. Soften it before trying to listen." CR>)
	 (,AGREED <TELL "“I can stop,” Nimbus whispers, trying the words without making them smaller. “I can stop, and still be good at rain.”" CR>)
	 (T <SETG LISTENED T> <TELL "You let Nimbus finish. “I didn't stop yesterday. They told me not to stop. Then everyone was unhappy. If I stay here, I can't do it wrong again.” The cloud waits. You do not fill the quiet with instructions." CR>)>)
	 (<AND <VERB? SHOW> <EQUAL? ,PRSI ,CLOUD>>
	 <COND (<AND <EQUAL? ,HERE ,HOLLOW> <NOT <IN? ,RIBBON ,CHIME>>> <TELL "Nimbus looks at what you hold, but the chime breaks every word. Make room for words first." CR>)
	 (<EQUAL? ,PRSO ,REPORT>
	 <COND (<NOT ,REPORT-READ> <TELL "Read the report first. Nimbus needs you to understand it, not merely hold it up." CR>)
	 (<NOT ,LISTENED> <TELL "Nimbus draws back. Listen before asking it to look at yesterday." CR>)
	 (T <SETG APOLOGY T> <TELL "Nimbus reads the report. “Ludo wasn't cross with me?” The rain inside loosens. You say the Bureau should have listened when Ludo asked. For the first time, Nimbus stops apologizing. “Then we need a different promise. One with a pause.”" CR>)>)
	 (<EQUAL? ,PRSO ,FLOWER> <TELL "Nimbus touches the flower with a cool edge. “Ludo kept the blue one for me.” A little of yesterday becomes something worth keeping." CR>)
	 (T <TELL "Nimbus looks, but it needs understanding rather than equipment. The old report might explain yesterday." CR>)>)
	 (<VERB? TELL>
	 <COND (<AND <EQUAL? ,HERE ,HOLLOW> <NOT <IN? ,RIBBON ,CHIME>>> <TELL "The chime breaks every sentence. Soften it before a conversation." CR>)
	 (<EQUAL? ,PRSI ,PAUSE> <SETG PAUSE-KNOWN T>
	 <TELL "“If anyone says pause, I stop,” Nimbus says. “Including me. We listen, then decide together whether to continue.">
	 <COND (,AGREED <TELL " That is our promise now.”" CR>)
	 (T <TELL " Could that be part of the promise?”" CR>)>)
	 (<AND ,PUBLISHED <EQUAL? ,PRSI ,LIGHT-DRIZZLE ,PUDDLE-SHOWER>>
	  <PERFORM ,V?EXAMINE ,PRSI> <RTRUE>)
	 (<EQUAL? ,PRSI ,PROMISE> <MAKE-PROMISE>)
	 (<EQUAL? ,PRSI ,YESTERDAY> <TELL "“I was good at following the forecast,” Nimbus says. “I wasn't good at listening.”">
	 <COND (,APOLOGY <TELL " The cloud says it without shrinking now." CR>)
	 (T <TELL " The old report may help you understand." CR>)>)
	 (T <CLOUD-FORECAST>)>)
	 (<VERB? DRIZZLE> <RAIN-ENDING <>>)
	 (<VERB? SHOWER> <RAIN-ENDING T>)
	 (<VERB? TAKE> <TELL "Nimbus is someone to ask, not something to carry." CR>)
	 (<VERB? RUB> <COND (,AGREED <TELL "Nimbus leans into your hand, cool and damp, and leaves a fine mist on your fingers." CR>) (T <TELL "Your hand goes in up to the wrist. It is cool and wet inside, and Nimbus shivers but does not pull away." CR>)>)
	 (<VERB? KICK ATTACK> <TELL "Nimbus has been ordered about enough already. You keep your feet to yourself." CR>)>>
<ROUTINE CLOUD-FORECAST ()
	<COND (<NOT ,LISTENED> <TELL "“The forecast tells me where to go, but never when to listen. Could you listen to me? Then we can talk about yesterday, a pause, and a promise.”" CR>)
	 (<NOT ,APOLOGY> <TELL "“You heard me,” Nimbus says. “But yesterday is still between us. Find out what happened, so we can understand it together.”" CR>)
	 (<NOT ,PAUSE-KNOWN> <TELL "“You understand yesterday now. What would a pause mean for tomorrow? Let's talk about that first.”" CR>)
	 (<NOT ,WIND-KNOWN> <TELL "“Where can the rain go safely? Measure the wind before we promise a route.”" CR>)
	 (<NOT ,GUTTER-READY> <TELL "“How will the roots receive it? Prepare the little gutter before we promise rain.”" CR>)
	 (<NOT ,AGREED> <TELL "“The route and roots are ready. Now we can talk about a promise we both want to keep.”" CR>)
	 (<NOT ,CARD-WRITTEN>
	 <TELL "“We have agreed,” Nimbus says. “Write our forecast on your ">
	 <COND (<HELD? ,CARD> <TELL "weather card">) (T <TELL "weather card">)>
	 <TELL " so the town can hear it too.”" CR>)
	 (<NOT ,CARD-APPROVED> <TELL "“Our forecast is written. Let Mica read the card before it goes out.”" CR>)
	 (<NOT ,PUBLISHED> <TELL "“Mica has approved our forecast. Put the card in the broadcast slot so everyone hears the pause rule.”" CR>)
	 (T <TELL "“The town has heard us. We can choose a drizzle or a shower, and pause whenever either of us needs.”" CR>)>>
<ROUTINE MAKE-PROMISE ()
	<COND (,AGREED <TELL "You have already made the promise. "> <CLOUD-FORECAST>)
	 (<NOT ,LISTENED> <TELL "Listen to Nimbus first. A promise cannot begin with another instruction." CR>)
	 (<NOT ,APOLOGY> <TELL "Nimbus needs to see that you understand yesterday. Read the old report, then show it to the cloud." CR>)
	 (<NOT ,PAUSE-KNOWN> <TELL "Ask Nimbus about the pause. You both need to know what stopping means." CR>)
	 (<NOT ,WIND-KNOWN> <TELL "Where will the rain go? Free and turn the vane above the terrace to measure a safe route." CR>)
	 (<NOT ,GUTTER-READY> <TELL "How will the roots receive it? Clear the garden's tiny gutter before promising rain." CR>)
	 (T <SETG AGREED T> <FCLEAR ,COMMA-BISCUITS ,INVISIBLE> <MOVE ,CLOUD ,TERRACE> <FCLEAR ,HOLLOW-SCENT ,INVISIBLE>
	 <TELL "You promise rain for the garden, a clear gutter for the roots, and a pause whenever anyone asks. Including Nimbus. The cloud unfolds. “Then I would like to come back.” It slips west and south to the warm terrace, keeping pace with no one but itself." CR>)> <RTRUE>>
<ROUTINE CARD-F ()
	<COND (<VERB? EXAMINE READ>
	 <COND (,CARD-APPROVED <TELL "Mica has approved your card: rain in the garden, measured by need; pause on request; Nimbus may pause too. It belongs in the broadcast slot east of the post." CR>)
	 (,CARD-WRITTEN <TELL "Your card records the garden route, the clear gutter, and the pause rule. Mica needs to read it before publication." CR>)
	 (T <TELL "An apprentice's blank weather card. Its soft surface takes words when a promise is ready. You can write on it once you and Nimbus have agreed." CR>)>)
	 (<VERB? RUB> <TELL "The card is soft and slightly furry, the kind of surface that drinks ink without smudging." CR>)
	 (<VERB? SMELL> <TELL "New paper, and a faint smell of the bell's wet brass." CR>)
	 (<VERB? WRITE>
	 <COND (<NOT <AND <HELD? ,CARD> <ACCESSIBLE? ,CARD>>> <TELL "Hold the card before writing on it." CR>)
	 (<NOT ,AGREED> <TELL "You have no agreement to write yet. Listen to Nimbus and make a promise together." CR>)
	 (,CARD-WRITTEN <TELL "The card already says what you and Nimbus promised. Let Mica read it." CR>)
	 (T <SETG CARD-WRITTEN T> <TELL "You write the wind route you measured and the gutter you cleared, then the part in the largest letters: PAUSE WHEN ANYONE ASKS. INCLUDING THE CLOUD. Mica should read this card before it goes out." CR>)>)
	 (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,SLOT>> <PUBLISH-CARD>)>>
<ROUTINE MICA-F ()
	<COND (<VERB? PLAY> <TELL "Mica almost starts a game of I-spy, then remembers the parade. “Later,” she says, and very nearly smiles." CR>)
	      (<VERB? LISTEN> <COND (,PUBLISHED <TELL "Mica is humming along with the broadcast, a little off key." CR>) (T <TELL "Tap, tap, tap goes Mica's foot. She is counting the minutes until the parade." CR>)>)
	 (<VERB? SMELL> <TELL "Mica smells of ink, sealing wax and the rain on her sleeves." CR>)
	 (<VERB? EXAMINE>
	 <COND (,PUBLISHED <TELL "Mica looks smaller without a fixed answer, and rather more useful. “You listened all the way to a better forecast.”" CR>)
	 (,CARD-APPROVED <TELL "Mica's fingers are still for once. “Approved. The broadcast slot is east of the post.”" CR>)
	 (,CARD-WRITTEN <TELL "Mica listens without interrupting. “Show me the card. I should learn to sign a promise I did not invent.”" CR>)
	 (,AGREED <TELL "Mica listens without interrupting. “Write the card. I should learn to sign a promise I did not invent.”" CR>)
	 (T <TELL "Mica's fingers tap an impatient rhythm, then stop when you look. Ask about the forecast, yesterday, or a promise." CR>)>)
	 (<VERB? TELL>
	 <COND (<EQUAL? ,PRSI ,YESTERDAY> <TELL "“I filed the report without asking how Nimbus felt,” Mica admits. “It is in the archive south of the dispatch post. I should have opened yesterday before writing tomorrow.”" CR>)
	 (<OR <EQUAL? ,PRSI ,PROMISE> <EQUAL? ,PRSI ,PAUSE>>
	 <TELL "“If we can ask a cloud to work, it can ask us to stop,” Mica says slowly.">
	 <COND (,PUBLISHED <TELL " “The whole town has heard that now.”" CR>)
	 (,CARD-APPROVED <TELL " “I have signed it. The broadcast slot is east of the post.”" CR>)
	 (T <TELL " “Bring me the written card when you have agreed.”" CR>)>)
	 (,PUBLISHED <TELL "“The old forecast ordered rain over the parade,” Mica says. “The new one asks first. Nimbus is waiting for you on the terrace.”" CR>)
	 (,CARD-APPROVED <TELL "“The old forecast ordered rain over the parade,” Mica says. “Yours is approved. Put the card in the broadcast slot east of the post.”" CR>)
	 (T <TELL "“The forecast says continuous rain over the parade,” Mica begins. Then: “But observations come first. If the forecast is wrong, we change the forecast.”" CR>)>)
	 (<AND <VERB? GIVE SHOW> <EQUAL? ,PRSI ,MICA>>
	 <COND (<AND <NOT <EQUAL? ,PRSO ,CARD>> ,CARD-APPROVED> <TELL "Mica looks carefully. “Thank you. I should have looked this carefully yesterday.”" CR>)
	 (<NOT <EQUAL? ,PRSO ,CARD>> <TELL "Mica looks carefully. “Thank you. For publication, I need your written weather card.”" CR>)
	 (<NOT <AND <HELD? ,CARD> <ACCESSIBLE? ,CARD>>> <TELL "Bring the card where you can hand it to Mica." CR>)
	 (<NOT ,CARD-WRITTEN> <TELL "“It is still blank,” says Mica. “Make the promise with Nimbus, then write it on the card.”" CR>)
	 (,CARD-APPROVED <TELL "“Already approved,” says Mica. “The broadcast slot is east of the post.”" CR>)
	 (T <MOVE ,CARD ,MICA> <SETG CARD-APPROVED T> <MOVE ,CARD ,WINNER>
	 <TELL "Mica reads every line, approves the card, and hands it back. “I am sorry about yesterday. An instruction should never be louder than someone asking to stop. Put this in the broadcast slot east of the post.”" CR>)>)>>
<ROUTINE SLOT-F ()
	<COND (<VERB? EXAMINE LOOK-INSIDE>
	 <COND (,PUBLISHED
	 <COND (<IN? ,CARD ,SLOT> <TELL "The card rests in the slot.">)
	 (T <TELL "The slot is empty again.">)>
	 <TELL " The promise has already gone out to the town. Nimbus waits on the terrace north of the post; choose a drizzle or a shower there." CR>)
	 (T <TELL "The slot sends an approved written weather card to everyone. It will not publish a blank or unapproved card." CR>)>)
	 (<VERB? OPEN CLOSE> <TELL "The slot has no door. It is always open to an approved weather card." CR>)
	 (<VERB? LISTEN> <COND (,PUBLISHED <TELL "Through the slot comes your own forecast, said in a hundred small voices all over town." CR>) (T <TELL "A low, patient hum, like a radio waiting for its next song." CR>)>)
	 (<VERB? RUB> <TELL "The brass edges buzz gently against your fingertips." CR>)>>
<ROUTINE PUBLISH-CARD ()
	<COND (<NOT <AND <EQUAL? ,PRSO ,CARD> <EQUAL? ,PRSI ,SLOT>>> <TELL "The slot takes an approved weather card, not that." CR>)
	 (,PUBLISHED <TELL "The town has already heard the promise. Nimbus is waiting for your choice of rain." CR>)
	 (<NOT <AND <HELD? ,CARD> <ACCESSIBLE? ,CARD>>> <TELL "You need to be holding the card." CR>)
	 (<NOT ,CARD-APPROVED> <TELL "The slot gives the card back untouched. Mica must approve the written promise first." CR>)
	 (T <MOVE ,CARD ,SLOT> <FSET ,CARD ,NDESCBIT> <SETG PUBLISHED T> <MOVE ,MICA ,BROADCAST>
          <MOVE ,LIGHT-DRIZZLE ,TERRACE> <MOVE ,PUDDLE-SHOWER ,TERRACE>
	 <TELL "You place the card in the slot. Its quiet hum carries the garden route and the pause rule through town. Mica comes to listen beside you. “Now,” she says, “let the weather have the last word.” Nimbus waits on the terrace north of the post." CR>)> <RTRUE>>
<ROUTINE RAIN-NEXT-STEP ()
	<COND (,CARD-APPROVED <TELL "Mica has approved the card. Put it in the broadcast slot east of the post.”" CR>)
	 (,CARD-WRITTEN <TELL "Let Mica approve the card, then put it in the broadcast slot.”" CR>)
	 (T <TELL "Write your card, let Mica approve it, and put it in the broadcast slot.”" CR>)>>
<ROUTINE RAIN-ENDING (BIG?)
	<COND (<AND <EQUAL? ,HERE ,HOLLOW> <NOT <IN? ,RIBBON ,CHIME>>>
	 <TELL "Nimbus draws inward. The chime breaks its answer into sounds you cannot understand. Soften the chime before asking for rain." CR> <RTRUE>)
	 (<NOT ,LISTENED> <TELL "Nimbus curls tight around its rain. Listen to Nimbus first; another request can wait." CR> <RTRUE>)
	 (<NOT ,APOLOGY> <TELL "Nimbus holds its rain. You have heard its fear, but yesterday is still between you. Find out what happened and show that you understand." CR> <RTRUE>)
	 (<NOT ,AGREED> <TELL "Nimbus is ready to talk, but you have not agreed on a forecast together. Talk about a pause and a promise before choosing rain." CR> <RTRUE>)
	 (<NOT ,PUBLISHED> <TELL "Nimbus waits. “Our promise needs to reach the town first. "> <RAIN-NEXT-STEP> <RTRUE>)>
	<COND (.BIG? <TELL "You and Nimbus choose a small shower. Round drops drum the clear gutter; the seedlings drink, and one excellent puddle grows. Halfway through, Nimbus says, “Pause.” The rain stops at once. You both listen. Ludo puts one boot in the puddle and holds out the other, waiting. When Nimbus says “Ready,” you choose one last splash together." CR>)
	 (T <TELL "You and Nimbus choose a soft drizzle. Rain whispers down the clear gutter to every waiting root. Ludo's old flower would hardly bend under it. From the garden, Ludo calls “Pause.” Nimbus stops at once. This time, the small voice reaches everyone. A parade drummer catches her own stick in midair. In the quiet, you hear the last drop reach the bottom of the gutter." CR>)>
	<MOVE ,MICA ,DISPATCH>
	<TELL CR "Mica returns to the post and rings the dispatch bell once. Tomorrow's forecast has room for an apprentice's observations, a child's voice, and a cloud that can say no. Nimbus folds itself small enough to rest beside you, and leaves the pocket of air over your shoulder dry." CR CR>
	<PW-ROUNDS-EPILOGUE>
	<TELL "THE END -- A FORECAST YOU CAN KEEP" CR>
	<FINISH> <RTRUE>>
<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
	<TELL "Bureau record: ">
	<COND (,PUBLISHED <TELL "a promise published.">) (,AGREED <TELL "a promise made together.">)
	 (,APOLOGY <TELL "yesterday understood.">) (T <TELL "observations in progress.">)>
	<TELL " No deadline. Good weather work takes listening." CR>>
<ROUTINE V-WEATHER-HINT ("AUX" STAGE)
	<SET STAGE <COND (<NOT ,WIND-KNOWN> 1) (<NOT ,GUTTER-READY> 2) (<NOT ,REPORT-READ> 3) (<AND <NOT ,AGREED> <NOT <IN? ,RIBBON ,CHIME>>> 4) (<NOT ,LISTENED> 5) (<NOT ,APOLOGY> 6) (<NOT ,PAUSE-KNOWN> 7) (<NOT ,AGREED> 8) (<NOT ,CARD-WRITTEN> 9) (<NOT ,CARD-APPROVED> 10) (<NOT ,PUBLISHED> 11) (T 12)>>
	<COND (<NOT <EQUAL? .STAGE ,HINT-STAGE>> <SETG HINT-STAGE .STAGE> <SETG HINT-LEVEL 0>)>
	<COND (<L? ,HINT-LEVEL 3> <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>
	<TELL "Hint " N ,HINT-LEVEL " of 3: ">
	<COND
	 (<EQUAL? .STAGE 1> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Who is holding the wind still?" CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Aster in the rookery wants a fair trade. Search " THE ,APRON ,PERIOD>) (T <TELL "GIVE BUTTON TO ROOK, then TURN VANE on the perch." CR>)>)
	 (<EQUAL? .STAGE 2> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Look at the garden roots. How could a little rain reach them all?" CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "A narrow scoop can clear the gutter without pulling roots. Borrow the kitchen spoon." CR>) (T <TELL "DIG GUTTER WITH SPOON." CR>)>)
	 (<EQUAL? .STAGE 3> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "What happened yesterday? Look for what the Bureau filed away." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Open the archive weatherbox. Bring its folded report to the warm kitchen." CR>) (T <TELL "STEAM REPORT OVER KETTLE, then READ REPORT." CR>)>)
	 (<EQUAL? .STAGE 4> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "A voice needs room between sounds. Listen at the whisper arch." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Something soft can pad the chime. The laundry apron has soft ribbon." CR>) (T <TELL "At the arch, TIE RIBBON TO CHIME." CR>)>)
	 (<EQUAL? .STAGE 5> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Before another instruction, give Nimbus time to finish." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Cloud Hollow is east of the whisper arch. Listening is an action, too." CR>) (T <TELL "LISTEN TO CLOUD." CR>)>)
	 (<EQUAL? .STAGE 6> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Nimbus needs to know you understand yesterday." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Old evidence can be kinder than saying someone should feel differently." CR>) (T <TELL "SHOW REPORT TO CLOUD." CR>)>)
	 (<EQUAL? .STAGE 7> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "How could the cloud safely stop doing a good job?" CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Ask Nimbus what a pause would mean." CR>) (T <TELL "ASK CLOUD ABOUT PAUSE." CR>)>)
	 (<EQUAL? .STAGE 8> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "A route, a prepared garden, and permission to pause can become one promise." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Talk to Nimbus about making that promise together." CR>) (T <TELL "TELL CLOUD ABOUT PROMISE." CR>)>)
	 (<EQUAL? .STAGE 9> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "The town needs to hear what you and Nimbus agreed." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Take the weather card from the dispatch post. Give the promise written words." CR>) (T <TELL "WRITE CARD." CR>)>)
	 (<EQUAL? .STAGE 10> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "Mica must listen to the new promise too." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Bring the written card to Mica at the dispatch post." CR>) (T <TELL "GIVE CARD TO MICA." CR>)>)
	 (<EQUAL? .STAGE 11> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "A private promise should become public responsibility." CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "The forecast balcony east of the post has a broadcast slot." CR>) (T <TELL "PUT CARD IN SLOT." CR>)>)
	 (<EQUAL? .STAGE 12> <COND (<EQUAL? ,HINT-LEVEL 1> <TELL "What size of rain would you and Nimbus like?" CR>) (<EQUAL? ,HINT-LEVEL 2> <TELL "Nimbus waits on the terrace. Both choices keep " THE ,PAUSE ,PERIOD>) (T <TELL "DRIZZLE CLOUD or SHOWER CLOUD." CR>)>)
	>>
<ROUTINE V-STEAM () <TELL "Warm damp air is useful for a stubborn paper fold, not for that." CR>>
<ROUTINE V-WRITE () <TELL "Write your weather card once you and Nimbus have agreed." CR>>
<ROUTINE V-CHOOSE-RAIN ()
	<COND (<AND <IN? ,CLOUD ,HERE> <EQUAL? ,PRSO ,LIGHT-DRIZZLE ,PUDDLE-SHOWER>>
	       <RAIN-ENDING <EQUAL? ,PRSO ,PUDDLE-SHOWER>>)
	      (T <TELL "Choose a drizzle or a shower with Nimbus on the terrace." CR>)>>
<ROUTINE V-DRIZZLE () <TELL "Rain is something to choose with Nimbus the cloud." CR>>
<ROUTINE V-SHOWER () <TELL "Rain is something to choose with Nimbus the cloud." CR>>

<ROUTINE V-SHOW () <TELL "That does not answer the question here. Try showing evidence to someone who needs it." CR>>

<ROUTINE OVERHEAD-VANE-F ()
    <COND (<VERB? READ SPIN> <TELL "The arrow is too high overhead. Climb up to the perch to reach it and read the wind." CR>)
          (<VERB? EXAMINE>
           <COND (<IN? ,ROOK ,ROOKERY> <TELL "The arrow stays put even when a feather blows past. You could see what holds it from the perch above." CR>)
                 (T <TELL "The tip of the arrow swings freely. From the perch you could read exactly where it points." CR>)>)>>

<ROUTINE ROOK-WEIGHT-F ()
    <COND (<VERB? RUB> <TELL "Smooth brass, rubbed bright on top where Aster likes to stand." CR>)
          (<VERB? PUSH MOVE> <PERFORM ,V?MOVE ,DETAIL-BRASS-PEAR>)
          (<VERB? EXAMINE>
           <COND (<IN? ,ROOK ,ROOKERY> <TELL "Aster’s toes curl around a brass pear at the end of the arm. With his weight on it the arrow cannot turn." CR>)
                 (T <TELL "The brass pear swings clear of the perch now. It balances the arrow at the other end." CR>)>)>>

<ROUTINE CLAPPER-F ()
    <COND (<VERB? RING PUSH> <PERFORM ,V?RING ,CHIME>)
          (<VERB? EXAMINE>
           <COND (<IN? ,RIBBON ,CHIME> <TELL "A dent has formed in the wool where it meets the rim. Even at the end of a swing, only the ribbon touches metal." CR>)
                 (T <TELL "The tip is as shiny as a newly polished spoon. It has worn a matching bright spot inside the rim." CR>)>)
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
           <COND (<IN? ,ROOK ,ROOKERY> <TELL "Aster tightens his toes over the brass pear. The arm stays put." CR>)
                 (T <TELL "The pear swings back on its arm when you let go. Its stalk is screwed in tight." CR>)>)>>

<ROUTINE DETAIL-BRASS-LIP-F ()
    <COND (<VERB? OPEN RAISE> <PERFORM ,V?OPEN ,WEATHERBOX>)>>

<ROUTINE DETAIL-WOOL-THREAD-F ()
    <COND (<VERB? MOVE> <TELL "The seam puckers under your tug. You smooth it flat again before a stitch comes loose." CR>)>>

<ROUTINE DETAIL-BUBBLES-F ()
    <COND (<VERB? SMELL> <TELL "Lemon peel! The warm air carries the scent up from the laundry." CR>)
          (<VERB? RUB> <TELL "Pop! A wet circle is all that is left of the bubble on your finger." CR>)>>

<ROUTINE DETAIL-PLUME-F ()
    <COND (<VERB? RUB> <TELL "At the cool edge of the white plume, a bead of water settles on your hand." CR>)>>

<ROUTINE HOLLOW-SCENT-F ()
    <COND (<VERB? SMELL> <TELL "The first breath smells of wet earth. The next carries the sharp green smell of a crushed leaf." CR>)>>

<ROUTINE ROOKERY-SOAP-F ()
    <COND (<VERB? SMELL> <TELL "A clean lemon smell rises from the perch with each warm puff of air." CR>)>>

<ROUTINE TERRACE-TILES-F ()
    <COND (<VERB? EXAMINE>
           <TELL "The warm tiles are set like overlapping scales. A narrow strip of brass runs beneath their high edges all the way up to the weather vane. Walk across the tiles and each one rocks onto the next." CR>)
          (<VERB? CROSS>
           <THIS-IS-IT ,TERRACE-TILES>
           <COND (<EQUAL? ,ROOF-SIGNAL ,ROOF-QUIET>
                  <SETG ROOF-SIGNAL ,ROOF-SET>
                  <TELL "You walk across the warm tiles. They go click, click, clack under your shoes. Overhead, a spring at the foot of the vane catches with a little ting." CR>)
                 (T <TELL "The warm tiles answer with the same two clicks. The spring is already set; it will make no more noise down here." CR>)>)
          (<VERB? LISTEN> <TELL "You shift your heel. Click. A softer click answers from the next tile." CR>)
          (<VERB? RUB> <TELL "The tiles are warm as fresh toast and slightly gritty with roof dust." CR>)
          (<VERB? KNOCK> <TELL "Tock, tock. Each tile has a slightly different note, like a very flat xylophone." CR>)>>

<ROUTINE POST-RAIN-F ()
    <COND (<VERB? RUB> <TELL "The beads are cold. They run together under your finger and drip off the bell's rim." CR>)
          (<VERB? DRINK EAT> <TELL "You catch one on your tongue. It tastes of brass and sky." CR>)>>

<ROUTINE HOLLOW-BREEZE-F ()
    <COND (<VERB? SMELL> <TELL "The breeze carries the cool, earthy smell of the hollow toward the garden." CR>)
          (<VERB? LISTEN> <TELL "It hums very quietly through the gaps between the tiles." CR>)>>

<ROUTINE COMMA-BISCUITS-F ()
    <COND (<VERB? EAT TAKE> <TELL "“Not yet!” says Pip. “They're still only a plan. Plans taste of nothing.”" CR>)
          (<VERB? SMELL> <TELL "Nothing yet but flour. Pip promises they will smell of butter by tomorrow." CR>)>>

<ROUTINE PIGEONHOLES-F ()
    <COND (<VERB? SEARCH LOOK-INSIDE TAKE> <TELL "Every slot holds somebody's folded forecast, addressed by street. None of them is addressed to you." CR>)
          (<VERB? RUB> <TELL "The wooden edges are worn round by years of quick fingers." CR>)>>

<ROUTINE LADDER-F ()
    <COND (<VERB? CLIMB-ON CLIMB-UP CLIMB-DOWN CLIMB-FOO>
           <COND (<EQUAL? ,HERE ,TERRACE>
                  <COND (<VERB? CLIMB-DOWN> <TELL "Your feet are already on the lowest tiles. The ladder goes up from here." CR>)
                        (T <GOTO ,VANE-DECK>)>)
                 (<VERB? CLIMB-UP> <TELL "You are at the top rung. The ladder only goes down from here." CR>)
                 (T <GOTO ,TERRACE>)>)
          (<VERB? RUB> <TELL "The iron rungs are sun-warm and slightly rough, good for small hands." CR>)>>

<ROUTINE PERCH-RAIL-F ()
    <COND (<VERB? RUB> <TELL "The rail is worn smooth by claws and gloves alike." CR>)
          (<VERB? LOOK-UNDER> <TELL "Far below, a cat on the terrace looks up at you and decides you are not interesting." CR>)>>

<ROUTINE NESTS-F ()
    <COND (<VERB? SEARCH TAKE LOOK-INSIDE>
           <COND (<IN? ,ROOK ,ROOKERY> <TELL "You leave the rooks' treasures where they are. Aster is watching, and a rook never forgets a thief." CR>)
                 (T <TELL "Aster is out on the perch. You spot a bottle top neatly tucked under a feather and leave it exactly as you found it." CR>)>)
          (<VERB? SMELL> <TELL "Twigs, feathers and a little lemon soap." CR>)>>

<ROUTINE LINES-F ()
    <COND (<VERB? RUB> <TELL "The socks on the line are still damp. One of them is warm, as if somebody has just taken a foot out of it." CR>)
          (<VERB? SMELL> <TELL "Lemon suds and clean cotton." CR>)
          (<VERB? TAKE> <TELL "That washing belongs to the whole Bureau. You let it dry." CR>)
          (<VERB? MOVE PUSH> <TELL "The line springs back and three pegs click in a row. One damp sock gives your nose a tiny slap." CR>)>>

<ROUTINE FLOUR-F ()
    <COND (<VERB? RUB> <TELL "You draw a little cloud in the flour with one finger. Pip nods, approving." CR>)
          (<VERB? SMELL> <TELL "Flour, butter and the iron smell of a hot stove." CR>)
          (<VERB? EAT> <TELL "Raw flour tastes of nothing much. Pip says biscuits are better." CR>)>>

<ROUTINE SACKS-F ()
    <COND (<VERB? SEARCH LOOK-INSIDE> <TELL "Seeds, seeds and more seeds: beans, peas and tiny black poppy seeds. Nothing else." CR>)
          (<VERB? SMELL> <TELL "Dry, dusty and a little sweet, like a cupboard of oats." CR>)
          (<VERB? RUB> <TELL "The seeds shift and rustle inside the sacking like sand." CR>)>>

<ROUTINE ARCH-STONE-F ()
    <COND (<VERB? LISTEN> <COND (<IN? ,RIBBON ,CHIME> <TELL "The arch carries every small sound, and from the east comes the hush of something breathing slowly." CR>) (T <TELL "The stones throw the chime's clang back at you twice over." CR>)>)
          (<VERB? RUB> <TELL "The stones are cool and furred with moss. Ivy roots grip every crack." CR>)>>

<ROUTINE MOSS-F ()
    <COND (<VERB? RUB> <TELL "The moss is soaked like a sponge. Your fingers come away wet." CR>)
          (<VERB? SMELL> <TELL "Green and earthy, like a forest after a shower." CR>)>>

<ROUTINE DRIP-F ()
    <COND (<VERB? LISTEN> <TELL "Plink. Plink. Plink. Steady as a clock, it never hurries and never stops." CR>)
          (<VERB? RUB> <TELL "You find the spot and catch a cold drop on your fingertip. The next one comes right on time." CR>)>>

<ROUTINE BUNTING-F ()
    <COND (<VERB? LISTEN> <TELL "The paper flags flutter and snap, and somewhere below a band is tuning up." CR>)
          (<VERB? TAKE RUB> <TELL "It is strung far below the balcony, out of reach." CR>)>>

;"Optional field routes."

;"Adventure-specific optional routes. None gates the main forecast."
<GLOBAL PW-COPPER-DISH-DONE <>>
<GLOBAL PW-DOUBLE-POINTER-DONE <>>
<GLOBAL PW-ROOF-SPYGLASS-DONE <>>
<GLOBAL PW-GREEN-STAMP-DONE <>>

<ROUTINE PW-TIN-PENNANT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-TIN-PENNANT> <TELL "The pennant shows a windy-side arrow and a still-side dot. It ought to show both, not point forever." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-TIN-PENNANT>
        <TELL "The dot comes out of the knot first. For a moment it points straight at you." CR> <RTRUE>)>>

<ROUTINE PW-ROOF-SPYGLASS-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-ROOF-SPYGLASS> <TELL "Through the glass you can see a child cover both ears when the drummer practices. The needlehouse lets you send a warning the drummer can see." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-ROOF-SPYGLASS>
        <COND (<NOT ,PW-DOUBLE-POINTER-DONE> <TELL "Set the needlehouse's double pointer toward the roofs after listening to the echo dish. Then the spyglass can tell you who the signal reaches." CR> <RTRUE>)>
        <COND (,PW-ROOF-SPYGLASS-DONE <TELL "It is already set. ">) (T <SETG PW-ROOF-SPYGLASS-DONE T>)>
        <TELL "You turn the glass down until the drummer is out of it and the child is still there." CR> <RTRUE>)>>

<ROUTINE PW-WICKER-POUCH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WICKER-POUCH> <TELL "One tag says HOME on both sides. These deliveries bring their own answers back." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-INSIDE LOOK-UNDER> <THIS-IS-IT ,PW-WICKER-POUCH>
        <TELL "The tiny appeal inside is written in seed prints: less noise at noon, please." CR> <RTRUE>)>>

<ROUTINE PW-COPPER-DISH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-COPPER-DISH> <TELL "Aster fitted the dish so signals could be heard across the roofs. The brass label asks for one quiet signal, not a louder one." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,PW-COPPER-DISH>
        <COND (,PW-COPPER-DISH-DONE <TELL "It is already set. ">) (T <SETG PW-COPPER-DISH-DONE T>)>
        <TELL "The dish throws back one knock, then two. The second pair is someone answering, not your echo." CR> <RTRUE>)>>

<ROUTINE PW-DOUBLE-POINTER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-DOUBLE-POINTER> <TELL "One arm marks wind; the other faces the people who must see STOP. The echo dish tells you whether the second line reaches them." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-DOUBLE-POINTER>
        <COND (<NOT ,PW-COPPER-DISH-DONE> <TELL "You need the roof acoustics first. Listen to the copper dish on the echo cornice if you cannot tell which way the stop arm should point." CR> <RTRUE>)>
        <COND (,PW-DOUBLE-POINTER-DONE <TELL "It is already set. ">) (T <SETG PW-DOUBLE-POINTER-DONE T>)>
        <TELL "You set the STOP arm to cross the rooftops instead of the sky." CR> <RTRUE>)>>

<ROUTINE PW-WOODEN-WEDGE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WOODEN-WEDGE> <TELL "The wedge is cut with the grain so the roof can swell in rain without breaking the glass." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-WOODEN-WEDGE>
        <TELL "You seat the wedge a finger deeper. The pane can shiver without clattering now." CR> <RTRUE>)>>

<ROUTINE PW-ORANGE-BRIDLE-F ()
 <COND (<AND <EQUAL? ,PRSI ,PW-ORANGE-BRIDLE> <VERB? PUT PUT-ON>>
        <COND (<AND <EQUAL? ,PRSO ,PW-BRASS-HOOK> <HELD? ,PW-BRASS-HOOK>>
               <MOVE ,PW-BRASS-HOOK ,PW-ORANGE-BRIDLE>
               <TELL "You clip the hook around both turns of the loop. A ladder unfolds below the rack, squeaking at every rung." CR>)
              (T <TELL "That would slide through the loop. You need something curved that can hold both turns apart." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE> <THIS-IS-IT ,PW-ORANGE-BRIDLE>
        <TELL "The crew ties one wide loop that anyone in mittens can find. They do not tie a knot that only one person knows.">
        <COND (<IN? ,PW-BRASS-HOOK ,PW-ORANGE-BRIDLE>
               <TELL " The brass hook holds the loop apart, keeping the ladder down.">)
              (T <TELL " Pulling it lowers a ladder, but it springs up when you let go.">)>
        <CRLF> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-ORANGE-BRIDLE>
        <COND (<IN? ,PW-BRASS-HOOK ,PW-ORANGE-BRIDLE>
               <TELL "The hook already holds the loop. There’s no need to pull." CR>)
              (T <TELL "You pull the release end. The loose loop slides clear without a struggle. Below the rack, the folded ladder goes down, then springs straight back." CR>)>
        <RTRUE>)>>

<ROUTINE PW-GREEN-STAMP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-GREEN-STAMP> <TELL "This is the roof crew's copy of the stop signal. The needlehouse pointer and the witness in the spyglass need to agree before you stamp it." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-GREEN-STAMP>
        <COND (<NOT ,PW-ROOF-SPYGLASS-DONE> <TELL "Find out who needs the stop, where to point it, and whether the signal can be heard first." CR> <RTRUE>)>
        <COND (,PW-GREEN-STAMP-DONE <TELL "It is already set. ">) (T <SETG PW-GREEN-STAMP-DONE T>)>
        <TELL "A bright green stop square appears on the paper. Aster studies it upside down, then carries the copy to the square." CR> <RTRUE>)>>

<ROUTINE PW-LEAD-SILL-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-LEAD-SILL> <TELL "The sunny end is smooth from small hands; the shady end carries the ridges that make a secure grip." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-LEAD-SILL>
        <TELL "You sweep grit from the ridge. The next person across won't have to feel for it in the fog." CR> <RTRUE>)>>

<ROUTINE PW-BLACK-LINK-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-BLACK-LINK> <TELL "The heavy link keeps most of the vibration at this end instead of sending it into the desks below." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-BLACK-LINK>
        <TELL "You cup the link. For one beat, the pencil upstairs doesn't roll." CR> <RTRUE>)>>

<ROUTINE PW-REED-MAT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-REED-MAT> <TELL "The roof crew walks on reed instead of tin here. The swallow nest underneath has an undisturbed feather lining." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-REED-MAT>
        <TELL "Dust slides out in a narrow fan. You lay the mat back without hitting the rail." CR> <RTRUE>)>>

<ROUTINE PW-FELT-STOP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-FELT-STOP> <TELL "It fits between the flap and the frame. A good stop is something soft in exactly the right place." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-FELT-STOP>
        <TELL "The flap closes as quietly as a big book set down flat." CR> <RTRUE>)>>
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
               <TELL CR "Plink! A bead of water drops into " THE ,PW-CRACKED-SAUCER " and stays there, round as a glass button" ,PERIOD>
               <RTRUE>)>)
       (T
        <SETG PW-WET-BRICK T>
        <COND (<EQUAL? ,HERE ,PW-SILL-OF-TWELVE-SAUCERS>
               <TELL CR "Plink, splat! A bead strikes the saucer, slips out through the crack and darkens the brick." CR>
               <RTRUE>)>)>
 <COND (<EQUAL? ,HERE ,PW-BURROW-LOOKOUT>
        <TELL CR "The whistling stops below ground. “Did you hear it go past?” asks a very small voice." CR>
        <RTRUE>)>
 <RFALSE>>

<ROUTINE PW-CRACKED-SAUCER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-CRACKED-SAUCER>
        <TELL "Children used the rings to compare how much landed at different levels. Water cannot tell whether a mark is official. The lower channel ends directly above the saucer.">
        <COND (,PW-SAUCER-TILTED <TELL " The crack faces uphill, above the bottom of the bowl.">)
              (T <TELL " The crack faces downhill; even a single drop would run out.">)>
        <CRLF> <RTRUE>)
       (<VERB? LOOK-INSIDE SEARCH>
        <COND (,PW-SAUCER-WATER
               <TELL "One drop rolls around the white bowl. A moth with a ruff like a wool scarf has unrolled its tongue to drink." CR>)
              (,PW-WET-BRICK
               <TELL "The saucer is empty, but there is a dark streak from the crack to the brick below." CR>)
              (T <TELL "Only dust in the bottom. The crack reaches all the way to the rim." CR>)>
        <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-CRACKED-SAUCER>
        <COND (,PW-SAUCER-TILTED <TELL "The crack already faces uphill. You leave it there." CR>)
              (T <SETG PW-SAUCER-TILTED T>
                 <TELL "You turn the crack uphill. This time the saucer holds enough for one thirsty moth." CR>)>
        <RTRUE>)
       (<VERB? PUSH>
        <COND (,PW-SAUCER-TILTED
               <SETG PW-SAUCER-TILTED <>>
               <COND (,PW-SAUCER-WATER <SETG PW-SAUCER-WATER <>> <SETG PW-WET-BRICK T>
                      <TELL "You press on the cracked edge. The test drop runs out onto a patch of moss. No one will go thirsty." CR>)
                     (T <TELL "The saucer rocks back. Its cracked edge is downhill again." CR>)>)
              (T <TELL "You press the cracked edge against the brick. It can go no lower; turn the saucer to lift the crack." CR>)>
        <RTRUE>)>>

<ROUTINE PW-KNOTTED-GRIP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-KNOTTED-GRIP> <TELL "A single knot means deep water. There are three knots on the bottom step; a fast rain once made the stairs a little waterfall." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-KNOTTED-GRIP>
        <TELL "The grip still carries the weight of a hand. You move its loose end out of the sand." CR> <RTRUE>)>>

<ROUTINE PW-WHITE-DIPSTICK-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WHITE-DIPSTICK> <TELL "The low notch marks slow watering for roots. The high one is where burrow mouths flood." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,PW-WHITE-DIPSTICK>
        <COND (,PW-WHITE-DIPSTICK-DONE <TELL "It is already set. ">) (T <SETG PW-WHITE-DIPSTICK-DONE T>)>
        <TELL "You rub off just enough dirt to read both names. The high notch actually says MICE, not MAX." CR> <RTRUE>)>>

<ROUTINE PW-WOODEN-FLOAT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WOODEN-FLOAT> <TELL "The float slips easily toward the lower garden and sticks on the narrow way back. The land is lower down there, not the other way around." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-WOODEN-FLOAT>
        <TELL "You send it to the end of its tether. The lower branch takes it gently around the curve." CR> <RTRUE>)>>

<ROUTINE PW-COPPER-DIVERTER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-COPPER-DIVERTER> <TELL "Set low when the dipstick says roots and the sand table says a safe direction. A high setting floods the lookout at the far bend." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-COPPER-DIVERTER>
        <COND (<NOT ,PW-CARVED-DIVIDER-DONE> <TELL "Read the dipstick at Root Measure and test the route at the flood table first. Don't guess over somebody's front door." CR> <RTRUE>)>
        <COND (,PW-TEST-WATER-ON-WAY
               <TELL "It is already set at the low notch. You can see the test bead heading east, under the footbridge. It needs a little time." CR>)
              (,PW-SAUCER-WATER
               <TELL "The diverter is already low. One bead is enough; sending another would spill the saucer." CR>)
              (T <SETG PW-COPPER-DIVERTER-DONE T>
                 <SETG PW-TEST-WATER-ON-WAY T>
                 <ENABLE <QUEUE I-PW-TEST-WATER 4>>
                 <TELL "The diverter settles at the low notch. Only a bead of test water reaches each branch. The larger bead slips east under the footbridge, on its way to the saucers." CR>)>
        <RTRUE>)>>

<ROUTINE PW-SHARD-FOOTBRIDGE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-SHARD-FOOTBRIDGE> <TELL "A painted toe on the tile marks the way for an animal small enough to disappear under a raindrop." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-SHARD-FOOTBRIDGE>
        <COND (,PW-BRIDGE-WEDGED <TELL "The folded leaf still holds the tile level. You give it one last pat." CR>)
              (T <SETG PW-BRIDGE-WEDGED T>
                 <TELL "The tile shifts downward at the near edge. You slide a dry leaf under it and it holds." CR>)>
        <RTRUE>)
       (<VERB? CROSS>
        <COND (<NOT ,PW-BRIDGE-WEDGED>
               <TELL "The near edge tips as soon as you put a toe on it. You take your foot off before the tile can squash anything." CR>)
              (T <TELL "You walk across " THE ,PW-SHARD-FOOTBRIDGE ". A little slug goes under it in the other direction. Neither of you has to stop.">
                 <COND (,PW-TEST-WATER-ON-WAY <TELL " Behind the slug, the test drop shines in the runnel.">)>
                 <TELL " The trail to the lookout goes south." CR>)>
        <RTRUE>)>>

<ROUTINE PW-REED-SNORKEL-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-REED-SNORKEL> <TELL "A fact in tiny letters near the top: two grown mice and a nursery live below this line." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,PW-REED-SNORKEL>
        <COND (,PW-SAUCER-WATER
               <TELL "“One plink! No splash,” says a little voice under the reed. “That one went past the front door. Can I whistle now?”" CR>)
              (T <TELL "Someone below is teaching someone smaller to whistle. They keep coming in on one another's notes." CR>
                 <COND (,PW-TEST-WATER-ON-WAY <TELL "“Wait,” says the teacher. “Let's listen to where that drop lands.”" CR>)>)>
        <RTRUE>)>>

<ROUTINE PW-UNGLAZED-CUP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-UNGLAZED-CUP> <TELL "Damp clay smells like earth just before rain. An unglazed cup leaks slowly instead of spilling all at once." CR> <RTRUE>)
       (<VERB? SMELL> <THIS-IS-IT ,PW-UNGLAZED-CUP>
        <TELL "You find the oldest smell at the inside rim: wet earth and something like a ripe pear." CR> <RTRUE>)>>

<ROUTINE PW-SPIDER-LADDER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-SPIDER-LADDER> <TELL "Each of the lower strings goes tight and slack like a different note when a little water passes." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,PW-SPIDER-LADDER>
        <TELL "You hear two thin notes together when a beetle climbs onto the upper strings." CR> <RTRUE>)>>

<ROUTINE PW-CARVED-DIVIDER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-CARVED-DIVIDER> <TELL "The last cloud's drop went over the low bend in the foreground. The nursery should have been marked there." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-CARVED-DIVIDER>
        <COND (<NOT ,PW-WHITE-DIPSTICK-DONE> <TELL "Pause here first. Read the clues on the other side of the district before trying this again." CR> <RTRUE>)>
        <COND (,PW-CARVED-DIVIDER-DONE <TELL "It is already set. ">) (T <SETG PW-CARVED-DIVIDER-DONE T>)>
        <TELL "One marble follows the left channel and stops short of a row of seed husks. That is the safe route." CR> <RTRUE>)>>

<ROUTINE PW-TIN-NOTICE-F ()
 <COND (<VERB? EXAMINE READ> <THIS-IS-IT ,PW-TIN-NOTICE> <TELL "The old signal points above burrow level. At the fork, turn the copper diverter to send the water low. Then come back and raise the tin notice so the crews open only the lower route." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,PW-TIN-NOTICE>
        <COND (<NOT ,PW-COPPER-DIVERTER-DONE> <TELL "Set the low route at the fork first. A safe sign cannot make an unsafe stream safe." CR> <RTRUE>)>
        <COND (,PW-TIN-NOTICE-DONE <TELL "It is already set. The tin notice still points to the low route." CR> <RTRUE>)>
        <SETG PW-TIN-NOTICE-DONE T>
        <TELL "The notice rolls upright. At the lower bend a mouse waves with both paws, then ducks back in." CR> <RTRUE>)>>

<ROUTINE PW-TINY-RESERVOIR-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-TINY-RESERVOIR> <TELL "The reservoir's broken clock collects moisture one drop late. The extra time lets insects crawl out before the next drop." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,PW-TINY-RESERVOIR>
        <TELL "You hear a single drop make a long, clear note against the far side." CR> <RTRUE>)>>
<GLOBAL PW-COOLING-PLATE-DONE <>>
<GLOBAL PW-GLASS-BOB-DONE <>>
<GLOBAL PW-RUBBER-GASKET-DONE <>>
<GLOBAL PW-STRIPED-OVEN-DOOR-DONE <>>

<ROUTINE PW-ASH-POKER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-ASH-POKER> <TELL "Its handle is clean only where a small hand could reach. Someone shorter than you takes care of these coals." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-ASH-POKER>
        <TELL "You find a shallow dent shaped like a thumb on the grip." CR> <RTRUE>)>>

<ROUTINE PW-OILED-WHEEL-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-OILED-WHEEL> <TELL "The wheel once hauled bread uphill. Now it lets the baker decide how fast heat rises." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-OILED-WHEEL>
        <TELL "You turn it just far enough to see flour ripple back down the track." CR> <RTRUE>)>>

<ROUTINE PW-COOLING-PLATE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-COOLING-PLATE> <TELL "LOUD makes a hard crust. A steady leak makes a warm loaf. Underneath that: stop and listen before adding heat." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,PW-COOLING-PLATE>
        <COND (,PW-COOLING-PLATE-DONE <TELL "It is already set. ">) (T <SETG PW-COOLING-PLATE-DONE T>)>
        <TELL "The letters appear in the flour as you wet a fingertip and draw it across the plate." CR> <RTRUE>)>>

<ROUTINE PW-BRONZE-VALVE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-BRONZE-VALVE> <TELL "Open the cool limb part way and leave the dry limb shut. Somebody scratched a bread-shaped mark on the dial." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-BRONZE-VALVE>
        <TELL "You feel a pulse pass under the handle into the cool pipe." CR> <RTRUE>)>>

<ROUTINE PW-LINEN-CURTAIN-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-LINEN-CURTAIN> <TELL "A hem stitched with three different threads makes this a repair, not a replacement. The old holes are still square." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-LINEN-CURTAIN>
        <TELL "You draw the cloth across without catching the narrowest hem." CR> <RTRUE>)>>

<ROUTINE PW-GLASS-BOB-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-GLASS-BOB> <TELL "The bob rotates until steam leaks quietly along the edge. Pip's plate explains why the loud setting is never better." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-GLASS-BOB>
        <COND (<NOT ,PW-COOLING-PLATE-DONE> <TELL "Read the cooling plate. It explains what a loaf needs from its first breath of steam." CR> <RTRUE>)>
        <COND (,PW-GLASS-BOB-DONE <TELL "It is already set. ">) (T <SETG PW-GLASS-BOB-DONE T>)>
        <TELL "You slide the glass toward the quiet edge. Air slips through the gap without a whistle." CR> <RTRUE>)>>

<ROUTINE PW-WIRE-SIEVE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WIRE-SIEVE> <TELL "A spare peg lets crumbs slip outside without sending larger seeds down the flue." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-WIRE-SIEVE>
        <TELL "The crumbs rustle through, but both seeds stay." CR> <RTRUE>)>>

<ROUTINE PW-RUBBER-GASKET-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-RUBBER-GASKET> <TELL "The gasket holds only once the steam balance is set low. Fitting it sooner would trap the pressure." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-RUBBER-GASKET>
        <COND (<NOT ,PW-GLASS-BOB-DONE> <TELL "Set the glass bob at the steam balance before you press this into place." CR> <RTRUE>)>
        <COND (,PW-RUBBER-GASKET-DONE <TELL "It is already set. ">) (T <SETG PW-RUBBER-GASKET-DONE T>)>
        <TELL "You seat it evenly. Two tiny gusts become a steady breath that doesn't shake the rail." CR> <RTRUE>)>>

<ROUTINE PW-NOTCHED-PADDLE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-NOTCHED-PADDLE> <TELL "Each notch is too small for a baker's thumb, exactly the size of a cloud ribbon notch." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-NOTCHED-PADDLE>
        <TELL "You rub off a spot of flour and free the old notch underneath." CR> <RTRUE>)>>

<ROUTINE PW-SILVER-COIL-FIXTURE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-SILVER-COIL-FIXTURE> <TELL "The liquid running here is already cool again. The sound is the vapor losing heat, not the baking getting hotter." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,PW-SILVER-COIL-FIXTURE>
        <TELL "A low ping runs round one turn and stops." CR> <RTRUE>)>>

<ROUTINE PW-STRIPED-OVEN-DOOR-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-STRIPED-OVEN-DOOR> <TELL "Open the shallow vent only after the gasket holds. A vigorous blast would spoil the tender biscuit that proves the setting." CR> <RTRUE>)
       (<VERB? OPEN> <THIS-IS-IT ,PW-STRIPED-OVEN-DOOR>
        <COND (<NOT ,PW-RUBBER-GASKET-DONE> <TELL "Set the bob and seat the gasket before trying the test oven." CR> <RTRUE>)>
        <COND (,PW-STRIPED-OVEN-DOOR-DONE <TELL "It is already set. ">) (T <SETG PW-STRIPED-OVEN-DOOR-DONE T>)>
        <TELL "The vent gives one sigh, and a biscuit the shape of a comma slides onto the cooling shelf." CR> <RTRUE>)>>

<ROUTINE PW-WOODEN-CUP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WOODEN-CUP> <TELL "The cup is made of wood because metal would send the noise down all twelve rafters." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,PW-WOODEN-CUP>
        <TELL "You lift the cup a little way. The blurt of steam makes you put it back quite quickly." CR> <RTRUE>)>>
<GLOBAL PW-WOOL-BOOKMARK-DONE <>>
<GLOBAL PW-FROSTED-VIEWING-PANE-DONE <>>
<GLOBAL PW-CROOKED-LETTER-DONE <>>
<GLOBAL PW-BRASS-CATCH-DONE <>>

<ROUTINE PW-FOLDED-INTAKE-FORM-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-FOLDED-INTAKE-FORM> <TELL "Here are spaces for Forecaster, Witness and Date. The sky is only a place to put a stamp." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,PW-FOLDED-INTAKE-FORM>
        <TELL "You pencil a small fourth corner for Nimbus. It will be hard to claim there wasn't room." CR> <RTRUE>)>>

<ROUTINE PW-UNMAILED-TRAY-FIXTURE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-UNMAILED-TRAY-FIXTURE> <TELL "All three slips were sent back to the children who wrote them. Their content was judged too small to file." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-INSIDE LOOK-UNDER> <THIS-IS-IT ,PW-UNMAILED-TRAY-FIXTURE>
        <TELL "Two have the same corner folded down. They probably came from the same little hand." CR> <RTRUE>)>>

<ROUTINE PW-WAX-CARBON-SHEET-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WAX-CARBON-SHEET> <TELL "The copied line is still there if the top sheet is gone. The numbers in the stamp don't copy well, but the words do." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-WAX-CARBON-SHEET>
        <TELL "You bring up the last word, pause. Its descender is deeper than the rest of the letters." CR> <RTRUE>)>>

<ROUTINE PW-FROSTED-VIEWING-PANE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-FROSTED-VIEWING-PANE> <TELL "Use the child's witness wording to locate the misfiled report. The archive once sorted by size of voice, not subject." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-FROSTED-VIEWING-PANE>
        <COND (<NOT ,PW-WOOL-BOOKMARK-DONE> <TELL "Find a child's own account on the high witness shelf before trying to identify the copy by its watermark." CR> <RTRUE>)>
        <COND (,PW-FROSTED-VIEWING-PANE-DONE <TELL "It is already set. ">) (T <SETG PW-FROSTED-VIEWING-PANE-DONE T>)>
        <TELL "The pane slides across the sheet. Behind the word DELAY is its real heading, REQUEST TO PAUSE." CR> <RTRUE>)>>

<ROUTINE PW-CLAY-PAPERWEIGHT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-CLAY-PAPERWEIGHT> <TELL "The artist has cut an open eye into the bottom. Even a very small cloud deserves to see where its papers go." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,PW-CLAY-PAPERWEIGHT>
        <TELL "A dry ring of soot surrounds the eye. You turn the cloud right side up again." CR> <RTRUE>)>>

<ROUTINE PW-CROOKED-LETTER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-CROOKED-LETTER> <TELL "There is an empty space to read from left to right. A reversed date should not be printed as though it were public memory." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-CROOKED-LETTER>
        <COND (<NOT ,PW-FROSTED-VIEWING-PANE-DONE> <TELL "The ink and date are wrong on the original. See what the viewing pane reveals before setting it as public record." CR> <RTRUE>)>
        <COND (,PW-CROOKED-LETTER-DONE <TELL "It is already set. ">) (T <SETG PW-CROOKED-LETTER-DONE T>)>
        <TELL "You put the Q down the right way. The reverse impression on the felt looks like a small ear." CR> <RTRUE>)>>

<ROUTINE PW-BLANK-SPINE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-BLANK-SPINE> <TELL "The forecasters used to put clean copies in front of any that admitted a mistake. This was the coat they put on the mistakes." CR> <RTRUE>)
       (<VERB? OPEN> <THIS-IS-IT ,PW-BLANK-SPINE>
        <TELL "An old forecast comes loose. It calls the sound of sobbing a minor interruption." CR> <RTRUE>)>>

<ROUTINE PW-FRINGE-INDEX-CARD-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-FRINGE-INDEX-CARD> <TELL "Someone sorted this stack by effect: crops, people, and things that never put their names on a form." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,PW-FRINGE-INDEX-CARD>
        <TELL "You trace PEOPLE down to the small-print direction to the high witness shelf." CR> <RTRUE>)>>

<ROUTINE PW-WOOL-BOOKMARK-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WOOL-BOOKMARK> <TELL "The attached sheet is light. It takes less courage to move it around the archive than to write it in the first place." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-WOOL-BOOKMARK>
        <COND (,PW-WOOL-BOOKMARK-DONE <TELL "It is already set. ">) (T <SETG PW-WOOL-BOOKMARK-DONE T>)>
        <TELL "The bookmark brings down the child's penciled account: I ASKED FOR THE RAIN TO WAIT. NO ONE WROTE ME DOWN." CR> <RTRUE>)>>

<ROUTINE PW-INK-ROLLER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-INK-ROLLER> <TELL "The printmaker can only see the letters backward; the person outside sees them the right way round." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-INK-ROLLER>
        <TELL "You roll a spot of ink onto the last letter. It makes an irregular mark exactly like a wet mitten." CR> <RTRUE>)>>

<ROUTINE PW-BRASS-CATCH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-BRASS-CATCH> <TELL "The archive accepts full corrections, not scraps of embarrassing history. Send the reversed heading and a correctly placed witness to the public file." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-BRASS-CATCH>
        <COND (<NOT ,PW-CROOKED-LETTER-DONE> <TELL "Read the witness, expose the original heading and set the type first. This slot publishes whatever it receives." CR> <RTRUE>)>
        <COND (,PW-BRASS-CATCH-DONE <TELL "It is already set. ">) (T <SETG PW-BRASS-CATCH-DONE T>)>
        <TELL "The catch clicks shut on the correction. It carries the small voice in the top line, not the bottom margin." CR> <RTRUE>)>>

<ROUTINE PW-DAMP-BROADSHEET-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-DAMP-BROADSHEET> <TELL "The two blank inches were left for another account. Not an advertisement and not another official signature." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,PW-DAMP-BROADSHEET>
        <TELL "You find one hesitant first sentence written sideways: I could not quite hear." CR> <RTRUE>)>>
<GLOBAL PW-QUILT-TALLY-DONE <>>
<GLOBAL PW-CORK-KNOCKER-DONE <>>
<GLOBAL PW-OAK-SLIDER-DONE <>>
<GLOBAL PW-GREEN-NAME-PEG-DONE <>>

<ROUTINE PW-WOOL-LINE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WOOL-LINE> <TELL "The wool is strung loosely so birds will not get caught and children need not be lifted over it." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-WOOL-LINE>
        <TELL "It dips at the touch, then comes to rest just above your wrist." CR> <RTRUE>)>>

<ROUTINE PW-SHALLOW-HUSH-CUP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-SHALLOW-HUSH-CUP> <TELL "It carries noises from the rooms below and lets them come out a little later. No surprise noises should land here." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,PW-SHALLOW-HUSH-CUP>
        <TELL "A very muffled hiccup makes its way through the cup and into your thumb." CR> <RTRUE>)>>

<ROUTINE PW-QUILT-TALLY-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-QUILT-TALLY> <TELL "The shelter counts visitors with bright stitches. The last bright stitch has a note: ask before thunder, even an imitation." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,PW-QUILT-TALLY>
        <COND (,PW-QUILT-TALLY-DONE <TELL "It is already set. ">) (T <SETG PW-QUILT-TALLY-DONE T>)>
        <TELL "You trace the final stitch. Someone wrote PLEASE ASK before making their thumbprint." CR> <RTRUE>)>>

<ROUTINE PW-MINIATURE-DRUM-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-MINIATURE-DRUM> <TELL "There is a child's thumb mark on the muted side. Practice rain can be quiet without being pretend." CR> <RTRUE>)
       (<VERB? KNOCK> <THIS-IS-IT ,PW-MINIATURE-DRUM>
        <TELL "You tap one soft note. Nothing behind the stage flinches." CR> <RTRUE>)>>

<ROUTINE PW-QUIET-CANOPY-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-QUIET-CANOPY> <TELL "It is big enough for a group of people to wait beneath, and small enough to lower before rain." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-QUIET-CANOPY>
        <TELL "You pull it down and find a clear strip where people started to sit yesterday." CR> <RTRUE>)>>

<ROUTINE PW-CORK-KNOCKER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-CORK-KNOCKER> <TELL "The instruction under the knocker says quiet does not mean silence. Three taps if you'd like to be heard." CR> <RTRUE>)
       (<VERB? KNOCK> <THIS-IS-IT ,PW-CORK-KNOCKER>
        <COND (<NOT ,PW-QUILT-TALLY-DONE> <TELL "The last mark on the quilt tells you whether to knock. Read it at the cot alcove." CR> <RTRUE>)>
        <COND (,PW-CORK-KNOCKER-DONE <TELL "It is already set. ">) (T <SETG PW-CORK-KNOCKER-DONE T>)>
        <TELL "The cork rings three soft knocks; a hand slides the inside hush bolt with no sudden noise." CR> <RTRUE>)>>

<ROUTINE PW-DRY-MIRROR-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-DRY-MIRROR> <TELL "Water has left a pale outline around a bare patch. A face as small as the missing reflection was here before." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-DRY-MIRROR>
        <TELL "You clean a strip enough to see your eyes, and move aside when it gets too bright." CR> <RTRUE>)>>

<ROUTINE PW-CHALK-MARK-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-CHALK-MARK> <TELL "People stop here before finishing a sentence. The comma is small enough to smudge out and draw again." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-CHALK-MARK>
        <TELL "You soften the outer edge with a finger. The pause is still there." CR> <RTRUE>)>>

<ROUTINE PW-OAK-SLIDER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-OAK-SLIDER> <TELL "A quiet visitor slides this after the approved knock. It makes a private cue visible outside without turning it into a public announcement." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-OAK-SLIDER>
        <COND (<NOT ,PW-CORK-KNOCKER-DONE> <TELL "Knock at the soft stop first. Don't open the quiet side on a person who has not asked for company." CR> <RTRUE>)>
        <COND (,PW-OAK-SLIDER-DONE <TELL "It is already set. ">) (T <SETG PW-OAK-SLIDER-DONE T>)>
        <TELL "The oak bars separate. A bright patch reaches the child shelter slowly enough that no one turns away." CR> <RTRUE>)>>

<ROUTINE PW-CHIPPED-TEAPOT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-CHIPPED-TEAPOT> <TELL "The steam smells sweet. The pot wasn't set aside because it leaks; it was left for whoever chooses to stay." CR> <RTRUE>)
       (<VERB? SMELL> <THIS-IS-IT ,PW-CHIPPED-TEAPOT>
        <TELL "The warmth reaches your cheek before any scent reaches your nose." CR> <RTRUE>)>>

<ROUTINE PW-GREEN-NAME-PEG-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-GREEN-NAME-PEG> <TELL "Fitted after the shelter agrees, this means wait for a question and leave room for a no. It does not mean that quiet visitors want no visitors." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-GREEN-NAME-PEG>
        <COND (<NOT ,PW-OAK-SLIDER-DONE> <TELL "Collect the quiet visitor's answer at Pairing Place before fitting their peg." CR> <RTRUE>)>
        <COND (,PW-GREEN-NAME-PEG-DONE <TELL "It is already set. ">) (T <SETG PW-GREEN-NAME-PEG-DONE T>)>
        <TELL "You turn it into the open space between the drawings. No one puts it under YES or NO." CR> <RTRUE>)>>

<ROUTINE PW-PATCHED-BLANKET-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-PATCHED-BLANKET> <TELL "Its patches all show hands facing open-side-up. The hands never touch the edges of " THE ,DETAIL-PICTURE ,PERIOD> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-PATCHED-BLANKET>
        <TELL "Your fingers find yesterday's warmth where the blanket doubled back on itself." CR> <RTRUE>)>>

<ROUTINE PW-ROUNDS-EPILOGUE ()
 <COND (,PW-GREEN-STAMP-DONE <TELL "Aster brings the roof crews' stop signal into the square. Three pebbles click in his beak, and the drummer puts down her stick without waiting for someone to shout." CR>)>
 <COND (,PW-TIN-NOTICE-DONE <TELL "The bend crews set out their saucers where the route divides. One is for the smallest drinkers, and the last seedling gets wet before anybody calls for more rain." CR>)>
 <COND (,PW-STRIPED-OVEN-DOOR-DONE <TELL "The hot flues have a way to breathe without shouting. Pip's first soft biscuit comes out crooked, and Nimbus bumps it gently with a puff of steam." CR>)>
 <COND (,PW-BRASS-CATCH-DONE <TELL "Mica files the old report without hiding the small voices. In the morning the headline is not an excuse. It is a promise to put the quietest witness first." CR>)>
 <COND (,PW-GREEN-NAME-PEG-DONE <TELL "Nimbus takes the last drop over to the quiet shelters before joining you again. Down below, someone who had been afraid of thunder listens for more." CR>)>>

<ROUTINE PW-ROUNDS-CHOICES ()
 <COND
       (<EQUAL? ,HERE ,PW-GUTTER-CROWN>
        <CHOICE "pw.1.1.inspect" "Look closely at the tin pennant" "examine tin pennant" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.1.action" "Turn the tin pennant" "turn tin pennant" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.1.north" "Head north toward Eaves Observatory" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.1.east" "Head east toward Vane Needlehouse" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.1.south" "Head south toward Roof Signal Desk" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.1.west" "Head west toward Swallow Landing" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.1.down" "Head down toward Button Rookery" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-EAVES-OBSERVATORY>
        <CHOICE "pw.1.2.inspect" "Look closely at the roof spyglass" "examine roof spyglass" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.2.action" "Turn the roof spyglass" "turn roof spyglass" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.2.south" "Head south toward Gutter Crown" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.2.north" "Head north toward Pigeon Post" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.2.west" "Head west toward Apron Shelf" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-PIGEON-POST>
        <CHOICE "pw.1.3.inspect" "Look closely at the wicker pouch" "examine wicker pouch" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.3.action" "Search the wicker pouch" "search wicker pouch" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.3.south" "Head south toward Eaves Observatory" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.3.east" "Head east toward Echo Cornice" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-ECHO-CORNICE>
        <CHOICE "pw.1.4.inspect" "Look closely at the copper dish" "examine copper dish" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.4.action" "Listen to the copper dish" "listen to copper dish" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.4.west" "Head west toward Pigeon Post" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.4.south" "Head south toward Vane Needlehouse" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-VANE-NEEDLEHOUSE>
        <CHOICE "pw.1.5.inspect" "Look closely at the double pointer" "examine double pointer" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.5.action" "Turn the double pointer" "turn double pointer" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.5.north" "Head north toward Echo Cornice" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.5.west" "Head west toward Gutter Crown" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.5.east" "Head east toward Skylight Turn" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SKYLIGHT-TURN>
        <CHOICE "pw.1.6.inspect" "Look closely at the wooden wedge" "examine wooden wedge" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.6.action" "Push the wooden wedge" "push wooden wedge" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.6.west" "Head west toward Vane Needlehouse" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.6.south" "Head south toward Kite Loft" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-KITE-LOFT>
        <CHOICE "pw.1.7.inspect" "Look closely at the orange bridle" "examine orange bridle" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.7.action" "Pull the orange bridle" "pull orange bridle" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.7.north" "Head north toward Skylight Turn" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.7.west" "Head west toward Roof Signal Desk" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-ROOF-SIGNAL-DESK>
        <CHOICE "pw.1.8.inspect" "Look closely at the green stamp" "examine green stamp" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.8.action" "Press the green stamp" "press green stamp" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.8.east" "Head east toward Kite Loft" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.8.north" "Head north toward Gutter Crown" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.8.south" "Head south toward Gull Step" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-GULL-STEP>
        <CHOICE "pw.1.9.inspect" "Look closely at the lead sill" "examine lead sill" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.9.action" "Rub the lead sill" "rub lead sill" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.9.north" "Head north toward Roof Signal Desk" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.9.west" "Head west toward Quiet Service Walk" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-QUIET-SERVICE-WALK>
        <CHOICE "pw.1.10.inspect" "Look closely at the black link" "examine black link" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.10.action" "Touch the black link" "touch black link" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.10.east" "Head east toward Gull Step" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.10.north" "Head north toward Swallow Landing" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SWALLOW-LANDING>
        <CHOICE "pw.1.11.inspect" "Look closely at the reed mat" "examine reed mat" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.11.action" "Move the reed mat" "move reed mat" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.11.south" "Head south toward Quiet Service Walk" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.11.east" "Head east toward Gutter Crown" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.11.north" "Head north toward Apron Shelf" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-APRON-SHELF>
        <CHOICE "pw.1.12.inspect" "Look closely at the felt stop" "examine felt stop" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.12.action" "Push the felt stop" "push felt stop" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.12.south" "Head south toward Swallow Landing" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.12.east" "Head east toward Eaves Observatory" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SILL-OF-TWELVE-SAUCERS>
        <CHOICE "pw.2.1.inspect" "Look closely at the cracked saucer" "examine cracked saucer" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.1.action" "Turn the cracked saucer" "turn cracked saucer" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.1.north" "Head north toward Downpour Stair" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.1.east" "Head east toward Burrow Lookout" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.1.nw" "Head northwest toward Bend Notice" "nw" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.1.up" "Head up toward Thimble Rain Garden" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-DOWNPOUR-STAIR>
        <CHOICE "pw.2.2.inspect" "Look closely at the knotted grip" "examine knotted grip" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.2.action" "Pull the knotted grip" "pull knotted grip" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.2.south" "Head south toward Sill of Twelve Saucers" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.2.up" "Head up toward Root Measure" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-ROOT-MEASURE>
        <CHOICE "pw.2.3.inspect" "Look closely at the white dipstick" "examine white dipstick" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.3.action" "Read the white dipstick" "read white dipstick" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.3.down" "Head down toward Downpour Stair" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.3.east" "Head east toward Lichen Dock" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-LICHEN-DOCK>
        <CHOICE "pw.2.4.inspect" "Look closely at the wooden float" "examine wooden float" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.4.action" "Push the wooden float" "push wooden float" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.4.west" "Head west toward Root Measure" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.4.down" "Head down toward Runnel Fork" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-RUNNEL-FORK>
        <CHOICE "pw.2.5.inspect" "Look closely at the copper diverter" "examine copper diverter" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.5.action" "Turn the copper diverter" "turn copper diverter" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.5.up" "Head up toward Lichen Dock" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.5.east" "Head east toward Slug Verge" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SLUG-VERGE>
        <CHOICE "pw.2.6.inspect" "Look closely at the shard footbridge" "examine shard footbridge" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.6.action" "Touch the shard footbridge" "touch shard footbridge" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.6.west" "Head west toward Runnel Fork" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.6.south" "Head south toward Burrow Lookout" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-BURROW-LOOKOUT>
        <CHOICE "pw.2.7.inspect" "Look closely at the reed snorkel" "examine reed snorkel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.7.action" "Listen to the reed snorkel" "listen to reed snorkel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.7.north" "Head north toward Slug Verge" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.7.south" "Head south toward Droplet Kiln" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.7.west" "Head west toward Sill of Twelve Saucers" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-DROPLET-KILN>
        <CHOICE "pw.2.8.inspect" "Look closely at the unglazed cup" "examine unglazed cup" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.8.action" "Smell the unglazed cup" "smell unglazed cup" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.8.north" "Head north toward Burrow Lookout" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.8.west" "Head west toward Web Toll" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-WEB-TOLL>
        <CHOICE "pw.2.9.inspect" "Look closely at the spider ladder" "examine spider ladder" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.9.action" "Listen to the spider ladder" "listen to spider ladder" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.9.east" "Head east toward Droplet Kiln" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.9.north" "Head north toward Flood Table" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-FLOOD-TABLE>
        <CHOICE "pw.2.10.inspect" "Look closely at the carved divider" "examine carved divider" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.10.action" "Push the carved divider" "push carved divider" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.10.south" "Head south toward Web Toll" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.10.west" "Head west toward Bend Notice" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-BEND-NOTICE>
        <CHOICE "pw.2.11.inspect" "Look closely at the tin notice" "examine tin notice" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.11.action" "Raise the tin notice" "raise tin notice" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.11.east" "Head east toward Flood Table" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.11.south" "Head south toward Sundew Basin" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.11.se" "Head southeast toward Sill of Twelve Saucers" "se" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SUNDEW-BASIN>
        <CHOICE "pw.2.12.inspect" "Look closely at the tiny reservoir" "examine tiny reservoir" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.12.action" "Listen to the tiny reservoir" "listen to tiny reservoir" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.12.north" "Head north toward Bend Notice" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-CINDER-VESTIBULE>
        <CHOICE "pw.3.1.inspect" "Look closely at the ash poker" "examine ash poker" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.1.action" "Rub the ash poker" "rub ash poker" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.1.west" "Head west toward Dough Ramp" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.1.north" "Head north toward Steam Balance" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.1.east" "Head east toward Kneading Ledge" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.1.up" "Head up toward Steam Kitchen" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-DOUGH-RAMP>
        <CHOICE "pw.3.2.inspect" "Look closely at the oiled wheel" "examine oiled wheel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.2.action" "Turn the oiled wheel" "turn oiled wheel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.2.east" "Head east toward Cinder Vestibule" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.2.west" "Head west toward Loaf Laboratory" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-LOAF-LABORATORY>
        <CHOICE "pw.3.3.inspect" "Look closely at the cooling plate" "examine cooling plate" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.3.action" "Read the cooling plate" "read cooling plate" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.3.east" "Head east toward Dough Ramp" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.3.north" "Head north toward Flue Fork" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-FLUE-FORK>
        <CHOICE "pw.3.4.inspect" "Look closely at the bronze valve" "examine bronze valve" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.4.action" "Turn the bronze valve" "turn bronze valve" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.4.south" "Head south toward Loaf Laboratory" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.4.north" "Head north toward Butter Shelter" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-BUTTER-SHELTER>
        <CHOICE "pw.3.5.inspect" "Look closely at the linen curtain" "examine linen curtain" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.5.action" "Pull the linen curtain" "pull linen curtain" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.5.south" "Head south toward Flue Fork" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.5.east" "Head east toward Steam Balance" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-STEAM-BALANCE>
        <CHOICE "pw.3.6.inspect" "Look closely at the glass bob" "examine glass bob" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.6.action" "Turn the glass bob" "turn glass bob" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.6.west" "Head west toward Butter Shelter" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.6.east" "Head east toward Crumb Chute" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.6.north" "Head north toward Kettle Listening Stop" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.6.south" "Head south toward Cinder Vestibule" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-CRUMB-CHUTE>
        <CHOICE "pw.3.7.inspect" "Look closely at the wire sieve" "examine wire sieve" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.7.action" "Move the wire sieve" "move wire sieve" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.7.west" "Head west toward Steam Balance" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.7.south" "Head south toward Proofing Gallery" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-PROOFING-GALLERY>
        <CHOICE "pw.3.8.inspect" "Look closely at the rubber gasket" "examine rubber gasket" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.8.action" "Push the rubber gasket" "push rubber gasket" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.8.north" "Head north toward Crumb Chute" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.8.south" "Head south toward Kneading Ledge" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-KNEADING-LEDGE>
        <CHOICE "pw.3.9.inspect" "Look closely at the notched paddle" "examine notched paddle" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.9.action" "Rub the notched paddle" "rub notched paddle" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.9.north" "Head north toward Proofing Gallery" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.9.east" "Head east toward Silver Coil" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.9.west" "Head west toward Cinder Vestibule" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SILVER-COIL>
        <CHOICE "pw.3.10.inspect" "Look closely at the silver coil" "examine silver coil" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.10.action" "Listen to the silver coil" "listen to silver coil" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.10.west" "Head west toward Kneading Ledge" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.10.north" "Head north toward Test Oven" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-TEST-OVEN>
        <CHOICE "pw.3.11.inspect" "Look closely at the striped oven door" "examine striped oven door" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.11.action" "Open the striped oven door" "open striped oven door" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.11.south" "Head south toward Silver Coil" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.11.nw" "Head northwest toward Kettle Listening Stop" "nw" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-KETTLE-LISTENING-STOP>
        <CHOICE "pw.3.12.inspect" "Look closely at the wooden cup" "examine wooden cup" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.12.action" "Lift the wooden cup" "lift wooden cup" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.12.se" "Head southeast toward Test Oven" "se" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.12.south" "Head south toward Steam Balance" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-INTAKE-RAIL>
        <CHOICE "pw.4.1.inspect" "Look closely at the folded intake form" "examine folded intake form" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.1.action" "Read the folded intake form" "read folded intake form" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.1.east" "Head east toward Unmailed Tray" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.1.nw" "Head northwest toward Quiet Index" "nw" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.1.south" "Head south toward Footnote Press" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.1.sw" "Head southwest toward Proof Bench" "sw" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.1.down" "Head down toward Folded Yesterday Archive" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-UNMAILED-TRAY>
        <CHOICE "pw.4.2.inspect" "Look closely at the unmailed tray" "examine unmailed tray" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.2.action" "Search the unmailed tray" "search unmailed tray" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.2.west" "Head west toward Intake Rail" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.2.north" "Head north toward Carbon Stair" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-CARBON-STAIR>
        <CHOICE "pw.4.3.inspect" "Look closely at the wax carbon sheet" "examine wax carbon sheet" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.3.action" "Rub the wax carbon sheet" "rub wax carbon sheet" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.3.south" "Head south toward Unmailed Tray" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.3.east" "Head east toward Watermark Well" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-WATERMARK-WELL>
        <CHOICE "pw.4.4.inspect" "Look closely at the frosted viewing pane" "examine frosted viewing pane" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.4.action" "Turn the frosted viewing pane" "turn frosted viewing pane" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.4.west" "Head west toward Carbon Stair" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.4.up" "Head up toward Weight Shelf" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-WEIGHT-SHELF>
        <CHOICE "pw.4.5.inspect" "Look closely at the clay paperweight" "examine clay paperweight" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.5.action" "Lift the clay paperweight" "lift clay paperweight" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.5.down" "Head down toward Watermark Well" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.5.west" "Head west toward Typeset Cage" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-TYPESET-CAGE>
        <CHOICE "pw.4.6.inspect" "Look closely at the crooked letter" "examine crooked letter" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.6.action" "Press the crooked letter" "press crooked letter" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.6.east" "Head east toward Weight Shelf" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.6.west" "Head west toward Unissued Shelf" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-UNISSUED-SHELF>
        <CHOICE "pw.4.7.inspect" "Look closely at the blank spine" "examine blank spine" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.7.action" "Open the blank spine" "open blank spine" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.7.east" "Head east toward Typeset Cage" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.7.down" "Head down toward Quiet Index" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-QUIET-INDEX>
        <CHOICE "pw.4.8.inspect" "Look closely at the fringe index card" "examine fringe index card" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.8.action" "Read the fringe index card" "read fringe index card" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.8.up" "Head up toward Unissued Shelf" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.8.south" "Head south toward High Witness Shelf" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.8.se" "Head southeast toward Intake Rail" "se" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-HIGH-WITNESS-SHELF>
        <CHOICE "pw.4.9.inspect" "Look closely at the wool bookmark" "examine wool bookmark" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.9.action" "Pull the wool bookmark" "pull wool bookmark" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.9.north" "Head north toward Quiet Index" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.9.west" "Head west toward Footnote Press" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-FOOTNOTE-PRESS>
        <CHOICE "pw.4.10.inspect" "Look closely at the ink roller" "examine ink roller" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.10.action" "Turn the ink roller" "turn ink roller" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.10.east" "Head east toward High Witness Shelf" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.10.up" "Head up toward Correction Slot" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.10.north" "Head north toward Intake Rail" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-CORRECTION-SLOT>
        <CHOICE "pw.4.11.inspect" "Look closely at the brass catch" "examine brass catch" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.11.action" "Pull the brass catch" "pull brass catch" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.11.down" "Head down toward Footnote Press" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.11.west" "Head west toward Proof Bench" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-PROOF-BENCH>
        <CHOICE "pw.4.12.inspect" "Look closely at the damp broadsheet" "examine damp broadsheet" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.12.action" "Read the damp broadsheet" "read damp broadsheet" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.12.east" "Head east toward Correction Slot" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.12.ne" "Head northeast toward Intake Rail" "ne" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-HUSH-WALK>
        <CHOICE "pw.5.1.inspect" "Look closely at the wool line" "examine wool line" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.1.action" "Touch the wool line" "touch wool line" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.1.south" "Head south toward Sleeping Rail" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.1.north" "Head north toward Shelter Kitchenette" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.1.east" "Head east toward Caesura Arch" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.1.west" "Head west toward West Blanket Stop" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.1.down" "Head down toward Cloud Hollow" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SLEEPING-RAIL>
        <CHOICE "pw.5.2.inspect" "Look closely at the shallow hush cup" "examine shallow hush cup" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.2.action" "Listen to the shallow hush cup" "listen to shallow hush cup" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.2.north" "Head north toward Hush Walk" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.2.east" "Head east toward Cot Alcove" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-COT-ALCOVE>
        <CHOICE "pw.5.3.inspect" "Look closely at the quilt tally" "examine quilt tally" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.3.action" "Read the quilt tally" "read quilt tally" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.3.west" "Head west toward Sleeping Rail" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.3.up" "Head up toward Paper Weather Theater" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-PAPER-WEATHER-THEATER>
        <CHOICE "pw.5.4.inspect" "Look closely at the miniature drum" "examine miniature drum" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.4.action" "Knock on the miniature drum" "knock on miniature drum" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.4.down" "Head down toward Cot Alcove" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.4.west" "Head west toward Shade Frame" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SHADE-FRAME>
        <CHOICE "pw.5.5.inspect" "Look closely at the quiet canopy" "examine quiet canopy" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.5.action" "Pull the quiet canopy" "pull quiet canopy" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.5.east" "Head east toward Paper Weather Theater" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.5.north" "Head north toward Soft Knock Stop" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SOFT-KNOCK-STOP>
        <CHOICE "pw.5.6.inspect" "Look closely at the cork knocker" "examine cork knocker" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.6.action" "Knock on the cork knocker" "knock on cork knocker" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.6.south" "Head south toward Shade Frame" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.6.east" "Head east toward Rain Mantel" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-RAIN-MANTEL>
        <CHOICE "pw.5.7.inspect" "Look closely at the dry mirror" "examine dry mirror" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.7.action" "Rub the dry mirror" "rub dry mirror" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.7.west" "Head west toward Soft Knock Stop" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.7.down" "Head down toward Caesura Arch" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-CAESURA-ARCH>
        <CHOICE "pw.5.8.inspect" "Look closely at the chalk mark" "examine chalk mark" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.8.action" "Rub the chalk mark" "rub chalk mark" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.8.up" "Head up toward Rain Mantel" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.8.north" "Head north toward Pairing Place" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.8.west" "Head west toward Hush Walk" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-PAIRING-PLACE>
        <CHOICE "pw.5.9.inspect" "Look closely at the oak slider" "examine oak slider" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.9.action" "Push the oak slider" "push oak slider" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.9.south" "Head south toward Caesura Arch" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.9.west" "Head west toward Shelter Kitchenette" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SHELTER-KITCHENETTE>
        <CHOICE "pw.5.10.inspect" "Look closely at the chipped teapot" "examine chipped teapot" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.10.action" "Smell the chipped teapot" "smell chipped teapot" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.10.east" "Head east toward Pairing Place" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.10.west" "Head west toward Consent Board" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.10.south" "Head south toward Hush Walk" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-CONSENT-BOARD>
        <CHOICE "pw.5.11.inspect" "Look closely at the green name peg" "examine green name peg" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.11.action" "Turn the green name peg" "turn green name peg" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.11.east" "Head east toward Shelter Kitchenette" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.11.south" "Head south toward West Blanket Stop" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-WEST-BLANKET-STOP>
        <CHOICE "pw.5.12.inspect" "Look closely at the patched blanket" "examine patched blanket" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.12.action" "Touch the patched blanket" "touch patched blanket" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.12.north" "Head north toward Consent Board" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.12.east" "Head east toward Hush Walk" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>>

<ROUTINE SUGGEST-ACTIONS () <PW-ROUNDS-CHOICES>>

;"Book state."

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
 <TELL "You stay where you are." CR> <RTRUE>>

<ROUTINE PW-RINSE-LANDING-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "A striped rinse mat lies across a crack in the bricks.">
        <COND (<IN? ,PW-CORNER-TILE ,PW-RINSE-MAT> <TELL " The mat’s corner is pinned flat by the tile.">)
              (T <TELL " Its loose corner rolls up like a dog's ear.">)>
        <TELL " The stair leads up to the laundry; the dry rail runs west to Sleeve Walk, and the receiving tray is north." CR>
        <COND (,PW-RINSE-IN-TRANSIT <TELL "The wet line is travelling down the crack." CR>)
              (,PW-RINSE-ARRIVED <TELL "Only the outside tassels are wet now." CR>)>)>>

<ROUTINE PW-SPAN-WALK-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "Old lines hang low enough to brush your ears here. A sloping sleeve wire has been strung beneath them, dipping north toward the tray. The rinse landing is east." CR>)>>

<ROUTINE PW-RINSE-TRAY-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "A shallow rinse tray sits beneath the wire. A stitched linen tag lies in its bottom; each raised letter catches a little light. The dry walk is west. South, you can see the edges of the striped mat." CR>
        <COND (,PW-RINSE-ARRIVED <TELL "The tag is dark with water now." CR>)>)>>

<ROUTINE I-PW-RINSE-BEAD ()
 <DISABLE <INT I-PW-RINSE-BEAD>>
 <SETG PW-RINSE-IN-TRANSIT <>>
 <SETG PW-RINSE-ARRIVED T>
 <COND (<EQUAL? ,HERE ,PW-RINSE-TRAY>
        <TELL CR "Tap! The rinse lands in " THE ,PW-SECOND-TRAY ". Wet letters come up on the linen tag." CR> <RTRUE>)
       (<EQUAL? ,HERE ,PW-SPAN-WALK>
        <TELL CR "The sleeve wire gives a tiny note as the last bead lets go." CR> <RTRUE>)>
 <RFALSE>>

<ROUTINE PW-RINSE-MAT-F ()
 <COND (<EQUAL? ,PRSI ,PW-RINSE-MAT>
        <COND (<VERB? PUT-UNDER>
               <COND (<EQUAL? ,PRSO ,PW-CORNER-TILE>
                      <MOVE ,PW-CORNER-TILE ,PW-MAT-UNDERSIDE>
                      <FSET ,PW-CORNER-TILE ,INVISIBLE>
                      <TELL "You slip the tile beneath the loose corner. Something hard under the mat is not the same as a weight on it." CR>)
                     (T <TELL "Anything softer would stay wet down there. You keep it." CR>)>
               <RTRUE>)
              (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSO ,PW-CORNER-TILE> <HELD? ,PW-CORNER-TILE>>
               <MOVE ,PW-CORNER-TILE ,PW-RINSE-MAT>
               <TELL "You seat the tile's notch over the hem. The curled corner lies flat." CR>
               <RTRUE>)>
        <RFALSE>)
       (<VERB? EXAMINE>
        <THIS-IS-IT ,PW-RINSE-MAT>
        <TELL "It is a working doormat. The stripes are stitched valleys, taking squeezed water into a copper groove.">
        <COND (<IN? ,PW-CORNER-TILE ,PW-RINSE-MAT> <TELL " The notched tile holds the loose corner flat.">)
              (T <TELL " One corner curls out of the groove. Its underside gives a hard click when you press it.">)>
        <CRLF> <RTRUE>)
       (<VERB? LOOK-ON>
        <COND (<IN? ,PW-CORNER-TILE ,PW-RINSE-MAT>
               <TELL CTHE ,PW-CORNER-TILE " holds down the corner" ,PERIOD> <RTRUE>)>
        <RFALSE>)
       (<VERB? LOOK-UNDER SEARCH>
        <COND (<FIRST? ,PW-RINSE-MAT>
               <TELL "The mat is carrying something. Lift the load off the top first if you want to see the whole underside." CR>)
              (<IN? ,PW-CORNER-TILE ,PW-MAT-UNDERSIDE>
               <FCLEAR ,PW-CORNER-TILE ,INVISIBLE>
               <MOVE ,PW-CORNER-TILE ,HERE>
               <THIS-IS-IT ,PW-CORNER-TILE>
               <TELL "You turn up a corner. A notched tile falls out; it has left a pale square in the wet wool. Underneath, a copper groove leads off toward the tray." CR>)
              (T <TELL "The underside is ribbed, with one pale square where a hard thing lay." CR>)>
        <RTRUE>)
       (<VERB? CROSS PW-STAND-ON>
        <COND (,PW-RINSE-IN-TRANSIT
               <TELL "The water is already on its way. It makes no difference how many times you tread here." CR>)
              (,PW-RINSE-ARRIVED
               <TELL "The drained wool gives a dry little squeak." CR>)
              (<NOT <IN? ,PW-CORNER-TILE ,PW-RINSE-MAT>>
               <TELL "The loose corner rolls toward your foot. You step back. The hem has a notch, as if a weight belongs there." CR>)
              (<VERB? PW-STAND-ON>
               <TELL "One stripe darkens under your foot. The water has nowhere to go unless you tread across the whole mat, not just the edge." CR>)
              (T
               <SETG PW-RINSE-IN-TRANSIT T>
               <ENABLE <QUEUE I-PW-RINSE-BEAD 4>>
               <TELL "You walk across " THE ,PW-RINSE-MAT ". Each stripe hollows in turn, sending a bead down the groove toward the second-rinse tray." CR>)>
        <RTRUE>)
       (<VERB? TAKE> <TELL "The other end is stitched to the stair, where wet feet would otherwise slide." CR> <RTRUE>)>>

<ROUTINE PW-CORNER-TILE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "There is a notch in one edge to catch a thick seam without pinching the wool. On the mat, a tile this size would keep the corner from curling." CR> <RTRUE>)
       (<VERB? RUB> <TELL "The middle is cold, but the edge still holds a little laundry warmth." CR> <RTRUE>)>>

<ROUTINE PW-SLEEVE-WIRE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The rinse climbs onto the wire from the brick groove, then runs north and lets go at the last bend." CR> <RTRUE>)
       (<VERB? RUB LISTEN>
        <COND (,PW-RINSE-IN-TRANSIT <TELL "A thin trembling travels along the wire. The water is close." CR>)
              (T <TELL "The wire is quiet. A single drop would be enough to make it ring." CR>)>
        <RTRUE>)>>

<ROUTINE PW-SECOND-TRAY-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (,PW-RINSE-ARRIVED <TELL "A clear bead has spread along the stitching on the tag, darkening the letters from the bottom up." CR>)
              (T <TELL "The tray is dry. Its wide lip gives water room to spread without flooding the cloth." CR>)>
        <RTRUE>)
       (<VERB? LISTEN> <TELL "You put your ear to the cold tin. Every now and then you hear the laundry pegs click overhead." CR> <RTRUE>)>>

<ROUTINE PW-LINEN-TAG-F ()
 <COND (<VERB? EXAMINE READ>
        <COND (,PW-RINSE-ARRIVED
               <TELL "All the words are dark now: FIRST WATER FOR THE CLOTH. SECOND WATER FOR THE ROOTS. Someone has embroidered a little arrow from ROOTS to the rain garden. The laundry did not always throw all its water away." CR>)
              (T <TELL "In dry thread you can only read FIRST WATER and an arrow. The rest is sewn white on white." CR>)>
        <RTRUE>)
       (<VERB? RUB> <TELL "You can feel two rows of short stitches under a fingertip." CR> <RTRUE>)>>

;"The departing carriage is absent at both stops until it docks."
<GLOBAL PW-SHADE-DESTINATION <>>
<GLOBAL PW-SHADE-EAST T>
<GLOBAL PW-SHADE-OVER-CENTER <>>

<ROUTINE PW-SHADE-BOARD ()
 <COND (<IN? ,PW-SHADE-BODY ,HERE> <RETURN ,PW-SHADE-CABIN>)
       (,PW-SHADE-DESTINATION <TELL "The line is shivering. The shade is still between stops." CR> <RFALSE>)
       (T <TELL "The shade is not here. Follow the boards on foot; the line goes to " THE <LOC ,PW-SHADE-BODY> ,PERIOD> <RFALSE>)>>

<ROUTINE PW-SHADE-EXIT ()
 <COND (,PW-SHADE-DESTINATION
        <TELL "There is only air below your feet. Wait for the wheels to stop before stepping out." CR> <RFALSE>)
       (T <RETURN <LOC ,PW-SHADE-BODY>>)>>

<ROUTINE PW-SHADE-DOCK (ROOM)
 <MOVE ,PW-SHADE-BODY .ROOM>
 <SETG PW-SHADE-DESTINATION <>>
 <SETG PW-SHADE-OVER-CENTER <>>
 <COND (<EQUAL? .ROOM ,PW-HALFWAY-BRACKET>
        <COND (<EQUAL? ,HERE ,PW-SHADE-CABIN ,PW-HALFWAY-BRACKET>
               <TELL CR "The felt jaws take the wheels with a soft fwump. The little halfway platform is alongside." CR> <RTRUE>)>)
       (<EQUAL? .ROOM ,PW-BELL-DOCK>
        <COND (<EQUAL? ,HERE ,PW-SHADE-CABIN ,PW-BELL-DOCK>
               <TELL CR "Tinng. The forward wheel kisses the bell, and the shade comes to rest beside the east boards." CR> <RTRUE>)>)
       (<EQUAL? ,HERE ,PW-SHADE-CABIN ,PW-SPOOL-DOCK>
        <TELL CR "The wooden spool knocks once and the boards of the west dock slide under your feet." CR> <RTRUE>)>
 <RFALSE>>

<ROUTINE I-PW-SHADE-CENTER ()
 <DISABLE <INT I-PW-SHADE-CENTER>>
 <COND (<NOT <FSET? ,PW-CANVAS-SAIL ,OPENBIT>> <RETURN <PW-SHADE-DOCK ,PW-HALFWAY-BRACKET>>)>
 <SETG PW-SHADE-OVER-CENTER T>
 <ENABLE <QUEUE I-PW-SHADE-ARRIVAL 4>>
 <COND (<EQUAL? ,HERE ,PW-SHADE-CABIN>
        <TELL CR "The shade rocks once over the middle bracket. The chimney pots slip by in a row below you." CR>
        <COND (,PW-SHADE-EAST
               <TELL "“If you drop a button, call out,” comes Tansy’s voice from below. “I don’t sew the roofs on after supper.”" CR>)
              (T <TELL "From below, Tansy calls, “If there’s a magpie on the rail, it has to buy a ticket like everyone else.”" CR>)>
        <RTRUE>)
       (<EQUAL? ,HERE ,PW-SHADOW-WALK>
        <TELL CR "A bar of shadow slides across the pale tiles and leaves them in the sun again." CR> <RTRUE>)
       (<EQUAL? ,HERE ,PW-STITCH-ROOM>
        <TELL CR "The thread trembles as the shade passes overhead. Tansy puts two fingers on her needle so it won’t roll off." CR> <RTRUE>)>
 <RFALSE>>

<ROUTINE I-PW-SHADE-ARRIVAL ()
 <DISABLE <INT I-PW-SHADE-ARRIVAL>>
 <PW-SHADE-DOCK ,PW-SHADE-DESTINATION>>

<ROUTINE PW-SHADE-CABIN-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <TELL "A shallow bench runs under a stretched canopy; the wood feels warm through your coat. The gray launch cord hangs beside a reversible canvas sail. A seat slit looks straight down.">
        <COND (,PW-SHADE-DESTINATION
               <TELL " The ropes are humming. There is no way out until the wheels stop.">)
              (T <TELL " The shade rests at " D <LOC ,PW-SHADE-BODY> ". You can step out onto the platform.">)>
        <CRLF>)>>

<ROUTINE PW-SHADE-DESC (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<IN? ,PW-SHADE-BODY ,PW-HALFWAY-BRACKET>
               <TELL "The shade carriage leans into the felt jaws. Its bench is level with the little platform." CR>)
              (<IN? ,PW-SHADE-BODY ,PW-BELL-DOCK>
               <TELL "The shade carriage stands alongside the bell, one wheel close enough to cover the bright spot on its rim." CR>)
              (T <TELL "The shade carriage is flush with the dock, with its bench within stepping distance." CR>)>
        <RTRUE>)>>

<ROUTINE PW-SHADE-BODY-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The wheeled roof shades a bench deep enough for a tired child. The near edge is pulled flush with the boards so you can board without jumping." CR> <RTRUE>)
       (<VERB? BOARD THROUGH>
        <GOTO ,PW-SHADE-CABIN> <RTRUE>)
       (<VERB? TAKE> <TELL "The wheels hold it to the overhead rail, even when it moves." CR> <RTRUE>)>>

<ROUTINE PW-HEM-FLAG-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "The gray flag flicks as if it were about to tear in two. Its two loose tails actually point in different directions: one over the dock, the other under the roof hem." CR> <RTRUE>)
       (<VERB? RUB TOUCH>
        <TELL "One tail is colder. The lower air is coming from the shade under the roof, not from the sunny tiles." CR> <RTRUE>)>>

<ROUTINE PW-BRAKE-SPOOL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The line turns once round the spool before doubling back over the roof. It is not a winch: its wide rim keeps the wire from jumping off at the end." CR> <RTRUE>)
       (<VERB? RUB>
        <TELL "The broadest groove is polished like a banister. The two winding grooves are dry and rough." CR> <RTRUE>)
       (<VERB? SPIN TURN>
        <TELL "The dock holds the spool steady. Only the moving carriage can tug enough wire to turn it." CR> <RTRUE>)>>

<ROUTINE PW-TANSY-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Tansy counts the holes with her thumb, never with the needle. The wind pulled the sail out of one child’s hands before she stitched the thick red line across it." CR> <RTRUE>)
       (<VERB? TELL>
        <COND (,PW-LINING-PENDING
               <TELL "Tansy shakes her head without looking up from the needle. “Don't shut the loft to keep it warm. Wet cloth needs a way out for the damp.”" CR>)
              (,PW-LINING-DRY
               <TELL "Tansy bites through a short thread. “The cloth dried without pulling. Good. I won't have to make the sail smaller to fit it.”" CR>)
              (,PW-LINING-STICKY
               <TELL "Tansy shakes out the paper pattern. “Two wet folds are still stuck. The sail will hold its shape if you give the air somewhere to go, not if you pull harder.”" CR>)
              (,PW-SHADE-DESTINATION
               <TELL "Tansy tips her head toward the line without lifting her needle. “Hear that? If you can hear the wire, the seat is still moving.”" CR>)
              (<IN? ,PW-SHADE-BODY ,PW-HALFWAY-BRACKET>
               <TELL "“The halfway stop is for changing your mind,” says Tansy. She pulls a stitch tight. “Not everyone wants to go all the way across just because the wind does.”" CR>)
              (T <TELL "“I made the sail turn over,” says Tansy. She tests the thread between two fingers. “You get to choose which wind to listen to.”" CR>)>
        <RTRUE>)
       (<VERB? LISTEN> <TELL "Her thimble ticks against the bench three times. The fourth sound is the thread coming through." CR> <RTRUE>)>>

<ROUTINE PW-PATTERN-CUSHION-F ()
 <COND (<VERB? EXAMINE READ> <TELL "The red stitch marks the halfway stop. A stripe of gray thread runs beyond it to each dock. There is a gap where someone had to stop midway and pull the sail shut." CR> <RTRUE>)
       (<VERB? RUB TOUCH> <TELL "You can follow the stitches without looking. The red stop is the only knot thick enough to feel through a mitten." CR> <RTRUE>)>>

<ROUTINE PW-SHADOW-RAIL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Notches on the top rail line up with the stops above. Higher up the line dips at the felt jaws. Walking along the boards is the slow way, but it takes no wind at all." CR> <RTRUE>)
       (<VERB? LISTEN>
        <COND (,PW-SHADE-DESTINATION <TELL "The hanging wire is a little louder than the wind." CR>)
              (T <TELL "Nothing moves overhead. Behind the tiles you can hear someone tapping a thimble." CR>)>
        <RTRUE>)>>

<ROUTINE PW-DOCK-BELL-F ()
 <COND (<VERB? EXAMINE> <TELL "There is no clapper. The passing wheel leaves a shiny spot high on the left lip where it gives the bell one tap." CR> <RTRUE>)
       (<VERB? RING PUSH> <TELL "You give the bell one push. It just swings. A wheel coming along the track would hit that polished place." CR> <RTRUE>)
       (<VERB? LISTEN> <TELL "A noise from the town goes in at the wide end and comes out sounding smaller." CR> <RTRUE>)>>

<ROUTINE PW-FELT-JAWS-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Felt slows the wheels without denting them. A full sail has enough pull to carry the shade past; a folded sail lets the wheels settle into the dip." CR> <RTRUE>)
       (<VERB? RUB TOUCH>
        <COND (<IN? ,PW-SHADE-BODY ,PW-HALFWAY-BRACKET>
               <TELL "The felt is warm where it touched the wheels." CR>)
              (T <TELL "The felt springs back under your thumb. The jaws are empty." CR>)>
        <RTRUE>)>>

<ROUTINE PW-CANVAS-SAIL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The two faces take the two different drafts along the roof. The red seam points ">
        <COND (,PW-SHADE-EAST <TELL "east, toward Bell Dock.">) (T <TELL "west, toward Spool Dock.">)>
        <COND (<FSET? ,PW-CANVAS-SAIL ,OPENBIT> <TELL " The canvas is spread.">)
              (T <TELL " The canvas is folded to shed the wind.">)>
        <CRLF> <RTRUE>)
       (<VERB? SPIN TURN>
        <COND (,PW-SHADE-DESTINATION <TELL "The sail is pulling against the rail. You can fold it, but you can’t turn it while the wheels are moving." CR>)
              (T <SETG PW-SHADE-EAST <NOT ,PW-SHADE-EAST>>
                 <TELL "You turn the canvas end for end. The red seam points ">
                 <COND (,PW-SHADE-EAST <TELL "east now." CR>) (T <TELL "west now." CR>)>)>
        <RTRUE>)
       (<VERB? OPEN>
        <COND (<FSET? ,PW-CANVAS-SAIL ,OPENBIT> <TELL "The sail is already spread." CR>)
              (T <FSET ,PW-CANVAS-SAIL ,OPENBIT> <TELL "The canvas opens with a sound like a bedsheet shaken out." CR>)>
        <RTRUE>)
       (<VERB? CLOSE>
        <COND (<NOT <FSET? ,PW-CANVAS-SAIL ,OPENBIT>> <TELL "The sail is already folded." CR>)
              (T <FCLEAR ,PW-CANVAS-SAIL ,OPENBIT>
                 <TELL "You fold the canvas. The draft slides off it.">
                 <COND (,PW-SHADE-OVER-CENTER <TELL " The halfway bracket is already behind you.">)>
                 <CRLF>)>
        <RTRUE>)>>

<ROUTINE PW-SHADE-START ()
 <COND (,PW-SHADE-DESTINATION <TELL "The brake is already off. The wheels are moving." CR>)
       (<NOT <FSET? ,PW-CANVAS-SAIL ,OPENBIT>> <TELL "The wheels loosen but do not budge. The folded canvas lets both drafts go past." CR>)
       (<OR <AND ,PW-SHADE-EAST <IN? ,PW-SHADE-BODY ,PW-BELL-DOCK>>
            <AND <NOT ,PW-SHADE-EAST> <IN? ,PW-SHADE-BODY ,PW-SPOOL-DOCK>>>
        <TELL "The shade presses against its end stop. The sail is facing out, not along the line." CR>)
       (T <COND (,PW-SHADE-EAST <SETG PW-SHADE-DESTINATION ,PW-BELL-DOCK>)
                (T <SETG PW-SHADE-DESTINATION ,PW-SPOOL-DOCK>)>
          <REMOVE ,PW-SHADE-BODY>
          <COND (<EQUAL? ,HERE ,PW-SHADE-CABIN>
                 <TELL "The brake lifts. The sail swells, the line hums, and the dock slides away." CR>)
                (T <TELL "The peg lifts the empty shade’s brake. The seat leaves without you, with a dimple in its canvas." CR>)>
          <ENABLE <QUEUE I-PW-SHADE-CENTER 4>>)>
 <RTRUE>>

<ROUTINE PW-SHADE-RELEASE-F ()
 <COND (<VERB? EXAMINE> <TELL "A tug frees the shade’s brake. The cord cannot supply wind, only let the wheels move when there’s wind to take them." CR> <RTRUE>)
       (<VERB? MOVE PUSH> <PW-SHADE-START>)>>

<ROUTINE PW-BRAKE-PEG-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The peg frees the carriage brake from the dock. Someone drew a hand beside it, not a rider: you can send the shade across empty." CR> <RTRUE>)
       (<VERB? MOVE PUSH>
        <COND (<IN? ,PW-SHADE-BODY ,PW-SPOOL-DOCK> <PW-SHADE-START>)
              (T <TELL "The peg rises uselessly. It cannot free a brake that is not in reach." CR> <RTRUE>)>)>>

<ROUTINE PW-SEAT-SLIT-F ()
 <COND (<VERB? EXAMINE LOOK-THROUGH LOOK-INSIDE>
        <COND (,PW-SHADE-OVER-CENTER <TELL "Beyond the felt stop, the roof runs in narrow stripes beneath you." CR>)
              (,PW-SHADE-DESTINATION <TELL "You can see the felt jaws coming nearer between the strips in the seat." CR>)
              (T <TELL "The edge of " D <LOC ,PW-SHADE-BODY> " sits still beneath the slit." CR>)>
        <RTRUE>)>>

;"A spoken observation can be missed; the devices need no introduction."
<GLOBAL PW-NERI-CUE-STAGED <>>
<GLOBAL PW-NERI-SAW-THIMBLE <>>

<ROUTINE I-PW-NERI-CUE ()
 <DISABLE <INT I-PW-NERI-CUE>>
 <COND (<NOT <IN? ,PW-NERI ,PW-GLOVE-BENCH>> <RFALSE>)
       (<IN? ,PW-WORK-THIMBLE ,PW-CHIMNEY-WIRE>
        <COND (<EQUAL? ,HERE ,PW-LISTEN-POCKET ,PW-GLOVE-BENCH>
               <TELL CR "“That's better,” says Neri, quietly enough not to spoil it." CR> <RTRUE>)>
        <RFALSE>)
       (<EQUAL? ,HERE ,PW-LISTEN-POCKET ,PW-GLOVE-BENCH>
        <TELL CR "Neri pulls her thread short. “It's not supposed to shout. Somebody took the little blue thing out of its notch.”" CR> <RTRUE>)
       (<EQUAL? ,HERE ,PW-THUMB-LADDER>
        <TELL CR "“If you're coming back,” Neri calls from the bench, “bring your ears. If you find a little blue cup with a nick in it, bring that too.”" CR> <RTRUE>)>
 <RFALSE>>

<ROUTINE PW-NERI-F ()
 <COND (<AND <VERB? SHOW GIVE> <EQUAL? ,PRSI ,PW-NERI>>
        <COND (<NOT <EQUAL? ,PRSO ,PW-WORK-THIMBLE>>
               <TELL "Neri looks over her glasses. “That's yours. Mine's blue, and the rim has a notch I filed too far.”" CR>)
              (<NOT <HELD? ,PRSO>>
               <TELL "“Bring it here where I can see the rim.”" CR>)
              (<VERB? SHOW>
               <SETG PW-NERI-SAW-THIMBLE T>
               <TELL "Neri turns your hand toward the light without taking the thimble. “I filed straight through the rim. That gap will leave enough room for a whisper on our chimney wire.”" CR>)
              (T
               <SETG PW-NERI-SAW-THIMBLE T>
               <MOVE ,PW-WORK-THIMBLE ,PW-THUMB-CUP>
               <TELL "Neri rolls the thimble into her thumb cup and sets it on the edge of the bench. “I missed that. But it isn't earning its keep in here. Take it back if you want to hear what the chimney has to say.”" CR>)>
        <RTRUE>)
       (<VERB? TELL>
        <COND (<IN? ,PW-WORK-THIMBLE ,PW-CHIMNEY-WIRE>
               <TELL "Neri smiles without looking up. “That's a good size for a whisper. Anything bigger wakes people who didn't ask to hear it.”" CR>)
              (,PW-NERI-SAW-THIMBLE
               <TELL "“Notch toward the wall,” says Neri. She holds a seam open with one thumb. “Nothing should close all the way if someone might need to speak through it.”" CR>)
              (T <TELL "“Some ask for a minute's quiet,” says Neri. She shakes a loose stitch straight. “That's not the same as shutting everyone up.”" CR>)>
        <RTRUE>)
       (<VERB? EXAMINE LISTEN>
        <TELL "Neri supplies gloves with new thumbs, never with new fingers. The fingers, she says, remember the weather they grew around." CR> <RTRUE>)>>

<ROUTINE PW-CROOKED-TUBE-F ()
 <COND (<VERB? EXAMINE>
        <COND (<NOT ,PW-NERI-CUE-STAGED>
               <SETG PW-NERI-CUE-STAGED T>
               <ENABLE <QUEUE I-PW-NERI-CUE 4>>)>
        <TELL "The speaker was made for one small ear. Its mouth points toward the sleepers, not back at the person turning the chimney cap. You can listen to it without speaking." CR> <RTRUE>)
       (<VERB? LISTEN>
        <COND (<IN? ,PW-WORK-THIMBLE ,PW-CHIMNEY-WIRE>
               <TELL "The buzz has settled into one low gap in the wind. From beyond the wool curtain a child asks, “Would you stay till I fall asleep, please?” A chair scrapes closer." CR>)
              (T <TELL "A sharp wire buzz overwhelms the rest. You can hear the shelter, but nothing it is trying to say." CR>)>
        <RTRUE>)>>

<ROUTINE PW-CHIMNEY-WIRE-F ()
 <COND (<AND <EQUAL? ,PRSI ,PW-CHIMNEY-WIRE> <VERB? PUT PUT-ON>>
        <COND (<AND <EQUAL? ,PRSO ,PW-WORK-THIMBLE> <HELD? ,PRSO>>
               <MOVE ,PW-WORK-THIMBLE ,PW-CHIMNEY-WIRE>
               <TELL "The thimble's notch catches both prongs without plugging the tube. You can feel the wire stop rattling through your fingertips." CR>)
              (T <TELL "That would either fall off or close up the whole mouth. The split needs a very small rim with a notch." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE RUB LISTEN>
        <COND (<IN? ,PW-WORK-THIMBLE ,PW-CHIMNEY-WIRE>
               <TELL "The notch straddles the two prongs. It leaves a slit just the width of a child's fingernail." CR>)
              (T <TELL "The two prongs are worn smooth at the end. They should touch something just big enough to keep them from rattling together." CR>)>
        <RTRUE>)>>

<ROUTINE PW-FELT-SEAM-F ()
 <COND (<VERB? EXAMINE>
        <COND (<FSET? ,PW-WORK-THIMBLE ,INVISIBLE>
               <TELL "A small round lump draws the seam out of shape. It would have been invisible if the seam were properly pulled down." CR>)
              (T <TELL "The empty seam has the shape of a thumb in a mitten." CR>)> <RTRUE>)
       (<VERB? SEARCH LOOK-UNDER PULL MOVE>
        <COND (<FSET? ,PW-WORK-THIMBLE ,INVISIBLE>
               <FCLEAR ,PW-WORK-THIMBLE ,INVISIBLE>
               <TELL "The blue thimble rolls out into the light. Someone missed it while mending this very seam." CR>)
              (T <TELL "You turn the seam over; the crease inside is empty." CR>)>
        <RTRUE>)>>

<ROUTINE PW-WORK-THIMBLE-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "The rim is filed in one place. Its blue enamel has worn away above the notch, and a shallow N is scratched inside." CR> <RTRUE>)
       (<VERB? RUB> <TELL "The enamel is cold. The filed place is smooth enough not to catch thread." CR> <RTRUE>)>>

<ROUTINE PW-THUMB-RAIL-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "The marks are on the inside of the rail, where a climbing child can hold with both hands without scraping either thumb." CR> <RTRUE>)
       (<VERB? LISTEN> <TELL "The old ladder complains only when you take your weight off it." CR> <RTRUE>)>>

<ROUTINE PW-THUMB-CUP-F ()
 <COND (<VERB? EXAMINE> <TELL "Neri puts tools here if a child might need to borrow them. The bowl is shallow enough to fish in without looking." CR> <RTRUE>)
       (<VERB? RUB> <TELL "Inside feels like the inside of a glove, bright and worn where hands have searched." CR> <RTRUE>)>>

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
        <TELL "The path to the Kite Loft lies west. It is a long reach over a gap to the line, but the boards lead east around it to the low railing. The shutters are north; shallow steps lead down to the rafters.">
        <COND (<IN? ,PW-BRASS-HOOK ,PW-HOOK-RAILING>
               <TELL " A little brass hook glints on the line, just beyond your hand.">)
              (,PW-KITE-HOOK-IN-GRILLE <TELL " A brass glint is moving behind the far chimney grille.">)>
        <CRLF>)>>

<ROUTINE I-PW-HOOK-SLIPS ()
 <DISABLE <INT I-PW-HOOK-SLIPS>>
 <FSET ,PW-HOOK-GLINT ,INVISIBLE>
 <COND (<NOT <IN? ,PW-BRASS-HOOK ,PW-HOOK-RAILING>> <RFALSE>)>
 <MOVE ,PW-BRASS-HOOK ,PW-TIN-FLUTE>
 <SETG PW-KITE-HOOK-IN-GRILLE T>
 <ENABLE <QUEUE I-PW-HOOK-DROPS 4>>
 <COND (<EQUAL? ,HERE ,PW-KITE-LEDGE ,PW-HOOK-RAILING>
        <TELL CR "The hook uncurls from the low iron post and slides east down the line toward the chimney." CR> <RTRUE>)
       (<EQUAL? ,HERE ,PW-BREAD-TIN-ROOF>
        <TELL CR "Moss catches a shutter before it falls. “There went the hook. Don't put a whole arm after a little thing.”" CR> <RTRUE>)
       (<EQUAL? ,HERE ,PW-TIN-FLUTE>
        <TELL CR "A brass hook comes skittering up the grille. It has dropped too low for the slit." CR> <RTRUE>)>
 <RFALSE>>

<ROUTINE I-PW-HOOK-DROPS ()
 <DISABLE <INT I-PW-HOOK-DROPS>>
 <SETG PW-KITE-HOOK-IN-GRILLE <>>
 <COND (,PW-KITE-BOARD-SET
        <MOVE ,PW-BRASS-HOOK ,PW-LAMP-SLING>
        <COND (<EQUAL? ,HERE ,PW-CATCH-BENCH>
               <TELL CR "The lamp sling jerks once. The brass hook has come through point first, without tearing the cloth." CR> <RTRUE>)>)
       (T
        <MOVE ,PW-BRASS-HOOK ,PW-BARE-RAFTER>
        <COND (<EQUAL? ,HERE ,PW-RAFTER-RUN>
               <TELL CR "Click! The brass hook catches on a nail in the bare rafter." CR> <RTRUE>)>)>
 <RFALSE>>

<ROUTINE PW-BRIDLE-DOWN ()
 <COND (<IN? ,PW-BRASS-HOOK ,PW-ORANGE-BRIDLE> <RETURN ,PW-RAFTER-RUN>)
       (T <TELL "The ladder is folded up out of reach. Keep the orange bridle open first." CR> <RFALSE>)>>

<ROUTINE PW-BRIDLE-UP ()
 <COND (<IN? ,PW-BRASS-HOOK ,PW-ORANGE-BRIDLE> <RETURN ,PW-KITE-LOFT>)
       (T <TELL "The folded ladder does not reach your feet. The shallow steps north are always open." CR> <RFALSE>)>>

<ROUTINE PW-HOOK-GLINT-F ()
 <COND (<VERB? TAKE RUB REACH>
        <TELL "You can see the open end, but the gap is beyond even your fingertips. The low railing east would bring it within reach." CR> <RTRUE>)
       (<VERB? EXAMINE>
        <TELL "It has a fat curve and a narrow end. It isn’t tied to anything. Each twitch of the line nudges it a little farther down." CR> <RTRUE>)>>

<ROUTINE PW-BRASS-HOOK-F ()
 <COND (<VERB? EXAMINE>
        <COND (,PW-KITE-HOOK-IN-GRILLE
               <TELL "It flashes below the narrow slit. There is no room to get at it from this side of the grille." CR>)
              (T <TELL "Both ends are blunt. One end is broad enough to hold two turns of a cord apart, the way the loft's bridle needs." CR>)>
        <RTRUE>)
       (<VERB? RUB>
        <COND (,PW-KITE-HOOK-IN-GRILLE <TELL "The grille is all you can feel from here." CR>)
              (T <TELL "You find a worn place on the inside of the curve. It has pressed against cord, not cloth." CR>)>
        <RTRUE>)
       (<VERB? TAKE>
        <COND (,PW-KITE-HOOK-IN-GRILLE
               <TELL "It is below your hand; you would only push it farther away through the grille." CR> <RTRUE>)
              (<IN? ,PW-BRASS-HOOK ,PW-ORANGE-BRIDLE>
               <MOVE ,PW-BRASS-HOOK ,WINNER>
               <TELL "You unclip the hook. It comes free with a click; the ladder folds under the rack." CR> <RTRUE>)
              (<IN? ,PW-BRASS-HOOK ,PW-HOOK-RAILING>
               <MOVE ,PW-BRASS-HOOK ,WINNER>
               <FSET ,PW-BRASS-HOOK ,TOUCHBIT>
               <FSET ,PW-HOOK-GLINT ,INVISIBLE>
               <DISABLE <INT I-PW-HOOK-SLIPS>>
               <TELL "You get your finger through the broad curve just before the line twitches again." CR> <RTRUE>)>)>>

<ROUTINE PW-SNAG-POST-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "The low side of the post is almost polished away. Something small would come clear of it in the next tug of the line." CR> <RTRUE>)
       (<VERB? KNOCK>
        <TELL "The iron makes a dull note. The line answers farther along, where it meets the chimney." CR> <RTRUE>)>>

<ROUTINE PW-MOSS-F ()
 <COND (<AND <VERB? SHOW> <EQUAL? ,PRSI ,PW-MOSS> <EQUAL? ,PRSO ,PW-BRASS-HOOK>>
        <TELL "Moss tries the hook on a shutter and hands it straight back. “Too stout for that. Your orange loop in the kite loft will mind it less.”" CR> <RTRUE>)
       (<VERB? TELL>
        <COND (,PW-KITE-HOOK-IN-GRILLE
               <TELL "“The grille won't give.” Moss puts a shutter flat with two fingers. “If it doesn't land in the sling, try the bare rafter.”" CR>)
              (<IN? ,PW-BRASS-HOOK ,PW-ORANGE-BRIDLE>
               <TELL "Moss stops balancing shutters for a moment. “That ladder used to take two people. Now a person with one spare hand can climb it.”" CR>)
              (T
               <TELL "“Everything that comes loose goes somewhere.” Moss catches a shutter by its edge. “Listen first. It saves climbing in the wrong direction.”" CR>)>
        <RTRUE>)
       (<VERB? EXAMINE>
        <TELL "A shirt button stands in for one of Moss’s buckles. Nothing up here seems to keep its first job for long." CR> <RTRUE>)>>

<ROUTINE PW-DRYING-SHUTTERS-F ()
 <COND (<VERB? EXAMINE> <TELL "The edges are marked with tiny strokes, one for each time a shutter has been moved to a different window." CR> <RTRUE>)
       (<VERB? LISTEN> <TELL "Tap. Tap-tap. The smallest shutter is the one doing all the interrupting." CR> <RTRUE>)>>

<ROUTINE PW-LEANING-BOARD-F ()
 <COND (<VERB? EXAMINE>
        <COND (,PW-KITE-BOARD-SET <TELL "The board now meets the line like a little slide, pointing down to the lamp sling." CR>)
              (T <TELL "The board is out of the path. A loose thing could go straight through to the bare rafter below the rack." CR>)>
        <RTRUE>)
       (<VERB? PUSH>
        <COND (,PW-KITE-BOARD-SET <TELL "The board is already across the run." CR>)
              (T <SETG PW-KITE-BOARD-SET T> <TELL "You put the board across the run. Anything small coming out of the grille will glance off toward the sling." CR>)>
        <RTRUE>)
       (<VERB? MOVE>
        <COND (,PW-KITE-BOARD-SET <SETG PW-KITE-BOARD-SET <>>
               <TELL "You pull the board back. The open run leads to the rafters again." CR>)
              (T <TELL "The board is already clear of the run." CR>)>
        <RTRUE>)>>

<ROUTINE PW-FLUTE-GRILLE-F ()
 <COND (<VERB? LISTEN EXAMINE>
        <COND (,PW-KITE-HOOK-IN-GRILLE <TELL "A thin rap breaks the sound of the wire. The brass hook is rattling through the grille." CR>)
              (T <TELL "The top slit whistles only when the line is taut. Below it, loose things fall where the chimney pipe ends." CR>)>
        <RTRUE>)>>

<ROUTINE PW-LAMP-SLING-F ()
 <COND (<VERB? SEARCH EXAMINE LOOK-INSIDE>
        <COND (<IN? ,PW-BRASS-HOOK ,PW-LAMP-SLING>
               <TELL "A broad brass curve presses through the folds. You can pick up the hook without putting a hole in the sling." CR> <RTRUE>)
              (<FIRST? ,PW-LAMP-SLING> <RFALSE>)
              (T <TELL "The sling hangs open, empty as a coat waiting for its owner." CR> <RTRUE>)>)>>

<ROUTINE PW-BARE-RAFTER-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-ON>
        <COND (<IN? ,PW-BRASS-HOOK ,PW-BARE-RAFTER>
               <TELL "There is a small brass hook snagged on the hardest part of the rafter. It won’t fall any farther." CR> <RTRUE>)
              (<FIRST? ,PW-BARE-RAFTER> <RFALSE>)
              (T <TELL "A nail bends toward the incoming line, where it can catch things that drop without breaking them." CR> <RTRUE>)>)>>

<ROUTINE PW-RACK-LADDER-F ()
 <COND (<VERB? EXAMINE>
        <COND (<IN? ,PW-BRASS-HOOK ,PW-ORANGE-BRIDLE>
               <TELL "The rope is taut. The rungs reach all the way to the rafters now." CR>)
              (T <TELL "The rungs fold back on themselves like a paper puppet. You’d need both hands to climb them, but someone or something must hold the bridle open." CR>)>
        <RTRUE>)
       (<VERB? CLIMB-FOO CLIMB-UP CLIMB-DOWN>
        <COND (<AND <VERB? CLIMB-UP> <EQUAL? ,HERE ,PW-KITE-LOFT>>
               <TELL "The rungs hang below you, not above you." CR>)
              (<AND <VERB? CLIMB-DOWN> <EQUAL? ,HERE ,PW-RAFTER-RUN>>
               <TELL "Those rungs go up from here. Your feet are already on the rafter." CR>)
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
               <TELL "A gray curve comes out between two pots. Curl follows the side of the new gutter, unable or unwilling to go faster than its own feet." CR>)
              (<EQUAL? ,HERE ,PW-BEAN-SCREEN-ROOM>
               <TELL "Curl eats a little and leaves the rest. You can just see it making for the low side of the garden pots." CR>)>)>>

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
        <TELL CR "A gray bead stops at the saucer's edge. It unfolds one leg at a time. While you keep your feet still, Curl pulls a flake off the husk." CR>)>
 <PW-CURL-HOME>
 <RTRUE>>

<ROUTINE PW-BEAN-SCREEN-ROOM-F (RARG)
 <COND (<EQUAL? .RARG ,M-ENTER> <PW-CURL-OFFER> <RFALSE>)>>

<ROUTINE PW-CURL-DESC (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<IN? ,PW-CURL ,GARDEN>
               <TELL "Curl noses under one of the curlier leaves. It has left a little roof of soil intact on the far side of the new gutter." CR>)
              (<IN? ,PW-CURL ,PW-PAPER-ROOT-DEN>
               <TELL "A pair of feelers pokes out of the paper seam. The rest of Curl is tucked tight under cover." CR>)
              (<IN? ,PW-CURL ,PW-BEAN-SCREEN-ROOM>
               <COND (<IN? ,PW-SEED-HUSK ,PW-FEEDING-SAUCER>
                      <TELL "Curl sets its front feet on the chipped lip of the saucer and slips a shred of husk under its feelers." CR>)
                     (T <TELL "Curl feels its way round the chipped lip of the empty saucer." CR>)>)
              (T <TELL "Curl the pill bug stops between two pale stones, with one hind foot still held off the grit." CR>)>
        <RTRUE>)>>

<ROUTINE PW-CURL-F ()
 <COND (<AND <VERB? GIVE SHOW> <EQUAL? ,PRSI ,PW-CURL>>
        <COND (<EQUAL? ,PRSO ,PW-SEED-HUSK>
               <TELL "Curl's feelers lift, then fold in. It will not take anything from between two fingers. Put the husk down where the cover comes low." CR>)
              (T <TELL "Curl goes still until your hand moves away. It is watching the shadow, not the thing you are holding." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE>
        <COND (<IN? ,PW-CURL ,PW-PAPER-ROOT-DEN>
               <TELL "It is a bead with one pair of feelers showing. The feelers turn toward the entrance; the rest of Curl is still choosing not to come out." CR>)
              (,PW-CURL-CALM
               <TELL "It walks with more feet than you can count at once. Every few steps, it stops to feel the shade in front of it." CR>)
              (T <TELL "Tiny plates fit one over the other. Curl tests the air by lifting the part you'd be tempted to call a nose." CR>)>
        <RTRUE>)
       (<VERB? TAKE RUB PUSH ATTACK KICK>
        <COND (<IN? ,PW-CURL ,PW-PAPER-ROOT-DEN>
               <TELL "There is no safe way to coax a pill bug with your fingers. Curl draws in its last two feelers." CR>)
              (T <MOVE ,PW-CURL ,PW-PAPER-ROOT-DEN>
                 <TELL "Your shadow crosses its back. Curl folds itself into a bead, then scuttles away under the pots to the paper packet roof." CR>)>
        <SETG PW-CURL-CALM <>>
        <SETG PW-CURL-PENDING <>>
        <DISABLE <INT I-PW-CURL-WATCH>>
        <RTRUE>)
       (<VERB? TELL LISTEN>
        <TELL "Curl neither calls nor answers. When you hold completely still you can hear it pick one foot up off the grit." CR> <RTRUE>)>>

<ROUTINE PW-POTTED-BRICKS-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "Someone has left finger-wide gaps between the bricks. The room under the roots stays cool, and the children have somewhere to look without shifting a pot." CR> <RTRUE>)
       (<VERB? PUSH>
        <TELL "A pot might tip if you shifted a brick. You can go around the west side instead." CR> <RTRUE>)>>

<ROUTINE PW-PEBBLE-PATTERNS-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The pebbles aren’t a wall. A gray thing could go between two pale ones without ever being out in the sun." CR> <RTRUE>)
       (<VERB? TOUCH RUB>
        <TELL "The sides you can see are warm. The cracks in between are still cool enough to make the back of your finger cold." CR> <RTRUE>)>>

<ROUTINE PW-SEED-SIEVE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Good seeds have gone down through the holes. What is left is all paper and broken husk." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-INSIDE>
        <COND (<FSET? ,PW-SEED-HUSK ,INVISIBLE>
               <FCLEAR ,PW-SEED-HUSK ,INVISIBLE>
               <TELL "A soft seed husk sits on top of the rubbish. It is spongy, almost rotten, the sort of thing a pill bug would eat before a living leaf." CR>)
              (T <TELL "You find the space where the soft husk lay. The other scraps are as dry as last year's newspaper." CR>)>
        <RTRUE>)>>

<ROUTINE PW-SEED-HUSK-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "One side of the husk is green. It breaks off in flakes instead of snapping; you could leave it for somebody with small enough teeth." CR> <RTRUE>)
       (<VERB? SMELL>
        <TELL "The husk smells like earth turned up by a very small shoe." CR> <RTRUE>)>>

<ROUTINE PW-PAPER-ROOF-F ()
 <COND (<VERB? EXAMINE LOOK-UNDER>
        <TELL "The front is all soft folded paper. No light reaches the back except through a tear the size of a pill bug." CR> <RTRUE>)
       (<VERB? TAKE MOVE>
        <TELL "You leave the paper over the hole. The roof is small; taking it would still make somebody homeless." CR> <RTRUE>)>>

<ROUTINE PW-BEAN-THREAD-F ()
 <COND (<VERB? EXAMINE>
        <COND (,PW-CURL-SHADE <TELL "The screen slants over the saucer. The shadows of the threads fall right across the food." CR>)
              (T <TELL "The screen is folded against the wall. The little saucer is in full light; turn the hinge if you want to shade it." CR>)>
        <RTRUE>)
       (<VERB? SPIN TURN>
        <SETG PW-CURL-SHADE <NOT ,PW-CURL-SHADE>>
        <COND (,PW-CURL-SHADE
               <TELL "You pull the screen low until it lays one stripe of shade across the saucer." CR>
               <PW-CURL-OFFER>)
              (T <TELL "You fold the shade back against the wall. The saucer fills with sunlight again." CR>
                 <COND (<IN? ,PW-CURL ,PW-BEAN-SCREEN-ROOM>
                        <MOVE ,PW-CURL ,PW-PAPER-ROOT-DEN>
                        <SETG PW-CURL-CALM <>>
                        <TELL "Curl abandons its meal and squeezes through the seam of the paper roof." CR>)>)>
        <RTRUE>)>>

<ROUTINE PW-FEEDING-SAUCER-F ()
 <COND (<AND <EQUAL? ,PRSI ,PW-FEEDING-SAUCER> <VERB? PUT PUT-ON>>
        <COND (<AND <EQUAL? ,PRSO ,PW-SEED-HUSK> <HELD? ,PRSO>>
               <MOVE ,PW-SEED-HUSK ,PW-FEEDING-SAUCER>
               <TELL "You put the husk right at the low edge, where it can be reached without climbing the saucer." CR>
               <COND (<NOT ,PW-CURL-SHADE> <TELL "It is still sitting in full sun." CR>)>
               <PW-CURL-OFFER>)
              (T <TELL "That will just fill the little saucer. Nothing could eat from it with that in the way." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE LOOK-ON>
        <COND (<IN? ,PW-SEED-HUSK ,PW-FEEDING-SAUCER>
               <TELL "The husk rests at the saucer's edge. It is softest where it touches the china." CR> <RTRUE>)
              (T <TELL "The shallow side has a chipped rim that makes a very small front step." CR> <RTRUE>)>)>>

<ROUTINE PW-STEPPING-STONE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "One end bridges the soil without knocking it into the gutter. You could cross without putting a foot on any of the roots." CR> <RTRUE>)
       (<VERB? CROSS>
        <TELL "You go across without scattering the loose earth. Under the far end there are enough small spaces for a bug to go the same way." CR> <RTRUE>)>>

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
        <TELL CR "The last of the warm air lets go of the pipe. Cold comes back all at once." CR> <RTRUE>)>
 <RFALSE>>

<ROUTINE I-PW-DOUGH-LIFT ()
 <DISABLE <INT I-PW-DOUGH-LIFT>>
 <SETG PW-DOUGH-PENDING <>>
 <COND (<PW-AIR-FOR-DOUGH?>
        <SETG PW-DOUGH-RISEN T>
        <COND (<EQUAL? ,HERE ,PW-DOUGH-NOOK ,PW-WARM-STEP>
               <TELL CR "The cloth cover lifts a thumb's width. Underneath, the dough has risen without tearing its skin." CR> <RTRUE>)
              (<EQUAL? ,HERE ,KITCHEN>
               <TELL CR "Pip puts his spoon down. “Listen. No flapping. That's a good rise.”" CR> <RTRUE>)>)
       (T <SETG PW-DOUGH-SANK T>
          <COND (<EQUAL? ,HERE ,PW-DOUGH-NOOK ,PW-WARM-STEP>
                 <TELL CR "The cover falls slack on the slate. The dough can be coaxed into another rise when the pipe is warm." CR> <RTRUE>)>)>
 <RFALSE>>

<ROUTINE I-PW-LINING-SETTLES ()
 <DISABLE <INT I-PW-LINING-SETTLES>>
 <SETG PW-LINING-PENDING <>>
 <COND (<PW-AIR-FOR-LINING?>
        <SETG PW-LINING-DRY T>
        <COND (<EQUAL? ,HERE ,PW-CLOTH-LOFT ,PW-SEAM-BRIDGE>
               <TELL CR "A corner of the lining lifts from its own weight and settles back dry. From the stitching room Tansy calls, “Leave it a hand's width, not a mile.”" CR> <RTRUE>)>)
       (T <SETG PW-LINING-STICKY T>
          <COND (<EQUAL? ,HERE ,PW-CLOTH-LOFT ,PW-SEAM-BRIDGE>
                 <TELL CR "Two folds stick together. They will still come apart, but they won't dry unless the warm air has somewhere to go." CR> <RTRUE>)>)>
 <RFALSE>>

<ROUTINE PW-WARM-STEP-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "The old stones retain their bake heat. A low ledge holds the air under your feet; you can see the dough nook to the west and hear the bellows to the east. The cinder stair goes north.">
        <COND (<PW-AIR-FOR-DOUGH?> <TELL " The edge of the step feels warm through your shoes.">)
              (T <TELL " The ledge catches no heat at present.">)>
        <CRLF>)>>

<ROUTINE PW-WARM-STONES-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The stones belong to the old oven. They stay warm after the oven goes quiet, but only the bellows can send that warmth round the corner." CR> <RTRUE>)
       (<VERB? RUB>
        <COND (,PW-AIR-BREATHING <TELL "You can feel the warm air rising between two stones, separate from their baked warmth." CR>)
              (T <TELL "The sides are warm to the touch; the air in between is still." CR>)> <RTRUE>)>>

<ROUTINE PW-WHITE-BELLOWS-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The bellows pushes air over the outside of the oven stones, safely away from fire. It can give one breath before the lining closes again." CR> <RTRUE>)
       (<VERB? MOVE PUSH>
        <COND (,PW-AIR-BREATHING
               <TELL "You try the handle; there's too much pressure to give it another breath yet." CR>)
              (T <SETG PW-AIR-BREATHING T>
                 <ENABLE <QUEUE I-PW-AIR-TAIL 14>>
                 <TELL "The white folds open and squeeze shut. A long warm breath takes the clay line." CR>)>
        <RTRUE>)>>

<ROUTINE PW-PROOFING-SLATE-F ()
 <COND (<VERB? EXAMINE LOOK-ON>
        <COND (,PW-DOUGH-RISEN <TELL "The dough has lifted the cloth without tearing its skin. There is no need to prod it again." CR>)
              (,PW-DOUGH-PENDING <TELL "The slate holds its own heat. The dough moves so slowly you have to turn away and look back to see it." CR>)
              (,PW-DOUGH-SANK <TELL "The cloth lies slack against the dough. It can rise again if you let it warm up." CR>)
              (T <TELL "The cold slate holds a ball of dough under a cloth. Pushing the slate a little nearer the air will give it just enough warmth." CR>)>
        <RTRUE>)
       (<VERB? PUSH>
        <COND (,PW-DOUGH-RISEN <TELL "The dough is ready. You leave it the space it has made." CR>)
              (,PW-DOUGH-PENDING <TELL "The dough is doing what it can. Another push will not make it rise faster." CR>)
              (T <SETG PW-DOUGH-PENDING T>
                 <SETG PW-DOUGH-SANK <>>
                 <ENABLE <QUEUE I-PW-DOUGH-LIFT 4>>
                 <TELL "You slide the slate a finger nearer the pipe. The cloth barely stirs." CR>)>
        <RTRUE>)>>

<ROUTINE PW-CLAY-PIPE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The branches aren't equal: the wide branch takes more air, but leaving both open supplies both rooms gently." CR> <RTRUE>)
       (<VERB? LISTEN RUB>
        <COND (<AND ,PW-DOUGH-PENDING ,PW-LINING-PENDING>
               <TELL "The low branch breathes against the proofing cloth. The high branch lifts the edge of the sail. You can hear both at once, but they do not keep time together." CR>)
              (,PW-AIR-BREATHING <TELL "A low sound like blowing across a mug travels where the damper is open." CR>)
              (T <TELL "Only the far end of the pipe clicks as the clay cools." CR>)> <RTRUE>)>>

<ROUTINE PW-FORKED-DAMPER-F ()
 <COND (<VERB? EXAMINE>
        <COND (<EQUAL? ,PW-AIR-ROUTE 1> <TELL "Only the dough branch is open." CR>)
              (<EQUAL? ,PW-AIR-ROUTE 2> <TELL "Only the loft branch is open." CR>)
              (T <TELL "Both branches are open. Each gets a little of any warm air from the bellows." CR>)> <RTRUE>)
       (<VERB? SPIN TURN>
        <SETG PW-AIR-ROUTE <MOD <+ ,PW-AIR-ROUTE 1> 3>>
        <COND (<EQUAL? ,PW-AIR-ROUTE 1> <TELL "The damper favors the dough now. It shuts the drying loft out." CR>)
              (<EQUAL? ,PW-AIR-ROUTE 2> <TELL "The damper favors the loft now; nothing will get to the dough." CR>)
              (T <TELL "You center the fork. Both branches can take some of the breath." CR>)>
        <RTRUE>)>>

<ROUTINE PW-HIGH-SHUTTER-F ()
 <COND (<VERB? EXAMINE>
        <COND (<FSET? ,PW-HIGH-SHUTTER ,OPENBIT> <TELL "It stands open above the cloth. Only the damp goes out; the frame keeps the lining in." CR>)
              (T <TELL "The shutter closes over the top edge of the cloth. There is no way for damp to leave the loft while it is shut." CR>)> <RTRUE>)
       (<VERB? OPEN>
        <COND (<FSET? ,PW-HIGH-SHUTTER ,OPENBIT> <TELL "It is already open as far as the stop will let it go." CR>)
              (T <FSET ,PW-HIGH-SHUTTER ,OPENBIT>
                 <TELL "You open the high shutter. A bright strip of sky appears, well clear of the lining." CR>)>
        <RTRUE>)
       (<VERB? CLOSE>
        <COND (<NOT <FSET? ,PW-HIGH-SHUTTER ,OPENBIT>> <TELL "The shutter is already shut." CR>)
              (T <FCLEAR ,PW-HIGH-SHUTTER ,OPENBIT>
                 <TELL "You close the high shutter. The loft feels snug, but the damp has nowhere to go." CR>)>
        <RTRUE>)>>

<ROUTINE PW-SAIL-LINING-F ()
 <COND (<VERB? EXAMINE RUB>
        <COND (,PW-LINING-DRY <TELL "The lining is dry all the way through. Its softest fold lies flat beside the stitches." CR>)
              (,PW-LINING-PENDING <TELL "The stretched lining feels cool where the damp still has to escape." CR>)
              (,PW-LINING-STICKY <TELL "Two folds still cling. Leave the frame stretched and give the damp somewhere to go." CR>)
              (T <TELL "The folds are cool and clinging. Pulling the long edge could spread it across the frame." CR>)> <RTRUE>)
       (<VERB? MOVE>
        <COND (,PW-LINING-DRY <TELL "There is nothing to pull now. The edge will stay straight." CR>)
              (,PW-LINING-PENDING <TELL "The cloth is already spread. Give the air time to go right through it." CR>)
              (T <SETG PW-LINING-PENDING T>
                 <SETG PW-LINING-STICKY <>>
                 <ENABLE <QUEUE I-PW-LINING-SETTLES 6>>
                 <TELL "You pull the long edge until every wet fold has somewhere to lie." CR>)>
        <RTRUE>)>>

<ROUTINE PW-THREAD-BRIDGE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The seam is wide enough for two people to pass if each lets the other know they are coming." CR> <RTRUE>)
       (<VERB? LISTEN>
        <TELL "You hear a spoon on one side and a thimble on the other. They keep different time." CR> <RTRUE>)>>


<ROUTINE PW-STOVE-F ()
 <COND (<AND <EQUAL? ,PRSI ,PW-STOVE> <VERB? PUT PUT-ON>>
        <COND (<EQUAL? ,PRSO ,CARD>
               <TELL "The stove would scorch the weather card. Pip steers your hand away from the hot iron." CR>)
              (T <TELL "Pip keeps the stove clear. Only the kettle belongs on that hot iron." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE>
        <TELL "The iron is hot enough to curl the edge of a scrap of paper. The kettle uses the only flat place." CR> <RTRUE>)
       (<VERB? RUB>
        <TELL "Pip holds out a folded cloth. “Careful: the iron stays hot long after the kettle comes off.”" CR> <RTRUE>)>>
