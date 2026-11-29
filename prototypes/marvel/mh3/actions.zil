;"The projection is a stage trick; there are no stats, damage dice or clocks."
<SYNTAX SQUEEZE THROUGH OBJECT = V-THROUGH>
<SYNTAX TURN OBJECT = V-SPIN>
<SYNTAX ATTACK OBJECT (FIND ACTORBIT) (ON-GROUND IN-ROOM) = V-ATTACK>

<GLOBAL MW-LISTENED <>>
<GLOBAL MW-JOLTED <>>
<GLOBAL MW-PROP-FOUND <>>
<GLOBAL MW-FLAP-OPEN <>>
<GLOBAL MW-BLANK <>>
<GLOBAL MW-DARK <>>
<GLOBAL MW-DONE <>>

<ROUTINE V-VERSION ()
 <TELL "Murderworld!|The Unconvincing Battlefield|Standalone opening prototype" CR>>

<ROUTINE GO ()
 <V-VERSION> <CRLF>
 <SETG HERE ,MW-FIELD> <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER>
 <SETG VERBOSE T> <SETG LIT T> <MOVE ,WINNER ,HERE>
 <TELL "You wake with one hand stretched a yard away from the rest of you. You draw it back, finger by finger. Then comes the same noise you heard while you were out: a long, tinny cheer that ends in a cough." CR CR>
 <TELL D ,HERE CR>
 <V-LOOK> <MAIN-LOOP> <AGAIN>>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T))
 <COND (,MW-DONE <TELL "You have answered the call in the ducts." CR>)
       (,MW-DARK <TELL "The stage has stopped. Follow the gray duct hatch in the west wall." CR>)
       (T <TELL "The battlefield is still running." CR>)>>

<ROUTINE MW-FIELD-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,MW-DARK
               <TELL "This is a low room with seams in the floor. A goblin lies face down, its hands open. Where the western sky used to be, a gray duct hatch interrupts the wall.">
               <COND (<FSET? ,MW-HATCH ,OPENBIT> <TELL " Through it, the duct landing is west.">)>)
              (T <TELL "You stand on a plain in the middle of a battle. A goblin stamps forward; behind him, above a black castle gate, clouds tear themselves loose and slide past at exactly the same height.">)>
        <TELL " Sword Ridge is east; the ground runs north to the horizon." CR>
        <RTRUE>)>>

<ROUTINE MW-RIDGE-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,MW-DARK
               <TELL "The slope was only a pair of steps. An anvil and its glittering sword stand under low white light.">)
              (T <TELL "The cheering is loudest here. An anvil stands on the ridge with a jeweled sword stuck in it. Between bursts of noise, a booming voice tells you to take the sword. It repeats itself before you can answer.">)>
        <TELL " The battlefield is back to the west." CR>
        <RTRUE>)>>

<ROUTINE MW-HORIZON-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,MW-DARK <TELL "Now that the hills have disappeared, there is no pretending this wall goes on forever.">)
              (T <TELL "The hills end at a wall that has been painted the exact color of the sky.">)>
        <TELL " At shin height a round stage outlet breaks the wall.">
        <COND (<NOT ,MW-DARK> <TELL " An amber light keeps time along its rim.">)>
        <COND (,MW-FLAP-OPEN <TELL " The lifted scenery flap gives you a way west onto the service walk.">)
              (T <TELL " A scenery frame in the west wall has a loose flap, but the catch keeps it shut.">)>
        <TELL " The battlefield is south." CR> <RTRUE>)>>

<ROUTINE MW-SERVICE-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,MW-DARK <TELL "The wood stays quiet. A paper cue dial rests on BLANK.">)
              (,MW-BLANK <TELL "The cheer is gone, but you still feel the reel turning through the floor. A paper cue dial rests on BLANK.">)
              (T <TELL "The roar of the battlefield is a little rattle on this side of the wood. A paper cue dial buzzes against its stop.">)>
        <TELL " The scenery frame opens east to the false horizon from this side; the projector well is down." CR>
        <RTRUE>)>>

<ROUTINE MW-SERVICE-EAST ()
 <COND (<NOT ,MW-FLAP-OPEN>
        <SETG MW-FLAP-OPEN T>
        <TELL "You thumb the scenery catch into its raised notch on the way out." CR CR>)>
 ,MW-HORIZON>

<ROUTINE MW-RELAY-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK>
        <COND (,MW-DARK <TELL "A clear reel sits motionless behind its guard. The red cutout lever is down.">)
              (,MW-BLANK <TELL "A clear reel turns without throwing a picture. A white mark has appeared on the red cutout lever.">)
              (T <TELL "A clear reel turns under a red cutout lever. The reel makes a goblin, a hill, and two inches of sky on every turn.">)>
        <TELL " Up leads to the service walk." CR> <RTRUE>)>>

<ROUTINE MW-GOBLIN-F ()
 <COND (<VERB? EXAMINE SEARCH>
        <COND (,MW-DARK <TELL "The dent in its helmet is painted on. A stamp on the side says SCENE ONE, LEAD." CR>)
              (T <TELL "Its helmet has a dent over the left eye. So does the next helmet in the line. Between their feet runs a bright line that none of them crosses." CR>)>)
       (<VERB? ATTACK PUSH KICK MOVE>
        <COND (,MW-DARK <TELL "It slides an inch, with the surprising weight of a discarded prop." CR>)
              (T <TELL "The goblin drops. The next one puts a boot exactly where the first boot was. There is no last goblin; you need the machine that cues them." CR>)>)
       (<VERB? TELL HELLO LISTEN>
        <COND (,MW-DARK <TELL "The goblin has said its last line. The noise from the west wall is real, though." CR>)
              (T <TELL "The goblin gets halfway through a shriek and stops to let the cheer finish. Then they both begin again." CR>)>)>>

<ROUTINE MW-SKY-F ()
 <COND (<VERB? EXAMINE LOOK-BEHIND>
        <COND (,MW-DARK <TELL "The sky is an empty wall. You can still see the bright places the reel wore into its paint." CR>)
              (T <TELL "One cloud has a notch. You have watched that same notch pass the castle gate twice. Each time the gate falls on exactly the same crooked hinge." CR>)>)
       (<VERB? TOUCH RUB>
        <TELL "Your fingertips are against a very solid wall. The farthest cloud is no farther from you than the nearest one." CR>)>>

<ROUTINE MW-ANVIL-F ()
 <COND (<VERB? EXAMINE>
        <COND (,MW-PROP-FOUND <TELL "Its paint is worn where the prop wedge clips into the base." CR>)
              (T <TELL "The black paint is worn to brown wood. A little spring clip shows beneath the lip; there's something blue in it." CR>)>)
       (<VERB? SEARCH LOOK-UNDER>
        <COND (,MW-PROP-FOUND <TELL "The clip is empty now. The wedge is nothing to do with the sword." CR>)
              (T <SETG MW-PROP-FOUND T> <MOVE ,MW-WEDGE ,HERE>
                 <TELL "You slide a blue prop wedge out of the clip. It falls at your feet with a rubbery knock." CR>)>)
       (<VERB? PUSH MOVE KICK>
        <TELL "The anvil rocks and sounds hollow. It isn't something you could lift one-handed and throw." CR>)>>

<ROUTINE MW-SWORD-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The jewels are glass over hot little lights. A wire disappears from the hilt into the anvil. Somebody expects you to take this without looking at it." CR>)
       (<VERB? TAKE MOVE PUSH>
        <COND (,MW-DARK <TELL "The lights are off, but the hilt is still tethered to the anvil." CR>)
              (T <TELL "The hilt gives a nasty little buzz and springs back into its slot. It was a trap for the person who pulled, not for the goblins." CR>)>)
       (<VERB? LISTEN RUB>
        <TELL "The glitter is doing a much better job than the grip. A repeated tick comes from inside the pommel." CR>)>>

<ROUTINE MW-WEDGE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "A rubber triangle with a flat nose for a small scenery catch. In marker someone has written FRAME, NOT OUTLET." CR>)
       (<VERB? RUB>
        <TELL "Soft at the edge, stiff in the middle. It sticks better to plain wood than to you." CR>)>>

<ROUTINE MW-OUTLET-F ()
 <COND (<VERB? EXAMINE LOOK-INSIDE>
        <TELL "It looks nothing like an outlet back at the Baxter Building. This is a tiny round stage port with a second rim that flexes. You might be able to squeeze through. Its amber light has a rhythm." CR>)
       (<VERB? LISTEN>
        <SETG MW-LISTENED T>
        <COND (,MW-DARK <TELL "The little stage port is silent." CR>)
              (T <TELL "There are two short buzzes and a long quiet beat. You can time your stretch for that beat." CR>)>)
       (<VERB? THROUGH SQUEEZE>
        <COND (<OR ,MW-LISTENED ,MW-DARK> <TELL "You flatten yourself into a ribbon and slip past the rim in the quiet." CR CR>)
              (T <SETG MW-JOLTED T> <TELL "You stretch through the port just as it gives a sharp electric sting. Your fingers hum, but you come out whole on the other side." CR CR>)>
        <GOTO ,MW-SERVICE> <RTRUE>)
       (<VERB? RUB PUSH OPEN>
        <TELL "You draw back from the blinking rim. There's no button here to push; the amber pulse seems more useful observed from a distance." CR>)
       (<VERB? PUT>
        <TELL "The stage outlet is not a tool socket. The prop wedge belongs to the scenery frame." CR>)>>

<ROUTINE MW-FRAME-F ()
 <COND (<AND <VERB? PUT> <EQUAL? ,PRSI ,MW-FRAME>>
        <COND (<NOT <EQUAL? ,PRSO ,MW-WEDGE>>
               <TELL "There is a catch shaped for the blue prop wedge and no room to put anything else." CR>)
              (,MW-FLAP-OPEN
               <TELL "The catch is already holding. You can keep the wedge." CR>)
              (T <SETG MW-FLAP-OPEN T>
                 <TELL "The flat nose lifts the catch. It clicks into its open notch; you slide the wedge back out. The flap stays up." CR>)>)
       (<VERB? EXAMINE LOOK-BEHIND>
        <COND (,MW-FLAP-OPEN <TELL "The catch has locked in its raised notch. The stage and the service walk now connect freely here." CR>)
              (T <TELL "Past the loose canvas you can see the service walk. The spring catch has a triangular slot. A flat blue wedge would release it." CR>)>)
       (<VERB? OPEN MOVE THROUGH>
        <COND (,MW-FLAP-OPEN
               <COND (<VERB? THROUGH>
                      <COND (<EQUAL? ,HERE ,MW-SERVICE> <GOTO ,MW-HORIZON>) (T <GOTO ,MW-SERVICE>)>
                      <RTRUE>)
                     (T <TELL "The flap is already up." CR>)>)
              (<EQUAL? ,HERE ,MW-SERVICE>
               <SETG MW-FLAP-OPEN T>
               <TELL "From this side the catch is easy to thumb into its raised notch. The flap stays up." CR>)
              (T <TELL "You lift the flap a hand's width; the catch catches again. A small wedge would hold it while the spring seats." CR>)>)
       (<VERB? CLOSE>
        <COND (,MW-FLAP-OPEN <TELL "The catch is made to stay up until the scene resets. Better to leave yourself a way back." CR>)
              (T <TELL "It is already shut against the frame." CR>)>)>>

<ROUTINE MW-DIAL-F ()
 <COND (<VERB? EXAMINE READ>
        <COND (,MW-DARK <TELL "There is no power and the paper dial is still." CR>)
              (,MW-BLANK <TELL "The paper arrow sits on BLANK. The white mark beside the cutout lever should be visible below." CR>)
              (T <TELL "Two marks, PLAY and BLANK. A card taped to the dial says: BLANK before trying the cutout." CR>)>)
       (<VERB? SPIN TURN PUSH>
        <COND (,MW-DARK <TELL "The dial no longer draws any current." CR>)
              (,MW-BLANK <SETG MW-BLANK <>>
               <TELL "You turn back to PLAY. The terrible cheap applause comes straight back." CR>)
              (T <SETG MW-BLANK T>
                 <TELL "You turn the arrow to BLANK. The cheer breaks off before the cough. The cutout lever below is ready." CR>)>)>>

<ROUTINE MW-REEL-F ()
 <COND (<VERB? EXAMINE>
        <COND (,MW-DARK <TELL "On the motionless reel, a goblin, a hill and a scrap of sky all fit in a handprint." CR>)
              (T <TELL "The same three little shapes chase each other around the clear reel: goblin, hill, sky. Here is the battle, small enough to hold if it would stay still." CR>)>)
       (<VERB? TAKE PUSH MOVE>
        <TELL "A clear guard keeps you from the reel. The cutout lever is the stage's overrun stop." CR>)>>

<ROUTINE MW-CUTOUT-F ()
 <COND (<VERB? EXAMINE>
        <COND (,MW-DARK <TELL "The cutout is down. The reel won't spin again." CR>)
              (,MW-BLANK <TELL "A white patch shows: a signal that you can pull the lever now." CR>)
              (T <TELL "The lever is locked on PLAY. The paper cue dial on the service walk has a BLANK setting for this." CR>)>)
       (<VERB? MOVE PUSH>
        <COND (,MW-DARK <TELL "It is down already. Do not give the stage another chance." CR>)
              (<NOT ,MW-BLANK>
               <TELL "The handle returns by itself. Set the cue dial upstairs to BLANK before pulling the cutout." CR>)
              (T <SETG MW-DARK T> <FCLEAR ,MW-HATCH ,INVISIBLE>
                 <TELL "The projector gives one pop and goes dark. Beyond the frame, the painted sky vanishes. The goblins fold. No cheer follows them down. A gray hatch shows on the west wall of the former battlefield." CR>)>)>>

<ROUTINE MW-HATCH-F ()
 <COND (<VERB? EXAMINE LOOK-BEHIND>
        <TELL "A gray stage hatch with a real handle. The air from inside smells of cool metal, not gunpowder paint." CR>)
       (<VERB? OPEN>
        <COND (<FSET? ,MW-HATCH ,OPENBIT> <TELL "The hatch is already open." CR>)
              (T <FSET ,MW-HATCH ,OPENBIT> <TELL "It opens inward on quiet hinges. The landing beyond is to the west." CR>)>)
       (<VERB? CLOSE>
        <TELL "You leave it open. Whoever is behind the next door might need the way back." CR>)
       (<VERB? THROUGH>
        <COND (<NOT <FSET? ,MW-HATCH ,OPENBIT>> <TELL "The hatch is shut. Open it first." CR>)
              (<EQUAL? ,HERE ,MW-FIELD> <GOTO ,MW-DUCT> <RTRUE>)
              (T <GOTO ,MW-FIELD> <RTRUE>)>)>>

<ROUTINE MW-SIGNAL-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The signal grille faces two separate ducts. Beside it a little brass ring works the call. No recording reel is attached to this one." CR>)
       (<VERB? LISTEN>
        <TELL "Three taps come from a long way off. They don't begin again. Whoever made them is waiting." CR>)
       (<VERB? TELL HELLO>
        <TELL "Your name dwindles in the ducts. Try the brass ring beside the grille; the taps carried much farther." CR>)>>

<ROUTINE MW-RING-F ()
 <COND (<VERB? EXAMINE>
        <TELL "A plain pull ring that calls into the ducts. There is no applause switch on this side of the hatch." CR>)
       (<VERB? MOVE PUSH RING>
        <SETG MW-DONE T>
        <TELL "You answer three times. From far along the metal comes a single uncertain tap, and then another, closer. Now you know where to start looking for the others." CR>
        <COND (,MW-JOLTED <TELL "The tingling in your fingers has worn off enough for you to feel every tap." CR>)>
        <TELL CR "END OF THE OPENING: BEHIND THE SKY" CR>
        <FINISH>)>>
