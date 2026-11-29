<SYNTAX TURN OBJECT = V-SPIN>
<SYNTAX WALK ACROSS OBJECT = V-CROSS>
<SYNTAX PULL OBJECT FROM OBJECT = V-TAKE PRE-TAKE>
;"Words a child reaches for: the tile shows the wick fitted and dipped."
<SYNTAX FIT OBJECT (HELD HAVE) IN OBJECT = V-PUT PRE-PUT>
<SYNTAX FIT OBJECT (HELD HAVE) ON OBJECT = V-PUT PRE-PUT>
<SYNTAX HANG OBJECT (HELD HAVE) IN OBJECT = V-PUT PRE-PUT>
<SYNTAX HANG OBJECT (HELD HAVE) ON OBJECT = V-PUT PRE-PUT>
<SYNTAX DIP OBJECT (HELD HAVE) IN OBJECT = V-PUT PRE-PUT>
<SYNTAX DIP OBJECT = V-SOAK>
<SYNONYM DIP SOAK DUNK>
<SYNTAX ATTACK OBJECT = V-ATTACK>
<SYNTAX HINT = V-BOOK-HINT>
<SYNTAX CALL TO OBJECT = V-CALL-ACROSS>
<SYNTAX YELL TO OBJECT = V-CALL-ACROSS>

<ROUTINE V-CALL-ACROSS ()
 <COND (<EQUAL? ,PRSO ,HOLLOW> <TELL "You cup your hands and call. The fog gives your voice back, a little smaller. The neighbors do not answer." CR>)
       (T <TELL "Your voice carries as far as the nearest stone, then disappears into the fog." CR>)>>
<SYNONYM HINT HINTS HELP>
<ROUTINE V-VERSION ()
 <TELL "The Bell That Grew Leaves|Studio Null, 2026|Release " N ,RELEASEID CR>>

<ROUTINE V-SOAK ()
 <COND (<NOT <EQUAL? ,PRSO ,WICK>> <TELL "There's no need to get that wet." CR>)
       (<NOT <HELD? ,WICK>> <TELL "You'd need to be holding the wick first." CR>)
       (<EQUAL? ,HERE ,SPRING> <PERFORM ,V?PUT ,WICK ,TROUGH> <RTRUE>)
       (T <TELL "There's no water here. The spring walk is the place for soaking things." CR>)>>

<ROUTINE V-BOOK-HINT ()
 <COND (<NOT ,PATTERN-KNOWN> <TELL "The painted signal tile in the reed store shows what to do. Go and look at it." CR>)
       (<AND <NOT ,WET-WICK> <IN? ,WICK ,BELL>> <TELL "The wick in the bell is still dry. Pull it out and give it a drink at the spring first." CR>)
       (<AND <NOT ,WET-WICK> <NOT <HELD? ,WICK>>> <TELL "Pick up the reed wick. It's the first picture on the tile." CR>)
       (<AND <NOT ,WET-WICK> <NOT ,FLOWING>> <TELL "On the spring walk, look at where the brass spout points." CR>)
       (<NOT ,WET-WICK> <TELL "Put the wick in the soaking bowl while the water runs into it." CR>)
       (<NOT <FSET? ,SHUTTER ,OPENBIT>> <TELL "The leaves will need a way out to the hollow. Open the frost shutter on the shutter landing." CR>)
       (<NOT <IN? ,WICK ,BELL>> <TELL "Put the wet wick in " THE ,BELL ,PERIOD>)
       (T <TELL "Everything is ready. Ring " THE ,BELL ,PERIOD>)>>

<ROUTINE GO ()
 <V-VERSION> <CRLF>
 <SETG COMPACT-ROOM-LISTS T>
 <SETG HERE ,COURT> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <TELL "Three soft taps come up through the fog: tap, tap, tap. That is the village across the hollow, asking whether your village is still there. Your old bell is made of wood, too brittle to strike, and for the first time the grown-ups have left it to you to answer. You have come up to the Bell Court to find a way." CR CR>
 <TELL D ,HERE CR>
 <V-LOOK> <MAIN-LOOP> <AGAIN>>

<ROUTINE COURT-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "You are in the Bell Court, a small cobbled yard at the top of the village. Fog beads on the low wall. One cobble rocks under your shoe with a tiny clack. In the middle hangs the old root bell, carved from wood and low enough to touch, with pale roots growing down around its rim.">
        <COND (<IN? ,WICK ,BELL> <TELL " A reed wick hangs from a hole in one of the roots.">)>
        <COND (,LEAF-GROWN <TELL " One pale leaf still clings to the rim.">)>
        <COND (<FSET? ,SHUTTER ,OPENBIT> <TELL " A cool draft drifts down from the north and stirs the roots.">)>
        <TELL " The reed store is through a low doorway to the east, and the spring walk lies uphill to the north." CR>
        <TELL "A hint of warm ash drifts up from the lower gate. Go down for the lamps along the safe side of the bridge. Pale leaf backs catch the light up on the roof gardens. You can climb up to them." CR>)>>
<ROUTINE STORE-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "This is the Reed Store, a narrow wooden shed that smells like a field in August. Tied bundles of reeds lean in the corners, and a painted signal tile hangs on the wall above a plain shelf.">
        <TELL " The original path runs back west to the bell court." CR>
        <TELL "The boards underfoot smell of river water. You can go down to the damp store foot. The fresh reeds click together overhead in the draft. You can climb up to the shelf hatch." CR>)>>
<ROUTINE SPRING-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "You are on the Spring Walk, a mossy ledge where a cold spring bubbles out of the hillside. A brass turning spout pokes out of the rock beside a shallow stone soaking bowl.">
        <COND (,FLOWING <TELL " Water pours into the bowl, and the bowl holds a shaking picture of the sky.">)
              (T <TELL " The bowl is dry, though you can hear water running away somewhere nearby.">)>
        <TELL " The bell court is back down the hill to the south, and stone steps lead east to the shutter landing." CR>
        <TELL "Some of the spring water comes from higher up. You can follow its sound up toward the warming hut." CR>)>>
<ROUTINE LANDING-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "This is the Shutter Landing, a little stone platform at the edge of the village. Here the wall ends and the white sky seems to start below your feet.">
        <COND (<FSET? ,SHUTTER ,OPENBIT>
               <TELL " The square frost shutter in the wall stands open, and strands of fog drift in and come apart around you. Somewhere out there, across the hollow, is the other village.">)
              (T <TELL " A closed frost shutter, square and wooden, covers the wall that faces the hollow. Frost glitters at its corners, and everything is very quiet.">)>
        <TELL " The stone steps lead back west to the spring walk." CR>
        <TELL "The fog goes thinner above you. You can climb up to the ridge to find out what carries all the way across." CR>)>>

<ROUTINE BELL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The bell is carved from one piece of old wood, not metal, so hitting it hard would only crack it. Pale roots grow down around its rim, dry and thin. One of them has a small round hole in it, just the right size for a wick.">
        <COND (<IN? ,WICK ,BELL> <TELL " The reed wick sits snugly in the hole.">)
              (<HELD? ,WICK> <TELL " The reed wick you are carrying would fit.">)>
        <COND (,LEAF-GROWN <TELL " A tiny pale leaf droops from the rim, still leaning toward the hollow.">)>
        <CRLF>)
       (<VERB? LISTEN>
        <COND (,LEAF-GROWN <TELL "A little leaf brushes the wood. It lifts toward the shutter, then comes to rest with its white side hidden. The bell isn't waiting for a louder noise." CR>)
              (<AND ,WET-WICK <IN? ,WICK ,BELL>> <TELL "You hear water climbing up through the wood, a sound smaller than rain." CR>)
              (T <TELL "With your ear to the wood you hear your own heartbeat, then three very distant taps from across the hollow." CR>)>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,BELL> <EQUAL? ,PRSO ,WICK>>
        <MOVE ,WICK ,BELL> <FSET ,WICK ,NDESCBIT>
        <TELL "You push the reed wick into the hole, and the root takes hold of it. There's enough left showing to pull it free again." CR>)
       (<VERB? RING>
        <COND (<NOT <IN? ,WICK ,BELL>> <TELL "Tuk. The wooden bell gives one dull knock that doesn't even reach the wall, and a pale root curls away like a dry finger. Ringing harder won't help. This bell will have to speak some other way." CR>)
              (<NOT ,WET-WICK> <TELL "The dry reed wick rattles in its hole. The wood is thirsty, not loose, and a dry wick has nothing to give it." CR>)
              (<AND <NOT <FSET? ,SHUTTER ,OPENBIT>> ,LEAF-GROWN>
               <TELL "The little leaf lifts, then slumps back against the rim. It needs a draft that reaches the hollow, not another ring." CR>)
              (<NOT <FSET? ,SHUTTER ,OPENBIT>>
               <SETG LEAF-GROWN T>
               <TELL "Water climbs up the wet wick into the wood, and with a soft rustle a tiny pale leaf unfolds on the rim. It leans away toward the hollow, then stops and droops. Something square is holding the fog in, and the leaf has nowhere to go." CR>)
              (T <TELL "The bell makes no sound at all. ">
                 <COND (,LEAF-GROWN <TELL "The drooping leaf lifts into the draft. Two more uncurl beside it.">)
                       (T <TELL "Water climbs the wet wick and three small leaves uncurl from the rim.">)>
                 <TELL " All three let go and sail through the shutter. The first turns its white side up, then the second, then the third. You wait until your fingers go cold. Then, in the far fog, three white leaves turn over in answer. Someone has been standing out in the cold with you this whole time." CR CR>
                 <BL-ROUNDS-EPILOGUE>
                 <COND (,BL-TAP-HEARD <TELL "You think of the laugh the bowl caught and how quickly it went quiet again. You wave instead of calling." CR CR>)>
                 <TELL "THE END -- THREE LEAVES FOR YES" CR>
                 <FINISH> <RTRUE>)>)
       (<VERB? RUB>
        <TELL "The wood is smooth and cool, and the roots feel as dry as old bread crusts. One root curls gently toward your fingers, as if it is thirsty." CR>)
       (<VERB? BRUSH>
        <TELL "You brush a little grey dust from the rim. Under it is the warm brown of a chestnut." CR>)
       (<VERB? SMELL>
        <TELL "It smells like a forest floor after a long dry week: sawdust, bark and old leaves." CR>)
       (<VERB? KNOCK>
        <TELL "You knock softly. Tok. The sound is small and flat, and it dies before it reaches the wall. Nobody across the hollow could hear that." CR>)
       (<VERB? MOVE PUSH>
        <TELL "You give the bell a gentle push. It swings a little on its beam and creaks, and a few flakes of dry bark drift down." CR>)
       (<VERB? LOOK-UNDER LOOK-INSIDE SEARCH>
        <TELL "You crouch and look up inside the bell. It is hollow and dark in there, and it smells of dust. Roots run all through the wood, like veins in a leaf.">
        <COND (<IN? ,WICK ,BELL> <TELL " The reed wick pokes out of its hole in the root.">)>
        <CRLF>)
       (<AND <VERB? TAKE> <EQUAL? ,PRSO ,BELL>>
        <TELL "The bell hangs from a thick beam and is far too big to carry. Besides, it belongs right here." CR>)
       (<VERB? KICK ATTACK STRIKE>
        <TELL "You would never hurt the village bell. It is so old and brittle that one hard blow would crack it, and it's the only voice the village has." CR>)>>
<ROUTINE WICK-F ()
 <COND (<AND <VERB? TAKE> <FSET? ,WICK ,NDESCBIT>> <FCLEAR ,WICK ,NDESCBIT> <RFALSE>)
       (<AND <VERB? MOVE> <IN? ,WICK ,BELL>>
        <MOVE ,WICK ,WINNER> <FCLEAR ,WICK ,NDESCBIT>
        <TELL "You pull the reed wick free of the root. It comes out easily." CR>)
       (<AND <VERB? MOVE> <HELD? ,WICK>>
        <TELL "You wave the wick about. It's as light as a feather." CR>)
       (<VERB? MOVE>
        <TELL "You nudge the wick with your toe, and it rolls a little way." CR>)
       (<VERB? EXAMINE>
        <COND (,WET-WICK <TELL "The reed is dark and heavy with spring water. If you squeeze it, a little runs over your thumb." CR>)
              (T <TELL "A short, hollow stem of reed, as light as a feather, cut to fit snugly into something small. When one end of a wick stands in water, the water creeps up inside it, even uphill." CR>)>)
       (<VERB? SMELL>
        <COND (,WET-WICK <TELL "It smells of cold spring water and green stems." CR>)
              (T <TELL "It smells like a summer riverbank, dry and sweet." CR>)>)
       (<VERB? WAVE>
        <COND (,WET-WICK <TELL "You wave a small hello. Two cold drops land on your nose, but the reed stays soaked." CR>)
              (T <TELL "You conduct three imaginary notes. The reed is an excellent baton and has no opinion of your singing." CR>)>)
       (<VERB? SHAKE>
        <COND (,WET-WICK <TELL "Drops fly off and patter on your shoes, but the reed stays dark and soaked right through." CR>)
              (T <TELL "It makes a faint dry rattle, like a straw with a seed inside." CR>)>)
       (<VERB? SQUEEZE>
        <COND (,WET-WICK <TELL "A trickle of cold water runs over your thumb. There's plenty more inside." CR>)
              (T <TELL "It crackles faintly. There isn't a drop of water in it." CR>)>)
       (<VERB? LOOK-INSIDE>
        <COND (,WET-WICK <TELL "Peering into the end, you see water shining inside the hollow stem." CR>)
              (T <TELL "You squint through the hollow stem like a tiny telescope. It's empty, and you can see daylight at the other end." CR>)>)>>
<ROUTINE TILE-F ()
 <COND (<VERB? EXAMINE READ>
        <SETG PATTERN-KNOWN T>
        <TELL "There are no words on the tile, only three painted pictures in a row, like a lesson for someone too young to read. First, a reed wick standing in a bowl of water. Second, the wick tucked into a hole in the bell's roots. Third, three white leaves floating out through an open shutter. Underneath, someone painted a fourth leaf, then thought better of it and crossed it out." CR>)
       (<VERB? RUB>
        <TELL "The paint is smooth and a little chipped. Many fingers have traced these pictures before yours." CR>
        <COND (,LEAF-GROWN
               <TELL "Your finger comes back to the crossed-out leaf. Its stem bends exactly as the little one on your bell did. Maybe whoever painted it watched one fold back, too." CR>)>)
       (<VERB? SMELL>
        <TELL "Old paint and dust, with a hint of linseed oil." CR>)
       (<VERB? LOOK-UNDER>
        <COND (<IN? ,WICK ,STORE> <TELL "On the shelf underneath lies a short reed wick, set there carefully, as if someone meant you to find it." CR>)
              (T <TELL "There's a clean, wick-shaped patch on the dusty shelf where the wick used to lie." CR>)>
        <TELL "A crooked leaf is scratched into the bottom edge of the tile. Your mother showed it to you before she went down to the bakehouse. “Mine folded back the first time,” she said. “I'll see to the bread. I won't stand in the doorway and count yours.”" CR>)
       (<VERB? MOVE SPIN>
        <TELL "The tile is fixed firmly to the wall. The painted pictures must be read from left to right, not turned like a wheel." CR>)
       (<VERB? KNOCK>
        <TELL "Tok, tok. Solid baked clay, fixed fast to the wall." CR>)
       (<VERB? TAKE>
        <TELL "The tile is fixed firmly to the wall. It's meant to stay here for the next person who needs it." CR>)>>
<ROUTINE BUNDLES-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "Dozens of long reeds, tied in bundles with string, waiting to be cut into wicks someday. They are long and bent and green at the ends. The one good wick has already been cut and laid on the shelf." CR>)
       (<VERB? TAKE MOVE PULL>
        <TELL "You pull out one long reed, look at it, and push it back. It's far too long and crooked to fit anything. The bundles rustle as if they're settling down again." CR>)
       (<VERB? SMELL>
        <TELL "They smell like a hayloft in summer." CR>)
       (<VERB? RUB LISTEN>
        <TELL "When you brush them, the reeds whisper against each other like people sharing a secret." CR>)>>
<ROUTINE SPOUT-F ()
 <COND (<VERB? EXAMINE>
        <SETG SPOUT-SEEN T>
        <COND (,FLOWING <TELL "The brass mouth of the spout is pointing into the soaking bowl. It turns on a pin." CR>)
              (T <TELL "The brass mouth points past the soaking bowl, so the spring water splashes away down a crack in the rocks. The spout sits on a pin; you could turn it to send the water into the bowl." CR>)>)
       (<VERB? SPIN>
        <SETG SPOUT-SEEN T>
        <COND (,FLOWING <SETG FLOWING <>> <TELL "You turn the spout away. The water splashes off into the rocks again, and the bowl drains through a hairline crack." CR>)
              (T <SETG FLOWING T> <TELL "You turn the spout with a squeak. Water gushes into the soaking bowl, and the bowl fills faster than the crack leaks." CR>)>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSO ,WICK> <EQUAL? ,PRSI ,SPOUT>>
        <TELL "The jet would snatch the wick from your fingers. Turn the spout toward the soaking bowl, where you can give the reed a proper drink." CR>)
       (<VERB? MOVE PUSH>
        <TELL "The spout wobbles on its pin. It's made for turning, not pushing." CR>)
       (<VERB? RUB>
        <TELL "The brass is icy cold and slick with spray. Your fingers come away tingling." CR>)
       (<VERB? LISTEN>
        <COND (,FLOWING <TELL "The water drums into the bowl with a happy, hollow sound." CR>)
              (T <TELL "The water gurgles out of the spout and chatters away into the rocks, past the bowl." CR>)>)
       (<VERB? SMELL>
        <TELL "Cold water and wet brass, like pennies in a puddle." CR>)
       (<VERB? TAKE>
        <TELL "The spout is set deep into the rock. It turns, but it won't come out." CR>)>>
<ROUTINE TROUGH-F ()
 <COND (<VERB? EXAMINE>
        <COND (,FLOWING <TELL "Clear water spills over the low edge of the bowl. It is just deep enough to soak something small, like a wick.">
               <COND (<HELD? ,WICK> <TELL " You hold the reed wick above the water.">)>
               <CRLF>)
              (T <TELL "The stone bowl is empty except for a hairline crack along the bottom. The turning spout is near enough to fill it, if it pointed this way." CR>)>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSO ,WICK> <EQUAL? ,PRSI ,TROUGH>>
        <COND (,FLOWING <SETG WET-WICK T> <TELL "You dip the reed wick in the water. It goes dark from one end to the other as it drinks. You lift it out before it can float away." CR>)
              (T <TELL "The bowl is empty. The reed wouldn't get any wetter here." CR>)>)
       (<VERB? RUB>
        <COND (,FLOWING <TELL "The water is so cold it makes your fingers ache. You pull your hand out quickly." CR>)
              (T <TELL "The stone is dry and rough. Your finger finds the thin crack running along the bottom." CR>)>)
       (<VERB? LOOK-INSIDE SEARCH>
        <COND (,FLOWING <TELL "Your own face wobbles in the water, with the white sky behind it." CR>)
              (T <TELL "Nothing in there but the hairline crack and a little dry moss." CR>)>)
       (<VERB? LISTEN>
        <COND (,FLOWING <TELL "Big drops go plop in the bowl. Smaller drops answer from the crack underneath." CR>)
              (T <TELL "The empty bowl is quiet. All the chatter is coming from the spout beside it." CR>)>)
       (<VERB? SMELL>
        <TELL "It smells of wet stone, like the air after rain." CR>)
       (<VERB? DRINK DRINK-FROM>
        <COND (,FLOWING <TELL "You cup your hands in the bowl and drink. The water is so cold it makes your teeth ache." CR>)
              (T <TELL "The bowl is dry. There's nothing in it to drink." CR>)>)
       (<AND <VERB? TAKE MOVE> <EQUAL? ,PRSO ,TROUGH>>
        <TELL "The bowl is carved right out of the rock. It isn't going anywhere." CR>)>>
<ROUTINE SHUTTER-F ()
 <COND (<VERB? EXAMINE>
        <COND (<FSET? ,SHUTTER ,OPENBIT> <TELL "Fog moves through the open square. Far out beyond it, the neighbors have lit a lamp." CR>)
              (T <TELL "The shutter keeps the frost out in winter. It's held shut by a wooden peg that you can lift from this side." CR>)>)
       (<OR <VERB? OPEN> <AND <VERB? RAISE MOVE> <NOT <FSET? ,SHUTTER ,OPENBIT>>>>
        <COND (<FSET? ,SHUTTER ,OPENBIT> <TELL "It's already open." CR>)
              (T <FSET ,SHUTTER ,OPENBIT> <TELL "You lift the peg and swing the shutter open. Fog comes in as quietly as a cat." CR>)>)
       (<VERB? SPIN>
        <TELL "The shutter swings on hinges. The little peg is what keeps it shut." CR>)
       (<VERB? CLOSE>
        <COND (<FSET? ,SHUTTER ,OPENBIT>
               <FCLEAR ,SHUTTER ,OPENBIT> <TELL "You swing it closed. The shutter fits snugly in its frame again." CR>)
              (T <TELL "It's already closed." CR>)>)
       (<VERB? RAISE>
        <TELL "The peg is already lifted, and the shutter stands open." CR>)
       (<VERB? KNOCK>
        <COND (<FSET? ,SHUTTER ,OPENBIT> <TELL "You knock on the edge of the open shutter. The sound gets lost in the fog." CR>)
              (T <TELL "Knock, knock. The wood is cold, and frost crackles at the corners. Nobody answers. It would be easier to talk with it open." CR>)>)
       (<VERB? LISTEN>
        <COND (<FSET? ,SHUTTER ,OPENBIT> <TELL "Far across the hollow the three soft taps come again. They're still waiting." CR>)
              (T <TELL "Through the boards you can just hear three soft taps, very far away." CR>)>)
       (<VERB? RUB>
        <TELL "The wood is cold enough to sting. Little ferns of frost grow along the boards." CR>)
       (<VERB? SMELL>
        <COND (<FSET? ,SHUTTER ,OPENBIT> <TELL "The fog smells faintly of chimney smoke from the other village." CR>)
              (T <TELL "Cold wood and frost, like the inside of a winter coat." CR>)>)
       (<VERB? PUSH MOVE>
        <COND (<FSET? ,SHUTTER ,OPENBIT> <TELL "The shutter swings a little on its hinges and stays open." CR>)
              (T <TELL "It won't budge while the wooden peg holds it. You'd have to lift the peg and open it properly." CR>)>)
       (<VERB? LOOK-INSIDE LOOK-BEHIND>
        <COND (<FSET? ,SHUTTER ,OPENBIT> <TELL "You look out through the open square. Fog fills the hollow like milk in a bowl, and far across it a small lamp glows where the other village must be." CR>)
              (T <TELL "The shutter is closed. You'd have to open it to see out." CR>)>)
       (<VERB? THROUGH CLIMB-ON CLIMB-UP>
        <TELL "The shutter is a window, not a door. Beyond it the hill drops straight down into the fog, so you stay safely on the landing." CR>)>>
<ROUTINE FOG-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The fog is thick and white, as soft as wool. It hides the whole hollow, so the other village can't see you and you can't see them." CR>)
       (<VERB? SMELL>
        <TELL "It smells of cold water and, very faintly, of somebody's chimney smoke." CR>)
       (<VERB? LISTEN>
        <COND (<AND <EQUAL? ,HERE ,LANDING> <NOT <FSET? ,SHUTTER ,OPENBIT>>> <TELL "The fog is quiet, but something taps far away on the other side of the boards." CR>)
              (T <TELL "You hear the little sounds the fog lets through: a drip, your breathing, then three far-off taps." CR>)>)
       (<VERB? TAKE RUB>
        <TELL "You close your hand around a wisp of fog. When you open it, there is only a cool damp spot on your palm." CR>)>>
<ROUTINE HOLLOW-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Below the village the hill drops away into a wide hollow, filled to the brim with fog. The other village is somewhere on the far side, close enough to hear but much too far to shout to.">
        <COND (<AND <EQUAL? ,HERE ,LANDING> <FSET? ,SHUTTER ,OPENBIT>> <TELL " Through the open shutter you can see a small lamp glowing over there.">)>
        <CRLF>)
       (<VERB? LISTEN>
        <TELL "From across the hollow come three soft taps: tap, tap, tap. They are still waiting for an answer." CR>)
       (<VERB? YELL>
        <TELL "You call out, but the fog swallows your voice before it gets anywhere." CR>)>>
<ROUTINE COURT-YARD-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Round grey cobbles, green with moss between them, and a low stone wall all around. The yard is just big enough for the whole village to stand in when the bell is rung, though today it's only you." CR>)
       (<VERB? LISTEN>
        <TELL "A drop ticks off the low wall. You wait for the next one and hear your own shoe squeak instead." CR>)
       (<VERB? RUB>
        <TELL "The moss is cold and springy, like a wet sponge." CR>)
       (<VERB? SMELL>
        <TELL "Wet stone and moss, the smell of a morning that hasn't warmed up yet." CR>)>>
<ROUTINE STORE-SHED-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,STORE-SHED>>
        <MOVE ,PRSO ,STORE>
        <TELL "You lay the " D ,PRSO " back on the shelf." CR>)
       (<VERB? EXAMINE>
        <COND (<IN? ,WICK ,STORE> <TELL "The shed is plain and tidy: wooden walls, a dusty floor, and a shelf under the tile where a short reed wick has been laid." CR>)
              (T <TELL "The shed is plain and tidy: wooden walls, a dusty floor, and an empty shelf under the tile." CR>)>)
       (<VERB? SMELL>
        <TELL "Dry grass and dust. It smells like summer has been stored in here for later." CR>)
       (<VERB? KNOCK>
        <TELL "The thin wooden wall goes bonk, and a little dust drifts down from the roof." CR>)>>
<ROUTINE SPRING-LEDGE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The ledge is a flat shelf of rock on the side of the hill, soft with moss. Stone steps are cut into the rock, worn hollow in the middle by many feet." CR>)
       (<VERB? RUB>
        <TELL "The moss is soft and soaking wet. Your fingers come away green." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "You lift a corner of moss. Underneath, a tiny beetle hurries away to find a drier home." CR>)>>
<ROUTINE WATER-F ()
 <COND (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,WATER> <EQUAL? ,PRSO ,WICK>>
        <COND (,FLOWING <PERFORM ,V?PUT ,WICK ,TROUGH> <RTRUE>)
              (T <TELL "The water splashes past too fast and runs off into the rocks. The wick would soak better standing in a bowl of still water." CR>)>)
       (<VERB? EXAMINE>
        <COND (,FLOWING <TELL "Clear, cold spring water pours from the spout into " THE ,TROUGH ,PERIOD>)
              (T <TELL "Clear, cold spring water bubbles out of the hillside and through the brass spout, then splashes away into the rocks, missing the soaking bowl altogether." CR>)>)
       (<VERB? DRINK DRINK-FROM>
        <TELL "You cup your hands and drink. The water is so cold it makes your teeth ache, and it tastes of stone." CR>)
       (<VERB? RUB>
        <TELL "Brr! The spring water is icy cold." CR>)
       (<VERB? LISTEN>
        <TELL "It chatters and gurgles, as if it has a lot to say." CR>)
       (<VERB? TAKE>
        <TELL "It runs straight through your fingers. A bowl would hold it better." CR>)>>
<ROUTINE PLATFORM-F ()
 <COND (<VERB? EXAMINE>
        <TELL "A little stone platform at the very edge of the village, with a low wall and the square frost shutter set into it. Beyond the wall the hill drops straight down into the fog." CR>)
       (<VERB? LOOK-UNDER>
        <TELL "You peer over the edge. Far below, the fog rolls slowly, like milk being stirred." CR>)
       (<VERB? RUB>
        <TELL "The stones are cold and furry with frost." CR>)>>
<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
 <COND (<AND <IN? ,WICK ,BELL> ,WET-WICK <FSET? ,SHUTTER ,OPENBIT>>
        <TELL "The bell has a clear path across the fog." CR>)
       (T <TELL "The neighboring village is listening patiently." CR>)>>

;"Optional field routes."

;"Adventure-specific optional routes. Each repair is monotone and cannot make the original route unwinnable."
<GLOBAL BL-WHITE-BOUNDARY-TABLET-DONE <>>
<GLOBAL BL-SQUARE-MASK-DONE <>>
<GLOBAL BL-TIN-LANTERN-HOOD-DONE <>>
<GLOBAL BL-THREE-WINDOW-COVER-DONE <>>

<ROUTINE BL-ROPE-HANDLE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-ROPE-HANDLE> <TELL "A child can open the gate without reaching the iron bolt. On the hill side, a knot makes the handle impossible to pull through." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,BL-ROPE-HANDLE>
        <TELL "You tighten the tiny knot. The hollow sounds a little closer when the gate opens." CR> <RTRUE>)>>

<ROUTINE BL-IRON-PEEL-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-IRON-PEEL> <TELL "Without the brick, the opening is big enough to let in enough fog to put the flame out." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,BL-IRON-PEEL>
        <TELL "The end lifts; one dull orange stripe comes back into the brick." CR> <RTRUE>)>>

<ROUTINE BL-WHITE-BOUNDARY-TABLET-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-WHITE-BOUNDARY-TABLET> <TELL "Light no higher than this tablet in fog. Anyone looking up sees only the fog; anyone looking down can count the flames." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,BL-WHITE-BOUNDARY-TABLET>
        <COND (,BL-WHITE-BOUNDARY-TABLET-DONE <TELL "It is already set. ">) (T <SETG BL-WHITE-BOUNDARY-TABLET-DONE T>)>
        <TELL "The lamp signs mark three locations along the safe side of the bridge. One, two, and three, not a fourth." CR> <RTRUE>)>>

<ROUTINE BL-LOW-LAMP-CUP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-LOW-LAMP-CUP> <TELL "The old soot shows that the lamp was set with its light facing the path. You can turn it without touching the flame." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-LOW-LAMP-CUP>
        <TELL "You turn its little clear side toward the wall. The soot inside looks like a paper mountain." CR> <RTRUE>)>>

<ROUTINE BL-TIN-LANTERN-HOOD-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-TIN-LANTERN-HOOD> <TELL "The watchman once shortened this slit to take the light off the bridge railing. A small second wing screws in underneath." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-TIN-LANTERN-HOOD>
        <COND (<NOT ,BL-SQUARE-MASK-DONE> <TELL "Find the square-shaded setting by examining and lifting the mask in the bridge alcove." CR> <RTRUE>)>
        <COND (,BL-TIN-LANTERN-HOOD-DONE <TELL "It is already set. ">) (T <SETG BL-TIN-LANTERN-HOOD-DONE T>)>
        <TELL "The narrow slit faces downhill without showing a glare above the retaining wall." CR> <RTRUE>)>>

<ROUTINE BL-WAX-SPAN-LINE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-WAX-SPAN-LINE> <TELL "The wax resists the damp on one side but not the other. Two knots send counting fingers toward the bridge." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-WAX-SPAN-LINE>
        <TELL "You take the weight off the middle until the line can fall back into its groove." CR> <RTRUE>)>>

<ROUTINE BL-SQUARE-MASK-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-SQUARE-MASK> <TELL "The shorter slit shows a footstep without showing a face. The instruction on the riser calls this the second light." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,BL-SQUARE-MASK>
        <COND (<NOT ,BL-WHITE-BOUNDARY-TABLET-DONE> <TELL "Read the boundary tablet before lifting the mask. The low marks explain which end narrows." CR> <RTRUE>)>
        <COND (,BL-SQUARE-MASK-DONE <TELL "It is already set. ">) (T <SETG BL-SQUARE-MASK-DONE T>)>
        <TELL "Behind the mask is a slit, narrow side down. You carry its shape in your mind back to the hood." CR> <RTRUE>)>>

<ROUTINE BL-BRASS-COLLAR-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-BRASS-COLLAR> <TELL "It fits under a lamp tube, where metal that is too thick sends heat into the stone." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-BRASS-COLLAR>
        <TELL "Your finger takes a crescent of grime off the collar. The rest is the same soft golden color." CR> <RTRUE>)>>

<ROUTINE BL-FELT-FOOTPAD-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-FELT-FOOTPAD> <TELL "A short seam stops the rain wicked in from the path from crossing the mat. A wet person can stay put here." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-FELT-FOOTPAD>
        <TELL "Your forefinger disappears into soft felt. Someone remembered the person who would wait." CR> <RTRUE>)>>

<ROUTINE BL-DARK-RATTLE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-DARK-RATTLE> <TELL "The smallest pebble is too light to make a sound until you hold the whole thing close to your ear." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,BL-DARK-RATTLE>
        <TELL "Three taps, the last half the size of the first. The rattle was made to sound only to one person at once." CR> <RTRUE>)>>

<ROUTINE BL-THREE-WINDOW-COVER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-THREE-WINDOW-COVER> <TELL "Lift when the narrow hood lets the bridge reflect the safe path. The three windows each show one of the low lights." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,BL-THREE-WINDOW-COVER>
        <COND (<NOT ,BL-TIN-LANTERN-HOOD-DONE> <TELL "Turn the lantern hood at the jeweler before opening the windows. Count from the boundary tablet, not from the top of the span." CR> <RTRUE>)>
        <COND (,BL-THREE-WINDOW-COVER-DONE <TELL "It is already set. ">) (T <SETG BL-THREE-WINDOW-COVER-DONE T>)>
        <TELL "Three light squares slide open at floor level. They keep the people crossing low and visible until their feet are back on stone." CR> <RTRUE>)>>
<GLOBAL BL-GREEN-TILE-DONE <>>
<GLOBAL BL-FOLDED-TEST-LEAF-DONE <>>
<GLOBAL BL-KNIT-LANDING-NET-DONE <>>
<GLOBAL BL-WOVEN-MARKER-DONE <>>

<ROUTINE BL-PLIANT-RIB-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-PLIANT-RIB> <TELL "The break points away from the wind. Someone wove one soft rib between two hard ones so the strongest piece would not have to hold alone." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,BL-PLIANT-RIB>
        <TELL "You tuck the loose end through the first gap. The whole trellis gives a small comfortable sigh." CR> <RTRUE>)>>

<ROUTINE BL-GREEN-TILE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-GREEN-TILE> <TELL "Leaf sides are marked Pale for Answer and Green for Wait. Hold each edge in the same wind before moving a leaf one way or the other." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,BL-GREEN-TILE>
        <COND (,BL-GREEN-TILE-DONE <TELL "It is already set. ">) (T <SETG BL-GREEN-TILE-DONE T>)>
        <TELL "The old mark means answer with the white underside facing the hollow. That is how you tell it from a leaf that fell on its own." CR> <RTRUE>)>>

<ROUTINE BL-NARROW-TURNTABLE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-NARROW-TURNTABLE> <TELL "It does not have a lock. A gardener can watch the direction of a twig without standing up after every turn." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-NARROW-TURNTABLE>
        <TELL "You rotate it until there is room for the shadow to fall behind the armrest." CR> <RTRUE>)>>

<ROUTINE BL-FRAYED-TASSEL-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-FRAYED-TASSEL> <TELL "A handful of old leaves has rubbed a smooth place in the tassel. This is a corner where the fog rests." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-FRAYED-TASSEL>
        <TELL "You tease out a leaf and leave the rest to move where they like." CR> <RTRUE>)>>

<ROUTINE BL-UNGLAZED-TROUGH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-UNGLAZED-TROUGH> <TELL "The soil cracks at its edges, though the centre is wet. A roof garden takes its time drinking." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-UNGLAZED-TROUGH>
        <TELL "You feel a cool bead move to the drier edge." CR> <RTRUE>)>>

<ROUTINE BL-PRACTICE-RAIL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Three clips move sideways on a low wooden rail. The thinnest one just clears a leaf's stalk; the other two would keep it from turning." CR> <RTRUE>)
       (<VERB? CROSS>
        <TELL "You step over the rail. Each clip makes a little shadow on the tiles. Nothing here is high enough to climb." CR> <RTRUE>)
       (<VERB? TAKE MOVE>
        <TELL "The rail is pegged into the tiles. Only the clips can move along it." CR> <RTRUE>)>>

<ROUTINE BL-FOLDED-TEST-LEAF-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-FOLDED-TEST-LEAF> <TELL "Turn it pale-side-up as the green tile showed. The leaf must travel on the wind toward the hollow, not slap its face into the court." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-FOLDED-TEST-LEAF>
        <COND (<NOT ,BL-GREEN-TILE-DONE> <TELL "Read the green tile on the shelf before testing. Otherwise you won't know an answer leaf from a falling one." CR> <RTRUE>)>
        <COND (,BL-FOLDED-TEST-LEAF-DONE <TELL "It is already set. ">) (T <SETG BL-FOLDED-TEST-LEAF-DONE T>)>
        <TELL "The folded leaf turns once, pale-side-up, and travels half a rail's length before dropping softly." CR> <RTRUE>)>>

<ROUTINE BL-STIFF-ROSE-TAP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-STIFF-ROSE-TAP> <TELL "The small holes have worn down enough to make drops, not needles. Someone worked on that instead of buying a new tap." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-STIFF-ROSE-TAP>
        <TELL "The first round drop comes out of the largest corner. The rose gives the smallest drop last." CR> <RTRUE>)>>

<ROUTINE BL-GLASS-BAFFLE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-GLASS-BAFFLE> <TELL "A corner of the baffle is clear; the old gardener left exactly one hand-height unpainted." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,BL-GLASS-BAFFLE>
        <TELL "You push the glass flush to the frame. Two shadowy faces of a leaf overlap." CR> <RTRUE>)>>

<ROUTINE BL-KNIT-LANDING-NET-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-KNIT-LANDING-NET> <TELL "Windblown leaves tumble over the net. Pale-side-up answers stick in the white strand if you raise it after the practice leaf behaves.">
        <COND (,BL-KNIT-LANDING-NET-DONE <TELL " The white strand is up, straight across the draft.">)
              (T <TELL " The strand is folded down. Anything coming through now would drop to the snag shelf.">)>
        <CRLF> <RTRUE>)
       (<VERB? LOWER>
        <COND (,BL-KNIT-LANDING-NET-DONE
               <SETG BL-KNIT-LANDING-NET-DONE <>>
               <TELL "The white strand folds down. Now there’s nothing between the wind slot and the snag shelf." CR>
               <COND (<IN? ,BL-RUSSET-LEAF ,BL-KNIT-LANDING-NET>
                      <TELL "The leaf you caught stays pinched in a knot." CR>)>)
              (T <TELL "The net is already low." CR>)>
        <RTRUE>)
       (<VERB? SEARCH LOOK-INSIDE>
        <COND (<IN? ,BL-RUSSET-LEAF ,BL-KNIT-LANDING-NET>
               <TELL "The russet practice leaf lies neatly on the white strand. You can lift it by the stalk." CR> <RTRUE>)
              (<FIRST? ,BL-KNIT-LANDING-NET> <RFALSE>)
              (T <TELL "The white strand is empty." CR> <RTRUE>)>)
       (<VERB? RAISE> <THIS-IS-IT ,BL-KNIT-LANDING-NET>
        <COND (<NOT ,BL-FOLDED-TEST-LEAF-DONE> <TELL "Turn the folded test leaf at the practice rail first. Don't raise the catcher until you know which side is meant to show." CR> <RTRUE>)>
        <COND (,BL-KNIT-LANDING-NET-DONE
               <TELL "It is already set. The white strand stays taut." CR> <RTRUE>)>
        <SETG BL-KNIT-LANDING-NET-DONE T>
        <TELL "The dummy floats flat onto the strand. It would be easy to pinch a real answer without tearing it." CR> <RTRUE>)>>

<ROUTINE BL-SILVER-GUTTER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-SILVER-GUTTER> <TELL "The drain makes a high note when its slope is clear. Fog gathers silently if there is a bend in a pipe." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,BL-SILVER-GUTTER>
        <TELL "The note arrives from below rather than behind the cloud." CR> <RTRUE>)>>

<ROUTINE BL-WOVEN-MARKER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-WOVEN-MARKER> <TELL "Set pale on purpose once the rail and catcher agree. This will answer the gardener's question without blowing too far down the hollow." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-WOVEN-MARKER>
        <COND (<NOT ,BL-KNIT-LANDING-NET-DONE> <TELL "Test the folded leaf, then raise the landing net, before sending a roof answer." CR> <RTRUE>)>
        <COND (,BL-WOVEN-MARKER-DONE <TELL "It is already set. ">) (T <SETG BL-WOVEN-MARKER-DONE T>)>
        <TELL "The pale turn catches the small breeze. Someone behind a wall sets down a pair of shears to watch." CR> <RTRUE>)>>
<GLOBAL BL-PLANK-LEDGER-DONE <>>
<GLOBAL BL-BROWN-BINDING-DONE <>>
<GLOBAL BL-BEECH-TREADLE-DONE <>>
<GLOBAL BL-HEEL-LATCH-DONE <>>

<ROUTINE BL-BOOT-SCRAPER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-BOOT-SCRAPER> <TELL "The upper teeth remain clean. Mud stopped washing over this step when the slips stopped trying to go too deep." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-BOOT-SCRAPER>
        <TELL "Your finger comes away with a thin strip of transparent green." CR> <RTRUE>)>>

<ROUTINE BL-ROUNDED-GATE-MARKER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-ROUNDED-GATE-MARKER> <TELL "The mark leans into the quiet route. A hand can feel its narrow side without seeing the water." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,BL-ROUNDED-GATE-MARKER>
        <TELL "You press it back. The inside eddy carries the water less than a thumb's width inward." CR> <RTRUE>)>>

<ROUTINE BL-PLANK-LEDGER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-PLANK-LEDGER> <TELL "Do not join a strong reed to another strong reed: together they split. The boat signal is a soft sleeve with one hard upright in it." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,BL-PLANK-LEDGER>
        <COND (,BL-PLANK-LEDGER-DONE <TELL "It is already set. ">) (T <SETG BL-PLANK-LEDGER-DONE T>)>
        <TELL "A little picture shows the sleeve going over the rib rather than under it. The far end of the picture is nicked like a river bend." CR> <RTRUE>)>>

<ROUTINE BL-SMALL-PLUMB-BOB-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-SMALL-PLUMB-BOB> <TELL "Its maker flattened the side facing the weir. When you turn it backward it makes the wrong kind of hollow noise." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,BL-SMALL-PLUMB-BOB>
        <TELL "One low tap. It must be shallower on the side facing you." CR> <RTRUE>)>>

<ROUTINE BL-BONE-SEPARATOR-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-BONE-SEPARATOR> <TELL "Hold it low and the reed can curve with its own ribs. A short wedging motion hurts the skin but leaves the stem whole." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,BL-BONE-SEPARATOR>
        <TELL "You raise it slowly. The first curl you pull clear has three intact ribs." CR> <RTRUE>)>>

<ROUTINE BL-BROWN-BINDING-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-BROWN-BINDING> <TELL "Draw this over the hard upright the way the ledger picture showed. Tying it below the bend will crack the wet stalk." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,BL-BROWN-BINDING>
        <COND (<NOT ,BL-PLANK-LEDGER-DONE> <TELL "Read the reed ledger first. A second hard reed is not a repair for the first one." CR> <RTRUE>)>
        <COND (,BL-BROWN-BINDING-DONE <TELL "It is already set. ">) (T <SETG BL-BROWN-BINDING-DONE T>)>
        <TELL "You pull the sleeve over the raised end. The stalk bends and goes straight again without a click." CR> <RTRUE>)>>

<ROUTINE BL-TIN-BASIN-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-TIN-BASIN> <TELL "Copper flecks in the basin are swept all the way to one side. Almost no water in the canal takes the other way." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-TIN-BASIN>
        <TELL "The water is colder along the lined edge. You can feel movement only there." CR> <RTRUE>)>>

<ROUTINE BL-SLATE-OUTLINE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-SLATE-OUTLINE> <TELL "The top line used to read No Use. Someone drew a boat under it instead." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-SLATE-OUTLINE>
        <TELL "Your finger finds the chewed edge of the old words. The boat breaks straight across them." CR> <RTRUE>)>>

<ROUTINE BL-BEECH-TREADLE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-BEECH-TREADLE> <TELL "Only press after the sleeve bends without splitting. It lets the mounting bone grip the pole without biting through the new sleeve." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,BL-BEECH-TREADLE>
        <COND (<NOT ,BL-BROWN-BINDING-DONE> <TELL "Fit the soft binding at the sleeve rack first." CR> <RTRUE>)>
        <COND (,BL-BEECH-TREADLE-DONE <TELL "It is already set. ">) (T <SETG BL-BEECH-TREADLE-DONE T>)>
        <TELL "One quiet crease ripples up the sleeve. You press no further when it stops." CR> <RTRUE>)>>

<ROUTINE BL-CURVED-HOLDER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-CURVED-HOLDER> <TELL "The curved end follows the boat after it passes. A straight end would suggest the boat must turn back." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-CURVED-HOLDER>
        <TELL "You let the cradle turn around one notch, feeling it try to follow your finger." CR> <RTRUE>)>>

<ROUTINE BL-HEEL-LATCH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-HEEL-LATCH> <TELL "Lift this only when the binding has taken the load on the bend pedal. Otherwise the signal won't survive the first bow wave." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,BL-HEEL-LATCH>
        <COND (<NOT ,BL-BEECH-TREADLE-DONE> <TELL "Test the binding with the treadle at the bend before raising the pole." CR> <RTRUE>)>
        <COND (,BL-HEEL-LATCH-DONE <TELL "It is already set. ">) (T <SETG BL-HEEL-LATCH-DONE T>)>
        <TELL "The sleeve takes the bend without splitting. A little flag tilts toward the waiting boat and she answers with a low wave." CR> <RTRUE>)>>
<GLOBAL BL-DOVE-GREY-TAG-DONE <>>
<GLOBAL BL-GROOVED-RIB-BED-DONE <>>
<GLOBAL BL-NOTCHED-REED-COMB-DONE <>>
<GLOBAL BL-SOFT-ARMATURE-DONE <>>

<ROUTINE BL-SLOTTED-HATCH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-SLOTTED-HATCH> <TELL "Air runs out of the slots sideways. Open the lid too far and the fresh reeds along the loft would dry at their tips before their roots." CR> <RTRUE>)
       (<VERB? OPEN> <THIS-IS-IT ,BL-SLOTTED-HATCH>
        <TELL "It opens two fingers' width and seats on a soft wooden tongue." CR> <RTRUE>)>>

<ROUTINE BL-WOOL-BINDING-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-WOOL-BINDING> <TELL "It looks tight, but the inside face is brushed loose. New reeds do not like a knot touching their skin." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-WOOL-BINDING>
        <TELL "It warms under your fingers and springs back from the soft edge when you let go." CR> <RTRUE>)>>

<ROUTINE BL-DOVE-GREY-TAG-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-DOVE-GREY-TAG> <TELL "Set three reeds out together and roll their tips down under their own weight; a broken tip can't tell waiting from leaving." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,BL-DOVE-GREY-TAG>
        <COND (,BL-DOVE-GREY-TAG-DONE <TELL "It is already set. ">) (T <SETG BL-DOVE-GREY-TAG-DONE T>)>
        <TELL "The bottom line names the shelter reeds as the only ones soft enough to make a bow." CR> <RTRUE>)>>

<ROUTINE BL-FLAT-ELBOW-PEG-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-FLAT-ELBOW-PEG> <TELL "The peg holds the wet end steady. It should not press it dry." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,BL-FLAT-ELBOW-PEG>
        <TELL "You move it far enough to keep the soft end from rocking." CR> <RTRUE>)>>

<ROUTINE BL-GROOVED-RIB-BED-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-GROOVED-RIB-BED> <TELL "The tag distinguishes shelter stock from signal stock. Line the gentle groove with reeds from the shelter bundle." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-GROOVED-RIB-BED>
        <COND (<NOT ,BL-DOVE-GREY-TAG-DONE> <TELL "Read the dove tag at the lot marks. The grooves are not all for the same kind of reed." CR> <RTRUE>)>
        <COND (,BL-GROOVED-RIB-BED-DONE <TELL "It is already set. ">) (T <SETG BL-GROOVED-RIB-BED-DONE T>)>
        <TELL "The grooves slide together into one quiet shape. Water peeps up between three bent strips." CR> <RTRUE>)>>

<ROUTINE BL-SEWN-BELLOWS-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-SEWN-BELLOWS> <TELL "Push gradually. A quick puff spins out the damp fibres and makes the reeds look rotten when they aren't." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,BL-SEWN-BELLOWS>
        <TELL "Air runs along the felt with a faint percussive sound, then leaves the good fibre where it is." CR> <RTRUE>)>>

<ROUTINE BL-HEM-WEIGHT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-HEM-WEIGHT> <TELL "The weight follows the wind until the water can fall behind it. Pull it off all the way and the wet side will fly inward." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,BL-HEM-WEIGHT>
        <TELL "You raise it half an inch, and the drips fall outside the line of worn footprints." CR> <RTRUE>)>>

<ROUTINE BL-NOTCHED-REED-COMB-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-NOTCHED-REED-COMB> <TELL "Once the soft grooves bend together, draw the comb past the top to keep them even. The three smallest teeth go last." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,BL-NOTCHED-REED-COMB>
        <COND (<NOT ,BL-GROOVED-RIB-BED-DONE> <TELL "Set the rib bed to the shelter reeds first. Comb around sharp dry stalks and they'd split." CR> <RTRUE>)>
        <COND (,BL-NOTCHED-REED-COMB-DONE <TELL "It is already set. ">) (T <SETG BL-NOTCHED-REED-COMB-DONE T>)>
        <TELL "The shelter reeds bend together and throw an arch wide enough to hide a crouching child." CR> <RTRUE>)>>

<ROUTINE BL-LOOSE-SHUTTLE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-LOOSE-SHUTTLE> <TELL "Someone left enough thread at the end to tie the cloth back without cutting either side." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-LOOSE-SHUTTLE>
        <TELL "You press the fresh thread into one loop. The cloth settles a little more evenly." CR> <RTRUE>)>>

<ROUTINE BL-THREE-TOOTHED-RAKE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-THREE-TOOTHED-RAKE> <TELL "One tooth went blunt from pushing away wet reed curls. The two sharp ones have hardly touched the ground." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-THREE-TOOTHED-RAKE>
        <TELL "You rub the back and feel the two unused points without cutting a finger." CR> <RTRUE>)>>

<ROUTINE BL-SOFT-ARMATURE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-SOFT-ARMATURE> <TELL "Shape the shelter once the comb has made its arch. Leave three gaps so the people beneath can see an answer without having to stand." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,BL-SOFT-ARMATURE>
        <COND (<NOT ,BL-NOTCHED-REED-COMB-DONE> <TELL "Draw the reed comb at the shelter table before finishing the armature." CR> <RTRUE>)>
        <COND (,BL-SOFT-ARMATURE-DONE <TELL "It is already set. ">) (T <SETG BL-SOFT-ARMATURE-DONE T>)>
        <TELL "You ease the reed arch into place. Three pearly pieces of the hollow show through it." CR> <RTRUE>)>>
<GLOBAL BL-FLUTED-PIPE-DONE <>>
<GLOBAL BL-TWO-WAY-SCREW-DONE <>>
<GLOBAL BL-GROOVED-LEVER-DONE <>>
<GLOBAL BL-FINAL-BALANCE-VALVE-DONE <>>

<ROUTINE BL-SMALL-THERMOMETER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-SMALL-THERMOMETER> <TELL "Blue below the stone means freeze. Red in the water is shallow sunlight, not enough heat to loosen a knot in a pipe." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,BL-SMALL-THERMOMETER>
        <TELL "The little red thread stops exactly at the dividing line." CR> <RTRUE>)>>

<ROUTINE BL-FLUTED-PIPE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-FLUTED-PIPE> <TELL "The high side conducts the fast stream; the fluting makes a lower note when the cottages have water too." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,BL-FLUTED-PIPE>
        <COND (,BL-FLUTED-PIPE-DONE <TELL "It is already set. ">) (T <SETG BL-FLUTED-PIPE-DONE T>)>
        <TELL "You hear a dry top note and a very thin low note. The cottages should hear more than that." CR> <RTRUE>)>>

<ROUTINE BL-DRIP-PAN-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-DRIP-PAN> <TELL "Drips are supposed to run out of the pan vaguely in the right direction. If the clay lump is too high, drips become somebody else's ice." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,BL-DRIP-PAN>
        <TELL "The pan straightens, and a tiny runnel finds the clear groove at the back." CR> <RTRUE>)>>

<ROUTINE BL-BIRCH-SPLINT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-BIRCH-SPLINT> <TELL "The inside grain makes a hollow that can catch a heel. It was cut for fingers, not a carpenter's hammer." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,BL-BIRCH-SPLINT>
        <TELL "You lift the splint and manage to hold the stone steady with your foot." CR> <RTRUE>)>>

<ROUTINE BL-TWO-WAY-SCREW-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-TWO-WAY-SCREW> <TELL "The low-note route gets a quarter turn only. More would send all the water away from the bowl in the court." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-TWO-WAY-SCREW>
        <COND (<NOT ,BL-FLUTED-PIPE-DONE> <TELL "Listen to the fluted pipe in Spring Secret first. This is not the main tap." CR> <RTRUE>)>
        <COND (,BL-TWO-WAY-SCREW-DONE <TELL "It is already set. ">) (T <SETG BL-TWO-WAY-SCREW-DONE T>)>
        <TELL "A deeper low note moves along the flutes without changing the hurried top sound." CR> <RTRUE>)>>

<ROUTINE BL-CORK-COLLAR-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-CORK-COLLAR> <TELL "A little gap between collar and iron lets the soft cork stay dry when ice grows underneath it." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-CORK-COLLAR>
        <TELL "You rub away one clear block. The cork stays loose." CR> <RTRUE>)>>

<ROUTINE BL-ELBOW-STOPPER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-ELBOW-STOPPER> <TELL "The crosshatch drains excess from the downhill bank when the cottage route is open. The groove should just barely show." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,BL-ELBOW-STOPPER>
        <TELL "You pull a finger-width and see a little water take the dry edge of the downhill cut." CR> <RTRUE>)>>

<ROUTINE BL-GROOVED-LEVER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-GROOVED-LEVER> <TELL "Once set at the gauge, move this lever to hold a thin flow. The high stream and the low stream should each have a way onward." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,BL-GROOVED-LEVER>
        <COND (<NOT ,BL-TWO-WAY-SCREW-DONE> <TELL "Turn the low route at Roundhouse Gauge before drawing the lever." CR> <RTRUE>)>
        <COND (,BL-GROOVED-LEVER-DONE <TELL "It is already set. ">) (T <SETG BL-GROOVED-LEVER-DONE T>)>
        <TELL "The water thickens just until a narrow bead will hold. Both small channels remain alive." CR> <RTRUE>)>>

<ROUTINE BL-BROWN-DIPPING-CUP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-BROWN-DIPPING-CUP> <TELL "The wet side of the cup smells like a hazelnut split in rain. The dry side used to carry hot porridge." CR> <RTRUE>)
       (<VERB? SMELL> <THIS-IS-IT ,BL-BROWN-DIPPING-CUP>
        <TELL "You warm the handle and bring up a hint of toasted nuts." CR> <RTRUE>)>>

<ROUTINE BL-SMALL-SEALING-STAMP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-SMALL-SEALING-STAMP> <TELL "One side says enough, the other side says more. More is not welcome if it arrives before anyone is ready." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,BL-SMALL-SEALING-STAMP>
        <TELL "You press on the uninked side; one mark on your palm says exactly enough." CR> <RTRUE>)>>

<ROUTINE BL-FINAL-BALANCE-VALVE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-FINAL-BALANCE-VALVE> <TELL "Release once the cottage thread is steady. A shared supply should be small but not broken." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-FINAL-BALANCE-VALVE>
        <COND (<NOT ,BL-GROOVED-LEVER-DONE> <TELL "Hold the flow at Cottage Thread before balancing the two sources." CR> <RTRUE>)>
        <COND (,BL-FINAL-BALANCE-VALVE-DONE <TELL "It is already set. ">) (T <SETG BL-FINAL-BALANCE-VALVE-DONE T>)>
        <TELL "The valve settles level. Water threads down to the far cottages without taking a drop from the bowl in the court." CR> <RTRUE>)>>
<GLOBAL BL-COPPER-SOUNDING-PLATE-DONE <>>
<GLOBAL BL-HORN-PIVOT-DONE <>>
<GLOBAL BL-WILLOW-BAFFLE-DONE <>>
<GLOBAL BL-GROOVED-LISTENING-REED-DONE <>>

<ROUTINE BL-ROPE-CLEAT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-ROPE-CLEAT> <TELL "The hard half holds the ridge guide, the soft half lets go if someone falls against it. Safety has two faces here." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-ROPE-CLEAT>
        <TELL "Its outer ridge catches your palm, but your sleeve comes away loose." CR> <RTRUE>)>>

<ROUTINE BL-COPPER-SOUNDING-PLATE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-COPPER-SOUNDING-PLATE> <TELL "After the bell, two returning sounds have different shapes. The second arrives from below, not from nearer the bell." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,BL-COPPER-SOUNDING-PLATE>
        <COND (,BL-COPPER-SOUNDING-PLATE-DONE <TELL "It is already set. ">) (T <SETG BL-COPPER-SOUNDING-PLATE-DONE T>)>
        <TELL "A hard click comes back too quickly to be a voice. A little later, there is a soft tap in the hollow's own rhythm." CR> <RTRUE>)>>

<ROUTINE BL-LOOSE-HAND-LOOP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-LOOSE-HAND-LOOP> <TELL "Its bottom knot is one fist below where a person would grab in a hurry." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,BL-LOOSE-HAND-LOOP>
        <TELL "You pull the slack through from below. The knot comes to the safe step on the first pull." CR> <RTRUE>)>>

<ROUTINE BL-HINGE-PIN-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-HINGE-PIN> <TELL "Grease has gone black around the corner, leaving the middle clear. Cut it too short and the seat wags in the wind." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-HINGE-PIN>
        <TELL "You trace the worn part in the middle and leave the dark grease where it is." CR> <RTRUE>)>>

<ROUTINE BL-HORN-PIVOT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-HORN-PIVOT> <TELL "Point it for the delayed answer, away from the quick echo of your own bell. Lower and a little left." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-HORN-PIVOT>
        <COND (<NOT ,BL-COPPER-SOUNDING-PLATE-DONE> <TELL "Listen to the sounding plate first. It separates the prompt echo from the answer." CR> <RTRUE>)>
        <COND (,BL-HORN-PIVOT-DONE <TELL "It is already set. ">) (T <SETG BL-HORN-PIVOT-DONE T>)>
        <TELL "The echo falls away. A little uneven tap still comes up out of the hollow." CR> <RTRUE>)>>

<ROUTINE BL-SCORED-BOARD-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-SCORED-BOARD> <TELL "A single high line was for the village that talks. The lower three lines are a space left for the other voice." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,BL-SCORED-BOARD>
        <TELL "You count one early mark and three late ones. Whoever waited scratched the deeper lines." CR> <RTRUE>)>>

<ROUTINE BL-BLACK-GASKET-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-BLACK-GASKET> <TELL "Push it onto the quiet edge without shutting all the wind out. A little air needs to reach the horn to carry its sound." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,BL-BLACK-GASKET>
        <TELL "You flatten a rough corner and hear the sleeve breathe without a tick." CR> <RTRUE>)>>

<ROUTINE BL-WILLOW-BAFFLE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-WILLOW-BAFFLE> <TELL "After aiming the horn, turn the baffle against the abrupt side gusts. The far side should stay open for the late tap." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-WILLOW-BAFFLE>
        <COND (<NOT ,BL-HORN-PIVOT-DONE> <TELL "Aim the horn at Second-Sound Frame before turning the baffle. Do not protect the echo and cut off the answer." CR> <RTRUE>)>
        <COND (,BL-WILLOW-BAFFLE-DONE <TELL "It is already set. ">) (T <SETG BL-WILLOW-BAFFLE-DONE T>)>
        <TELL "The willow curves just until your own footsteps stop bouncing off the wall. The other village still reaches you." CR> <RTRUE>)>>

<ROUTINE BL-FELT-COAT-PATCH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-FELT-COAT-PATCH> <TELL "You can slip one finger underneath the patch without lifting a label that has been washed clean." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-FELT-COAT-PATCH>
        <TELL "There is a warm inch of wall behind the felt even up here." CR> <RTRUE>)>>

<ROUTINE BL-RED-HOOD-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-RED-HOOD> <TELL "The hood is there for the listener, not the horn. Raise its dry end first and the wet end won't wet your hair." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,BL-RED-HOOD>
        <TELL "You lift the dry end and for a moment stand in a little space of still air." CR> <RTRUE>)>>

<ROUTINE BL-GROOVED-LISTENING-REED-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-GROOVED-LISTENING-REED> <TELL "The horn and baffle can send the late note here. Wait for it instead of answering your own quick tap." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,BL-GROOVED-LISTENING-REED>
        <COND (<NOT ,BL-WILLOW-BAFFLE-DONE> <TELL "Set the baffle at the watcher seat first. You can still hear the ridge's echo too clearly." CR> <RTRUE>)>
        <COND (,BL-GROOVED-LISTENING-REED-DONE <TELL "It is already set. ">) (T <SETG BL-GROOVED-LISTENING-REED-DONE T>)>
        <TELL "You wait beyond the easy first tap. Three irregular taps reach the rail. Somebody over there knows when you've stopped making your own noise." CR> <RTRUE>)>>

<ROUTINE BL-ROUNDS-EPILOGUE ()
 <COND (,BL-THREE-WINDOW-COVER-DONE <TELL "The children down in the village light three little lamps on the safe side of the bridge. The far village answers with one light held so low it must be a very small arm holding it." CR>)>
 <COND (,BL-WOVEN-MARKER-DONE <TELL "One wet leaf falls onto a rooftop that was dry all morning. A gardener who did not dare look across the fog lifts her eyes long enough for the next answer." CR>)>
 <COND (,BL-HEEL-LATCH-DONE <TELL "At the deep bend the reed cutters read the answer without stopping their boat. The flag is just long enough to make one slow wave before it goes back to dry." CR>)>
 <COND (,BL-SOFT-ARMATURE-DONE <TELL "The reeds lift without cracking, small umbrellas from one end of the bank to the other. The people waiting there can see part of an answer even before the fog lets the rest through." CR>)>
 <COND (,BL-FINAL-BALANCE-VALVE-DONE <TELL "One silver thread of spring water reaches the cottages below. The far children have enough to wet their wicks too, and when they answer you can see they are not only waving back." CR>)>
 <COND (,BL-GROOVED-LISTENING-REED-DONE <TELL "A row of people on the ridge listen long enough for the second sound to return. It is not a grand echo. It is the far village finishing the answer in its own time." CR>)>>

<ROUTINE BL-ROUNDS-CHOICES ()
 <COND
       (<EQUAL? ,HERE ,BL-LOWER-GATE>
        <CHOICE "bl.1.1.inspect" "Look closely at the rope handle" "examine rope handle" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.1.action" "Pull the rope handle" "pull rope handle" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.1.north" "Head north toward Ash Bakehouse" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.1.east" "Head east toward Shaded Jeweler" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.1.south" "Head south toward Elbow Wall" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.1.west" "Head west toward Hand Lamp Bridge" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.1.up" "Head up toward Bell Court" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-ASH-BAKEHOUSE>
        <CHOICE "bl.1.2.inspect" "Look closely at the iron peel" "examine iron peel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.2.action" "Lift the iron peel" "lift iron peel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.2.south" "Head south toward Lower Gate" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.2.north" "Head north toward Notches in the Stair" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-NOTCHES-IN-THE-STAIR>
        <CHOICE "bl.1.3.inspect" "Look closely at the white boundary tablet" "examine white boundary tablet" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.3.action" "Read the white boundary tablet" "read white boundary tablet" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.3.south" "Head south toward Ash Bakehouse" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.3.east" "Head east toward First Lamp Step" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-FIRST-LAMP-STEP>
        <CHOICE "bl.1.4.inspect" "Look closely at the low lamp cup" "examine low lamp cup" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.4.action" "Turn the low lamp cup" "turn low lamp cup" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.4.west" "Head west toward Notches in the Stair" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.4.south" "Head south toward Shaded Jeweler" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-SHADED-JEWELER>
        <CHOICE "bl.1.5.inspect" "Look closely at the tin lantern hood" "examine tin lantern hood" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.5.action" "Turn the tin lantern hood" "turn tin lantern hood" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.5.north" "Head north toward First Lamp Step" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.5.west" "Head west toward Lower Gate" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.5.east" "Head east toward Chalk Crawl" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-CHALK-CRAWL>
        <CHOICE "bl.1.6.inspect" "Look closely at the wax span line" "examine wax span line" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.6.action" "Touch the wax span line" "touch wax span line" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.6.west" "Head west toward Shaded Jeweler" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.6.south" "Head south toward Bridge Alcove" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-BRIDGE-ALCOVE>
        <CHOICE "bl.1.7.inspect" "Look closely at the square mask" "examine square mask" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.7.action" "Lift the square mask" "lift square mask" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.7.north" "Head north toward Chalk Crawl" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.7.west" "Head west toward Elbow Wall" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-ELBOW-WALL>
        <CHOICE "bl.1.8.inspect" "Look closely at the brass collar" "examine brass collar" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.8.action" "Rub the brass collar" "rub brass collar" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.8.east" "Head east toward Bridge Alcove" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.8.north" "Head north toward Lower Gate" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.8.south" "Head south toward Rest Seat" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-REST-SEAT>
        <CHOICE "bl.1.9.inspect" "Look closely at the felt footpad" "examine felt footpad" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.9.action" "Touch the felt footpad" "touch felt footpad" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.9.north" "Head north toward Elbow Wall" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.9.west" "Head west toward Watchman's Nook" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-WATCHMAN-S-NOOK>
        <CHOICE "bl.1.10.inspect" "Look closely at the dark rattle" "examine dark rattle" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.10.action" "Listen to the dark rattle" "listen to dark rattle" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.10.east" "Head east toward Rest Seat" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.10.north" "Head north toward Hand Lamp Bridge" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-HAND-LAMP-BRIDGE>
        <CHOICE "bl.1.11.inspect" "Look closely at the three-window cover" "examine three-window cover" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.11.action" "Pull the three-window cover" "pull three-window cover" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.11.south" "Head south toward Watchman's Nook" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.1.11.east" "Head east toward Lower Gate" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-FROST-TRELLIS>
        <CHOICE "bl.2.1.inspect" "Look closely at the pliant rib" "examine pliant rib" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.1.action" "Pull the pliant rib" "pull pliant rib" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.1.north" "Head north toward Green Tile Shelf" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.1.east" "Head east toward Garden Sink" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.1.nw" "Head northwest toward Roof Bed Signal" "nw" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.1.down" "Head down toward Bell Court" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-GREEN-TILE-SHELF>
        <CHOICE "bl.2.2.inspect" "Look closely at the green tile" "examine green tile" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.2.action" "Read the green tile" "read green tile" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.2.south" "Head south toward Frost Trellis" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.2.up" "Head up toward Shadow Stool" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-SHADOW-STOOL>
        <CHOICE "bl.2.3.inspect" "Look closely at the narrow turntable" "examine narrow turntable" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.3.action" "Turn the narrow turntable" "turn narrow turntable" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.3.down" "Head down toward Green Tile Shelf" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.3.east" "Head east toward Passage of Tangles" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-PASSAGE-OF-TANGLES>
        <CHOICE "bl.2.4.inspect" "Look closely at the frayed tassel" "examine frayed tassel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.4.action" "Rub the frayed tassel" "rub frayed tassel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.4.west" "Head west toward Shadow Stool" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.4.down" "Head down toward Walled Pots" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-WALLED-POTS>
        <CHOICE "bl.2.5.inspect" "Look closely at the unglazed trough" "examine unglazed trough" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.5.action" "Touch the unglazed trough" "touch unglazed trough" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.5.up" "Head up toward Passage of Tangles" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.5.east" "Head east toward Practice Leaf Rail" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-PRACTICE-LEAF-RAIL>
        <CHOICE "bl.2.6.inspect" "Look closely at the folded test leaf" "examine folded test leaf" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.6.action" "Turn the folded test leaf" "turn folded test leaf" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.6.west" "Head west toward Walled Pots" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.6.south" "Head south toward Garden Sink" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-GARDEN-SINK>
        <CHOICE "bl.2.7.inspect" "Look closely at the stiff rose tap" "examine stiff rose tap" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.7.action" "Turn the stiff rose tap" "turn stiff rose tap" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.7.north" "Head north toward Practice Leaf Rail" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.7.south" "Head south toward Pale Leeward" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.7.west" "Head west toward Frost Trellis" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-PALE-LEEWARD>
        <CHOICE "bl.2.8.inspect" "Look closely at the glass baffle" "examine glass baffle" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.8.action" "Push the glass baffle" "push glass baffle" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.8.north" "Head north toward Garden Sink" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.8.west" "Head west toward Leaf Catcher" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-LEAF-CATCHER>
        <CHOICE "bl.2.9.inspect" "Look closely at the knit landing net" "examine knit landing net" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.9.action" "Raise the knit landing net" "raise knit landing net" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.9.east" "Head east toward Pale Leeward" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.9.north" "Head north toward Dew Watch" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-DEW-WATCH>
        <CHOICE "bl.2.10.inspect" "Look closely at the silver gutter" "examine silver gutter" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.10.action" "Listen to the silver gutter" "listen to silver gutter" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.10.south" "Head south toward Leaf Catcher" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.10.west" "Head west toward Roof Bed Signal" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-ROOF-BED-SIGNAL>
        <CHOICE "bl.2.11.inspect" "Look closely at the woven marker" "examine woven marker" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.11.action" "Turn the woven marker" "turn woven marker" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.11.east" "Head east toward Dew Watch" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.2.11.se" "Head southeast toward Frost Trellis" "se" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-DAMP-STORE-FOOT>
        <CHOICE "bl.3.1.inspect" "Look closely at the boot scraper" "examine boot scraper" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.1.action" "Rub the boot scraper" "rub boot scraper" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.1.west" "Head west toward Tile Weir" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.1.north" "Head north toward Sleeve Rack" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.1.east" "Head east toward Bend Pedal" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.1.up" "Head up toward Reed Store" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-TILE-WEIR>
        <CHOICE "bl.3.2.inspect" "Look closely at the rounded gate marker" "examine rounded gate marker" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.2.action" "Push the rounded gate marker" "push rounded gate marker" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.2.east" "Head east toward Damp Store Foot" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.2.west" "Head west toward Reed Ledger" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-REED-LEDGER>
        <CHOICE "bl.3.3.inspect" "Look closely at the plank ledger" "examine plank ledger" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.3.action" "Read the plank ledger" "read plank ledger" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.3.east" "Head east toward Tile Weir" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.3.north" "Head north toward Quiet Sonar" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-QUIET-SONAR>
        <CHOICE "bl.3.4.inspect" "Look closely at the small plumb bob" "examine small plumb bob" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.4.action" "Listen to the small plumb bob" "listen to small plumb bob" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.4.south" "Head south toward Reed Ledger" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.4.north" "Head north toward Reed Splitter" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-REED-SPLITTER>
        <CHOICE "bl.3.5.inspect" "Look closely at the bone separator" "examine bone separator" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.5.action" "Raise the bone separator" "raise bone separator" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.5.south" "Head south toward Quiet Sonar" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.5.east" "Head east toward Sleeve Rack" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-SLEEVE-RACK>
        <CHOICE "bl.3.6.inspect" "Look closely at the brown binding" "examine brown binding" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.6.action" "Pull the brown binding" "pull brown binding" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.6.west" "Head west toward Reed Splitter" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.6.east" "Head east toward Wet Test Chair" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.6.south" "Head south toward Damp Store Foot" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-WET-TEST-CHAIR>
        <CHOICE "bl.3.7.inspect" "Look closely at the tin basin" "examine tin basin" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.7.action" "Touch the tin basin" "touch tin basin" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.7.west" "Head west toward Sleeve Rack" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.7.south" "Head south toward Moored Sketch" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-MOORED-SKETCH>
        <CHOICE "bl.3.8.inspect" "Look closely at the slate outline" "examine slate outline" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.8.action" "Rub the slate outline" "rub slate outline" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.8.north" "Head north toward Wet Test Chair" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.8.south" "Head south toward Bend Pedal" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-BEND-PEDAL>
        <CHOICE "bl.3.9.inspect" "Look closely at the beech treadle" "examine beech treadle" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.9.action" "Push the beech treadle" "push beech treadle" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.9.north" "Head north toward Moored Sketch" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.9.east" "Head east toward Far Post Cradle" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.9.west" "Head west toward Damp Store Foot" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-FAR-POST-CRADLE>
        <CHOICE "bl.3.10.inspect" "Look closely at the curved holder" "examine curved holder" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.10.action" "Turn the curved holder" "turn curved holder" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.10.west" "Head west toward Bend Pedal" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.10.north" "Head north toward Reedkeeper's Pole" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-REEDKEEPER-S-POLE>
        <CHOICE "bl.3.11.inspect" "Look closely at the heel latch" "examine heel latch" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.11.action" "Lift the heel latch" "lift heel latch" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.11.south" "Head south toward Far Post Cradle" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-SHELF-HATCH>
        <CHOICE "bl.4.1.inspect" "Look closely at the slotted hatch" "examine slotted hatch" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.4.1.action" "Open the slotted hatch" "open slotted hatch" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.4.1.east" "Head east toward Wrap Crossing" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.1.nw" "Head northwest toward Shelter Table" "nw" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.1.south" "Head south toward Upturned Tile" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.1.down" "Head down toward Reed Store" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-WRAP-CROSSING>
        <CHOICE "bl.4.2.inspect" "Look closely at the wool binding" "examine wool binding" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.4.2.action" "Rub the wool binding" "rub wool binding" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.4.2.west" "Head west toward Shelf Hatch" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.2.north" "Head north toward Lot Marks" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-LOT-MARKS>
        <CHOICE "bl.4.3.inspect" "Look closely at the dove-grey tag" "examine dove-grey tag" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.4.3.action" "Read the dove-grey tag" "read dove-grey tag" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.4.3.south" "Head south toward Wrap Crossing" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.3.east" "Head east toward Drying Beam" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-DRYING-BEAM>
        <CHOICE "bl.4.4.inspect" "Look closely at the flat elbow peg" "examine flat elbow peg" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.4.4.action" "Push the flat elbow peg" "push flat elbow peg" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.4.4.west" "Head west toward Lot Marks" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.4.up" "Head up toward Rib Bed" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-RIB-BED>
        <CHOICE "bl.4.5.inspect" "Look closely at the grooved rib bed" "examine grooved rib bed" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.4.5.action" "Turn the grooved rib bed" "turn grooved rib bed" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.4.5.down" "Head down toward Drying Beam" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.5.west" "Head west toward Felt Lid Case" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-FELT-LID-CASE>
        <CHOICE "bl.4.6.inspect" "Look closely at the sewn bellows" "examine sewn bellows" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.4.6.action" "Push the sewn bellows" "push sewn bellows" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.4.6.east" "Head east toward Rib Bed" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.6.west" "Head west toward Rain Silk" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-RAIN-SILK>
        <CHOICE "bl.4.7.inspect" "Look closely at the hem weight" "examine hem weight" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.4.7.action" "Lift the hem weight" "lift hem weight" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.4.7.east" "Head east toward Felt Lid Case" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.7.down" "Head down toward Shelter Table" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-SHELTER-TABLE>
        <CHOICE "bl.4.8.inspect" "Look closely at the notched reed comb" "examine notched reed comb" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.4.8.action" "Pull the notched reed comb" "pull notched reed comb" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.4.8.up" "Head up toward Rain Silk" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.8.south" "Head south toward White Curtain" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.8.se" "Head southeast toward Shelf Hatch" "se" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-WHITE-CURTAIN>
        <CHOICE "bl.4.9.inspect" "Look closely at the loose shuttle" "examine loose shuttle" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.4.9.action" "Touch the loose shuttle" "touch loose shuttle" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.4.9.north" "Head north toward Shelter Table" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.9.west" "Head west toward Upturned Tile" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-UPTURNED-TILE>
        <CHOICE "bl.4.10.inspect" "Look closely at the three-toothed rake" "examine three-toothed rake" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.4.10.action" "Rub the three-toothed rake" "rub three-toothed rake" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.4.10.east" "Head east toward White Curtain" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.10.up" "Head up toward Waiting Arch" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.4.10.north" "Head north toward Shelf Hatch" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-WAITING-ARCH>
        <CHOICE "bl.4.11.inspect" "Look closely at the soft armature" "examine soft armature" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.4.11.action" "Push the soft armature" "push soft armature" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.4.11.down" "Head down toward Upturned Tile" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-WARMING-HUT>
        <CHOICE "bl.5.1.inspect" "Look closely at the small thermometer" "examine small thermometer" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.1.action" "Read the small thermometer" "read small thermometer" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.1.south" "Head south toward Spring Secret" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.1.north" "Head north toward Day-Seal Lane" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.1.east" "Head east toward Cottage Thread" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.1.down" "Head down toward Spring Walk" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-SPRING-SECRET>
        <CHOICE "bl.5.2.inspect" "Look closely at the fluted pipe" "examine fluted pipe" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.2.action" "Listen to the fluted pipe" "listen to fluted pipe" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.2.north" "Head north toward Warming Hut" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.2.east" "Head east toward Drop Cell" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-DROP-CELL>
        <CHOICE "bl.5.3.inspect" "Look closely at the drip pan" "examine drip pan" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.3.action" "Push the drip pan" "push drip pan" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.3.west" "Head west toward Spring Secret" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.3.up" "Head up toward Stepping Stone" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-STEPPING-STONE>
        <CHOICE "bl.5.4.inspect" "Look closely at the birch splint" "examine birch splint" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.4.action" "Raise the birch splint" "raise birch splint" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.4.down" "Head down toward Drop Cell" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.4.west" "Head west toward Roundhouse Gauge" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-ROUNDHOUSE-GAUGE>
        <CHOICE "bl.5.5.inspect" "Look closely at the two-way screw" "examine two-way screw" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.5.action" "Turn the two-way screw" "turn two-way screw" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.5.east" "Head east toward Stepping Stone" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.5.north" "Head north toward Ice Screw Yard" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-ICE-SCREW-YARD>
        <CHOICE "bl.5.6.inspect" "Look closely at the cork collar" "examine cork collar" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.6.action" "Rub the cork collar" "rub cork collar" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.6.south" "Head south toward Roundhouse Gauge" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.6.east" "Head east toward Sluice Steps" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-SLUICE-STEPS>
        <CHOICE "bl.5.7.inspect" "Look closely at the elbow stopper" "examine elbow stopper" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.7.action" "Pull the elbow stopper" "pull elbow stopper" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.7.west" "Head west toward Ice Screw Yard" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.7.down" "Head down toward Cottage Thread" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-COTTAGE-THREAD>
        <CHOICE "bl.5.8.inspect" "Look closely at the grooved lever" "examine grooved lever" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.8.action" "Pull the grooved lever" "pull grooved lever" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.8.up" "Head up toward Sluice Steps" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.8.north" "Head north toward Wet Foot Cup" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.8.west" "Head west toward Warming Hut" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-WET-FOOT-CUP>
        <CHOICE "bl.5.9.inspect" "Look closely at the brown dipping cup" "examine brown dipping cup" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.9.action" "Smell the brown dipping cup" "smell brown dipping cup" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.9.south" "Head south toward Cottage Thread" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.9.west" "Head west toward Day-Seal Lane" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-DAY-SEAL-LANE>
        <CHOICE "bl.5.10.inspect" "Look closely at the small sealing stamp" "examine small sealing stamp" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.10.action" "Press the small sealing stamp" "press small sealing stamp" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.10.east" "Head east toward Wet Foot Cup" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.10.west" "Head west toward Far-Cottage Valve" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.5.10.south" "Head south toward Warming Hut" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-FAR-COTTAGE-VALVE>
        <CHOICE "bl.5.11.inspect" "Look closely at the final balance valve" "examine final balance valve" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.11.action" "Turn the final balance valve" "turn final balance valve" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.11.east" "Head east toward Day-Seal Lane" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-SHARDS-OF-LIGHT>
        <CHOICE "bl.6.1.inspect" "Look closely at the rope cleat" "examine rope cleat" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.6.1.action" "Touch the rope cleat" "touch rope cleat" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.6.1.west" "Head west toward Double Echo Case" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.1.east" "Head east toward Quiet Turn" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.1.north" "Head north toward Ridge Listening Rail" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.1.down" "Head down toward Shutter Landing" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-DOUBLE-ECHO-CASE>
        <CHOICE "bl.6.2.inspect" "Look closely at the copper sounding plate" "examine copper sounding plate" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.6.2.action" "Listen to the copper sounding plate" "listen to copper sounding plate" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.6.2.east" "Head east toward Shards of Light" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.2.up" "Head up toward Hanging Grip" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-HANGING-GRIP>
        <CHOICE "bl.6.3.inspect" "Look closely at the loose hand-loop" "examine loose hand-loop" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.6.3.action" "Pull the loose hand-loop" "pull loose hand-loop" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.6.3.down" "Head down toward Double Echo Case" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.3.east" "Head east toward Weather Seat" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-WEATHER-SEAT>
        <CHOICE "bl.6.4.inspect" "Look closely at the hinge pin" "examine hinge pin" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.6.4.action" "Rub the hinge pin" "rub hinge pin" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.6.4.west" "Head west toward Hanging Grip" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.4.north" "Head north toward Second-Sound Frame" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-SECOND-SOUND-FRAME>
        <CHOICE "bl.6.5.inspect" "Look closely at the horn pivot" "examine horn pivot" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.6.5.action" "Turn the horn pivot" "turn horn pivot" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.6.5.south" "Head south toward Weather Seat" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.5.up" "Head up toward Counting Wall" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-COUNTING-WALL>
        <CHOICE "bl.6.6.inspect" "Look closely at the scored board" "examine scored board" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.6.6.action" "Read the scored board" "read scored board" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.6.6.down" "Head down toward Second-Sound Frame" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.6.east" "Head east toward Hanging Sleeve" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-HANGING-SLEEVE>
        <CHOICE "bl.6.7.inspect" "Look closely at the black gasket" "examine black gasket" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.6.7.action" "Push the black gasket" "push black gasket" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.6.7.west" "Head west toward Counting Wall" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.7.south" "Head south toward Watcher Seat" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-WATCHER-SEAT>
        <CHOICE "bl.6.8.inspect" "Look closely at the willow baffle" "examine willow baffle" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.6.8.action" "Turn the willow baffle" "turn willow baffle" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.6.8.north" "Head north toward Hanging Sleeve" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.8.down" "Head down toward Shelter Coat Rail" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-SHELTER-COAT-RAIL>
        <CHOICE "bl.6.9.inspect" "Look closely at the felt coat patch" "examine felt coat patch" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.6.9.action" "Touch the felt coat patch" "touch felt coat patch" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.6.9.up" "Head up toward Watcher Seat" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.9.west" "Head west toward Quiet Turn" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-QUIET-TURN>
        <CHOICE "bl.6.10.inspect" "Look closely at the red hood" "examine red hood" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.6.10.action" "Raise the red hood" "raise red hood" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.6.10.east" "Head east toward Shelter Coat Rail" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.10.south" "Head south toward Ridge Listening Rail" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.10.west" "Head west toward Shards of Light" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-RIDGE-LISTENING-RAIL>
        <CHOICE "bl.6.11.inspect" "Look closely at the grooved listening reed" "examine grooved listening reed" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.6.11.action" "Listen to the grooved listening reed" "listen to grooved listening reed" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.6.11.north" "Head north toward Quiet Turn" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.6.11.south" "Head south toward Shards of Light" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,COURT>
        <CHOICE "bl.anchor.bl-lower-gate" "Explore Lower Gate" "down" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.anchor.bl-frost-trellis" "Explore Frost Trellis" "up" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,STORE>
        <CHOICE "bl.anchor.bl-damp-store-foot" "Explore Damp Store Foot" "down" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.anchor.bl-shelf-hatch" "Explore Shelf Hatch" "up" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,SPRING>
        <CHOICE "bl.anchor.bl-warming-hut" "Explore Warming Hut" "up" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,LANDING>
        <CHOICE "bl.anchor.bl-shards-of-light" "Explore Shards of Light" "up" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">)>>

;"Book state."

<GLOBAL FLOWING <>>
<GLOBAL WET-WICK <>>
<GLOBAL PATTERN-KNOWN <>>
<GLOBAL SPOUT-SEEN <>>
<GLOBAL LEAF-GROWN <>>

;"Reader choices."

<ROUTINE C-MOVE (ID LABEL CMD)
 <CHOICE .ID .LABEL .CMD ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">>
<ROUTINE SUGGEST-ACTIONS ()
 <BL-ROUNDS-CHOICES>
 <COND (<EQUAL? ,HERE ,COURT>
        <CHOICE "court.inspect" "Look at the roots around the bell" "examine root bell" ,CHOICE-INVESTIGATE 76>
        <CHOICE "court.listen" "Put your ear to the bell" "listen to root bell" ,CHOICE-INTERACT 45>
        <CHOICE "court.ring" "Answer the distant taps" "ring root bell" ,CHOICE-PROGRESS 93>
        <COND (<HELD? ,WICK>
               <CHOICE "court.fit" "Fit the wick into the bell" "put reed wick in root bell" ,CHOICE-EXPERIMENT 83>)
              (<IN? ,WICK ,BELL>
               <CHOICE "court.retrieve" "Pull the wick free again" "take reed wick" ,CHOICE-EXPERIMENT 40>)>
        <C-MOVE "court.store" "Go to the reed store" "east">
        <C-MOVE "court.spring" "Go to the spring walk" "north">)
       (<EQUAL? ,HERE ,STORE>
        <CHOICE "store.tile" "Study the pictures on the signal tile" "read signal tile" ,CHOICE-INVESTIGATE 97>
        <C-MOVE "store.court" "Return to the bell court" "west">)
       (<EQUAL? ,HERE ,SPRING>
        <CHOICE "spring.spout" "See where the spring water goes" "examine turning spout" ,CHOICE-INVESTIGATE 78>
        <CHOICE "spring.bowl" "Check the soaking bowl" "examine soaking bowl" ,CHOICE-INVESTIGATE 50>
        <COND (,SPOUT-SEEN
               <COND (,FLOWING
                      <CHOICE "spring.drain" "Turn the spout away from the bowl" "turn turning spout" ,CHOICE-EXPERIMENT 39>)
                     (T <CHOICE "spring.fill" "Turn the spout toward the bowl" "turn turning spout" ,CHOICE-PROGRESS 93>)>)>
        <COND (<AND <HELD? ,WICK> ,FLOWING <NOT ,WET-WICK>>
               <CHOICE "spring.soak" "Dip the wick in the spring water" "put reed wick in soaking bowl" ,CHOICE-PROGRESS 98>)>
        <C-MOVE "spring.court" "Return to the bell court" "south">
        <C-MOVE "spring.landing" "Go to the shutter landing" "east">)
       (<EQUAL? ,HERE ,LANDING>
        <CHOICE "landing.inspect" "Examine the frost shutter" "examine frost shutter" ,CHOICE-INVESTIGATE 74>
        <COND (<FSET? ,SHUTTER ,OPENBIT>
               <CHOICE "landing.close" "Shut out the fog again" "close frost shutter" ,CHOICE-EXPERIMENT 40>)
              (T <CHOICE "landing.open" "Open the shutter to the hollow" "open frost shutter" ,CHOICE-PROGRESS 94>)>
        <C-MOVE "landing.spring" "Go back to the spring walk" "west">)>
 <COND (<IN? ,WICK ,HERE>
        <CHOICE "wick.take" "Pick up the reed wick" "take reed wick" ,CHOICE-PROGRESS 91>)
       (<HELD? ,WICK>
        <CHOICE "wick.inspect" "Look at the wick you are carrying" "examine reed wick" ,CHOICE-INVESTIGATE 45>)>>

;"The launch has no audience requirement. Catching follows the position of
  the net at arrival, not the position when the leaf left the board."
<GLOBAL BL-TEST-LEAF-IN-FLIGHT <>>

<ROUTINE I-BL-PRACTICE-LEAF ()
 <DISABLE <INT I-BL-PRACTICE-LEAF>>
 <SETG BL-TEST-LEAF-IN-FLIGHT <>>
 <COND (,BL-KNIT-LANDING-NET-DONE
        <MOVE ,BL-RUSSET-LEAF ,BL-KNIT-LANDING-NET>
        <COND (<EQUAL? ,HERE ,BL-LEAF-CATCHER>
               <TELL CR "Thrup. The russet leaf flicks once and lies still on the white strand." CR> <RTRUE>)
              (<EQUAL? ,HERE ,BL-KNITTER-STEP>
               <TELL CR "The white cord twitches. Something light has landed in the net above you." CR> <RTRUE>)>)
       (T <MOVE ,BL-RUSSET-LEAF ,BL-SNAG-CORD>
          <COND (<EQUAL? ,HERE ,BL-SNAG-SHELF>
                 <TELL CR "A russet point pokes out of the fog, and the practice leaf hooks itself into the cord." CR> <RTRUE>)
                (<EQUAL? ,HERE ,BL-KNITTER-STEP>
                 <TELL CR "The dun cord gives a little tug from below. The white one stays slack." CR> <RTRUE>)>)>
 <RFALSE>>

<ROUTINE BL-LAUNCH-BOARD-F ()
 <COND (<VERB? EXAMINE>
        <TELL "There is room under the thumb catch for a leaf and no more. On the top edge, the varnish is rubbed to bare wood by fingers holding leaves in the draft.">
        <COND (<IN? ,BL-RUSSET-LEAF ,BL-LAUNCH-BOARD> <TELL " The russet practice leaf is clipped down here.">)>
        <CRLF> <RTRUE>)
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,BL-LAUNCH-BOARD>>
        <COND (<AND <EQUAL? ,PRSO ,BL-RUSSET-LEAF> <HELD? ,BL-RUSSET-LEAF>>
               <MOVE ,BL-RUSSET-LEAF ,BL-LAUNCH-BOARD>
               <TELL "You slide the leaf under the catch. The wide part of its stalk lodges neatly in the third dent." CR>)
              (T <TELL "The thumb catch is narrower than that. The board takes thin leaves, not ordinary things from your pocket." CR>)>
        <RTRUE>)>>

<ROUTINE BL-THUMB-CATCH-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The broad end is polished by thumbs much smaller than yours. Pressing it lifts a narrow tooth at the other end." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Pulling seats the tooth deeper. Press the broad end with your thumb to lift it." CR> <RTRUE>)
       (<VERB? PUSH>
        <COND (,BL-TEST-LEAF-IN-FLIGHT <TELL "It clicks against the empty board. The leaf is still in the air." CR>)
              (<NOT <IN? ,BL-RUSSET-LEAF ,BL-LAUNCH-BOARD>>
               <TELL "The catch clicks against bare wood. A leaf would have been gone before you lifted your thumb." CR>)
              (T <REMOVE ,BL-RUSSET-LEAF>
                 <SETG BL-TEST-LEAF-IN-FLIGHT T>
                 <ENABLE <QUEUE I-BL-PRACTICE-LEAF 6>>
                 <TELL "The catch lets go. The leaf’s broad stalk lifts first; a russet corner rises above the pots and vanishes into the fog." CR>)>
        <RTRUE>)>>

<ROUTINE BL-RUSSET-LEAF-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "This one is stitched from paper, with RUSSET on both sides. The little stitches along its thick stalk have survived more catches than you can count; no one could mistake it for a real message." CR> <RTRUE>)
       (<VERB? RUB> <TELL "The stitching feels like three little knots in a row. The leaf itself is thin enough to flex between them." CR> <RTRUE>)>>

<ROUTINE BL-SPLIT-RING-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (,BL-KNIT-LANDING-NET-DONE
               <TELL "The white cord is tight in the upper half of the ring. A leaf that stays level will catch in the net." CR>)
              (T <TELL "The white cord droops through the ring. If the net misses, the dun cord on the shelf will hold what drops." CR>)>
        <RTRUE>)
       (<VERB? RUB> <TELL "Someone has covered each broken end with wool, so the ring can wear out before a cord does." CR> <RTRUE>)>>

<ROUTINE BL-KNITTER-LINE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,BL-WHITE-LINE ,BL-DUN-LINE>> <RFALSE>)
       (<VERB? EXAMINE LISTEN MOVE RUB>
        <COND (<EQUAL? ,PRSO ,BL-WHITE-LINE>
               <COND (,BL-KNIT-LANDING-NET-DONE
                      <TELL "The white cord is taut. It carries a tremor down from the net without loosening it." CR>)
                     (T <TELL "The slack runs up through the ring. You would have to go up and raise the net itself to take it in." CR>)>)
              (<IN? ,BL-RUSSET-LEAF ,BL-SNAG-CORD>
               <TELL "The dun cord holds a little weight at its far end. The shelf below is close enough to climb down and see what caught." CR>)
              (T <TELL "A tug barely stirs the loops on the shelf below. The line is tied off there to catch anything the net misses." CR>)>
        <RTRUE>)>>

<ROUTINE BL-SNAG-CORD-F ()
 <COND (<VERB? EXAMINE SEARCH LOOK-INSIDE>
        <COND (<IN? ,BL-RUSSET-LEAF ,BL-SNAG-CORD>
               <TELL "A triangular corner sticks out between two loops. It is the russet practice leaf. Its stitches have held again." CR> <RTRUE>)
              (<FIRST? ,BL-SNAG-CORD> <RFALSE>)
              (T <TELL "Fog beads down the loose cord. Whatever falls from the wind slot would stop here without dropping over the edge." CR> <RTRUE>)>)
       (<VERB? RUB> <TELL "The dun wool is rough enough to snag paper without tearing it." CR> <RTRUE>)>>

;"The tapping walk: sound is an answer in its own right, not another ending gate."

<GLOBAL BL-TAP-PENDING <>>
<GLOBAL BL-TAP-ANSWERED <>>
<GLOBAL BL-TAP-HEARD <>>

<ROUTINE BL-HEEL-STONE-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <TELL "Two half soles have worn this stone smooth, toes pointing away from each other. This is where you stop so the person behind you can pass without pretending not to be afraid." CR> <RTRUE>)
       (<VERB? KNOCK>
        <TELL "Your nail makes a dry tick. The padded wall takes it before it can sail across the hollow." CR> <RTRUE>)>>

<ROUTINE BL-FELT-TONGUE-F ()
 <COND (<VERB? EXAMINE RUB>
        <TELL "The felt thins at the stitched end. A little pearwood dust is caught in the seam, as if someone took this out of a wooden socket and hung it up to dry." CR> <RTRUE>)
       (<VERB? SMELL>
        <TELL "It smells like a coat the instant you bring it in from cold air." CR> <RTRUE>)>>

<ROUTINE BL-TAP-BLOCK-F ()
 <COND (<AND <EQUAL? ,PRSI ,BL-TAP-BLOCK> <VERB? PUT PUT-ON>>
        <COND (<EQUAL? ,PRSO ,BL-FELT-TONGUE>
               <MOVE ,BL-FELT-TONGUE ,BL-TAP-BLOCK>
               <TELL "The stitched end fits under the edge. The low gap goes dark; the small reed holes still face out across the hollow." CR>)
              (T <TELL "That won't keep the deep gap quiet without blocking the thin reed holes. You leave it in your hand." CR>)>
        <RTRUE>)
       (<VERB? EXAMINE SEARCH>
        <TELL "Three thin holes point away from the village, and one deep gap opens behind you. ">
        <COND (<IN? ,BL-FELT-TONGUE ,BL-TAP-BLOCK> <TELL "Felt fills the deep gap. The thin holes are still open." CR>)
              (T <TELL "One edge of the empty socket is lined with old brown fibres." CR>)>
        <RTRUE>)
       (<VERB? KNOCK>
        <COND (,BL-TAP-PENDING
               <TELL "One knock is enough for now. The answer needs time to cross the hollow." CR>)
              (<NOT <IN? ,BL-FELT-TONGUE ,BL-TAP-BLOCK>>
               <TELL "One deep BONG comes back through the gap and into your own village. You put a hand over the empty socket. It needs something soft inside, not a harder knock." CR>)
              (T <SETG BL-TAP-PENDING T>
                 <ENABLE <QUEUE I-BL-QUIET-TAPPING 4>>
                 <TELL "You tap once on the block. Through the thin holes the reeds set it down as three little ticks. Behind you, the sleepers' window does not rattle." CR>)>
        <RTRUE>)>>

<ROUTINE BL-FIXED-REEDS-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Three reeds share one wooden shoe, but each is cut a little shorter than the last. A breath from one tap goes out in three parts." CR> <RTRUE>)
       (<VERB? LISTEN>
        <COND (,BL-TAP-PENDING <TELL "The last note has already left the mouth. Nothing is touching the reeds now." CR>)
              (T <TELL "Between notes they sound exactly like the wind." CR>)>
        <RTRUE>)>>

<ROUTINE BL-SLEEPERS-PANE-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <TELL "The cloth in the corner keeps the loose glass against its frame. On the other side someone is breathing softly enough to get halfway through a breath before you notice." CR> <RTRUE>)
       (<VERB? KNOCK>
        <TELL "You bring your knuckle almost to the glass and stop. This side is for keeping quiet, not for asking the other village to listen." CR> <RTRUE>)>>

<ROUTINE BL-SOUNDING-BOWL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The bowl lies on its side. It gathers what comes up the hollow without making a sound of its own." CR> <RTRUE>)
       (<VERB? LISTEN>
        <COND (,BL-TAP-PENDING <TELL "You hold still. Wind tries to make a note of its own, then gives up." CR>)
              (,BL-TAP-HEARD <TELL "The answer has stopped, but your ear remembers its place: a low note, right where the wind had left a gap." CR>)
              (,BL-TAP-ANSWERED <TELL "The bowl is quiet now. If you want to hear an answer, you can go back and tap again." CR>)
              (T <TELL "A drip from the roof is the only thing close enough to count." CR>)>
        <RTRUE>)>>

<ROUTINE I-BL-QUIET-TAPPING ()
 <COND (<NOT ,BL-TAP-PENDING> <RFALSE>)>
 <SETG BL-TAP-PENDING <>>
 <SETG BL-TAP-ANSWERED T>
 <COND (<EQUAL? ,HERE ,BL-WAITERS-LEDGE>
        <SETG BL-TAP-HEARD T>
        <TELL CR "The bowl gathers one low note from the far side. There is a laugh just behind it: a child's laugh, cut short on purpose. Someone over there is trying to be quiet, too." CR> <RTRUE>)
       (<EQUAL? ,HERE ,BL-REED-MOUTH ,BL-KNOCKING-ARCH>
        <SETG BL-TAP-HEARD T>
        <TELL CR "A low reply comes through the reeds, followed by the beginning of a laugh." CR> <RTRUE>)>
 <RFALSE>>

<SYNTAX SPLIT OBJECT = V-SPLIT-BREAD>
<SYNTAX BREAK OBJECT = V-SPLIT-BREAD>
<SYNTAX PASS OBJECT (HELD HAVE) WITH OBJECT = V-PASS-THROUGH>

<ROUTINE V-PASS-THROUGH ()
 <COND (<EQUAL? ,PRSI ,BL-SILL-WICKET>
        <PERFORM ,V?PUT-ON ,PRSO ,PRSI> <RTRUE>)
       (T <TELL "There is no place to pass anything through there." CR>)>>

<ROUTINE V-SPLIT-BREAD ()
 <TELL "You could try, but you'd only hurt your hands." CR>>

<ROUTINE BL-MOTHER-F ()
 <COND (<EQUAL? ,PRSI ,BL-MOTHER>
        <COND (<VERB? GIVE>
               <TELL "She shows you her white palms. “Leave it there a moment. I haven't finished cleaning up.”" CR>)
              (T <RFALSE>)>)
       (<VERB? HELLO TELL EXAMINE>
        <TELL "“I wish I'd baked it bigger,” she says, pushing the flour into a thin line. “The two of you can share it. Keep the crust for yourself. Don't tell Gran I said that. She'll insist she can still bite a walnut.”" CR>)>>

<ROUTINE BL-SUPPER-LOAF-F ()
 <COND (<VERB? DESTROY SPLIT-BREAD>
        <COND (<NOT <HELD? ,BL-SUPPER-LOAF>> <TELL "Pick up the loaf first; it's easier to break it with both hands." CR>)
              (T
               <REMOVE ,BL-SUPPER-LOAF>
               <MOVE ,BL-BREAD-TOPIC ,LOCAL-GLOBALS>
               <MOVE ,BL-LOAF-HEEL ,WINNER>
               <MOVE ,BL-LOAF-HEART ,WINNER>
               <TELL "The crust gives with a crack like a stick of dry chalk. You catch the soft middle in one hand and keep the crusty heel in the other." CR>)>)
       (<VERB? EXAMINE SMELL>
        <TELL "The ends are dark and crisp, but a little split on top lets warm steam out of the middle." CR>)
       (<VERB? EAT>
        <TELL "You could finish it in six bites. The thought of having to count all six makes you put off the first." CR>)>>

<ROUTINE BL-GRAN-VIEW-F (R)
 <COND (<NOT <EQUAL? .R ,M-LOOK>> <RFALSE>)
       (<EQUAL? ,HERE ,BL-PANTRY-WINDOW>
        <TELL "The sill has been worn flat by generations of elbows. Through a little open wicket you can ">
        <COND (<IN? ,BL-LOAF-HEART ,BL-GRAN>
               <TELL "see a sparrow checking the seams of Gran's boot for crumbs.">)
              (T <TELL "see the top of Gran's grey head; she's twisting a bootlace round a hole in her sock.">)>
        <TELL " The flour threshold is east." CR>)
       (T
        <COND (<IN? ,BL-LOAF-HEART ,BL-GRAN>
               <TELL "Gran has both boots on. She leans forward with her chin on her hand, watching a sparrow check the seams for crumbs.">)
              (T <TELL "Gran sits with one boot off. With each pull at the lace a pale toe pops out into the cold. She keeps tucking it back as if it belonged to someone else.">)>
        <TELL " You can climb up to the flour threshold or go south down a ramp." CR>)>>

<ROUTINE BL-BAKE-SHARE ()
 <COND (<EQUAL? ,HERE ,BL-PANTRY-WINDOW>
        <TELL "You lay the warm middle on the sill and push it far enough for Gran's fingers to find." CR>)>
 <MOVE ,BL-LOAF-HEART ,BL-GRAN>
 <FCLEAR ,BL-SUPPER-SPARROW ,INVISIBLE>
 <FCLEAR ,BL-SUPPER-CRUMBS ,INVISIBLE>
 <TELL "Gran stops tugging at her sock. “That bit'll do.” She eats it in little pinches and leaves the last one for a sparrow that's been watching her foot." CR>>

<ROUTINE BL-GRAN-F ()
 <COND (<EQUAL? ,PRSI ,BL-GRAN>
        <COND (<VERB? GIVE>
               <COND (<EQUAL? ,PRSO ,BL-LOAF-HEART> <BL-BAKE-SHARE>)
                     (<EQUAL? ,PRSO ,BL-SUPPER-LOAF>
                      <TELL "“Don't give me the whole thing. See where it burst in the oven? Break it there.”" CR>)
                     (<EQUAL? ,PRSO ,BL-LOAF-HEEL>
                      <TELL "Gran taps her gums. “I'd still be here at breakfast, trying to get through that.”" CR>)
                     (T <TELL "Gran holds up the boot she hasn't managed to put on yet. “Both hands spoken for.”" CR>)>)
              (T <RFALSE>)>)
       (<AND <VERB? TELL> <EQUAL? ,PRSI ,BL-SUPPER-LOAF ,BL-BREAD-TOPIC ,BL-LOAF-HEEL ,BL-LOAF-HEART>>
        <COND (<IN? ,BL-LOAF-HEART ,BL-GRAN>
               <TELL "Gran points to the three crumbs on her knee. “Ask the one with the feathers. Between us, we finished it.”" CR>)
              (T <TELL "“If it's got a soft bit in the middle, that'll do,” says Gran. “I won't hear of you giving up the good crust.”" CR>)>)
       (<VERB? HELLO TELL EXAMINE>
        <COND (<IN? ,BL-LOAF-HEART ,BL-GRAN>
               <TELL "“I did save you a bit,” she says. On her knee there are three crumbs and the faint mark of a sparrow's feet." CR>)
              (T <TELL "“Can you smell their bread up there?” she asks. “Don't tell me if you can't. I'd sooner keep on smelling it.”" CR>)>)>>

<ROUTINE BL-SILL-WICKET-F ()
 <COND (<EQUAL? ,PRSI ,BL-SILL-WICKET>
        <COND (<VERB? PUT PUT-ON>
               <COND (<EQUAL? ,PRSO ,BL-LOAF-HEART>
                      <BL-BAKE-SHARE>)
                     (<EQUAL? ,PRSO ,BL-SUPPER-LOAF>
                      <TELL "The whole loaf won't fit through the wicket. Gran puts up one finger and points to the split in the crust." CR>)
                     (T <TELL "Gran looks up, then goes back to picking at the knot. You keep what you're holding." CR>)>)
              (T <RFALSE>)>)
       (<VERB? EXAMINE LOOK-INSIDE LOOK-THROUGH>
        <TELL "An opening just wide enough for a hand keeps the stone wall between the cold and the flour." CR>)
       (<VERB? CLOSE>
        <TELL "There isn't a pane in it. Just wool worn smooth where sleeves have rubbed." CR>)>>

<ROUTINE BL-LOAF-HEEL-F ()
 <COND (<VERB? EAT> <REMOVE ,BL-LOAF-HEEL>
        <TELL "It goes crunch so sharply that you stop chewing to hear if anyone noticed. No one did." CR>)
       (<VERB? EXAMINE SMELL> <TELL "The black edge smells of a bit of toast you weren't meant to make." CR>)>>

<ROUTINE BL-LOAF-HEART-F ()
 <COND (<VERB? EAT>
        <TELL "You leave the soft part whole. Some things are nicer when someone else can have them." CR>)
       (<VERB? EXAMINE SMELL> <TELL "There is a little pocket of warm air where the dough rose against itself." CR>)>>

<ROUTINE BL-SUPPER-SPARROW-F ()
 <COND (<VERB? EXAMINE>
        <TELL "It holds its head sideways to see into the seam of Gran's boot. A pale crumb sticks to one side of its beak." CR>)
       (<VERB? LISTEN>
        <TELL "Its feet click on the boot buckle, then stop. It waits for you to be still." CR>)
       (<VERB? TAKE TOUCH>
        <TELL "The sparrow hops back to the toe of the boot, just beyond your fingers." CR>)>>

<ROUTINE BL-SUPPER-CRUMBS-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The crumbs on the knee of Gran's skirt are just big enough to cast shadows. The sparrow keeps an eye on all three." CR>)
       (<VERB? TAKE EAT>
        <TELL "Gran holds her knee quite still. Those crumbs are spoken for." CR>)>>
