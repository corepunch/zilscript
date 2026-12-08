<SYNTAX UNFOLD OBJECT = V-UNFOLD>
<SYNTAX UNFOLD OUT OBJECT = V-UNFOLD>
<SYNONYM UNFOLD SPREAD FLATTEN>
<SYNTAX FOLD OBJECT = V-FOLD>
<SYNTAX UNCLIP OBJECT = V-UNCLIP>
<SYNTAX CLIP OBJECT (HELD HAVE) IN OBJECT = V-PUT PRE-PUT>
<SYNTAX CLIP OBJECT (HELD HAVE) TO OBJECT = V-PUT PRE-PUT>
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

<ROUTINE SHOW-HINT (KEY ATTENTION DIRECTION ACTION COMMAND)
    <COND (<EQUAL? ,HINT-KEY .KEY>
           <COND (<L? ,HINT-LEVEL 4>
                  <SETG HINT-LEVEL <+ ,HINT-LEVEL 1>>)>)
          (T
           <SETG HINT-KEY .KEY>
           <SETG HINT-LEVEL 1>)>
    <COND (<EQUAL? ,HINT-LEVEL 1> <TELL .ATTENTION CR>)
          (<EQUAL? ,HINT-LEVEL 2> <TELL .DIRECTION CR>)
          (<EQUAL? ,HINT-LEVEL 3> <TELL .ACTION CR>)
          (T <TELL .COMMAND CR>)>
    <RTRUE>>

<ROUTINE V-BOOK-HINT ()
 <COND (<NOT <EQUAL? ,HERE ,LENDING ,FOLDING ,BASIN ,TERRACE>>
        <BT-ANNEX-HINT>)
       (<AND <IN? ,LEAF ,CASE> <NOT <FSET? ,CASE ,OPENBIT>>>
        <SHOW-HINT 1
           "The lending hall keeps something for the market."
           "The cabinet has a little door."
           "Open the cabinet to find tomorrow's page."
           "OPEN CABINET.">)
       (<IN? ,LEAF ,CASE>
        <SHOW-HINT 2
           "The page is waiting."
           "It is inside the cabinet."
           "Take the tomorrow leaf and carry it into the library."
           "TAKE LEAF.">)
       (<IN? ,LEAF ,FRAME>
        <SHOW-HINT 8
           "The page is spread for the whole market."
           "The reading terrace faces the street."
           "Read the page aloud from the reading frame."
           "READ LEAF.">)
       (<AND <NOT ,WIDE-LOAN> <NOT ,RECEIPT-READ>>
        <SHOW-HINT 3
           "The tomorrow leaf is old and stiff."
           "The dry basin holds a record of what happened to this page."
           "Read the old loan receipt to learn what went wrong."
           "READ RECEIPT in the basin.">)
       (<NOT <HELD? ,LEAF>>
        <SHOW-HINT 4
           "You set the leaf down somewhere."
           "Retrace your steps through the library."
           "Find the tomorrow leaf and pick it up."
           "TAKE LEAF.">)
       (<AND <NOT ,WIDE-LOAN> <NOT ,BOARD-READ>>
        <SHOW-HINT 5
           "The folds are stubborn."
           "The folding room has something built for paper."
           "Read the words on the folding board to understand its purpose."
           "READ BOARD in the folding room.">)
       (<NOT ,WIDE-LOAN>
        <SHOW-HINT 6
           "The page needs a flat, steady surface."
           "The folding board is built for exactly this."
           "Lay the tomorrow leaf on the folding board to open its folds."
           "PUT LEAF ON BOARD.">)
       (T
        <SHOW-HINT 7
           "The page is open and wide."
           "The reading terrace faces the market."
           "Carry the wide page to the terrace and clip it into the reading frame."
           "PUT LEAF IN FRAME on the reading terrace.">)>>

<ROUTINE GO ()
 <V-VERSION> <CRLF>
 <SETG COMPACT-ROOM-LISTS T>
 <SETG HERE ,LENDING> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <TELL "You promised the baker you'd fetch tomorrow for the whole market. When you call for a librarian, nobody answers." CR CR>
 <TELL D ,HERE CR>
 <V-LOOK> <MAIN-LOOP> <AGAIN>>

<ROUTINE LENDING-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "The lending cabinet stands against the window. ">
        <COND (,ON-LOAN <TELL "Only today's stripe of sunlight falls on the boards.">)
              (T <TELL "Today's sunlight falls beside a narrow gold stripe of tomorrow's.">)>
        <TELL " An arch opens east into the folding room. The basin is north, Witness Porch west and Flour Stair below." CR>)>>
<ROUTINE FOLDING-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "The folding board almost fills the Folding Room. An arch opens west to the lending hall and stairs climb north to the reading terrace. The Second Floor is east and Scrap Steps south." CR>)>>
<ROUTINE BASIN-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "A stone trough runs out through a gap toward the market.">
        <COND (,ON-LOAN <TELL " Water has backed out of the trough.">)
              (T <TELL " Water trickles through it.">)>
        <TELL " A loan receipt is pressed to the wall. The lending hall is south, the reading terrace east. Water Stair climbs north." CR>)>>
<ROUTINE TERRACE-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "A brass reading frame faces the market from the Reading Terrace.">
        <COND (<IN? ,LEAF ,FRAME> <TELL " The clipped tomorrow leaf lifts at the corners.">)
              (,ON-LOAN <TELL " The market's shadows have stopped lengthening.">)
              (T <TELL " Market shadows lengthen below.">)>
        <TELL " Stairs south descend to the folding room. The basin is west and Moon Turn east." CR>)>>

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
        <TELL "You peer into the gap. A pencil mark on the sill shows exactly where the cabinet had to stand to catch tomorrow’s light." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "Only dust, and four long scrapes on the floor where the cabinet's feet were dragged to the window." CR>)>>
<ROUTINE STRIPES-F ()
 <COND (<VERB? EXAMINE>
        <COND (,ON-LOAN <TELL "Today's stripe of sunlight lies on the floor, ordinary and yellow. Next to it, where tomorrow's narrow golden stripe used to be, the boards look grey and cold." CR>)
              (T <TELL "Today's sunlight lies on the floor in a wide yellow stripe. Beside it runs a narrow stripe of deeper gold, coming in through the very same window. That must be tomorrow, shining a little early." CR>)>)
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
        <TELL "The edges shine from years of elbows. Words are carved into the wood: LAY A LEAF ON THE BOARD, GOLD SIDE UP. TO SHARE YOUR DAY, OPEN THE OLD FOLDS. Nothing anywhere says you aren't allowed to.">
        <COND (<HELD? ,LEAF> <TELL " You have the tomorrow leaf in your hand.">)>
        <CRLF>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,BOARD> <EQUAL? ,PRSO ,LEAF>>
        <COND (,WIDE-LOAN <TELL "You've already opened every fold." CR>)
              (T <COND (<NOT ,BT-WIDE-SCORED> <SETG BT-WIDE-SCORED T> <SCORE-UPD 5>)> <SETG WIDE-LOAN T>
                 <TELL "You lay the tomorrow leaf on the board, gold side up, and smooth the old folds open with your palm. Fold after fold lets go, and the little square opens out to the width of your arms. Your name is still there in its corner, with plenty of room alongside it now. You lift it back up carefully." CR>)>)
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
        <TELL "It's an old library receipt, written in careful letters: SUN ON A PRIVATE LOAN IS SUN THE VILLAGE CAN'T USE. FOR EVERYONE, FIT AN UNFOLDED PAGE IN THE FRAME AND READ FROM THE FRAME. Underneath, in a different, scratchier hand, someone has added: I was here first." CR>)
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
        <COND (<IN? ,BT-EDDA ,BT-AWL-TURN>
               <TELL "Edda shakes her head. “No. There is light enough for the walk now.” You keep the leaf." CR>)
              (T
               <TELL "Edda lifts her fingers, but not to take the page. “I asked for an afternoon, not for everybody else's supper. Can you stop the bench moving instead?” You keep the leaf." CR>)>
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
        <COND (<EQUAL? <ITAKE> T> <TELL "You lift the two clips and catch the page before the wind does." CR>)>
        <RTRUE>)
       (<AND <VERB? TAKE> <IN? ,LEAF ,CASE>>
        <COND (<FSET? ,CASE ,OPENBIT>
               <MOVE ,LEAF ,WINNER> <COND (<NOT ,BT-LOAN-SCORED> <SETG BT-LOAN-SCORED T> <SCORE-UPD 6>)> <SETG ON-LOAN T>
               <TELL "As you lift it out, the leaf records your name: it appears in the little box in gold. At the same moment the narrow stripe of tomorrow's sunlight on the floor goes out, so neatly that for a moment you think you blinked. Tomorrow is on loan now, to you, and only to you." CR>)>)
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
 <COND (<EQUAL? ,HERE ,BT-WITNESS-DESK>
        <TELL "Look at the stamp and follow its bail back to the Seal Passage." CR>)
       (<EQUAL? ,HERE ,BT-COMMON-OVEN>
        <TELL "Read the heat register; the square recess fits a tile from the locker." CR>)
       (<EQUAL? ,HERE ,BT-RAIN-SHELF>
        <TELL "The cord can release water, but first make sure it has somewhere to go in the Tailrace." CR>)
       (<EQUAL? ,HERE ,BT-WIND-ROOM>
        <TELL "Before winding the spring, turn the shadow crank on the Weight Stair." CR>)
       (<EQUAL? ,HERE ,BT-LAST-SEAM>
        <TELL "A ribbon from the rag table can bridge a fold on " THE ,BT-MENDING-COMB ,PERIOD>)
       (<EQUAL? ,HERE ,BT-WHOLE-SKY-COURT>
        <TELL "Knock on the louver bell, then lower the bell guard before opening the shutter." CR>)
       (T <TELL "The side rooms will wait. Examine what is in reach or follow the next passage; you can always return to the main library." CR>)>>

<ROUTINE BT-DISTRICT-CODA ()
 <COND (<OR ,BT-WITNESS-DONE ,BT-HEAT-DONE ,BT-SEED-DONE ,BT-CLOCK-DONE ,BT-MEND-DONE ,BT-ROOF-DONE>
        <TELL "You raise the wide page. In the folds, the daylight reaches farther than you expected." CR>
        <COND (,BT-WITNESS-DONE <TELL "A new circle without anyone’s name in it comes back on the page." CR>)>
        <COND (,BT-HEAT-DONE <TELL "Warmth reaches the shoulders of both benches." CR>)>
        <COND (,BT-SEED-DONE <TELL "Below the terrace you hear the two seed channels answering each other." CR>)>
        <COND (,BT-CLOCK-DONE <TELL "The street clock leaves a big enough pause for the shyest voice." CR>)>
        <COND (,BT-MEND-DONE <TELL "The menders’ wide seam catches the light without closing up." CR>)>
        <COND (,BT-ROOF-DONE <TELL "From the narrowest alley a bright window sends back its own square of light." CR>)>)>
 <COND (,BT-WINDOW-ANSWERED
        <TELL "One window leaves the page open while somebody across the alley finishes the last line." CR>)>
 <COND (<IN? ,BT-OPEN-TAG ,BT-NAME-RACK>
        <TELL "In the low rack, Ivo leaves the maple tag the way he found it, ready for another hand." CR>)>
 <COND (<IN? ,BT-EDDA ,BT-AWL-TURN>
        <TELL "A child in mismatched boots takes the stairs two at a time. Every other step lands without a flap." CR>)>>

<ROUTINE BT-WITNESS-PORCH-F (R)
 <COND (<AND <EQUAL? .R ,M-END> <IN? ,BT-IVO ,HERE>
             <NOT <IN? ,BT-OPEN-TAG ,BT-NAME-RACK>>>
        <MOVE ,BT-IVO ,BT-SCRIBES-STEP>
        <TELL "Ivo pushes his pencil behind his ear. “You can bring it back if you like.” He goes back to his letters." CR>
        <RFALSE>)
       (<EQUAL? .R ,M-LOOK>
        <TELL "The name rack is low enough that small visitors can reach it without asking.">
        <COND (<IN? ,BT-IVO ,HERE>
               <TELL " Ivo is testing how lightly he can touch the tag without smudging the names beside it.">)>
        <TELL " South leads to Copying Alcove. West leads to Petition Niche. East leads to Lending Hall." CR>
        <RTRUE>)>>

<ROUTINE BT-SCRIBES-STEP-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "A short stool bears two little shoe prints on its seat.">
        <COND (<IN? ,BT-IVO ,HERE>
               <TELL " Ivo, a boy, traces his name on his sleeve. Its last letter has become a small wheel.">)>
        <TELL " The copying alcove is north. Index Bridge runs south and Page Turn is west." CR>
        <RTRUE>)>>

<ROUTINE BT-NAME-RACK-F ()
 <COND (<EQUAL? ,PRSI ,BT-NAME-RACK>
        <COND (<VERB? PUT PUT-ON>
               <COND (<IN? ,BT-OPEN-TAG ,BT-NAME-RACK>
                      <COND (<EQUAL? ,PRSO ,BT-OPEN-TAG> <TELL "The tag is already in the low slot." CR>)
                            (T <TELL "That is not a tag; it would cover the names." CR>)>)
                     (<NOT <EQUAL? ,PRSO ,BT-OPEN-TAG>>
                      <TELL "The low slots take thin tags, not " THE ,PRSO ,PERIOD>)
                     (T <MOVE ,BT-OPEN-TAG ,BT-NAME-RACK>
                        <TELL "The tag clicks into the low slot. Its blank face is level with the names.">
                        <COND (<IN? ,BT-IVO ,BT-SCRIBES-STEP>
                               <MOVE ,BT-IVO ,BT-WITNESS-PORCH>
                               <TELL CR "“That's not a name,” Ivo says behind you. He has come up from the copying alcove. He takes out his pencil, looks at the names on either side of the tag, and puts it back. “Leave it that way. I can find it, so the next person can too.”">)>
                        <CRLF>)> <RTRUE>)
              (T <RFALSE>)>)
       (<VERB? EXAMINE>
        <TELL "Name tags fill the rack except at the bottom, where the rail is rubbed bare.">
        <COND (<IN? ,BT-OPEN-TAG ,BT-NAME-RACK> <TELL " One tag down there is blank, and easy to reach.">)>
        <CRLF>)
       (<VERB? SEARCH LOOK-INSIDE>
        <COND (<IN? ,BT-OPEN-TAG ,BT-NAME-RACK> <TELL "The blank tag is resting in the lowest slot. It can be lifted by either corner." CR>)
              (T <TELL "Three slits along the bottom were never labelled. They fit tags the same size as anybody else's." CR>)>)
       (<VERB? OPEN CLOSE> <TELL "The rack has no door. Each tag slips out by its corner." CR> <RTRUE>)
       (<VERB? SPIN TURN> <TELL "The rack is pegged to the wall. You can turn your head to read the lowest tags without getting an adult to lift you." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-NAME-RACK>> <TELL "You leave the name rack in its place. Name tags fill the rack except at the bottom, where the rail is rubbed bare." CR>)>>

<ROUTINE BT-CARBON-BOOK-F ()
 <COND (<VERB? EXAMINE> <TELL "The spine reads LOAN COPIES, NOT BORROWER COPIES. Some of its pages are half their usual width." CR>)
       (<VERB? READ> <TELL "Yesterday's entry has two impressions. The dark one records a day out on loan. On the pale copy, the space for the borrower is blank." CR>)
       (<VERB? LOOK-UNDER> <TELL "Underneath is the corner of a rejected copy. A line from the bottom of the form curls up into the column for a name." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-CARBON-BOOK>> <TELL "You leave the carbon book in its place. The spine reads LOAN COPIES, NOT BORROWER COPIES. Some of its pages are half their usual width." CR>)>>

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

<ROUTINE BT-OPEN-TAG-F ()
 <COND (<NOT <EQUAL? ,PRSO ,BT-OPEN-TAG>> <RFALSE>)
       (<VERB? EXAMINE READ>
        <TELL "The maple is rubbed smooth on both faces. There is no name to read, but two bright marks along the edge show where it was lifted out of a slot many times." CR>)
       (<AND <VERB? TAKE> <IN? ,BT-OPEN-TAG ,BT-NAME-RACK>>
        <COND (<ITAKE>
               <TELL "You lift the tag clear. The little slot is empty again." CR>)>
        <RTRUE>)
       (<AND <VERB? GIVE> <EQUAL? ,PRSI ,BT-IVO>>
        <TELL "Ivo turns his empty palms up. “If I keep it, the next person will just have to ask me. The rack can hold it where we both can reach.”" CR>
        <RTRUE>)>>

<ROUTINE BT-IVO-F ()
 <COND (<AND <VERB? TELL> <EQUAL? ,PRSI ,LEAF>> <BT-IVO-HEARS-LEAF>)
       (<VERB? TELL EXAMINE>
        <COND (<IN? ,BT-OPEN-TAG ,BT-NAME-RACK>
               <TELL "“I'm still going to learn to write my name,” Ivo says. He goes back to the wheel on his sleeve. “I just don't think the wood needs to know it.”" CR>)
              (<HELD? ,BT-OPEN-TAG>
               <TELL "Ivo looks at the two polished marks along the tag. “That's where you pull it out of the rack. The low slots don't have other people's paper stuck in them.”" CR>)
              (,ON-LOAN <TELL "Ivo holds up his sleeve. “I could write the whole thing this morning. Now the last letter won't stay put.”" CR>)
              (T <TELL "Ivo holds up his sleeve. “I can do the I and the v without looking. The o is the part I get too pleased with.” He draws one round letter, slowly." CR>)>)
       (<VERB? HELLO>
        <TELL "“Hello.” Ivo holds up his sleeve so you can see where the wheel starts." CR>)
       (<VERB? LISTEN>
        <TELL "Under his breath he keeps saying the last letter, not angrily, just the way you might practise whistling." CR>)>>

<ROUTINE BT-SPLIT-INDEX-F ()
 <COND (<VERB? EXAMINE> <TELL "The left leaves list people by name. The right leaves list places by what happens in them, not by who owns them." CR>)
       (<VERB? TURN SPIN> <TELL "Turned together, BAKER lands beside FIRST OVEN, but the right-hand leaf is wide enough for a second name. It never was a one-person index." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-SPLIT-INDEX>> <TELL "You leave the split index in its place. The left leaves list people by name. The right leaves list places by what happens in them, not by who owns them." CR>)>>

<ROUTINE BT-FOLDED-PETITION-F ()
 <COND (<VERB? EXAMINE> <TELL "The paper has been folded and unfolded so often that one crease has a hairline split." CR>)
       (<VERB? READ> <TELL "“I did not learn to write until this afternoon. Please leave me somewhere to sign tomorrow.” Below that is a print of a whole hand instead of a name." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-FOLDED-PETITION>> <TELL "You leave the folded petition in its place. The paper has been folded and unfolded so often that one crease has a hairline split." CR>)>>

<ROUTINE BT-COUNTING-BEADS-F ()
 <COND (<VERB? EXAMINE> <COND (,BT-WITNESS-DONE <TELL "The glass bead keeps moving with the clay ones. There is no final name etched into the rail." CR>) (T <TELL "One bead is glass, all the rest clay. It is a stopping point, not a special vote." CR>)>)
       (<VERB? PUSH> <TELL "The beads push it along with them. There is always room to count one more if you move the stopping point." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-COUNTING-BEADS>> <TELL "You leave the counting beads in its place. One bead is glass, all the rest clay. It is a stopping point, not a special vote." CR>)>>

<ROUTINE BT-HINGED-LEAFREST-F ()
 <COND (<VERB? EXAMINE> <TELL "The narrow stop is polished. The wide stop has pencil marks where a group of hands would steady a page." CR>)
       (<VERB? LOWER> <TELL "You lower the leafrest to the wide stop. It does not need a bolt there: the weight of many elbows will hold it." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-HINGED-LEAFREST>> <TELL "You leave the hinged leafrest in its place. The narrow stop is polished. The wide stop has pencil marks where a group of hands would steady a page." CR>)>>

<ROUTINE BT-APPEALS-SEAT-F (R)
 <COND (<AND <EQUAL? .R ,M-END> <IN? ,BT-WAITING-CUSHION ,HERE>>
        <FSET ,BT-WAITING-CUSHION ,NDESCBIT> <RFALSE>)
       (<EQUAL? .R ,M-LOOK>
        <COND (<IN? ,BT-WAITING-CUSHION ,HERE>
               <TELL "A waiting cushion has been sewn from pieces of different coats.">)
              (T <TELL "A clean square covers the wood where the waiting cushion used to be.">)>
        <TELL " East leads to Index Bridge. North leads to Page Turn. South, a shallow step leads to the fitting passage." CR>
        <RTRUE>)>>

<ROUTINE BT-WAITING-CUSHION-F ()
 <COND (<VERB? EXAMINE> <TELL "One piece has a knee patch. Another has a stitched letter which is no longer anybody's initial. The folded coats underneath make it firm enough to wedge under something." CR>)
       (<VERB? RUB> <TELL "You pat the cushion flat. Something that feels like a knucklebone is only a knot that somebody tied from the inside." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-WAITING-CUSHION>>
        <COND (<EQUAL? <ITAKE> T> <TELL "You pick up the waiting cushion. None of its patches has a name sewn on it." CR>)>
        <RTRUE>)>>

<ROUTINE BT-UNCUT-DIE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Someone prepared this die for a name, then carefully left its face blank. ">
        <COND (,BT-WITNESS-LIFT <TELL "The bail is up, and the die hangs clear of the frame." CR>)
              (T <TELL "The bail rests on a stop. You could lift it without disturbing the face." CR>)>)
       (<VERB? RAISE>
        <COND (,BT-WITNESS-LIFT <TELL "The bail is already up. The uncut die hangs clear." CR>)
              (T <SETG BT-WITNESS-LIFT T> <SCORE-UPD 3> <TELL "You lift the bail. Above it the uncut die rises without having to be pulled out." CR>)>)
       (<VERB? LISTEN> <TELL "A tiny rattle comes from under it. The bail can rise; the die itself does not need to come out." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-UNCUT-DIE>> <TELL "You leave the uncut die in its place. Someone prepared this die for a name, then carefully left its face blank." CR>)>>

<ROUTINE BT-BLANK-STAMP-F ()
 <COND (<VERB? EXAMINE> <TELL "No letters remain in its face. The die stands slack in its track, unable to reach the paper." CR>)
       (<VERB? PUSH>
        <COND (<NOT ,BT-WITNESS-LIFT> <TELL "The stamp stops short of the paper. The die cannot reach without more tension from below." CR>)
              (,BT-WITNESS-DONE <TELL "The stamp makes a circle without a name; somebody could sign inside it or leave it as it is. The stamp does not demand either." CR>)
              (T <SETG BT-WITNESS-DONE T> <SCORE-UPD 3> <TELL "The stamp makes a circle without a name; somebody could sign inside it or leave it as it is. The stamp does not demand either." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-BLANK-STAMP>> <TELL "You leave the blank stamp in its place. No letters remain in its face. The die stands slack in its track, unable to reach the paper." CR>)>>

<ROUTINE BT-RETURN-PLACARD-F ()
 <COND (<VERB? EXAMINE> <TELL "Its painted arrow has been rubbed off and redrawn to point back toward the hall." CR>)
       (<VERB? READ> <TELL "“You do not have to be first to be counted.” The ink looks newer than the arrow." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-RETURN-PLACARD>> <TELL "You leave the return placard in its place. Its painted arrow has been rubbed off and redrawn to point back toward the hall." CR>)>>

<ROUTINE BT-FLOUR-RAIL-F ()
 <COND (<VERB? EXAMINE> <TELL "The flour has collected on the warmer side of the rail rather than the side people hold." CR>)
       (<VERB? RUB> <TELL "You rub a little flour between your fingers. It is dry enough to float; today's baking finished hours ago." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-FLOUR-RAIL>> <TELL "You leave the flour rail in its place. The flour has collected on the warmer side of the rail rather than the side people hold." CR>)>>

<ROUTINE BT-RISING-BOWL-F ()
 <COND (<VERB? EXAMINE> <TELL "The bowl has three rings in it, each left by a different day's rising dough." CR>)
       (<VERB? LOOK-INSIDE> <TELL "The lowest ring is barely above the bottom. A whole market can start with an amount you could hold in one hand." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-RISING-BOWL>> <TELL "You leave the rising bowl in its place. The bowl has three rings in it, each left by a different day's rising dough." CR>)>>

<ROUTINE BT-EMBER-RAKE-F ()
 <COND (<VERB? EXAMINE> <TELL "A flat hook at its tip will pull things toward you without tipping them." CR>)
       (<VERB? MOVE> <TELL "The tines scratch the floor not far from the shelf. Somebody once raked all the good heat into one little heap." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-EMBER-RAKE>> <TELL "You leave the ember rake in its place. A flat hook at its tip will pull things toward you without tipping them." CR>)>>

<ROUTINE BT-TILE-LOCKER-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <COND (<IN? ,BT-PROOF-TILE ,HERE> <TELL "A proof tile, no bigger than a sandwich, rests on its short side.">)
              (T <TELL "The tile recess is empty; a faint pale outline remains where it stood.">)>
        <TELL " West leads to Dough Room. South leads to Proof Landing." CR>)>>

<ROUTINE BT-PROOF-TILE-F ()
 <COND (<VERB? EXAMINE> <TELL "Two scratched marks on the rim distinguish the shared shelf from the hottest spot." CR>)
       (<VERB? KNOCK> <TELL "It answers with a high, clear note, like the last cup left on a table. You could carry it." CR>)
       (<VERB? DROP>
        <COND (<EQUAL? ,HERE ,BT-TILE-LOCKER> <FSET ,BT-PROOF-TILE ,NDESCBIT>)
              (T <FCLEAR ,BT-PROOF-TILE ,NDESCBIT>)>
        <RFALSE>)>>

<ROUTINE BT-LOAF-PADDLE-F ()
 <COND (<VERB? EXAMINE> <TELL "Its lower edge is scorched and has been pared back twice." CR>)
       (<VERB? RAISE> <TELL "When you lift its handle the far end balances against the masonry. It served as someone's bridge long after it was too short for the oven." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-LOAF-PADDLE>> <TELL "You leave the loaf paddle in its place. Its lower edge is scorched and has been pared back twice." CR>)>>

<ROUTINE BT-CHARRED-GRATE-F ()
 <COND (<VERB? EXAMINE> <TELL "The middle is bowed, as if a single fire once worked hard enough to bring it down." CR>)
       (<VERB? KNOCK> <TELL "It sounds flat at the centre and bright at the corners. Even the iron gives a better answer at the edges." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-CHARRED-GRATE>> <TELL "You leave the charred grate in its place. The middle is bowed, as if a single fire once worked hard enough to bring it down." CR>)>>

<ROUTINE BT-HANGING-CLOTH-F ()
 <COND (<VERB? EXAMINE> <TELL "There is a square darn in one corner and a whole second cloth in the other, spread over a bad tear." CR>)
       (<VERB? SMELL> <TELL "It smells of yesterday's starter: sour first, then a little like apples. Somebody fed it on days they didn't bake." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-HANGING-CLOTH>> <TELL "You leave the hanging cloth in its place. There is a square darn in one corner and a whole second cloth in the other, spread over a bad tear." CR>)>>

<ROUTINE BT-COMMUNAL-TRIVET-F ()
 <COND (<VERB? EXAMINE> <TELL "The shallow square in it is shaped for the proof tile, and worn marks show the edge where neighbours set their loaves." CR>)
       (<AND <VERB? PUT-ON> <EQUAL? ,PRSI ,BT-COMMUNAL-TRIVET>>
        <COND (<NOT <EQUAL? ,PRSO ,BT-PROOF-TILE>> <TELL "The square recess is made for " THE ,BT-PROOF-TILE ,PERIOD>)
              (,BT-HEAT-DONE <TELL "You settle the proof tile into the communal trivet. Its pale rim spreads evenly around all four edges. When you lift it out again, the shelf stays warm on both sides." CR>)
              (T <SETG BT-HEAT-DONE T> <SCORE-UPD 3> <TELL "You settle the proof tile into the communal trivet. Its pale rim spreads evenly around all four edges. When you lift it out again, the shelf stays warm on both sides." CR>)>)
       (<VERB? RUB> <TELL "It is nearly as warm at either edge as in the middle. Heat was never meant to belong to whoever reached the oven first." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-COMMUNAL-TRIVET>> <TELL "You leave the communal trivet in its place. The shallow square in it is shaped for the proof tile, and worn marks show the edge where neighbours set their loaves." CR>)>>

<ROUTINE BT-HEAT-REGISTER-F ()
 <COND (<VERB? EXAMINE> <TELL "Its earliest column has one name per firing. Later rows record which sides of the oven stayed warm." CR>)
       (<VERB? READ> <TELL "“Set the proof tile on the communal trivet. If the rim turns pale all the way around, call the next baker in.”" CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-HEAT-REGISTER>> <TELL "You leave the heat register in its place. Its earliest column has one name per firing. Later rows record which sides of the oven stayed warm." CR>)>>

<ROUTINE BT-SIFT-SCREEN-F ()
 <COND (<VERB? EXAMINE> <TELL "The mesh is finer where somebody repeatedly mended it with lengths of thread instead of buying another screen." CR>)
       (<VERB? KNOCK> <TELL "A small dust cloud falls onto the sill instead of into your face. The screen is still better at being a screen than a curtain." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-SIFT-SCREEN>> <TELL "You leave the sift screen in its place. The mesh is finer where somebody repeatedly mended it with lengths of thread instead of buying another screen." CR>)>>

<ROUTINE BT-BREAD-TRAY-F ()
 <COND (<VERB? EXAMINE> <COND (,BT-HEAT-DONE <TELL "Heat has reached both benches. The tray no longer feels warmer on just one end." CR>) (T <TELL "A knife mark stops at each sixth loaf. Nobody thought to cut one family out of the measurement." CR>)>)
       (<VERB? SEARCH> <TELL "Below the tray is a shallow ledge for crumbs. Even the sparrows had somewhere to come and take their share." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-BREAD-TRAY>> <TELL "You leave the bread tray in its place. A knife mark stops at each sixth loaf. Nobody thought to cut one family out of the measurement." CR>)>>

<ROUTINE BT-WASH-GAUGE-F ()
 <COND (<VERB? EXAMINE> <TELL "The bowl-shaped marks are lower here than they are on the sunny side of the library." CR>)
       (<VERB? READ> <TELL "“After water leaves the seed house, check it at the roof outlet. Do not count a trickle twice.”" CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-WASH-GAUGE>> <TELL "You leave the wash gauge in its place. The bowl-shaped marks are lower here than they are on the sunny side of the library." CR>)>>

<ROUTINE BT-SEED-SIEVE-F ()
 <COND (<VERB? EXAMINE> <TELL "One hole is plugged with a twist of waxed thread. The others let fine husks fall through." CR>)
       (<VERB? SEARCH> <TELL "The plug was sewn in from the back. Whoever did it meant that seed to stay where it was." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-SEED-SIEVE>> <TELL "You leave the seed sieve in its place. One hole is plugged with a twist of waxed thread. The others let fine husks fall through." CR>)>>

<ROUTINE BT-FROST-BOARD-F ()
 <COND (<VERB? EXAMINE> <TELL "A shallow line made by a nail marks the height water reaches just before frost." CR>)
       (<VERB? RUB> <TELL "The old line feels raised under your thumb. At this height, taking a little water helps; taking all of it kills the roots." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-FROST-BOARD>> <TELL "You leave the frost board in its place. A shallow line made by a nail marks the height water reaches just before frost." CR>)>>

<ROUTINE BT-SEED-DRAWER-F ()
 <COND (<VERB? EXAMINE> <TELL "A quilt of little dividers separates beans so similar that names have been written on their slots." CR>)
       (<VERB? LOOK-INSIDE> <TELL "The farthest slot is deliberately empty. There is no instruction to fill it." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-SEED-DRAWER>> <TELL "You leave the seed drawer in its place. A quilt of little dividers separates beans so similar that names have been written on their slots." CR>)>>

<ROUTINE BT-GRAIN-SCREW-F ()
 <COND (<VERB? EXAMINE> <TELL "It has a stop marked RETURN and a rough spot where someone tried to turn it farther than that." CR>)
       (<VERB? TURN SPIN> <TELL "Dry seeds roll down, hit the stop, and settle without falling into the water. The old stop still does its work." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-GRAIN-SCREW>> <TELL "You leave the grain screw in its place. It has a stop marked RETURN and a rough spot where someone tried to turn it farther than that." CR>)>>

<ROUTINE BT-WAX-CORK-F ()
 <COND (<VERB? EXAMINE> <TELL "A tuft of waxed string protrudes where small fingers can find it. This does not look like part of the masonry." CR>)
       (<VERB? MOVE>
        <COND (,BT-SEED-OPEN <TELL "The plug comes free on its string. Water remembers a path that nobody has let it take for a while." CR>)
              (T <SETG BT-SEED-OPEN T> <TELL "The plug comes free on its string. Water remembers a path that nobody has let it take for a while." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-WAX-CORK>> <TELL "You leave the wax cork in its place. A tuft of waxed string protrudes where small fingers can find it. This does not look like part of the masonry." CR>)>>

<ROUTINE BT-STEEPING-JAR-F ()
 <COND (<VERB? EXAMINE> <TELL "Beans have swollen halfway up the jar. The room is warm enough to grow them but cool enough not to spoil them." CR>)
       (<VERB? SMELL> <TELL "You smell fresh soil, a smell the library usually has to borrow from outside." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-STEEPING-JAR>> <TELL "You leave the steeping jar in its place. Beans have swollen halfway up the jar. The room is warm enough to grow them but cool enough not to spoil them." CR>)>>

<ROUTINE BT-STONE-SPLITTER-F ()
 <COND (<VERB? EXAMINE> <TELL "Its lower corner is rounded so it can be moved slightly without stopping either channel completely." CR>)
       (<VERB? PUSH> <TELL "A narrow stream peels away from the other. It reaches the smaller bed without stealing the large bed's water." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-STONE-SPLITTER>> <TELL "You leave the stone splitter in its place. Its lower corner is rounded so it can be moved slightly without stopping either channel completely." CR>)>>

<ROUTINE BT-ROOT-COMB-F ()
 <COND (<VERB? EXAMINE> <TELL "The tines are curved away from the new growth so they can free trapped roots without cutting them." CR>)
       (<VERB? MOVE> <TELL "The comb catches a dead strand and lets a living one through. You can feel the difference in your wrist." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-ROOT-COMB>> <TELL "You leave the root comb in its place. The tines are curved away from the new growth so they can free trapped roots without cutting them." CR>)>>

<ROUTINE BT-LOUVER-CORD-F ()
 <COND (<VERB? EXAMINE> <TELL "Its pulley connects the roof louvers to the seed rill. With a blocked tailrace, pulling it could make a flood." CR>)
       (<VERB? MOVE>
        <COND (<NOT ,BT-SEED-OPEN> <TELL "You stop before pulling hard: a blocked tailrace would flood the smaller beds. The water has nowhere to go." CR>)
              (,BT-SEED-DONE <TELL "The louvers tip and water reaches both channels. A dry seam on the far wall darkens from below instead of dripping from above." CR>)
              (T <SETG BT-SEED-DONE T> <SCORE-UPD 3> <TELL "The louvers tip and water reaches both channels. A dry seam on the far wall darkens from below instead of dripping from above." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-LOUVER-CORD>> <TELL "You leave the louver cord in its place. Its pulley connects the roof louvers to the seed rill. With a blocked tailrace, pulling it could make a flood." CR>)>>

<ROUTINE BT-COPPER-SPOUT-F ()
 <COND (<VERB? EXAMINE> <COND (,BT-SEED-DONE <TELL "The spout hums continuously now. The smaller bed has stopped borrowing drops from the larger one." CR>) (T <TELL "Water has worn a thin crescent into the lower lip. The crescent goes all the way across." CR>)>)
       (<VERB? LISTEN> <TELL "A low answer comes from the wall. It is an even, persistent sound, not the steep splash of a flood." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-COPPER-SPOUT>> <TELL "You leave the copper spout in its place. Water has worn a thin crescent into the lower lip. The crescent goes all the way across." CR>)>>

<ROUTINE BT-SECOND-PENDULUM-F ()
 <COND (<VERB? EXAMINE> <TELL "The arc has been drawn as if someone expected every foot to match it." CR>)
       (<VERB? PUSH> <TELL "You hold it still for an instant. The chalk line does not stop stretching across the wall because you missed a beat." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-SECOND-PENDULUM>> <TELL "You leave the second pendulum in its place. The arc has been drawn as if someone expected every foot to match it." CR>)>>

<ROUTINE BT-HALF-MINUTE-GLASS-F ()
 <COND (<VERB? EXAMINE> <TELL "Somebody inked two different halfway marks, then left them both." CR>)
       (<VERB? TURN SPIN> <TELL "The grains fall at the same speed even if you turn the glass too early. One can start over without taking a turn from someone else." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-HALF-MINUTE-GLASS>> <TELL "You leave the half-minute glass in its place. Somebody inked two different halfway marks, then left them both." CR>)>>

<ROUTINE BT-SHADOW-CRANK-F ()
 <COND (<VERB? EXAMINE> <TELL "The handle goes all the way around. The counting mechanism only engages if you turn it back past noon." CR>)
       (<VERB? TURN SPIN>
        <COND (,BT-CLOCK-RETURN <TELL "You carry it back past noon and hear a weight shift behind the wall. The return mark is a little brighter now." CR>)
              (T <SETG BT-CLOCK-RETURN T> <TELL "You carry it back past noon and hear a weight shift behind the wall. The return mark is a little brighter now." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-SHADOW-CRANK>> <TELL "You leave the shadow crank in its place. The handle goes all the way around. The counting mechanism only engages if you turn it back past noon." CR>)>>

<ROUTINE BT-COUNTERWEIGHT-CHAIN-F ()
 <COND (<VERB? EXAMINE> <TELL "Some links are dark and smooth, but the one that carries the weight is bright on both sides." CR>)
       (<VERB? LISTEN> <TELL "One link settles after another. The keeper allowed the whole motion to finish before she counted this as a second." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-COUNTERWEIGHT-CHAIN>> <TELL "You leave the counterweight chain in its place. Some links are dark and smooth, but the one that carries the weight is bright on both sides." CR>)>>

<ROUTINE BT-CLOCK-CHAIR-F ()
 <COND (<VERB? EXAMINE> <TELL "A child has glued a strip under one short leg so the seat won't tip on the floor." CR>)
       (<VERB? BT-SIT> <TELL "You sit, and for the first time the next tick is not asking you to do anything." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-CLOCK-CHAIR>> <TELL "You leave the clock chair in its place. A child has glued a strip under one short leg so the seat won't tip on the floor." CR>)>>

<ROUTINE BT-INSTRUCTION-COG-F ()
 <COND (<VERB? EXAMINE> <TELL "A mark on one spoke says WIND ONLY AFTER RETURN. The forward teeth do not have room for a child's slower count." CR>)
       (<VERB? LOOK-UNDER> <TELL "The returned weight will carry the larger tooth if you wind the cog now." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-INSTRUCTION-COG>> <TELL "You leave the instruction cog in its place. A mark on one spoke says WIND ONLY AFTER RETURN. The forward teeth do not have room for a child's slower count." CR>)>>

<ROUTINE BT-PRACTICE-HAND-F ()
 <COND (<VERB? EXAMINE> <TELL "It moves independently from any clock. A low mark at the edge isn't a numeral, just a convenient place to rest it." CR>)
       (<VERB? TURN SPIN> <TELL "Set there, the metal hand points at the way out instead of the next thing that has to be done." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-PRACTICE-HAND>> <TELL "You leave the practice hand in its place. It moves independently from any clock. A low mark at the edge isn't a numeral, just a convenient place to rest it." CR>)>>

<ROUTINE BT-PAUSE-LEVER-F ()
 <COND (<VERB? EXAMINE> <TELL "A little play in the lever keeps one missed beat from bringing everything to a stop." CR>)
       (<VERB? MOVE> <TELL "When you pull, the small teeth disengage but the heavy weight holds. The mechanism can wait." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-PAUSE-LEVER>> <TELL "You leave the pause lever in its place. A little play in the lever keeps one missed beat from bringing everything to a stop." CR>)>>

<ROUTINE BT-WOODEN-DRUM-F ()
 <COND (<VERB? EXAMINE> <TELL "Its head is made of end grain. There is a narrow patch where a felt hammer always struck late." CR>)
       (<VERB? KNOCK> <TELL "The sound is not faster or louder than the tick downstairs, but it stays long enough for you to share it." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-WOODEN-DRUM>> <TELL "You leave the wooden drum in its place. Its head is made of end grain. There is a narrow patch where a felt hammer always struck late." CR>)>>

<ROUTINE BT-RETURN-SPRING-F ()
 <COND (<VERB? EXAMINE> <TELL "The spring winds the instruction cog, but only after the shadow crank has lifted the return weight." CR>)
       (<VERB? WIND>
        <COND (<NOT ,BT-CLOCK-RETURN> <TELL "The spring slips loose. At Weight Stair, turn the shadow crank back past noon before winding " THE ,BT-RETURN-SPRING ,PERIOD>)
              (,BT-CLOCK-DONE <TELL "You wind until the two clocks agree to leave a space after each stroke. A hand that is late now has time to catch up." CR>)
              (T <SETG BT-CLOCK-DONE T> <SCORE-UPD 3> <TELL "You wind until the two clocks agree to leave a space after each stroke. A hand that is late now has time to catch up." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-RETURN-SPRING>> <TELL "You leave the return spring in its place. The spring winds the instruction cog, but only after the shadow crank has lifted the return weight." CR>)>>

<ROUTINE BT-DOUBLE-DIAL-F ()
 <COND (<VERB? EXAMINE> <COND (,BT-CLOCK-DONE <TELL "The lower hand waits long enough for the upper hand to finish its stroke." CR>) (T <TELL "One is marked FOR THE READER, one WAIT FOR THE SQUARE." CR>)>)
       (<VERB? READ> <TELL "The lower hand waits at the far rim for the upper one. You can read both times without declaring one of them wrong." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-DOUBLE-DIAL>> <TELL "You leave the double dial in its place. One is marked FOR THE READER, one WAIT FOR THE SQUARE." CR>)>>

<ROUTINE BT-SCRAP-BUCKET-F ()
 <COND (<VERB? EXAMINE> <TELL "Pieces of sturdy cloth are sorted by width, not colour." CR>)
       (<VERB? SEARCH> <TELL "At the bottom is the piece nobody wanted to cut, wrapped around several much smaller pieces to keep them from escaping." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-SCRAP-BUCKET>> <TELL "You leave the scrap bucket in its place. Pieces of sturdy cloth are sorted by width, not colour." CR>)>>

<ROUTINE BT-RAG-TABLE-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <COND (<IN? ,BT-LINEN-RIBBON ,HERE> <TELL "A linen ribbon lies flat; it would scarcely take up room in a pocket.">)
              (T <TELL "A little dark line on the rag table shows where a strip of cloth once lay.">)>
        <TELL " West leads to Scrap Steps. East leads to Thread Arch. South leads to Menders' Seat." CR>)>>

<ROUTINE BT-LINEN-RIBBON-F ()
 <COND (<VERB? EXAMINE> <TELL "Rather than hem the worn edges, someone worked a second strip of cloth underneath them." CR>)
       (<VERB? RUB> <TELL "Its centre is tougher than its edge. It could cover a seam without making it too stiff to fold." CR>)
       (<VERB? DROP>
        <COND (<EQUAL? ,HERE ,BT-RAG-TABLE> <FSET ,BT-LINEN-RIBBON ,NDESCBIT>)
              (T <FCLEAR ,BT-LINEN-RIBBON ,NDESCBIT>)>
        <RFALSE>)>>

<ROUTINE BT-THREAD-GUIDE-F ()
 <COND (<VERB? EXAMINE> <TELL "Somebody pencilled arrows at the turns so one person could thread the whole path alone." CR>)
       (<VERB? MOVE> <TELL "A short piece of old thread runs free through every notch. The guide does not have to be taken apart." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-THREAD-GUIDE>> <TELL "You leave the thread guide in its place. Somebody pencilled arrows at the turns so one person could thread the whole path alone." CR>)>>

<ROUTINE BT-PASTE-STONE-F ()
 <COND (<VERB? EXAMINE> <TELL "The paste around the print is nearly transparent. Whoever worked here scraped the excess off before it could stain the page." CR>)
       (<VERB? SMELL> <TELL "You smell flour, just slightly sweet, and the wet wall after rain. The same things feed a town and hold it together." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-PASTE-STONE>> <TELL "You leave the paste stone in its place. The paste around the print is nearly transparent. Whoever worked here scraped the excess off before it could stain the page." CR>)>>

<ROUTINE BT-REPAIR-PRESS-F ()
 <COND (<VERB? EXAMINE> <TELL "The pressure plate has a hollow in the centre so it won't flatten an original fold." CR>)
       (<VERB? RAISE> <TELL "You raise it by the end of the handle. At the other end somebody could have lifted with you without either needing to reach across." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-REPAIR-PRESS>> <TELL "You leave the repair press in its place. The pressure plate has a hollow in the centre so it won't flatten an original fold." CR>)>>

<ROUTINE BT-MENDING-COMB-F ()
 <COND (<VERB? EXAMINE> <TELL "Its teeth hold cloth without piercing the paper beneath. Lay a linen ribbon on it to bridge the wide fold." CR>)
       (<AND <VERB? PUT-ON> <EQUAL? ,PRSI ,BT-MENDING-COMB>>
        <COND (<NOT <EQUAL? ,PRSO ,BT-LINEN-RIBBON>> <TELL "The comb needs a strip of cloth that can bridge a fold. A linen ribbon would do." CR>)
              (,BT-MEND-CLOTH <TELL "The mending comb grips the linen. It turns out the empty binding only needs this much cloth. You lift the ribbon back out, with the right fold marked." CR>)
              (T <SETG BT-MEND-CLOTH T> <TELL "The mending comb grips the linen. It turns out the empty binding only needs this much cloth. You lift the ribbon back out, with the right fold marked." CR>)>)
       (<VERB? RUB> <TELL "The teeth bend, then gently return. Enough grip to keep cloth from slipping, not enough to tear it." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-MENDING-COMB>> <TELL "You leave the mending comb in its place. Its teeth hold cloth without piercing the paper beneath. Lay a linen ribbon on it to bridge the wide fold." CR>)>>

<ROUTINE BT-STREET-SAMPLER-F ()
 <COND (<VERB? EXAMINE> <TELL "The stitches look like roads: one route was moved slightly aside so it could meet two others." CR>)
       (<VERB? READ> <TELL "The short stitch marked “turn back” seems meant for a person, not for a needle." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-STREET-SAMPLER>> <TELL "You leave the street sampler in its place. The stitches look like roads: one route was moved slightly aside so it could meet two others." CR>)>>

<ROUTINE BT-LOOSE-BOBBIN-F ()
 <COND (<VERB? EXAMINE> <TELL "There is a little more thread left on it than you can see from the top." CR>)
       (<VERB? KNOCK> <TELL "It rattles once, then rolls against the stop. Whoever put it away expected to need it again." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-LOOSE-BOBBIN>> <TELL "You leave the loose bobbin in its place. There is a little more thread left on it than you can see from the top." CR>)>>

<ROUTINE BT-TWO-HAND-CUSHION-F ()
 <COND (<VERB? EXAMINE> <TELL "A red thread crosses a blue one without either disappearing into the other." CR>)
       (<VERB? RUB> <TELL "Patting it leaves two faint dimples. Neither can hold the cushion down by itself." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-TWO-HAND-CUSHION>> <TELL "You leave the two-hand cushion in its place. A red thread crosses a blue one without either disappearing into the other." CR>)>>

<ROUTINE BT-EMPTY-BINDING-F ()
 <COND (<VERB? EXAMINE> <COND (,BT-MEND-DONE <TELL "The loose stitch is braced with cloth and still makes room for a new sheet." CR>) (T <TELL "The bottom stitch is missing on purpose. A binding like this can still make room for one more sheet." CR>)>)
       (<VERB? OPEN>
        <COND (<NOT ,BT-MEND-CLOTH> <TELL "The unstitched edge opens and slips. The cloth has nothing to grip." CR>)
              (,BT-MEND-DONE <TELL "The loose stitch is braced with cloth and still makes room for a new sheet." CR>)
              (T <SETG BT-MEND-DONE T> <SCORE-UPD 3> <TELL "The empty binding opens as wide as your arms without wrinkling at the seam. It still closes if you want it to." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-EMPTY-BINDING>> <TELL "You leave the empty binding in its place. The bottom stitch is missing on purpose. A binding like this can still make room for one more sheet." CR>)>>

<ROUTINE BT-REPAIR-TALLY-F ()
 <COND (<VERB? EXAMINE> <TELL "The last maker recorded a repair with a mark but left the name column empty." CR>)
       (<VERB? READ> <TELL "“A page mended, not a page owned.” The blank under that line has room for another mark." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-REPAIR-TALLY>> <TELL "You leave the repair tally in its place. The last maker recorded a repair with a mark but left the name column empty." CR>)>>

<ROUTINE BT-MOON-HOOK-F ()
 <COND (<VERB? EXAMINE> <TELL "It once held a shade so people below could keep looking up without being blinded." CR>)
       (<VERB? RUB> <TELL "The hook rattles gently when the wind shifts. It will take a pull from either side." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-MOON-HOOK>> <TELL "You leave the moon hook in its place. It once held a shade so people below could keep looking up without being blinded." CR>)>>

<ROUTINE BT-LAMP-HOOD-F ()
 <COND (<VERB? EXAMINE> <TELL "The hood has a lip at the bottom, to stop the last of the light from spilling onto a window." CR>)
       (<VERB? OPEN> <TELL "You open it just far enough to see that the reflected sky, even without a lamp, is enough to read by." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-LAMP-HOOD>> <TELL "You leave the lamp hood in its place. The hood has a lip at the bottom, to stop the last of the light from spilling onto a window." CR>)>>

<ROUTINE BT-SASH-WEIGHT-F ()
 <COND (<VERB? EXAMINE> <TELL "A warning was written here and softened to a suggestion by erasing the word NEVER." CR>)
       (<VERB? LISTEN> <TELL "It taps once coming down and twice going back up. The first tap is a warning that opening the sky shutter is possible." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-SASH-WEIGHT>> <TELL "You leave the sash weight in its place. A warning was written here and softened to a suggestion by erasing the word NEVER." CR>)>>

<ROUTINE BT-WATCHMANS-PAD-F ()
 <COND (<VERB? EXAMINE> <TELL "Rather than counting visitors, the writer has recorded how long some stayed and where they paused." CR>)
       (<VERB? READ> <TELL "“Knock on the bell on Bell Walk. Let both knocks carry before you lower the felt guard. Then open the shutter at Whole-Sky Court so the children in the street can see.”" CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-WATCHMANS-PAD>> <TELL "You leave the watchman's pad in its place. Rather than counting visitors, the writer has recorded how long some stayed and where they paused." CR>)>>

<ROUTINE BT-LOUVER-BELL-F ()
 <COND (<VERB? EXAMINE> <TELL "Knock on the bell and the wood mount will sound twice, with space in between." CR>)
       (<VERB? KNOCK RING>
        <COND (,BT-ROOF-HEARD <TELL "Two distinct knocks pass down through town. There is time after the second for somebody to turn to listen." CR>)
              (T <SETG BT-ROOF-HEARD T> <TELL "Two distinct knocks pass down through town. There is time after the second for somebody to turn to listen." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-LOUVER-BELL>> <TELL "You leave the louver bell in its place. The wood mount makes it knock twice, with space in between." CR>)>>

<ROUTINE BT-BELL-GUARD-F ()
 <COND (<VERB? EXAMINE>
        <COND (,BT-ROOF-GUARD <TELL "The felt rests against the rim now. It takes the edge off the ringing." CR>)
              (T <TELL "It is high enough to let sound out but can be lowered without touching the bell." CR>)>)
       (<VERB? LOWER>
        <COND (<NOT ,BT-ROOF-HEARD> <TELL "You could lower it, but the people below have not heard the two knocks yet." CR>)
              (,BT-ROOF-GUARD <TELL "The felt is already resting against the rim." CR>)
              (T <SETG BT-ROOF-GUARD T> <TELL "You lower it until the ringing goes soft. It travels down the street without waking the houses that have already gone dark." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-BELL-GUARD>> <TELL "The guard is hinged beside the bell; you could lower it, but you cannot take it." CR>)>>

<ROUTINE BT-NIGHT-RAIL-F ()
 <COND (<VERB? EXAMINE> <TELL "The bend is older than the straight bronze installed on top of it." CR>)
       (<VERB? RUB> <TELL "You feel two repairs that do not meet. The older curve has never tried to be straight." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-NIGHT-RAIL>> <TELL "You leave the night rail in its place. The bend is older than the straight bronze installed on top of it." CR>)>>

<ROUTINE BT-SKY-SHUTTER-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
        <COND (<FSET? ,BT-SKY-SHUTTER ,OPENBIT>
               <TELL "Beyond the open shutter, a broad strip of light runs down the wall toward the market." CR>)
              (<AND ,BT-ROOF-HEARD ,BT-ROOF-GUARD>
               <TELL "The shutter swings toward the market. The bell has sounded and the guard is down; you can open it now." CR>)
              (T <TELL "It swings toward the market. Wait for the louver bell's two knocks before opening it, or the light will surprise the people below." CR>)>)
       (<VERB? OPEN>
        <COND (<NOT <AND ,BT-ROOF-HEARD ,BT-ROOF-GUARD>> <TELL "The shutter cannot swing out quietly until the louver bell has sounded and the felt bell guard has been lowered." CR>)
              (<FSET? ,BT-SKY-SHUTTER ,OPENBIT>
               <TELL "The broad patch of light is still sliding down to the narrow alleys." CR>)
              (T <SETG BT-ROOF-DONE T> <SCORE-UPD 3> <FSET ,BT-SKY-SHUTTER ,OPENBIT>
                 <TELL "You open the shutter and a broad patch of light slides down the wall. People waiting in narrow alleys can follow it, too." CR>
                 <BT-UPDATE-WINDOW> <RTRUE>)>)
       (<VERB? CLOSE>
        <COND (<FSET? ,BT-SKY-SHUTTER ,OPENBIT>
               <FCLEAR ,BT-SKY-SHUTTER ,OPENBIT>
               <TELL "The shutter folds in. Its shadow covers the last bit of light." CR>
               <BT-UPDATE-WINDOW> <RTRUE>)
              (T <TELL "The shutter is already shut." CR>)>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-SKY-SHUTTER>>
        <TELL "The shutter is hinged to the wall above the market. You can swing it, not carry it." CR>)>>

<ROUTINE BT-CLEAR-SLATE-F ()
 <COND (<VERB? EXAMINE> <TELL "The scratches mark one bright star and everything that is possible to see around it." CR>)
       (<VERB? RUB> <TELL "You rub away the grease from a previous hand. No new line needs to be scratched for the slate to show a little more sky." CR>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BT-CLEAR-SLATE>> <TELL "You leave the clear slate in its place. The scratches mark one bright star and everything that is possible to see around it." CR>)>>

<ROUTINE BT-WALL-MIRROR-F ()
 <COND (<VERB? EXAMINE>
        <COND (<FSET? ,BT-SKY-SHUTTER ,OPENBIT> <TELL "The roof mirror carries the light almost horizontally now, toward the people in the deepest windows." CR>)
              (T <TELL "No name has been engraved on its trim. There is one deep thumbprint in the solder where somebody held it still." CR>)>
        <COND (,BT-MIRROR-DOWN <TELL "The polished foot is lined up with a notch marked LOW LOAN WINDOW." CR>)
              (T <TELL "There is a shallower notch below the one it rests in." CR>)>)
       (<VERB? TURN SPIN>
        <COND (,BT-MIRROR-DOWN
               <SETG BT-MIRROR-DOWN <>>
               <TELL "You turn the mirror back to the old high mark. The lower pane goes dim again." CR>)
              (T <SETG BT-MIRROR-DOWN T>
                 <TELL "You set it at a shallower angle. The farthest windows are still small, but they are no longer behind you." CR>
                 <TELL "A pale line leads down the little steps." CR>)>
        <BT-UPDATE-WINDOW>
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
        <CHOICE "bt.annex.entry.4" "Explore Second Floor" "east" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.entry.5" "Explore Scrap Steps" "south" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BASIN>
        <CHOICE "bt.annex.entry.3" "Explore Water Stair" "north" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,LENDING>
        <CHOICE "bt.annex.entry.1" "Explore Witness Porch" "west" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.entry.2" "Explore Flour Stair" "down" ,CHOICE-RETURN 48> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-WITNESS-PORCH>
        <CHOICE "bt.annex.1.1.inspect" "Examine the name rack" "examine name rack" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.1.1.try" "Search the name rack" "search name rack" ,CHOICE-INTERACT 73>
        <COND (<HELD? ,BT-OPEN-TAG>
               <CHOICE "bt.annex.ivo.rack" "Try the blank tag in a low slot" "put blank tag in name rack" ,CHOICE-INTERACT 75>)
              (<IN? ,BT-IVO ,HERE>
               <CHOICE "bt.annex.ivo.porch" "Talk to Ivo by the rack" "talk to ivo" ,CHOICE-INTERACT 74>)>
        <CHOICE "bt.annex.1.1.south" "Go south to Copying Alcove" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.1.west" "Go west to Petition Niche" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.1.east" "Go east to Lending Hall" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-COPYING-ALCOVE>
        <CHOICE "bt.annex.1.2.inspect" "Examine the carbon book" "examine carbon book" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.1.2.try" "Look under the carbon book" "look under carbon book" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.1.2.north" "Go north to Witness Porch" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.2.south" "Go south to Scribes' Step" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.2.west" "Go west to Witness Rail" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-SCRIBES-STEP>
        <CHOICE "bt.annex.1.3.inspect" "Examine the short stool" "examine short stool" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.1.3.try" "Rub the short stool" "rub short stool" ,CHOICE-INTERACT 73>
        <COND (<IN? ,BT-OPEN-TAG ,BT-SHORT-STOOL>
               <CHOICE "bt.annex.ivo.sit" "Try sitting on the low stool" "sit on short stool" ,CHOICE-INTERACT 74>)>
        <COND (<IN? ,BT-IVO ,HERE>
               <CHOICE "bt.annex.ivo.step" "Talk to Ivo about the letters" "talk to ivo" ,CHOICE-INTERACT 76>)>
        <CHOICE "bt.annex.1.3.north" "Go north to Copying Alcove" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.3.south" "Go south to Index Bridge" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.3.west" "Go west to Page Turn" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-INDEX-BRIDGE>
        <CHOICE "bt.annex.1.4.inspect" "Examine the split index" "examine split index" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.1.4.try" "Turn the split index" "turn split index" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.1.4.north" "Go north to Scribes' Step" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.4.west" "Go west to Appeals Seat" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-PETITION-NICHE>
        <CHOICE "bt.annex.1.5.inspect" "Examine the folded petition" "examine folded petition" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.1.5.try" "Read the folded petition" "read folded petition" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.1.5.east" "Go east to Witness Porch" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.5.south" "Go south to Witness Rail" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.5.west" "Go west to Seal Passage" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-WITNESS-RAIL>
        <CHOICE "bt.annex.1.6.inspect" "Examine the counting beads" "examine counting beads" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.1.6.try" "Push the counting beads" "push counting beads" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.1.6.east" "Go east to Copying Alcove" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.6.north" "Go north to Petition Niche" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.6.south" "Go south to Page Turn" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.6.west" "Go west to Witness Desk" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-PAGE-TURN>
        <CHOICE "bt.annex.1.7.inspect" "Examine the hinged leafrest" "examine hinged leafrest" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.1.7.try" "Lower the hinged leafrest" "lower hinged leafrest" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.1.7.east" "Go east to Scribes' Step" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.7.north" "Go north to Witness Rail" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.7.south" "Go south to Appeals Seat" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.7.west" "Go west to Seal Landing" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-APPEALS-SEAT>
        <COND (<OR <IN? ,BT-WAITING-CUSHION ,HERE> <HELD? ,BT-WAITING-CUSHION>>
               <CHOICE "bt.annex.1.8.inspect" "Examine the waiting cushion" "examine waiting cushion" ,CHOICE-INVESTIGATE 76>
               <CHOICE "bt.annex.1.8.try" "Pat the waiting cushion" "pat waiting cushion" ,CHOICE-INTERACT 73>)>
        <CHOICE "bt.annex.1.8.east" "Go east to Index Bridge" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.8.north" "Go north to Page Turn" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-SEAL-PASSAGE>
        <CHOICE "bt.annex.1.9.inspect" "Examine the uncut die" "examine uncut die" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.1.9.try" "Listen to the uncut die" "listen to uncut die" ,CHOICE-INTERACT 73>
        <COND (<AND T <NOT ,BT-WITNESS-LIFT>> <CHOICE "bt.annex.1.9.witness-lift" "Raise uncut die" "raise uncut die" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.1.9.east" "Go east to Petition Niche" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.9.south" "Go south to Witness Desk" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-WITNESS-DESK>
        <CHOICE "bt.annex.1.10.inspect" "Examine the blank stamp" "examine blank stamp" ,CHOICE-INVESTIGATE 76>
        <COND (<AND ,BT-WITNESS-LIFT <NOT ,BT-WITNESS-DONE>> <CHOICE "bt.annex.1.10.witness-done" "Push blank stamp" "push blank stamp" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.1.10.east" "Go east to Witness Rail" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.10.north" "Go north to Seal Passage" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.10.south" "Go south to Seal Landing" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-SEAL-LANDING>
        <CHOICE "bt.annex.1.11.inspect" "Examine the return placard" "examine return placard" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.1.11.try" "Read the return placard" "read return placard" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.1.11.east" "Go east to Page Turn" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.1.11.north" "Go north to Witness Desk" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,BT-WITNESS-DONE <CHOICE "bt.annex.1.11.up" "Go up to Day Drum" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,BT-FLOUR-STAIR>
        <CHOICE "bt.annex.2.1.inspect" "Examine the flour rail" "examine flour rail" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.1.try" "Rub the flour rail" "rub flour rail" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.2.1.east" "Go east to Dough Room" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.1.south" "Go south to Ember Shelf" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.1.up" "Go up to Lending Hall" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-DOUGH-ROOM>
        <CHOICE "bt.annex.2.2.inspect" "Examine the rising bowl" "examine rising bowl" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.2.try" "Look in the rising bowl" "look in rising bowl" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.2.2.west" "Go west to Flour Stair" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.2.east" "Go east to Tile Locker" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.2.south" "Go south to Loaf Walk" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-EMBER-SHELF>
        <CHOICE "bt.annex.2.3.inspect" "Examine the ember rake" "examine ember rake" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.3.try" "Pull the ember rake" "pull ember rake" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.2.3.north" "Go north to Flour Stair" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.3.east" "Go east to Loaf Walk" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.3.south" "Go south to Overburnt Oven" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-TILE-LOCKER>
        <COND (<OR <HELD? ,BT-PROOF-TILE> <IN? ,BT-PROOF-TILE ,HERE>> <CHOICE "bt.annex.2.4.inspect" "Examine the proof tile" "examine proof tile" ,CHOICE-INVESTIGATE 76> <CHOICE "bt.annex.2.4.try" "Knock on the proof tile" "knock on proof tile" ,CHOICE-INTERACT 73> <COND (<IN? ,BT-PROOF-TILE ,HERE> <CHOICE "bt.annex.2.4.take" "Carry the proof tile" "take proof tile" ,CHOICE-PROGRESS 96>)>)>
        <CHOICE "bt.annex.2.4.west" "Go west to Dough Room" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.4.south" "Go south to Proof Landing" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-LOAF-WALK>
        <CHOICE "bt.annex.2.5.inspect" "Examine the loaf paddle" "examine loaf paddle" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.5.try" "Lift the loaf paddle" "lift loaf paddle" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.2.5.north" "Go north to Dough Room" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.5.west" "Go west to Ember Shelf" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.5.east" "Go east to Proof Landing" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.5.south" "Go south to Common Oven" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-OVERBURNT-OVEN>
        <CHOICE "bt.annex.2.6.inspect" "Examine the charred grate" "examine charred grate" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.6.try" "Knock on the charred grate" "knock on charred grate" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.2.6.north" "Go north to Ember Shelf" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.6.east" "Go east to Common Oven" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-PROOF-LANDING>
        <CHOICE "bt.annex.2.7.inspect" "Examine the hanging cloth" "examine hanging cloth" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.7.try" "Smell the hanging cloth" "smell hanging cloth" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.2.7.north" "Go north to Tile Locker" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.7.west" "Go west to Loaf Walk" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.7.south" "Go south to Oven Ledger" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.7.east" "Go east to Bread Court" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-COMMON-OVEN>
        <CHOICE "bt.annex.2.8.inspect" "Examine the communal trivet" "examine communal trivet" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.8.try" "Touch the communal trivet" "touch communal trivet" ,CHOICE-INTERACT 73>
        <COND (<AND <HELD? ,BT-PROOF-TILE> <NOT ,BT-HEAT-DONE>> <CHOICE "bt.annex.2.8.heat-done" "Put proof tile on communal trivet" "put proof tile on communal trivet" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.2.8.north" "Go north to Loaf Walk" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.8.west" "Go west to Overburnt Oven" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.8.east" "Go east to Oven Ledger" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-OVEN-LEDGER>
        <CHOICE "bt.annex.2.9.inspect" "Examine the heat register" "examine heat register" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.9.try" "Read the heat register" "read heat register" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.2.9.north" "Go north to Proof Landing" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.9.west" "Go west to Common Oven" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.9.east" "Go east to Panning Window" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-PANNING-WINDOW>
        <CHOICE "bt.annex.2.10.inspect" "Examine the sift screen" "examine sift screen" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.10.try" "Knock on the sift screen" "knock on sift screen" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.2.10.west" "Go west to Oven Ledger" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.10.north" "Go north to Bread Court" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-BREAD-COURT>
        <CHOICE "bt.annex.2.11.inspect" "Examine the bread tray" "examine bread tray" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.2.11.try" "Search the bread tray" "search bread tray" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.2.11.south" "Go south to Panning Window" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.2.11.west" "Go west to Proof Landing" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,BT-HEAT-DONE <CHOICE "bt.annex.2.11.up" "Go up to Roof Outlet" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,BT-WATER-STAIR>
        <CHOICE "bt.annex.3.1.inspect" "Examine the wash gauge" "examine wash gauge" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.3.1.try" "Read the wash gauge" "read wash gauge" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.3.1.east" "Go east to Strainer Court" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.1.south" "Go south to Dry Basin" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-STRAINER-COURT>
        <CHOICE "bt.annex.3.2.inspect" "Examine the seed sieve" "examine seed sieve" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.3.2.try" "Search the seed sieve" "search seed sieve" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.3.2.west" "Go west to Water Stair" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.2.east" "Go east to Greenhouse Fold" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.2.south" "Go south to Seed Kitchen" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-GREENHOUSE-FOLD>
        <CHOICE "bt.annex.3.3.inspect" "Examine the frost board" "examine frost board" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.3.3.try" "Rub the frost board" "rub frost board" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.3.3.west" "Go west to Strainer Court" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.3.east" "Go east to First Plot" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-FIRST-PLOT>
        <CHOICE "bt.annex.3.4.inspect" "Examine the seed drawer" "examine seed drawer" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.3.4.try" "Look in the seed drawer" "look in seed drawer" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.3.4.west" "Go west to Greenhouse Fold" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.4.south" "Go south to Valve Step" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-VALVE-STEP>
        <CHOICE "bt.annex.3.5.inspect" "Examine the grain screw" "examine grain screw" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.3.5.try" "Turn the grain screw" "turn grain screw" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.3.5.north" "Go north to First Plot" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.5.west" "Go west to Tailrace" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-TAILRACE>
        <CHOICE "bt.annex.3.6.inspect" "Examine the wax cork" "examine wax cork" ,CHOICE-INVESTIGATE 76>
        <COND (<AND T <NOT ,BT-SEED-OPEN>> <CHOICE "bt.annex.3.6.seed-open" "Pull wax cork" "pull wax cork" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.3.6.east" "Go east to Valve Step" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.6.west" "Go west to Seed Kitchen" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-SEED-KITCHEN>
        <CHOICE "bt.annex.3.7.inspect" "Examine the steeping jar" "examine steeping jar" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.3.7.try" "Smell the steeping jar" "smell steeping jar" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.3.7.east" "Go east to Tailrace" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.7.north" "Go north to Strainer Court" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.7.south" "Go south to Parallel Rill" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-PARALLEL-RILL>
        <CHOICE "bt.annex.3.8.inspect" "Examine the stone splitter" "examine stone splitter" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.3.8.try" "Push the stone splitter" "push stone splitter" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.3.8.north" "Go north to Seed Kitchen" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.8.west" "Go west to Nettle Walk" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.8.south" "Go south to Roof Outlet" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-NETTLE-WALK>
        <CHOICE "bt.annex.3.9.inspect" "Examine the root comb" "examine root comb" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.3.9.try" "Pull the root comb" "pull root comb" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.3.9.east" "Go east to Parallel Rill" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.9.south" "Go south to Rain Shelf" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-RAIN-SHELF>
        <CHOICE "bt.annex.3.10.inspect" "Examine the louver cord" "examine louver cord" ,CHOICE-INVESTIGATE 76>
        <COND (<AND ,BT-SEED-OPEN <NOT ,BT-SEED-DONE>> <CHOICE "bt.annex.3.10.seed-done" "Pull louver cord" "pull louver cord" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.3.10.north" "Go north to Nettle Walk" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.10.east" "Go east to Roof Outlet" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-ROOF-OUTLET>
        <CHOICE "bt.annex.3.11.inspect" "Examine the copper spout" "examine copper spout" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.3.11.try" "Listen to the copper spout" "listen to copper spout" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.3.11.west" "Go west to Rain Shelf" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.3.11.north" "Go north to Parallel Rill" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,BT-HEAT-DONE <CHOICE "bt.annex.3.11.down" "Go down to Bread Court" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,BT-SECOND-FLOOR>
        <CHOICE "bt.annex.4.1.inspect" "Examine the second pendulum" "examine second pendulum" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.4.1.try" "Push the second pendulum" "push second pendulum" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.4.1.south" "Go south to Half Landing" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.1.east" "Go east to Weight Stair" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.1.west" "Go west to Folding Room" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-HALF-LANDING>
        <CHOICE "bt.annex.4.2.inspect" "Examine the half-minute glass" "examine half-minute glass" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.4.2.try" "Turn the half-minute glass" "turn half-minute glass" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.4.2.north" "Go north to Second Floor" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.2.south" "Go south to Weigh Beam" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.2.east" "Go east to Slow Seat" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-WEIGHT-STAIR>
        <CHOICE "bt.annex.4.3.inspect" "Examine the shadow crank" "examine shadow crank" ,CHOICE-INVESTIGATE 76>
        <COND (<AND T <NOT ,BT-CLOCK-RETURN>> <CHOICE "bt.annex.4.3.clock-return" "Turn shadow crank" "turn shadow crank" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.4.3.west" "Go west to Second Floor" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.3.south" "Go south to Slow Seat" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-WEIGH-BEAM>
        <CHOICE "bt.annex.4.4.inspect" "Examine the counterweight chain" "examine counterweight chain" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.4.4.try" "Listen to the counterweight chain" "listen to counterweight chain" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.4.4.north" "Go north to Half Landing" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.4.east" "Go east to Key Shelf" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-SLOW-SEAT>
        <CHOICE "bt.annex.4.5.inspect" "Examine the clock chair" "examine clock chair" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.4.5.try" "Sit on the clock chair" "sit on clock chair" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.4.5.west" "Go west to Half Landing" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.5.north" "Go north to Weight Stair" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.5.south" "Go south to Key Shelf" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.5.east" "Go east to Practice Face" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-KEY-SHELF>
        <CHOICE "bt.annex.4.6.inspect" "Examine the instruction cog" "examine instruction cog" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.4.6.try" "Look under the instruction cog" "look under instruction cog" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.4.6.west" "Go west to Weigh Beam" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.6.north" "Go north to Slow Seat" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.6.south" "Go south to Minute Frame" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.6.east" "Go east to Day Drum" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-PRACTICE-FACE>
        <CHOICE "bt.annex.4.7.inspect" "Examine the practice hand" "examine practice hand" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.4.7.try" "Turn the practice hand" "turn practice hand" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.4.7.west" "Go west to Slow Seat" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.7.south" "Go south to Day Drum" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-MINUTE-FRAME>
        <CHOICE "bt.annex.4.8.inspect" "Examine the pause lever" "examine pause lever" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.4.8.try" "Pull the pause lever" "pull pause lever" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.4.8.north" "Go north to Key Shelf" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.8.east" "Go east to Wind Room" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-DAY-DRUM>
        <CHOICE "bt.annex.4.9.inspect" "Examine the wooden drum" "examine wooden drum" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.4.9.try" "Knock on the wooden drum" "knock on wooden drum" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.4.9.west" "Go west to Key Shelf" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.9.north" "Go north to Practice Face" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.9.south" "Go south to Wind Room" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,BT-WITNESS-DONE <CHOICE "bt.annex.4.9.down" "Go down to Seal Landing" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,BT-WIND-ROOM>
        <CHOICE "bt.annex.4.10.inspect" "Examine the return spring" "examine return spring" ,CHOICE-INVESTIGATE 76>
        <COND (<AND ,BT-CLOCK-RETURN <NOT ,BT-CLOCK-DONE>> <CHOICE "bt.annex.4.10.clock-done" "Wind return spring" "wind return spring" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.4.10.west" "Go west to Minute Frame" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.10.north" "Go north to Day Drum" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.4.10.east" "Go east to Open Dials" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-OPEN-DIALS>
        <CHOICE "bt.annex.4.11.inspect" "Examine the double dial" "examine double dial" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.4.11.try" "Read the double dial" "read double dial" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.4.11.west" "Go west to Wind Room" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-SCRAP-STEPS>
        <CHOICE "bt.annex.5.1.inspect" "Examine the scrap bucket" "examine scrap bucket" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.5.1.try" "Search the scrap bucket" "search scrap bucket" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.5.1.east" "Go east to Rag Table" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.1.north" "Go north to Folding Room" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-RAG-TABLE>
        <COND (<OR <HELD? ,BT-LINEN-RIBBON> <IN? ,BT-LINEN-RIBBON ,HERE>> <CHOICE "bt.annex.5.2.inspect" "Examine the linen ribbon" "examine linen ribbon" ,CHOICE-INVESTIGATE 76> <CHOICE "bt.annex.5.2.try" "Rub the linen ribbon" "rub linen ribbon" ,CHOICE-INTERACT 73> <COND (<IN? ,BT-LINEN-RIBBON ,HERE> <CHOICE "bt.annex.5.2.take" "Carry the linen ribbon" "take linen ribbon" ,CHOICE-PROGRESS 96>)>)>
        <CHOICE "bt.annex.5.2.west" "Go west to Scrap Steps" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.2.east" "Go east to Thread Arch" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.2.south" "Go south to Menders' Seat" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-THREAD-ARCH>
        <CHOICE "bt.annex.5.3.inspect" "Examine the thread guide" "examine thread guide" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.5.3.try" "Pull the thread guide" "pull thread guide" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.5.3.west" "Go west to Rag Table" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.3.south" "Go south to Paste Corner" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-PASTE-CORNER>
        <CHOICE "bt.annex.5.4.inspect" "Examine the paste stone" "examine paste stone" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.5.4.try" "Smell the paste stone" "smell paste stone" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.5.4.north" "Go north to Thread Arch" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.4.east" "Go east to Narrow Press" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.4.south" "Go south to Map Darn" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-NARROW-PRESS>
        <CHOICE "bt.annex.5.5.inspect" "Examine the repair press" "examine repair press" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.5.5.try" "Raise the repair press" "raise repair press" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.5.5.west" "Go west to Paste Corner" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.5.south" "Go south to Darning Bay" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-DARNING-BAY>
        <CHOICE "bt.annex.5.6.inspect" "Examine the mending comb" "examine mending comb" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.5.6.try" "Touch the mending comb" "touch mending comb" ,CHOICE-INTERACT 73>
        <COND (<AND <HELD? ,BT-LINEN-RIBBON> <NOT ,BT-MEND-CLOTH>> <CHOICE "bt.annex.5.6.mend-cloth" "Put linen ribbon on mending comb" "put linen ribbon on mending comb" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.5.6.north" "Go north to Narrow Press" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.6.west" "Go west to Map Darn" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-MAP-DARN>
        <CHOICE "bt.annex.5.7.inspect" "Examine the street sampler" "examine street sampler" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.5.7.try" "Read the street sampler" "read street sampler" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.5.7.east" "Go east to Darning Bay" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.7.north" "Go north to Paste Corner" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.7.west" "Go west to Yarn Turn" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-YARN-TURN>
        <CHOICE "bt.annex.5.8.inspect" "Examine the loose bobbin" "examine loose bobbin" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.5.8.try" "Knock on the loose bobbin" "knock on loose bobbin" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.5.8.east" "Go east to Map Darn" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.8.north" "Go north to Menders' Seat" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.8.west" "Go west to Cabinet Ledge" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-MENDERS-SEAT>
        <CHOICE "bt.annex.5.9.inspect" "Examine the two-hand cushion" "examine two-hand cushion" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.5.9.try" "Pat the two-hand cushion" "pat two-hand cushion" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.5.9.south" "Go south to Yarn Turn" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.9.west" "Go west to Last Seam" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.9.north" "Go north to Rag Table" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-LAST-SEAM>
        <CHOICE "bt.annex.5.10.inspect" "Examine the empty binding" "examine empty binding" ,CHOICE-INVESTIGATE 76>
        <COND (<AND ,BT-MEND-CLOTH <NOT ,BT-MEND-DONE>> <CHOICE "bt.annex.5.10.mend-done" "Open empty binding" "open empty binding" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.5.10.east" "Go east to Menders' Seat" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.10.south" "Go south to Cabinet Ledge" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-CABINET-LEDGE>
        <CHOICE "bt.annex.5.11.inspect" "Examine the repair tally" "examine repair tally" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.5.11.try" "Read the repair tally" "read repair tally" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.5.11.north" "Go north to Last Seam" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.5.11.east" "Go east to Yarn Turn" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <COND (,BT-MEND-DONE <CHOICE "bt.annex.5.11.up" "Go up to Last Ledge" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>)
       (<EQUAL? ,HERE ,BT-MOON-TURN>
        <CHOICE "bt.annex.6.1.inspect" "Examine the moon hook" "examine moon hook" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.6.1.try" "Touch the moon hook" "touch moon hook" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.6.1.south" "Go south to Roof Shelter" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.1.west" "Go west to Reading Terrace" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-ROOF-SHELTER>
        <CHOICE "bt.annex.6.2.inspect" "Examine the lamp hood" "examine lamp hood" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.6.2.try" "Open the lamp hood" "open lamp hood" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.6.2.north" "Go north to Moon Turn" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.2.east" "Go east to High Vent" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.2.south" "Go south to Parapet Corner" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-HIGH-VENT>
        <CHOICE "bt.annex.6.3.inspect" "Examine the sash weight" "examine sash weight" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.6.3.try" "Listen to the sash weight" "listen to sash weight" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.6.3.west" "Go west to Roof Shelter" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.3.east" "Go east to Dusk Watch" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-DUSK-WATCH>
        <CHOICE "bt.annex.6.4.inspect" "Examine the watchman's pad" "examine watchman's pad" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.6.4.try" "Read the watchman's pad" "read watchman's pad" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.6.4.west" "Go west to High Vent" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.4.south" "Go south to Bell Walk" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-BELL-WALK>
        <CHOICE "bt.annex.6.5.inspect" "Examine the louver bell" "examine louver bell" ,CHOICE-INVESTIGATE 76>
        <COND (<AND T <NOT ,BT-ROOF-HEARD>> <CHOICE "bt.annex.6.5.roof-heard" "Knock on louver bell" "knock on louver bell" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.6.5.north" "Go north to Dusk Watch" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.5.west" "Go west to Guard Cot" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.5.south" "Go south to Story Wall" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-GUARD-COT>
        <CHOICE "bt.annex.6.6.inspect" "Examine the bell guard" "examine bell guard" ,CHOICE-INVESTIGATE 76>
        <COND (<AND ,BT-ROOF-HEARD <NOT ,BT-ROOF-GUARD>> <CHOICE "bt.annex.6.6.roof-guard" "Lower bell guard" "lower bell guard" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.6.6.east" "Go east to Bell Walk" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.6.west" "Go west to Parapet Corner" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-PARAPET-CORNER>
        <CHOICE "bt.annex.6.7.inspect" "Examine the night rail" "examine night rail" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.6.7.try" "Rub the night rail" "rub night rail" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.6.7.east" "Go east to Guard Cot" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.7.north" "Go north to Roof Shelter" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.7.south" "Go south to Whole-Sky Court" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-WHOLE-SKY-COURT>
        <CHOICE "bt.annex.6.8.inspect" "Examine the sky shutter" "examine sky shutter" ,CHOICE-INVESTIGATE 76>
        <COND (<AND <AND ,BT-ROOF-HEARD ,BT-ROOF-GUARD> <NOT ,BT-ROOF-DONE>> <CHOICE "bt.annex.6.8.roof-done" "Open sky shutter" "open sky shutter" ,CHOICE-PROGRESS 94>)>
        <CHOICE "bt.annex.6.8.north" "Go north to Parapet Corner" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.8.east" "Go east to Star Shelf" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-STAR-SHELF>
        <CHOICE "bt.annex.6.9.inspect" "Examine the clear slate" "examine clear slate" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.6.9.try" "Rub the clear slate" "rub clear slate" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.6.9.west" "Go west to Whole-Sky Court" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.9.east" "Go east to Story Wall" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BT-STORY-WALL>
        <CHOICE "bt.annex.6.10.inspect" "Examine the wall mirror" "examine wall mirror" ,CHOICE-INVESTIGATE 76>
        <CHOICE "bt.annex.6.10.try" "Turn the wall mirror" "turn wall mirror" ,CHOICE-INTERACT 73>
        <CHOICE "bt.annex.6.10.west" "Go west to Star Shelf" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.10.north" "Go north to Bell Walk" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bt.annex.6.10.south" "Go south to Last Ledge" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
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

;"Two moons mean wait for the other reader, not hurry.
  The moving page and the reply have physical addresses; no scene menu."
<GLOBAL BT-MIRROR-DOWN <>>
<GLOBAL BT-LOW-WINDOW-PHASE 0>
<GLOBAL BT-WINDOW-ANSWERED <>>

<ROUTINE BT-DOWN-LIGHT? ()
 <AND ,BT-MIRROR-DOWN <FSET? ,BT-SKY-SHUTTER ,OPENBIT>
      <FSET? ,BT-LOW-BLIND ,OPENBIT>>>

<ROUTINE BT-SHARED-SIGNAL? ()
 <AND <BT-DOWN-LIGHT?> <IN? ,BT-WAIT-MASK ,BT-MASK-SLOT>>>

<ROUTINE BT-WINDOW-WITHIN-EARSHOT? ()
 <EQUAL? ,HERE ,BT-LOAN-WINDOW ,BT-BOOK-BRIDGE ,BT-PAPER-CUT>>

<ROUTINE BT-UPDATE-WINDOW ()
 <COND (,BT-WINDOW-ANSWERED <RFALSE>)
       (<BT-SHARED-SIGNAL?>
        <COND (<EQUAL? ,BT-LOW-WINDOW-PHASE 0>
               <SETG BT-LOW-WINDOW-PHASE 1>
               <ENABLE <QUEUE I-BT-LOW-WINDOW 3>>)>)
       (<NOT <EQUAL? ,BT-LOW-WINDOW-PHASE 0>>
        <SETG BT-LOW-WINDOW-PHASE 0>
        <DISABLE <INT I-BT-LOW-WINDOW>>)>
 <RFALSE>>

<ROUTINE I-BT-LOW-WINDOW ()
 <COND (<NOT <BT-SHARED-SIGNAL?>> <BT-UPDATE-WINDOW> <RFALSE>)
       (<EQUAL? ,BT-LOW-WINDOW-PHASE 1>
        <SETG BT-LOW-WINDOW-PHASE 2>
        <QUEUE I-BT-LOW-WINDOW 3>
        <COND (<BT-WINDOW-WITHIN-EARSHOT?>
               <TELL CR "A page rasps across the alley. “Two more lines,” someone says. Farther back in the house, a grown-up stops winding a clock." CR>
               <RTRUE>)>)
       (<EQUAL? ,BT-LOW-WINDOW-PHASE 2>
        <SETG BT-LOW-WINDOW-PHASE 0> <SETG BT-WINDOW-ANSWERED T>
        <FCLEAR ,BT-LOW-REPLY ,INVISIBLE>
        <DISABLE <INT I-BT-LOW-WINDOW>>
        <COND (<BT-WINDOW-WITHIN-EARSHOT?>
               <TELL CR "Two little shapes blink from the far pane. A reply skims down the wire into the return basket." CR>
               <RTRUE>)>)>
 <RFALSE>>

<ROUTINE BT-LOAN-WINDOW-F (CONTEXT)
 <COND (<EQUAL? .CONTEXT ,M-LOOK>
        <TELL "A low pane looks straight into another room, across an alley no wider than a bed. The green blind is ">
        <COND (<FSET? ,BT-LOW-BLIND ,OPENBIT> <TELL "open.">)
              (T <TELL "down.">)>
        <TELL " A window slot takes something flat.">
        <COND (<BT-SHARED-SIGNAL?> <TELL " Two pale moons reach across the alley.">)
              (<BT-DOWN-LIGHT?> <TELL " A blank rectangle of light reaches the far sill.">)>
        <TELL " West is Paper-Cut Landing; south is the Little Book Bridge." CR>
        <RTRUE>)>>

<ROUTINE BT-LOW-PANE-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
        <COND (<NOT <FSET? ,BT-LOW-BLIND ,OPENBIT>>
               <TELL "The green blind hides the room across the alley." CR>)
              (<BT-SHARED-SIGNAL?>
               <TELL "Two white crescents lie on the opposite pane. Between them you can see the edge of a page." CR>)
              (<BT-DOWN-LIGHT?>
               <TELL "A plain rectangle of light reaches the far sill. The slot could give it a shape." CR>)
              (T <TELL "The opposite sill is too dark to see clearly. The roof above it is still pale." CR>)>
        <RTRUE>)>>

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
        <TELL "The two holes are cut where someone drew around the same thumbnail twice. It is just wide enough for the low window slot." CR>)
       (<AND <VERB? TAKE> <IN? ,BT-WAIT-MASK ,BT-MASK-SLOT>>
        <COND (<ITAKE>
               <TELL "You slide the card back into your hand. Whatever reaches the far sill now will be only light." CR>
               <BT-UPDATE-WINDOW>)>
        <RTRUE>)>>

<ROUTINE BT-LOW-BLIND-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "One lace repair was tied from your side. One was tied from the side a person can only reach by opening it." CR>)
       (<VERB? OPEN RAISE>
        <COND (<FSET? ,BT-LOW-BLIND ,OPENBIT> <TELL "The blind is already held open by its little lead knot." CR>)
              (T <FSET ,BT-LOW-BLIND ,OPENBIT>
                 <TELL "You lift the blind.">
                 <COND (<BT-SHARED-SIGNAL?> <TELL " Two small moons slide up the opposite pane.">)
                       (<BT-DOWN-LIGHT?> <TELL " Every line of the far sill shows in the light.">)
                       (T <TELL " Nobody has sent light down from the roof yet.">)>
                 <CRLF> <BT-UPDATE-WINDOW> <RTRUE>)>)
       (<VERB? CLOSE LOWER>
        <COND (<FSET? ,BT-LOW-BLIND ,OPENBIT>
               <FCLEAR ,BT-LOW-BLIND ,OPENBIT>
               <TELL "You drop the blind gently. Its seam cuts the light before it reaches the alley." CR>
               <BT-UPDATE-WINDOW> <RTRUE>)
              (T <TELL "The blind is already down." CR>)>)>>

<ROUTINE BT-MASK-SLOT-F ()
 <COND (<AND <EQUAL? ,PRSI ,BT-MASK-SLOT> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,BT-WAIT-MASK>>
               <TELL "A stiff card with a hole can send light through this slot. " CTHE ,PRSO " would only stop it." CR>)
              (<NOT <HELD? ,PRSO>> <TELL "Take the stencil in hand before fitting it to the slot." CR>)
              (T <MOVE ,PRSO ,BT-MASK-SLOT>
                 <TELL "You slip the stencil between the grooves.">
                 <COND (<BT-SHARED-SIGNAL?> <TELL " Two shapes like the ends of white fingernails appear on the far pane.">)
                       (T <TELL " Without light it is just an ordinary piece of card.">)>
                 <CRLF> <BT-UPDATE-WINDOW> <RTRUE>)>)
       (<EQUAL? ,PRSI ,BT-MASK-SLOT> <RFALSE>)
       (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (<IN? ,BT-WAIT-MASK ,BT-MASK-SLOT>
               <TELL "Only the top edge of the two-moon stencil sticks out. You can still lift it by a corner." CR>)
              (T <TELL "Two parallel grooves hold a stencil straight, so its holes throw shapes on the opposite pane instead of the floor." CR>)>)
       (<VERB? OPEN CLOSE> <TELL "The slot has no lid. It holds the card, not the light." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "Spilled ink stains the stone underneath. The people who used to write signals there probably went downstairs with very black knees." CR>)>>

<ROUTINE BT-RETURN-BASKET-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <TELL "A shallow basket rides the wire.">
        <COND (<AND ,BT-WINDOW-ANSWERED <IN? ,BT-LOW-REPLY ,BT-RETURN-BASKET>>
               <TELL " The little reply slip has caught in its wicker.">)
              (,BT-WINDOW-ANSWERED <TELL " A fresh pencil mark follows the most recent fold in its lining.">)
              (T <TELL " The lining is folded up at one corner, but there is no reply.">)>
        <CRLF>)
       (<VERB? OPEN CLOSE> <TELL "The shallow basket has no lid. You can feel the fold in its lining." CR>)
       (<VERB? KNOCK LISTEN>
        <TELL "The wire gives a low note. Somebody has tied wool below the hook so the note won't carry into a house with its lights off." CR>)>>

<ROUTINE BT-LOW-REPLY-F ()
 <COND (<VERB? READ EXAMINE>
        <TELL "The two written lines don't stay between the rules: “Finished the page. Thank you for keeping it there.” Then underneath, in a much smaller hand: “Can we do the next one tomorrow?”" CR>)
       (<VERB? RUB>
        <TELL "The paper is warm on only one side. Someone was still holding it when the basket began to move." CR>)>>

<ROUTINE BT-FITTING-SLATE-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "In chalk: AN AFTERNOON FOR EDDA. Under the chalk the same hand has scratched: OR LONG ENOUGH TO WALK HIM HOME. A little arrow below both points east to the fitting bench." CR>)
       (<VERB? RUB>
        <TELL "You rub a little chalk away. The shorter request is cut too deep to come off on your sleeve." CR>)>>

<ROUTINE BT-LAST-FITTING-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "The short end of the fitting bench is rubbed smooth.">
        <COND (<NOT <IN? ,BT-WAITING-CUSHION ,BT-FIT-FOOT>>
               <TELL " The bench rocks.">)>
        <COND (<IN? ,BT-EDDA ,HERE>
               <TELL " Edda bends over a red boot.">)
              (T <TELL " Red thread catches on the bench.">)>
        <COND (<IN? ,BT-WAITING-CUSHION ,BT-FIT-FOOT>
               <TELL " A cushion is wedged under the short leg.">)>
        <TELL " The step is west, the awl turn east, and the quiet end south." CR>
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
        <MOVE ,BT-RED-BOOT ,BT-EDDA>
        <MOVE ,BT-EDDA ,BT-AWL-TURN>
        <TELL "Edda slides the boot to the work end and pulls two quick stitches through where the glue was meant to go. “That'll hold as far as his door.” She tries the sole once. “I was going to borrow the afternoon. What I wanted was to walk home with him while it was still light.” She takes the boot with her round the awl stand to the east." CR>)>
 <RTRUE>>

<ROUTINE BT-EDDA-F ()
 <COND (<VERB? EXAMINE TELL>
        <COND (<IN? ,BT-EDDA ,BT-AWL-TURN>
               <TELL "Edda folds the boot against her coat as if to see how much space it will take on the walk. “If he wants it to look prettier, he can come back while he's got two shoes on.”" CR>)
              (<AND <VERB? TELL> <EQUAL? ,PRSI ,LEAF>>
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

<ROUTINE BT-FIT-GLUE-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
        <TELL "A strand of glue hangs from the spoon and does not fall. It could dry there by evening; a stitch wouldn't need to." CR>)
       (<VERB? SMELL>
        <TELL "It smells of the little paper boat you made forgetting you had glued it to the table." CR>)
       (<VERB? TAKE>
        <TELL "The pot fits its saucer so closely you would have to carry both with both hands. If Edda wants glue, it's safer here." CR>)>>

<ROUTINE BT-FIT-FELT-F ()
 <COND (<VERB? EXAMINE>
        <TELL "A line of pale lint across the felt is exactly shoulder-high on someone waiting without wanting to knock." CR>)
       (<VERB? RUB>
        <TELL "It catches the dry skin on the back of your hand. It's soft only if you handle it softly." CR>)
       (<VERB? LISTEN>
        <COND (<IN? ,BT-EDDA ,BT-LAST-FITTING>
               <TELL "You hear Edda push against the bench, and then the bench push back." CR>)
              (T <TELL "It is quiet enough to hear your own sleeve pull away from the felt. The bench has stopped talking back." CR>)>)>>

<ROUTINE BT-FIT-BRUSH-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The bristles bend away from the bakery. Customers stop here to clean their boots before walking inside." CR>)
       (<VERB? RUB KICK>
        <TELL "Some old flour comes away first, then a line of honest brown dirt. Two trades share the same brush." CR>)>>

<ROUTINE BT-AWL-TURN-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Three little holes give the awl a place to stand, point down. The smallest hole is worn deepest.">
        <COND (<IN? ,BT-EDDA ,HERE> <TELL " Edda waits by the opening with the red boot in her hand, watching for its owner rather than the clock.">)>
        <TELL " The last fitting is west, the brush rail south, and the warm ember shelf east." CR>
        <RTRUE>)>>

<ROUTINE BT-FIT-AWL-STAND-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "The large holes are for large work. The little one is where an awl can be put down quickly without worrying who'll step on it." CR>)
       (<VERB? TAKE>
        <TELL "The stand is nailed down so the smallest awl can't pull it over." CR>)>>

;"The short leg and the cushion already define this action. WEDGE is
  another natural spelling of placing one thing underneath another."
<SYNTAX WEDGE OBJECT (HELD CARRIED HAVE) UNDER OBJECT = V-PUT-UNDER>
