<SYNTAX SHOW OBJECT (HAVE) TO OBJECT (FIND ACTORBIT) (IN-ROOM) = V-EBB-SHOW>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
    <TELL "Score: " N ,SCORE " of " N ,SCORE-MAX " points, in " N ,MOVES>
    <COND (<1? ,MOVES> <TELL " move.">) (T <TELL " moves.">)>
    <CRLF>
    <TELL "Rank: " <GET ,RANKINGS <+ </ ,SCORE 15> 1>> "." CR>
    ,SCORE>

<ROUTINE GO ()
 <V-VERSION> <CRLF>
 <SETG COMPACT-ROOM-LISTS T> <SETG HERE ,CAUSEWAY> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <TELL "Nine winters since the last ferry sank. “Think my mug’s still in the tide-house?” asks your brother Kit. You promised to go inside with him." CR CR> <TELL D ,HERE CR>
 <V-LOOK> <MAIN-LOOP> <AGAIN>>

<SYNTAX HINT = V-BOOK-HINT>
<SYNONYM HINT HINTS HELP>
<SYNTAX LISTEN = V-EBB-LISTEN>
<SYNTAX SMELL = V-EBB-SMELL>
<SYNTAX PUT OBJECT (HELD CARRIED ON-GROUND IN-ROOM MANY) IN OBJECT = V-EBB-PUT>

<ROUTINE V-EBB-PUT ()
 <COND (<AND <EQUAL? ,PRSO ,EBB-FACE> <EQUAL? ,PRSI ,EBB-SIGHT-HOOD>>
        <PERFORM ,V?LOOK-INSIDE ,EBB-SIGHT-HOOD> <RTRUE>)
       (<NOT <PRE-PUT>> <PERFORM ,V?PUT ,PRSO ,PRSI>)>>

<ROUTINE V-EBB-LISTEN ()
 <COND (<EQUAL? ,HERE ,CAUSEWAY> <PERFORM ,V?LISTEN ,ECAUSE>)
       (<EQUAL? ,HERE ,HALL> <PERFORM ,V?LISTEN ,ESTAIRS>)
       (<EQUAL? ,HERE ,KITCHEN> <TELL "There is a little tick from the range, the sound iron makes when a fire has just gone out." CR>)
       (<EQUAL? ,HERE ,OFFICE> <TELL "The tally sheet's bottom corner ticks against its board. It sounds like someone waiting to be counted." CR>)
       (<EQUAL? ,HERE ,LANTERN-LANDING> <TELL "You listen for a drip. None of the water ever falls." CR>)
       (<EQUAL? ,HERE ,LANTERN> <PERFORM ,V?LISTEN ,ESHUT>)
       (<EQUAL? ,HERE ,GALLERY> <PERFORM ,V?LISTEN ,EGALLERY>)
       (T <TELL "Nothing changes while you stand still." CR>)>
 <RTRUE>>

<ROUTINE V-EBB-SMELL ()
 <COND (<EQUAL? ,HERE ,CAUSEWAY> <PERFORM ,V?SMELL ,ESEA>)
       (<EQUAL? ,HERE ,HALL> <PERFORM ,V?SMELL ,EBENCH>)
       (<EQUAL? ,HERE ,KITCHEN> <PERFORM ,V?SMELL ,ERANGE>)
       (<EQUAL? ,HERE ,OFFICE> <PERFORM ,V?SMELL ,ETALLY>)
       (<EQUAL? ,HERE ,LANTERN-LANDING> <PERFORM ,V?SMELL ,EWATER>)
       (<EQUAL? ,HERE ,LANTERN> <TELL "Salt has dried on the window frames, but the glass smells warm, like the inside of a lamp." CR>)
       (<EQUAL? ,HERE ,GALLERY> <TELL "The wind smells of seaweed where it enters the gallery and of wet iron where it leaves." CR>)
       (T <TELL "Nothing changes while you stand still." CR>)>
 <RTRUE>>
<SYNTAX TURN OBJECT = V-SPIN>

<ROUTINE SHOW-HINT (KEY ATTENTION DIRECTION INFERENCE)
    <COND (<EQUAL? ,HINT-KEY .KEY>
           <COND (<L? ,HINT-LEVEL 3>
                  <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>)
          (T <SETG HINT-KEY .KEY> <SETG HINT-LEVEL 1>)>
    <COND (<EQUAL? ,HINT-LEVEL 1> <TELL .ATTENTION CR>)
          (<EQUAL? ,HINT-LEVEL 2> <TELL .DIRECTION CR>)
          (T <TELL .INFERENCE CR>)>
    <RTRUE>>

<ROUTINE V-BOOK-HINT ()
 <COND (<NOT ,MUG-SEEN>
        <SHOW-HINT 1
           "Kit wants to know what the tide-house still has of his."
           "The mug stands where someone left it."
           "Wear on the mug records a habit Kit might remember.">)
       (<NOT ,TALLY-READ>
        <SHOW-HINT 2
           "Every ferry kept a count."
           "The office holds the official record."
           "The tally sheet accounts for who came back. One person is missing.">)
       (<NOT ,PLATE-READ>
        <SHOW-HINT 3
           "The light was aimed at a berth."
           "The landing instructions explain the positions."
           "The signal plate explains the markings for the berths.">)
       (<NOT <FSET? ,ESHUT ,OPENBIT>>
        <SHOW-HINT 4
           "The beam has nowhere to shine."
           "The lantern room has a window."
           "The shutter sits between the lens and the sea.">)
       (<NOT ,LENS-READY>
        <SHOW-HINT 5
           "The glass can turn."
           "Each notch matches a berth from the ferry's history."
           "The extra notch marks the berth no boat returned to.">)
       (T
        <SHOW-HINT 6
           "Kit is waiting on the gallery now."
           "The gallery is east of the lantern room."
           "The bell calls the shore to witness. The brake holds the clapper still.">)>>

<ROUTINE CAUSEWAY-F (RARG)
 <COND (<AND <EQUAL? .RARG ,M-ENTER> <NOT ,LENS-READY>> <MOVE ,EKIT ,CAUSEWAY> <MOVE ,EBAG ,CAUSEWAY> <RFALSE>)
  (<EQUAL? .RARG ,M-LOOK> <TELL "The sea sucks at both sides of the causeway.">
 <COND (,LENS-READY <TELL " Only your own boots answer the stones.">)
       (T <TELL " Kit walks a pace behind you.">)>
 <TELL " A light burns in the tide-house north." CR>)>>

<ROUTINE HALL-F (RARG)
 <COND (<AND <EQUAL? .RARG ,M-ENTER> <NOT ,LENS-READY> <NOT <IN? ,EKIT ,HALL>>>
        <MOVE ,EKIT ,HALL> <MOVE ,EBAG ,HALL>
        <TELL "Kit sets his bag beside the bench." CR>
        <RFALSE>)
  (<EQUAL? .RARG ,M-LOOK> <TELL "Rain pools on the waiting bench.">
 <COND (<AND <IN? ,EKIT ,HERE> <FSET? ,EBENCH ,TOUCHBIT>>
        <TELL " Kit sits at the far end, his bag beside him.">)
       (<IN? ,EKIT ,HALL> <TELL " Kit stands by his bag, watching rainwater creep closer.">)
       (T <TELL " Kit's bag is gone. The bench is dry where it sat.">)>
 <TELL " Stairs north. Kitchen west, office east, causeway south. A model boat gleams northeast; a nameplate catches the light northwest." CR>)>>

<ROUTINE KITCHEN-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Moonlight crosses the cold iron range. A child's mug sits on the dusty shelf. The waiting hall is east." CR>)>>

<ROUTINE OFFICE-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Vinegar hangs in the air. An old tally sheet curls on the wall. The hall is west." " A step north reaches the sight window." CR>)>>

<ROUTINE EBB-LANTERN-LANDING-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Beads of water creep up the wall past a brass signal plate. The stairs descend south to the hall, and a ladder climbs to the lantern room." CR>)>>

<ROUTINE LANTERN-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "The signal lens turns rain on the glass violet.">
 <COND (<FSET? ,ESHUT ,OPENBIT> <TELL " The seaward shutter stands open.">)
       (T <TELL " The seaward shutter is shut.">)>
 <COND (,LENS-READY <TELL " The beam holds on one empty patch of water.">)>
 <TELL " A ladder descends to the landing. The gallery runs east." CR>)>>

<ROUTINE GALLERY-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Wind hums under the gallery roof. A brass witness bell hangs within reach.">
 <COND (,LENS-READY
        <COND (<FSET? ,EBELL ,TOUCHBIT> <TELL " Kit stands beside the bell, his hand off the clapper brake.">)
              (<FSET? ,EBRAKE ,TOUCHBIT> <TELL " Kit stands beside you. His hand lies still beside the brake.">)
              (T <TELL " Kit rests his thumb on the clapper brake.">)>)>
 <TELL " The lantern room is west." " The gallery continues east past the witness rail." CR>)>>

<ROUTINE EBENCH-F ()
 <COND
  (<VERB? EXAMINE> <TELL "A long wooden bench, worn shiny at both ends. Nobody sat in the middle unless a whole family was waiting for the boat." CR>)
  (<VERB? CLIMB-ON CLIMB-FOO> <TELL "You sit at one end. After a moment you notice you have left room at the other end, the way you always did." CR>
   <COND (<AND ,EBB-KNOCK-ANSWERED <NOT <FSET? ,EBENCH ,TOUCHBIT>> <IN? ,EKIT ,HALL>>
          <FSET ,EBENCH ,TOUCHBIT> <SCORE-UPD 5>
          <TELL "You pat the wood. Kit sits. The bench creaks once beneath you, and not at all beneath him." CR>)>
   <RTRUE>)
  (<VERB? RUB> <TELL "The wood is damp all along, except for one dry patch where Kit's bag was set down." CR>)
  (<VERB? LOOK-UNDER> <TELL "Dust, a dead moth, and a child's chalk mark showing how far the tide once came in." CR>)
  (<VERB? SMELL> <TELL "Wet wood and tar, the smell of every winter you spent waiting here." CR>)
  (<VERB? TAKE MOVE> <TELL "It is fixed to the floor, so that the storms couldn't throw it about." CR>)>>

<ROUTINE EKIT-F ()
 <COND
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,EMUG>>
   <TELL "“My mug? It should still be in the kitchen.” Kit pulls his sleeves over his fingers. “Leave it there. I know where to find it.”" CR>)
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,EBB-PROMISE>>
   <TELL "“You said you’d wait for me.” Kit looks toward the door. “I remembered that.”" CR>)
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,EBB-MODEL-FERRY>>
   <TELL "Kit looks out at the water. “The last ferry. We didn’t call it that then.”" CR>)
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

;"Kit keeps the other half of a childhood signal. He answers from the
hall, never from the gallery or an empty room."
<GLOBAL EBB-KNOCK-PENDING <>>
<GLOBAL EBB-KNOCK-ANSWERED <>>
<ROUTINE I-EBB-KITCHEN-WALL ()
 <SETG EBB-KNOCK-PENDING <>>
 <COND (<NOT <IN? ,EKIT ,HALL>> <RFALSE>)>
 <SETG EBB-KNOCK-ANSWERED T> <SCORE-UPD 5>
 <COND (<EQUAL? ,HERE ,KITCHEN>
        <TELL "Two quick knocks come back through the wall. A pause. One more. Your fingers remember before you do: the signal for saving a seat." CR>)
       (<EQUAL? ,HERE ,HALL>
        <TELL "Kit taps twice on the kitchen wall, waits, then taps once more. He used to do that when he wanted you to save him a seat." CR>)
       (T <RFALSE>)>>

<ROUTINE EMUG-F ()
 <COND
  (<VERB? EXAMINE SEARCH READ LOOK-UNDER> <COND (<NOT ,MUG-SEEN> <SCORE-UPD 3>)> <SETG MUG-SEEN T> <TELL "The white glaze is clean around the lip and chipped where Kit always knocked his teeth on it. Someone has scraped his initials off the side. But under the handle, where no one else would think to look, he scratched them in again himself: K. R." CR>)
  (<VERB? TAKE> <TELL "You lift it off its clean ring and set it back again." CR> <PERFORM ,V?EXAMINE ,EMUG> <RTRUE>)
  (<VERB? SMELL> <TELL "Faintly, impossibly, of warm cocoa." CR>)
  (<VERB? RUB> <TELL "The lip is smooth and slightly warm, as if it has only just been put down." CR>)
  (<VERB? LOOK-INSIDE> <TELL "It is empty, dry and clean. No dust has settled in it in nine winters." CR>)
  (<VERB? KNOCK> <TELL "You tap the glaze. Two notes answer: one from the mug, and a fainter one from the wall behind the ledge." CR>
   <COND (<AND <IN? ,EKIT ,HALL> <NOT ,EBB-KNOCK-PENDING> <NOT ,EBB-KNOCK-ANSWERED>>
          <SETG EBB-KNOCK-PENDING T>
          <ENABLE <QUEUE I-EBB-KITCHEN-WALL 2>>)>
   <RTRUE>)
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
  (<VERB? EXAMINE READ SEARCH> <COND (<NOT ,TALLY-READ> <SCORE-UPD 3>)> <SETG TALLY-READ T> <TELL "The sheet records the ferry's last crossing. Three names went out on the boat, and only two were counted back. The keeper did not count the third; he struck the line out instead. In the margin, in your own handwriting, are the words “I said the third was never there.” Under the struck line, the initials K. R. can still be made out." CR>)
  (<VERB? LOOK-BEHIND LOOK-UNDER>
   <COND (<NOT ,TALLY-READ> <SCORE-UPD 3>)> <SETG TALLY-READ T>
   <TELL "You lift a loose corner without pulling out the pins. On the back the keeper's first two entries stand out like seams. Under the hard stroke through the third you feel the two small letters he wrote first: K. R. The margin has the marks of a different hand. You know its first looping I; you were old enough to write it and old enough to know what you meant: “I said the third was never there.”" CR>)
  (<VERB? RUB> <TELL "Under your fingertip the struck-out line is rough, where someone scrubbed at it with vinegar to lift the ink." CR>)
  (<VERB? SMELL> <TELL "Vinegar, strongest of all on the third line." CR>)
  (<VERB? TAKE MOVE> <TELL "It is pinned fast to its board, and you don't want to carry it." CR>)
  (<VERB? DESTROY> <TELL "You tore enough out of this house nine winters ago." CR>)>>

<ROUTINE EPLATE-F ()
 <COND
  (<VERB? EXAMINE READ> <COND (<NOT ,PLATE-READ> <SCORE-UPD 3>)> <SETG PLATE-READ T> <TELL "Instructions for a search at sea, stamped in brass. OPEN the seaward shutter. TURN the lens until it holds the missing berth, the place where the lost boat should be, in its light. Then, on the gallery, RING the bell to call the shore as witnesses, or PULL the brake to keep a private vigil instead. NEVER sound the bell into an unlit sea." CR>)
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
    (<NOT <FSET? ,ESHUT ,OPENBIT>> <TELL "The beam breaks on the closed shutter. The glass trembles with trapped light." CR>)
    (<OR <NOT ,MUG-SEEN> <NOT ,TALLY-READ> <NOT ,PLATE-READ>>
     <TELL "You turn it a notch, then stop. Which berth was left empty? You don't know yet. The signal instructions on the landing, and the records and keepsakes in the rooms below, would tell you; a lucky turn won't." CR>)
    (T <SETG LENS-READY T> <SCORE-UPD 10> <FCLEAR ,EBRAKE ,INVISIBLE> <MOVE ,EKIT ,GALLERY> <REMOVE ,EBAG>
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
    (T <COND (<NOT ,EBB-ENDING> <SCORE-UPD 6>)> <SETG EBB-ENDING T> <EBB-RETURN-DETAIL> <EBB-SIGHT-CODA> <EBB-DRIFT-CODA>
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
  (<VERB? MOVE PULL> <COND (,LENS-READY <COND (<NOT ,EBB-ENDING> <SCORE-UPD 6>)> <SETG EBB-ENDING T>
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
  (<VERB? EXAMINE> <TELL "The tide-house stands on its rock at the end of the causeway, tall and narrow, with the glass lantern room on top. One window is lit, a steady yellow light. No one has kept the house for years, and it has never had electricity." CR>)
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
  (<VERB? EXAMINE> <TELL "Kit's old canvas kit bag, the one he took on the ferry. The canvas is so wet the red stitching looks black." CR>)
  (<VERB? OPEN SEARCH LOOK-INSIDE TAKE MOVE> <COND (<IN? ,EKIT ,HERE> <TELL "Kit puts his hand flat on the bag before you can touch it. “Not yet,” he says." CR>)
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

<VOC-EXACT-FIRST "unfold" "open">
<VOC-EXACT-FIRST "unroll" "open">

<GLOBAL HINT-KEY 0>
<GLOBAL HINT-LEVEL 0>

<GLOBAL EBB-WITNESS-1-USED <>>
<GLOBAL EBB-KEEP-9-USED <>>

<ROUTINE EBB-WITNESS-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The mark was cut right where shore witnesses could see a child pressing both hands to the rail." CR>)
  (<VERB? RUB>
   <COND (,EBB-WITNESS-1-USED <TELL "The cut is old, even with the surface wet." CR>)
         (T <SETG EBB-WITNESS-1-USED T> <SCORE-UPD 5> <TELL "There is salt inside the mark, not fresh wood. Kit stood here in a storm long before he was tall enough to ring the bell." CR>)>)
  (T <RFALSE>)>>

<ROUTINE EBB-WITNESS-1-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "A child's thumbnail would fit the nick in the low witness rail. The outside gallery is to the west." CR>
  <RTRUE>)>>

<ROUTINE EBB-KEEP-9-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Its screws were painted over more than once. There is room for two names if you count the gap between the screws." CR>)
  (<VERB? RUB>
   <COND (,EBB-KEEP-9-USED <TELL "The second space remains clear on the nameplate." CR>)
         (T <SETG EBB-KEEP-9-USED T> <SCORE-UPD 5> <TELL "You wipe away the room's salt. The second name was written by a different hand but not a less careful one." CR>)>)
  (T <RFALSE>)>>

<ROUTINE EBB-KEEP-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "The enameled nameplate catches a rectangle of grey light just past the edge of the desk. The waiting hall is southeast." CR>
  <RTRUE>)>>

<ROUTINE EBB-ANNEX-HINT ()
 <RFALSE>>

<ROUTINE EBB-RETURN-DETAIL ()
 <COND (<FSET? ,EBENCH ,TOUCHBIT>
        <TELL "For once you know exactly where he sat." CR>)>
 <RFALSE>>

<ROUTINE EBB-DRIFT-CODA ()
 <COND (<AND ,EBB-WITNESS-1-USED ,EBB-KEEP-9-USED>
        <TELL "The nick in the rail is the height of his hand at seven. The name beside yours at the desk is in his grown-up writing. Both belong to him." CR>)>>

;"Reader-facing suggestions for open routes."
<ROUTINE SUGGEST-ACTIONS ()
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
               <SETG EBB-SIGHT-SHARED T> <SCORE-UPD 5>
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
               <COND (<NOT ,EBB-SIGHT-SAW-REFLECTION> <SCORE-UPD 5>)> <SETG EBB-SIGHT-SAW-REFLECTION T>
               <TELL "A second light hangs a hand's width behind the first. If you shift your head, it slides past the pinhole. It moves with this pane, not with the water." CR>)
              (T <COND (<NOT ,EBB-SIGHT-SAW-NORMAL> <SCORE-UPD 5>)> <SETG EBB-SIGHT-SAW-NORMAL T>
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
               <TELL "The screen lies flat against the window. No light reaches the sight box." CR>)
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
