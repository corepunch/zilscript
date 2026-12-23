<SYNTAX TAP OBJECT = V-KNOCK>
;"Showing a possession brings it into the conversation. Only GIVE offers it."
<SYNTAX SHOW OBJECT (HAVE) TO OBJECT (FIND ACTORBIT) (IN-ROOM) = V-SHOW>
<ROUTINE V-SHOW ()
 <COND (<AND <EQUAL? ,PRSI ,BL-GRAN ,BL-MOTHER> <EQUAL? ,PRSO ,WICK ,BL-SUPPER-LOAF ,BL-LOAF-HEEL ,BL-LOAF-HEART>>
        <PERFORM ,V?TELL ,PRSI ,PRSO>)
       (<FSET? ,PRSI ,ACTORBIT> <TELL "That draws little interest." CR>)
       (T <TELL "Who do you want to show it to?" CR>)>
 <RTRUE>>

<SYNTAX TURN OBJECT = V-SPIN>
<SYNTAX TURN ON OBJECT = V-SET-SPOUT-ON>
<SYNTAX TURN OFF OBJECT = V-SET-SPOUT-OFF>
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
<ROUTINE V-SOAK ()
 <COND (<NOT <EQUAL? ,PRSO ,WICK>> <TELL "There's no need to get that wet." CR>)
       (<NOT <HELD? ,WICK>> <TELL "You'd need to be holding the wick first." CR>)
       (<EQUAL? ,HERE ,SPRING> <PERFORM ,V?PUT ,WICK ,TROUGH> <RTRUE>)
       (T <TELL "There's no water here. The spring walk is the place for soaking things." CR>)>>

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
 <COND (<NOT ,PATTERN-KNOWN>
        <SHOW-HINT 1
           "The root bell is silent, and the dry roots curl away from its rim."
           "Something in the reed store explains its care."
           "There is a painted tile above the shelf in the reed store."
           "The three pictures on the signal tile show what makes a wooden bell answer.">)
       (<AND <NOT ,WET-WICK> <IN? ,WICK ,BELL>>
        <SHOW-HINT 2
           "The wick does not sound right in its place."
           "Water changes what a reed can do."
           "The loose end sticks out far enough for two fingers to get a grip."
           "The end of the wick still sticks out of the root. A dry wick cannot carry water into the wood.">)
       (<AND <NOT ,WET-WICK> <NOT <HELD? ,WICK>>>
        <SHOW-HINT 3
           "The first step of the tile picture shows something to hold."
           "The wick is waiting nearby."
           "The bundles are tied together. One short reed lies apart from them."
           "One reed on the shelf has been cut to a different shape from the bundles.">)
       (<AND <NOT ,WET-WICK> <NOT ,FLOWING>>
        <SHOW-HINT 4
           "The wick needs water, but the water is not running."
           "The spring walk has a brass spout."
           "The tap is the only part of the spout that moves."
           "The brass tap turns. Its spout ends just above the soaking bowl.">)
       (<NOT ,WET-WICK>
        <SHOW-HINT 5
           "The wick is dry and the water is running."
           "The soaking bowl catches the stream."
           "A few drops on one end leave the rest of the reed dry."
           "The bowl is just long enough for the whole reed wick.">)
       (<NOT <FSET? ,SHUTTER ,OPENBIT>>
        <SHOW-HINT 6
           "The leaves need somewhere to go."
           "The shutter landing has a frost shutter."
           "A thin line of daylight shows around the edge of the shutter."
           "Beyond the frost shutter, a breeze runs straight out into the hollow.">)
       (<NOT <IN? ,WICK ,BELL>>
        <SHOW-HINT 7
           "The bell is empty."
           "The wick is wet and ready."
           "One end of the wet reed is cut perfectly round."
           "The hole in the root is exactly as wide as the wet reed.">)
       (T
        <SHOW-HINT 8
           "Everything is in place."
           "The bell is ready."
           "The only thing missing from the last picture is the sound."
           "When the bell moves, water can rise out of the wick and a leaf can lift into the breeze.">)>>

<ROUTINE GO ()
 <V-VERSION> <CRLF>
 <SETG COMPACT-ROOM-LISTS T>
 <SETG HERE ,COURT> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <TELL "Three taps through the fog. The village across the hollow is waiting for an answer. The grown-ups left you in charge of the silent root bell." CR CR>
 <TELL D ,HERE CR>
 <V-LOOK> <MAIN-LOOP> <AGAIN>>

<ROUTINE COURT-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Fog beads on the court wall. The old root bell hangs low.">
        <COND (<IN? ,WICK ,BELL> <TELL " A wick hangs from a root.">)>
        <COND (,LEAF-GROWN <TELL " One pale leaf still clings to the rim.">)>
        <COND (<FSET? ,SHUTTER ,OPENBIT> <TELL " A draft stirs the roots.">)>
        <TELL " A low doorway opens east into the reed store. Spring Walk climbs north; the ash bakehouse is west." CR>
        <TELL "Ash drifts up from Lower Gate. Pale leaves catch the light on the roof above." CR>)>>
<ROUTINE STORE-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "The reed bundles smell like a field in August. A painted signal tile hangs over a shelf.">
        <TELL " The court is back west." CR>
        <TELL "The store foot is below, a leaf rail is above, and the knocking arch lies south." CR>)>>
<ROUTINE SPRING-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "A turning spout hangs above a soaking bowl.">
        <COND (,FLOWING <TELL " Water shakes in the bowl.">)
              (T <TELL " The bowl is dry. The brass tap sits crosswise to the pipe.">)>
        <TELL " The court is south, a green tile shelf lies west, and stone steps run east to the shutter." CR>
        <TELL "Water sounds from the path up to the warming hut." CR>)>>
<ROUTINE LANDING-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "Fog begins where the landing ends.">
        <COND (<FSET? ,SHUTTER ,OPENBIT>
               <TELL " Fog drifts through the open frost shutter.">)
              (T <TELL " A closed frost shutter faces the hollow.">)>
        <TELL " Stone steps descend west to Spring Walk." CR>)>>

<ROUTINE BL-COURT-LEAVES-F ()
 <COND (<AND <VERB? EXAMINE> ,LEAF-GROWN> <PERFORM ,V?EXAMINE ,BELL> <RTRUE>)
       (<VERB? EXAMINE> <TELL "The pale leaves on the roof catch the light high above the court." CR>)
       (<VERB? TAKE> <TELL "The leaves on the roof are out of reach." CR>)>>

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
       (<AND <VERB? PUT PUT-ON> <EQUAL? ,PRSI ,BELL>>
        <TELL "The hole is only a reed wide. You keep hold of it." CR>)
       (<VERB? RING>
        <COND (<NOT <IN? ,WICK ,BELL>> <TELL "Tuk. The wooden bell gives one dull knock that doesn't even reach the wall, and a pale root curls away like a dry finger. Ringing harder won't help. This bell will have to speak some other way." CR>)
              (<NOT ,WET-WICK> <TELL "The dry reed wick rattles in its hole. The wood is thirsty, not loose, and a dry wick has nothing to give it." CR>)
              (<AND <NOT <FSET? ,SHUTTER ,OPENBIT>> ,LEAF-GROWN>
               <TELL "The little leaf lifts, then slumps back against the rim. It needs a draft that reaches the hollow, not another ring." CR>)
              (<NOT <FSET? ,SHUTTER ,OPENBIT>>
               <SETG LEAF-GROWN T> <SCORE-UPD 10>
               <TELL "Water climbs up the wet wick into the wood, and with a soft rustle a tiny pale leaf unfolds on the rim. It leans away toward the hollow, then stops and droops. Something square is holding the fog in, and the leaf has nowhere to go." CR>)
              (T <SCORE-UPD 10> <TELL "The bell makes no sound at all. ">
                 <COND (,LEAF-GROWN <TELL "The drooping leaf lifts into the draft. Two more uncurl beside it.">)
                       (T <TELL "Water climbs the wet wick and three small leaves uncurl from the rim.">)>
                 <TELL " All three let go and sail through the shutter. The first turns its white side up, then the second, then the third. You wait until your fingers go cold. Then, in the far fog, three white leaves turn over in answer. Someone has been standing out in the cold with you this whole time." CR CR>
                 <COND (<IN? ,BL-LOAF-HEART ,BL-GRAN>
                        <TELL "A fourth speck comes back through the fog. For a moment you mistake it for another leaf. Then the sparrow lands on your shoe." CR CR>)>
                 <COND (,BL-TAP-HEARD <TELL "You think of the laugh the bowl caught and how quickly it went quiet again. You wave instead of calling." CR CR>)>
                 <TELL "THE END -- THREE LEAVES FOR YES" CR>
                 <FINISH> <RTRUE>)>)
       (<AND <VERB? RUB> ,WET-WICK <IN? ,WICK ,BELL>>
        <TELL "The root swells under your thumb. A bead of water runs up your nail, the wrong way for a drop to go." CR>)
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
       (<AND <VERB? TAKE> <NOT <FSET? ,WICK ,TOUCHBIT>> <NOT <HELD? ,WICK>>>
        <COND (<EQUAL? <ITAKE> T> <TELL "You pick up the reed wick. The stem is hollow, and one end has been cut to fit the round hole in the root bell." CR>)> <RTRUE>)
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
        <COND (<NOT ,PATTERN-KNOWN> <SCORE-UPD 5>)>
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
<ROUTINE V-SET-SPOUT-ON ()
 <COND (<NOT <EQUAL? ,PRSO ,SPOUT>> <TELL "There is no tap there." CR>)
       (,FLOWING <TELL "Water is already running into the bowl." CR>)
       (T <PERFORM ,V?SPIN ,SPOUT> <RTRUE>)>>
<ROUTINE V-SET-SPOUT-OFF ()
 <COND (<NOT <EQUAL? ,PRSO ,SPOUT>> <TELL "There is no tap there." CR>)
       (<NOT ,FLOWING> <TELL "The bowl is already dry." CR>)
       (T <PERFORM ,V?SPIN ,SPOUT> <RTRUE>)>>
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
        <COND (,FLOWING <COND (<NOT ,WET-WICK> <SCORE-UPD 5>)> <SETG WET-WICK T> <TELL "You dip the reed wick in the water. It goes dark from one end to the other as it drinks. You lift it out before it can float away." CR>)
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
              (T <TELL "The bowl is dry. The brass tap sits crosswise to the pipe. There's nothing in it to drink." CR>)>)
       (<AND <VERB? TAKE MOVE> <EQUAL? ,PRSO ,TROUGH>>
        <TELL "The bowl is carved right out of the rock. It isn't going anywhere." CR>)>>
<ROUTINE SHUTTER-F ()
 <COND (<VERB? EXAMINE>
        <COND (<FSET? ,SHUTTER ,OPENBIT> <TELL "Fog moves through the open square. Far out beyond it, the neighbors have lit a lamp." CR>)
              (T <TELL "The shutter keeps the frost out in winter. It's held shut by a wooden peg that you can lift from this side." CR>)>)
       (<OR <VERB? OPEN> <AND <VERB? RAISE MOVE> <NOT <FSET? ,SHUTTER ,OPENBIT>>>>
        <COND (<FSET? ,SHUTTER ,OPENBIT> <TELL "It's already open." CR>)
              (T <COND (<NOT ,BL-SHUTTER-SCORED> <SETG BL-SHUTTER-SCORED T> <SCORE-UPD 5>)> <FSET ,SHUTTER ,OPENBIT> <TELL "You lift the peg and swing the shutter open. Fog comes in as quietly as a cat." CR>)>)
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
 <COND (<VERB? SHOW> <TELL "The fog hides even the roof opposite. They can hear the reeds, but they can't see what you're holding." CR>)
       (<VERB? TELL HELLO> <TELL "Your voice dies in the fog. Three taps come back across the hollow, as clear as the notes of the root bell." CR>)
       (<VERB? EXAMINE>
        <TELL "Below the village the hill drops away into a wide hollow, filled to the brim with fog. The other village is somewhere on the far side, close enough to hear but much too far to shout to.">
        <COND (<AND <EQUAL? ,HERE ,LANDING> <FSET? ,SHUTTER ,OPENBIT>> <TELL " Through the open shutter you can see a small lamp glowing over there.">)>
        <CRLF>)
       (<VERB? LISTEN>
        <TELL "From across the hollow come three soft taps: tap, tap, tap. They are still waiting for an answer." CR>)
       (<VERB? YELL>
        <TELL "You call out, but the fog swallows your voice before it gets anywhere." CR>)>>
<ROUTINE COURT-YARD-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Round grey cobbles, green with moss between them, and a low stone wall all around. One cobble rocks with a tiny clack. The yard is just big enough for the whole village to stand in when the bell is rung, though today it's only you." CR>)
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
    <TELL "Score: " N ,SCORE " of " N ,SCORE-MAX " points, in " N ,MOVES>
    <COND (<1? ,MOVES> <TELL " move.">) (T <TELL " moves.">)>
    <CRLF>
    <TELL "Rank: " <GET ,RANKINGS <+ </ ,SCORE 18> 1>> "." CR>
    ,SCORE>

;"Optional field routes."

;"Adventure-specific optional routes. Each repair is monotone and cannot make the original route unwinnable."
<GLOBAL SCORE-MAX 73>
<GLOBAL RANKINGS
    <LTABLE "Fog Listener"
         "Reed Apprentice"
         "Spring Walker"
         "Bell Mender"
         "Fog Breaker">>

<GLOBAL BL-SHUTTER-SCORED <>>

<GLOBAL HINT-KEY 0>
<GLOBAL HINT-LEVEL 0>

<ROUTINE BL-OVEN-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE SEARCH>
        <TELL "Warm ash lies behind the brick. The iron peel rests across the mouth of the oven." CR>)
       (<VERB? TAKE MOVE> <TELL "The oven is built into the stone wall." CR>)>>

<ROUTINE BL-IRON-PEEL-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-IRON-PEEL> <TELL "Without the brick, the opening is big enough to let in enough fog to put the flame out." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,BL-IRON-PEEL>
        <TELL "The end lifts; one dull orange stripe comes back into the brick." CR> <RTRUE>)>>

<GLOBAL BL-GREEN-TILE-DONE <>>
<GLOBAL BL-FOLDED-TEST-LEAF-DONE <>>
<GLOBAL BL-KNIT-LANDING-NET-DONE <>>
<GLOBAL BL-NET-SCORED <>>
<GLOBAL BL-LEAF-CAUGHT <>>

<ROUTINE BL-GREEN-TILE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-GREEN-TILE> <TELL "Leaf sides are marked Pale for Answer and Green for Wait. Hold each edge in the same wind before moving a leaf one way or the other." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,BL-GREEN-TILE>
        <COND (,BL-GREEN-TILE-DONE <TELL "It is already set. ">) (T <SETG BL-GREEN-TILE-DONE T> <SCORE-UPD 2>)>
        <TELL "The old mark means answer with the white underside facing the hollow. That is how you tell it from a leaf that fell on its own." CR> <RTRUE>)>>

<ROUTINE BL-PRACTICE-RAIL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "Three clips move sideways on a low wooden rail. The thinnest one just clears a leaf's stalk; the other two would keep it from turning." CR> <RTRUE>)
       (<VERB? CROSS>
        <TELL "You step over the rail. Each clip makes a little shadow on the tiles. Nothing here is high enough to climb." CR> <RTRUE>)
       (<VERB? TAKE MOVE>
        <TELL "The rail is pegged into the tiles. Only the clips can move along it." CR> <RTRUE>)>>

<ROUTINE BL-FOLDED-TEST-LEAF-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-FOLDED-TEST-LEAF> <TELL "One side is pale, the other dark. A crease keeps the leaf curled against the wind." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,BL-FOLDED-TEST-LEAF>
        <COND (<NOT ,BL-GREEN-TILE-DONE> <TELL "You turn it, but it falls wrong. Without knowing which side to show, one guess looks like another." CR> <RTRUE>)>
        <COND (,BL-FOLDED-TEST-LEAF-DONE <TELL "It is already set. ">) (T <SETG BL-FOLDED-TEST-LEAF-DONE T> <SCORE-UPD 2>)>
        <TELL "The folded leaf turns once, pale-side-up, and travels half a rail's length before dropping softly." CR> <RTRUE>)>>

<ROUTINE BL-KNIT-LANDING-NET-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-KNIT-LANDING-NET> <TELL "Windblown leaves tumble over the net. Pale-side-up answers stick in the white strand if you raise it after the practice leaf behaves.">
        <COND (,BL-KNIT-LANDING-NET-DONE <TELL " The white strand is up, straight across the draft.">)
              (T <TELL " The strand is folded down. Anything coming through now would drop to the snag shelf.">)>
        <CRLF> <RTRUE>)
       (<VERB? LOWER>
        <COND (,BL-KNIT-LANDING-NET-DONE
               <SETG BL-KNIT-LANDING-NET-DONE <>>
               <TELL "The white strand folds down. Now there's nothing between the wind slot and the snag shelf." CR>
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
        <COND (<NOT ,BL-FOLDED-TEST-LEAF-DONE> <TELL "The strand lies slack. Something needs to prove what the wind can carry before the catcher is worth raising." CR> <RTRUE>)>
        <COND (,BL-KNIT-LANDING-NET-DONE
               <TELL "It is already set. The white strand stays taut." CR> <RTRUE>)>
        <SETG BL-KNIT-LANDING-NET-DONE T>
        <COND (,BL-NET-SCORED
               <TELL "The white strand tightens again. This time your fingers find the right knot without looking." CR>
               <RTRUE>)>
        <SETG BL-NET-SCORED T> <SCORE-UPD 2>
        <TELL "The dummy floats flat onto the strand. It would be easy to pinch a real answer without tearing it." CR> <RTRUE>)>>

<GLOBAL BL-BROWN-BINDING-DONE <>>

<ROUTINE BL-BOOT-SCRAPER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-BOOT-SCRAPER> <TELL "The upper teeth remain clean. Mud stopped washing over this step when the slips stopped trying to go too deep." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,BL-BOOT-SCRAPER>
        <TELL "Your finger comes away with a thin strip of transparent green." CR> <RTRUE>)>>

<ROUTINE BL-BROWN-BINDING-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-BROWN-BINDING> <TELL "A soft sleeve of brown cloth, loose enough to slip over a wet stalk without pinching." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,BL-BROWN-BINDING>
        <COND (,BL-BROWN-BINDING-DONE <TELL "It is already set. ">) (T <SETG BL-BROWN-BINDING-DONE T> <SCORE-UPD 2>)>
        <TELL "You pull the sleeve over the raised end. The stalk bends and goes straight again without a click." CR> <RTRUE>)>>

<ROUTINE BL-SMALL-THERMOMETER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,BL-SMALL-THERMOMETER> <TELL "Blue below the stone means freeze. Red in the water is shallow sunlight, not enough heat to loosen a knot in a pipe." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,BL-SMALL-THERMOMETER>
        <TELL "The little red thread stops exactly at the dividing line." CR> <RTRUE>)>>

<ROUTINE BL-ROUNDS-CHOICES ()
 <COND
       (<EQUAL? ,HERE ,BL-ASH-BAKEHOUSE>
        <CHOICE "bl.1.2.inspect" "Look closely at the iron peel" "examine iron peel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.1.2.action" "Lift the iron peel" "lift iron peel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.1.2.west" "Head west toward Kneading Room" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-GREEN-TILE-SHELF>
        <CHOICE "bl.2.2.inspect" "Look closely at the green tile" "examine green tile" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.2.action" "Read the green tile" "read green tile" ,CHOICE-EXPERIMENT 86>)
       (<EQUAL? ,HERE ,BL-PRACTICE-LEAF-RAIL>
        <CHOICE "bl.2.6.inspect" "Look closely at the folded test leaf" "examine folded test leaf" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.6.action" "Turn the folded test leaf" "turn folded test leaf" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.6.east" "Head east toward Wind Slot" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-LEAF-CATCHER>
        <CHOICE "bl.2.9.inspect" "Look closely at the knit landing net" "examine knit landing net" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.2.9.action" "Raise the knit landing net" "raise knit landing net" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.2.9.down" "Head down toward Knitter's Step" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-DAMP-STORE-FOOT>
        <CHOICE "bl.3.1.inspect" "Look closely at the boot scraper" "examine boot scraper" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.1.action" "Rub the boot scraper" "rub boot scraper" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.1.north" "Head north toward Sleeve Rack" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "bl.3.1.up" "Head up toward Reed Store" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-SLEEVE-RACK>
        <CHOICE "bl.3.6.inspect" "Look closely at the brown binding" "examine brown binding" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.3.6.action" "Pull the brown binding" "pull brown binding" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.3.6.south" "Head south toward Damp Store Foot" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,BL-WARMING-HUT>
        <CHOICE "bl.5.1.inspect" "Look closely at the small thermometer" "examine small thermometer" ,CHOICE-INVESTIGATE 92>
        <CHOICE "bl.5.1.action" "Read the small thermometer" "read small thermometer" ,CHOICE-EXPERIMENT 86>
        <CHOICE "bl.5.1.down" "Head down toward Spring Walk" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,STORE>
        <CHOICE "bl.anchor.bl-damp-store-foot" "Explore Damp Store Foot" "down" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,SPRING>
        <CHOICE "bl.anchor.bl-warming-hut" "Explore Warming Hut" "up" ,CHOICE-RETURN 54> <CHOICE-DETAILS "group" "move">)>>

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
        <COND (<NOT ,BL-LEAF-CAUGHT> <SETG BL-LEAF-CAUGHT T> <SCORE-UPD 10>)>
        <COND (<EQUAL? ,HERE ,BL-LEAF-CATCHER>
               <TELL CR "Thrup. The russet leaf flicks once and lies still on the white strand." CR> <RTRUE>)
              (<EQUAL? ,HERE ,BL-KNITTER-STEP>
               <TELL CR "The white cord twitches. Something light has landed in the net above you." CR> <RTRUE>)>)
       (T
        <MOVE ,BL-RUSSET-LEAF ,BL-KNITTER-STEP>
        <COND (<EQUAL? ,HERE ,BL-KNITTER-STEP>
               <TELL CR "The russet leaf lands among the cords at your feet. You can pick it up and try again." CR> <RTRUE>)>)>
 <RFALSE>>

<ROUTINE BL-LAUNCH-BOARD-F ()
 <COND (<VERB? EXAMINE>
        <TELL "There is room under the thumb catch for a leaf and no more. Three fingernail dents mark the edge where children held leaves in the draft.">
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
                 <TELL "The catch lets go. The leaf's broad stalk lifts first; a russet corner rises above the pots and vanishes into the fog." CR>)>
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
              (T <TELL "A tug barely stirs the loops. The line is tied off to catch anything the net misses." CR>)>
        <RTRUE>)>>

;"The tapping walk: sound is an answer in its own right, not another ending gate."

<GLOBAL BL-TAP-PENDING <>>
<GLOBAL BL-TAP-ANSWERED <>>
<GLOBAL BL-TAP-HEARD <>>

<ROUTINE BL-DRY-CUBBY-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <COND (<IN? ,BL-FELT-TONGUE ,HERE> <TELL "A stitched felt tongue hangs from a peg under the low roof.">)
              (T <TELL "A dark stripe of dry wood shows where the felt hung.">)>
        <TELL " The Knocking Arch is north, the warming hut west." CR>)>>

<ROUTINE BL-FELT-TONGUE-F ()
 <COND (<VERB? DROP>
        <COND (<EQUAL? ,HERE ,BL-DRY-CUBBY> <FSET ,BL-FELT-TONGUE ,NDESCBIT>)
              (T <FCLEAR ,BL-FELT-TONGUE ,NDESCBIT>)>
        <RFALSE>)
       (<VERB? EXAMINE RUB>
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

<ROUTINE I-BL-QUIET-TAPPING ()
 <COND (<NOT ,BL-TAP-PENDING> <RFALSE>)>
 <SETG BL-TAP-PENDING <>>
 <SETG BL-TAP-ANSWERED T>
 <COND (<EQUAL? ,HERE ,BL-KNOCKING-ARCH>
        <COND (<NOT ,BL-TAP-HEARD> <SETG BL-TAP-HEARD T> <SCORE-UPD 10>)>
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
       (<AND <VERB? TELL> <EQUAL? ,PRSI ,WICK ,BELL>>
        <TELL "“Gran grew up with that bell. She can see the wick from the pantry window.”" CR>)
       (<AND <VERB? TELL> <EQUAL? ,PRSI ,BL-GRAN>>
        <TELL "“She can hardly manage the crust now. See where the loaf split as it rose?”" CR>)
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
        <TELL " The flour threshold is east." CR>)>>

<ROUTINE BL-BAKE-SHARE ()
 <COND (<EQUAL? ,HERE ,BL-PANTRY-WINDOW>
        <TELL "You lay the warm middle on the sill and push it far enough for Gran's fingers to find." CR>)>
 <COND (<NOT <FSET? ,BL-LOAF-HEART ,INVISIBLE>> <SCORE-UPD 10>)>
 <MOVE ,BL-LOAF-HEART ,BL-GRAN>
 <FSET ,BL-LOAF-HEART ,INVISIBLE>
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
       (<AND <VERB? TELL> <EQUAL? ,PRSI ,WICK ,BELL>>
        <COND (,WET-WICK <TELL "“See how dark the reed is, right to the tip? That's the end that fits the hole in the root.”" CR>)
              (T <TELL "“A dry reed is just a straw. When it drinks from the trough, it goes dark right to the tip.”" CR>)>)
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
