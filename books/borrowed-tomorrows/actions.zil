;"Showing a possession brings it into the conversation. Only GIVE offers it."
<SYNTAX SHOW OBJECT (HAVE) TO OBJECT (FIND ACTORBIT) (IN-ROOM) = V-SHOW>
<ROUTINE V-SHOW ()
 <COND (<AND <EQUAL? ,PRSI ,BT-IVO> <EQUAL? ,PRSO ,LEAF>>
        <COND (,WIDE-LOAN <TELL "Ivo points to the space beside your name. “Who else gets to go there?”" CR>)
              (T <TELL "Ivo studies the little box. “There’s only room for your name. Where would mine go?”" CR>)>)
       (<AND <EQUAL? ,PRSI ,BT-EDDA> <EQUAL? ,PRSO ,LEAF ,BT-RED-BOOT>>
        <PERFORM ,V?TELL ,PRSI ,PRSO>)
       (<FSET? ,PRSI ,ACTORBIT> <TELL "That draws little interest." CR>)
       (T <TELL "Who do you want to show it to?" CR>)>
 <RTRUE>>

<SYNTAX WAVE TO OBJECT = V-WAVE>
<SYNTAX UNFOLD OBJECT = V-UNFOLD>
<SYNTAX UNFOLD OUT OBJECT = V-UNFOLD>
<SYNONYM UNFOLD SPREAD FLATTEN>
<SYNTAX FOLD OBJECT = V-FOLD>
<SYNTAX READ ALOUD OBJECT (FIND READBIT) (HELD CARRIED ON-GROUND IN-ROOM) = V-READ>
<SYNTAX UNCLIP OBJECT = V-UNCLIP>
<SYNTAX CLIP OBJECT (HELD HAVE) IN OBJECT = V-PUT PRE-PUT>
<SYNTAX CLIP OBJECT (HELD HAVE) TO OBJECT = V-PUT PRE-PUT>
<SYNTAX OFFER OBJECT TO OBJECT = V-BT-GIVE-TAG>
<SYNTAX ATTACK OBJECT = V-ATTACK>
<SYNTAX HINT = V-BOOK-HINT>
<SYNONYM HINT HINTS HELP>
<ROUTINE V-UNFOLD ()
 <COND (<NOT <EQUAL? ,PRSO ,LEAF>> <TELL "That doesn't unfold." CR>)
       (,WIDE-LOAN <TELL "It's already opened out as wide as your arms." CR>)
       (<NOT <HELD? ,LEAF>> <TELL "You'd need to be holding the page first." CR>)
       (<EQUAL? ,HERE ,FOLDING> <PERFORM ,V?PUT-ON ,LEAF ,BOARD> <RTRUE>)
       (T <TELL "You pick at the folds, but they're old and stiff, and they spring shut again as soon as you let go. The page needs a flat, steady place to be smoothed open." CR>)>>

<ROUTINE V-FOLD ()
 <COND (<NOT <EQUAL? ,PRSO ,LEAF>> <TELL "That doesn't fold." CR>)
       (,WIDE-LOAN <TELL "Folded up small again, it would only have room for one name. You leave it open." CR>)
       (T <TELL "It's already folded as small as it will go." CR>)>>

<ROUTINE V-UNCLIP ()
 <COND (<AND <EQUAL? ,HERE ,TERRACE> <IN? ,LEAF ,FRAME> <EQUAL? ,PRSO ,LEAF ,FRAME>>
        <PERFORM ,V?TAKE ,LEAF> <RTRUE>)
       (T <TELL "There's nothing clipped in there to take out." CR>)>>

<ROUTINE SHOW-HINT (KEY ATTENTION DIRECTION ACTION INFERENCE)
    <COND (<EQUAL? ,HINT-KEY .KEY>
           <COND (<L? ,HINT-LEVEL 4>
                  <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>)
          (T
           <SETG HINT-KEY .KEY>
           <SETG HINT-LEVEL 1>)>
    <COND (<EQUAL? ,HINT-LEVEL 1> <TELL .ATTENTION CR>)
          (<EQUAL? ,HINT-LEVEL 2> <TELL .DIRECTION CR>)
          (<EQUAL? ,HINT-LEVEL 3> <TELL .ACTION CR>)
          (T <TELL .INFERENCE CR>)>
    <RTRUE>>

<ROUTINE V-BOOK-HINT ()
 <COND (<NOT <EQUAL? ,HERE ,LENDING ,FOLDING ,BASIN ,TERRACE>>
        <BT-ANNEX-HINT>)
       (<AND <IN? ,LEAF ,CASE> <NOT <FSET? ,CASE ,OPENBIT>>>
        <SHOW-HINT 1
           "The lending hall keeps something for the market."
           "The cabinet has a little door."
           "The little door has a handle and no keyhole."
           "The gold light slips through the seam around the cabinet door.">)
       (<IN? ,LEAF ,CASE>
        <SHOW-HINT 2
           "The page is waiting."
           "It is inside the cabinet."
           "The paper looks folded."
           "The little page in the cabinet is the same color as the light outside it.">)
       (<IN? ,LEAF ,FRAME>
        <SHOW-HINT 8
           "The page is spread for the whole market."
           "The reading terrace faces the street."
           "The frame holds the page at just the right height for a speaker."
           "A voice at the reading frame will carry to everyone below the terrace.">)
       (<AND <NOT ,WIDE-LOAN> <NOT ,RECEIPT-READ>>
        <SHOW-HINT 3
           "The tomorrow leaf is old and stiff."
           "The dry basin holds a record of what happened to this page."
           "Someone added a note in the margin of the old loan receipt."
           "The receipt by the basin records who gets the sun on a day loaned to one person.">)
       (<NOT <HELD? ,LEAF>>
        <SHOW-HINT 4
           "You set the leaf down somewhere."
           "Retrace your steps through the library."
           "Its light is brighter than anything around it."
           "The library has no other supply of tomorrow’s daylight.">)
       (<AND <NOT ,WIDE-LOAN> <NOT ,BOARD-READ>>
        <SHOW-HINT 5
           "The folds are stubborn."
           "The folding room has something built for paper."
           "Tiny letters run along the rim of the folding board."
           "The words carved into the board tell how the old folds can give way.">)
       (<NOT ,WIDE-LOAN>
        <SHOW-HINT 6
           "The page needs a flat, steady surface."
           "The folding board is built for exactly this."
           "The board is wider than the folded page. There is room for the corners to spread out."
           "The folding board has space for all four corners of the leaf at once.">)
       (T
        <SHOW-HINT 7
           "The page is open and wide."
           "The reading terrace faces the market."
           "The reading frame on the terrace has a clip at each end."
           "The clips on the reading frame are exactly as far apart as the edges of the unfolded leaf.">)>>

<ROUTINE GO ()
 <V-VERSION> <CRLF>
 <SETG COMPACT-ROOM-LISTS T>
 <SETG HERE ,LENDING> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <TELL "You promised the baker you'd fetch the tomorrow leaf from the library so the whole market could share its day. When you call for a librarian, nobody answers." CR CR>
 <TELL D ,HERE CR>
 <V-LOOK> <MAIN-LOOP> <AGAIN>>

<ROUTINE LENDING-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "The lending cabinet stands against the window. ">
        <COND (,ON-LOAN <TELL "Only today's stripe of sunlight falls on the boards.">)
              (T <TELL "A narrow stripe of gold light slips through the cabinet door and falls beside today's sunlight.">)>
        <TELL " An arch opens east into the folding room. The basin is north and Scribes' Step is west." CR>)>>
<ROUTINE FOLDING-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "The folding board almost fills the Folding Room. An arch opens west to the lending hall, stairs climb north to the reading terrace, and the Tile Locker is south. The Second Floor is east." CR>)>>
<ROUTINE BASIN-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "A stone trough runs out through a gap toward the market.">
        <COND (,ON-LOAN <TELL " Water has backed out of the trough.">)
              (T <TELL " Water trickles through it.">)>
        <TELL " A loan receipt is pressed to the wall. The lending hall is south, the reading terrace east, and Appeals Seat is west." CR>)>>
<ROUTINE TERRACE-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "A brass reading frame faces the market from the Reading Terrace.">
        <COND (<IN? ,LEAF ,FRAME> <TELL " The clipped tomorrow leaf lifts at the corners.">)
              (,ON-LOAN <TELL " The market's shadows have stopped lengthening.">)
              (T <TELL " Market shadows lengthen below.">)>
        <TELL " Stairs south descend to the folding room. The basin is west and Moon Turn east." CR>)>>

<ROUTINE BT-CASE-HANDLE-F ()
 <COND (<VERB? EXAMINE> <TELL "A small wooden handle is screwed to the cabinet door. There is no keyhole." CR>)
       (<VERB? MOVE OPEN> <PERFORM ,V?OPEN ,CASE> <RTRUE>)
       (<VERB? PUSH CLOSE> <PERFORM ,V?CLOSE ,CASE> <RTRUE>)
       (<VERB? TAKE> <TELL "The handle is screwed to the door." CR>)>>

<ROUTINE CASE-F ()
 <COND
       (<VERB? CLOSE>
        <COND (<FSET? ,CASE ,OPENBIT> <FCLEAR ,CASE ,OPENBIT>
               <TELL "The little door catches with a click, the sound of a book closing." CR>)
              (T <TELL "The little door is already shut. The wood fits so neatly you can barely see the join." CR>)>)
       (<VERB? RUB>
        <TELL "Your finger follows a polished crescent in the wood. Many other thumbs have waited right there before opening the door." CR>)
       (<AND <VERB? OPEN SEARCH LOOK-INSIDE> <NOT <FSET? ,CASE ,OPENBIT>>>
        <FSET ,CASE ,OPENBIT>
        <COND (<IN? ,LEAF ,CASE> <TELL "You open the cabinet's little door. Inside, all alone on the shelf, lies a tomorrow leaf." CR>)
              (T <TELL "You open the empty cabinet." CR>)>)
       (<VERB? EXAMINE SEARCH>
        <COND (<FSET? ,CASE ,OPENBIT>
               <COND (<IN? ,LEAF ,CASE> <TELL "One tomorrow leaf lies on the shelf of the open cabinet. There's room for many more, but there is only one." CR>)
                     (T <TELL "The open cabinet holds only a pale, page-shaped patch where a piece of paper used to lie." CR>)>)
              (T <TELL "The cabinet is made of dark wood, with a little door that is closed. A brass label on the front says ONE DAY PER BORROWER." CR>)>)
       (<AND <VERB? PUT> <EQUAL? ,PRSI ,CASE> <EQUAL? ,PRSO ,LEAF>>
        <COND (<NOT <FSET? ,CASE ,OPENBIT>> <TELL "Open the cabinet first." CR>)
              (T <MOVE ,LEAF ,CASE> <SETG ON-LOAN <>> <SETG WIDE-LOAN <>>
                 <TELL "You return the leaf. The cabinet folds it back to its old small size, and the extra stripe of sun comes back to the floor." CR>)>)
       (<VERB? READ>
        <TELL "The brass label says ONE DAY PER BORROWER. Underneath, much smaller, someone has scratched: per borrower? or per town?" CR>)
       (<VERB? KNOCK>
        <COND (<AND <IN? ,LEAF ,CASE> <NOT <FSET? ,CASE ,OPENBIT>>>
               <TELL "Tock, tock. Inside, something light shifts on the shelf, like a page settling down." CR>)
              (T <TELL "Tock, tock. The cabinet sounds hollow." CR>)>)
       (<VERB? LISTEN>
        <COND (<IN? ,LEAF ,CASE> <TELL "With your ear to the wood you hear a faint rustle, like someone turning over in their sleep." CR>)
              (T <TELL "Nothing. The empty cabinet is as quiet as a closed book." CR>)>)
       (<VERB? SMELL>
        <TELL "Cedar wood and old paper, the smell of a drawer nobody has opened in years." CR>)
       (<VERB? ATTACK KICK>
        <TELL "You would never hurt the library's cabinet. It has looked after the last of tomorrow for a long time." CR>)
       (<AND <VERB? MOVE PUSH TAKE> <EQUAL? ,PRSO ,CASE>>
        <TELL "You lean on the cabinet with all your weight. It's far too heavy to budge, and someone clearly pushed it against the window on purpose." CR>)
       (<VERB? LOOK-BEHIND>
        <TELL "You peer into the gap. A pencil mark on the sill shows exactly where the cabinet had to stand to catch tomorrow's light." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "Only dust, and four long scrapes on the floor where the cabinet's feet were dragged to the window." CR>)>>
<ROUTINE STRIPES-F ()
 <COND (<VERB? EXAMINE>
        <COND (,ON-LOAN <TELL "Today's stripe of sunlight lies on the floor, ordinary and yellow. Next to it, where tomorrow's narrow golden stripe used to be, the boards look grey and cold." CR>)
              (T <TELL "Today’s sunlight lies on the floor in a wide yellow stripe. Beside it a thin band of deeper gold shines through the seam of the cabinet door. That must be tomorrow, shining a little early." CR>)>)
       (<VERB? RUB>
        <COND (,ON-LOAN <TELL "You put your hand where tomorrow's stripe used to be. The floor is cold, like a seat nobody has sat in." CR>)
              (T <TELL "You hold your hand in the golden stripe. It's warmer than today's light, like a promise someone means to keep." CR>)>)
       (<VERB? TAKE>
        <TELL "You try to scoop up a stripe of sunlight, but it just lies on top of your hands. Light doesn't come in pieces." CR>)
       (<VERB? LOOK-INSIDE OPEN CLOSE>
        <TELL "The big window doesn't open. Through it you can see the rooftops of the town, all waiting." CR>)>>
<ROUTINE BOARD-F ()
 <COND
       (<AND <VERB? PUT-UNDER> <EQUAL? ,PRSI ,BOARD> <EQUAL? ,PRSO ,LEAF>>
        <TELL "Under the board would be a poor place for a day that needs spreading out. You keep hold of it." CR>)
       (<VERB? CLIMB-ON>
        <TELL "It is big enough to nap on, but the library has left the board clear for readers. You keep your shoes on the floor." CR>)
       (<VERB? EXAMINE READ>
        <COND (<NOT ,BOARD-READ> <SCORE-UPD 3>)>
        <SETG BOARD-READ T>
        <TELL "The edges shine from years of elbows. A golden leaf is carved into the wood. The inscription reads, ONLY THE WEIGHT OF A WHOLE DAY CAN OPEN THE OLD FOLDS. Nothing anywhere says you aren't allowed to.">
        <COND (<HELD? ,LEAF> <TELL " You have the tomorrow leaf in your hand.">)>
        <CRLF>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,BOARD> <EQUAL? ,PRSO ,LEAF>>
        <COND (,WIDE-LOAN <TELL "You've already opened every fold." CR>)
              (T <COND (<NOT ,BT-WIDE-SCORED> <SETG BT-WIDE-SCORED T> <SCORE-UPD 5>)> <SETG WIDE-LOAN T>
                 <TELL "You lay the tomorrow leaf on the board, gold side up, and smooth the old folds open with your palm. Fold after fold lets go, and the little square opens out to the width of your arms. Your name is still there in its corner, with plenty of room alongside it now. You lift it back up carefully. From the stairs north you can see the terrace railing above the market." CR>)>)
       (<VERB? RUB>
        <TELL "The edges are worn smooth by a thousand hands, but the middle still feels rough and new. People have folded things here for years. Hardly anyone has unfolded anything." CR>)
       (<VERB? KNOCK>
        <TELL "Tonk. Good solid wood. It would hold a whole sky's worth of paper." CR>)
       (<VERB? SMELL>
        <TELL "Beeswax and sawdust." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "Underneath, the board stands on four sturdy legs. Nothing hides there except a little sawdust." CR>)
       (<VERB? TAKE MOVE>
        <TELL "The board is as long as a bed and bolted to the floor. It's meant to stay where people can use it." CR>)>>
<ROUTINE RECEIPT-F ()
 <COND (<VERB? EXAMINE READ>
        <COND (<NOT ,RECEIPT-READ> <SCORE-UPD 3>)>
        <SETG RECEIPT-READ T>
        <TELL "It's an old library receipt, written in careful letters: SUN ON A PRIVATE LOAN IS SUN THE VILLAGE CAN'T USE. A DAY BELONGS TO EVERYONE WHO HEARS ITS STORY FROM THE TERRACE. Underneath, in a different, scratchier hand, someone has added: I was here first." CR>)
       (<VERB? TAKE MOVE>
        <TELL "It's stuck fast. It has been pressed against the stone so long that it's almost part of the wall." CR>)
       (<VERB? RUB>
        <TELL "The paper is thin and cool. The scratchy line at the bottom is pressed in deep, as if whoever wrote it was cross." CR>)
       (<VERB? SMELL>
        <TELL "Damp stone and old ink." CR>)>>
<ROUTINE RILL-F ()
 <COND
       (<VERB? KNOCK KICK>
        <COND (,ON-LOAN <TELL "The dry channel echoes all the way to the gap. You wait; nothing splashes back." CR>)
              (T <TELL "Your tap sends a tiny wrinkle across the water. It straightens out and heads for town." CR>)>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,RILL>>
        <TELL "Paper and water don't mix. You keep the " D ,PRSO " dry." CR>)
       (<VERB? DRINK DRINK-FROM>
        <COND (,ON-LOAN <TELL "There isn't a drop left to drink." CR>)
              (T <TELL "You cup a little water from the trough. It's cool and tastes faintly of stone." CR>)>)
       (<VERB? TAKE>
        <COND (,ON-LOAN <TELL "There's nothing to take. The trough is bone dry." CR>)
              (T <TELL "The water runs through your fingers and hurries on toward the market." CR>)>)
       (<VERB? EXAMINE>
        <COND (,ON-LOAN <TELL "The trough is completely dry. It looks as if the water stopped, turned around, and went back the way it came." CR>)
              (T <TELL "A long stone channel. Clear water travels along it, out through a gap in the wall and down toward the market." CR>)>)
       (<VERB? LISTEN>
        <COND (,ON-LOAN <TELL "Nothing at all. The stone gives back the hollow sound of a cup with nothing in it." CR>)
              (T <TELL "Water travels along the trough and off toward the market. It makes a sound like pages turning." CR>)>)
       (<VERB? RUB>
        <COND (,ON-LOAN <TELL "The stone is bone dry, and strangely warm, as if it is waiting." CR>)
              (T <TELL "The water is cool and runs over your fingers, tugging them gently toward the market." CR>)>)
       (<VERB? LOOK-INSIDE SEARCH>
        <COND (,ON-LOAN <TELL "Not a drop, not even a damp spot." CR>)
              (T <TELL "Your reflection ripples along with the water, hurrying off toward the market." CR>)>)
       (<VERB? SMELL>
        <TELL "Cold stone and river weed." CR>)>>
<ROUTINE FRAME-F ()
 <COND
       (<VERB? LISTEN>
        <COND (<IN? ,LEAF ,FRAME> <TELL "The corners rustle twice. It sounds almost like someone taking a breath to speak." CR>)
              (T <TELL "The empty clips chatter in the wind, a tiny audience waiting for a page." CR>)>)
       (<VERB? UNCLIP> <V-UNCLIP> <RTRUE>)
       (<VERB? LOOK-BEHIND>
        <TELL "From the market side the frame would look like a little window. Anyone below will see the whole page at once." CR>)
       (<VERB? EXAMINE>
        <TELL "A brass stand with two clips, made to hold a page up for the whole market to see. The clips are set very far apart, much too far for an ordinary little folded page.">
        <COND (<IN? ,LEAF ,FRAME> <TELL " The tomorrow leaf fits them both.">)
              (<AND <HELD? ,LEAF> ,WIDE-LOAN> <TELL " The wide tomorrow leaf might fit them both.">)>
        <CRLF>)
       (<VERB? READ>
        <COND (<IN? ,LEAF ,FRAME> <PUBLISH-LOAN>)
              (T <TELL "There isn't a page in the frame yet." CR>)>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSO ,LEAF> <EQUAL? ,PRSI ,FRAME>>
        <COND (,WIDE-LOAN <MOVE ,LEAF ,FRAME> <FSET ,LEAF ,NDESCBIT> <TELL "You clip the wide page in. Both clips hold, and the tomorrow leaf points out toward the roofs of the town." CR>)
              (T <TELL "You try to clip the leaf in, but folded up like this it is far too small: it won't reach the second clip. You keep hold of it." CR>)>)
       (<VERB? RUB>
        <TELL "The brass is warm from the sun, and the clips snap shut with a cheerful click." CR>)
       (<VERB? MOVE PUSH>
        <TELL "The frame swivels a little on its base, then swings back to face the market. It knows who it's meant for." CR>)
       (<VERB? KNOCK>
        <TELL "Ting! The brass rings out over the railing, and far below a pigeon looks up." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,FRAME>>
        <TELL "The frame is bolted to the terrace. It belongs up here, where everyone below can see it." CR>)>>
;"The baker can see a wave only from the terrace. She answers what is
in the frame when she looks up, not what the player was carrying earlier."
<GLOBAL BT-BAKER-LOOKING <>>
<GLOBAL BT-BAKER-READY <>>

<ROUTINE BT-MARKET-CHAIR-F ()
 <COND (<NOT <VERB? EXAMINE>> <TELL "The chair is a long way below you, in the square." CR>)
       (,BT-BAKER-READY <TELL "The baker holds it in one hand now. The other is cupped to her ear." CR>)
       (,ON-LOAN <TELL "Two legs out, two legs in. No patch of shadow on the step." CR>)
       (T <TELL "You can count five white fingers on the dark wood of its back." CR>)>>

<ROUTINE BT-BAKER-F ()
 <COND (<NOT <EQUAL? ,PRSO ,BT-BAKER>> <RFALSE>)
       (<NOT <EQUAL? ,HERE ,TERRACE>>
        <TELL "The gap in the basin wall cuts the bakery clean in half. You can see the door but not the baker. From the terrace she could see you too." CR>)
       (<VERB? EXAMINE LISTEN>
        <COND (,BT-BAKER-READY <TELL "She holds the chair against her hip. Her free hand is cupped to her ear." CR>)
              (,ON-LOAN <TELL "The baker has a chair halfway out the door. She keeps looking from its feet to the place where its shadow ought to fall." CR>)
              (T <TELL "She dusts flour off a chair with her apron. It takes three goes and leaves one white handprint." CR>)>)
       (<VERB? WAVE HELLO TELL>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <COND (,BT-BAKER-LOOKING <TELL "She is already turning." CR>)
              (,BT-BAKER-READY <TELL "She nods. She can see the page. She is waiting to hear you." CR>)
              (T <SETG BT-BAKER-LOOKING T>
                 <ENABLE <QUEUE I-BT-BAKER-ANSWER 2>>
                 <TELL "You wave both arms. A child tugs her apron and points up." CR>)>
        <RTRUE>)
       (T <TELL "She is a whole square away, too far to reach." CR>)>>

<ROUTINE I-BT-BAKER-ANSWER ()
 <SETG BT-BAKER-LOOKING <>>
 <COND (<NOT <EQUAL? ,HERE ,TERRACE>> <RFALSE>)
       (<IN? ,LEAF ,FRAME>
        <SETG BT-BAKER-READY T>
        <COND (<NOT <FSET? ,BT-BAKER ,TOUCHBIT>> <FSET ,BT-BAKER ,TOUCHBIT> <SCORE-UPD 3>)>
        <TELL "The baker shades her eyes. She traces the wide page in the air with one finger. Then she cups her hand to her ear." CR>)
       (,ON-LOAN <TELL "She points at the empty frame, making a rectangle with her thumbs and forefingers. You can see it all the way across the square." CR>)
       (T <TELL "She waves a floury hand. A little white cloud hangs over the doorway." CR>)>>

<ROUTINE MARKET-F ()
 <COND (<AND <VERB? EXAMINE> <NOT <EQUAL? ,HERE ,TERRACE>>>
        <TELL "Through the gap in the wall you can just see a slice of the market, far below: the corner of a striped stall and a strip of the square. You'd see much more from the reading terrace." CR>)
       (<VERB? EXAMINE>
        <COND (,ON-LOAN <TELL "From up here you can see the whole market. Nobody is packing up, and nobody is setting out anything new. The baker stands in her doorway, holding a chair, as if she can't decide whether there will be a tomorrow to put it out for." CR>)
              (T <TELL "From up here you can see the whole market: striped stalls, baskets of apples, the bakery with its door open, and people hurrying to finish before evening." CR>)>)
       (<VERB? LISTEN>
        <COND (,ON-LOAN <TELL "The market has gone strangely hushed. You can hear people asking each other, very quietly, what day it will be." CR>)
              (T <TELL "Up from the market come shouts, laughter, the creak of carts and someone calling out the price of plums." CR>)>)
       (<VERB? SMELL>
        <TELL "Warm bread from the bakery drifts all the way up here. Your stomach rumbles." CR>)
       (<VERB? TAKE>
        <TELL "The market is far below you, and much too big to carry. What it needs is something to read." CR>)>>
<ROUTINE HALL-ROOM-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The Lending Hall is tall and hushed, with a polished wooden floor and shelves so high they disappear into shadow. Every shelf is empty. All the library has left to lend is in the cabinet by the window." CR>)
       (<VERB? LISTEN>
        <TELL "It's so quiet you can hear dust settling. Somewhere far off, a clock ticks, then seems to wait before ticking again." CR>)
       (<VERB? SMELL>
        <TELL "Floor polish and old paper, the smell of every library everywhere." CR>)>>
<ROUTINE FOLDING-ROOM-F ()
 <COND (<VERB? EXAMINE>
        <TELL "A small, bright room, white-walled and bare, with the long folding board in the middle. A narrow staircase climbs to the terrace, and an arch leads back to the hall." CR>)
       (<VERB? LISTEN>
        <COND (,ON-LOAN <TELL "The market calls have stopped. From the top of the stairs comes a single question, softly repeated: will there be bread in the morning?" CR>)
              (T <TELL "From up the stairs comes the faint noise of the market. A seller calls the price of plums, then calls it again a little lower." CR>)>)
       (<VERB? SMELL>
        <TELL "Beeswax and sunshine." CR>)>>
<ROUTINE BASIN-ROOM-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Bare stone walls, cool and a little damp. The trough runs out through a low gap in the wall, down toward the market, and a doorway opens east onto the terrace." CR>)
       (<VERB? RUB>
        <TELL "The stone wall is cool and smooth, polished by years of running water." CR>)
       (<VERB? LISTEN>
        <COND (,ON-LOAN <TELL "The room is perfectly silent. Even your own breathing sounds loud." CR>)
              (T <TELL "The trough trickles, and through the gap comes the far-off noise of the market." CR>)>)>>
<ROUTINE TERRACE-ROOM-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The terrace is a wide stone balcony with a brass railing, high above the rooftops of the town. Below are the market and the square, and beyond them the hills." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "You peek over the railing. It's a long way down to the market. You hold on tight." CR>)
       (<VERB? RUB>
        <TELL "The brass railing is warm from the sun and smooth from many hands." CR>)>>
<ROUTINE BT-IVO-HEARS-LEAF ()
 <COND (<NOT <HELD? ,LEAF>>
        <TELL "Ivo looks at your empty hands. “I can listen if you bring it here,” he says." CR>)
       (,WIDE-LOAN
        <TELL "Ivo waits until you say the word. He spreads one hand in the space beside your name, then takes it away so you can see the space again. “Will you say it that slowly when they can all hear? Then I'll know when to answer.”" CR>)
       (T
        <TELL "Ivo tilts his head until you say the word. He leans round to look into the little box, then straightens. “I heard you,” he says. “But there's only room for your name. Did you mean to read it just for you?”" CR>)>
 <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
 <RTRUE>>

<ROUTINE LEAF-F ()
 <COND
       (<AND <VERB? GIVE> <EQUAL? ,PRSO ,LEAF> <EQUAL? ,PRSI ,BT-EDDA>>
        <TELL "Edda lifts her fingers, but not to take the page. “I asked for an afternoon, not for everybody else's supper. Can you stop the bench moving instead?” You keep the leaf." CR>
        <RTRUE>)
       (<AND <VERB? GIVE> <EQUAL? ,PRSO ,LEAF> <EQUAL? ,PRSI ,BT-IVO>>
        <COND (,WIDE-LOAN
               <TELL "Ivo steadies a corner when you hold it out. “I can help you carry it,” he says, “but don't put my name over yours.” He lets the corner go. You keep the page." CR>)
              (T
               <TELL "Ivo puts both hands in his pockets. “Then it would be just me, wouldn't it?” He keeps his hands there. You keep the page." CR>)>
        <RTRUE>)
       (<VERB? LOOK-BEHIND>
        <COND (,WIDE-LOAN <TELL "The back is pale gold, with crease lines like the streets on a town map." CR>)
              (T <TELL "The back is packed with folds so tight there is hardly a smooth place to rest your thumb." CR>)>)
       (<VERB? KICK ATTACK>
        <TELL "You stop yourself. A dent in the cabinet could be fixed. A dent in tomorrow is quite another thing." CR>)
       (<AND <VERB? TAKE> <IN? ,LEAF ,FRAME>>
        <COND (<EQUAL? <ITAKE> T> <SETG BT-BAKER-READY <>> <TELL "You lift the two clips and catch the page before the wind does." CR>)>
        <RTRUE>)
       (<AND <VERB? TAKE> <IN? ,LEAF ,CASE>>
        <COND (<FSET? ,CASE ,OPENBIT>
               <MOVE ,LEAF ,WINNER> <COND (<NOT ,BT-LOAN-SCORED> <SETG BT-LOAN-SCORED T> <SCORE-UPD 6>)> <SETG ON-LOAN T>
               <TELL "As you lift it out, the leaf records your name: it appears in the little box in gold. At the same moment the narrow stripe of tomorrow's sunlight on the floor goes out, so neatly that for a moment you think you blinked. Tomorrow is on loan now, to you, and only to you. The box has room for only one name, but you can feel the rest of the folds under your thumb." CR>)>)
       (<VERB? EXAMINE>
        <COND (,WIDE-LOAN <TELL "The gold page is opened out now, as wide as your arms. Your name sits in one corner, and all the rest is blank, waiting." CR>)
              (T <TELL "A small page of gold paper, folded over and over into a tight little square. On the front is a single box, big enough for just one name." CR>)>)
       (<VERB? READ>
        <COND (<IN? ,LEAF ,FRAME> <PUBLISH-LOAN>)
              (<IN? ,LEAF ,CASE> <TELL "Through the open door you can make out the word TOMORROW and one box for one name." CR>)
              (<EQUAL? ,HERE ,BASIN>
               <TELL "You read the one word, softly. Your voice reaches the gap in the wall. It is the water's way out, not a place where a whole market can see a page." CR>)
              (<EQUAL? ,HERE ,TERRACE>
               <COND (,WIDE-LOAN
                      <TELL "You read toward the square. The word stays here on the page. The baker looks up, still holding her chair. From below she can see your face, but not the page slanting down in your hands. The reading frame would hold it up for her." CR>)
                     (T
                      <TELL "You call, but the word stays here on the page. The baker looks up. The page would be too small to read from the square, even if you could turn it toward her. Her chair is still in her arms." CR>)>)
              (T <TELL "In small gold letters it says TOMORROW, just under your name. You read it softly. The word stays here instead of going out over the rooftops. It needs a place where everyone can see the page." CR>)>)
       (<VERB? SMELL>
        <TELL "It smells like the air just before morning: cool, clean, and a little like toast." CR>)
       (<VERB? LISTEN>
        <TELL "Held to your ear, the page makes tiny sounds: a rooster, a kettle, someone laughing. Tomorrow's sounds, waiting their turn." CR>)
       (<VERB? RUB>
        <TELL "The paper is warm, as if it has been lying in tomorrow's sun." CR>)
       (<VERB? OPEN> <PERFORM ,V?UNFOLD ,LEAF> <RTRUE>)
       (<VERB? THROW THROW-OFF OVERBOARD>
        <TELL "You hold on tight. Tomorrow isn't something to throw away." CR>)
       (<VERB? SHAKE>
        <COND (,WIDE-LOAN <TELL "The wide page flaps like a little flag, and for a moment you feel a breeze that smells of morning." CR>)
              (T <TELL "The tight little square doesn't flutter at all. It's folded much too firmly for that." CR>)>)>>
<ROUTINE PUBLISH-LOAN ()
 <SETG PUBLISHED-LOAN T>
 <COND (,BT-BAKER-READY
        <TELL "You take your time over the word, the way she taught you to count out change. One syllable for each coin." CR>)>
 <SCORE-UPD 12>
 <BT-DISTRICT-CODA>
 <TELL "Standing at the frame, you read the one word on the page out loud, as clearly as you can: TOMORROW. The wide page glows, and down in the market a hundred names call back, one after another, until all the empty space beside yours is full. A cart wheel finishes a turn. The shadows lengthen. The baker sets her chair down among the stalls. “See you tomorrow,” she calls again, and this time the answer comes from every side of the square." CR CR
       "THE END -- ROOM FOR EVERY NAME" CR>
 <FINISH> <RTRUE>>
<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
    <TELL "Score: " N ,SCORE " of " N ,SCORE-MAX " points, in " N ,MOVES>
    <COND (<1? ,MOVES> <TELL " move.">) (T <TELL " moves.">)>
    <CRLF>
    <TELL "Rank: " <GET ,RANKINGS <+ </ ,SCORE 10> 1>> "." CR>
    ,SCORE>

;"District actions."

;"Native Zork actions for the additional districts. All world declarations live in dungeon.zil."
<SYNTAX FIT OBJECT (HELD HAVE) IN OBJECT = V-PUT PRE-PUT>
<SYNTAX FIT OBJECT (HELD HAVE) ON OBJECT = V-PUT-ON PRE-PUT>
<SYNTAX TURN OBJECT = V-SPIN>

<SYNTAX SIT ON OBJECT = V-BT-SIT>

<ROUTINE V-BT-SIT () <TELL "There is nowhere to sit there." CR>>

<GLOBAL SCORE-MAX 50>
<GLOBAL RANKINGS
    <LTABLE "Casual Browser"
         "Quiet Reader"
         "Careful Scholar"
         "Lending Clerk"
         "Librarian"
         "Head Librarian">>

<GLOBAL BT-WIDE-SCORED <>>
<GLOBAL BT-LOAN-SCORED <>>

<GLOBAL HINT-KEY 0>
<GLOBAL HINT-LEVEL 0>

<GLOBAL BT-CLOCK-DONE <>>

<GLOBAL BT-CLOCK-RETURN <>>

<GLOBAL BT-HEAT-DONE <>>

<GLOBAL BT-MEND-CLOTH <>>

<GLOBAL BT-MEND-DONE <>>

<GLOBAL BT-ROOF-DONE <>>

<GLOBAL BT-ROOF-GUARD <>>

<GLOBAL BT-ROOF-HEARD <>>

<GLOBAL BT-SEED-DONE <>>

<GLOBAL BT-SEED-OPEN <>>

<GLOBAL BT-WITNESS-DONE <>>

<GLOBAL BT-WITNESS-LIFT <>>

<ROUTINE BT-ANNEX-HINT ()
 <COND (<EQUAL? ,HERE ,BT-COMMON-OVEN>
        <TELL "Read the heat register; the square recess fits a tile from the locker." CR>)
       (T <TELL "The side rooms will wait. Examine what is in reach or follow the next passage; you can always return to the main library." CR>)>>

<ROUTINE BT-DISTRICT-CODA ()
 <COND (<IN? ,BT-RED-BOOT ,BT-EDDA>
        <TELL "You can pick out a small red boot skipping down the street beside Edda." CR>)>
 <COND (,BT-WINDOW-ANSWERED
        <TELL "Even the hand in the lowest window goes up." CR>)>
 <COND (<OR ,BT-WITNESS-DONE ,BT-HEAT-DONE ,BT-SEED-DONE ,BT-CLOCK-DONE ,BT-MEND-DONE ,BT-ROOF-DONE>
        <TELL "You raise the wide page. In the folds, the daylight reaches farther than you expected." CR>
        <COND (,BT-WITNESS-DONE <TELL "A new circle without anyone's name in it comes back on the page." CR>)>
        <COND (,BT-HEAT-DONE <TELL "Warmth reaches the shoulders of both benches." CR>)>
        <COND (,BT-SEED-DONE <TELL "Below the terrace you hear the two seed channels answering each other." CR>)>
        <COND (,BT-CLOCK-DONE <TELL "The street clock leaves a big enough pause for the shyest voice." CR>)>
        <COND (,BT-MEND-DONE <TELL "The menders' wide seam catches the light without closing up." CR>)>
        <COND (,BT-ROOF-DONE <TELL "From the narrowest alley a bright window sends back its own square of light." CR>)>)>>

<ROUTINE BT-SCRIBES-STEP-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "A short stool bears two little shoe prints on its seat.">
        <COND (<IN? ,BT-IVO ,HERE>
               <TELL " Ivo, a boy, traces his name on his sleeve. Its last letter has become a small wheel.">)>
        <TELL " The lending hall is east." CR>
        <RTRUE>)>>

<ROUTINE BT-SHORT-STOOL-F ()
 <COND (<VERB? EXAMINE> <TELL "The feet have been cut down and made level by hand. No two legs are quite the same length. A soft joint leaves the seat free to rock a little." CR>)
       (<VERB? RUB> <TELL "One rough edge still has bark on it. Someone cut a grown-up stool down rather than telling a child to come back taller." CR>)
       (<VERB? LOOK-UNDER SEARCH LOOK-INSIDE>
        <COND (<IN? ,BT-OPEN-TAG ,BT-SHORT-STOOL>
               <FCLEAR ,BT-OPEN-TAG ,INVISIBLE>
               <TELL "A blank maple tag is caught between the rung and the seat. You can reach a corner if you put your hand underneath." CR>)
              (T <TELL "The joint closes almost flush; its pale edges show where something was pinched." CR>)> <RTRUE>)
       (<VERB? OPEN CLOSE> <TELL "It is a stool, not a little cupboard. You can feel under the seat." CR> <RTRUE>)
       (<VERB? BT-SIT CLIMB-ON>
        <COND (<IN? ,BT-OPEN-TAG ,BT-SHORT-STOOL>
               <FCLEAR ,BT-OPEN-TAG ,INVISIBLE> <MOVE ,BT-OPEN-TAG ,HERE>
               <TELL "The stool rocks under you. A blank maple tag slips out of its joint and lands on the step, face up." CR>)
              (T <TELL "Both heels reach the floor. Whoever cut the legs down got exactly that much right." CR>)> <RTRUE>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-SHORT-STOOL>> <TELL "You leave the short stool in its place. The feet have been cut down and made level by hand. No two legs are quite the same length." CR>)>>

<ROUTINE BT-SHARE-TAG ()
 <COND (<NOT <OR <HELD? ,BT-OPEN-TAG> <IN? ,BT-OPEN-TAG ,HERE>
                 <AND <IN? ,BT-OPEN-TAG ,BT-SHORT-STOOL> <NOT <FSET? ,BT-OPEN-TAG ,INVISIBLE>>>>>
        <TELL "You need the tag in your hand to offer it." CR>)
       (T <COND (<NOT ,BT-WITNESS-DONE> <SETG BT-WITNESS-DONE T> <SCORE-UPD 5>)>
        <MOVE ,BT-OPEN-TAG ,BT-SCRIBES-STEP>
        <FCLEAR ,BT-OPEN-TAG ,INVISIBLE>
        <TELL "Ivo turns his empty palms up, then sets the tag on the step between you. “If I keep it, the next person will just have to ask me. This way we both can reach it.”" CR>)>>

<ROUTINE BT-OPEN-TAG-F ()
 <COND (<NOT <EQUAL? ,PRSO ,BT-OPEN-TAG>> <RFALSE>)
       (<VERB? EXAMINE READ>
        <TELL "The maple is rubbed smooth on both faces. There is no name to read, but two bright marks along the edge show where it was lifted out of a slot many times." CR>)
       (<AND <VERB? GIVE> <EQUAL? ,PRSI ,BT-IVO>>
        <BT-SHARE-TAG> <RTRUE>)>>

<ROUTINE V-BT-GIVE-TAG ()
 <COND (<AND <EQUAL? ,PRSO ,BT-OPEN-TAG> <EQUAL? ,PRSI ,BT-IVO>>
        <BT-SHARE-TAG> <RTRUE>)
       (<HELD? ,PRSO> <PERFORM ,V?GIVE ,PRSO ,PRSI> <RTRUE>)
       (T <TELL "Pick it up before offering it." CR>)>>

<ROUTINE BT-IVO-F ()
 <COND (<AND <VERB? TELL> <EQUAL? ,PRSI ,LEAF>> <BT-IVO-HEARS-LEAF>)
       (<VERB? TELL EXAMINE>
        <COND (,ON-LOAN <TELL "Ivo holds up his sleeve. “I could write the whole thing this morning. Now the last letter won't stay put.”" CR>)
              (T <TELL "Ivo holds up his sleeve. “I can do the I and the v without looking. The o is the part I get too pleased with.” He draws one round letter, slowly." CR>)>)
       (<VERB? HELLO>
        <TELL "“Hello.” Ivo holds up his sleeve so you can see where the wheel starts." CR>)
       (<VERB? LISTEN>
        <TELL "Under his breath he keeps saying the last letter, not angrily, just the way you might practise whistling." CR>)>>

<ROUTINE BT-APPEALS-SEAT-F (R)
 <COND (<AND <EQUAL? .R ,M-END> <IN? ,BT-WAITING-CUSHION ,HERE>>
        <FSET ,BT-WAITING-CUSHION ,NDESCBIT> <RFALSE>)
       (<EQUAL? .R ,M-LOOK>
        <COND (<IN? ,BT-WAITING-CUSHION ,HERE>
               <TELL "A waiting cushion has been sewn from pieces of different coats.">)
              (T <TELL "A clean square covers the wood where the waiting cushion used to be.">)>
        <TELL " The dry basin lies east. A shoemaker works to the south." CR>
        <RTRUE>)>>

<ROUTINE BT-WAITING-CUSHION-F ()
 <COND (<VERB? EXAMINE> <TELL "One piece has a knee patch. Another has a stitched letter which is no longer anybody's initial. The folded coats underneath make it firm enough to wedge under something." CR>)
       (<VERB? RUB> <TELL "You pat the cushion flat. Something that feels like a knucklebone is only a knot that somebody tied from the inside." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-WAITING-CUSHION>>
        <COND (<EQUAL? <ITAKE> T> <TELL "You pick up the waiting cushion. None of its patches has a name sewn on it." CR>)>
        <RTRUE>)>>

<ROUTINE BT-TILE-LOCKER-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <COND (<IN? ,BT-PROOF-TILE ,HERE> <TELL "A proof tile, no bigger than a sandwich, rests on its short side.">)
              (T <TELL "The tile recess is empty; a faint pale outline remains where it stood.">)>
        <TELL " The oven is east. The folding room is north." CR>)>>

<ROUTINE BT-PROOF-TILE-F ()
 <COND (<VERB? EXAMINE> <TELL "Two scratched marks on the rim distinguish the shared shelf from the hottest spot." CR>)
       (<VERB? KNOCK> <TELL "It answers with a high, clear note, like the last cup left on a table. You could carry it." CR>)
       (<VERB? DROP>
        <COND (<EQUAL? ,HERE ,BT-TILE-LOCKER> <FSET ,BT-PROOF-TILE ,NDESCBIT>)
              (T <FCLEAR ,BT-PROOF-TILE ,NDESCBIT>)>
        <RFALSE>)>>

<ROUTINE BT-COMMUNAL-TRIVET-F ()
 <COND (<VERB? EXAMINE> <TELL "The shallow square in it is shaped for the proof tile, and worn marks show the edge where neighbours set their loaves." CR>)
       (<AND <VERB? PUT-ON> <EQUAL? ,PRSI ,BT-COMMUNAL-TRIVET>>
        <COND (<NOT <EQUAL? ,PRSO ,BT-PROOF-TILE>> <TELL "The square recess is made for " THE ,BT-PROOF-TILE ,PERIOD>)
              (,BT-HEAT-DONE <TELL "You settle the proof tile into the communal trivet. Its pale rim spreads evenly around all four edges. When you lift it out again, the shelf stays warm on both sides." CR>)
              (T <SETG BT-HEAT-DONE T> <SCORE-UPD 3> <TELL "You settle the proof tile into the communal trivet. Its pale rim spreads evenly around all four edges. When you lift it out again, the shelf stays warm on both sides." CR>)>)
       (<VERB? RUB> <TELL "It is nearly as warm at either edge as in the middle. Heat was never meant to belong to whoever reached the oven first." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-COMMUNAL-TRIVET>> <TELL "You leave the communal trivet in its place. The shallow square in it is shaped for the proof tile, and worn marks show the edge where neighbours set their loaves." CR>)>>

<ROUTINE BT-BREAD-COURT-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <COND (,BT-HEAT-DONE <TELL "Heat shimmers over the bread tray. The stair to the roof stands open.">)
              (T <TELL "One end of the bread tray is cold. The stair up is barred.">)>
        <TELL " The oven is north." CR>)>>

<ROUTINE BT-STORY-WALL-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <COND (,BT-MIRROR-DOWN <TELL "A hinged wall mirror catches the lowest window in the alley.">)
              (T <TELL "A hinged wall mirror throws a pale square onto the ceiling.">)>
        <TELL " Moon Turn lies north, Last Ledge south. Three steps lead down to Paper-Cut Landing." CR>)>>

<ROUTINE BT-LAST-LEDGE-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <COND (,BT-MEND-DONE <TELL "A strip of linen holds the hatch open. The ladder descends to Cabinet Ledge.">)
              (T <TELL "The hatch down is shut. A torn thread sticks up through the crack.">)>
        <TELL " The night list hangs beside the path north to Story Wall." CR>)>>

<ROUTINE BT-BREAD-TRAY-F ()
 <COND (<VERB? EXAMINE> <COND (,BT-HEAT-DONE <TELL "Heat has reached both benches. The tray no longer feels warmer on just one end." CR>) (T <TELL "A knife mark stops at each sixth loaf. Nobody thought to cut one family out of the measurement." CR>)>)
       (<VERB? SEARCH> <TELL "Below the tray is a shallow ledge for crumbs. Even the sparrows had somewhere to come and take their share." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-BREAD-TRAY>> <TELL "You leave the bread tray in its place. A knife mark stops at each sixth loaf. Nobody thought to cut one family out of the measurement." CR>)>>

<ROUTINE BT-COPPER-SPOUT-F ()
 <COND (<VERB? TURN SPIN MOVE>
        <SETG BT-SEED-DONE T>
        <TELL "You turn the crescent lip until one drop falls to each side. In the two seed beds below, the dust goes dark in matching rows." CR>)
       (<VERB? EXAMINE> <COND (,BT-SEED-DONE <TELL "The spout hums continuously now. The smaller bed has stopped borrowing drops from the larger one." CR>) (T <TELL "Water has worn a thin crescent into the lower lip. The crescent goes all the way across." CR>)>)
       (<VERB? LISTEN> <TELL "A low answer comes from the wall. It is an even, persistent sound, not the steep splash of a flood." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-COPPER-SPOUT>> <TELL "You leave the copper spout in its place. Water has worn a thin crescent into the lower lip. The crescent goes all the way across." CR>)>>

<ROUTINE BT-SECOND-PENDULUM-F ()
 <COND (<VERB? EXAMINE> <TELL "The arc has been drawn as if someone expected every foot to match it." CR>)
       (<VERB? PUSH>
        <COND (,BT-CLOCK-DONE <TELL "The slower swing already leaves room for a breath." CR>)
              (T <SETG BT-CLOCK-RETURN T>
                 <TELL "You hold the weight for a beat, then let go. The hammer to the south misses its drum. There is room for a knock between the ticks." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-SECOND-PENDULUM>> <TELL "You leave the second pendulum in its place. The arc has been drawn as if someone expected every foot to match it." CR>)>>

<ROUTINE BT-WOODEN-DRUM-F ()
 <COND (<VERB? EXAMINE> <TELL "Its head is made of end grain. There is a narrow patch where a felt hammer always struck late." CR>)
       (<AND <VERB? KNOCK> ,BT-CLOCK-RETURN>
        <SETG BT-CLOCK-DONE T>
        <TELL "You strike the drum in the gap the pendulum left. A slower tick takes up the beat. Outside, a child counts all the way to ten without hurrying." CR>)
       (<VERB? KNOCK> <TELL "The sound is not faster or louder than the tick downstairs, but it stays long enough for you to share it." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-WOODEN-DRUM>> <TELL "You leave the wooden drum in its place. Its head is made of end grain. There is a narrow patch where a felt hammer always struck late." CR>)>>

<ROUTINE BT-RAG-TABLE-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <COND (<IN? ,BT-LINEN-RIBBON ,HERE> <TELL "A linen ribbon lies flat; it would scarcely take up room in a pocket.">)
              (T <TELL "A little dark line on the rag table shows where a strip of cloth once lay.">)>
        <TELL " West, the pendulum ticks. A service hatch is east." CR>)>>

<ROUTINE BT-LINEN-RIBBON-F ()
 <COND (<VERB? EXAMINE> <TELL "Rather than hem the worn edges, someone worked a second strip of cloth underneath them." CR>)
       (<VERB? RUB> <TELL "Its centre is tougher than its edge. It could cover a seam without making it too stiff to fold." CR>)
       (<VERB? DROP>
        <COND (<EQUAL? ,HERE ,BT-RAG-TABLE> <FSET ,BT-LINEN-RIBBON ,NDESCBIT>)
              (T <FCLEAR ,BT-LINEN-RIBBON ,NDESCBIT>)>
        <RFALSE>)>>

<ROUTINE BT-BINDING-SEAM-F ()
 <COND (<AND <VERB? PUT-ON PUT> <EQUAL? ,PRSI ,BT-BINDING-SEAM>>
        <COND (<NOT <EQUAL? ,PRSO ,BT-LINEN-RIBBON>>
               <TELL "Too stiff. The seam needs something that bends when a page turns." CR>)
              (,BT-MEND-DONE <TELL "The seam holds. The hatch is free to swing." CR>)
              (<NOT <HELD? ,BT-LINEN-RIBBON>> <TELL "Pick up the ribbon first." CR>)
              (T <SETG BT-MEND-DONE T> <SCORE-UPD 3> <REMOVE ,BT-LINEN-RIBBON>
                 <TELL "You thread the soft linen through each pair of holes. When you pull the last loop flat, the hatch swings up without tearing the page." CR>)>
        <RTRUE>)
       (<VERB? THROUGH CLIMB-FOO CLIMB-UP> <DO-WALK ,P?UP> <RTRUE>)
       (<VERB? EXAMINE OPEN RUB>
        <COND (,BT-MEND-DONE <TELL "The linen folds into a small pleat as you lift the hatch. The way up is clear." CR>)
              (T <TELL "Pairs of holes run either side of the split. One last thread of linen bridges the gap. A whole ribbon would hold it." CR>)>)>>

<ROUTINE BT-REPAIR-TALLY-F ()
 <COND (<VERB? EXAMINE> <TELL "The last maker recorded a repair with a mark but left the name column empty." CR>)
       (<VERB? READ> <TELL "“A page mended, not a page owned.” The blank under that line has room for another mark." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-REPAIR-TALLY>> <TELL "You leave the repair tally in its place. The last maker recorded a repair with a mark but left the name column empty." CR>)>>

<ROUTINE BT-MOON-HOOK-F ()
 <COND (<VERB? EXAMINE> <TELL "It once held a shade so people below could keep looking up without being blinded." CR>)
       (<VERB? RUB> <TELL "The hook rattles gently when the wind shifts. It will take a pull from either side." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-MOON-HOOK>> <TELL "You leave the moon hook in its place. It once held a shade so people below could keep looking up without being blinded." CR>)>>

<ROUTINE BT-WALL-MIRROR-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,BT-WALL-MIRROR> <EQUAL? ,PRSO ,BT-WAIT-MASK>>
        <COND (,BT-MIRROR-DOWN
               <SETG BT-ROOF-DONE T>
               <TELL "You hold the stencil against the tilted glass. Two small moons cross the alley. A child in the lowest window holds up two fingers. You pocket the card." CR>)
              (T <TELL "Both moons fall on the ceiling. The mirror points too high." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE>
        <TELL "No name has been engraved on its trim. There is one deep thumbprint in the solder where somebody held it still." CR>
        <COND (,BT-MIRROR-DOWN <TELL "The polished foot is lined up with a notch marked LOW LOAN WINDOW." CR>)
              (T <TELL "There is a shallower notch below the one it rests in." CR>)>)
       (<VERB? TURN SPIN>
        <COND (,BT-MIRROR-DOWN
               <SETG BT-MIRROR-DOWN <>>
               <TELL "You turn the mirror back to the old high mark." CR>)
              (T <SETG BT-MIRROR-DOWN T>
                 <COND (<NOT ,BT-WINDOW-ANSWERED>
                        <SETG BT-WINDOW-ANSWERED T> <SCORE-UPD 2>
                        <TELL "In the lowest window a hand moves across the light. Five short shadows wave back." CR>)>
                 <TELL "You set it at a shallower angle. The farthest windows are still small, but they are no longer behind you." CR>
                 <TELL "A pale line leads down the little steps." CR>)>
        <RTRUE>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-WALL-MIRROR>> <TELL "You leave the wall mirror in its place. No name has been engraved on its trim. There is one deep thumbprint in the solder where somebody held it still." CR>)>>

<ROUTINE BT-NIGHT-LIST-F ()
 <COND (<VERB? EXAMINE> <TELL "Two entirely different hands labelled the list WHAT A WINDOW CAN SEE." CR>)
       (<VERB? READ> <TELL "“Don't keep new light for yourself if a window is still looking.” The handwriting changes after the word new." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-NIGHT-LIST>> <TELL "You leave the night list in its place. Two entirely different hands labelled the list WHAT A WINDOW CAN SEE." CR>)>>

<ROUTINE BT-DISTRICT-CHOICES ()
 <COND
       (<EQUAL? ,HERE ,TERRACE>
        <CHOICE "bt.annex.entry.6" "Explore Moon Turn" "east" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,FOLDING>
        <CHOICE "bt.annex.entry.4" "Explore Second Floor" "east" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-SCRIBES-STEP>
        <CHOICE "bt.annex.1.3.inspect" "Examine the short stool" "examine short stool" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.1.3.try" "Rub the short stool" "rub short stool" ,CHOICE-INTERACT 73>
        <COND (<IN? ,BT-OPEN-TAG ,BT-SHORT-STOOL>
               <CHOICE "bt.annex.ivo.sit" "Try sitting on the low stool" "sit on short stool" ,CHOICE-INTERACT 74>)>
        <COND (<IN? ,BT-IVO ,HERE>
               <CHOICE "bt.annex.ivo.step" "Talk to Ivo about the letters" "talk to ivo" ,CHOICE-INTERACT 76>)>)
       (<EQUAL? ,HERE ,BT-APPEALS-SEAT>
        <COND (<OR <IN? ,BT-WAITING-CUSHION ,HERE> <HELD? ,BT-WAITING-CUSHION>>
               <CHOICE "bt.annex.1.8.inspect" "Examine the waiting cushion" "examine waiting cushion" ,CHOICE-INVESTIGATE 76>
               <CHOICE "bt.annex.1.8.try" "Pat the waiting cushion" "pat waiting cushion" ,CHOICE-INTERACT 73>)>)
       (<EQUAL? ,HERE ,BT-TILE-LOCKER>
        <COND (<OR <HELD? ,BT-PROOF-TILE> <IN? ,BT-PROOF-TILE ,HERE>> <CHOICE "bt.annex.2.4.inspect" "Examine the proof tile" "examine proof tile" ,CHOICE-INVESTIGATE 76> <CHOICE "bt.annex.2.4.try" "Knock on the proof tile" "knock on proof tile" ,CHOICE-INTERACT 73> <COND (<IN? ,BT-PROOF-TILE ,HERE> <CHOICE "bt.annex.2.4.take" "Carry the proof tile" "take proof tile" ,CHOICE-PROGRESS 96>)>)>)
       (<EQUAL? ,HERE ,BT-COMMON-OVEN>
        <CHOICE "bt.annex.2.8.inspect" "Examine the communal trivet" "examine communal trivet" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.8.try" "Touch the communal trivet" "touch communal trivet" ,CHOICE-INTERACT 73>
        <COND (<AND <HELD? ,BT-PROOF-TILE> <NOT ,BT-HEAT-DONE>> <CHOICE "bt.annex.2.8.heat-done" "Put proof tile on communal trivet" "put proof tile on communal trivet" ,CHOICE-PROGRESS 94>)>)
       (<EQUAL? ,HERE ,BT-BREAD-COURT>
        <CHOICE "bt.annex.2.11.inspect" "Examine the bread tray" "examine bread tray" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.11.try" "Search the bread tray" "search bread tray" ,CHOICE-INTERACT 73>
        <COND (,BT-HEAT-DONE <CHOICE "bt.annex.2.11.up" "Go up to Roof Outlet" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,BT-ROOF-OUTLET>
        <CHOICE "bt.annex.3.11.inspect" "Examine the copper spout" "examine copper spout" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.3.11.try" "Listen to the copper spout" "listen to copper spout" ,CHOICE-INTERACT 73>
        <COND (,BT-HEAT-DONE <CHOICE "bt.annex.3.11.down" "Go down to Bread Court" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,BT-SECOND-FLOOR>
        <CHOICE "bt.annex.4.1.inspect" "Examine the second pendulum" "examine second pendulum" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.4.1.try" "Push the second pendulum" "push second pendulum" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.4.1.west" "Go west to Folding Room" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-DAY-DRUM>
        <CHOICE "bt.annex.4.9.inspect" "Examine the wooden drum" "examine wooden drum" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.4.9.try" "Knock on the wooden drum" "knock on wooden drum" ,CHOICE-INTERACT 73>)
       (<EQUAL? ,HERE ,BT-RAG-TABLE>
        <COND (<OR <HELD? ,BT-LINEN-RIBBON> <IN? ,BT-LINEN-RIBBON ,HERE>> <CHOICE "bt.annex.5.2.inspect" "Examine the linen ribbon" "examine linen ribbon" ,CHOICE-INVESTIGATE 76> <CHOICE "bt.annex.5.2.try" "Rub the linen ribbon" "rub linen ribbon" ,CHOICE-INTERACT 73> <COND (<IN? ,BT-LINEN-RIBBON ,HERE> <CHOICE "bt.annex.5.2.take" "Carry the linen ribbon" "take linen ribbon" ,CHOICE-PROGRESS 96>)>)>)
       (<EQUAL? ,HERE ,BT-CABINET-LEDGE>
        <COND (<AND <NOT ,BT-MEND-DONE> <HELD? ,BT-LINEN-RIBBON>>
               <CHOICE "ledge.seam" "Mend the split binding" "put ribbon on seam" ,CHOICE-INTERACT 85>)>
        <CHOICE "bt.annex.5.11.inspect" "Examine the repair tally" "examine repair tally" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.5.11.try" "Read the repair tally" "read repair tally" ,CHOICE-INTERACT 73>
        <COND (,BT-MEND-DONE <CHOICE "bt.annex.5.11.up" "Go up to Last Ledge" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,BT-MOON-TURN>
        <CHOICE "bt.annex.6.1.inspect" "Examine the moon hook" "examine moon hook" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.6.1.try" "Touch the moon hook" "touch moon hook" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.6.1.west" "Go west to Reading Terrace" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-STORY-WALL>
        <CHOICE "bt.annex.6.10.inspect" "Examine the wall mirror" "examine wall mirror" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.6.10.try" "Turn the wall mirror" "turn wall mirror" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.6.10.south" "Go south to Last Ledge" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.10.down" "Go down to Paper-Cut Landing" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-LAST-LEDGE>
        <CHOICE "bt.annex.6.11.inspect" "Examine the night list" "examine night list" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.6.11.try" "Read the night list" "read night list" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.6.11.north" "Go north to Story Wall" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,BT-MEND-DONE <CHOICE "bt.annex.6.11.down" "Go down to Cabinet Ledge" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)>>

;"Book state."

<GLOBAL ON-LOAN <>>
<GLOBAL WIDE-LOAN <>>
<GLOBAL PUBLISHED-LOAN <>>
<GLOBAL RECEIPT-READ <>>
<GLOBAL BOARD-READ <>>

;"Reader choices."

<ROUTINE C-MOVE (ID LABEL CMD)
 <CHOICE .ID .LABEL .CMD ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">>
<ROUTINE SUGGEST-ACTIONS ()
 <BT-DISTRICT-CHOICES>
 <COND (<EQUAL? ,HERE ,LENDING>
        <CHOICE "hall.inspect" "Inspect the lending cabinet" "examine lending cabinet" ,CHOICE-INVESTIGATE 72>
        <COND (<NOT <FSET? ,CASE ,OPENBIT>>
               <CHOICE "hall.open" "Open the lending cabinet" "open lending cabinet" ,CHOICE-PROGRESS 95>)
              (<IN? ,LEAF ,CASE>
               <CHOICE "hall.borrow" "Borrow the last page of tomorrow" "take tomorrow leaf" ,CHOICE-PROGRESS 96>)
              (<HELD? ,LEAF>
               <CHOICE "hall.return" "Return the page to the cabinet" "put tomorrow leaf in lending cabinet" ,CHOICE-EXPERIMENT 38>)>
        <C-MOVE "hall.basin" "Go to the stone basin" "north">
        <C-MOVE "hall.folding" "Go to the folding room" "east">)
       (<EQUAL? ,HERE ,BASIN>
        <CHOICE "basin.receipt" "Read the old receipt" "read loan receipt" ,CHOICE-INVESTIGATE 95>
        <CHOICE "basin.listen" "Listen to the stone trough" "listen to stone trough" ,CHOICE-INTERACT 43>
        <C-MOVE "basin.hall" "Return to the lending hall" "south">
        <C-MOVE "basin.terrace" "Go to the reading terrace" "east">)
       (<EQUAL? ,HERE ,FOLDING>
        <CHOICE "folding.guide" "Find out what the folding board is for" "read folding board" ,CHOICE-INVESTIGATE 93>
        <COND (<AND ,BOARD-READ <HELD? ,LEAF> <NOT ,WIDE-LOAN>>
               <CHOICE "folding.widen" "Open the old folds on the board" "put tomorrow leaf on folding board" ,CHOICE-PROGRESS 96>)>
        <C-MOVE "folding.hall" "Return to the lending hall" "west">
        <C-MOVE "folding.terrace" "Go up to the reading terrace" "north">)
       (<EQUAL? ,HERE ,TERRACE>
        <COND (<AND <NOT ,BT-BAKER-READY> <NOT ,BT-BAKER-LOOKING>>
               <CHOICE "terrace.wave" "Wave to the baker" "wave to baker" ,CHOICE-INTERACT 66>)>
        <CHOICE "terrace.inspect" "Look closely at the reading frame" "examine reading frame" ,CHOICE-INVESTIGATE 73>
        <COND (<AND <HELD? ,LEAF> <OR ,WIDE-LOAN ,RECEIPT-READ>>
               <CHOICE "terrace.fit" "Try the page in the frame" "put tomorrow leaf in reading frame" ,CHOICE-PROGRESS 96>)
              (<IN? ,LEAF ,FRAME>
               <CHOICE "terrace.read" "Read from the frame to the market" "read reading frame" ,CHOICE-PROGRESS 97>
               <CHOICE "terrace.unfit" "Lift the page out of the frame" "take tomorrow leaf" ,CHOICE-EXPERIMENT 35>)>
        <C-MOVE "terrace.folding" "Go down to the folding room" "south">
        <C-MOVE "terrace.basin" "Go to the stone basin" "west">)>
 <COND (<IN? ,LEAF ,HERE>
        <CHOICE "recover.leaf" "Pick the page back up" "take tomorrow leaf" ,CHOICE-PROGRESS 91>)
       (<HELD? ,LEAF>
        <CHOICE "leaf.inspect" "Look at the page you are carrying" "examine tomorrow leaf" ,CHOICE-INVESTIGATE 44>)>>

<GLOBAL BT-MIRROR-DOWN <>>
<GLOBAL BT-WINDOW-ANSWERED <>>

<ROUTINE BT-DRYING-PEGS-F ()
 <COND (<VERB? EXAMINE LOOK-UNDER>
        <TELL "Little shapes chipped from card have gathered underneath: a horse with no nose and somebody's first attempt at a moon." CR>)
       (<VERB? KNOCK>
        <TELL "One peg says clack. The other is all teeth and no patience." CR>)
       (<VERB? RUB>
        <TELL "The peg jaws feel like tiny stairs, each step holding a scrap of somebody's work." CR>)>>

<ROUTINE BT-WAIT-MASK-F ()
 <COND (<EQUAL? ,PRSI ,BT-WAIT-MASK> <RFALSE>)
       (<VERB? READ>
        <TELL "A pencil note around the two crescent holes reads: TWO MOONS. LEAVE THE PAGE OPEN. NOT EVERYONE IS FINISHED." CR>)
       (<VERB? EXAMINE>
        <TELL "The two holes are cut where someone drew around the same thumbnail twice. It is just wide enough for the low window slot." CR>)>>

<ROUTINE BT-LAST-FITTING-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "The short end of the fitting bench is rubbed smooth.">
        <COND (<NOT <IN? ,BT-WAITING-CUSHION ,BT-FIT-FOOT>>
               <TELL " The bench rocks.">)>
        <COND (<IN? ,BT-RED-BOOT ,BT-EDDA> <TELL " Edda cradles the mended boot in her lap.">)
              (<IN? ,BT-EDDA ,HERE>
               <TELL " Edda bends over a red boot.">)
              (T <TELL " Red thread catches on the bench.">)>
        <COND (<IN? ,BT-WAITING-CUSHION ,BT-FIT-FOOT>
               <TELL " A cushion is wedged under the short leg.">)>
        <TELL " The steps lead north to Appeals Seat." CR>
        <RTRUE>)>>

<ROUTINE BT-FIT-BENCH-F ()
 <COND (<EQUAL? ,PRSI ,BT-FIT-BENCH>
        <COND (<VERB? PUT-UNDER> <BT-CUSHION-UNDER> <RTRUE>)
              (<AND <VERB? PUT-ON PUT> <EQUAL? ,PRSO ,BT-WAITING-CUSHION>>
               <TELL "The seat is smooth already. On top the cushion won't stop the rocking; try under the short leg. You keep hold of it." CR>
               <RTRUE>)
              (T <RFALSE>)>)
       (<VERB? EXAMINE SEARCH LOOK-UNDER>
        <TELL "The long end holds a boot steady for work if the short end is held down.">
        <COND (<IN? ,BT-WAITING-CUSHION ,BT-FIT-FOOT>
               <TELL " The cushion keeps the short leg from moving.">)
              (T <TELL " Sit on the short end or wedge something firm under its leg, and there would be a spare pair of hands.">)>
        <CRLF> <RTRUE>)
       (<VERB? BT-SIT CLIMB-ON>
        <COND (<IN? ,BT-EDDA ,BT-LAST-FITTING>
               <TELL "You sit on the end that has been polished by knees. The bench stops rocking. Edda tries the other end with her thumb; it holds." CR>
               <BT-EDDA-STITCH>)
              (T <TELL "The short end settles under your weight. There is room to sit here without putting a foot on anyone's work." CR>)>
        <RTRUE>)
       (<VERB? MOVE PUSH>
        <TELL "The work end rocks because the leg opposite is short. Pushing on this end just sends the other one back up." CR>)
       (<VERB? TAKE>
        <TELL "That would carry off the place people wait as well as the place Edda works." CR>)>>

<ROUTINE BT-CUSHION-UNDER ()
 <COND (<NOT <EQUAL? ,PRSO ,BT-WAITING-CUSHION>>
        <TELL "The short leg has a splinter at the edge. The old coat cushion over by the appeals seat could take it without tearing; try that, or sit at the short end." CR>)
       (<IN? ,BT-WAITING-CUSHION ,BT-FIT-FOOT>
        <TELL "The cushion is already under the short leg." CR>)
       (<NOT <HELD? ,BT-WAITING-CUSHION>>
        <TELL "You need the cushion in your hands to push it snugly in." CR>)
       (T <MOVE ,BT-WAITING-CUSHION ,BT-FIT-FOOT>
          <TELL "You push the cushion under the short leg. Old coat cloth gives a little, then holds; nobody has to stay on the seat." CR>
          <COND (<IN? ,BT-EDDA ,BT-LAST-FITTING> <BT-EDDA-STITCH>)>)>
 <RTRUE>>

<ROUTINE BT-FIT-FOOT-F ()
 <COND (<EQUAL? ,PRSI ,BT-FIT-FOOT>
        <COND (<VERB? PUT-UNDER PUT> <BT-CUSHION-UNDER> <RTRUE>)
              (T <RFALSE>)>)
       (<VERB? EXAMINE SEARCH LOOK-UNDER>
        <COND (<IN? ,BT-WAITING-CUSHION ,BT-FIT-FOOT>
               <TELL "A corner of the cushion is still outside the leg. You can take it back by that corner." CR>)
              (T <TELL "There's daylight under the shortest leg. A fold of thick cloth would fit in the gap." CR>)>)
       (<VERB? OPEN CLOSE> <TELL "It is a piece of wood, not a drawer you could close." CR>)>>

<ROUTINE BT-EDDA-STITCH ()
 <COND (<IN? ,BT-EDDA ,BT-LAST-FITTING>
        <COND (<IN? ,BT-RED-BOOT ,BT-EDDA>
               <TELL "Edda tests the two stitches. “Still holding,” she says. “Both of them.”" CR>
               <RTRUE>)>
        <SCORE-UPD 5>
        <MOVE ,BT-RED-BOOT ,BT-EDDA>
        <TELL "Edda slides the boot to the work end and pulls two quick stitches through where the glue was meant to go. “That'll hold as far as his door.” She tries the sole once. “I was going to borrow the afternoon. What I wanted was to walk home with him while it was still light.” She settles the boot in her lap." CR>)>
 <RTRUE>>

<ROUTINE BT-EDDA-F ()
 <COND (<AND <VERB? EXAMINE TELL HELLO> <IN? ,BT-RED-BOOT ,BT-EDDA>>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <TELL "Edda runs her thumb along the stitches. “Will you look at that? Still a bit of afternoon left.”" CR>)
       (<VERB? EXAMINE TELL>
        <COND (<AND <VERB? TELL> <EQUAL? ,PRSI ,LEAF>>
               <TELL "“If I take your whole afternoon, somebody else can't finish theirs,” Edda says. She pushes one wet curl off the boot's heel. “Can you spare a hand instead?”" CR>)
              (T <TELL "“I put my name down for more afternoon,” Edda says. She traps the red sole with the bend of her thumb. “This wants two hands for stitching and another to keep the bench still. Sitting at the short end would do it, if you've time to sit.”" CR>)>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <RTRUE>)
       (<VERB? HELLO>
        <TELL "“Hello,” says Edda. She doesn't put the boot down to say it." CR>)>>

<ROUTINE BT-RED-BOOT-F ()
 <COND (<VERB? EXAMINE>
        <COND (<IN? ,BT-RED-BOOT ,BT-EDDA>
               <TELL "Two stitches cross the split side. One is a little bent, but a heel can't reach the bend from the inside." CR>)
              (T <TELL "The sole peels away at the toe. Scraped round the inside are the marks of a small foot that was always in a rush to get out the door." CR>)>)
       (<VERB? RUB>
        <TELL "The red leather wrinkles under your thumb, from years of somebody squatting down rather than bending over." CR>)
       (<VERB? TAKE>
        <TELL "The boot isn't waiting for a borrower. Someone will want to wear it home." CR>)>>

;"The short leg and the cushion already define this action. WEDGE is
  another natural spelling of placing one thing underneath another."
<SYNTAX WEDGE OBJECT (HELD CARRIED HAVE) UNDER OBJECT = V-PUT-UNDER>
