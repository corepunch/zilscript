; Optional routes. Their discoveries deepen the finding; none replace the original evidence.
<VOC-EXACT-FIRST "unfold" "open">
<VOC-EXACT-FIRST "unroll" "open">

; The rescue shore
<GLOBAL EBB-SLIP-1-USED <>>
<GLOBAL EBB-SLIP-2-USED <>>
<GLOBAL EBB-SLIP-3-USED <>>
<GLOBAL EBB-SLIP-4-USED <>>
<GLOBAL EBB-SLIP-5-USED <>>
<GLOBAL EBB-SLIP-6-USED <>>
<GLOBAL EBB-SLIP-7-USED <>>
<GLOBAL EBB-SLIP-8-USED <>>
<GLOBAL EBB-SLIP-9-USED <>>
<ROUTINE EBB-SLIP-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The drum still has half a turn left; the line runs to the brake canopy, not into the water." CR>)
  (<VERB? PUSH TURN SPIN>
   <COND (,EBB-SLIP-1-USED <TELL "The line lies on the dry side of the steps." CR>)
         (T <SETG EBB-SLIP-1-USED T> <TELL "The drum gives up its half-turn; an empty line looks deliberate until you see how neatly somebody belayed it after the wreck." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-SLIP-1-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "The steps have sea grass caught halfway up, although the last launch was in daylight. Rust flakes from the launch drum at their edge. Ways lead west to Brake Canopy and east to Drowned Causeway." CR>
  <COND (,EBB-SLIP-8-USED <TELL "The opened way runs south to Launch Boundary." CR>)
        (T <TELL "A closed connecting way runs south toward Launch Boundary." CR>)>
  <RTRUE>)>>
<ROUTINE EBB-SLIP-2-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The pawl holds a line that has already paid out. There is a spare notch just above the rust tide." CR>)
  (<VERB? MOVE>
   <COND (,EBB-SLIP-2-USED <TELL "The pawl is out of the old notch." CR>)
         (<NOT ,EBB-SLIP-1-USED> <TELL "The pawl is under load. Try taking the strain off with the launch drum at the slipway." CR>)
         (T <SETG EBB-SLIP-2-USED T> <TELL "You pull the pawl into the spare notch. One rust-red strand falls away, exposing the clean rope they sent down that night." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-SLIP-3-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "The patch hides a seam. The float was mended with three different stitches, none meant to look alike." CR>)
  (<VERB? SEARCH LOOK-INSIDE>
   <COND (,EBB-SLIP-3-USED <TELL "The three stitch patterns catch the light at different angles." CR>)
         (T <SETG EBB-SLIP-3-USED T> <TELL "Under the patch are the stitches of three rescuers. Nobody was meant to work the launch alone." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-SLIP-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "White pegs meant a person had been seen. Black pegs meant the boat had only been heard." CR>)
  (<VERB? RUB>
   <COND (,EBB-SLIP-4-USED <TELL "You take your hand off the peg before counting again." CR>)
         (T <SETG EBB-SLIP-4-USED T> <TELL "The peg feels polished all round. You count a launch crew of three by touch: their hands worried this same peg while they waited for daylight." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-SLIP-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The splice was done from shore. It runs back toward the empty line under the canopy." CR>)
  (<VERB? MOVE>
   <COND (,EBB-SLIP-5-USED <TELL "The splice takes your weight without a creak." CR>)
         (T <SETG EBB-SLIP-5-USED T> <TELL "The splice holds, and you recognise the form Kit used to tie his climbing line: it holds from either side, even where nobody can see it." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-SLIP-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The boathook hinge lets one person reach below the planks without leaning over. Its hinge is stuck half-open." CR>)
  (<VERB? OPEN>
   <COND (,EBB-SLIP-6-USED <FSET ,EBB-SLIP-6-FIX ,OPENBIT> <TELL "The hinge folds smoothly now." CR>)
         (T <SETG EBB-SLIP-6-USED T> <FSET ,EBB-SLIP-6-FIX ,OPENBIT> <TELL "You lift the joint straight. A length of wool is pressed into it, the colour of the ferry blankets rather than the keeper's coat." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-SLIP-6-FIX ,OPENBIT> <FCLEAR ,EBB-SLIP-6-FIX ,OPENBIT>
          <TELL "You close " THE ,EBB-SLIP-6-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-SLIP-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "This is a return chain. It would have rattled over the launch, behind the rescuers once they turned in." CR>)
  (<VERB? LISTEN>
   <COND (,EBB-SLIP-7-USED <TELL "The rhythm is never quite as quick as you remember." CR>)
         (T <SETG EBB-SLIP-7-USED T> <TELL "The chain repeats a double click and then a pause. There was time to count to three between the call from the ferry and this sound." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-SLIP-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The grille is not the sea gate. It protects a landward emergency release; the release was held by the pawl upstream." CR>)
  (<VERB? PUSH>
   <COND (,EBB-SLIP-8-USED <TELL "The emergency chart is still in the dry wall." CR>)
         (<NOT ,EBB-SLIP-2-USED> <TELL "The return line holds the grille shut; free its pawl under the brake canopy first." CR>)
         (T <SETG EBB-SLIP-8-USED T> <TELL "The grille slides into the dry wall. A scratch chart shows the launch crossed to the lost berth twice, not once as the official tally says." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-SLIP-8-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "The black water is visible between the bars. A sliding grille is the only dry part of the wall. Ways lead south to Wet Chain Room and west to Return Steps." CR>
  <COND (,EBB-SLIP-8-USED <TELL "The opened way runs north to Slipway Steps." CR>)
        (T <TELL "A closed connecting way runs north toward Slipway Steps." CR>)>
  <RTRUE>)>>
<ROUTINE EBB-SLIP-9-FIX-F ()
 <COND
  (<AND <VERB? GIVE> <EQUAL? ,PRSI ,EKIT>>
   <COND (,EBB-KEEPSAKE-GIVEN <TELL "Kit folds your fingers around the button again instead of taking it." CR>)
         (<NOT ,EBB-KEEPSAKE-MATCHED> <TELL "Kit looks at the thread but does not reach for it. “Find out where it belongs first.”" CR>)
         (T <SETG EBB-KEEPSAKE-GIVEN T>
            <TELL "Kit reaches for the button, then presses it back into your hand. “Keep it. It won't make the coat any heavier now.”" CR>)>)
  (<VERB? EXAMINE SEARCH> <TELL "The button is too small for a keeper's coat and has navy thread on the underside." CR>)
  (<VERB? RUB>
   <COND (,EBB-SLIP-9-USED <TELL "There is room beside it for a second button; you leave the space." CR>)
         (T <SETG EBB-SLIP-9-USED T> <TELL "You lay a finger across the thread. The rescuers found someone small enough to wear this, even if no one ever named him on the shore." CR>)>)
  (T <RFALSE>)>>

; The ticket shore
<GLOBAL EBB-FARE-1-USED <>>
<GLOBAL EBB-FARE-2-USED <>>
<GLOBAL EBB-FARE-3-USED <>>
<GLOBAL EBB-FARE-4-USED <>>
<GLOBAL EBB-FARE-5-USED <>>
<GLOBAL EBB-FARE-6-USED <>>
<GLOBAL EBB-FARE-7-USED <>>
<GLOBAL EBB-FARE-8-USED <>>
<GLOBAL EBB-FARE-9-USED <>>
<ROUTINE EBB-FARE-1-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "The lowest strip is the fare skirting. An adult could reach over it; a child had to pass a fare through the hand gap." CR>)
  (<VERB? SEARCH LOOK-INSIDE>
   <COND (,EBB-FARE-1-USED <TELL "The trim never quite sits straight at the gap." CR>)
         (T <SETG EBB-FARE-1-USED T> <TELL "Seven thumb marks bow out the lip at the gap. This was a way of paying, not of ducking a fare." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-FARE-2-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The punch makes a different shape for each child fare. A crescent is just visible in the anvil, half rubbed out." CR>)
  (<VERB? PUSH>
   <COND (,EBB-FARE-2-USED <TELL "The crescent is still clean against the dust." CR>)
         (T <SETG EBB-FARE-2-USED T> <TELL "The punch prints a crescent on the dust of the ledge. The passenger who kept the other half of that crescent had paid." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-FARE-3-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The screen let small people hear the footbridge without seeing the churning water under it." CR>)
  (<VERB? LISTEN>
   <COND (,EBB-FARE-3-USED <TELL "The shelter goes quiet when you stop counting." CR>)
         (T <SETG EBB-FARE-3-USED T> <TELL "You hear the shelter talk: two adults discussing the weather, one child counting coins without asking for help." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-FARE-4-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Each fare was once hung here by its hole; the hook kept them in the order they came aboard." CR>)
  (<VERB? SEARCH LOOK-INSIDE>
   <COND (,EBB-FARE-4-USED <TELL "The short-fare impression remains between the two longer ones." CR>)
         (<NOT ,EBB-FARE-2-USED> <TELL "The tiny crescent is hard to distinguish from damage. Test the horn punch in the booth and see its shape first." CR>)
         (T <SETG EBB-FARE-4-USED T> <TELL "One short fare was hung between two adult ones. The tear on it matches the horn punch, crescent for child, not a rip in the paper." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-FARE-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The school boat was tethered closer to shore, so small passengers could board without a leap." CR>)
  (<VERB? MOVE>
   <COND (,EBB-FARE-5-USED <TELL "The added link is a fraction brighter than the rest." CR>)
         (T <SETG EBB-FARE-5-USED T> <TELL "The chain gives exactly one link. Somebody took time to add that link so the last child aboard could reach." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-FARE-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "It counts turns rather than people. The small service gap on the side lets a keeper through without registering." CR>)
  (<VERB? TURN SPIN>
   <COND (,EBB-FARE-6-USED <TELL "The counter has a fresh wooden notch but has not told you anything it doesn't know." CR>)
         (T <SETG EBB-FARE-6-USED T> <TELL "It records your hand, then refuses the service gap. The rules never counted the person who went back to help another." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-FARE-6-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "The wooden counter ticks in a polite, nearly exhausted voice. The way leads west to School Ferry Mooring." CR>
  <COND (,EBB-FARE-4-USED <TELL "The opened way runs north to Ledge at Low Water." CR>)
        (T <TELL "A closed connecting way runs north toward Ledge at Low Water." CR>)>
  <RTRUE>)>>
<ROUTINE EBB-FARE-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "They point to the booth by the shortest dry route; none goes toward a place to hide from the collector." CR>)
  (<VERB? RUB>
   <COND (,EBB-FARE-7-USED <TELL "The shortest dry route is still easy to follow." CR>)
         (T <SETG EBB-FARE-7-USED T> <TELL "One arrow leaves a skin of slate dust: someone went over it twice and stood in the rain to make sure the last person could see it." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-FARE-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The cup catches the leak just beyond the seat kept for the last fare of the day." CR>)
  (<VERB? KNOCK>
   <COND (,EBB-FARE-8-USED <TELL "You don't knock it a second time." CR>)
         (T <SETG EBB-FARE-8-USED T> <TELL "The cup answers in the same note your kitchen mug would make if it were full. You remember Kit trying to make the two notes agree." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-FARE-9-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The corner visible in the gap looks blank; no name or amount can be read from here." CR>)
  (<VERB? MOVE>
   <COND (,EBB-FARE-9-USED <TELL "The proof is in your memory; you tuck the fragile paper back behind the rock." CR>)
         (<NOT ,EBB-FARE-4-USED> <TELL "You could ruin it pulling blind. Study the tallyhook at the landing beam to see the angle at which a short fare hangs." CR>)
         (T <SETG EBB-FARE-9-USED T> <TELL "The stub slides out dry on the innermost side. A crescent, and next to it the collector's mark for a fare paid in full." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-FARE-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "From the low-water ledge you can reach a stiff corner of a fare stub pressed between two rocks. The way leads up to Ferry Eaves." CR>
  <COND (,EBB-FARE-4-USED <TELL "The opened way runs south to Keeper's Turnstile." CR>)
        (T <TELL "A closed connecting way runs south toward Keeper's Turnstile." CR>)>
  <RTRUE>)>>

; The keeper's quarters
<GLOBAL EBB-KEEP-1-USED <>>
<GLOBAL EBB-KEEP-2-USED <>>
<GLOBAL EBB-KEEP-3-USED <>>
<GLOBAL EBB-KEEP-4-USED <>>
<GLOBAL EBB-KEEP-5-USED <>>
<GLOBAL EBB-KEEP-6-USED <>>
<GLOBAL EBB-KEEP-7-USED <>>
<GLOBAL EBB-KEEP-8-USED <>>
<GLOBAL EBB-KEEP-9-USED <>>
<ROUTINE EBB-KEEP-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The two lowest pegs have shadows of equal width. Two small coats would have dried here, neither borrowed." CR>)
  (<VERB? RUB>
   <COND (,EBB-KEEP-1-USED <TELL "The ends have lost their splinters." CR>)
         (T <SETG EBB-KEEP-1-USED T> <TELL "Both pegs have softened at the end. Kit and you used to reach up together and pretend to ring the whole house through the wood." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-KEEP-2-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The stove closes an iron sleeve around hot stone. It still has a spring, though no flame." CR>)
  (<VERB? OPEN>
   <COND (,EBB-KEEP-2-USED <FSET ,EBB-KEEP-2-FIX ,OPENBIT> <TELL "The open sleeve has finally started to cool." CR>)
         (T <SETG EBB-KEEP-2-USED T> <FSET ,EBB-KEEP-2-FIX ,OPENBIT> <TELL "A grain of warm dust falls into your palm. The keeper could keep a stone hot for an hour after the fire had died." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-KEEP-2-FIX ,OPENBIT> <FCLEAR ,EBB-KEEP-2-FIX ,OPENBIT>
          <TELL "You close " THE ,EBB-KEEP-2-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-KEEP-3-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The shuttle holds two ends of one blue thread: no patch could have been finished without putting both ends under the same stitch." CR>)
  (<VERB? MOVE>
   <COND (,EBB-KEEP-3-USED <TELL "Both loose ends hang to the floor now." CR>)
         (T <SETG EBB-KEEP-3-USED T> <TELL "You pull one end loose and the other drops. It is work abandoned in the middle, not the debris of a failed attempt." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-KEEP-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "No patch repeats. A small square of ferry blue was added before the brown square above it started to fray." CR>)
  (<VERB? OPEN>
   <COND (,EBB-KEEP-4-USED <FSET ,EBB-KEEP-4-FIX ,OPENBIT> <TELL "The corners stay on the top side, where a child could trace a name." CR>)
         (T <SETG EBB-KEEP-4-USED T> <FSET ,EBB-KEEP-4-FIX ,OPENBIT> <TELL "You lift the fold flat. The corners carry the names of two children and the date the keeper took both of them in." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-KEEP-4-FIX ,OPENBIT> <FCLEAR ,EBB-KEEP-4-FIX ,OPENBIT>
          <TELL "You close " THE ,EBB-KEEP-4-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-KEEP-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "This is the hasp on a window that once faced a painted panel, not the outside wall." CR>)
  (<VERB? OPEN>
   <COND (,EBB-KEEP-5-USED <FSET ,EBB-KEEP-5-FIX ,OPENBIT> <TELL "The little painted boat is unlit but unmistakable." CR>)
         (T <SETG EBB-KEEP-5-USED T> <FSET ,EBB-KEEP-5-FIX ,OPENBIT> <TELL "The hasp swings inward. Someone painted a boat under the catch, knowing a child would only see it while opening the window." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-KEEP-5-FIX ,OPENBIT> <FCLEAR ,EBB-KEEP-5-FIX ,OPENBIT>
          <TELL "You close " THE ,EBB-KEEP-5-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-KEEP-5-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "The round hasp gives up a pin of orange light every time it moves in the frame. The way leads down to Common Bed." CR>
  <COND (,EBB-KEEP-8-USED <TELL "The opened way runs north to Keeper's Desk." CR>)
        (T <TELL "A closed connecting way runs north toward Keeper's Desk." CR>)>
  <RTRUE>)>>
<ROUTINE EBB-KEEP-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "A heel was repaired in this clamp, but the little screw has not got all the way round." CR>)
  (<VERB? TURN SPIN>
   <COND (,EBB-KEEP-6-USED <TELL "The clamp no longer seems as small as it did." CR>)
         (T <SETG EBB-KEEP-6-USED T> <TELL "The screw lets go of a thin strip of sole. You recognise the chipped edge: it made a pause in every second step you heard on " THE ,ECAUSE ,PERIOD>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-KEEP-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The trunk has a lid and two slots so air would still reach a wet coat." CR>)
  (<VERB? OPEN>
   <COND (,EBB-KEEP-7-USED <FSET ,EBB-KEEP-7-FIX ,OPENBIT> <TELL "You have not disturbed the bundles." CR>)
         (T <SETG EBB-KEEP-7-USED T> <FSET ,EBB-KEEP-7-FIX ,OPENBIT> <TELL "Inside are two bundles, folded the same way. One is gone stiff with salt; the other can still be opened by the person who packed it." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-KEEP-7-FIX ,OPENBIT> <FCLEAR ,EBB-KEEP-7-FIX ,OPENBIT>
          <TELL "You close " THE ,EBB-KEEP-7-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-KEEP-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "It once sent kitchen heat all the way up the hollow wall. To send anything through, there would have to be warmth somewhere below." CR>)
  (<VERB? MOVE>
   <COND (,EBB-KEEP-8-USED <TELL "The damper stays open into the cooling wall." CR>)
         (<NOT ,EBB-KEEP-2-USED> <TELL "The wall is cold. Open the stone warmer in the evening room before you try to draw heat through it." CR>)
         (T <SETG EBB-KEEP-8-USED T> <TELL "Heat from the evening-room stone rises once through the wall. A line comes clear on the soot: the keeper intended both children to come home that day." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-KEEP-9-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Its screws were painted over more than once. There is room for two names if you count the gap between the screws." CR>)
  (<VERB? RUB>
   <COND (,EBB-KEEP-9-USED <TELL "The second space remains clear on the nameplate." CR>)
         (<NOT ,EBB-KEEP-8-USED> <TELL "The salt is stuck hard. The warmth from that old damper might help loosen it." CR>)
         (T <SETG EBB-KEEP-9-USED T> <TELL "You wipe away the room's salt. The second name was written by a different hand but not a less careful one." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-KEEP-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "The enameled nameplate catches a rectangle of grey light just past the edge of the desk. The way leads east to Narrow Fire Stair." CR>
  <COND (,EBB-KEEP-8-USED <TELL "The opened way runs south to Round Window Room." CR>)
        (T <TELL "A closed connecting way runs south toward Round Window Room." CR>)>
  <RTRUE>)>>

; The pantry of first aid
<GLOBAL EBB-AID-1-USED <>>
<GLOBAL EBB-AID-2-USED <>>
<GLOBAL EBB-AID-3-USED <>>
<GLOBAL EBB-AID-4-USED <>>
<GLOBAL EBB-AID-5-USED <>>
<GLOBAL EBB-AID-6-USED <>>
<GLOBAL EBB-AID-7-USED <>>
<GLOBAL EBB-AID-8-USED <>>
<GLOBAL EBB-AID-9-USED <>>
<ROUTINE EBB-AID-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The lid says only that it must be returned dry. It has no weights or measures on it." CR>)
  (<VERB? OPEN>
   <COND (,EBB-AID-1-USED <FSET ,EBB-AID-1-FIX ,OPENBIT> <TELL "You leave the dry linen folded where you found it." CR>)
         (T <SETG EBB-AID-1-USED T> <FSET ,EBB-AID-1-FIX ,OPENBIT> <TELL "The jar contains three perfectly dry linen strips. The keeper let children learn this shelf by touch, with their backs to the stove." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-AID-1-FIX ,OPENBIT> <FCLEAR ,EBB-AID-1-FIX ,OPENBIT>
          <TELL "You close " THE ,EBB-AID-1-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-AID-2-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Three marks inside the dipper measure drinking water, wash water, and an amount too small to spill in a boat." CR>)
  (<VERB? SEARCH LOOK-INSIDE>
   <COND (,EBB-AID-2-USED <TELL "The scratch is far too shallow to count as a measure." CR>)
         (T <SETG EBB-AID-2-USED T> <TELL "You find a fourth mark scratched on the handle, a child's idea of how much tea could make all three better." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-AID-3-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The box has two slats. The inner one keeps the wet salt from reaching the reserve." CR>)
  (<VERB? OPEN>
   <COND (,EBB-AID-3-USED <FSET ,EBB-AID-3-FIX ,OPENBIT> <TELL "The dry salt rasps under the slat." CR>)
         (T <SETG EBB-AID-3-USED T> <FSET ,EBB-AID-3-FIX ,OPENBIT> <TELL "The reserve side is full. Whoever fed the helpers that night used their own kitchen salt instead of waiting for the station issue." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-AID-3-FIX ,OPENBIT> <FCLEAR ,EBB-AID-3-FIX ,OPENBIT>
          <TELL "You close " THE ,EBB-AID-3-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-AID-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "One edge is doubled with sail thread. The same towel could have become a sling without cutting it." CR>)
  (<VERB? MOVE>
   <COND (,EBB-AID-4-USED <TELL "The hitch is still loose; it would take a moment to tie again." CR>)
         (T <SETG EBB-AID-4-USED T> <TELL "You open a small hitch and see that the towel was already tied to sling a left arm, the way Kit held his when he climbed home." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-AID-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "It was folded and refolded around something small with two round corners." CR>)
  (<VERB? OPEN>
   <COND (,EBB-AID-5-USED <FSET ,EBB-AID-5-FIX ,OPENBIT> <TELL "The receipt goes back between the folds." CR>)
         (T <SETG EBB-AID-5-USED T> <FSET ,EBB-AID-5-FIX ,OPENBIT> <TELL "Inside is a pressed canteen receipt for tea sent to the rescuers: they came home cold whether or not the tally recorded a rescue." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-AID-5-FIX ,OPENBIT> <FCLEAR ,EBB-AID-5-FIX ,OPENBIT>
          <TELL "You close " THE ,EBB-AID-5-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-AID-5-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "A brown wrapping lies flat against the dark wood of the cupboard. The way leads east to Towel Niche." CR>
  <COND (,EBB-AID-8-USED <TELL "The opened way runs south to Aid Washroom." CR>)
        (T <TELL "A closed connecting way runs south toward Aid Washroom." CR>)>
  <RTRUE>)>>
<ROUTINE EBB-AID-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The deep cut in it is made at a child's angle; someone has marked the place to keep fingers out of the way." CR>)
  (<VERB? RUB>
   <COND (,EBB-AID-6-USED <TELL "There is no loaf to straighten, so you don't." CR>)
         (T <SETG EBB-AID-6-USED T> <TELL "You find the nick with a fingertip and remember Kit declaring that the burnt halves were always his. Taking a turn was a pleasure here, once." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-AID-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "It contains no medicine now. The stopper was tied down for going out in a storm." CR>)
  (<VERB? LISTEN>
   <COND (,EBB-AID-7-USED <TELL "The warning rattles again, perfectly clear." CR>)
         (T <SETG EBB-AID-7-USED T> <TELL "The sound isn't glass on wood. Somebody left a pin in the vial to warn the next hand nobody had refilled it." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-AID-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The basin can be raised as a clean shelf. In that position the dry linen would stay clear of the standing water." CR>)
  (<VERB? PUSH>
   <COND (,EBB-AID-8-USED <TELL "The clean shelf is ready to use and the chalk roster is legible." CR>)
         (<NOT ,EBB-AID-1-USED> <TELL "There is no sense raising a shelf for wet linen. Check what the linen jar holds at the dry crock." CR>)
         (T <SETG EBB-AID-8-USED T> <TELL "The basin clicks upright. Under it someone chalked the help roster, and there are three ticks beyond the keeper's name." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-AID-8-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "The lifting basin is the one place the house has a tap that looks well used. Ways lead east to Medicine Recess and down to Cupboard of Loans." CR>
  <COND (,EBB-AID-8-USED <TELL "The opened way runs north to Tissue Cupboard." CR>)
        (T <TELL "A closed connecting way runs north toward Tissue Cupboard." CR>)>
  <RTRUE>)>>
<ROUTINE EBB-AID-9-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Its sleeve was sewn over a hired number, not over a person's name." CR>)
  (<VERB? SEARCH LOOK-INSIDE>
   <COND (,EBB-AID-9-USED <TELL "You can still read the little loan instruction." CR>)
         (<NOT ,EBB-AID-8-USED> <TELL "Check who had the clean shift at the aid washroom before guessing who left this canteen." CR>)
         (T <SETG EBB-AID-9-USED T> <TELL "You turn the sleeve far enough to read the keeper's note: lend it without asking the name first. Two hands took the same canteen out that night." CR>)>)
  (T <RFALSE>)>>

; The station wire
<GLOBAL EBB-WIRE-1-USED <>>
<GLOBAL EBB-WIRE-2-USED <>>
<GLOBAL EBB-WIRE-3-USED <>>
<GLOBAL EBB-WIRE-4-USED <>>
<GLOBAL EBB-WIRE-5-USED <>>
<GLOBAL EBB-WIRE-6-USED <>>
<GLOBAL EBB-WIRE-7-USED <>>
<GLOBAL EBB-WIRE-8-USED <>>
<GLOBAL EBB-WIRE-9-USED <>>
<ROUTINE EBB-WIRE-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "It is a speaking tube to the message room. A pull-cord stops it carrying a loud tone into the kitchen." CR>)
  (<VERB? LISTEN>
   <COND (,EBB-WIRE-1-USED <TELL "The tube gives the wind a throat." CR>)
         (T <SETG EBB-WIRE-1-USED T> <TELL "Two breaths come down the tube before anyone speaks. Whoever waited at the other end was listening for a name, not a warning bell." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WIRE-2-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Wet signal forms are put between two slats and left alone. An unwitnessed alteration would have to wait for the ink to dry." CR>)
  (<VERB? MOVE>
   <COND (,EBB-WIRE-2-USED <TELL "The little clause has outlasted its paper." CR>)
         (T <SETG EBB-WIRE-2-USED T> <TELL "You spread the slats. An old form has transferred only the bottom clause onto the wood: return names to shore." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WIRE-3-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The bobbin was wound backwards after the splice. The end would have carried a signal from shore into the house, not out to sea." CR>)
  (<VERB? TURN SPIN>
   <COND (,EBB-WIRE-3-USED <TELL "The backed-out winding shows where the circuit came from." CR>)
         (T <SETG EBB-WIRE-3-USED T> <TELL "You follow the end for half a turn. They could have asked the shore if all names had been counted even after they were told to stop searching." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WIRE-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The relay spring can carry a pulse if the shore feed is wound through the white bobbin correctly." CR>)
  (<VERB? WIND>
   <COND (,EBB-WIRE-4-USED <TELL "The spring is wound. Its one tiny reply was enough." CR>)
         (<NOT ,EBB-WIRE-3-USED> <TELL "This end cannot take a signal blind; follow the wire to the porcelain bobbin and set its feed." CR>)
         (T <SETG EBB-WIRE-4-USED T> <TELL "You wind it and a small finger of brass taps back. One unanswered repeat has hung in the spring since the last ferry." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WIRE-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The plate was for stamping messages in reverse, so an apprentice could take down a form without seeing the name." CR>)
  (<VERB? TURN SPIN>
   <COND (,EBB-WIRE-5-USED <TELL "The prewritten denial is still recessed in the plate." CR>)
         (T <SETG EBB-WIRE-5-USED T> <TELL "The reverse is perfectly readable when you have a reflected surface: a note was prepared saying there was no child fare that night, before anyone could have counted." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WIRE-5-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "A copper negative sits with its damaged side turned to the ceiling. The way leads south to Wire Bench." CR>
  <COND (,EBB-WIRE-4-USED <TELL "The opened way runs east to Repeater's Walk." CR>)
        (T <TELL "A closed connecting way runs east toward Repeater's Walk." CR>)>
  <COND (,EBB-PUMP-6-USED <TELL "An open passage leads down to Drain Slot." CR>)
        (T <TELL "A closed passage runs down toward Drain Slot." CR>)>
  <RTRUE>)>>

<ROUTINE EBB-WIRE-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The curved end was for hearing the wire when the grown people asked you to stay out of the way." CR>)
  (<VERB? LISTEN>
   <COND (,EBB-WIRE-6-USED <TELL "You let the horn tip away toward the floor." CR>)
         (T <SETG EBB-WIRE-6-USED T> <TELL "You hear the child scrape once at the wire, then stop. Somebody else has already lifted the receiver without telling the child." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WIRE-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "This fuse is a brace for a wet circuit. If it failed, somebody would have written the time on the notch." CR>)
  (<VERB? RUB>
   <COND (,EBB-WIRE-7-USED <TELL "There is no use running your thumb over it again." CR>)
         (T <SETG EBB-WIRE-7-USED T> <TELL "The notch is still rough. There is no mark and no break. Whatever stopped the answer, it was not a failed fuse." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WIRE-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "A receiver was kept wound only as long as someone answered: it should have recorded noise before a silence, not a deliberate reply." CR>)
  (<VERB? WIND>
   <COND (,EBB-WIRE-8-USED <TELL "The repeat has gone back into the wax, but you can remember how the voice took its breath." CR>)
         (<NOT ,EBB-WIRE-4-USED> <TELL "The receiver has no spare pulse. Wind the spring relay at the wire bench." CR>)
         (T <SETG EBB-WIRE-8-USED T> <TELL "The receiver plays the unanswered repeat: “Kit has paid, Kit has paid.” The second time, the third word starts after a sharp intake of breath." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WIRE-8-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "The wax receiver is in enough shadow to see the shallow deep marks in it. Ways lead down to Apprentice's Step and north to Signal Return." CR>
  <COND (,EBB-WIRE-4-USED <TELL "The opened way runs west to Copper Desk." CR>)
        (T <TELL "A closed connecting way runs west toward Copper Desk." CR>)>
  <RTRUE>)>>
<ROUTINE EBB-WIRE-9-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The clip holds a blind strip under its jaw. Wind or accident could never open it from this side." CR>)
  (<VERB? OPEN>
   <COND (,EBB-WIRE-9-USED <FSET ,EBB-WIRE-9-FIX ,OPENBIT> <TELL "The old answer is still caught safely under its clip." CR>)
         (<NOT ,EBB-WIRE-8-USED> <TELL "Listen for what the repeater was trying to answer before you trust the anonymous crossed-out slip." CR>)
         (T <SETG EBB-WIRE-9-USED T> <FSET ,EBB-WIRE-9-FIX ,OPENBIT> <TELL "You lift the clip to see the original answer: it was crossed out because it proved someone under age had paid and gone on board unsupervised." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-WIRE-9-FIX ,OPENBIT> <FCLEAR ,EBB-WIRE-9-FIX ,OPENBIT>
          <TELL "You close " THE ,EBB-WIRE-9-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>

; Below the floor
<GLOBAL EBB-PUMP-1-USED <>>
<GLOBAL EBB-PUMP-2-USED <>>
<GLOBAL EBB-PUMP-3-USED <>>
<GLOBAL EBB-PUMP-4-USED <>>
<GLOBAL EBB-PUMP-5-USED <>>
<GLOBAL EBB-PUMP-6-USED <>>
<GLOBAL EBB-PUMP-7-USED <>>
<GLOBAL EBB-PUMP-8-USED <>>
<GLOBAL EBB-PUMP-9-USED <>>
<ROUTINE EBB-PUMP-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "You can lift a float by the chain even when the sump is full; that was for testing the alarm without a rising flood." CR>)
  (<VERB? MOVE>
   <COND (,EBB-PUMP-1-USED <TELL "The float has dropped without a shiver." CR>)
         (T <SETG EBB-PUMP-1-USED T> <TELL "The float pops and a dry click sounds to the east. Someone had left a working alarm in this place, however many times they claimed otherwise." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-PUMP-2-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The valve lifts clear where the sump float tests the line. Its cuff would otherwise draw air and never lift water." CR>)
  (<VERB? OPEN>
   <COND (,EBB-PUMP-2-USED <FSET ,EBB-PUMP-2-FIX ,OPENBIT> <TELL "The cap is up and the leather is holding." CR>)
         (<NOT ,EBB-PUMP-1-USED> <TELL "Test the float at the sump steps; without its click you cannot tell whether this valve will hold." CR>)
         (T <SETG EBB-PUMP-2-USED T> <FSET ,EBB-PUMP-2-FIX ,OPENBIT> <TELL "The leather cuff stretches around a pocket of last year's silt. From the dry side you could have removed it in seconds." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-PUMP-2-FIX ,OPENBIT> <FCLEAR ,EBB-PUMP-2-FIX ,OPENBIT>
          <TELL "You close " THE ,EBB-PUMP-2-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-PUMP-3-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Tonight's water stands below where they reported the floor impassable. A mark above it has a different binder in the paint." CR>)
  (<VERB? RUB>
   <COND (,EBB-PUMP-3-USED <TELL "The old gauge is now the only one that looks like part of the wall." CR>)
         (T <SETG EBB-PUMP-3-USED T> <TELL "The new mark comes away powdery. Someone took a dry boot over the boards and later reported being waist-deep in water." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-PUMP-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The narrow end was bent on purpose so it could reach bolts from the dry side, without wading." CR>)
  (<VERB? MOVE>
   <COND (,EBB-PUMP-4-USED <TELL "You leave the spanner round the one bolt it fits." CR>)
         (T <SETG EBB-PUMP-4-USED T> <TELL "It moves far enough to show the bolt is still in reach. Nobody had to risk their life to keep the lower lights burning." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-PUMP-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Its stem is furred with salt. The top stamp says it should be run through the pipe with the valve raised." CR>)
  (<VERB? PUSH>
   <COND (,EBB-PUMP-5-USED <TELL "The float travels its full height easily." CR>)
         (<NOT ,EBB-PUMP-2-USED> <TELL "Raise the lift valve at the pump foot; otherwise the float's pipe is still full of trapped air." CR>)
         (T <SETG EBB-PUMP-5-USED T> <TELL "The float sinks until a line of wet wood touches your fingers. It comes back up; an empty ferry should have risen like that, too." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-PUMP-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The blind is meant to be raised from the dry route. Even more current in the sump would not make it stick." CR>)
  (<VERB? MOVE>
   <COND (,EBB-PUMP-6-USED <TELL "The line through the relief tube stays open." CR>)
         (<NOT ,EBB-PUMP-5-USED> <TELL "The float is still holding the blind's interlock. Open the lift valve and test " THE ,EBB-PUMP-5-FIX ,PERIOD>)
         (T <SETG EBB-PUMP-6-USED T> <TELL "The wall opens on a passage lit by the relief tube. The evacuation route was dry within minutes of the call." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-PUMP-7-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "The mesh catches things from the relief route: folded paper, small buttons, fingernails of wood." CR>)
  (<VERB? SEARCH LOOK-INSIDE>
   <COND (,EBB-PUMP-7-USED <TELL "The stripes are too clean to be somebody's paint from yesterday." CR>)
         (T <SETG EBB-PUMP-7-USED T> <TELL "A splinter has two blue stripes from the school ferry. The water reached a part of the house the official route doesn't mention." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-PUMP-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The painted tip reports absence of a draft, not a flood. The false gauge and this little pennant could lie together without a single forged document." CR>)
  (<VERB? RUB>
   <COND (,EBB-PUMP-8-USED <TELL "Air is still moving at the red tip." CR>)
         (T <SETG EBB-PUMP-8-USED T> <TELL "The cloth lifts in the draft now. You could use the lower passage to check the relief route without making a sound on the stairs." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-PUMP-8-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "The long telltale is red only at the end that hangs free. The way leads south to Drain Slot." CR>
  <COND (,EBB-PUMP-6-USED <TELL "The opened way runs east to Underkeep Hatch." CR>)
        (T <TELL "A closed connecting way runs east toward Underkeep Hatch." CR>)>
  <RTRUE>)>>
<ROUTINE EBB-PUMP-9-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Its seal is stuck without a draft behind it. The raised blind would let it open; someone added a thumb turn to make sure no key was needed." CR>)
  (<VERB? OPEN>
   <COND (,EBB-PUMP-9-USED <FSET ,EBB-PUMP-9-FIX ,OPENBIT> <TELL "The hatch covers no new secrets; the third lamp remains." CR>)
         (<NOT ,EBB-PUMP-6-USED> <TELL "The wall blind still cuts off the air behind the seal. Raise it at the wall aperture." CR>)
         (T <SETG EBB-PUMP-9-USED T> <FSET ,EBB-PUMP-9-FIX ,OPENBIT> <TELL "The hatch lets you look all the way along the dry relief conduit. The keeper left three lamps out: someone expected three people to come this way and two did not." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-PUMP-9-FIX ,OPENBIT> <FCLEAR ,EBB-PUMP-9-FIX ,OPENBIT>
          <TELL "You close " THE ,EBB-PUMP-9-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-PUMP-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "The salt hatch squeaks once even though the whole underkeep is moving with the sea. The way leads up to Wall Aperture." CR>
  <COND (,EBB-PUMP-6-USED <TELL "The opened way runs west to Dry Valve Porch." CR>)
        (T <TELL "A closed connecting way runs west toward Dry Valve Porch." CR>)>
  <RTRUE>)>>

; Shore witness walk
<GLOBAL EBB-WITNESS-1-USED <>>
<GLOBAL EBB-WITNESS-2-USED <>>
<GLOBAL EBB-WITNESS-3-USED <>>
<GLOBAL EBB-WITNESS-4-USED <>>
<GLOBAL EBB-WITNESS-5-USED <>>
<GLOBAL EBB-WITNESS-6-USED <>>
<GLOBAL EBB-WITNESS-7-USED <>>
<GLOBAL EBB-WITNESS-8-USED <>>
<GLOBAL EBB-WITNESS-9-USED <>>
<ROUTINE EBB-WITNESS-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The mark was cut right where shore witnesses could see a child pressing both hands to the rail." CR>)
  (<VERB? RUB>
   <COND (,EBB-WITNESS-1-USED <TELL "The cut is old, even with the surface wet." CR>)
         (T <SETG EBB-WITNESS-1-USED T> <TELL "There is salt inside the mark, not fresh wood. Kit stood here in a storm long before he was tall enough to ring the bell." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WITNESS-1-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "At the low witness rail there is a nick wide enough to fit a child's thumbnail. Ways lead east to Second Landing and west to Outside Gallery." CR>
  <COND (,EBB-WITNESS-7-USED <TELL "The opened way runs northeast to Last Walk." CR>)
        (T <TELL "A closed connecting way runs northeast toward Last Walk." CR>)>
  <RTRUE>)>>
<ROUTINE EBB-WITNESS-2-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The weights at its ends are mismatched. Someone has read it often from the left, but kept the right corner firmly closed." CR>)
  (<VERB? OPEN>
   <COND (,EBB-WITNESS-2-USED <FSET ,EBB-WITNESS-2-FIX ,OPENBIT> <TELL "The right corner keeps trying to roll shut." CR>)
         (T <SETG EBB-WITNESS-2-USED T> <FSET ,EBB-WITNESS-2-FIX ,OPENBIT> <TELL "Two names follow the keeper's on the right: not officials, just two neighbours asked to listen if the shore bell should ring again." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-WITNESS-2-FIX ,OPENBIT> <FCLEAR ,EBB-WITNESS-2-FIX ,OPENBIT>
          <TELL "You close " THE ,EBB-WITNESS-2-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WITNESS-3-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Anyone who wanted to keep a private vigil could still ask for an uninterrupted beam, using this little shutter." CR>)
  (<VERB? OPEN>
   <COND (,EBB-WITNESS-3-USED <FSET ,EBB-WITNESS-3-FIX ,OPENBIT> <TELL "The little shutter leaves room for a quiet light." CR>)
         (T <SETG EBB-WITNESS-3-USED T> <FSET ,EBB-WITNESS-3-FIX ,OPENBIT> <TELL "The mechanism makes no noise at all. The house always had a way of telling only the person who was there." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,EBB-WITNESS-3-FIX ,OPENBIT> <FCLEAR ,EBB-WITNESS-3-FIX ,OPENBIT>
          <TELL "You close " THE ,EBB-WITNESS-3-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WITNESS-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "A scarf once hung here to signal that someone had not been accounted for; the bell could call the same thing louder." CR>)
  (<VERB? MOVE>
   <COND (,EBB-WITNESS-4-USED <TELL "You have brought the red thread out to the wind." CR>)
         (T <SETG EBB-WITNESS-4-USED T> <TELL "The hook slides in its slot. The colour returns to the edge the wind could reach; it looks like work a person intends to finish." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WITNESS-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "It gathers the voice of anyone saying a name to the sea. It was not supposed to be used without a listener on the other side." CR>)
  (<VERB? LISTEN>
   <COND (,EBB-WITNESS-5-USED <TELL "The wind is a little louder than the people now." CR>)
         (T <SETG EBB-WITNESS-5-USED T> <TELL "The sea does carry names in this direction, but not loud enough to tell which were spoken willingly." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WITNESS-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "There are chalk marks near both ends. Someone waited here long enough to use the board as a record of their own breathing." CR>)
  (<VERB? RUB>
   <COND (,EBB-WITNESS-6-USED <TELL "The shorter rhythm is still there." CR>)
         (T <SETG EBB-WITNESS-6-USED T> <TELL "You rub off the newer rhythm. There is a shorter pattern under it: two people waiting, then only one, and nobody admitting one had left." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WITNESS-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The flap can be set toward land instead of sea. The unnamed neighbours would have heard better this way." CR>)
  (<VERB? TURN SPIN>
   <COND (,EBB-WITNESS-7-USED <TELL "The flap points toward the two unnamed neighbours." CR>)
         (<NOT ,EBB-WITNESS-2-USED> <TELL "Read who was asked to listen before turning the flap to a shore that may not be empty." CR>)
         (T <SETG EBB-WITNESS-7-USED T> <TELL "The ear settles in the landward notch. Someone along the shore coughs, then is very quiet to let you go on." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WITNESS-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "People who asked for privacy put the rest against the clapper and left it for the morning keeper. It did not make the loss less official." CR>)
  (<VERB? PUSH>
   <COND (,EBB-WITNESS-8-USED <TELL "The felt is still in place, dry beneath the bell wall." CR>)
         (<NOT ,EBB-WITNESS-3-USED> <TELL "You can't tell where it fits until there is quiet light through the little bone shutter." CR>)
         (T <SETG EBB-WITNESS-8-USED T> <TELL "The rest makes no sound as it steadies. A name can be kept without making somebody else repeat it." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WITNESS-9-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "There was a place for either kind of witness here. Anyone could hang their coat and stay while a name was said, or leave the peg empty." CR>)
  (<VERB? RUB>
   <COND (,EBB-WITNESS-9-USED <TELL "You leave it waiting for the morning." CR>)
         (T <SETG EBB-WITNESS-9-USED T> <TELL "It is warmer than the wall. You have carried what you know this far without deciding what the shore is owed. That choice still belongs to you." CR>)>)
  (T <RFALSE>)>>
<ROUTINE EBB-WITNESS-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "The empty peg is the only one beside the outer door at the end of the walk. The way leads north to Bell Keeper's Return." CR>
  <COND (,EBB-WITNESS-7-USED <TELL "The opened way runs southwest to Low Witness Rail." CR>)
        (T <TELL "A closed connecting way runs southwest toward Low Witness Rail." CR>)>
  <RTRUE>)>>

<ROUTINE EBB-ANNEX-HINT ()
 <COND
  (<EQUAL? ,HERE ,EBB-SLIP-1>
   <TELL "Try to push launch drum. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-SLIP-2>
   <COND (<NOT ,EBB-SLIP-1-USED> <TELL "The pawl is under load. Try taking the strain off with the launch drum at the slipway." CR>)
         (T <TELL "Try to pull launch pawl." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-SLIP-3>
   <TELL "Try to search cork float. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-SLIP-4>
   <TELL "Try to touch white peg. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-SLIP-5>
   <TELL "Try to pull spliced hawser. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-SLIP-6>
   <TELL "Try to open hinged boathook. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-SLIP-7>
   <TELL "Try to listen to dripping chain. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-SLIP-8>
   <COND (<NOT ,EBB-SLIP-2-USED> <TELL "The return line holds the grille shut; free its pawl under the brake canopy first." CR>)
         (T <TELL "Try to push sliding grille." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-SLIP-9>
   <TELL "Try to touch soaked button. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-FARE-1>
   <TELL "Try to search fare skirting. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-FARE-2>
   <TELL "Try to press horn punch. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-FARE-3>
   <TELL "Try to listen to wicker screen. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-FARE-4>
   <COND (<NOT ,EBB-FARE-2-USED> <TELL "The tiny crescent is hard to distinguish from damage. Test the horn punch in the booth and see its shape first." CR>)
         (T <TELL "Try to search lead tallyhook." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-FARE-5>
   <TELL "Try to pull short chain. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-FARE-6>
   <TELL "Try to turn wooden counter. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-FARE-7>
   <TELL "Try to rub chalk arrows. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-FARE-8>
   <TELL "Try to knock on pewter raincup. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-FARE-9>
   <COND (<NOT ,EBB-FARE-4-USED> <TELL "You could ruin it pulling blind. Study the tallyhook at the landing beam to see the angle at which a short fare hangs." CR>)
         (T <TELL "Try to pull fare stub." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-KEEP-1>
   <TELL "Try to touch bleached pegrail. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-KEEP-2>
   <TELL "Try to open stone warmer. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-KEEP-3>
   <TELL "Try to pull mending shuttle. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-KEEP-4>
   <TELL "Try to unfold folded quilt. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-KEEP-5>
   <TELL "Try to open round hasp. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-KEEP-6>
   <TELL "Try to turn sole clamp. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-KEEP-7>
   <TELL "Try to open return trunk. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-KEEP-8>
   <COND (<NOT ,EBB-KEEP-2-USED> <TELL "The wall is cold. Open the stone warmer in the evening room before you try to draw heat through it." CR>)
         (T <TELL "Try to pull feather damper." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-KEEP-9>
   <COND (<NOT ,EBB-KEEP-8-USED> <TELL "The salt is stuck hard. The warmth from that old damper might help loosen it." CR>)
         (T <TELL "Try to rub enameled nameplate." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-AID-1>
   <TELL "Try to open stoneware jar. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-AID-2>
   <TELL "Try to search graduated dipper. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-AID-3>
   <TELL "Try to open rock salt box. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-AID-4>
   <TELL "Try to pull hemmed towel. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-AID-5>
   <TELL "Try to unfold brown wrapping. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-AID-6>
   <TELL "Try to touch notched board. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-AID-7>
   <TELL "Try to listen to clinking vial. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-AID-8>
   <COND (<NOT ,EBB-AID-1-USED> <TELL "There is no sense raising a shelf for wet linen. Check what the linen jar holds at the dry crock." CR>)
         (T <TELL "Try to push lifting basin." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-AID-9>
   <COND (<NOT ,EBB-AID-8-USED> <TELL "Check who had the clean shift at the aid washroom before guessing who left this canteen." CR>)
         (T <TELL "Try to search tin canteen." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WIRE-1>
   <TELL "Try to listen to tin mouthpiece. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WIRE-2>
   <TELL "Try to pull drying rack. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WIRE-3>
   <TELL "Try to turn porcelain bobbin. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WIRE-4>
   <COND (<NOT ,EBB-WIRE-3-USED> <TELL "This end cannot take a signal blind; follow the wire to the porcelain bobbin and set its feed." CR>)
         (T <TELL "Try to wind spring relay." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WIRE-5>
   <TELL "Try to turn copper negative. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WIRE-6>
   <TELL "Try to listen to ear trumpet. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WIRE-7>
   <TELL "Try to touch shale fuse. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WIRE-8>
   <COND (<NOT ,EBB-WIRE-4-USED> <TELL "The receiver has no spare pulse. Wind the spring relay at the wire bench." CR>)
         (T <TELL "Try to wind wax receiver." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WIRE-9>
   <COND (<NOT ,EBB-WIRE-8-USED> <TELL "Listen for what the repeater was trying to answer before you trust the anonymous crossed-out slip." CR>)
         (T <TELL "Try to open outgoing clipboard." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-PUMP-1>
   <TELL "Try to pull sump chain. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-PUMP-2>
   <COND (<NOT ,EBB-PUMP-1-USED> <TELL "Test the float at the sump steps; without its click you cannot tell whether this valve will hold." CR>)
         (T <TELL "Try to open lift valve." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-PUMP-3>
   <TELL "Try to rub painted gauge. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-PUMP-4>
   <TELL "Try to pull bent spanner. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-PUMP-5>
   <COND (<NOT ,EBB-PUMP-2-USED> <TELL "Raise the lift valve at the pump foot; otherwise the float's pipe is still full of trapped air." CR>)
         (T <TELL "Try to push cedar float." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-PUMP-6>
   <COND (<NOT ,EBB-PUMP-5-USED> <TELL "The float is still holding the blind's interlock. Open the lift valve and test " THE ,EBB-PUMP-5-FIX ,PERIOD>)
         (T <TELL "Try to pull wall blind." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-PUMP-7>
   <TELL "Try to search rustling mesh. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-PUMP-8>
   <TELL "Try to touch long telltale. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-PUMP-9>
   <COND (<NOT ,EBB-PUMP-6-USED> <TELL "The wall blind still cuts off the air behind the seal. Raise it at the wall aperture." CR>)
         (T <TELL "Try to open salt hatch." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WITNESS-1>
   <TELL "Try to touch rail nick. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WITNESS-2>
   <TELL "Try to unroll rolled list. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WITNESS-3>
   <TELL "Try to open bone shutter. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WITNESS-4>
   <TELL "Try to pull red wool hook. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WITNESS-5>
   <TELL "Try to listen to hollow horn. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WITNESS-6>
   <TELL "Try to rub loose slate. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WITNESS-7>
   <COND (<NOT ,EBB-WITNESS-2-USED> <TELL "Read who was asked to listen before turning the flap to a shore that may not be empty." CR>)
         (T <TELL "Try to turn hinged ear." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WITNESS-8>
   <COND (<NOT ,EBB-WITNESS-3-USED> <TELL "You can't tell where it fits until there is quiet light through the little bone shutter." CR>)
         (T <TELL "Try to push felt rest." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,EBB-WITNESS-9>
   <TELL "Try to touch empty peg. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (T <RFALSE>)>>

<ROUTINE EBB-RETURN-DETAIL ()
 <COND
  (,EBB-SLIP-8-USED <TELL "You remember that emergency scratch chart: there were two rescue launches, neither willing to leave a child behind." CR CR>)
  (,EBB-FARE-9-USED <TELL "You remember the little crescent where a paid fare fitted into the palm of one small hand." CR CR>)
  (,EBB-WIRE-8-USED <TELL "You have heard a name carried to shore before, and can finally stop waiting for it to be repeated." CR CR>)
  (,EBB-PUMP-9-USED <TELL "You think of the third lamp left ready in the dry underkeep. Someone had known that Kit belonged among the living." CR CR>)
  (,EBB-WITNESS-7-USED <TELL "Along the old walk there are places for witnesses who may never know which of them heard you." CR CR>)
  (,EBB-KEEP-9-USED <TELL "The second name on the keeper’s desk did not look like a name that should ever have had to ask permission." CR CR>)
  (,EBB-AID-9-USED <TELL "You can picture the loan instruction in the salt cupboard: lend first, ask the name later." CR CR>)
  (T <RFALSE>)>>

<ROUTINE EBB-ANNEX-SENSE (VERB)
 <COND
  (<EQUAL? ,HERE ,EBB-SLIP-1 ,EBB-SLIP-2 ,EBB-SLIP-3 ,EBB-SLIP-4 ,EBB-SLIP-5 ,EBB-SLIP-6 ,EBB-SLIP-7 ,EBB-SLIP-8 ,EBB-SLIP-9>
   <COND (<EQUAL? .VERB ,V?LISTEN> <TELL "The line takes up slack with one short sigh, not the many sounds a boat would make." CR>)
         (T <TELL "Tar warms briefly beside the wet rope." CR>)>)
  (<EQUAL? ,HERE ,EBB-FARE-1 ,EBB-FARE-2 ,EBB-FARE-3 ,EBB-FARE-4 ,EBB-FARE-5 ,EBB-FARE-6 ,EBB-FARE-7 ,EBB-FARE-8 ,EBB-FARE-9>
   <COND (<EQUAL? .VERB ,V?LISTEN> <TELL "Water slaps under the planks. The footbridge answers with the same hollow note a second later." CR>)
         (T <TELL "Cold iron and washed-out paper, with a little old varnish under both." CR>)>)
  (<EQUAL? ,HERE ,EBB-KEEP-1 ,EBB-KEEP-2 ,EBB-KEEP-3 ,EBB-KEEP-4 ,EBB-KEEP-5 ,EBB-KEEP-6 ,EBB-KEEP-7 ,EBB-KEEP-8 ,EBB-KEEP-9>
   <COND (<EQUAL? .VERB ,V?LISTEN> <TELL "Deep in the wall a cooling pipe ticks, the sound of a room getting emptier by degrees." CR>)
         (T <TELL "Cedar and wool damp only at the corners." CR>)>)
  (<EQUAL? ,HERE ,EBB-AID-1 ,EBB-AID-2 ,EBB-AID-3 ,EBB-AID-4 ,EBB-AID-5 ,EBB-AID-6 ,EBB-AID-7 ,EBB-AID-8 ,EBB-AID-9>
   <COND (<EQUAL? .VERB ,V?LISTEN> <TELL "A vessel has been left to dry somewhere. One drip finds it and another misses." CR>)
         (T <TELL "Stone dust, table salt and the faint sweetness of dry linen." CR>)>)
  (<EQUAL? ,HERE ,EBB-WIRE-1 ,EBB-WIRE-2 ,EBB-WIRE-3 ,EBB-WIRE-4 ,EBB-WIRE-5 ,EBB-WIRE-6 ,EBB-WIRE-7 ,EBB-WIRE-8 ,EBB-WIRE-9>
   <COND (<EQUAL? .VERB ,V?LISTEN> <TELL "A dry tick passes along the wire and does not bring a name with it." CR>)
         (T <TELL "Warm wax under the smell of the rain that got in." CR>)>)
  (<EQUAL? ,HERE ,EBB-PUMP-1 ,EBB-PUMP-2 ,EBB-PUMP-3 ,EBB-PUMP-4 ,EBB-PUMP-5 ,EBB-PUMP-6 ,EBB-PUMP-7 ,EBB-PUMP-8 ,EBB-PUMP-9>
   <COND (<EQUAL? .VERB ,V?LISTEN> <TELL "There is a low wet gulp from below the floor. The open dry path is always quieter." CR>)
         (T <TELL "A sweet trace of cedar ends where the water reaches the metal." CR>)>)
  (<EQUAL? ,HERE ,EBB-WITNESS-1 ,EBB-WITNESS-2 ,EBB-WITNESS-3 ,EBB-WITNESS-4 ,EBB-WITNESS-5 ,EBB-WITNESS-6 ,EBB-WITNESS-7 ,EBB-WITNESS-8 ,EBB-WITNESS-9>
   <COND (<EQUAL? .VERB ,V?LISTEN> <TELL "From this side of the house the sea is just loud enough to hear the pauses between gusts." CR>)
         (T <TELL "Wind has taken everything out of the air except cold salt." CR>)>)
  (T <TELL "Nothing changes while you stand still." CR>)>>

;"The button is the one small thing you may take off the rescue shore.
  Either reading of the bell is still possible with it in any room."
<GLOBAL EBB-KEEPSAKE-MATCHED <>>
<GLOBAL EBB-KEEPSAKE-GIVEN <>>

<SYNTAX COMPARE OBJECT (HELD CARRIED HAVE) WITH OBJECT (ON-GROUND IN-ROOM) = V-EBB-COMPARE>

<ROUTINE V-EBB-COMPARE ()
 <COND
  (<NOT <EQUAL? ,PRSO ,EBB-SLIP-9-FIX>> <TELL "You have no reason to fit those two things together." CR>)
  (<NOT <EQUAL? ,PRSI ,EBB-KEEP-9-FIX>> <TELL "The small button might mean more against the clear edge of a keeper's nameplate." CR>)
  (<NOT ,EBB-KEEP-9-USED> <TELL "Salt still covers the place a second name would go. Clear it carefully first." CR>)
  (,EBB-KEEPSAKE-MATCHED <TELL "The blue thread still matches the little unpainted part of the nameplate." CR>)
  (T <SETG EBB-KEEPSAKE-MATCHED T>
   <TELL "The thread lies exactly in the second screw hole. The keeper had put aside the nameplate and an extra button for the small coat he still expected to mend. You keep the button." CR>)>>

<ROUTINE EBB-BUTTON-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
  <TELL "The edge of each step is round where the launch dragged home.">
  <COND (<IN? ,EBB-SLIP-9-FIX ,HERE> <TELL " A soaked button is on the stones by a shallow socket.">)
        (T <TELL " A round impression is all that is left in the socket.">)>
  <TELL " The way leads east to Launch Boundary." CR>
  <COND (,EBB-SLIP-8-USED <TELL "An open passage leads northeast to Ferry Eaves." CR>)
        (T <TELL "A closed passage runs northeast toward Ferry Eaves." CR>)>
  <RTRUE>)>>

<ROUTINE EBB-FARE-8-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "It takes a long time for water to find the pewter raincup under the old ferry eaves. Ways lead west to Shore Run and down to Ledge at Low Water." CR>
  <COND (,EBB-SLIP-8-USED <TELL "An open passage leads southwest to Return Steps." CR>)
        (T <TELL "A closed passage runs southwest toward Return Steps." CR>)>
  <RTRUE>)>>

<ROUTINE EBB-PUMP-7-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "In the drain slot the rustling mesh makes a lighter noise than water. Ways lead east to Float Chamber and north to Dry Valve Porch." CR>
  <COND (,EBB-PUMP-6-USED <TELL "An open passage leads up to Copper Desk." CR>)
        (T <TELL "A closed passage runs up toward Copper Desk." CR>)>
  <RTRUE>)>>
