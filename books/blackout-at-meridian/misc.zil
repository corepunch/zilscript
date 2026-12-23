;"Startup, status and shared story helpers."

<ROUTINE MD-STRAP-TAUT? () <IN? ,MD-RESCUE-STRAP ,RAILS>>

<ROUTINE MD-DRONE-WATCHING-WALL? ()
 <AND <EQUAL? ,HERE ,RELAY> ,MD-LAMP-AIMED <NOT ,DISABLED>>>

;"What an English reader's world needs besides words: room lists run together
  and the way to each room is a compass word."
<ROUTINE SETUP-ROOM-LISTS () <SETG COMPACT-ROOM-LISTS T>>

<ROUTINE WALK-TO-BRIDGE ()
 <DO-WALK ,P?WEST>>

<ROUTINE WALK-TO-RELAY () <DO-WALK ,P?EAST>>

<ROUTINE MSG-OPENING ()
 <TELL "Your radio crackles. \"The city's dark. Get those passengers out.\"" CR CR>
 <TELL D ,HERE CR>>

<ROUTINE MSG-USE ()
 <TELL "Say what you want to do with " THE ,PRSO "." CR>>

<ROUTINE MSG-LOSS-RELAY ()
 <TELL "The drone's beam pins you to the floor. The rescue crew drags you out into the rain, and behind you the drone keeps its watch over the dark city.">>

<ROUTINE MSG-LOSS-BRIDGE ()
 <TELL "Your grip fails and you fall against the rails. The crew pulls the passengers down without you and carries you off the bridge in their net.">>

<ROUTINE MSG-LOSS-ENDING ()
 <TELL " Meridian will need another hero tonight." CR CR "THE END: CARRIED FROM THE STORM" CR CR>>

<ROUTINE MSG-LEAP-BRIDGE ()
 <TELL "You look down at the river and think better of it. The passengers need you up here." CR>>

<ROUTINE MSG-LEAP-IDLE ()
 <TELL "You bounce on your heels, ready for anything." CR>>

<ROUTINE MSG-BRIDGE-SPAN-BRIDGE ()
 <TELL "An old steel bridge with tram rails down the middle, running out over the river to the relay station." CR>>

<ROUTINE MSG-BRIDGE-SPAN-EXAMINE ()
 <TELL "Through the door, the bridge runs west into the rain." CR>>

<ROUTINE MSG-BRIDGE-SPAN-THROUGH ()
 <TELL "You are standing on it." CR>>

<ROUTINE SCENE-REACTION ()
 <COND (,PRSI <RFALSE>)
       (<AND <EQUAL? ,HERE ,BRIDGE> <EQUAL? ,PRSO ,TRAM> <VERB? KNOCK>>
        <COND (,RESCUED <TELL "You knock once. The empty tram answers like an enormous tin drum." CR>)
              (T <SETG MD-BOY-TAPPED T> <TELL "A child in a yellow coat taps back twice. Then a grown-up puts a steadying hand on his shoulder." CR>)>)
       (<AND <EQUAL? ,PRSO ,SUPPLIES> <VERB? SMELL>>
        <TELL "The case smells like disinfectant and wet concrete. It isn't an improvement on either." CR>)>>

<ROUTINE GO ()
 <V-VERSION> <CRLF> <SETUP-ROOM-LISTS>
 <SETG HERE ,BRIDGE> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <BRIDGE-F ,M-ENTER>
 <MSG-OPENING> <V-LOOK>
 <MAIN-LOOP> <AGAIN>>

<ROUTINE MD-OPTIONAL-HINT ()
 <COND (<EQUAL? ,HERE ,MD-INSPECTION-CRADLE> <MD-CRADLE-HINT>)
       (<EQUAL? ,HERE ,MD-SORTING-LOFT> <MD-SORTING-HINT>)
       (<EQUAL? ,HERE ,MD-BELL-BENCH ,MD-COMMON-LANDING> <MD-REHEARSAL-HINT>)
       (<EQUAL? ,HERE ,MD-TURN-ARCH> <MD-TURN-ARCH-HINT>)
       (<EQUAL? ,HERE ,MD-HANDOVER-PORCH ,MD-HANDWHEEL-ARCH> <MD-HANDWHEEL-HINT>)>>

<ROUTINE MD-CRADLE-HINT ()
 <COND (<NOT <0? ,MD-CAGE-PHASE>>
        <SHOW-HINT 60 "The cradle is between sills."
          "Salma is watching the gap."
          "The travel handle stays in its slot until the cradle docks."
          "The spring can only lift the travel handle once the two sills are level.">)
       (<IN? ,MD-CHALK-TUBE ,MD-HOIST-NET>
        <SHOW-HINT 61 "The chalk tube didn't go into the water."
          "The safety net hangs within reach."
          "The tube is caught in the net by its cap."
          "The knot has caught the tube's cap. The rest of the tube sticks out.">)
       (<OR <HELD? ,MD-CHALK-TUBE> ,MD-CAGE-HIGH>
        <SHOW-HINT 62 "Salma needs to mark the top of the beam."
          "The upper sill reaches the underside. The inspection bench is at Feeder Landing."
          "The way back north is through the relay. The Heights crew controls access to the feeder stairs."
          "The chalk tube has a flat side where it used to rest on a bench.">)
       (<NOT <IN? ,MD-CAGE-PIN ,MD-CAGE-KEEPER>>
        <SHOW-HINT 63 "There is a warning stamped into the brass."
          "There is a narrow gap between the keeper's two lugs."
          "The keeper swings open where the cradle curves beneath the beam."
          "The wear on the retaining pin matches the gap between the keeper's brass lugs.">)
       (T <SHOW-HINT 64 "The keeper is secured."
          "The travel handle has sprung clear of its notch."
          "The spring holds the handle where fingers can reach under it."
          "An arrow shows the handle's travel along the slot. The cradle is ready to change sills.">)>>

<ROUTINE MD-SORTING-HINT ()
 <COND (<IN? ,MD-COAT-CLAIM ,MD-RETURN-CLIPS>
        <SHOW-HINT 65 "The girl can see the red-button claim."
          "The return clips face the queue."
          "The ticket is where Jude and the girl need it."
          "The hank of blue thread marks the vacant coat hook until the girl sees the claim.">)
       (,MD-CLAIM-DRY
        <SHOW-HINT 66 "The dry ticket identifies the missing coat."
          "The queue can't see the ticket from Jude's side of the hatch."
          "The return clips leave enough of each claim showing to read from either side."
          "The last spring clip is empty. Papers hung there face the queue as well as Jude.">)
       (<HELD? ,MD-COAT-CLAIM>
        <SHOW-HINT 67 "The damp claim still has ink on it."
          "Blotting the ticket can save the writing."
          "Your dry cuff could take up a little water without rubbing away the ink."
          "You can see the first letters where a patch near the corner is already dry.">)
       (T <SHOW-HINT 68 "Jude has a coat nobody can claim."
          "Check where the wet clothesline drips."
          "The blue claim has stuck to the boards."
          "A corner of the blue paper has curled up clear of the plank.">)>>

<ROUTINE MD-REHEARSAL-HINT ()
 <COND (<AND <IN? ,MD-PRACTICE-BELL ,MD-REHEARSAL-HOOK>
             <IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>>
        <SHOW-HINT 69 "Mina can reach the quiet bell."
          "She has tested its note at the curtain."
          "The hook will hold it until the clinic needs it."
          "Mina can find the hook with her hand if the lights go out during the drill.">)
       (<NOT <IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>>
        <SHOW-HINT 70 "Mina needs to hear her footsteps after the bell."
          "The sharp sound comes from the bare rim."
          "Edda used felt where bare metal would meet metal on her vise."
          "The groove around the rim matches the cut of the felt crescent.">)
       (<NOT <EQUAL? ,HERE ,MD-COMMON-LANDING>>
        <SHOW-HINT 71 "Mina is listening at the rehearsal curtain."
          "A quiet bell won't carry from the bench."
          "The ramp runs north from the bench to the landing."
          "The curtain stops the echo up on the landing, where Mina is waiting to hear the bell.">)
       (<NOT ,MD-PRACTICE-HEARD>
        <SHOW-HINT 72 "Mina is waiting to hear the note."
          "The curtain stops the echo here."
          "The felt sits clear of the clapper."
          "A single note here would tell Mina if she can still hear her feet.">)
       (T <SHOW-HINT 73 "Mina can hear her feet after that note."
          "The hook is low enough that she can reach it."
          "Mina holds out both hands."
          "The hook at the end of the rail has space for both the handle and Mina's knuckles.">)>>

<ROUTINE MD-TURN-ARCH-HINT ()
 <COND (,MD-LOW-WALK-OPEN
        <SHOW-HINT 74 "Nabil has checked the low step."
          "The tied gate serves people coming ashore."
          "The covered route to the tide arcade is a separate passage."
          "The pennant still marks the step for anyone coming in off the water.">)
       (<IN? ,MD-RIVER-PENNANT ,MD-SIGNAL-ARM>
        <SHOW-HINT 75 "The cloth is visible above the pier stone."
          "Nabil spotted it and has to check the step."
          "The gate stays latched while Nabil checks the flooded step."
          "Nabil needs time to try his weight on the step with the signal still flying.">)
       (<HELD? ,MD-RIVER-PENNANT>
        <SHOW-HINT 76 "The white cloth would stand out above the water."
          "The pennant has a loop. The arm has a slot."
          "Nabil can see the end of the arm above the pier stone."
          "The wear in the slot is just the width of the pennant's wet loop.">)
       (T <SHOW-HINT 77 "Nabil is watching the top of the pier stone."
          "The signal arm takes a looped ferry pennant."
          "Ferry workers left old signals in the rooms off the tide arcade."
          "The drowned reading room used to be the last dry place to store a ferry flag.">)>>

<ROUTINE MD-HANDWHEEL-HINT ()
 <COND (,MD-UNDERBRIDGE-OPEN
        <SHOW-HINT 78 "The service door's bar is pinned up."
          "The river crew can bring people in from their stair."
          "The porch is the way back to the bridge."
          "Crew voices carry from the service stair. The passenger handover is on the porch under the bridge.">)
       (<EQUAL? ,HERE ,MD-HANDOVER-PORCH>
        <SHOW-HINT 79 "The river crew left a note on the slate."
          "They're waiting on a service stair beyond the handwheel arch."
          "The missing handwheel is stored with the rescue equipment."
          "The passenger tally on the slate still has the crew's note underneath it.">)
       (<IN? ,MD-ESCAPE-WHEEL ,MD-DOOR-STEM>
        <COND (,MD-RELAY
               <SHOW-HINT 80 "The handwheel covers the square stem."
                 "The wheel gives you a grip on the linkage."
                 "A crank behind the stem links it to the bar."
                 "The wheel gives you leverage, and the bar has room to swing up into its catch.">)
              (T <SHOW-HINT 81 "The bar shifts as far as the safety catch."
                   "The relay crew hasn't cleared the service stair."
                   "The clearance light is still dark."
                   "The relay is beyond the east end of the upper span. Its crew controls the safety catch.">)>)
       (<HELD? ,MD-ESCAPE-WHEEL>
        <SHOW-HINT 82 "The red wheel has a square socket."
          "The spindle on the door has four flat faces."
          "The square faces of the bare stem are too shallow for fingers to grip."
          "There are four matching wear marks in the wheel's socket.">)
       (<IN? ,MD-RESCUE-COT ,MD-SUPPLY-WELL>
        <COND (<FSET? ,MD-COT-BRAKE ,OPENBIT>
               <SHOW-HINT 83 "The brake pedal has cleared the wheel."
                 "The castors line up with grooves in the boards."
                 "The grooves follow the cot away from the recess."
                 "The cot's castors have room to roll now that the pedal is clear.">)
              (T <SHOW-HINT 84 "A red spoke is visible beneath the cot."
                   "The foot brake is what stops the cot from rolling."
                   "The pedal has a raised edge for a toe."
                   "The pad on the underside of the pedal is the only thing pressing on the castor.">)>)
       (T <SHOW-HINT 85 "The hatch is clear of the cot."
          "The handwheel rests in the recess."
          "The red spokes are within reach."
          "The recessed shelf is shallow. The rim of the wheel is level with the boards.">)>>
