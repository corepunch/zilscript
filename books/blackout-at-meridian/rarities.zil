;"Unusual portable objects and their actions."

<OBJECT MD-INSULATED-LINK (IN MD-SUPPLY-CABINET) (DESC "insulated link")
 (SYNONYM LINK CONNECTOR) (ADJECTIVE INSULATED CLINIC)
 (FLAGS TAKEBIT) (ACTION MD-INSULATED-LINK-F)>

<OBJECT MD-BUFFER-CELL (IN MD-BATTERY-LOCKER) (DESC "buffer cell")
 (SYNONYM CELL BATTERY) (ADJECTIVE BUFFER MARKET)
 (FLAGS TAKEBIT) (ACTION MD-BUFFER-CELL-F)>

<OBJECT MD-X-STAMP (IN MD-X-DROWNED-READING-ROOM) (DESC "return stamp")
 (SYNONYM STAMP DATER) (ADJECTIVE RETURN)
 (FLAGS TAKEBIT) (INTERACTIONS "PUT-ON:MD-X-TALLY")
 (ACTION MD-X-STAMP-F)>

<OBJECT MD-X-PAPERWEIGHT (IN MD-X-INVOICE-BRIDGE) (DESC "brass paperweight")
 (SYNONYM PAPERWEIGHT WEIGHT) (ADJECTIVE BRASS)
 (FLAGS TAKEBIT) (INTERACTIONS "PUT-ON:MD-X-CLOTH")
 (ACTION MD-X-PAPERWEIGHT-F)>

<ROUTINE MD-INSULATED-LINK-F ()
 <COND (<AND <VERB? TAKE> <IN? ,MD-INSULATED-LINK ,MD-BOOSTER-MOUNT>>
        <TELL "The clinic link is part of the live feed. Leave it seated." CR>)
       (<VERB? EXAMINE> <TELL "It carries a clinic stamp. The Heights booster mount takes a link with that stamp." CR>)>>

<ROUTINE MD-BUFFER-CELL-F ()
 <COND (<AND <VERB? TAKE> <IN? ,MD-BUFFER-CELL ,MD-BUFFER-SOCKET>>
        <TELL "The cell is holding a load. Leave it seated." CR>)
       (<VERB? EXAMINE> <TELL "The cell can hold a load while the feed is switched. The Heights accumulator hall has its matching socket." CR>)>>

<ROUTINE MD-X-STAMP-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-STAMP>> <RFALSE>)
       (<AND <VERB? PUT-ON> <EQUAL? ,PRSI ,MD-X-TALLY>>
        <COND (<IN? ,MD-X-STAMP ,WINNER>
               <MOVE ,MD-X-STAMP ,MD-X-TALLY> <TELL "You seat the return stamp in the slot and leave an impression on the first arrival slip. The shelter crew can mark its slips with this tomorrow." CR>)
              (T <TELL "Pick it up first." CR>)>)
       (<VERB? EXAMINE> <TELL "The return stamp has a permanent blot beneath the letter R. Its base fits the slot in the shelter tally tray." CR>)
       (<VERB? PUSH> <TELL "It prints tomorrow's date in two little puddles." CR>)
       (<VERB? SMELL> <TELL "The pad smells of ink, rubber and a little river water." CR>)>>

<ROUTINE MD-X-PAPERWEIGHT-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-X-PAPERWEIGHT>> <RFALSE>)
       (<AND <VERB? PUT-ON> <EQUAL? ,PRSI ,MD-X-CLOTH>>
        <COND (<IN? ,MD-X-PAPERWEIGHT ,WINNER>
               <MOVE ,MD-X-PAPERWEIGHT ,MD-X-CLOTH> <TELL "You set the brass pear on the cloth. It no longer flaps over the crossing, and the galley can keep its small paper stars." CR>)
              (T <TELL "Pick it up first." CR>)>)
       (<VERB? EXAMINE> <TELL "A pear-shaped weight keeps the blank pages from turning. It looks heavy enough to hold down the frost cloth in the cold gallery." CR>)
       (<VERB? PUSH> <TELL "It rolls half a revolution and stays there. The new pages do not move." CR>)
       (<VERB? RUB> <TELL "You polish one thumb-sized patch. The pear looks almost ripe again." CR>)>>

<OBJECT MD-COAT-CLAIM (IN MD-DRYING-BRIDGE) (DESC "coat claim")
 (SYNONYM CLAIM TICKET SLIP) (ADJECTIVE COAT WET BLUE PAPER)
 (FLAGS TAKEBIT READBIT) (SIZE 1) (ACTION MD-COAT-CLAIM-F) (DESCFCN MD-COAT-CLAIM-F)>

<ROUTINE MD-COAT-CLAIM-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<NOT <FSET? ,MD-COAT-CLAIM ,TOUCHBIT>>
               <TELL "A blue " D ,MD-COAT-CLAIM " clings to the boards beneath " THE ,MD-WET-CLOTHESLINE "." CR>)>)
       (.CONTEXT <RFALSE>)
       (<NOT <EQUAL? ,PRSO ,MD-COAT-CLAIM>> <RFALSE>)
       (<VERB? READ EXAMINE>
        <COND (,MD-CLAIM-DRY
               <TELL "Blue coat, RED BUTTON. Below it, in a different hand: HE CAN WAIT INSIDE." CR>)
              (T <TELL "The blue paper is wet enough to take your fingerprint. You can read 'coat', but the identifying words have sunk into the dark patch." CR>)>)
       (<AND <VERB? RUB> <NOT ,MD-CLAIM-DRY>>
        <TELL "The paper rolls into a soft bead at the edge. You stop before you rub out anybody's claim." CR>)>>

<OBJECT MD-CAGE-PIN (IN MD-PIN-LOCKER) (DESC "retaining pin")
 (SYNONYM PIN PEG) (ADJECTIVE RETAINING STEEL)
 (FLAGS TAKEBIT) (SIZE 2) (ACTION MD-CAGE-PIN-F) (DESCFCN MD-CAGE-PIN-F)>

<OBJECT MD-CHALK-TUBE (IN MD-TOOL-CUP) (DESC "chalk tube")
 (SYNONYM TUBE CHALK CARRIER) (ADJECTIVE CHALK WHITE)
 (FLAGS TAKEBIT) (SIZE 1) (ACTION MD-CHALK-TUBE-F)>

<ROUTINE MD-CAGE-PIN-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<NOT <FSET? ,MD-CAGE-PIN ,TOUCHBIT>>
               <TELL "A steel " D ,MD-CAGE-PIN " hangs against a chalk outline." CR>)>)
       (.CONTEXT <RFALSE>)
       (<AND <EQUAL? ,PRSO ,MD-CAGE-PIN> <VERB? EXAMINE>>
        <TELL "The steel is polished bright along two short bands. A ring on the end is wide enough for one gloved finger." CR>)
       (<AND <EQUAL? ,PRSO ,MD-CAGE-PIN> <VERB? TAKE>
             <IN? ,MD-CAGE-PIN ,MD-CAGE-KEEPER> <NOT <0? ,MD-CAGE-PHASE>>>
        <TELL "Salma shakes her head. Leave the keeper pinned while the cradle is moving." CR>)>>

<ROUTINE MD-CHALK-TUBE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The tube keeps a narrow stick of surveyor's chalk dry. A flat spot on one side would keep it from rolling on the upper survey bench." CR>)
       (<VERB? RUB SHAKE>
        <TELL "You hear one dry click. The chalk is intact." CR>)>>

<OBJECT MD-PRACTICE-BELL (IN MD-BELL-BENCH) (DESC "practice bell")
 (SYNONYM BELL CHIME) (ADJECTIVE PRACTICE LITTLE BRASS)
 (FLAGS TAKEBIT CONTBIT OPENBIT) (SIZE 4) (CAPACITY 3)
 (ACTION MD-PRACTICE-BELL-F)>

<OBJECT MD-FELT-PAD (IN MD-FELT-CUPBOARD) (DESC "felt pad")
 (SYNONYM PAD FELT CRESCENT) (ADJECTIVE FELT GREY GRAY)
 (FLAGS TAKEBIT) (SIZE 1) (ACTION MD-FELT-PAD-F)>

<ROUTINE MD-FELT-PAD-F ()
 <COND (<AND <EQUAL? ,PRSO ,MD-FELT-PAD> <VERB? EXAMINE TOUCH RUB>>
        <TELL "It's a crescent of felt with just enough spring to hold under the rim of a little bell." CR>)>>

<ROUTINE MD-PRACTICE-BELL-F ()
 <COND (<AND <EQUAL? ,PRSI ,MD-PRACTICE-BELL> <VERB? PUT PUT-ON>>
        <COND (<NOT <EQUAL? ,PRSO ,MD-FELT-PAD>>
               <TELL "There is room only for a felt crescent against the rim, not for " THE ,PRSO ,PERIOD>)
              (T <MOVE ,PRSO ,PRSI>
                 <TELL "The felt pad flexes around the rim. The tongue can still swing, but it won't strike bare brass." CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-PRACTICE-BELL> <VERB? EXAMINE SEARCH LOOK-INSIDE>>
        <COND (<IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>
               <TELL "The grey felt lies snug under the rim, clear of the tongue." CR>)
              (T <TELL "The bare rim is worn in a crescent where the tongue strikes. It has just enough room under its lip for a pad." CR>)>
        <MD-NOTICE-PRACTICE-BELL> <RTRUE>)
       (<AND <EQUAL? ,PRSO ,MD-PRACTICE-BELL> <VERB? RING KNOCK SHAKE>>
        <COND (<NOT <IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>>
               <TELL "A thin, sharp note stays in your ears longer than it stays in " THE ,HERE ,PERIOD>
               <COND (<EQUAL? ,HERE ,MD-REHEARSAL-TURN ,MD-COMMON-LANDING>
                      <TELL "Mina stops walking, without looking round." CR>)>)
              (<EQUAL? ,HERE ,MD-REHEARSAL-TURN>
               <COND (<NOT ,MD-PRACTICE-HEARD>
                      <SETG MD-PRACTICE-HEARD T>
                      <TELL "There is one low note. After it you hear a left foot, a right foot and Mina saying “I'm still here” from the landing." CR>)
                     (T <TELL "One soft note comes through the curtain, then the sounds of the clinic return." CR>)>)
              (<AND <EQUAL? ,HERE ,MD-COMMON-LANDING>
                    <IN? ,MD-PRACTICE-BELL ,MD-REHEARSAL-HOOK>>
               <TELL "Mina waits through the soft note. “Now we can go,” she says, and you hear every word." CR>)
              (T
               <TELL "One low note, without the sharp aftersound. Try the bell by the curtain if you want Mina to hear it." CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-PRACTICE-BELL> <VERB? LISTEN>>
        <TELL "Held still, the bell makes no sound. Ringing it will tell you what the rim does to the note." CR>)>>

<OBJECT MD-WILLOW-CROOK (IN MD-STICK-RACK) (DESC "willow crook")
 (SYNONYM CROOK POLE STICK ROD) (ADJECTIVE WILLOW SHORT)
 (FLAGS TAKEBIT) (SIZE 4) (ACTION MD-WILLOW-CROOK-F)>
<ROUTINE MD-WILLOW-CROOK-F ()
 <COND (<AND <EQUAL? ,PRSO ,MD-WILLOW-CROOK> <VERB? EXAMINE TOUCH RUB>>
        <TELL "The end is bent, but not sharp. You could pull cloth out of the current without tearing it: SNAG PENNANT WITH CROOK." CR>)>>

<OBJECT MD-RIVER-PENNANT (IN MD-RIVER-CHANNEL) (DESC "white pennant")
 (SYNONYM PENNANT FLAG CLOTH BUNTING) (ADJECTIVE WHITE BLUE RIVER WET)
 (FLAGS TAKEBIT) (SIZE 2) (ACTION MD-RIVER-PENNANT-F)>
<ROUTINE MD-PENNANT-FLOATING? ()
 <OR <IN? ,MD-RIVER-PENNANT ,MD-RIVER-CHANNEL> <IN? ,MD-RIVER-PENNANT ,MD-EDDY-VIEW>>>
<ROUTINE MD-RIVER-PENNANT-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-RIVER-PENNANT>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (<MD-PENNANT-FLOATING?>
               <TELL "The white cloth is plain from here, but you can only just see a repair in the corner, a different colour from the rest." CR>)
              (T <TELL "The water has not washed out all the white. One corner is sewn with blue thread, loop and all, by a person who expected to use it again." CR>)>)
       (<AND <MD-PENNANT-FLOATING?> <VERB? TAKE TOUCH RUB>>
        <TELL "You can see it, but it is beyond your reach. A willow crook could take hold of a corner. If it gets by you, follow the outlet to the wire basket." CR>)
       (<VERB? MD-SNAG>
        <COND (<NOT <MD-PENNANT-FLOATING?>>
               <TELL "The pennant is no longer in the water. You don't need to fish for it." CR>)
              (<NOT <EQUAL? ,PRSI ,MD-WILLOW-CROOK>>
               <TELL "It needs a long, blunt crook that can catch the cloth without cutting it." CR>)
              (T <MOVE ,PRSO ,WINNER>
                 <DISABLE <INT I-MD-PENNANT-DRIFT>>
                 <TELL "The willow tip catches the mended loop. You lift it just far enough to take " THE ,PRSO " off the crook with your other hand." CR>)>)>>

<OBJECT MD-ESCAPE-WHEEL (IN MD-SUPPLY-WELL) (DESC "red handwheel")
 (SYNONYM HANDWHEEL WHEEL SPOKE SPOKES) (ADJECTIVE RED IRON ESCAPE)
 (FLAGS NDESCBIT) (SIZE 4) (ACTION MD-ESCAPE-WHEEL-F)>
<ROUTINE MD-ESCAPE-WHEEL-F ()
 <COND (<AND <EQUAL? ,PRSO ,MD-ESCAPE-WHEEL> <VERB? EXAMINE RUB TOUCH>>
        <TELL "The circle has just enough room for a finger between the spokes. There is no release button, only a square hole exactly like the stem by the dry door." CR>)
       (<AND <EQUAL? ,PRSO ,MD-ESCAPE-WHEEL> <VERB? TURN MOVE USE>>
        <COND (<IN? ,MD-ESCAPE-WHEEL ,MD-DOOR-STEM> <MD-TURN-ESCAPE-STEM>)
              (T <TELL "The wheel only works on the square stem by the dry door." CR>)>)>>
