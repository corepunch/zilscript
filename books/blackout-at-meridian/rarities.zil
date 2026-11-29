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
 (FLAGS TAKEBIT READBIT) (SIZE 1) (ACTION MD-COAT-CLAIM-F)
 (LDESC "A blue claim ticket clings by one corner to the boards beneath the clothesline.")>

<ROUTINE MD-COAT-CLAIM-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-COAT-CLAIM>> <RFALSE>)
       (<VERB? READ EXAMINE>
        <COND (,MD-CLAIM-DRY
               <TELL "Blue coat, RED BUTTON. Below it, in a different hand: HE CAN WAIT INSIDE." CR>)
              (T <TELL "The blue paper is wet enough to take your fingerprint. You can read 'coat', but the identifying words have sunk into the dark patch." CR>)>)
       (<AND <VERB? RUB> <NOT ,MD-CLAIM-DRY>>
        <TELL "The paper rolls into a soft bead at the edge. You stop before you rub out anybody's claim." CR>)>>

<OBJECT MD-CAGE-PIN (IN MD-PIN-LOCKER) (DESC "retaining pin")
 (SYNONYM PIN PEG) (ADJECTIVE RETAINING STEEL)
 (FLAGS TAKEBIT) (SIZE 2) (ACTION MD-CAGE-PIN-F)
 (LDESC "A steel retaining pin hangs against a chalk outline.")>

<OBJECT MD-CHALK-TUBE (IN MD-TOOL-CUP) (DESC "chalk tube")
 (SYNONYM TUBE CHALK CARRIER) (ADJECTIVE CHALK WHITE)
 (FLAGS TAKEBIT) (SIZE 1) (ACTION MD-CHALK-TUBE-F)>

<ROUTINE MD-CAGE-PIN-F ()
 <COND (<AND <EQUAL? ,PRSO ,MD-CAGE-PIN> <VERB? EXAMINE>>
        <TELL "The steel is polished bright along two short bands. A ring on the end is wide enough for one gloved finger." CR>)
       (<AND <EQUAL? ,PRSO ,MD-CAGE-PIN> <VERB? TAKE>
             <IN? ,MD-CAGE-PIN ,MD-CAGE-KEEPER> <NOT <0? ,MD-CAGE-PHASE>>>
        <TELL "Salma shakes her head. Leave the keeper pinned while the cradle is moving." CR>)>>

<ROUTINE MD-CHALK-TUBE-F ()
 <COND (<VERB? EXAMINE>
        <TELL "The tube keeps a narrow stick of surveyor's chalk dry. A flat spot on one side would keep it from rolling on the upper survey bench." CR>)
       (<VERB? RUB SHAKE>
        <TELL "You hear one dry click. The chalk is intact." CR>)>>
