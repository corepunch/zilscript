<SYNTAX SHOW OBJECT (HAVE) TO OBJECT (FIND ACTORBIT) = V-SHOW>
<SYNTAX HINT = V-WEATHER-HINT>
<SYNONYM HINT HINTS HELP>
<SYNTAX TURN OBJECT = V-SPIN>
<SYNTAX TIE OBJECT AROUND OBJECT = V-TIE>
<SYNTAX WRAP OBJECT AROUND OBJECT = V-TIE>
<SYNTAX STEAM OBJECT OVER OBJECT = V-STEAM>
<SYNTAX HOLD OBJECT OVER OBJECT = V-STEAM>
<SYNTAX CLEAR OBJECT WITH OBJECT (HELD CARRIED HAVE) = V-DIG>
<SYNTAX SCOOP OBJECT WITH OBJECT (HELD CARRIED HAVE) = V-DIG>
<SYNTAX WRITE OBJECT = V-WRITE>
<SYNTAX WRITE ON OBJECT = V-WRITE>
<SYNTAX WRITE OBJECT ON OBJECT = V-WRITE-ON>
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

<ROUTINE GO ()
	<V-VERSION> <CRLF>
	<SETG COMPACT-ROOM-LISTS T>
	<SETG HERE ,DISPATCH> <SETG VERBOSE T> <SETG LIT T>
	<SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
	<TELL "Your first forecast got away from you. Nimbus, the town's only rain cloud, is hiding. The Postmaster needs the rain sorted before the parade." CR CR>
	<TELL D ,HERE CR>
	<V-LOOK> <MAIN-LOOP> <AGAIN>>
<ROUTINE DISPATCH-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "Rain beads on the Dispatch Post bell.">
	 <COND (<AND ,AGREED <IN? ,MICA ,DISPATCH>> <TELL " Mica waits for your revised forecast.">)
	       (<IN? ,MICA ,DISPATCH> <TELL " Mica taps one foot beside an unfinished forecast.">)
	       (T <TELL " The Postmaster is out just now.">)>
	 <TELL " The terrace is north. Baking drifts in from the kitchen west. The archive steps descend south, and the forecast balcony is east." CR>)>>
<ROUTINE TERRACE-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "Red tiles tick on Warm Tile Terrace.">
	 <COND (,PUBLISHED
	        <COND (<IN? ,CLOUD ,TERRACE> <TELL " Nimbus the cloud hovers as the revised forecast hums.">)
	              (T <TELL " The revised forecast hums overhead.">)>)
	       (<AND ,AGREED <IN? ,CLOUD ,TERRACE>> <TELL " Nimbus the cloud hovers, ready to choose the rain together.">)
	       (,WIND-KNOWN <TELL " The breeze runs from the hollow toward the garden.">)
	       (<IN? ,ROOK ,ROOKERY> <TELL " The vane stands still in the breeze.">)
       (T <TELL " The vane rocks free overhead.">)>
	 <TELL " A ladder climbs to the vane. The arch is north, the rain garden east and the post south." CR>)>>
<ROUTINE VANE-DECK-F (RARG)
	<COND (<AND <EQUAL? .RARG ,M-ENTER> <EQUAL? ,ROOF-SIGNAL ,ROOF-SET>>
	       <SETG ROOF-SIGNAL ,ROOF-HEARD>
	       <COND (<IN? ,ROOK ,VANE-DECK>
	              <TELL "Aster leans over the railing. “If that's the roof calling, I'm not in.”" CR>)
	             (<IN? ,ROOK ,ROOKERY>
	              <TELL "From the rookery comes Aster's voice. “If that's the roof calling, I'm not in.”" CR>)>
	       <RFALSE>)
	      (<EQUAL? .RARG ,M-LOOK>
	 <TELL "The brass weather vane stands on Weathercock Perch.">
	 <COND (<IN? ,ROOK ,ROOKERY> <TELL " The arrow is stuck.">)
	       (T <TELL " Aster the rook admires his new treasure on the rail.">)>
	 <TELL " The ladder descends to the terrace and the rookery is west. A gray flag tugs at the rail east." CR>)>>
<ROUTINE ROOKERY-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "Lemon soap drifts up through the Button Rookery.">
	 <COND (<IN? ,ROOK ,ROOKERY> <TELL " Aster the rook stands on the vane's counterweight.">)
	       (T <TELL " The counterweight swings free.">)>
	 <TELL " The vane perch is east. The laundry is below to the south." CR>
        <TELL "Slates climb above the nests to Gutter Crown." CR>)>>
<ROUTINE LAUNDRY-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "Pegs click in the Pocket Laundry. A laundry apron hangs beside it">
	 <COND (<FSET? ,BUTTON ,INVISIBLE> <TELL ", its pockets bulging.">)
	 (T <TELL ", its pockets flat">
	    <COND (<AND <FSET? ,BUTTON ,NDESCBIT> <IN? ,BUTTON ,LAUNDRY>>
		   <TELL ", a brass button">
		   <COND (<AND <FSET? ,RIBBON ,NDESCBIT> <IN? ,RIBBON ,LAUNDRY>> <TELL " and a soft ribbon">)>
		   <TELL " at its foot">)
		  (<AND <FSET? ,RIBBON ,NDESCBIT> <IN? ,RIBBON ,LAUNDRY>> <TELL ", a soft ribbon at its foot">)>
	    <TELL ".">)>
	 <TELL " The kitchen is east and the rookery north above you. Steps descend to a rinse mat." CR>)>>
<ROUTINE KITCHEN-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "A kettle puffs in the Steam Kitchen. Baker Pip ">
	 <COND (,AGREED <TELL "is planning biscuits shaped like commas: a pause you can eat.">)
	 (,REPORT-READ <TELL "has stopped humming and is quietly thinking.">)
	 (T <TELL "hums badly, with excellent rhythm.">)>
	 <TELL " The laundry is west, the post east." CR>
        <TELL "Warmth rises from steps down to Cinder Vestibule." CR>)>>
<ROUTINE GARDEN-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "Seedlings curl their thirsty leaves into spoons.">
	 <COND (,GUTTER-READY <TELL " A clear gutter curls around their roots.">)
	 (T <TELL " A dry crust of soil blocks their gutter.">)>
	 <TELL " The terrace is west, the seed shed east." CR>
        <TELL "Channels run down to the Sill of Twelve Saucers. A stepping stone leads north." CR>)>>
<ROUTINE SHED-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK> <TELL "A large rain chart hangs over the seed sacks. The garden is back west, and a low opening goes north between the pots." CR>)>>
<ROUTINE ARCH-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "A wind chime hangs from the ivy-covered Whisper Arch.">
	 <COND (<IN? ,RIBBON ,CHIME> <TELL " With its clapper wrapped in the soft ribbon, the chime chuckles.">)
	 (T <TELL " It clangs so hard that words break against it.">)>
	 <TELL " The arch opens east to Cloud Hollow. The path runs south to the terrace." CR>)>>
<ROUTINE HOLLOW-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "Moss carpets Cloud Hollow.">
	 <COND (<IN? ,CLOUD ,HOLLOW> <TELL " Nimbus the cloud trembles with rain just above your knees.">)
	 (T <TELL " The hollow still smells of rain.">)>
	 <TELL " The whisper arch is back west." CR>
        <TELL "Pressed moss marks the path up to the quiet shelters." CR>)>>
<ROUTINE ARCHIVE-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "Water drips in the Folded Yesterday Archive.">
	 <COND (<FSET? ,WEATHERBOX ,OPENBIT> <TELL " The brass weatherbox stands open.">)
	       (T <TELL " A brass weatherbox beads with damp.">)>
	 <TELL " Steps climb north to the post." CR>
        <TELL "Light leaks from the public intake upstairs." CR>)>>
<ROUTINE BROADCAST-F (RARG)
	<COND (<EQUAL? .RARG ,M-LOOK>
	 <TELL "Bunting snaps below the forecast balcony.">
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
	 (<IN? ,ROOK ,ROOKERY> <TELL "A brass rooster rides an arrow held perfectly still. Its counterweight reaches into the rookery west, where something is gripping it. Once free, the vane can be turned to test the wind." CR>)
	 (T <TELL "A brass rooster rides the arrow. The counterweight is free. Turn the vane gently and let the breeze find its own direction." CR>)>)
	 (<VERB? SPIN>
	 <COND (<IN? ,ROOK ,ROOKERY> <TELL "It will not turn while Aster grips the counterweight in the rookery west." CR>)
	 (T <COND (<NOT ,WIND-KNOWN> <SCORE-UPD 3>)> <SETG WIND-KNOWN T> <TELL "You turn the vane gently, then let it find its own answer. The breeze runs from the hollow toward the rain garden, away from the parade. You have measured a safe route." CR>)>)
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
	 (T <COND (<NOT ,GUTTER-READY> <SCORE-UPD 3>)> <SETG GUTTER-READY T> <TELL "You scoop the dry soil with the spoon, making a winding gutter around the seedlings. No roots break. A very small amount of rain will now reach them all." CR>
         <PW-CURL-HOME>)> <RTRUE>)>>
<ROUTINE SEEDLINGS-F ()
	<COND (<VERB? EXAMINE>
	 <COND (<IN? ,PW-CURL ,GARDEN> <TELL "The little pill bug is not eating the shoots. It is dragging a shred of old husk over the edge of a hollow where the leaves shade the soil." CR>)
         (,GUTTER-READY <TELL "Their roots wait beside your clear gutter. Enough rain to dampen the roots will be plenty; a flood would wash them out." CR>)
	 (T <TELL "Their small roots have lifted the dry soil like knuckles. A narrow gutter could share rain among them without flooding them." CR>)>)
	 (<VERB? DIG> <TELL "Dig in the dry gutter beside the seedlings, not through their roots." CR>)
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
	 (T <COND (<NOT ,REPORT-READ> <SCORE-UPD 3>)> <SETG REPORT-READ T> <FSET ,REPORT ,OPENBIT>
	 <TELL "The report says: “Yesterday: continuous rain, as ordered. Ludo asked Nimbus to stop. Nimbus said stopping would mean failing the Bureau. The parade went home. Ludo left this to say he wasn't cross with the cloud.”" CR>
	 <COND (<FSET? ,FLOWER ,INVISIBLE> <FCLEAR ,FLOWER ,INVISIBLE> <THIS-IS-IT ,FLOWER>
	 <TELL "A pressed flower slips free inside the opened report. Someone has flattened each blue petal with care." CR>)
	 (T <TELL "The report still remembers a small voice asking for a pause." CR>)>)>)>>
<ROUTINE STEAM-REPORT ()
	<COND (<NOT <AND <EQUAL? ,PRSO ,REPORT> <EQUAL? ,PRSI ,KETTLE>>> <TELL "These don't combine well. The fold needs gentle, sustained warmth." CR>)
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
	 (T <COND (<NOT ,LISTENED> <SCORE-UPD 5>)> <SETG LISTENED T> <TELL "You let Nimbus finish. “I didn't stop yesterday. They told me not to stop. Then everyone was unhappy. If I stay here, I can't do it wrong again.” The cloud waits. You do not fill the quiet with instructions." CR>)>)
	 (<AND <VERB? SHOW> <EQUAL? ,PRSI ,CLOUD>>
	 <COND (<AND <EQUAL? ,HERE ,HOLLOW> <NOT <IN? ,RIBBON ,CHIME>>> <TELL "Nimbus looks at what you hold, but the chime breaks every word. Make room for words first." CR>)
	 (<EQUAL? ,PRSO ,REPORT>
	 <COND (<NOT ,REPORT-READ> <TELL "Read the report first. Nimbus needs you to understand it, not merely hold it up." CR>)
	 (<NOT ,LISTENED> <TELL "Nimbus draws back. Listen before asking it to look at yesterday." CR>)
	 (T <COND (<NOT ,APOLOGY> <SCORE-UPD 5>)> <SETG APOLOGY T> <TELL "Nimbus reads the report. “Ludo wasn't cross with me?” The rain inside loosens. You say the Bureau should have listened when Ludo asked. For the first time, Nimbus stops apologizing. “Then we need a different promise. One with a pause.”" CR>)>)
	 (<EQUAL? ,PRSO ,FLOWER> <TELL "Nimbus touches the flower with a cool edge. “Ludo kept the blue one for me.” A little of yesterday becomes something worth keeping." CR>)
	 (T <TELL "Nimbus looks, but it needs understanding rather than equipment. The old report might explain yesterday." CR>)>)
	 (<VERB? TELL>
	 <COND (<AND <EQUAL? ,HERE ,HOLLOW> <NOT <IN? ,RIBBON ,CHIME>>> <TELL "The chime breaks every sentence. Soften it before a conversation." CR>)
	 (<EQUAL? ,PRSI ,PAUSE> <COND (<NOT ,PAUSE-KNOWN> <SCORE-UPD 3>)> <SETG PAUSE-KNOWN T>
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
	 (T <COND (<NOT ,AGREED> <SCORE-UPD 5>)> <SETG AGREED T> <FCLEAR ,COMMA-BISCUITS ,INVISIBLE> <MOVE ,CLOUD ,TERRACE> <FCLEAR ,HOLLOW-SCENT ,INVISIBLE>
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
	 (T <COND (<NOT ,CARD-WRITTEN> <SCORE-UPD 3>)> <SETG CARD-WRITTEN T> <TELL "You write the wind route you measured and the gutter you cleared, then the part in the largest letters: PAUSE WHEN ANYONE ASKS. INCLUDING THE CLOUD. Mica should read this card before it goes out." CR>)>)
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
	 (,CARD-WRITTEN <TELL "Mica puts her seal on the desk. “Let me read what you and Nimbus agreed.”" CR>)
	 (,AGREED <TELL "Mica puts her seal on the desk. “I’ll read the promise when it’s on the card.”" CR>)
	 (T <TELL "“The forecast says continuous rain over the parade,” Mica begins. Then: “But observations come first. If the forecast is wrong, we change the forecast.”" CR>)>)
	 (<AND <VERB? GIVE SHOW> <EQUAL? ,PRSI ,MICA>>
	 <COND (<AND <NOT <EQUAL? ,PRSO ,CARD>> ,CARD-APPROVED> <TELL "Mica looks carefully. “Thank you. I should have looked this carefully yesterday.”" CR>)
	 (<NOT <EQUAL? ,PRSO ,CARD>> <TELL "Mica looks carefully. “Thank you. For publication, I need your written weather card.”" CR>)
	 (<NOT <AND <HELD? ,CARD> <ACCESSIBLE? ,CARD>>> <TELL "Bring the card where you can hand it to Mica." CR>)
	 (<NOT ,CARD-WRITTEN> <TELL "“It is still blank,” says Mica. “Make the promise with Nimbus, then write it on the card.”" CR>)
	 (,CARD-APPROVED <TELL "“Already approved,” says Mica. “The broadcast slot is east of the post.”" CR>)
	 (T <MOVE ,CARD ,MICA> <COND (<NOT ,CARD-APPROVED> <SCORE-UPD 3>)> <SETG CARD-APPROVED T> <MOVE ,CARD ,WINNER>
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
	 (T <MOVE ,CARD ,SLOT> <FSET ,CARD ,NDESCBIT> <SCORE-UPD 7> <SETG PUBLISHED T> <MOVE ,MICA ,BROADCAST>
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
    <TELL "Score: " N ,SCORE " of " N ,SCORE-MAX " points, in " N ,MOVES>
    <COND (<1? ,MOVES> <TELL " move.">) (T <TELL " moves.">)>
    <CRLF>
    <TELL "Rank: " <GET ,RANKINGS <+ </ ,SCORE 20> 1>> "." CR>
    ,SCORE>
<ROUTINE V-WEATHER-HINT ("AUX" STAGE NEED-PADDING)
	<SET NEED-PADDING <AND <NOT ,AGREED> <NOT <IN? ,RIBBON ,CHIME>>>>
	<SET STAGE <COND (<AND .NEED-PADDING <EQUAL? ,HERE ,ARCH ,HOLLOW>> 4)
		(<NOT ,WIND-KNOWN> 1) (<NOT ,GUTTER-READY> 2) (<NOT ,REPORT-READ> 3) (.NEED-PADDING 4) (<NOT ,LISTENED> 5) (<NOT ,APOLOGY> 6) (<NOT ,PAUSE-KNOWN> 7) (<NOT ,AGREED> 8) (<NOT ,CARD-WRITTEN> 9) (<NOT ,CARD-APPROVED> 10) (<NOT ,PUBLISHED> 11) (T 12)>>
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
<ROUTINE V-WRITE-ON ()
    <COND (<AND <EQUAL? ,PRSO ,PROMISE ,FORECAST> <EQUAL? ,PRSI ,CARD>>
           <PERFORM ,V?WRITE ,CARD>
           <RTRUE>)
          (T <TELL "The weather card is for the forecast you agree on with Nimbus." CR>)>>
<ROUTINE V-WRITE ()
	<COND (<EQUAL? ,PRSO ,PROMISE> <PERFORM ,V?WRITE ,CARD> <RTRUE>)
		(,AGREED <TELL "The weather card is for the new forecast." CR>)
		(T <TELL "Write your weather card once you and Nimbus have agreed." CR>)>>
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

<GLOBAL PW-ROOF-SPYGLASS-DONE <>>

<ROUTINE PW-TIN-PENNANT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-TIN-PENNANT> <TELL "The pennant shows a windy-side arrow and a still-side dot. It ought to show both, not point forever." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-TIN-PENNANT>
        <TELL "The dot comes out of the knot first. For a moment it points straight at you." CR> <RTRUE>)>>

<ROUTINE PW-ROOF-SPYGLASS-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-ROOF-SPYGLASS> <TELL "Through the glass you can see a child cover both ears when the drummer practices." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-ROOF-SPYGLASS>
        <COND (,PW-ROOF-SPYGLASS-DONE <TELL "It is already set. ">) (T <SETG PW-ROOF-SPYGLASS-DONE T> <SCORE-UPD 2>)>
        <TELL "You turn the glass down until the drummer is out of it and the child is still there." CR> <RTRUE>)>>
<GLOBAL PW-SAUCER-TILTED <>>
<GLOBAL PW-SAUCER-WATER <>>
<GLOBAL PW-WET-BRICK <>>

<ROUTINE PW-CRACKED-SAUCER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-CRACKED-SAUCER>
        <TELL “Children used the rings to compare how much landed at different levels. The lower channel ends directly above the saucer.”>
        <COND (,PW-SAUCER-TILTED <TELL “ The crack faces uphill, above the bottom of the bowl.”>)
              (T <TELL “ The crack faces downhill; even a single drop would run out.”>)>
        <CRLF> <RTRUE>)
       (<VERB? LOOK-INSIDE SEARCH>
        <COND (,PW-SAUCER-WATER
               <TELL “One drop rolls around the white bowl. A moth with a ruff like a wool scarf has unrolled its tongue to drink.” CR>)
              (,PW-WET-BRICK
               <TELL “The saucer is empty, but there is a dark streak from the crack to the brick below.” CR>)
              (T <TELL “Only dust in the bottom. The crack reaches all the way to the rim.” CR>)>
        <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-CRACKED-SAUCER>
        <COND (,PW-SAUCER-TILTED <TELL “The crack already faces uphill. You leave it there.” CR>)
              (T <SETG PW-SAUCER-TILTED T>
                 <TELL “You turn the crack uphill. This time the saucer holds enough for one thirsty moth.” CR>)>
        <RTRUE>)
       (<VERB? PUSH>
        <COND (,PW-SAUCER-TILTED
               <SETG PW-SAUCER-TILTED <>>
               <COND (,PW-SAUCER-WATER <SETG PW-SAUCER-WATER <>> <SETG PW-WET-BRICK T>
                      <TELL “You press on the cracked edge. The test drop runs out onto a patch of moss.” CR>)
                     (T <TELL “The saucer rocks back. Its cracked edge is downhill again.” CR>)>)
              (T <TELL “You press the cracked edge against the brick. It can go no lower; turn the saucer to lift the crack.” CR>)>
        <RTRUE>)>>
<GLOBAL PW-GLASS-BOB-DONE <>>

<ROUTINE PW-ASH-POKER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-ASH-POKER> <TELL "Its handle is clean only where a small hand could reach. Someone shorter than you takes care of these coals." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-ASH-POKER>
        <TELL "You find a shallow dent shaped like a thumb on the grip." CR> <RTRUE>)>>

<ROUTINE PW-GLASS-BOB-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-GLASS-BOB> <TELL "The bob rotates until steam leaks quietly along the edge." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-GLASS-BOB>
        <COND (,PW-GLASS-BOB-DONE <TELL "It is already set. ">) (T <SETG PW-GLASS-BOB-DONE T> <SCORE-UPD 2>)>
        <TELL "You slide the glass toward the quiet edge. Air slips through the gap without a whistle." CR> <RTRUE>)>>
<ROUTINE PW-WOOL-LINE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WOOL-LINE> <TELL "The wool is strung loosely so birds will not get caught and children need not be lifted over it." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-WOOL-LINE>
        <TELL "It dips at the touch, then comes to rest just above your wrist." CR> <RTRUE>)>>

<ROUTINE PW-ROUNDS-EPILOGUE ()
 <COND (,PW-ROOF-SPYGLASS-DONE <TELL "From the eaves, the parade route is clear to the last doorway. Everyone can see the moment rain finds the garden." CR>)>
 <COND (,PW-GLASS-BOB-DONE <TELL "The Steam Balance settles into a steady whisper. Pip nods from the kitchen doorway: a good breath is better than a loud one." CR>)>>

<ROUTINE PW-ROUNDS-CHOICES ()
 <COND
       (<EQUAL? ,HERE ,PW-GUTTER-CROWN>
        <CHOICE "pw.1.1.inspect" "Look closely at the tin pennant" "examine tin pennant" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.1.action" "Turn the tin pennant" "turn tin pennant" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.1.north" "Head north toward Eaves Observatory" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.1.down" "Head down toward Button Rookery" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-EAVES-OBSERVATORY>
        <CHOICE "pw.1.2.inspect" "Look closely at the roof spyglass" "examine roof spyglass" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.2.action" "Turn the roof spyglass" "turn roof spyglass" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.2.south" "Head south toward Gutter Crown" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SILL-OF-TWELVE-SAUCERS>
        <CHOICE "pw.2.1.inspect" "Look closely at the cracked saucer" "examine cracked saucer" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.1.action" "Turn the cracked saucer" "turn cracked saucer" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.1.up" "Head up toward Thimble Rain Garden" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-CINDER-VESTIBULE>
        <CHOICE "pw.3.1.inspect" "Look closely at the ash poker" "examine ash poker" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.1.action" "Rub the ash poker" "rub ash poker" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.1.north" "Head north toward Steam Balance" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.1.up" "Head up toward Steam Kitchen" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-STEAM-BALANCE>
        <CHOICE "pw.3.6.inspect" "Look closely at the glass bob" "examine glass bob" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.6.action" "Turn the glass bob" "turn glass bob" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.6.north" "Head north toward Cloth Loft" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.6.south" "Head south toward Cinder Vestibule" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-HUSH-WALK>
        <CHOICE "pw.5.1.inspect" "Look closely at the wool line" "examine wool line" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.1.action" "Touch the wool line" "touch wool line" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.1.down" "Head down toward Cloud Hollow" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-PEBBLE-SHELF>
        <CHOICE "pw.6.1.inspect" "Look closely at the pebbles" "examine pebbles" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.6.1.south" "Head south toward Seed Shed" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-CLOTH-LOFT>
        <CHOICE "pw.7.1.inspect" "Look closely at the sail lining" "examine sail lining" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.7.1.action" "Open the high shutter" "open high shutter" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.7.1.south" "Head south toward Steam Balance" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>>

<ROUTINE SUGGEST-ACTIONS () <PW-ROUNDS-CHOICES>>

;"Book state."

<GLOBAL SCORE-MAX 80>
<GLOBAL RANKINGS
    <LTABLE "Fair Weather Friend"
         "Rain Watcher"
         "Cloud Whisperer"
         "Storm Apprentice"
         "Bureau Forecaster">>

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

;"Curl the pill bug lives on the pebble shelf and may visit the garden."
<GLOBAL PW-CURL-CALM <>>

<ROUTINE V-PW-STAND-ON ()
 <TELL "You stay where you are." CR> <RTRUE>>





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
        <TELL "The Kite Loft is west. Boards skirt a gap east to the low rail. The shutters are north and steps descend to the rafters.">
        <COND (<IN? ,PW-BRASS-HOOK ,PW-HOOK-RAILING>
               <TELL " A brass hook glints on the line, just beyond your hand.">)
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
