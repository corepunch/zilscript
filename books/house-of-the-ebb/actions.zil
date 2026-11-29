<SYNTAX SHOW OBJECT (HAVE) TO OBJECT (FIND ACTORBIT) (IN-ROOM) = V-EBB-SHOW>

<ROUTINE V-VERSION ()
 <TELL "House of the Ebb|Studio Null, 2026|Release " N ,RELEASEID CR>>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T)) <TELL "There is no score and no deadline." CR>>

<ROUTINE GO ()
 <V-VERSION> <CRLF>
 <SETG COMPACT-ROOM-LISTS T> <SETG HERE ,CAUSEWAY> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <TELL "You have come home to the tide-house, the old ferry-keeper's house out on the rocks, for the first time in nine winters. Your younger brother Kit promised he would wait for you on the causeway, and tonight he was there, just as he said, his boots ringing on the stones exactly like yours. No one has kept the house since the last ferry was lost. Yet a light is burning in its window." CR CR> <TELL D ,HERE CR>
 <V-LOOK> <MAIN-LOOP> <AGAIN>>

<SYNTAX HINT = V-BOOK-HINT>
<SYNTAX LISTEN = V-EBB-LISTEN>
<SYNTAX SMELL = V-EBB-SMELL>

<ROUTINE V-EBB-LISTEN ()
 <COND (<EQUAL? ,HERE ,CAUSEWAY> <PERFORM ,V?LISTEN ,ECAUSE>)
       (<EQUAL? ,HERE ,HALL> <PERFORM ,V?LISTEN ,ESTAIRS>)
       (<EQUAL? ,HERE ,KITCHEN> <TELL "There is a little tick from the range, the sound iron makes when a fire has just gone out." CR>)
       (<EQUAL? ,HERE ,OFFICE> <TELL "The tally sheet's bottom corner ticks against its board. It sounds like someone waiting to be counted." CR>)
       (<EQUAL? ,HERE ,LANTERN-LANDING> <TELL "You listen for a drip. None of the water ever falls." CR>)
       (<EQUAL? ,HERE ,LANTERN> <PERFORM ,V?LISTEN ,ESHUT>)
       (<EQUAL? ,HERE ,GALLERY> <PERFORM ,V?LISTEN ,EGALLERY>)
       (T <EBB-ANNEX-SENSE ,V?LISTEN>)>
 <RTRUE>>

<ROUTINE V-EBB-SMELL ()
 <COND (<EQUAL? ,HERE ,CAUSEWAY> <PERFORM ,V?SMELL ,ESEA>)
       (<EQUAL? ,HERE ,HALL> <PERFORM ,V?SMELL ,EBENCH>)
       (<EQUAL? ,HERE ,KITCHEN> <PERFORM ,V?SMELL ,ERANGE>)
       (<EQUAL? ,HERE ,OFFICE> <PERFORM ,V?SMELL ,ETALLY>)
       (<EQUAL? ,HERE ,LANTERN-LANDING> <PERFORM ,V?SMELL ,EWATER>)
       (<EQUAL? ,HERE ,LANTERN> <TELL "Salt has dried on the window frames, but the glass smells warm, like the inside of a lamp." CR>)
       (<EQUAL? ,HERE ,GALLERY> <TELL "The wind smells of seaweed where it enters the gallery and of wet iron where it leaves." CR>)
       (T <EBB-ANNEX-SENSE ,V?SMELL>)>
 <RTRUE>>
<SYNTAX TURN OBJECT = V-SPIN>

<ROUTINE V-BOOK-HINT ()
 <COND (<EBB-ANNEX-HINT> <RTRUE>)>
 <COND (<NOT ,MUG-SEEN> <TELL "Look at the mug in the kitchen." CR>) (<NOT ,TALLY-READ> <TELL "Read the tally sheet in the office." CR>) (<NOT ,PLATE-READ> <TELL "Read the signal plate on the landing." CR>) (<NOT <FSET? ,ESHUT ,OPENBIT>> <TELL "Open the shutter in the lantern room." CR>) (<NOT ,LENS-READY> <TELL "Turn the lens in the lantern room." CR>) (T <TELL "On the gallery, ring the bell or pull the brake." CR>)>>

<ROUTINE CAUSEWAY-F (RARG)
 <COND (<AND <EQUAL? .RARG ,M-ENTER> <NOT ,LENS-READY>> <MOVE ,EKIT ,CAUSEWAY> <RFALSE>)
  (<EQUAL? .RARG ,M-LOOK> <TELL "You are on the causeway, a raised stone road across the tidal flats that the sea covers twice a day. Seaweed has dried into the mortar between the stones in little commas, and the water sucks at them on either side.">
 <COND (,LENS-READY <TELL " Only your own boots answer the stones now.">)
       (T <TELL " Kit walks a pace behind you, close enough to touch.">)>
 <TELL " Ahead to the north stands the tide-house where you grew up, and someone has left a light burning in a house that has never had electricity." " To the west the old slipway steps are still out of the water, and east the ticket footbridge gives against the tide. Between two stones to the south, a tongue of dry pebbles reaches into the channel." CR>)>>

<ROUTINE HALL-F (RARG)
 <COND (<AND <EQUAL? .RARG ,M-ENTER> <NOT ,LENS-READY> <NOT <IN? ,EKIT ,HALL>>>
        <MOVE ,EKIT ,HALL>
        <TELL "Kit sets his bag beside the bench." CR>
        <RFALSE>)
  (<EQUAL? .RARG ,M-LOOK> <TELL "This is the waiting hall, where ferry passengers once sat out the weather until the boat came. Rain has blown in through a broken pane and settles in the crease of a long wooden bench.">
 <COND (<IN? ,EKIT ,HALL> <TELL " Your brother Kit stands by the bench, watching rainwater creep toward his bag.">)
       (T <TELL " Kit's bag is gone, but the bench is dry where it sat.">)>
 <TELL " Stairs lead north and up into the house, and from them comes the sound of a boot being set down very carefully. The cold kitchen is to the west, and the tally office, which smells of vinegar, is to the east. The causeway is back to the south." " The keeper’s half landing is off to the northwest. A model boat on a high bracket marks the pattern alcove to the northeast." CR>)>>

<ROUTINE KITCHEN-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "In the kitchen, a strip of moonlight crosses the black iron range where there used to be a fire. One small white child's mug sits on the ledge, clean around the lip; the rest of the shelf is furred with dust. The hall, a little warmer, is back to the east." " The dry crock is around the pantry corner to the west." CR>)>>

<ROUTINE OFFICE-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "This is the tally office, where the keeper counted every passenger out on the ferry and every passenger back. It smells sharply of vinegar, and the damp has got into everything. An old tally sheet is pinned to a board on the wall, its corners curled with damp. The hall is back to the west." " The message arch in the wire wing is east. A step north leads to the old sight window." CR>)>>

<ROUTINE EBB-LANTERN-LANDING-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "You are on the landing at the top of the stairs. Drops of water are creeping UP the wall here, one bead at a time, against all sense. A brass signal plate of instructions is screwed to the wall. The stairs go back down to the hall to the south, and a short ladder climbs up to the lantern room." " The old sump steps go into the underfloor works to the east." CR>)>>

<ROUTINE LANTERN-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "This is the lantern room at the top of the house, a small glass room built to signal the ferry. In the middle stands the great signal lens, and it turns the rain on the windows violet.">
 <COND (<FSET? ,ESHUT ,OPENBIT> <TELL " The narrow shutter in the seaward wall stands open to the wind.">)
       (T <TELL " A narrow shutter in the seaward wall is shut tight against the sea.">)>
 <COND (,LENS-READY <TELL " The lens holds its beam on one empty place out on the water, for a boat that never came back.">)>
 <TELL " You can climb back down to the landing, and the outside gallery runs off to the east." CR>)>>

<ROUTINE GALLERY-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "You are on the outside gallery, a narrow walkway that runs around the top of the house under a little roof. The wind up here sounds almost homely, like someone humming to themselves in the next room. A brass witness bell hangs just within reach.">
 <COND (,LENS-READY
        <COND (<FSET? ,EBELL ,TOUCHBIT> <TELL " Kit stands beside the bell, his hand off the clapper brake.">)
              (<FSET? ,EBRAKE ,TOUCHBIT> <TELL " Kit stands beside you instead of looking out to the shore. His hand lies still beside the brake.">)
              (T <TELL " Beside it stands Kit, his thumb resting on the bell's clapper brake.">)>)>
 <TELL " The lantern room is back to the west." " Farther east, the walk goes past the low witness rail." CR>)>>

<ROUTINE EBENCH-F ()
 <COND
  (<VERB? EXAMINE> <TELL "A long wooden bench, worn shiny at both ends. Nobody sat in the middle unless a whole family was waiting for the boat." CR>)
  (<VERB? CLIMB-ON CLIMB-FOO> <TELL "You sit at one end. After a moment you notice you have left room at the other end, the way you always did." CR>)
  (<VERB? RUB> <TELL "The wood is damp all along, except for one dry patch where Kit's bag was set down." CR>)
  (<VERB? LOOK-UNDER> <TELL "Dust, a dead moth, and a child's chalk mark showing how far the tide once came in." CR>)
  (<VERB? SMELL> <TELL "Wet wood and tar, the smell of every winter you spent waiting here." CR>)
  (<VERB? TAKE MOVE> <TELL "It is fixed to the floor, so that the storms couldn't throw it about." CR>)>>

<ROUTINE EKIT-F ()
 <COND
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,EBB-SIGHT-CARD>>
   <COND (,EBB-SIGHT-SHARED
          <TELL "Kit presses his thumb against his forefinger, leaving a seam no wider than the crease on the old card. “One light. You can be sure about that without being sure about everything else.”" CR>)
         (T <TELL "“There was a second light,” Kit says. He turns one hand halfway over, as if he were still holding the card. “I couldn't tell if it was mine. Try it in the sight hood, the way we used to.”" CR>)>
   <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,ETALLY>>
   <COND (,TALLY-READ
          <TELL "Kit makes the sound he used to make when a knot wouldn't come undone. “I thought you'd say I was there when the keeper asked. I couldn't answer for you.” He gives you a little time before he looks at you again." CR>)
         (T <TELL "Kit rolls the seam of his sleeve between two fingers. “Read what was written before you ask me what was meant.”" CR>)>
   <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)
  (<VERB? EXAMINE TELL>
   <COND (<AND ,LENS-READY <FSET? ,EBELL ,TOUCHBIT>>
          <TELL "Kit looks at the lamps ashore. “Don't tell them I wasn't scared,” he says. “I was. I went anyway.”" CR>)
         (<AND ,LENS-READY <FSET? ,EBRAKE ,TOUCHBIT>>
          <TELL "He listens without looking up. “You don't have to wait for somebody ashore to answer. I can hear you from here.”" CR>)
         (,LENS-READY <TELL "Kit's coat is soaked through, though the gallery has a roof. “You don't have to make it pretty,” he says. “You only have to say what happened.” You cannot remember him coming up the stairs." CR>)
    (,TALLY-READ <TELL "Kit still looks nineteen, in his old oilskin coat. “They don't erase everyone's name,” he says. “Just the ones they think nobody will ask for.”" CR>)
    (T <TELL "Kit still looks nineteen, in his old oilskin coat, rain beaded on the collar. “You promised you wouldn't disappear on me again,” he says. Strange: you had always remembered that promise as one he made to you." CR>)>)
  (<VERB? RUB> <TELL "You reach for his sleeve. He moves at just that moment, as he always did, and your hand closes on cold air." CR>)
  (<VERB? LISTEN> <TELL "Under the rain you can hear the buckle on his boot, and nothing else. Not even his breathing." CR>)
  (<VERB? SMELL> <TELL "Wet oilskin and seawater, as though he has just come in off the boat." CR>)
  (<VERB? KISS> <TELL "He ducks his head away, embarrassed, like when he was small." CR>)
  (<VERB? HELLO> <TELL "“Hello yourself,” Kit says, as though you had only been gone an hour." CR>)
  (<VERB? FOLLOW> <TELL "He is right beside you. He always has been, tonight." CR>)
  (<VERB? TAKE PUSH MOVE> <TELL "You put a hand out to steer him, and somehow he is already a step to one side." CR>)
  (<VERB? ATTACK KICK> <TELL "You haven't hit your brother since you were twelve, and you're not starting tonight." CR>)>>

<ROUTINE EMUG-F ()
 <COND
  (<VERB? EXAMINE SEARCH READ LOOK-UNDER> <SETG MUG-SEEN T> <TELL "The white glaze is chipped where Kit always knocked his teeth on it. Someone has scraped his initials off the side. But under the handle, where no one else would think to look, he scratched them in again himself: K. R." CR>)
  (<VERB? TAKE> <TELL "You lift it, and then set it back exactly on its clean ring. It belongs on that ledge." CR>)
  (<VERB? SMELL> <TELL "Faintly, impossibly, of warm cocoa." CR>)
  (<VERB? RUB> <TELL "The lip is smooth and slightly warm, as if it has only just been put down." CR>)
  (<VERB? LOOK-INSIDE> <TELL "It is empty, dry and clean. No dust has settled in it in nine winters." CR>)
  (<VERB? KNOCK> <TELL "You tap the glaze. Two notes answer: one from the mug, and a fainter one from the wall behind the ledge." CR>)
  (<VERB? DRINK DRINK-FROM> <TELL "There is nothing in it, and it isn't yours." CR>)>>

<ROUTINE ERANGE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "A black iron range, the heart of the house once. No fire has burned in it for years. On the ledge above it, the keeper kept the family's cups; only one is left." CR>)
  (<VERB? OPEN LOOK-INSIDE> <TELL "The oven door creaks open on old ash and nothing else. You push it shut again." CR>)
  (<VERB? CLOSE> <TELL "The oven door is already shut on its cold ash." CR>)
  (<VERB? RUB> <TELL "Stone cold. Your fingers come away grey with soot." CR>)
  (<VERB? SMELL> <TELL "Old soot, and very faintly, burnt toast. Kit always burnt the toast." CR>)
  (<VERB? LIGHT> <TELL "There is no coal, and no one has brought any in years." CR>)>>

<ROUTINE ETALLY-F ()
 <COND
  (<VERB? EXAMINE READ SEARCH> <SETG TALLY-READ T> <TELL "The sheet records the ferry's last crossing. Three names went out on the boat, and only two were counted back. The keeper did not count the third; he struck the line out instead. In the margin, in your own handwriting, are the words “I said the third was never there.” Under the struck line, the initials K. R. can still be made out." CR>)
  (<VERB? LOOK-BEHIND LOOK-UNDER>
   <SETG TALLY-READ T>
   <TELL "You lift a loose corner without pulling out the pins. On the back the keeper's first two entries stand out like seams. Under the hard stroke through the third you feel the two small letters he wrote first: K. R. The margin has the marks of a different hand. You know its first looping I; you were old enough to write it and old enough to know what you meant: “I said the third was never there.”" CR>)
  (<VERB? RUB> <TELL "Under your fingertip the struck-out line is rough, where someone scrubbed at it with vinegar to lift the ink." CR>)
  (<VERB? SMELL> <TELL "Vinegar, strongest of all on the third line." CR>)
  (<VERB? TAKE MOVE> <TELL "It is pinned fast to its board, and you don't want to carry it." CR>)
  (<VERB? DESTROY> <TELL "You tore enough out of this house nine winters ago." CR>)>>

<ROUTINE EPLATE-F ()
 <COND
  (<VERB? EXAMINE READ> <SETG PLATE-READ T> <TELL "Instructions for a search at sea, stamped in brass. OPEN the seaward shutter. TURN the lens until it holds the missing berth, the place where the lost boat should be, in its light. Then, on the gallery, RING the bell to call the shore as witnesses, or PULL the brake to keep a private vigil instead. NEVER sound the bell into an unlit sea." CR>)
  (<VERB? RUB> <TELL "The letters are worn smooth beside TURN, as if many fingers rested there before doing it." CR>)
  (<VERB? SMELL> <TELL "Brass polish. Someone has been keeping it bright." CR>)
  (<VERB? TAKE MOVE> <TELL "It is screwed firmly to the wall." CR>)>>

<ROUTINE EWATER-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Drops of water gather at the foot of the wall and creep upward, slow as snails, until they vanish into the ceiling, toward the lantern room." CR>)
  (<VERB? RUB> <TELL "Cold. When you touch your finger to your tongue it tastes of salt: sea water, not rain." CR>)
  (<VERB? SMELL> <TELL "It smells of the sea at the turn of the tide." CR>)
  (<VERB? TAKE> <TELL "The drop runs out from under your finger and keeps climbing." CR>)>>

<ROUTINE ESHUT-F ()
 <COND
  (<VERB? EXAMINE> <COND (<FSET? ,ESHUT ,OPENBIT> <TELL "The shutter is wedged open. Beyond it there is only the dark sea, waiting for a light." CR>)
    (T <TELL "A narrow iron shutter in the seaward wall, held flush with its frame by a simple catch. Nothing is locked; it only needs opening." CR>)>)
  (<VERB? OPEN> <COND (<FSET? ,ESHUT ,OPENBIT> <TELL "It is already open." CR>)
    (T <FSET ,ESHUT ,OPENBIT> <TELL "You lift the catch and swing the shutter out. The wind steps into the room like somebody late for dinner. It smells of Kit's wet coat." CR>)>)
  (<VERB? CLOSE> <COND (,LENS-READY <TELL "The light needs the sea now. You leave the shutter open." CR>)
    (<FSET? ,ESHUT ,OPENBIT> <FCLEAR ,ESHUT ,OPENBIT> <TELL "The wind has to wait outside again." CR>)
    (T <TELL "It is already closed." CR>)>)
  (<VERB? KNOCK> <COND (<FSET? ,ESHUT ,OPENBIT> <TELL "There is nothing to knock on but wind." CR>)
    (T <TELL "The iron rings dully. Outside, a loose bolt rattles once in reply." CR>)>)
  (<VERB? LISTEN> <COND (<FSET? ,ESHUT ,OPENBIT> <TELL "The sea, very close, breathing in and out against the rocks." CR>)
    (T <TELL "The wind presses against it from outside, like someone leaning on a door." CR>)>)
  (<VERB? RUB> <TELL "Cold iron with a crust of salt. The catch moves easily under your thumb." CR>)>>

<ROUTINE ELENS-F ()
 <COND
  (<VERB? EXAMINE> <TELL "The signal lens is a great ring of violet glass, turned by hand by a finger-shaped hollow in its rim. Instead of compass points, the rim is marked with the ferry's berths, the places out on the water where each boat should be. The maker cut one extra notch at the very end." CR>)
  (<VERB? TURN SPIN> <COND (,LENS-READY <TELL "You won't turn it away now. That would erase his name a second time." CR>)
    (<NOT <FSET? ,ESHUT ,OPENBIT>> <TELL "The beam breaks on the closed shutter. The light needs somewhere to go first." CR>)
    (<OR <NOT ,MUG-SEEN> <NOT ,TALLY-READ> <NOT ,PLATE-READ>>
     <TELL "You turn it a notch, then stop. Which berth was left empty? You don't know yet. The signal instructions on the landing, and the records and keepsakes in the rooms below, would tell you; a lucky turn won't." CR>)
    (T <SETG LENS-READY T> <FCLEAR ,EBRAKE ,INVISIBLE> <MOVE ,EKIT ,GALLERY> <REMOVE ,EBAG>
     <TELL "You turn the glass to the extra notch at the end of the rim. The beam swings out over the water and settles on an empty berth, where no boat is. On the stair below you hear the boot buckle you heard on the causeway, and you realize Kit is no longer with you. Out on the gallery to the east, someone is calling his name in your voice." CR>)>)
  (<VERB? RUB> <TELL "The glass is warm, as if a light were already burning inside it." CR>)
  (<VERB? LISTEN> <TELL "Your ear catches a sustained note from the glass. It is the note the ferryman used to hum while he wound the lamp." CR>)
  (<VERB? LOOK-INSIDE> <TELL "Through the violet glass, the rain on the windows looks like a crowd of small, waiting lights." CR>)
  (<VERB? TAKE MOVE> <TELL "It weighs more than you do, and it only turns." CR>)>>

<ROUTINE EBELL-F ()
 <COND
  (<VERB? EXAMINE> <TELL "A brass bell bolted to its bracket, with a long clapper worn bright where hands have reached for it. The keeper rang it to call people from the shore to come and witness a search." CR>)
  (<VERB? TAKE> <TELL "It is bolted to the house. You could ring it here." CR>)
  (<VERB? RING> <COND (<NOT ,LENS-READY> <TELL "Not into a dark sea. Light the missing berth with the lens first; the lantern room is back to the west." CR>)
    (T <SETG EBB-ENDING T> <EBB-RETURN-DETAIL> <EBB-SIGHT-CODA> <EBB-DRIFT-CODA>
       <COND (<FSET? ,EBELL ,TOUCHBIT> <TELL "You leave out the words you used to make a frightened boy sound like a different boy." CR CR>)>
       <TELL "The first note is ugly. The second wakes a light across the water. Between the second note and the third you shout, “Kit Rook was aboard! I let you write him out.” You stay on the gallery until the first lantern ashore turns this way. Someone on shore will have to open the tally and find the space where his name was scraped away." CR CR "THE END: THE SHORE HEARS" CR> <FINISH>)>)
  (<VERB? RUB> <TELL "The brass is wet and cold, and it hums under your hand with the wind." CR>)
  (<VERB? LISTEN> <TELL "Even unrung, the bell gives off a faint, high note as the wind crosses its mouth." CR>)
  (<VERB? KNOCK>
   <TELL "You tap it with a knuckle. It answers with a small sound, too small to carry, that dies away into the rain." CR>
   <COND (<AND ,LENS-READY <NOT <FSET? ,EBELL ,TOUCHBIT>>>
          <FSET ,EBELL ,TOUCHBIT> <FCLEAR ,EBRAKE ,TOUCHBIT>
          <TELL "Kit takes his hand off the brake. “It doesn't have to go so far that they all hear,” he says. “One person turning round would do.”" CR>)>
   <RTRUE>)>>

<ROUTINE EBRAKE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "A brass brake that draws the clapper back from the bell and holds it there. With the bell silenced, no one ashore would hear anything, but no one here would have to wait for an answer either. It is a way to keep watch in private." CR>)
  (<VERB? MOVE PULL> <COND (,LENS-READY <SETG EBB-ENDING T>
   <EBB-RETURN-DETAIL> <EBB-SIGHT-CODA> <EBB-DRIFT-CODA>
   <COND (<FSET? ,EBRAKE ,TOUCHBIT> <TELL "You turn toward Kit, not toward the dark windows on the shore." CR CR>)>
   <TELL "You draw the clapper back and hold it. In the silence where the bell would have rung, you say his name, once. The lens holds its light on the empty berth until morning. You will carry his name back over the causeway yourself, without asking the shore to witness it. To take his memory home is not to leave him here." CR CR "THE END: THE LIGHT STAYS" CR> <FINISH>) (T <TELL "The light must be ready first." CR>)>)
  (<VERB? RUB>
   <COND (<NOT ,LENS-READY> <TELL "The cold runs from the brass into your fingers." CR>)
         (<FSET? ,EBRAKE ,TOUCHBIT> <TELL "Kit keeps his hand by yours. The brass is still cold." CR>)
         (T <FSET ,EBRAKE ,TOUCHBIT> <FCLEAR ,EBELL ,TOUCHBIT>
            <TELL "You put a finger against the brake without drawing it. Kit puts his hand near yours, not on it. “If you want to say it to me first, I'll stay,” he says." CR>)>
   <RTRUE>)
  (<VERB? LISTEN> <TELL "The clapper just brushes the brake in the wind. There is a sound of teeth almost closing." CR>)>>

<ROUTINE ECAUSE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Big square stones, green at the edges, with dried seaweed curled in the mortar between them. You and Kit used to race the tide along here." CR>)
  (<VERB? RUB> <TELL "The stones are slick and cold. The seaweed crackles under your fingers like old paper." CR>)
  (<VERB? LISTEN>
   <COND (,LENS-READY <TELL "Your boots on the stones, the sea on either side. This time, when you stop, there is no second set of steps to stop with you." CR>)
         (T <TELL "Your boots on the stones, the sea on either side, and once, just behind you, a second pair of boots keeping step." CR>)>)>>

<ROUTINE ESEA-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Black water on both sides of the causeway, flat as a slate. Far out, where the ferry used to cross, nothing moves at all." CR>)
  (<VERB? LISTEN> <TELL "It sucks and sighs at the stones, patient, the way it always did." CR>)
  (<VERB? SMELL> <TELL "Salt and weed and cold. The smell of home." CR>)
  (<VERB? SWIM DRINK THROUGH> <TELL "Not tonight. Not here." CR>)>>

<ROUTINE EHOUSE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "The tide-house stands on its rock at the end of the causeway, tall and narrow, with the glass lantern room on top. One window is lit, a steady yellow light, though no one has kept the house for years." CR>)
  (<VERB? LISTEN> <TELL "From here you can hear nothing but the sea. The light doesn't flicker." CR>)
  (<VERB? THROUGH> <DO-WALK ,P?NORTH> <RTRUE>)
  (<VERB? KNOCK> <TELL "You knock on the windward wall. A shutter somewhere upstairs lifts and drops." CR>)>>

<ROUTINE EPANE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "One pane of the hall window is broken, and rain comes in through it in little gusts. Someone has stuffed a rag into the corner of the frame, years ago." CR>)
  (<VERB? RUB> <TELL "The broken edge is worn smooth, like sea glass." CR>)
  (<VERB? LISTEN> <TELL "The wind whistles through the gap on a single low note." CR>)>>

<ROUTINE EBAG-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Kit's old canvas kit bag, the one he took on the ferry. It is soaked dark, though it has been under a roof since you arrived." CR>)
  (<VERB? OPEN SEARCH LOOK-INSIDE TAKE MOVE> <COND (<IN? ,EKIT ,HALL> <TELL "Kit puts his hand flat on the bag before you can touch it. “Not yet,” he says." CR>)
    (T <TELL "You glance toward the door, half expecting Kit to stop you. He doesn't, and still you leave the bag alone. It is his to open." CR>)>)
  (<VERB? SMELL> <TELL "Wet canvas and seawater." CR>)
  (<VERB? LISTEN> <TELL "Water drips from the strap, but you never hear it hit the floor." CR>)>>

<ROUTINE ESTAIRS-F ()
 <COND
  (<VERB? EXAMINE>
   <COND (<EQUAL? ,HERE ,HALL> <TELL "Steep wooden stairs, worn hollow in the middle. The landing at the top is in shadow." CR>)
         (T <TELL "The wooden stairs drop to the hall to the south. The separate iron ladder takes you up." CR>)>)
  (<VERB? LISTEN> <TELL "A boot, set down very carefully, on a stair you cannot see. Then nothing." CR>)
  (<VERB? CLIMB-FOO CLIMB-ON CLIMB-UP CLIMB-DOWN>
   <COND (<EQUAL? ,HERE ,HALL>
          <COND (<VERB? CLIMB-DOWN> <TELL "From here the stairs only go up, to the landing." CR>)
                (T <DO-WALK ,P?NORTH>)>)
         (<VERB? CLIMB-UP> <TELL "The stairs go back to the hall. To go higher, use " THE ,ELADDER ,PERIOD>)
         (T <DO-WALK ,P?SOUTH>)>
   <RTRUE>)>>

<ROUTINE ELADDER-F ()
 <COND
  (<VERB? EXAMINE> <TELL "The stairs end here. A short iron ladder goes the rest of the way up, through a hatch into the lantern room." CR>)
  (<VERB? RUB> <TELL "The rungs are cold and wet, and worn bright by the keeper's hands." CR>)
  (<VERB? CLIMB-FOO CLIMB-ON CLIMB-UP THROUGH> <DO-WALK ,P?UP> <RTRUE>)
  (<VERB? CLIMB-DOWN> <TELL "You are at the foot of the ladder. The wooden stairs back to the hall are south." CR>)
  (<VERB? KNOCK> <TELL "The ladder rings against its brackets. Water keeps climbing the wall beside it." CR>)>>

<ROUTINE EMOON-F ()
 <COND
  (<VERB? EXAMINE> <TELL "A thin strip of moonlight comes in at the window and lies across the cold range like a dropped ribbon." CR>)
  (<VERB? RUB> <TELL "You put your hand in it. It is no warmer than the rest of the room." CR>)>>

<ROUTINE EWINDOWS-F ()
 <COND
  (<VERB? EXAMINE> <TELL "The lantern room is walled with glass. Rain runs down every pane, and the lens turns each drop violet." CR>)
  (<VERB? RUB> <TELL "You wipe a pane with your sleeve. Out there is only the dark sea, and one place on it where a light should be." CR>)
  (<VERB? KNOCK> <TELL "The glass gives back a dull, shivering note." CR>)>>

<ROUTINE EGALLERY-F ()
 <COND
  (<VERB? EXAMINE> <TELL "A narrow iron walkway around the top of the house, with a rail on the sea side and a little roof overhead. From here the keeper could see the whole crossing." CR>)
  (<VERB? RUB> <TELL "The rail is crusted with salt, and polished in one place where someone has stood and held on for a long time." CR>)
  (<VERB? LISTEN> <TELL "The wind hums along the rail. Under it you can almost make out a tune Kit used to whistle." CR>)>>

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
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "From the low-water ledge you can reach a stiff corner of a fare stub pressed between two rocks. Ferry Eaves is up; a low doorstone gives onto the outer channel to the west." CR>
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

;"Reader-facing suggestions, kept with the book rules they call."
<ROUTINE SUGGEST-ACTIONS ()
 <EBB-SIDE-CHOICES>
 <EBB-CONNECTING-ROUTES>
 <EBB-KEEPSAKE-CHOICES>
 <EBB-DRIFT-CHOICES>
 <COND
  (<EQUAL? ,HERE ,CAUSEWAY>
   <CHOICE "causeway.listen" "Stop and listen to the footsteps" "listen" ,CHOICE-INTERACT 60>
   <CHOICE "causeway.1" "Enter the tide-house" "north" ,CHOICE-INVESTIGATE 99>
   <COND (<IN? ,EKIT ,CAUSEWAY> <CHOICE "causeway.kit" "Speak to Kit" "examine younger kit" ,CHOICE-INTERACT 90>)>)
  (<EQUAL? ,HERE ,HALL>
   <COND (<IN? ,EKIT ,HALL> <CHOICE "hall.1" "Speak to Kit" "examine younger kit" ,CHOICE-INVESTIGATE 99>)>
   <CHOICE "hall.bench" "Sit for a moment on the waiting bench" "sit on bench" ,CHOICE-INTERACT 90>
   <CHOICE "hall.2" "Look in the kitchen" "west" ,CHOICE-INVESTIGATE 98>
   <CHOICE "hall.3" "Check the tally office" "east" ,CHOICE-INVESTIGATE 97>
   <CHOICE "hall.4" "Climb the stairs" "north" ,CHOICE-INVESTIGATE 96>
   <CHOICE "hall.5" "Step back out onto the causeway" "south" ,CHOICE-INVESTIGATE 95>)
  (<EQUAL? ,HERE ,KITCHEN>
   <CHOICE "kitchen.1" "Look at Kit's mug" "examine child mug" ,CHOICE-INVESTIGATE 99>
   <CHOICE "kitchen.mug-knock" "Tap the mug with a finger" "knock on mug" ,CHOICE-INTERACT 60>
   <CHOICE "kitchen.range" "Open the cold iron range" "open iron range" ,CHOICE-INTERACT 90>
   <CHOICE "kitchen.2" "Return to the hall" "east" ,CHOICE-INVESTIGATE 98>)
  (<EQUAL? ,HERE ,OFFICE>
   <CHOICE "office.1" "Read the tally" "read old sheet" ,CHOICE-INVESTIGATE 99>
   <CHOICE "office.touch" "Run a finger along the struck-out line" "touch old sheet" ,CHOICE-INTERACT 90>
   <CHOICE "office.2" "Return to the hall" "west" ,CHOICE-INVESTIGATE 98>)
  (<EQUAL? ,HERE ,LANTERN-LANDING>
   <CHOICE "stairs.1" "Read the signal instructions" "read signal plate" ,CHOICE-INVESTIGATE 99>
   <CHOICE "stairs.water" "Touch the water creeping up the wall" "touch water" ,CHOICE-INTERACT 90>
   <CHOICE "stairs.2" "Go up to the lantern" "up" ,CHOICE-INVESTIGATE 98>
   <CHOICE "stairs.3" "Back to the hall" "south" ,CHOICE-INVESTIGATE 97>)
  (<EQUAL? ,HERE ,LANTERN>
   <CHOICE "lantern.listen" "Put an ear to the warm glass" "listen to lens" ,CHOICE-INTERACT 60>
   <CHOICE "lantern.1" "Inspect the lens" "examine lens" ,CHOICE-INVESTIGATE 99>
   <COND (<NOT <FSET? ,ESHUT ,OPENBIT>> <CHOICE "lantern.2" "Open the seaward shutter" "open seaward shutter" ,CHOICE-INVESTIGATE 98>)>
   <COND (<NOT ,LENS-READY> <CHOICE "lantern.3" "Try a place on the lens" "spin signal lens" ,CHOICE-INVESTIGATE 97>)>
   <CHOICE "lantern.4" "Step out to the gallery" "east" ,CHOICE-INVESTIGATE 96>
   <CHOICE "lantern.5" "Go back down" "down" ,CHOICE-INVESTIGATE 95>)
  (<EQUAL? ,HERE ,GALLERY>
   <CHOICE "gallery.1" "Inspect the bell" "examine bell" ,CHOICE-INVESTIGATE 99>
   <COND (,LENS-READY <CHOICE "gallery.2" "Call the shore as witnesses" "ring witness bell" ,CHOICE-INVESTIGATE 98>)>
   <COND (,LENS-READY <CHOICE "gallery.brake-listen" "Listen to the brake before deciding" "listen to brake" ,CHOICE-INTERACT 60>)>
   <COND (,LENS-READY <CHOICE "gallery.3" "Pull the brake for a private vigil" "pull clapper brake" ,CHOICE-INVESTIGATE 97>)>
   <COND (<IN? ,EKIT ,GALLERY> <CHOICE "gallery.kit" "Speak to Kit before deciding" "examine younger kit" ,CHOICE-INTERACT 99>)>
   <COND (<NOT ,LENS-READY> <CHOICE "gallery.listen" "Listen to the bell in the wind" "listen to witness bell" ,CHOICE-INTERACT 90>)>
   <CHOICE "gallery.4" "Return to the lantern" "west" ,CHOICE-INVESTIGATE 96>)
 >>

;"Additional choices for open routes and for the objects on them."
<ROUTINE EBB-SIDE-CHOICES ()
 <COND
  (<EQUAL? ,HERE ,CAUSEWAY>
   <CHOICE "ebb.annex.slip" "Explore Slipway Steps" "west" ,CHOICE-INVESTIGATE 76>
   <CHOICE "ebb.annex.fare" "Explore Ferry Footbridge" "east" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,HALL>
   <CHOICE "ebb.annex.keep" "Explore Keeper's Half Landing" "northwest" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,KITCHEN>
   <CHOICE "ebb.annex.aid" "Explore Dry Crock" "west" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,OFFICE>
   <CHOICE "ebb.annex.wire" "Explore Message Arch" "east" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,LANTERN-LANDING>
   <CHOICE "ebb.annex.pump" "Explore Sump Steps" "east" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,GALLERY>
   <CHOICE "ebb.annex.witness" "Explore Low Witness Rail" "east" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,EBB-SLIP-1>
   <CHOICE "ebb.slip.1.examine" "Inspect the launch drum" "examine launch drum" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.1.act" "Push the launch drum" "push launch drum" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.1.west" "Go west to Brake Canopy" "west" ,CHOICE-RETURN 85>
   <COND (,EBB-SLIP-8-USED
   <CHOICE "ebb.slip.1.south" "Go south to Launch Boundary" "south" ,CHOICE-RETURN 85> )>
   <CHOICE "ebb.slip.1.east" "Go east to Drowned Causeway" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-SLIP-2>
   <CHOICE "ebb.slip.2.examine" "Inspect the launch pawl" "examine launch pawl" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.2.act" "Pull the launch pawl" "pull launch pawl" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.2.east" "Go east to Slipway Steps" "east" ,CHOICE-RETURN 85>
   <CHOICE "ebb.slip.2.west" "Go west to Rescue Shed" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-SLIP-3>
   <CHOICE "ebb.slip.3.examine" "Inspect the cork float" "examine cork float" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.3.act" "Search the cork float" "search cork float" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.3.east" "Go east to Brake Canopy" "east" ,CHOICE-RETURN 85>
   <CHOICE "ebb.slip.3.south" "Go south to Tally Post" "south" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-SLIP-4>
   <CHOICE "ebb.slip.4.examine" "Inspect the white peg" "examine white peg" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.4.act" "Feel the white peg" "touch white peg" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.4.north" "Go north to Rescue Shed" "north" ,CHOICE-RETURN 85>
   <CHOICE "ebb.slip.4.east" "Go east to Life-line Arch" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-SLIP-5>
   <CHOICE "ebb.slip.5.examine" "Inspect the spliced hawser" "examine spliced hawser" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.5.act" "Pull the spliced hawser" "pull spliced hawser" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.5.west" "Go west to Tally Post" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.slip.5.east" "Go east to Boathook Loft" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-SLIP-6>
   <CHOICE "ebb.slip.6.examine" "Inspect the hinged boathook" "examine hinged boathook" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.6.act" "Open the hinged boathook" "open hinged boathook" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.6.west" "Go west to Life-line Arch" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.slip.6.up" "Go up to Wet Chain Room" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-SLIP-7>
   <CHOICE "ebb.slip.7.examine" "Inspect the dripping chain" "examine dripping chain" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.7.act" "Listen to the dripping chain" "listen to dripping chain" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.7.down" "Go down to Boathook Loft" "down" ,CHOICE-RETURN 85>
   <CHOICE "ebb.slip.7.north" "Go north to Launch Boundary" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-SLIP-8>
   <CHOICE "ebb.slip.8.examine" "Inspect the sliding grille" "examine sliding grille" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.8.act" "Push the sliding grille" "push sliding grille" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.8.south" "Go south to Wet Chain Room" "south" ,CHOICE-RETURN 85>
   <CHOICE "ebb.slip.8.west" "Go west to Return Steps" "west" ,CHOICE-RETURN 85>
   <COND (,EBB-SLIP-8-USED
   <CHOICE "ebb.slip.8.north" "Go north to Slipway Steps" "north" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-SLIP-9>
   <CHOICE "ebb.slip.9.examine" "Inspect the soaked button" "examine soaked button" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.slip.9.act" "Feel the soaked button" "touch soaked button" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.slip.9.east" "Go east to Launch Boundary" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-1>
   <CHOICE "ebb.fare.1.examine" "Inspect the fare skirting" "examine fare skirting" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.1.act" "Search the fare skirting" "search fare skirting" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.1.east" "Go east to Ticket Booth" "east" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.1.west" "Go west to Drowned Causeway" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-2>
   <CHOICE "ebb.fare.2.examine" "Inspect the horn punch" "examine horn punch" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.2.act" "Press the horn punch" "press horn punch" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.2.west" "Go west to Ferry Footbridge" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.2.up" "Go up to Queue Shelter" "up" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.2.east" "Go east to Landing Beam" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-3>
   <CHOICE "ebb.fare.3.examine" "Inspect the wicker screen" "examine wicker screen" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.3.act" "Listen to the wicker screen" "listen to wicker screen" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.3.down" "Go down to Ticket Booth" "down" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-4>
   <CHOICE "ebb.fare.4.examine" "Inspect the lead tallyhook" "examine lead tallyhook" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.4.act" "Search the lead tallyhook" "search lead tallyhook" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.4.west" "Go west to Ticket Booth" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.4.down" "Go down to School Ferry Mooring" "down" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.4.north" "Go north to Shore Run" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-5>
   <CHOICE "ebb.fare.5.examine" "Inspect the short chain" "examine short chain" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.5.act" "Pull the short chain" "pull short chain" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.5.up" "Go up to Landing Beam" "up" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.5.east" "Go east to Keeper's Turnstile" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-6>
   <CHOICE "ebb.fare.6.examine" "Inspect the wooden counter" "examine wooden counter" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.6.act" "Turn the wooden counter" "turn wooden counter" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.6.west" "Go west to School Ferry Mooring" "west" ,CHOICE-RETURN 85>
   <COND (,EBB-FARE-4-USED
   <CHOICE "ebb.fare.6.north" "Go north to Ledge at Low Water" "north" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-FARE-7>
   <CHOICE "ebb.fare.7.examine" "Inspect the chalk arrows" "examine chalk arrows" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.7.act" "Rub the chalk arrows" "rub chalk arrows" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.7.south" "Go south to Landing Beam" "south" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.7.east" "Go east to Ferry Eaves" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-8>
   <CHOICE "ebb.fare.8.examine" "Inspect the pewter raincup" "examine pewter raincup" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.8.act" "Tap the pewter raincup and listen" "knock on pewter raincup" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.8.west" "Go west to Shore Run" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.fare.8.down" "Go down to Ledge at Low Water" "down" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-FARE-9>
   <CHOICE "ebb.fare.9.examine" "Inspect the fare stub" "examine fare stub" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.fare.9.act" "Pull the fare stub" "pull fare stub" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.fare.9.up" "Go up to Ferry Eaves" "up" ,CHOICE-RETURN 85>
   <COND (,EBB-FARE-4-USED
   <CHOICE "ebb.fare.9.south" "Go south to Keeper's Turnstile" "south" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-KEEP-1>
   <CHOICE "ebb.keep.1.examine" "Inspect the bleached pegrail" "examine bleached pegrail" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.1.act" "Feel the bleached pegrail" "touch bleached pegrail" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.1.nw" "Go northwest to Evening Room" "northwest" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.1.se" "Go southeast to Waiting Hall" "southeast" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-KEEP-2>
   <CHOICE "ebb.keep.2.examine" "Inspect the stone warmer" "examine stone warmer" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.2.act" "Open the stone warmer" "open stone warmer" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.2.se" "Go southeast to Keeper's Half Landing" "southeast" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.2.north" "Go north to Mending Niche" "north" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.2.west" "Go west to Common Bed" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-KEEP-3>
   <CHOICE "ebb.keep.3.examine" "Inspect the mending shuttle" "examine mending shuttle" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.3.act" "Pull the mending shuttle" "pull mending shuttle" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.3.south" "Go south to Evening Room" "south" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.3.ne" "Go northeast to Boot Room" "northeast" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.3.nw" "Go northwest to Box Room" "northwest" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-KEEP-4>
   <CHOICE "ebb.keep.4.examine" "Inspect the folded quilt" "examine folded quilt" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.4.act" "Unfold the folded quilt" "unfold folded quilt" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.4.east" "Go east to Evening Room" "east" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.4.up" "Go up to Round Window Room" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-KEEP-5>
   <CHOICE "ebb.keep.5.examine" "Inspect the round hasp" "examine round hasp" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.5.act" "Open the round hasp" "open round hasp" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.5.down" "Go down to Common Bed" "down" ,CHOICE-RETURN 85>
   <COND (,EBB-KEEP-8-USED
   <CHOICE "ebb.keep.5.north" "Go north to Keeper's Desk" "north" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-KEEP-6>
   <CHOICE "ebb.keep.6.examine" "Inspect the sole clamp" "examine sole clamp" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.6.act" "Turn the sole clamp" "turn sole clamp" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.6.sw" "Go southwest to Mending Niche" "southwest" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-KEEP-7>
   <CHOICE "ebb.keep.7.examine" "Inspect the return trunk" "examine return trunk" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.7.act" "Open the return trunk" "open return trunk" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.7.se" "Go southeast to Mending Niche" "southeast" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.7.up" "Go up to Narrow Fire Stair" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-KEEP-8>
   <CHOICE "ebb.keep.8.examine" "Inspect the feather damper" "examine feather damper" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.8.act" "Pull the feather damper" "pull feather damper" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.8.down" "Go down to Box Room" "down" ,CHOICE-RETURN 85>
   <CHOICE "ebb.keep.8.west" "Go west to Keeper's Desk" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-KEEP-9>
   <CHOICE "ebb.keep.9.examine" "Inspect the enameled nameplate" "examine enameled nameplate" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.keep.9.act" "Rub the enameled nameplate" "rub enameled nameplate" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.keep.9.east" "Go east to Narrow Fire Stair" "east" ,CHOICE-RETURN 85>
   <COND (,EBB-KEEP-8-USED
   <CHOICE "ebb.keep.9.south" "Go south to Round Window Room" "south" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-AID-1>
   <CHOICE "ebb.aid.1.examine" "Inspect the stoneware jar" "examine stoneware jar" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.1.act" "Open the stoneware jar" "open stoneware jar" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.1.west" "Go west to Water Shelf" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.1.south" "Go south to Salt Store" "south" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.1.east" "Go east to Cold Kitchen" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-AID-2>
   <CHOICE "ebb.aid.2.examine" "Inspect the graduated dipper" "examine graduated dipper" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.2.act" "Search the graduated dipper" "search graduated dipper" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.2.east" "Go east to Dry Crock" "east" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.2.north" "Go north to Towel Niche" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-AID-3>
   <CHOICE "ebb.aid.3.examine" "Inspect the rock salt box" "examine rock salt box" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.3.act" "Open the rock salt box" "open rock salt box" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.3.north" "Go north to Dry Crock" "north" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.3.south" "Go south to Medicine Recess" "south" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-AID-4>
   <CHOICE "ebb.aid.4.examine" "Inspect the hemmed towel" "examine hemmed towel" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.4.act" "Pull the hemmed towel" "pull hemmed towel" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.4.south" "Go south to Water Shelf" "south" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.4.west" "Go west to Tissue Cupboard" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.4.up" "Go up to Bread Bench" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-AID-5>
   <CHOICE "ebb.aid.5.examine" "Inspect the brown wrapping" "examine brown wrapping" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.5.act" "Unfold the brown wrapping" "unfold brown wrapping" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.5.east" "Go east to Towel Niche" "east" ,CHOICE-RETURN 85>
   <COND (,EBB-AID-8-USED
   <CHOICE "ebb.aid.5.south" "Go south to Aid Washroom" "south" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-AID-6>
   <CHOICE "ebb.aid.6.examine" "Inspect the notched board" "examine notched board" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.6.act" "Feel the notched board" "touch notched board" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.6.down" "Go down to Towel Niche" "down" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-AID-7>
   <CHOICE "ebb.aid.7.examine" "Inspect the clinking vial" "examine clinking vial" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.7.act" "Listen to the clinking vial" "listen to clinking vial" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.7.north" "Go north to Salt Store" "north" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.7.west" "Go west to Aid Washroom" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-AID-8>
   <CHOICE "ebb.aid.8.examine" "Inspect the lifting basin" "examine lifting basin" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.8.act" "Push the lifting basin" "push lifting basin" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.8.east" "Go east to Medicine Recess" "east" ,CHOICE-RETURN 85>
   <CHOICE "ebb.aid.8.down" "Go down to Cupboard of Loans" "down" ,CHOICE-RETURN 85>
   <COND (,EBB-AID-8-USED
   <CHOICE "ebb.aid.8.north" "Go north to Tissue Cupboard" "north" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-AID-9>
   <CHOICE "ebb.aid.9.examine" "Inspect the tin canteen" "examine tin canteen" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.aid.9.act" "Search the tin canteen" "search tin canteen" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.aid.9.up" "Go up to Aid Washroom" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WIRE-1>
   <CHOICE "ebb.wire.1.examine" "Inspect the tin mouthpiece" "examine tin mouthpiece" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.1.act" "Listen to the tin mouthpiece" "listen to tin mouthpiece" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.1.east" "Go east to Paper Dry Rack" "east" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.1.west" "Go west to Tally Office" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WIRE-2>
   <CHOICE "ebb.wire.2.examine" "Inspect the drying rack" "examine drying rack" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.2.act" "Pull the drying rack" "pull drying rack" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.2.west" "Go west to Message Arch" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.2.east" "Go east to Wire Splice" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WIRE-3>
   <CHOICE "ebb.wire.3.examine" "Inspect the porcelain bobbin" "examine porcelain bobbin" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.3.act" "Turn the porcelain bobbin" "turn porcelain bobbin" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.3.west" "Go west to Paper Dry Rack" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.3.down" "Go down to Wire Bench" "down" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.3.east" "Go east to Apprentice's Step" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WIRE-4>
   <CHOICE "ebb.wire.4.examine" "Inspect the spring relay" "examine spring relay" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.4.act" "Wind the spring relay" "wind spring relay" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.4.up" "Go up to Wire Splice" "up" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.4.north" "Go north to Copper Desk" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WIRE-5>
   <CHOICE "ebb.wire.5.examine" "Inspect the copper negative" "examine copper negative" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.5.act" "Turn the copper negative" "turn copper negative" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.5.south" "Go south to Wire Bench" "south" ,CHOICE-RETURN 85>
   <COND (,EBB-WIRE-4-USED
   <CHOICE "ebb.wire.5.east" "Go east to Repeater's Walk" "east" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-WIRE-6>
   <CHOICE "ebb.wire.6.examine" "Inspect the ear trumpet" "examine ear trumpet" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.6.act" "Listen to the ear trumpet" "listen to ear trumpet" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.6.west" "Go west to Wire Splice" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.6.south" "Go south to Cable Room" "south" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.6.up" "Go up to Repeater's Walk" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WIRE-7>
   <CHOICE "ebb.wire.7.examine" "Inspect the shale fuse" "examine shale fuse" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.7.act" "Feel the shale fuse" "touch shale fuse" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.7.north" "Go north to Apprentice's Step" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WIRE-8>
   <CHOICE "ebb.wire.8.examine" "Inspect the wax receiver" "examine wax receiver" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.8.act" "Wind the wax receiver" "wind wax receiver" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.8.down" "Go down to Apprentice's Step" "down" ,CHOICE-RETURN 85>
   <CHOICE "ebb.wire.8.north" "Go north to Signal Return" "north" ,CHOICE-RETURN 85>
   <COND (,EBB-WIRE-4-USED
   <CHOICE "ebb.wire.8.west" "Go west to Copper Desk" "west" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-WIRE-9>
   <CHOICE "ebb.wire.9.examine" "Inspect the outgoing clipboard" "examine outgoing clipboard" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.wire.9.act" "Open the outgoing clipboard" "open outgoing clipboard" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.wire.9.south" "Go south to Repeater's Walk" "south" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-1>
   <CHOICE "ebb.pump.1.examine" "Inspect the sump chain" "examine sump chain" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.1.act" "Pull the sump chain" "pull sump chain" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.1.down" "Go down to Pump Foot" "down" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.1.west" "Go west to Lantern Landing" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-2>
   <CHOICE "ebb.pump.2.examine" "Inspect the lift valve" "examine lift valve" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.2.act" "Open the lift valve" "open lift valve" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.2.up" "Go up to Sump Steps" "up" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.2.east" "Go east to Gauge Hall" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-3>
   <CHOICE "ebb.pump.3.examine" "Inspect the painted gauge" "examine painted gauge" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.3.act" "Rub the painted gauge" "rub painted gauge" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.3.west" "Go west to Pump Foot" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.3.down" "Go down to Underfloor Turn" "down" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-4>
   <CHOICE "ebb.pump.4.examine" "Inspect the bent spanner" "examine bent spanner" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.4.act" "Pull the bent spanner" "pull bent spanner" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.4.up" "Go up to Gauge Hall" "up" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.4.north" "Go north to Float Chamber" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-5>
   <CHOICE "ebb.pump.5.examine" "Inspect the cedar float" "examine cedar float" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.5.act" "Push the cedar float" "push cedar float" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.5.south" "Go south to Underfloor Turn" "south" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.5.east" "Go east to Wall Aperture" "east" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.5.west" "Go west to Drain Slot" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-6>
   <CHOICE "ebb.pump.6.examine" "Inspect the wall blind" "examine wall blind" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.6.act" "Pull the wall blind" "pull wall blind" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.6.west" "Go west to Float Chamber" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.6.down" "Go down to Underkeep Hatch" "down" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-7>
   <CHOICE "ebb.pump.7.examine" "Inspect the rustling mesh" "examine rustling mesh" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.7.act" "Search the rustling mesh" "search rustling mesh" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.7.east" "Go east to Float Chamber" "east" ,CHOICE-RETURN 85>
   <CHOICE "ebb.pump.7.north" "Go north to Dry Valve Porch" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-PUMP-8>
   <CHOICE "ebb.pump.8.examine" "Inspect the long telltale" "examine long telltale" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.8.act" "Feel the long telltale" "touch long telltale" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.8.south" "Go south to Drain Slot" "south" ,CHOICE-RETURN 85>
   <COND (,EBB-PUMP-6-USED
   <CHOICE "ebb.pump.8.east" "Go east to Underkeep Hatch" "east" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-PUMP-9>
   <CHOICE "ebb.pump.9.examine" "Inspect the salt hatch" "examine salt hatch" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.pump.9.act" "Open the salt hatch" "open salt hatch" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.pump.9.up" "Go up to Wall Aperture" "up" ,CHOICE-RETURN 85>
   <COND (,EBB-PUMP-6-USED
   <CHOICE "ebb.pump.9.west" "Go west to Dry Valve Porch" "west" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,EBB-WITNESS-1>
   <CHOICE "ebb.witness.1.examine" "Inspect the rail nick" "examine rail nick" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.1.act" "Feel the rail nick" "touch rail nick" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.1.east" "Go east to Second Landing" "east" ,CHOICE-RETURN 85>
   <COND (,EBB-WITNESS-7-USED
   <CHOICE "ebb.witness.1.ne" "Go northeast to Last Walk" "northeast" ,CHOICE-RETURN 85> )>
   <CHOICE "ebb.witness.1.west" "Go west to Outside Gallery" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-2>
   <CHOICE "ebb.witness.2.examine" "Inspect the rolled list" "examine rolled list" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.2.act" "Unroll the rolled list" "unroll rolled list" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.2.west" "Go west to Low Witness Rail" "west" ,CHOICE-RETURN 85>
   <CHOICE "ebb.witness.2.up" "Go up to Beam Well" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-3>
   <CHOICE "ebb.witness.3.examine" "Inspect the bone shutter" "examine bone shutter" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.3.act" "Open the bone shutter" "open bone shutter" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.3.down" "Go down to Second Landing" "down" ,CHOICE-RETURN 85>
   <CHOICE "ebb.witness.3.north" "Go north to Memorial Recess" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-4>
   <CHOICE "ebb.witness.4.examine" "Inspect the red wool hook" "examine red wool hook" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.4.act" "Pull the red wool hook" "pull red wool hook" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.4.south" "Go south to Beam Well" "south" ,CHOICE-RETURN 85>
   <CHOICE "ebb.witness.4.down" "Go down to Back of the Listen Wall" "down" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-5>
   <CHOICE "ebb.witness.5.examine" "Inspect the hollow horn" "examine hollow horn" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.5.act" "Listen to the hollow horn" "listen to hollow horn" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.5.up" "Go up to Memorial Recess" "up" ,CHOICE-RETURN 85>
   <CHOICE "ebb.witness.5.north" "Go north to Watcher Seat" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-6>
   <CHOICE "ebb.witness.6.examine" "Inspect the loose slate" "examine loose slate" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.6.act" "Rub the loose slate" "rub loose slate" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.6.south" "Go south to Back of the Listen Wall" "south" ,CHOICE-RETURN 85>
   <CHOICE "ebb.witness.6.west" "Go west to Listener's Corner" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-7>
   <CHOICE "ebb.witness.7.examine" "Inspect the hinged ear" "examine hinged ear" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.7.act" "Turn the hinged ear" "turn hinged ear" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.7.east" "Go east to Watcher Seat" "east" ,CHOICE-RETURN 85>
   <CHOICE "ebb.witness.7.up" "Go up to Bell Keeper's Return" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-8>
   <CHOICE "ebb.witness.8.examine" "Inspect the felt rest" "examine felt rest" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.8.act" "Push the felt rest" "push felt rest" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.8.down" "Go down to Listener's Corner" "down" ,CHOICE-RETURN 85>
   <CHOICE "ebb.witness.8.south" "Go south to Last Walk" "south" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,EBB-WITNESS-9>
   <CHOICE "ebb.witness.9.examine" "Inspect the empty peg" "examine empty peg" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ebb.witness.9.act" "Feel the empty peg" "touch empty peg" ,CHOICE-INTERACT 91>
   <CHOICE "ebb.witness.9.north" "Go north to Bell Keeper's Return" "north" ,CHOICE-RETURN 85>
   <COND (,EBB-WITNESS-7-USED
   <CHOICE "ebb.witness.9.sw" "Go southwest to Low Witness Rail" "southwest" ,CHOICE-RETURN 85> )>)
 >>

<ROUTINE EBB-KEEPSAKE-CHOICES ()
 <COND
  (<AND <EQUAL? ,HERE ,EBB-SLIP-9> <IN? ,EBB-SLIP-9-FIX ,HERE>>
   <CHOICE "ebb.keepsake.take" "Take the little button with you" "take soaked button" ,CHOICE-INVESTIGATE 85>)
  (<AND <EQUAL? ,HERE ,EBB-KEEP-9> <HELD? ,EBB-SLIP-9-FIX> ,EBB-KEEP-9-USED <NOT ,EBB-KEEPSAKE-MATCHED>>
   <CHOICE "ebb.keepsake.compare" "Try the button against the plate" "compare soaked button with enameled nameplate" ,CHOICE-INVESTIGATE 94>)
  (<AND <IN? ,EKIT ,HERE> <HELD? ,EBB-SLIP-9-FIX> ,EBB-KEEPSAKE-MATCHED <NOT ,EBB-KEEPSAKE-GIVEN>>
   <CHOICE "ebb.keepsake.offer" "Offer the button back to Kit" "give soaked button to kit" ,CHOICE-INTERACT 73>)>>

<ROUTINE EBB-CONNECTING-ROUTES ()
 <COND  (<AND <EQUAL? ,HERE ,EBB-SLIP-9> ,EBB-SLIP-8-USED>
   <CHOICE "ebb-slip-9.through" "Take the northeast passage to Ferry Eaves" "northeast" ,CHOICE-RETURN 84>)  (<AND <EQUAL? ,HERE ,EBB-FARE-8> ,EBB-SLIP-8-USED>
   <CHOICE "ebb-fare-8.through" "Take the southwest passage to Return Steps" "southwest" ,CHOICE-RETURN 84>)  (<AND <EQUAL? ,HERE ,EBB-PUMP-7> ,EBB-PUMP-6-USED>
   <CHOICE "ebb-pump-7.through" "Take the up passage to Copper Desk" "up" ,CHOICE-RETURN 84>)  (<AND <EQUAL? ,HERE ,EBB-WIRE-5> ,EBB-PUMP-6-USED>
   <CHOICE "ebb-wire-5.through" "Take the down passage to Drain Slot" "down" ,CHOICE-RETURN 84>)
>>

;"Sight rehearsal. Nothing here takes the place of the official evidence."
<GLOBAL EBB-SIGHT-INWARD <>>
<GLOBAL EBB-SIGHT-COVERED <>>
<GLOBAL EBB-SIGHT-SAW-NORMAL <>>
<GLOBAL EBB-SIGHT-SAW-REFLECTION <>>
<GLOBAL EBB-SIGHT-SHARED <>>

<ROUTINE EBB-MODEL-FERRY-F ()
 <COND (<VERB? EXAMINE>
        <TELL "One light is painted on the bow. The white dot beside it is where someone wore the varnish off, not a second lamp." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "Two pencil marks on the shelf say TURN and LOOK AGAIN. A nail holds the model over the marks so the children could not take the lesson to pieces." CR>)
       (<VERB? RUB TOUCH>
        <TELL "Your thumb finds the bare spot. Kit used to put it exactly there while he waited for his turn." CR>)
       (<VERB? TAKE>
        <TELL "The ferry is screwed to the shelf, from the underside of the sea." CR>)>>

<ROUTINE EBB-SIGHT-CARD-F ()
 <COND (<AND <VERB? EBB-SHOW> <EQUAL? ,PRSI ,EKIT>>
        <COND (,EBB-SIGHT-SHARED
               <TELL "Kit hands the card back, taking care not to fold it on the old crease." CR>)
              (<AND ,EBB-SIGHT-SAW-NORMAL ,EBB-SIGHT-SAW-REFLECTION>
               <SETG EBB-SIGHT-SHARED T>
               <TELL "You hold the card so Kit can see the one little hole. He turns half away, then looks back. “I thought the spare light meant they had sent another boat. I kept a place for it.” He moves his hand a little way along the bench, leaving the space between you." CR>)
              (T <TELL "“I used to think there were two holes.” Kit catches the card by its edge, then lets it go. “Put it in the hood and look with the flap both ways. I want you to see why.”" CR>)>)
       (<AND <EQUAL? ,PRSO ,EBB-SIGHT-CARD> <VERB? EXAMINE READ>>
        <TELL "A white ticket with a single pinhole and a dark crease. Pencilled across the top: WHITE EDGE FIRST. DO NOT COUNT A LIGHT UNTIL YOU KNOW WHERE IT IS." CR>)
       (<AND <EQUAL? ,PRSO ,EBB-SIGHT-CARD> <VERB? RUB>>
        <TELL "The crease will never come out. The edges of the hole, on the other hand, are still sharp." CR>)>>

<ROUTINE EBB-SIGHT-HOOD-F ()
 <COND (<EQUAL? ,PRSI ,EBB-SIGHT-HOOD>
        <COND (<VERB? PUT PUT-ON>
               <COND (<NOT <EQUAL? ,PRSO ,EBB-SIGHT-CARD>>
                      <TELL "Only a stiff card would fit the grooves." CR>)
                     (<NOT <HELD? ,EBB-SIGHT-CARD>>
                      <TELL "Take the practice card first so you can feed its white edge in." CR>)
                     (T <MOVE ,EBB-SIGHT-CARD ,EBB-SIGHT-HOOD>
                        <TELL "The white edge slides into the two grooves. The card sits upright with its pinhole centered on the flap." CR>)>)>)
       (<NOT <EQUAL? ,PRSO ,EBB-SIGHT-HOOD>> <RFALSE>)
       (<VERB? LOOK-INSIDE SEARCH>
        <COND (<NOT <IN? ,EBB-SIGHT-CARD ,EBB-SIGHT-HOOD>>
               <TELL "You see one of your own lashes, out of focus. The empty grooves need a card before the view means anything." CR>)
              (,EBB-SIGHT-COVERED
               <TELL "You see only the weaving of the canvas screen from inside the hood; the window needs to be uncovered for the test." CR>)
              (,EBB-SIGHT-INWARD
               <SETG EBB-SIGHT-SAW-REFLECTION T>
               <TELL "A second light hangs a hand's width behind the first. If you shift your head, it slides past the pinhole. It moves with this pane, not with the water." CR>)
              (T <SETG EBB-SIGHT-SAW-NORMAL T>
                 <TELL "One bright point fills the pinhole, right above the black water. When you shift your head, the far point stays where it was." CR>)>)
       (<VERB? EXAMINE>
        <TELL "Two grooves face a single pin of light from the window. To look, put your face into the hood; to change the view, turn the pivot flap." CR>)>>

<ROUTINE EBB-SIGHT-FLAP-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The flap's hinge gives it two stops: out toward the water, or back across its own pane. It is ">
        <COND (,EBB-SIGHT-INWARD <TELL "across the pane">)
              (T <TELL "pointed out">)>
        <TELL ,PERIOD>)
       (<VERB? SPIN TURN MOVE PUSH>
        <SETG EBB-SIGHT-INWARD <NOT ,EBB-SIGHT-INWARD>>
        <COND (,EBB-SIGHT-INWARD
               <TELL "You turn the flap back across the pane. From the edge you can see the silver turn once inside its own reflection." CR>)
              (T <TELL "You turn the flap out toward the water. Only the front edge gleams now." CR>)>)>>

<ROUTINE EBB-SIGHT-WINDOW-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE LISTEN>
        <COND (,EBB-SIGHT-COVERED
               <TELL "The screen is drawn across the view. It is holding back light, not the wind." CR>)
              (T <TELL "On this side of the glass you can see one lamp out on the water and the practice pane above, quite separate." CR>)>)
       (<VERB? RUB>
        <TELL "A fogged oval clears under your sleeve. It fills again from both sides at once." CR>)>>

<ROUTINE EBB-SIGHT-SCREEN-F ()
 <COND (<VERB? EXAMINE LOOK-BEHIND>
        <COND (,EBB-SIGHT-COVERED
               <TELL "The screen lies flat against the window. Open the screen to let light into the sight box." CR>)
              (T <TELL "The screen hangs in folds beside the window. Close the screen to check what the sight hood sees without light." CR>)>)
       (<VERB? MOVE PULL PUSH OPEN CLOSE>
        <SETG EBB-SIGHT-COVERED
              <COND (<VERB? OPEN> <>) (<VERB? CLOSE> T) (T <NOT ,EBB-SIGHT-COVERED>)>>
        <COND (,EBB-SIGHT-COVERED
               <TELL "The canvas settles against the glass, cutting the light to the sight hood without moving the flap." CR>)
              (T <TELL "You draw the canvas back. The real lamp is still there, across the water." CR>)>)>>

<ROUTINE EBB-SIGHT-CODA ()
 <COND (,EBB-SIGHT-SHARED
        <TELL "For a moment you both look for the other light. Then you remember, at the same time, why there was only one." CR CR>)>>

<ROUTINE V-EBB-SHOW ()
 <TELL CTHE ,PRSI " looks, but has nothing to add." CR>>

;"The night return: this tide moves once and strands the cork safely."

<GLOBAL EBB-DRIFT-PHASE 0>
<GLOBAL EBB-DRIFT-SWEEP-DOWN <>>
<GLOBAL EBB-DRIFT-NAMED <>>

<ROUTINE EBB-DRIFT-LAND ()
 <FSET ,EBB-DRIFT-FLOAT ,TAKEBIT>
 <COND (,EBB-DRIFT-SWEEP-DOWN
        <SETG EBB-DRIFT-PHASE 4> <MOVE ,EBB-DRIFT-FLOAT ,EBB-DRIFT-RIB>
        <COND (<EQUAL? ,HERE ,EBB-DRIFT-RIB>
               <TELL "The bar splits the current. The cork comes to rest in the shallow pocket at your feet." CR>)>)
       (T <SETG EBB-DRIFT-PHASE 3> <MOVE ,EBB-DRIFT-FLOAT ,EBB-DRIFT-GRATE>
          <COND (<EQUAL? ,HERE ,EBB-DRIFT-GRATE>
                 <TELL "The cork strikes the bars once. The last of the water slips under it, leaving it across two bars within reach." CR>)
                (<EQUAL? ,HERE ,EBB-DRIFT-RIB ,EBB-DRIFT-OAR>
                 <TELL "Something knocks once against the catch grate, and does not knock again." CR>)>)>
 <DISABLE <INT I-EBB-DRIFT>>
 <RTRUE>>

<ROUTINE I-EBB-DRIFT ()
 <COND (<EQUAL? ,EBB-DRIFT-PHASE 1>
        <SETG EBB-DRIFT-PHASE 2> <MOVE ,EBB-DRIFT-FLOAT ,EBB-DRIFT-RIB>
        <COND (,EBB-DRIFT-SWEEP-DOWN <EBB-DRIFT-LAND>)
              (T <ENABLE <QUEUE I-EBB-DRIFT 3>>
                 <COND (<EQUAL? ,HERE ,EBB-DRIFT-TONGUE ,EBB-DRIFT-RIB>
                        <TELL "The current carries the cork round the submerged rib of the boat. On the turn you see that its underside is white, too." CR>)>)>)
       (<EQUAL? ,EBB-DRIFT-PHASE 2> <EBB-DRIFT-LAND>)>
 <RFALSE>>

<ROUTINE EBB-DRIFT-SHORE-F (RARG)
 <COND (<EQUAL? .RARG ,M-ENTER>
        <COND (<ZERO? ,EBB-DRIFT-PHASE>
               <SETG EBB-DRIFT-PHASE 1> <ENABLE <QUEUE I-EBB-DRIFT 3>>)> <RFALSE>)
       (<EQUAL? .RARG ,M-LOOK>
        <COND (<EQUAL? ,HERE ,EBB-DRIFT-TONGUE>
               <TELL "The pebbles give a little under your boots. Beyond them the current runs too fast to step in. The causeway is north, an old boat rib east, and the hollow oar southwest.">)
              (<EQUAL? ,HERE ,EBB-DRIFT-RIB>
               <TELL "A curved rib of a boat breaks the current, but the water under it is still too deep for a boot. An iron sweep can be lowered into the slack beside the rib. The pebbles are west, the catch grate south, and a blue thread marks the slip to the east.">)
              (T <TELL "You can stand on the landward lip of the catch grate. Water runs freely through its long bars. The old boat rib is north, the hollow oar west, and a dry wax bench east.">)>
        <COND (<AND <IN? ,EBB-DRIFT-FLOAT ,HERE> <FSET? ,EBB-DRIFT-FLOAT ,NDESCBIT>>
               <COND (<EQUAL? ,EBB-DRIFT-PHASE 1 2>
                      <TELL " A white cork float bobs out in the current, well beyond an outstretched hand.">)
                     (<EQUAL? ,EBB-DRIFT-PHASE 3 4>
                      <TELL " A white cork float is stranded here, close enough to take.">)>)>
        <CRLF> <RTRUE>)>>

<ROUTINE EBB-DRIFT-FLOAT-F ()
 <COND (<AND <VERB? EBB-SHOW> <EQUAL? ,PRSI ,EKIT>>
        <COND (,EBB-DRIFT-NAMED <TELL "Kit keeps his eyes on the damp side of the cork. “It didn't need us to come back,” he says." CR>)
              (T <SETG EBB-DRIFT-NAMED T>
                 <TELL "“The night return,” Kit says at once. He cups his hands without quite touching it. “We put it out before a crossing so the grate could tell us which way the water ran. That night I sent it out myself.” He lets his hands fall. “It got written down when it came back. I didn't.”" CR>)>
        <RTRUE>)
       (<AND <VERB? TAKE MOVE RUB> <EQUAL? ,EBB-DRIFT-PHASE 1 2>>
        <COND (<EQUAL? ,HERE ,EBB-DRIFT-TONGUE>
               <TELL "The cork is an arm's length past your arm. The current is carrying it east past the boat rib, not out to sea." CR>)
              (T <TELL "Your fingers close on nothing. The iron sweep could send it into the shallows; the catch grate is just downstream." CR>)> <RTRUE>)
       (<VERB? EXAMINE READ>
        <COND (<EQUAL? ,EBB-DRIFT-PHASE 1 2>
               <TELL "Something round and hard glints whenever the water rolls it. You can't make out the rim from this far away." CR>)
              (T <TELL "There is a nick in the white cork, filled with yellow wax. The wax has kept the water from getting at two small stamped dots." CR>)> <RTRUE>)
       (<VERB? SWIM> <TELL "The outgoing water tugs at the stones in front of your boots. The cork has a safer way to travel than you do." CR> <RTRUE>)>>

<ROUTINE EBB-DRIFT-SWEEP-F ()
 <COND (<VERB? EXAMINE>
        <COND (,EBB-DRIFT-SWEEP-DOWN <TELL "The iron sweep lies across the narrow flow, pointing into a pocket no deeper than your thumb." CR>)
              (T <TELL "The iron end is hanging clear. Lowering the sweep would divide the current and skim anything floating into a shallow pocket by your feet." CR>)> <RTRUE>)
       (<VERB? LOWER PUSH MOVE>
        <COND (,EBB-DRIFT-SWEEP-DOWN <TELL "The iron is already across the narrow flow." CR>)
              (T <SETG EBB-DRIFT-SWEEP-DOWN T>
                 <TELL "You lower the iron into the stream. A line of foam bends into the shallows." CR>
                 <COND (<EQUAL? ,EBB-DRIFT-PHASE 2> <EBB-DRIFT-LAND>)>)> <RTRUE>)
       (<VERB? RAISE>
        <COND (,EBB-DRIFT-SWEEP-DOWN <SETG EBB-DRIFT-SWEEP-DOWN <>> <TELL "Water slips straight under the raised iron again." CR>)
              (T <TELL "The iron hangs clear already." CR>)> <RTRUE>)>>

<ROUTINE EBB-DRIFT-RIB-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Only one piece of the boat stands above water. A thread of clean foam goes round it toward the grate; the iron sweep could divide that thread." CR>)
       (<VERB? RUB LISTEN>
        <TELL "The rib moves a little in the current, all by itself. There is no hull to answer it." CR>)>>

<ROUTINE EBB-DRIFT-OAR-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE> <TELL "The underside is worn clean. A long groove points the water east to the grate; nothing has to fish it out along the way." CR>)
       (<VERB? LISTEN KNOCK> <TELL "The first knock is wood. The second comes from the little air pocket under it. Then the channel goes quiet enough to hear the grate." CR>)
       (<VERB? TAKE> <TELL "The oar is wedged between two stones, as deliberately as a gutter under a roof." CR>)>>

<ROUTINE EBB-DRIFT-THREAD-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The blue thread trims the pale salt line to exactly the height of a thumb. To the south somebody took the trouble to keep the bench dry." CR>)
       (<VERB? RUB MOVE>
        <TELL "The thread cuts a white line into a finger before it moves. There is no slack to spare." CR>)>>

<ROUTINE EBB-DRIFT-GRATE-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE SEARCH>
        <COND (<IN? ,EBB-DRIFT-FLOAT ,HERE> <TELL "Two bars hold the float against the lip. Nothing is pulling it out again." CR>)
              (T <TELL "The bars go lengthwise with the stream. Anything wide enough bridges them as the last of the water runs away." CR>)>)
       (<VERB? OPEN MOVE>
        <TELL "The two ends are pinned to the stone. You can reach whatever the bars strand without opening them." CR>)>>

<ROUTINE EBB-DRIFT-BENCH-F ()
 <COND (<AND <EQUAL? ,PRSI ,EBB-DRIFT-BENCH-FIX> <VERB? PUT PUT-ON>
             <EQUAL? ,PRSO ,EBB-DRIFT-FLOAT>>
        <MOVE ,EBB-DRIFT-FLOAT ,EBB-DRIFT-BENCH-FIX>
        <TELL "The cork fits the groove without rolling. The wax lines up with one of the old thumbprints. Someone did this every time it came in." CR>
        <RTRUE>)
       (<AND <EQUAL? ,PRSO ,EBB-DRIFT-BENCH-FIX> <VERB? EXAMINE SEARCH>>
        <TELL "Someone kept the seawater out of the wax just long enough to renew it. The groove is round and about the width of a cork.">
        <COND (<IN? ,EBB-DRIFT-FLOAT ,EBB-DRIFT-BENCH-FIX> <TELL " The cork is sitting in it now.">)> <CRLF> <RTRUE>)>>

<ROUTINE EBB-DRIFT-DOORSTONE-F ()
 <COND (<VERB? EXAMINE READ LOOK-UNDER>
        <TELL "The outward notch is square and the homeward one is worn round. Somebody gave every arrival an easy step that no one used on the way out." CR>)
       (<VERB? RUB KNOCK>
        <TELL "The polished edge stays warmer than the stone around it. There used to be a door here worth coming home through." CR>)>>

<ROUTINE EBB-DRIFT-CODA ()
 <COND (,EBB-DRIFT-NAMED
        <TELL "You remember what Kit called the cork. A thing could come in alone and be entered in the book. A name should not need someone waiting at the grate." CR CR>)>>

;"Only bridge into older authored scenes. The new rooms use their own
   Zork declarations and the generic reader, not a duplicate exit list."
<ROUTINE EBB-DRIFT-CHOICES ()
 <COND (<EQUAL? ,HERE ,CAUSEWAY>
        <CHOICE "ebb.drift.enter" "Step south onto the pebbles" "south" ,CHOICE-RETURN 65>
        <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,EBB-FARE-9>
        <CHOICE "ebb.drift.doorstone" "Go west over the doorstone" "west" ,CHOICE-RETURN 65>
        <CHOICE-DETAILS "group" "move">)>
 <COND (<AND <IN? ,EKIT ,HERE> <HELD? ,EBB-DRIFT-FLOAT> <NOT ,EBB-DRIFT-NAMED>>
        <CHOICE "ebb.drift.recognize" "Show Kit the cork" "show cork float to kit" ,CHOICE-INTERACT 79>)>>
