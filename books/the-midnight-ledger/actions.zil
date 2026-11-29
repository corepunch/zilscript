<ROUTINE V-VERSION ()
 <TELL "The Midnight Ledger|Studio Null, 2026|Release " N ,RELEASEID CR>>

<ROUTINE V-SCORE ("OPTIONAL" (ASK? T)) <TELL "There is no score and no deadline." CR>>

<ROUTINE GO ()
 <V-VERSION> <CRLF>
 <SETG COMPACT-ROOM-LISTS T> <SETG HERE ,VESTIBULE> <SETG VERBOSE T> <SETG LIT T>
 <SETG WINNER ,ADVENTURER> <SETG PLAYER ,WINNER> <MOVE ,WINNER ,HERE>
 <TELL "You are the examiner the harbour auction house sends for when something goes missing, and tonight it has called you out through the rain. At the midnight weigh-in, Lot 9, a brass astrolabe, turned out to be gone from its sealed transit crate. The porter, Ives, is already being told to sign for the loss. Before anyone signs anything, the hearing wants your finding: where the astrolabe was taken, when, and by whom. Ives can refuse to sign, but his wages will be held while the accusation stands. Every detail you put before the hearing may give him a way to contest it." CR CR>
 <TELL D ,HERE CR>
 <V-LOOK> <MAIN-LOOP> <AGAIN>>

<SYNTAX HINT = V-BOOK-HINT>
<SYNTAX TURN OBJECT = V-SPIN>
; The classic rules only know ATTACK WITH a weapon; a hearing has none, so
; a bare "attack ives" reaches the actor's own reply.
<SYNTAX ATTACK OBJECT (FIND ACTORBIT) (ON-GROUND IN-ROOM) = V-ATTACK>
; SIT is a synonym of CLIMB, which wants an object; sitting down alone is
; answered by the room.
<SYNTAX CLIMB = V-LEDGER-SIT>

<ROUTINE V-LEDGER-SIT ()
 <COND (<EQUAL? ,HERE ,CHAMBER> <PERFORM ,V?CLIMB-ON ,MTABLE> <RTRUE>)
       (T <TELL "There is nothing here to sit on or climb, and the hearing is waiting." CR>)>>

<ROUTINE V-BOOK-HINT ()
 <COND (<LDG-ANNEX-HINT> <RTRUE>)>
 <COND (<OR <NOT ,SCALE-SEEN> <NOT ,LEDGER-READ>> <TELL "Compare the scale and the midnight ledger. One clock is untrustworthy." CR>) (<OR <NOT ,SEAL-SEEN> <NOT ,CAB-SEEN>> <TELL "The seal and cabinet explain how the crate can change without a dispatch mark breaking." CR>) (<NOT ,REG-READ> <TELL "Read the public shift register and compare who left with the interval of the loss." CR>) (<NOT ,CASE-READY> <TELL "Turn the evidence panel when all three columns are established." CR>) (T <TELL "Choose the named tab that matches the access and time evidence." CR>)>>

<ROUTINE VESTIBULE-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "You are in the vestibule of the auction house, a draughty entrance hall with wet footprints all over the tiles. In the corner, a coffee urn has cooked down to mud, and nobody here has the authority to empty it. A damp notice is pinned to the wall. The hearing chamber is to the north, and from it comes a low murmur of voices. The cloakroom, where the porter is waiting, is to the east." " The ferry arcade on the public quay is west." CR>)>>

<ROUTINE CHAMBER-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "This is the hearing chamber. The backs of the empty chairs shine where generations of witnesses have gripped them. Clerk Venn sits at the head of the long table, her pen poised over a blank form. The hinged evidence panel is set where everyone must look at it.">
 <COND (,CASE-READY <TELL " Two paper tabs now hang from it, one for an Ives verdict and one for an Orr verdict.">)>
 <TELL " The weigh room is to the west and the records room to the east. The public registry is to the north, and the vestibule is back to the south." CR>)>>

<ROUTINE CLOAKROOM-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "This is the narrow cloakroom. The hissing radiator has steamed up the wall behind the brass pegs. Porter Ives has hung up his wet coat to stop himself searching its pockets. His hands keep returning to the place in midair where those pockets used to be. The vestibule is back to the west." " The staff drying room is through the passage to the east." CR>)>>

<ROUTINE SCALEHOUSE-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "This is the weigh room, where every crate is weighed into the auction and out again. Dust lies over the floor, except in clean squares where crates were standing. The big platform weigh scale has stopped swinging, and a paper strip hangs from its printer. A clock ticks on the wall above it. The hearing chamber is back to the east." " The regulator shop is west, on the other side of the pulse wire." CR>)>>

<ROUTINE RECORDS-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "This is the records room, shelves of old record books under a leaking ceiling. Tonight's book, the midnight ledger, lies face up under the one dry square of ceiling. A key cabinet hangs on the wall, and it smells very faintly of oranges. Beyond an open grille to the north, the transit cage is unlit. The hearing chamber is back to the west." " East is the filing lobby of the arbitration offices." CR>)>>

<ROUTINE CAGE-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "This is the transit cage, where sold lots wait to go out on the morning boats. The wire walls throw a net of shadows across the boards. A syndicate seal dangles crooked from a hook above a transit crate, which">
       <COND (,CRATE-CLOSED <TELL " sits with its lid down.">)
             (T <TELL " has its lid resting at a slant.">)>
       <TELL " The lit records room is back to the south." " The sample bench in the packing workshop is north." CR>)>>

<ROUTINE REGISTRY-F (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "This is the public registry, where everyone who comes or goes on the night shift signs the book. Rain dripping from the people who leaned over to sign has softened the pages of the shift register. Across the room, Assessor Orr, a neat, narrow man in a grey suit, keeps unbuttoning and rebuttoning one cuff, a long document sleeve clamped under his other arm. The hearing chamber is back to the south." " The bidders’ tally lobby is north; the morning dispatch concourse is east." CR>)>>

<ROUTINE MNOTICE-F ()
 <COND
  (<VERB? EXAMINE READ> <TELL "A typed notice from the auction syndicate. Lot 9, a brass astrolabe, was packed into a transit crate after the public viewing. At the midnight weigh-in it was gone, and Porter Ives is to sign for the loss. Below, the clerk has added in ink: a public finding must state where, when and by whom the lot was taken, not merely who needed the money." CR>)
  (<VERB? RUB> <TELL "The paper is damp enough to fold with a thumb. The ink of the clerk's note has run a little." CR>)
  (<VERB? SMELL> <TELL "Wet paper and stale coffee." CR>)
  (<VERB? TAKE> <TELL "It is posted for the public, and it stays posted." CR>)>>

<ROUTINE MURN-F ()
 <COND
  (<VERB? EXAMINE> <TELL "A tall steel coffee urn. Its last cups have boiled down to a black mud at the bottom. A card taped to it says it may be emptied only on the clerk's instruction." CR>)
  (<VERB? RUB> <TELL "Still warm. Somebody kept it switched on all night and nobody drank from it." CR>)
  (<VERB? SMELL> <TELL "Burnt coffee, the smell of every long night at the auction house." CR>)
  (<VERB? OPEN LOOK-INSIDE> <TELL "You lift the lid on an inch of black sludge, and put it back." CR>)
  (<VERB? DRINK TAKE> <TELL "Even after a night like this, you aren't that desperate." CR>)>>

<ROUTINE MCOAT-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Ives's heavy coat, soaked through and dripping onto the floor. White chalk dust is ground into both pockets." CR>)
  (<VERB? SEARCH LOOK-INSIDE OPEN>
   <FCLEAR ,MPOCKETS ,INVISIBLE>
   <TELL "Ives watches you do it. The pockets hold a stub of dispatch chalk, a tram ticket and a boiled sweet. No key." CR>)
  (<VERB? RUB> <TELL "You press a fold of the wool. Water runs down onto your wrist; the coat would take all night to dry." CR>)
  (<VERB? MOVE> <TELL "Ives catches the coat by its collar before it slides. “It's the only dry hook,” he says, though the coat is wet through." CR>)
  (<VERB? SMELL> <TELL "Wet wool and chalk. No oranges." CR>)
  (<VERB? TAKE> <TELL "“That's mine,” Ives says, before your hand gets there." CR>)>>

<ROUTINE MIVES-F ()
 <COND
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,LDG-NELL-COPY>>
   <LDG-IVES-READ-COPY> <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,MCOAT ,MPOCKETS>>
   <TELL "“One piece of chalk for a whole shift.” Ives holds finger and thumb an inch apart. “If I'd taken the crate apart, don't you think I'd have had more than that in my pockets?”" CR>)
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,MRADIATOR>>
   <TELL "“It bangs all night,” Ives says. “The clock goes wrong, the pipes complain. Somehow only the porter ever gets written up.”" CR>)
  (<VERB? EXAMINE TELL> <COND (,CASE-READY <TELL "“Make them say whose hand was on the latch,” Ives says. “I can stand a lot, but not another sentence about my character.”" CR>)
  (,CLOCK-SEEN <TELL "“I told them it was twelve by the clock in the weigh room,” Ives says. “If that clock says twelve twice, that's the clock's fault, not mine.”" CR>)
  (T <TELL "Ives folds his big arms. “The chalk in my pocket is for the dispatch marks,” he says. “I chalk every crate when it's packed. I did my turn at the scale all night, and I never touched a key.” He waits, angry and silent, for you to try to catch him out." CR>)>)
  (<VERB? SMELL> <TELL "Wet wool and chalk dust." CR>)
  (<VERB? RUB> <TELL "He flinches away. “Ask me what you like. Don't pat me like a horse.”" CR>)
  (<VERB? ATTACK KICK> <TELL "The hearing has been hard enough on him without you." CR>)>>

<ROUTINE MVENN-F ()
 <COND
  (<VERB? EXAMINE TELL> <COND (,CASE-READY <TELL "“The finding goes on paper under your name, not mine,” Venn says. “Turn the tab that matches it.”" CR>)
  (,SEAL-SEEN <TELL "“A borrowed seal can make one of us look guilty,” Venn says. “Work out who could actually reach the crate at the moment it changed weight.”" CR>)
  (T <TELL "Venn caps her pen. “The papers are all out for you,” she says. “Turn the panel when you can show where, when and who so plainly that a liar couldn't tell the same story with them.”" CR>)>)
  (<VERB? LISTEN> <TELL "Her pen scratches steadily. She is writing down everything anyone says, including you." CR>)
  (<VERB? RUB> <TELL "Venn looks at your hand until you take it back." CR>)
  (<VERB? ATTACK KICK> <TELL "Striking the clerk of a hearing would make you the next case on the list." CR>)>>

<ROUTINE MORR-F ()
 <COND
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,MREG>>
   <COND (,REG-READ
          <TELL "Orr puts a finger just above his 11:55 signature. “This records when I left the room, not where I went.” He leaves a clean gap between his finger and the line for the missing key." CR>)
         (T <TELL "Orr turns the shift register to face you. “The entries are public. Read the times for yourself.”" CR>)>)
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,MSLEEVE>>
   <TELL "Orr pinches the buckle shut. “Valuations.” Something hard taps the buckle from inside; he does not offer to let you check." CR>)
  (<VERB? EXAMINE TELL> <COND (,CASE-READY <TELL "“I thought you were going to take his word against mine,” Orr says. He has stopped buttoning the cuff." CR>)
  (,REG-READ <TELL "“You'll see I signed out of the registry at eleven fifty-five,” Orr says. “Where I went after that? The register is not a diary.”" CR>)
  (T <TELL "Orr smiles thinly. “The porter had his chalk all over that crate,” he says. “That should be enough for any reasonable person.”" CR>)>)
  (<VERB? SMELL> <TELL "Expensive soap, and under it, very faintly, oranges." CR>)
  (<VERB? SEARCH> <TELL "“You have no authority to search an assessor,” Orr says, and tucks his long document sleeve more tightly under his arm." CR>)
  (<VERB? RUB> <TELL "He steps back. “Mind the suit.”" CR>)
  (<VERB? ATTACK KICK> <TELL "That would give Orr exactly the scene he wants." CR>)>>

<ROUTINE MSCALE-F ()
 <COND
  (<VERB? EXAMINE READ SEARCH> <SETG SCALE-SEEN T> <TELL "The scale prints a paper strip for every weighing. Tonight's strip shows the same crate weighed twice, six minutes apart. The second time it was exactly eleven pounds lighter: the weight of the astrolabe and its felt tray. The times on the strip are stamped by a separate pulse sent down the speaking tube, not taken from the wall clock." CR>)
  (<VERB? TAKE> <TELL "The strip stays on the printer until the clerk tears it off for the record." CR>)
  (<VERB? CLIMB-ON CLIMB-FOO> <TELL "You step onto the platform. The needle swings round to your weight, and you step off again before the printer can make a record of you." CR>)
  (<VERB? PUSH MOVE> <TELL "The platform rocks under your hand; the needle twitches and settles back to zero." CR>)
  (<VERB? LISTEN> <TELL "The speaking tube beside the printer hisses faintly, and once a minute it gives a small click: the pulse that stamps the time." CR>)
  (<VERB? KNOCK> <TELL "The platform gives a hollow note. The printer sits on its own bracket and doesn't even tremble." CR>)
  (<VERB? LOOK-UNDER>
   <TELL "Under the platform a spring settles against its stop. There is nowhere to conceal eleven pounds of brass without putting their weight back on the scale." CR>)
  (<VERB? RUB> <TELL "Two bright arcs run across the platform where heavy crates have been dragged on and off." CR>)>>

<ROUTINE MCLOCK-F ()
 <COND
  (<VERB? EXAMINE READ> <SETG CLOCK-SEEN T> <TELL "The second hand still sweeps round, but the minute hand is missing; someone took it off for repairs. Only the hour hand is left, pointing at twelve, so for a whole hour this clock says twelve, whatever the minute. Nobody could tell the time to the minute by it." CR>)
  (<VERB? LISTEN> <TELL "It ticks loudly and steadily, as if nothing were wrong with it at all." CR>)
  (<VERB? SPIN TURN> <TELL "There is no dial you can turn from the floor. Setting the hour hand would still leave the minute hand missing." CR>)
  (<VERB? WIND> <TELL "It is wound tight. The trouble isn't the spring; it's the missing hand." CR>)
  (<VERB? TAKE MOVE RUB> <TELL "It hangs high on the wall, above the scale, out of easy reach." CR>)>>

<ROUTINE MLEDGER-F ()
 <COND
  (<VERB? EXAMINE READ SEARCH> <SETG LEDGER-READ T> <TELL "Tonight's entries, in the scale clerk's neat hand. He copied both time stamps from the scale strip: at 11:57 the crate weighed eleven pounds more; at 12:03, the same crate weighed eleven pounds less. In the margin a bracket joins the two lines, and Ives has signed it. The bracket records two WEIGHINGS of the crate, not two visits to the cage." CR>)
  (<VERB? RUB> <TELL "Ives's signature is pressed in hard, with a little chalk dust caught in the letters." CR>)
  (<VERB? SMELL> <TELL "Damp paper and ink. This one, at least, has stayed dry." CR>)
  (<VERB? TAKE> <TELL "The ledger is evidence, and it stays in the records room where the clerk can vouch for it." CR>)
  (<VERB? LOOK-INSIDE OPEN> <PERFORM ,V?EXAMINE ,MLEDGER> <RTRUE>)
  (<VERB? CLOSE> <TELL "You bring the cover halfway down. Wet air beads on the cloth, so you leave the book open to dry at tonight's page." CR>)>>

<ROUTINE MCAB-F ()
 <COND
  (<VERB? EXAMINE SEARCH LOOK-INSIDE> <SETG CAB-SEEN T> <TELL "Every cage key hangs on its own brass tag. Ives's key is still chained to the wall, under a printed rule that a porter must stay beside the scale during a weigh-in. The assessor's tag, Orr's, is back on its hook now, and it is smeared with the orange-scented oil used on fresh hinge pins." CR>)
  (<VERB? OPEN> <TELL "It isn't locked. The keys inside clink on their hooks as the door swings." CR>)
  (<VERB? CLOSE> <TELL "You push the door to. It swings open again an inch; the catch has long since worn smooth." CR>)
  (<VERB? SMELL> <TELL "Oranges, sharpest close to one of the hooks." CR>)
  (<VERB? RUB> <TELL "Your fingertips come away slightly oily." CR>)
  (<VERB? TAKE MOVE> <TELL "It is screwed to the wall." CR>)>>

<ROUTINE MKEYS-F ()
 <COND
  (<VERB? EXAMINE SEARCH READ> <SETG CAB-SEEN T> <TELL "Each cage key hangs from its own brass tag inside the cabinet. Ives's key is chained to the wall, under a printed rule that a porter must stay beside the scale during a weigh-in. Orr's tag hangs back on its hook, smeared with the orange-scented oil used on fresh hinge pins." CR>)
  (<VERB? SMELL> <TELL "Oranges, strongest on Orr's tag." CR>)
  (<VERB? RUB> <TELL "Your fingertips come away slightly oily from Orr's tag. The others are dry." CR>)
  (<VERB? TAKE MOVE PULL> <TELL "The keys stay on their hooks. Orr's tag is evidence now, and so is the oil on it." CR>)>>

<ROUTINE MPOCKETS-F ()
 <COND
  (<VERB? EXAMINE READ> <TELL "A stub of white dispatch chalk, worn flat on one side, a tram ticket punched for the last car home, and a boiled sweet still in its paper. Nothing in Ives's pockets would open a lock." CR>)
  (<VERB? EAT> <TELL "“Leave a man his sweet,” Ives says. You put it back in the coat." CR>)
  (<VERB? TAKE> <TELL "“Those are mine,” Ives says. You put his things back in the coat." CR>)
  (<VERB? SMELL> <TELL "Chalk and peppermint. No oranges." CR>)>>

<ROUTINE MRADIATOR-F ()
 <COND
  (<VERB? EXAMINE> <TELL "An iron radiator under the empty pegs, hissing and steaming. Ives's coat drips on it and the drops fizz." CR>)
  (<VERB? RUB TAKE> <TELL "It is too hot to touch for long." CR>)
  (<VERB? LISTEN> <TELL "It ticks and hisses like an impatient clerk." CR>)>>

<ROUTINE MPAPERS-F ()
 <COND
  (<VERB? EXAMINE READ> <TELL "Venn's papers are squared at the end of the table: a blank finding form with WHERE, WHEN and WHO left empty, and her notes of everything said tonight, in a hand too small to read upside down." CR>)
  (<VERB? TAKE> <TELL "Venn puts her pen down on top of them. “Mine,” she says." CR>)>>

<ROUTINE MTUBE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "A brass speaking tube runs down beside the scale's printer. Once a minute it clicks, and the printer stamps the time from that click, not from the wall clock." CR>)
  (<VERB? LISTEN> <TELL "It hisses faintly, and once a minute it gives a small click: the pulse that stamps the time." CR>)
  (<VERB? TELL> <TELL "Nobody answers. The tube only carries the time." CR>)>>

<ROUTINE MFELT-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Two green felt corners, torn from the astrolabe's tray as it was lifted out in a hurry." CR>)
  (<VERB? TAKE> <TELL "They are evidence. You leave them in the crate." CR>)
  (<VERB? SMELL> <TELL "Pine shavings and oranges." CR>)>>

<ROUTINE MOIL-F ()
 <COND
  (<VERB? EXAMINE> <TELL "A half-circle of oil on the crate's hinge edge, where a freshly oiled hinge pin was swung through it. It smells of oranges." CR>)
  (<VERB? RUB> <TELL "It is still tacky. Whoever oiled that hinge did it tonight." CR>)
  (<VERB? SMELL> <TELL "Oranges, sharp and fresh." CR>)>>

<ROUTINE MWIRE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Walls of heavy wire mesh, bolted floor to ceiling. Nobody could reach a crate in here from outside; you come in through the grille from the records room or not at all." CR>)
  (<VERB? CLIMB-ON CLIMB-FOO CLIMB-UP> <TELL "The mesh is too fine for a toehold." CR>)
  (<VERB? RUB PUSH> <TELL "It rings faintly and holds." CR>)>>

<ROUTINE MSLEEVE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "A long leather document sleeve, the kind an assessor carries his valuations in. It is fatter than valuations would make it, and Orr keeps it clamped under his arm." CR>)
  (<VERB? TAKE OPEN SEARCH LOOK-INSIDE> <TELL "Orr turns his shoulder. “Papers of the syndicate,” he says. “Unless you have a finding, they stay with me.”" CR>)
  (<VERB? LISTEN> <TELL "Something inside gives a little clink when he changes his grip. Whatever it is, it isn't paper." CR>)
  (<VERB? RUB> <TELL "Orr puts his thumb over the round bulge by the catch. “I take it you have something against a well-made case?”" CR>)
  (<VERB? SMELL> <TELL "Leather, and oranges." CR>)>>

<ROUTINE MSEAL-F ()
 <COND
  (<VERB? EXAMINE> <SETG SEAL-SEEN T> <TELL "A wax seal on a signed paper tag. But it is the ASSAY seal, the one fixed through the crate's inside hinge, not the dispatch seal. Ives's chalked dispatch mark is on the lid, somewhere else entirely. So the lid could be lifted from the hinge side without disturbing Ives's chalk, but not without an assessor's key." CR>)
  (<VERB? RUB> <TELL "The wax is cracked clean through, the way wax cracks when a hinge is swung, not when it is cut." CR>)
  (<VERB? SMELL> <TELL "Sealing wax, and a faint smell of oranges." CR>)
  (<VERB? TAKE> <TELL "It is evidence. You leave it hanging where it was found." CR>)>>

<ROUTINE MCRATE-F ()
 <COND
  (<VERB? EXAMINE>
   <COND (,CRATE-CLOSED
    <TELL "The lid is down. The chalk mark on the lid is intact.">
    <COND (<NOT <FSET? ,MOIL ,INVISIBLE>> <TELL " The oil is on the hinge edge, away from the dispatch mark.">)>
    <CRLF>)
    (T
     <SETG CRATE-INSPECTED T> <FCLEAR ,MFELT ,INVISIBLE> <FCLEAR ,MOIL ,INVISIBLE>
     <TELL "The crate is empty except for two felt corners from the astrolabe's tray. On the hinge edge, newly exposed, is a half-circle of oil. Ives's chalk mark on the outside of the lid is unbroken; nobody had to touch it." CR>)>)
  (<VERB? OPEN LOOK-INSIDE SEARCH>
   <SETG CRATE-INSPECTED T> <SETG CRATE-CLOSED <>>
   <FCLEAR ,MFELT ,INVISIBLE> <FCLEAR ,MOIL ,INVISIBLE>
   <TELL "You lift the lid. Inside are only the two felt corners, a half-circle of oil by the hinge, and a smell of oranges." CR>)
  (<VERB? CLOSE>
   <COND (,CRATE-CLOSED <TELL "The lid is already down." CR>)
         (T <SETG CRATE-CLOSED T> <FSET ,MFELT ,INVISIBLE>
            <TELL "You let the lid down gently. Ives's chalk mark stays unbroken." CR>)>)
  (<VERB? TAKE> <TELL "It is evidence, and it is heavier than it looks even empty. It stays in the cage." CR>)
  (<VERB? SMELL> <TELL "Pine shavings and, unmistakably, oranges." CR>)
  (<VERB? PUSH MOVE LISTEN>
   <COND (,CRATE-INSPECTED <TELL "A loose felt corner scrapes along the boards with a dry whisper." CR>)
         (T <TELL "A dry whisper under the lid. Whatever shifted in there was much lighter than brass." CR>)>)
  (<VERB? KNOCK>
   <COND (,CRATE-CLOSED <TELL "You tap a knuckle against the lid. The sound is too hollow for eleven pounds of brass." CR>)
         (T <TELL "You tap a knuckle against the raised lid. The boards sound too hollow for eleven pounds of brass." CR>)>)
  (<VERB? RUB> <TELL "You brush dust from the edge with your sleeve, careful to leave the dispatch chalk alone." CR>)
  (<VERB? KICK ATTACK> <TELL "It is evidence, and there are witnesses." CR>)>>

<ROUTINE MREG-F ()
 <COND
  (<VERB? EXAMINE READ OPEN LOOK-INSIDE SEARCH> <SETG REG-READ T> <TELL "The night's signatures. At 11:55, Orr signs out of the registry; at 12:06, he signs back in. Beside those lines, the crossing guard has initialled Ives as present in the weigh room the whole time. And the assessor's cage key is marked OUT for that same interval. It was not a key the porter could have borrowed." CR>)
  (<VERB? RUB> <TELL "The ink has blurred where wet sleeves dragged across it, but the times can still be read." CR>)
  (<VERB? CLOSE> <TELL "You hold the covers together for a moment. The wet pages begin to stick, so you leave the signatures open to the air." CR>)
  (<VERB? TAKE> <TELL "The register is chained to its desk, as public registers are." CR>)>>

<ROUTINE MPANEL-F ()
 <COND
  (<VERB? EXAMINE> <TELL "The panel is a hinged board with three columns, headed WHERE, WHEN and WHO. When all three can be filled in, turning it lays out a reconstruction of the theft for the whole room to see, before anyone signs a finding." CR>)
  (<VERB? TURN SPIN> <COND (,CASE-READY <TELL "The Ives tab and Orr tab already hang from it. The choice is still yours." CR>)
     (<OR <NOT ,SCALE-SEEN> <NOT ,LEDGER-READ>> <TELL "WHEN is blank. You need to know when the crate lost its weight: compare the scale in the weigh room with the original record." CR>)
     (<OR <NOT ,SEAL-SEEN> <NOT ,CAB-SEEN>> <TELL "WHERE is incomplete. Find out how the crate could be opened, and why nothing that should have broken did. The records room and the cage beyond it are the place to start." CR>)
     (<NOT ,REG-READ> <TELL "WHO is blank. Find out who signed out, and when, at the registry." CR>)
     (T <SETG CASE-READY T> <FCLEAR ,MIVES-TAB ,INVISIBLE> <FCLEAR ,MORR-TAB ,INVISIBLE>
      <TELL "You lay the three columns together. WHEN: the crate got eleven pounds lighter between 11:57 and 12:03. WHERE: it was opened through the assay hinge, which needn't disturb a dispatch mark. WHO: that latch needed the assessor's key, and the key was out for the whole interval. Venn slides down two paper tabs, an Ives tab and an Orr tab, each with a mark for your thumb. Turn the tab you think the evidence supports." CR>)>)
  (<VERB? RUB> <TELL "The hinge is stiff, and the board is warm from the lamp above it." CR>)
  (<VERB? TAKE> <TELL "Venn steadies the board. “The record stays here. If you have enough to make a finding, turn it where we can all see.”" CR>)
  (<VERB? KNOCK> <TELL "Three light knocks, one for each column. Venn sets down her pen, then picks it up again when you don't speak." CR>)
  (<VERB? PUSH MOVE> <TELL "It doesn't slide. It is made to be turned, once you are ready." CR>)>>

<ROUTINE MIVES-TAB-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Turning this tab would record that Ives removed the astrolabe. Venn waits for you to turn it, if that is your finding. The mark would put the loss on Ives and make him answer for it." CR>)
  (<VERB? TURN SPIN> <TELL "You hesitate. Ives made the chalk mark, not the inner seal, so where could he have got a key? Venn leaves both tabs open and the finding unsigned. Across the table Ives releases the breath he was holding; Orr looks down at the sleeve in his lap. The evidence still needs an explanation, not a convenient name." CR>)>>

<ROUTINE MORR-TAB-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Turning this tab would record that Orr removed the astrolabe. Venn waits for you to turn it, if that is your finding. The mark would put the loss on Orr and make him answer for it." CR>)
  (<VERB? TURN SPIN> <COND (,CASE-READY <SETG CASE-DONE T>
    <TELL "Orr signing out of the registry proved nothing on its own. The key, the unbroken dispatch mark and the missing eleven pounds prove enough. Without a word, Orr draws the long brass instrument out of his document sleeve and lays it on the table, as neatly as if he were entering it in a column. Ives takes his coat down from the wall at last. He does not thank you until you are both out under the same rain." CR CR> <LDG-RETURN-DETAIL>
    <COND (,LDG-IVES-HEARD-COPY
           <COND (<HELD? ,LDG-NELL-COPY>
                  <TELL "Under the awning he asks if you would read Nell's last line aloud. He keeps walking while you do, so you have to go with him." CR CR>)
                 (T <TELL "Under the awning he asks if you remember Nell's last line. He waits while you fit the words back in their old order." CR CR>)>)>
    <COND (,LDG-IMPRESSION-FILED <TELL "Tomorrow the recovered instrument and your authenticated pulse impression will sit side by side. Nobody will be able to call the time a matter of opinion again." CR CR>)>
    <TELL "THE END: THE WEIGHT OF THE RECORD" CR> <FINISH>)
    (T <TELL "No finding is available yet." CR>)>)>>

<ROUTINE MFOOT-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Dozens of wet footprints criss-cross the tiles: heavy boots, neat shoes, one set of bare feet that turns out to be a dog's. Most of them lead north, into the hearing." CR>)
  (<VERB? FOLLOW>
   <TELL "The dog went to the hearing chamber. Somebody with very narrow shoes doubled back toward the door. Rain tracked in since has softened the edges; you could not swear to which prints came first." CR>)
  (<VERB? RUB> <TELL "Your shoe smudges the next print. You step back. An examiner ought to leave no extra evidence." CR>)>>

<ROUTINE MTABLE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "A long oak table ringed with empty chairs. The evidence panel stands in the middle, and Venn's papers are squared neatly at one end." CR>)
  (<VERB? KNOCK> <TELL "Venn looks up. “Order,” she says mildly, and goes back to writing." CR>)
  (<VERB? CLIMB-ON CLIMB-FOO> <TELL "You pull out a chair and sit for a moment. It is the first time you have sat down all night." CR>)>>

<ROUTINE MPEGS-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Ives's coat has the middle peg. Rain has darkened the wood beneath it; all the other pegs are dry. Beneath them, the radiator hisses and steams." CR>)
  (<VERB? RUB> <TELL "Cold brass, smoothed by years of coats." CR>)
  (<VERB? TAKE> <TELL "They are screwed into the panelling." CR>)
  (<VERB? KNOCK> <TELL "The pegs answer in thin, bright notes. Ives's coat muffles the middle one." CR>)>>

<ROUTINE MDUST-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Grey dust everywhere, except in clean squares where crates stood until they were moved. One square, nearest the scale, is still sharp at the edges." CR>)
  (<VERB? RUB> <TELL "It comes away on your fingertip, fine and grey. Under it, the boards are scored by crate corners." CR>)>>

<ROUTINE MSHELVES-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Shelf after shelf of old record books, years of auctions in faded cloth bindings. Only tonight's book matters, and it lies apart from them, under the one dry square of ceiling." CR>)
  (<VERB? SMELL> <TELL "Mildew and old glue." CR>)
  (<VERB? TAKE> <TELL "None of them covers tonight. The midnight ledger does." CR>)>>

<ROUTINE MCEILING-F ()
 <COND
  (<VERB? EXAMINE> <TELL "The ceiling leaks in a dozen places. There is a single dry square of plaster, and the midnight ledger has been laid exactly under it." CR>)
  (<VERB? LISTEN> <TELL "Drip. Drip. Drip, into a bucket somewhere behind the shelves." CR>)>>

<ROUTINE MGRILLE-F ()
 <COND
  (<VERB? EXAMINE> <TELL "A folding iron grille that closes off the transit cage. It stands open now, and the cage beyond it is dark." CR>)
  (<VERB? CLOSE> <TELL "You leave it open. The cage is part of the evidence." CR>)
  (<VERB? OPEN> <TELL "It is already open, folded back against the wall." CR>)
  (<VERB? RUB> <TELL "Its hinges are freshly oiled, and the oil smells of oranges." CR>)>>

;"Optional district mechanisms and choices."
; Optional routes. Their discoveries deepen the finding; none replace the original evidence.
<VOC-EXACT-FIRST "unfold" "open">
<VOC-EXACT-FIRST "lift" "open">

; Public quay and delivery
<GLOBAL LDG-QUAY-1-USED <>>
<GLOBAL LDG-QUAY-2-USED <>>
<GLOBAL LDG-QUAY-3-USED <>>
<GLOBAL LDG-QUAY-4-USED <>>
<GLOBAL LDG-QUAY-5-USED <>>
<GLOBAL LDG-QUAY-6-USED <>>
<GLOBAL LDG-QUAY-7-USED <>>
<GLOBAL LDG-QUAY-8-USED <>>
<GLOBAL LDG-QUAY-9-USED <>>
<ROUTINE LDG-QUAY-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The outside lists passenger fares. A staff rate has been tucked under the lower flap, below the printed line." CR>)
  (<VERB? READ>
   <TELL "Public crossing, fourpence. Freight by declaration only. Beneath the line there is a second folded rate. You can lift the flap to read it." CR>)
  (<VERB? OPEN LOOK-UNDER>
   <COND (,LDG-QUAY-1-USED <FSET ,LDG-QUAY-1-FIX ,OPENBIT> <TELL "The small print is still open at the staff rate." CR>)
         (T <SETG LDG-QUAY-1-USED T> <FSET ,LDG-QUAY-1-FIX ,OPENBIT> <TELL "The staff rate is nil before dawn. A salaried assessor could cross without a receipt; a porter on a declared weigh-in could not leave his station at all." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-QUAY-1-FIX ,OPENBIT> <FCLEAR ,LDG-QUAY-1-FIX ,OPENBIT>
          <TELL "You close " THE ,LDG-QUAY-1-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-QUAY-2-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "The groove turns outward toward the holding pen. A crate weighing eleven pounds less would be easy to take by hand, but not a whole new crate." CR>)
  (<VERB? SEARCH LOOK-INSIDE>
   <COND (,LDG-QUAY-2-USED <TELL "The dust still breaks in the same place." CR>)
         (T <SETG LDG-QUAY-2-USED T> <TELL "The groove ends at dry dust, not a second set of wheels. The crate was emptied inside, not swapped on the ramp." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-QUAY-3-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The freight schedules use a different nine: lot numbers and berth numbers were never meant to match." CR>)
  (<VERB? RUB>
   <COND (,LDG-QUAY-3-USED <TELL "The edge of the whitewash is sharp enough to catch a thread." CR>)
         (T <SETG LDG-QUAY-3-USED T> <TELL "Someone has whitewashed the number since the last loading. A bright line from a porter’s belt ends here, a route for men, not for a loaded barrow." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-QUAY-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The flag hangs white end out for a freight exemption. The assessor’s sleeve would count as hand baggage, not freight." CR>)
  (<VERB? MOVE>
   <COND (,LDG-QUAY-4-USED <TELL "The flag rests ready for the usual signal." CR>)
         (T <SETG LDG-QUAY-4-USED T> <TELL "The loose linen shows the white end folded foremost for the return shift. Nobody could have checked a sleeve leaving in that interval." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-QUAY-4-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "A furled inspection flag is kept under a wooden lip in the duty box. The way leads north to Steps to Berth Nine." CR>
  <COND (,LDG-QUAY-8-USED <TELL "The opened way runs west to Harbour Exit." CR>)
        (T <TELL "A closed connecting way runs west toward Harbour Exit." CR>)>
  <RTRUE>)>>
<ROUTINE LDG-QUAY-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The clutch has two stops: a crate lift, and a hand-carry setting for testing the bearings. The receiving groove tells which load could have come off the ramp." CR>)
  (<VERB? MOVE>
   <COND (,LDG-QUAY-5-USED <TELL "You leave it in the inspection notch, not under load." CR>)
         (<NOT ,LDG-QUAY-2-USED> <TELL "Follow the dispatch groove down the cobbled ramp before moving a working crane." CR>)
         (T <SETG LDG-QUAY-5-USED T> <TELL "The clutch clicks once on hand-carry, twice on crate. The interval on the freight mark allows the first but not the second." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-QUAY-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The pin is tagged for use after the night’s last freight boat, not by the hour visible in the weigh room." CR>)
  (<VERB? TURN SPIN>
   <COND (,LDG-QUAY-6-USED <TELL "You leave the stamped side facing out." CR>)
         (T <SETG LDG-QUAY-6-USED T> <TELL "The pin shows the time band for hand baggage, 11:54 to 12:08. That is a window for access, not yet proof anybody used it." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-QUAY-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The curtain hides the space behind the duty box. Its lower edge has rubbed a waist-high brass fastener." CR>)
  (<VERB? MOVE>
   <COND (,LDG-QUAY-7-USED <TELL "The testimony is terse and you leave it so." CR>)
         (T <SETG LDG-QUAY-7-USED T> <TELL "You find a porter’s old testimony on the inside seam: he saw the silver buckle of a document sleeve, not the inside of it. That is all he can swear to." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-QUAY-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The clip holds one impression, not a receipt. Staff carries are usually indicated with a short blind notch." CR>)
  (<VERB? OPEN>
   <COND (,LDG-QUAY-8-USED <FSET ,LDG-QUAY-8-FIX ,OPENBIT> <TELL "The notch makes more sense now that you have seen the flag and " THE ,LDG-QUAY-6-FIX ,PERIOD>)
         (<NOT <AND ,LDG-QUAY-4-USED ,LDG-QUAY-6-USED>> <TELL "Check both the inspection flag and the stamped tide pin before reading the unreceipted impression." CR>)
         (T <SETG LDG-QUAY-8-USED T> <FSET ,LDG-QUAY-8-FIX ,OPENBIT> <TELL "It has one blind notch in the exact interval. You do not know who held it; you know the route was usable." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-QUAY-8-FIX ,OPENBIT> <FCLEAR ,LDG-QUAY-8-FIX ,OPENBIT>
          <TELL "You close " THE ,LDG-QUAY-8-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-QUAY-9-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The plate governs public exit; the quay behind it can never establish who used the cage latch." CR>)
  (<VERB? TURN SPIN>
   <COND (,LDG-QUAY-9-USED <TELL "The plate closes under its own light spring." CR>)
         (T <SETG LDG-QUAY-9-USED T> <TELL "You follow the crescent with your toe. A clean account can place an opportunity on the quay without making a suspect out of every person who passed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-QUAY-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Boots have made a wet crescent around the worn turnplate. Everybody turns aside at the same spot. The way leads up to Quay Lap." CR>
  <COND (,LDG-QUAY-8-USED <TELL "The opened way runs east to Quay Duty Box." CR>)
        (T <TELL "A closed connecting way runs east toward Quay Duty Box." CR>)>
  <RTRUE>)>>

; The workers' rooms
<GLOBAL LDG-CREW-1-USED <>>
<GLOBAL LDG-CREW-2-USED <>>
<GLOBAL LDG-CREW-3-USED <>>
<GLOBAL LDG-CREW-4-USED <>>
<GLOBAL LDG-CREW-5-USED <>>
<GLOBAL LDG-CREW-6-USED <>>
<GLOBAL LDG-CREW-7-USED <>>
<GLOBAL LDG-CREW-8-USED <>>
<GLOBAL LDG-CREW-9-USED <>>
<ROUTINE LDG-CREW-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The cloth is marked for a split seam, not a missing pocket. A porter could not have carried a cage key in this coat without it showing." CR>)
  (<VERB? RUB>
   <COND (,LDG-CREW-1-USED <TELL "Dry wool warms faster than your fingers." CR>)
         (T <SETG LDG-CREW-1-USED T> <TELL "The stitch on the seam matches the one inside Ives's cuff. The repair was done before tonight, slowly, by people with too little to replace it." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-CREW-2-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The front lists hours, not sums. The reverse could distinguish withholding pay from a suspension of work." CR>)
  (<VERB? TURN SPIN>
   <COND (,LDG-CREW-2-USED <TELL "You keep the stamped side visible." CR>)
         (T <SETG LDG-CREW-2-USED T> <TELL "“Held until signature” is stamped on the reverse. Signing to save his wages would admit exactly what Ives says he did not do." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-CREW-2-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "A battered wage card stands in a slot at the relief desk; the wood behind it is a shade darker. Ways lead west to Drying Room and down to Laundry Steps." CR>
  <COND (,LDG-CREW-8-USED <TELL "The opened way runs northeast to Return Landing." CR>)
        (T <TELL "A closed connecting way runs northeast toward Return Landing." CR>)>
  <RTRUE>)>>
<ROUTINE LDG-CREW-3-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The mark has fallen from the pocket that brushed this step every night. It is uniform white without the wax or pigment of a seal." CR>)
  (<VERB? RUB>
   <COND (,LDG-CREW-3-USED <TELL "The mark wears away without leaving colour." CR>)
         (T <SETG LDG-CREW-3-USED T> <TELL "White powder comes away dry. Whoever handled the orange-oiled hinge left a different kind of trace, and the two should not be entered in the same column." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-CREW-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "There are stable folds for the people taking turns on the scale. The fold where Ives would cover somebody else is left blank." CR>)
  (<VERB? OPEN>
   <COND (,LDG-CREW-4-USED <FSET ,LDG-CREW-4-FIX ,OPENBIT> <TELL "The folds hold their places without your hands." CR>)
         (T <SETG LDG-CREW-4-USED T> <FSET ,LDG-CREW-4-FIX ,OPENBIT> <TELL "The blank fold was for relief workers, but there is no relief in that interval. Someone hoped a blank would look like permission." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-CREW-4-FIX ,OPENBIT> <FCLEAR ,LDG-CREW-4-FIX ,OPENBIT>
          <TELL "You close " THE ,LDG-CREW-4-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-CREW-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The small handle was fitted that evening rather than at the foundry. It is cold because no one official bothered to fetch someone off the scale." CR>)
  (<VERB? OPEN>
   <COND (,LDG-CREW-5-USED <FSET ,LDG-CREW-5-FIX ,OPENBIT> <TELL "The water stays still." CR>)
         (T <SETG LDG-CREW-5-USED T> <FSET ,LDG-CREW-5-FIX ,OPENBIT> <TELL "You tip the enamel lid upright. Inside is only water for the next person, as if finishing the shift were still expected." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-CREW-5-FIX ,OPENBIT> <FCLEAR ,LDG-CREW-5-FIX ,OPENBIT>
          <TELL "You close " THE ,LDG-CREW-5-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-CREW-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "A spot of graphite under the plate marks where the porters repair their boots. The stairs are no path for someone claiming to have handled hinge oil." CR>)
  (<VERB? KNOCK>
   <COND (,LDG-CREW-6-USED <TELL "You let the slow knock become part of the stair again." CR>)
         (T <SETG LDG-CREW-6-USED T> <TELL "The reply is hollow, one step ahead of you. It is a small ordinary sound, unfit to prove which man walked anywhere." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-CREW-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "It is not a clock. It indexes the wage-card faces for a wall tally; you need to know which face is current." CR>)
  (<VERB? TURN SPIN>
   <COND (,LDG-CREW-7-USED <TELL "Six hours are still showing on the wheel." CR>)
         (<NOT ,LDG-CREW-2-USED> <TELL "The wheel indexes the active face of the wage card. Turn the card at the relief desk first." CR>)
         (T <SETG LDG-CREW-7-USED T> <TELL "The wheel brings up six withheld hours. The rule docks the whole shift, including the time the porter is held to give evidence." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-CREW-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The staff could send a wages appeal anonymously once the hours withheld had been entered." CR>)
  (<VERB? OPEN>
   <COND (,LDG-CREW-8-USED <FSET ,LDG-CREW-8-FIX ,OPENBIT> <TELL "The appeal shows the amount held, not a signature under blame." CR>)
         (<NOT ,LDG-CREW-7-USED> <TELL "There is no useful appeal without the number from " THE ,LDG-CREW-7-FIX ,PERIOD>)
         (T <SETG LDG-CREW-8-USED T> <FSET ,LDG-CREW-8-FIX ,OPENBIT> <TELL "Someone has left a blank appeal for the man whose case gets heard last. You file the six-hour figure without supplying his admission." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-CREW-8-FIX ,OPENBIT> <FCLEAR ,LDG-CREW-8-FIX ,OPENBIT>
          <TELL "You close " THE ,LDG-CREW-8-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-CREW-9-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "It cannot call a ship; it calls people on a shared shift down for tea. The mouthpiece was worn smooth by more than one person." CR>)
  (<VERB? LISTEN>
   <COND (,LDG-CREW-9-USED <TELL "You hear it again when you turn back down." CR>)
         (T <SETG LDG-CREW-9-USED T> <TELL "The rain across the mouthpiece makes a faint note. This was a routine people could be late to without losing their names." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-CREW-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "A wooden whistle sits on the top step, long since whittled out of true. The way leads down to Staff Postroom." CR>
  <COND (,LDG-CREW-8-USED <TELL "The opened way runs southwest to Relief Desk." CR>)
        (T <TELL "A closed connecting way runs southwest toward Relief Desk." CR>)>
  <RTRUE>)>>

; The independent clocks
<GLOBAL LDG-PULSE-1-USED <>>
<GLOBAL LDG-PULSE-2-USED <>>
<GLOBAL LDG-PULSE-3-USED <>>
<GLOBAL LDG-PULSE-4-USED <>>
<GLOBAL LDG-PULSE-5-USED <>>
<GLOBAL LDG-PULSE-6-USED <>>
<GLOBAL LDG-PULSE-7-USED <>>
<GLOBAL LDG-PULSE-8-USED <>>
<GLOBAL LDG-PULSE-9-USED <>>
<ROUTINE LDG-PULSE-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The workshop catches the local pendulum for service. The scale receives the harbour pulse on a separate wire." CR>)
  (<VERB? MOVE>
   <COND (,LDG-PULSE-1-USED <TELL "The pendulum has gone quiet again." CR>)
         (T <SETG LDG-PULSE-1-USED T> <TELL "The pendulum swings half a beat, then stops again. Nothing shivers in the pulse wire: this is an independent fault." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PULSE-2-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "It fits the missing hand on the weigh-room clock. The replacement is filed square but has never been fitted." CR>)
  (<VERB? RUB>
   <COND (,LDG-PULSE-2-USED <TELL "There is still no mark of the missing screw." CR>)
         (T <SETG LDG-PULSE-2-USED T> <TELL "There is no bruise from a screw. A clock under repair made a convincing face even while it could not place an event to the minute." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PULSE-3-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "A wound governor brings a small irregular circuit to one pulse per minute. The pendulum circuit cannot pull it off speed." CR>)
  (<VERB? WIND>
   <COND (,LDG-PULSE-3-USED <TELL "The rotor seems to have found its own pace." CR>)
         (T <SETG LDG-PULSE-3-USED T> <TELL "The little red brush settles into an even sweep. It would keep the paper strip honest even if the public clock broke." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PULSE-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The striker reports the regulator tone. It will not ring evenly until the governor has completed a clean turn." CR>)
  (<VERB? LISTEN>
   <COND (,LDG-PULSE-4-USED <TELL "The pulse arrives every minute." CR>)
         (<NOT ,LDG-PULSE-3-USED> <TELL "The striker isn't charged yet. Wind the amber rotor on the governor steps." CR>)
         (T <SETG LDG-PULSE-4-USED T> <TELL "You count three equal gaps, and then another equal gap after holding the local clock's pendulum still. They are separate circuits." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PULSE-4-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "On a loose length of pipe, a wire striker stays clear of the wall by less than an inch. The way leads down to Clock Vise." CR>
  <COND (,LDG-PULSE-7-USED <TELL "The opened way runs north to Proof Window." CR>)
        (T <TELL "A closed connecting way runs north toward Proof Window." CR>)>
  <RTRUE>)>>
<ROUTINE LDG-PULSE-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "One tooth leaves a double notch. It is meant to distinguish a harbour pulse from a paper clock someone reset by hand." CR>)
  (<VERB? PUSH>
   <COND (,LDG-PULSE-5-USED <TELL "The copied double notch can be read clearly." CR>)
         (<NOT ,LDG-PULSE-4-USED> <TELL "Listen for an actual pulse at the tone pipe first: a motionless comb proves only that there is a comb." CR>)
         (T <SETG LDG-PULSE-5-USED T> <TELL "You press the comb into soft black ink. The double mark corresponds to both time stamps on tonight's strip: two pulses, not two stories." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PULSE-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The gasket keeps the tone cable away from standing water. If it let water through, a clean double notch would be impossible." CR>)
  (<VERB? RUB>
   <COND (,LDG-PULSE-6-USED <TELL "It is wet precisely where it should be." CR>)
         (T <SETG LDG-PULSE-6-USED T> <TELL "The moss is wet at the top only. The signal path stayed dry; the weather can be ruled out as the cause of the clock disagreement." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PULSE-7-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "The holes repeat in a six-position band. It is possible to align paper without guessing which public clock to trust." CR>)
  (<VERB? SEARCH LOOK-INSIDE>
   <COND (,LDG-PULSE-7-USED <TELL "The band has no splice in it." CR>)
         (<NOT ,LDG-PULSE-5-USED> <TELL "Compare the double mark from the printer comb before aligning " THE ,LDG-PULSE-7-FIX ,PERIOD>)
         (T <SETG LDG-PULSE-7-USED T> <FCLEAR ,LDG-PULSE-IMPRESSION ,INVISIBLE>
            <THIS-IS-IT ,LDG-PULSE-IMPRESSION> <TELL "The band brackets 11:57 and 12:03. There is no break where a person could have quietly substituted an earlier time. A loose inked pulse impression slips clear of the tape." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PULSE-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "One scale is for pulses; the lower scale is for time elapsed. You do not need to read both to know the difference." CR>)
  (<VERB? TURN SPIN>
   <COND (,LDG-PULSE-8-USED <TELL "The testing dial stays fixed at the sixth interval." CR>)
         (T <SETG LDG-PULSE-8-USED T> <TELL "Six marks turn under one resting hand. The case depends on a measured interval, not on remembering the sound of twelve." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PULSE-9-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The slide holds the accepted standard. The independent tests belong alongside it only if the two time marks are accounted for." CR>)
  (<VERB? PUSH>
   <COND (,LDG-PULSE-9-USED <TELL "The comparison remains in the proof window where Venn can inspect it." CR>)
         (<NOT ,LDG-PULSE-7-USED> <TELL "Line up the punched tape against the tested printer mark first." CR>)
         (T <SETG LDG-PULSE-9-USED T> <TELL "You set the pulse test beside both recorded weights. The resulting report clears the weigh clerk without treating a faulty wall clock as evidence of forgery." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PULSE-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "A calibrated slide cants toward a light out over the scale house. The way leads down to Quiet Dial." CR>
  <COND (,LDG-PULSE-7-USED <TELL "The opened way runs south to Tone Pipe." CR>)
        (T <TELL "A closed connecting way runs south toward Tone Pipe." CR>)>
  <RTRUE>)>>

; Arbitration offices
<GLOBAL LDG-FILE-1-USED <>>
<GLOBAL LDG-FILE-2-USED <>>
<GLOBAL LDG-FILE-3-USED <>>
<GLOBAL LDG-FILE-4-USED <>>
<GLOBAL LDG-FILE-5-USED <>>
<GLOBAL LDG-FILE-6-USED <>>
<GLOBAL LDG-FILE-7-USED <>>
<GLOBAL LDG-FILE-8-USED <>>
<GLOBAL LDG-FILE-9-USED <>>
<ROUTINE LDG-FILE-1-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "The docket assigns one box to a public record and gives a second number to the copy obtainable by an interested person." CR>)
  (<VERB? READ>
   <COND (,LDG-FILE-1-USED <TELL "The two numbers are distinct, as they ought to be." CR>)
         (T <SETG LDG-FILE-1-USED T> <TELL "Venn's predecessor numbered the copy separately so a creditor could not remove it with the original." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-FILE-2-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Two faces of the same carbon bear different names. Only the bottom face records who asked for each copy." CR>)
  (<VERB? TURN SPIN>
   <COND (,LDG-FILE-2-USED <TELL "The request side stays face up." CR>)
         (T <SETG LDG-FILE-2-USED T> <TELL "“Assessor” is on the request side, not the proof side. Asking for the evidence could not give him a right to possess it." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-FILE-2-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "The copying seat is rubbed smooth where the double carbon used to be weighted. Ways lead west to Filing Lobby and south to Mandate Landing." CR>
  <COND (,LDG-FILE-6-USED <TELL "The opened way runs north to Arbitrator's Return." CR>)
        (T <TELL "A closed connecting way runs north toward Arbitrator's Return." CR>)>
  <RTRUE>)>>
<ROUTINE LDG-FILE-3-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Under the public finding there is one way to withhold names temporarily: those of observers, not the names of principals." CR>)
  (<VERB? READ>
   <COND (,LDG-FILE-3-USED <TELL "There is nothing in the clause that makes an accusation automatically true." CR>)
         (T <SETG LDG-FILE-3-USED T> <TELL "You find the line that makes a secret verdict impossible. A copy can be held back; the signed finding can't." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-FILE-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The grille lets an unauthenticated note fall through a narrow slot without touching the finding seal." CR>)
  (<VERB? OPEN>
   <COND (,LDG-FILE-4-USED <FSET ,LDG-FILE-4-FIX ,OPENBIT> <TELL "The anonymous note is still outside the evidence cabinet." CR>)
         (T <SETG LDG-FILE-4-USED T> <FSET ,LDG-FILE-4-FIX ,OPENBIT> <TELL "The bottom hook holds an unsigned allegation. Somebody wanted the hearing to begin with a name instead of a weight, and couldn't be bothered to sign." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-FILE-4-FIX ,OPENBIT> <FCLEAR ,LDG-FILE-4-FIX ,OPENBIT>
          <TELL "You close " THE ,LDG-FILE-4-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-FILE-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Rebinding will mark a correction as addendum rather than an alteration. The copying chair can tell whose request a correction may be mistaken for." CR>)
  (<VERB? MOVE>
   <COND (,LDG-FILE-5-USED <TELL "The knot is on the addendum, leaving the original page free." CR>)
         (<NOT ,LDG-FILE-2-USED> <TELL "Check the double carbon before tying a correction to a box that may not contain the copy." CR>)
         (T <SETG LDG-FILE-5-USED T> <TELL "You pull the two ends together without covering the original. There is room to correct the time without erasing who first wrote it down." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-FILE-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "A public copy is made with the day stamp while the original stays untarnished. There is a narrow setting for an acknowledged amendment." CR>)
  (<VERB? PUSH>
   <COND (,LDG-FILE-6-USED <TELL "The marks stand beside each other without hiding either." CR>)
         (<NOT ,LDG-FILE-5-USED> <TELL "Tie the correction to the proper copy in the red thread room before stamping it." CR>)
         (T <SETG LDG-FILE-6-USED T> <TELL "You stamp the correction separately. Anyone reading it tomorrow can see both dates and whichever version gave rise to the accusation." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-FILE-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The cabinet supplies a duplicate for those unable to pay a copy fee. The last tick is the only one that wasn't charged." CR>)
  (<VERB? RUB>
   <COND (,LDG-FILE-7-USED <TELL "The graphite is just sharp enough to distinguish from the earlier marks." CR>)
         (T <SETG LDG-FILE-7-USED T> <TELL "A fifth tick shows through in graphite. The clerk made that copy for a person on a porter’s wage, not for a collector." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-FILE-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The strip is only for an exhibited object. Filing additional evidence on a finding wouldn't put it there without authentication." CR>)
  (<VERB? RUB>
   <COND (,LDG-FILE-8-USED <TELL "The unfinished line helps you remember not to complete it by habit." CR>)
         (T <SETG LDG-FILE-8-USED T> <TELL "The bench is cold enough that you would sign too quickly just to get up. The blank ought to stay blank until a real thing is there." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-FILE-9-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "The addendum records who filed a correction and whether it came from proper custody. The original finding still has to be signed at the hearing." CR>)
  (<VERB? READ>
   <COND (,LDG-FILE-9-USED <TELL "The extra matter will not be confused with the finding of theft." CR>)
         (<NOT ,LDG-FILE-6-USED> <TELL "A legitimate correction needs an authenticated entry, not just a thread. Press the clasp die in the binder's room." CR>)
         (T <SETG LDG-FILE-9-USED T> <TELL "There is room to report that someone pressured a worker to accept the loss before the evidence was complete. Venn will enter it as a separate matter." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-FILE-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "The posted addendum has a small unlaced eye where an appeal can be attached. The way leads east to Faded Bench." CR>
  <COND (,LDG-FILE-6-USED <TELL "The opened way runs south to Copying Seat." CR>)
        (T <TELL "A closed connecting way runs south toward Copying Seat." CR>)>
  <COND (,LDG-FILE-6-USED <TELL "An open passage leads northeast to Staff Postroom." CR>)
        (T <TELL "A closed passage runs northeast toward Staff Postroom." CR>)>
  <RTRUE>)>>

; Packing and the false seal
<GLOBAL LDG-PACK-1-USED <>>
<GLOBAL LDG-PACK-2-USED <>>
<GLOBAL LDG-PACK-3-USED <>>
<GLOBAL LDG-PACK-4-USED <>>
<GLOBAL LDG-PACK-5-USED <>>
<GLOBAL LDG-PACK-6-USED <>>
<GLOBAL LDG-PACK-7-USED <>>
<GLOBAL LDG-PACK-8-USED <>>
<GLOBAL LDG-PACK-9-USED <>>
<ROUTINE LDG-PACK-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The long edge matches the assay hinge, not the seal at the other end of the crate. Neither would need to touch the outer chalk." CR>)
  (<VERB? TURN SPIN>
   <COND (,LDG-PACK-1-USED <TELL "The template still fits along the hinge edge." CR>)
         (T <SETG LDG-PACK-1-USED T> <TELL "The template lies against the grain without crossing the chalk line. The right kind of key could open the crate cleanly." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PACK-2-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "A bottle of citrus oil was used for freeing hinge pins. The bath draws the scent under the metal, not onto a dispatch mark." CR>)
  (<VERB? OPEN>
   <COND (,LDG-PACK-2-USED <FSET ,LDG-PACK-2-FIX ,OPENBIT> <TELL "The open pot is still too sharp to keep under your nose." CR>)
         (T <SETG LDG-PACK-2-USED T> <FSET ,LDG-PACK-2-FIX ,OPENBIT> <TELL "The sharper smell is exactly what hung around the key cabinet. You can now distinguish a trace left by assaying from one left by packing." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-PACK-2-FIX ,OPENBIT> <FCLEAR ,LDG-PACK-2-FIX ,OPENBIT>
          <TELL "You close " THE ,LDG-PACK-2-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PACK-3-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The backing keeps the chalk on the package while an assessor leans the weight forward to open the other end." CR>)
  (<VERB? PUSH>
   <COND (,LDG-PACK-3-USED <TELL "The two ends remain independently supported." CR>)
         (<NOT ,LDG-PACK-1-USED> <TELL "See which way the fluted template fits before pressing the parcel backing." CR>)
         (T <SETG LDG-PACK-3-USED T> <TELL "Pressure raises the assay edge but doesn't touch the far side of the form. The chalk could survive as Ives left it." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PACK-3-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "A block of wooden backing sits under a paper shape that does not quite cover it. Ways lead south to Pin Bath and west to Wax Sample Room." CR>
  <COND (,LDG-PACK-6-USED <TELL "The opened way runs northeast to Release Counter." CR>)
        (T <TELL "A closed connecting way runs northeast toward Release Counter." CR>)>
  <RTRUE>)>>
<ROUTINE LDG-PACK-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "An assay stamp would return to the first mark. A dispatch mark, made with chalk, would smear if somebody disturbed that end." CR>)
  (<VERB? RUB>
   <COND (,LDG-PACK-4-USED <TELL "You leave no print of your own in it." CR>)
         (T <SETG LDG-PACK-4-USED T> <TELL "The shallow edge is warm enough to take a second impression, which is exactly why the rosette alone cannot identify whose hand made the first." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PACK-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Four brass corners have already been cut out; they mark where someone could lift the instrument without folding its tray." CR>)
  (<VERB? MOVE>
   <COND (,LDG-PACK-5-USED <TELL "The missing corners are cut clean rather than torn." CR>)
         (T <SETG LDG-PACK-5-USED T> <TELL "The long shape stays true while the backing lets go. A sleeve could conceal a folded tray without looking full from the corridor." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PACK-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The two samples let someone examine the effect of ordinary lifting without handling actual evidence." CR>)
  (<VERB? PUSH>
   <COND (,LDG-PACK-6-USED <TELL "The trial traces have not bled into one another." CR>)
         (<NOT <AND ,LDG-PACK-2-USED ,LDG-PACK-3-USED>> <TELL "Check the oilpot and fit the parcel backing before copying the crate’s traces." CR>)
         (T <SETG LDG-PACK-6-USED T> <TELL "You make a clean trial on the assay edge. The orange trace is at one end; the chalk remains untouched at the other." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PACK-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The canvas is fulled smooth along the inside. Anything dragged out under it would have left darker streaks." CR>)
  (<VERB? MOVE>
   <COND (,LDG-PACK-7-USED <TELL "The old strap returns to its notch." CR>)
         (T <SETG LDG-PACK-7-USED T> <TELL "The underside still has clean yarn. Eleven pounds came out by hand, not through a doorway wide enough for a crate." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PACK-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The light makes the shadow for one thing of that length. Shape is corroboration and not as strong as finding the instrument." CR>)
  (<VERB? TURN SPIN>
   <COND (,LDG-PACK-8-USED <TELL "The profile has a curved edge that paper doesn't have." CR>)
         (<NOT ,LDG-PACK-5-USED> <TELL "Find out how the felt tray collapses on the packing loom before matching the shadow of a sleeve." CR>)
         (T <SETG LDG-PACK-8-USED T> <TELL "The astrolabe would fit with its ring turned in. A genuinely flat invoice bundle would not throw anything like this bent shadow." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PACK-9-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Someone cast it deliberately without a lock so apprentices could see how an assessor opens the far edge without leaving a split trace." CR>)
  (<VERB? MOVE>
   <COND (,LDG-PACK-9-USED <TELL "The free latch has proved the possible method, not a name." CR>)
         (<NOT ,LDG-PACK-6-USED> <TELL "Do the chalk trial before treating a click from a practice latch as a reconstruction." CR>)
         (T <SETG LDG-PACK-9-USED T> <TELL "With the trial board laid out in your memory, the catch behaves plainly: a dispatched crate and an opened crate can look identical from two steps away." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-PACK-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "The dented practice latch is the farthest bit of workshop anyone could reach from the locked cage. The way leads west to Assay Window." CR>
  <COND (,LDG-PACK-6-USED <TELL "The opened way runs southwest to Double Form." CR>)
        (T <TELL "A closed connecting way runs southwest toward Double Form." CR>)>
  <COND (,LDG-DAWN-8-USED <TELL "An open passage leads northwest to Departure Arch." CR>)
        (T <TELL "A closed passage runs northwest toward Departure Arch." CR>)>
  <RTRUE>)>>

; The bidders' parlours
<GLOBAL LDG-BID-1-USED <>>
<GLOBAL LDG-BID-2-USED <>>
<GLOBAL LDG-BID-3-USED <>>
<GLOBAL LDG-BID-4-USED <>>
<GLOBAL LDG-BID-5-USED <>>
<GLOBAL LDG-BID-6-USED <>>
<GLOBAL LDG-BID-7-USED <>>
<GLOBAL LDG-BID-8-USED <>>
<GLOBAL LDG-BID-9-USED <>>
<ROUTINE LDG-BID-1-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Reservations for Lots 8 and 10 stand in ink. The number between them bears neither a bid nor an exit clearance." CR>)
  (<VERB? READ>
   <COND (,LDG-BID-1-USED <TELL "The open line remains a line for a different auction." CR>)
         (T <SETG LDG-BID-1-USED T> <TELL "Lot 9 was pledged for a future sale. Its present value was meant to remain a blank no matter who brought it back tonight." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-BID-2-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The glasses only face the gallery. They could give someone a look at an object without any way to know who carried it away later." CR>)
  (<VERB? OPEN>
   <COND (,LDG-BID-2-USED <FSET ,LDG-BID-2-FIX ,OPENBIT> <TELL "You let the glasses rest open, aimed where they actually reach." CR>)
         (T <SETG LDG-BID-2-USED T> <FSET ,LDG-BID-2-FIX ,OPENBIT> <TELL "The halves swing out but point at the public step, not down to the cage. A claimed eyewitness could not have seen the assay latch from this chair." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-BID-2-FIX ,OPENBIT> <FCLEAR ,LDG-BID-2-FIX ,OPENBIT>
          <TELL "You close " THE ,LDG-BID-2-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-BID-3-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The panel folds inward so an assessor standing in the gallery cannot see a private bidder’s confirmation desk." CR>)
  (<VERB? MOVE>
   <COND (,LDG-BID-3-USED <TELL "The pleats keep the confirmation desk out of view." CR>)
         (T <SETG LDG-BID-3-USED T> <TELL "The confirmation space is screened from every assessor's chair. No one sitting here had good reason to know whether a sale was completed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-BID-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "You can place a brass instrument here without displaying its paperwork. The same model could be sold twice if nobody asks which sale transfers title." CR>)
  (<VERB? OPEN>
   <COND (,LDG-BID-4-USED <FSET ,LDG-BID-4-FIX ,OPENBIT> <TELL "The promise is small enough to hide under a coin." CR>)
         (T <SETG LDG-BID-4-USED T> <FSET ,LDG-BID-4-FIX ,OPENBIT> <TELL "There is a pencilled promise under the velvet. Orr was to name a likely buyer, but title was not his to give." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-BID-4-FIX ,OPENBIT> <FCLEAR ,LDG-BID-4-FIX ,OPENBIT>
          <TELL "You close " THE ,LDG-BID-4-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-BID-4-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "A folded paper rostrum has a square of blank black velvet ready to show something round. Ways lead down to Registry Overlook and north to Inspection Landing." CR>
  <COND (,LDG-BID-7-USED <TELL "The opened way runs southwest to Overlook Return." CR>)
        (T <TELL "A closed connecting way runs southwest toward Overlook Return." CR>)>
  <RTRUE>)>>
<ROUTINE LDG-BID-5-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "A guarantee names the people who owe if payment fails, not the person who can claim the goods before payment clears." CR>)
  (<VERB? READ>
   <COND (,LDG-BID-5-USED <TELL "You keep the words “after payment” in sight." CR>)
         (<NOT ,LDG-BID-1-USED> <TELL "Read the reservation tag before treating a guarantee as proof of a finished auction." CR>)
         (T <SETG LDG-BID-5-USED T> <TELL "The receiving party was entitled to inspect Lot 9, not to take it. The temptation was to manufacture a loss before a second reading of this slip." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-BID-6-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The columns record request and authority. A powerful person can insist those are the same entry until another person reads them aloud." CR>)
  (<VERB? RUB>
   <COND (,LDG-BID-6-USED <TELL "The empty column stays empty when you read it twice." CR>)
         (T <SETG LDG-BID-6-USED T> <TELL "The first chalk line shows the request for Lot 9; the authority column is empty. That absence is not a substitute for tracing the key." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-BID-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The clasp opens from the lower end. The guarantee has a date; it might tell you which of two different copies could be genuine." CR>)
  (<VERB? OPEN>
   <COND (,LDG-BID-7-USED <FSET ,LDG-BID-7-FIX ,OPENBIT> <TELL "The two clauses can both be read without resealing the contract." CR>)
         (<NOT ,LDG-BID-5-USED> <TELL "Check the date on the blue guarantee before you try to decide which copy came first." CR>)
         (T <SETG LDG-BID-7-USED T> <FSET ,LDG-BID-7-FIX ,OPENBIT> <TELL "The earlier copy affords no early possession. An uninitialled addition on the upper one could have emboldened somebody who mistook a promise for a receipt." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-BID-7-FIX ,OPENBIT> <FCLEAR ,LDG-BID-7-FIX ,OPENBIT>
          <TELL "You close " THE ,LDG-BID-7-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-BID-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "It is the size of a signature stroke; it could touch paper without holding enough oil to free a hinge." CR>)
  (<VERB? RUB>
   <COND (,LDG-BID-8-USED <TELL "The dried brush is not your source of orange oil." CR>)
         (T <SETG LDG-BID-8-USED T> <TELL "It feels like stiff hair, not cloth. The bristles smell of grey ink, not oranges." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-BID-9-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "It lists who had an advantageous motive. A finding based on it alone would name most of the room." CR>)
  (<VERB? READ>
   <COND (,LDG-BID-9-USED <TELL "The question of motive now has its own line, outside the evidentiary columns." CR>)
         (<NOT ,LDG-BID-7-USED> <TELL "Read both contract copies first. An advantageous motive is not enough to know what each bidder expected." CR>)
         (T <SETG LDG-BID-9-USED T> <TELL "You separate motive from custody in the margin. The contract explains why someone might want the brass; only the whereabouts of the key can put it in his hand." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-BID-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "A muted schedule sits in a felt strip to keep the window from rattling against the auctioneer's names. The way leads east to Parlour Sink." CR>
  <COND (,LDG-BID-7-USED <TELL "The opened way runs northeast to Auctioneer's Spare Room." CR>)
        (T <TELL "A closed connecting way runs northeast toward Auctioneer's Spare Room." CR>)>
  <RTRUE>)>>

; The morning launch annex
<GLOBAL LDG-DAWN-1-USED <>>
<GLOBAL LDG-DAWN-2-USED <>>
<GLOBAL LDG-DAWN-3-USED <>>
<GLOBAL LDG-DAWN-4-USED <>>
<GLOBAL LDG-DAWN-5-USED <>>
<GLOBAL LDG-DAWN-6-USED <>>
<GLOBAL LDG-DAWN-7-USED <>>
<GLOBAL LDG-DAWN-8-USED <>>
<GLOBAL LDG-DAWN-9-USED <>>
<ROUTINE LDG-DAWN-1-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The rope calls one shift before dawn. There is a notch that would let a clerk sound only one side of the pier." CR>)
  (<VERB? MOVE>
   <COND (,LDG-DAWN-1-USED <TELL "The one reply dies up inside the shaft." CR>)
         (T <SETG LDG-DAWN-1-USED T> <TELL "One side answers; nobody responds on the other. The disputed shipment hasn't yet been acknowledged by the boatmen." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-DAWN-2-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "A seam isolates objects in dispute from signed loads. The bell notch decides which papers can be moved to the morning side." CR>)
  (<VERB? SEARCH LOOK-INSIDE>
   <COND (,LDG-DAWN-2-USED <TELL "Only the signed papers belong on the forward tray." CR>)
         (<NOT ,LDG-DAWN-1-USED> <TELL "Check which side of the concourse answers the bell before relying on the morning tray." CR>)
         (T <SETG LDG-DAWN-2-USED T> <TELL "The disputed cell is empty. This lot cannot be recovered by seizing the next shipment; someone must make the finding tonight." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-DAWN-2-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "A divided felt tray still keeps wet documents away from dry evidence at the sorting table. Ways lead west to Dispatch Concourse and south to Sack Room." CR>
  <COND (,LDG-DAWN-8-USED <TELL "The opened way runs northeast to Departure Arch." CR>)
        (T <TELL "A closed connecting way runs northeast toward Departure Arch." CR>)>
  <RTRUE>)>>
<ROUTINE LDG-DAWN-3-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "Listening to a porter doesn't establish that he carried something. The numbered linen band claims who was assigned a load, not who touched it." CR>)
  (<VERB? READ>
   <COND (,LDG-DAWN-3-USED <TELL "The linen is folded under the assigned load." CR>)
         (T <SETG LDG-DAWN-3-USED T> <TELL "Ives's mark is on the scale batch, where anyone could see it. His knot is not on the outgoing side and never has been." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-DAWN-4-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "There is a dry place to stand before accusing someone in the rain. The lantern hinge is free of the orange oil used on the assay equipment." CR>)
  (<VERB? OPEN>
   <COND (,LDG-DAWN-4-USED <FSET ,LDG-DAWN-4-FIX ,OPENBIT> <TELL "You leave the lantern tilted halfway to the steps." CR>)
         (T <SETG LDG-DAWN-4-USED T> <FSET ,LDG-DAWN-4-FIX ,OPENBIT> <TELL "You find a tiny shelter of reflected light on the step. A person could wait here without looking like a fugitive from the registry." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-DAWN-4-FIX ,OPENBIT> <FCLEAR ,LDG-DAWN-4-FIX ,OPENBIT>
          <TELL "You close " THE ,LDG-DAWN-4-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-DAWN-5-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The bright tag edge is for a consignment not actually accepted. The morning tray puts any disputed consignment on the hold side." CR>)
  (<VERB? RUB>
   <COND (,LDG-DAWN-5-USED <TELL "The unfilled place still means no acceptance." CR>)
         (<NOT ,LDG-DAWN-2-USED> <TELL "Check the disputed cell of the felt tray before treating an empty tag as a signed departure." CR>)
         (T <SETG LDG-DAWN-5-USED T> <TELL "You trace the cutout. Nothing should happen to Ives after dawn before a real acceptance is entered on this side." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-DAWN-6-FIX-F ()
 <COND
  (<VERB? EXAMINE> <TELL "The last completed column was entered before nine. The blank next column does not let a carrier manufacture a request." CR>)
  (<VERB? READ>
   <COND (,LDG-DAWN-6-USED <TELL "The return line waits for a real object." CR>)
         (T <SETG LDG-DAWN-6-USED T> <TELL "The morning keeper has reserved a line marked return to public custody. Whoever restores the lot can sign it in without sending it to somebody privately." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-DAWN-7-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The wax is worn at the back where observers stood, not where loaders needed to see the consignments." CR>)
  (<VERB? RUB>
   <COND (,LDG-DAWN-7-USED <TELL "The wax turns matt in the cold again." CR>)
         (T <SETG LDG-DAWN-7-USED T> <TELL "A row of fingertips has softened the edge. Only one of them was trained to lift a crate; the others came to watch without signing blame." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-DAWN-8-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "Disputed tags and completed receipts go through separate openings. The rail and books together can show which way a missing object should come back." CR>)
  (<VERB? MOVE>
   <COND (,LDG-DAWN-8-USED <TELL "The return slot remains ready for a signed finding." CR>)
         (<NOT <AND ,LDG-DAWN-5-USED ,LDG-DAWN-6-USED>> <TELL "Check the empty dispatch tag and the receipt book before you open either side of the catch." CR>)
         (T <SETG LDG-DAWN-8-USED T> <TELL "You open the return side without releasing anything to the pier. What the hearing recovers stays in public custody instead of becoming another private claim." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-DAWN-9-FIX-F ()
 <COND
  (<VERB? EXAMINE SEARCH> <TELL "The shutter separates the waiting hall from the morning run; boat hands can see an accepted lot when it is ready." CR>)
  (<VERB? OPEN>
   <COND (,LDG-DAWN-9-USED <FSET ,LDG-DAWN-9-FIX ,OPENBIT> <TELL "The shutter holds half-open without putting anyone to sea." CR>)
         (T <SETG LDG-DAWN-9-USED T> <FSET ,LDG-DAWN-9-FIX ,OPENBIT> <TELL "Nobody calls for the lot. You return to the hearing knowing the building can wait for a better answer than the easiest one." CR>)>)
  (<VERB? CLOSE>
   <COND (<FSET? ,LDG-DAWN-9-FIX ,OPENBIT> <FCLEAR ,LDG-DAWN-9-FIX ,OPENBIT>
          <TELL "You close " THE ,LDG-DAWN-9-FIX "." CR>)
         (T <TELL "It is already closed." CR>)>)
  (T <RFALSE>)>>
<ROUTINE LDG-DAWN-9-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "Cold light makes a line through the thin dawn shutter and does not yet touch the water. The way leads south to Holding Turn." CR>
  <COND (,LDG-DAWN-8-USED <TELL "The opened way runs southwest to Sorting Table." CR>)
        (T <TELL "A closed connecting way runs southwest toward Sorting Table." CR>)>
  <COND (,LDG-DAWN-8-USED <TELL "An open passage leads southeast to Release Counter." CR>)
        (T <TELL "A closed passage runs southeast toward Release Counter." CR>)>
  <RTRUE>)>>

<ROUTINE LDG-ANNEX-HINT ()
 <COND
  (<EQUAL? ,HERE ,LDG-QUAY-1>
   <TELL "Try to open folded tariff. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-QUAY-2>
   <TELL "Try to search dispatch groove. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-QUAY-3>
   <TELL "Try to rub numbered mooring. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-QUAY-4>
   <TELL "Try to pull inspection flag. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-QUAY-5>
   <COND (<NOT ,LDG-QUAY-2-USED> <TELL "Follow the dispatch groove down the cobbled ramp before moving a working crane." CR>)
         (T <TELL "Try to pull crane clutch." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-QUAY-6>
   <TELL "Try to turn tide pin. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-QUAY-7>
   <TELL "Try to pull oilskin curtain. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-QUAY-8>
   <COND (<NOT <AND ,LDG-QUAY-4-USED ,LDG-QUAY-6-USED>> <TELL "Check both the inspection flag and the stamped tide pin before reading the unreceipted impression." CR>)
         (T <TELL "Try to open receipt clip." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-QUAY-9>
   <TELL "Try to turn worn turnplate. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-CREW-1>
   <TELL "Try to touch darning hoop. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-CREW-2>
   <TELL "Try to turn wage card. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-CREW-3>
   <TELL "Try to rub white chalk bar. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-CREW-4>
   <TELL "Try to open accordion shelf. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-CREW-5>
   <TELL "Try to open enamel lid. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-CREW-6>
   <TELL "Try to knock on loose bootplate. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-CREW-7>
   <COND (<NOT ,LDG-CREW-2-USED> <TELL "The wheel indexes the active face of the wage card. Turn the card at the relief desk first." CR>)
         (T <TELL "Try to turn overtime wheel." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-CREW-8>
   <COND (<NOT ,LDG-CREW-7-USED> <TELL "There is no useful appeal without the number from " THE ,LDG-CREW-7-FIX ,PERIOD>)
         (T <TELL "Try to open union tube." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-CREW-9>
   <TELL "Try to listen to wooden whistle. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PULSE-1>
   <TELL "Try to pull pendulum catch. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PULSE-2>
   <TELL "Try to touch minute socket. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PULSE-3>
   <TELL "Try to wind amber rotor. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PULSE-4>
   <COND (<NOT ,LDG-PULSE-3-USED> <TELL "The striker isn't charged yet. Wind the amber rotor on the governor steps." CR>)
         (T <TELL "Try to listen to tone striker." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PULSE-5>
   <COND (<NOT ,LDG-PULSE-4-USED> <TELL "Listen for an actual pulse at the tone pipe first: a motionless comb proves only that there is a comb." CR>)
         (T <TELL "Try to push printer comb." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PULSE-6>
   <TELL "Try to touch moss gasket. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PULSE-7>
   <COND (<NOT ,LDG-PULSE-5-USED> <TELL "Compare the double mark from the printer comb before aligning " THE ,LDG-PULSE-7-FIX ,PERIOD>)
         (T <TELL "Try to search punched tape." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PULSE-8>
   <TELL "Try to turn stop dial. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PULSE-9>
   <COND (<NOT ,LDG-PULSE-7-USED> <TELL "Line up the punched tape against the tested printer mark first." CR>)
         (T <TELL "Try to push calibrated slide." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-FILE-1>
   <TELL "Try to read lockbox docket. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-FILE-2>
   <TELL "Try to turn double carbon. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-FILE-3>
   <TELL "Try to read shutters clause. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-FILE-4>
   <TELL "Try to open vent grille. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-FILE-5>
   <COND (<NOT ,LDG-FILE-2-USED> <TELL "Check the double carbon before tying a correction to a box that may not contain the copy." CR>)
         (T <TELL "Try to pull fine red tie." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-FILE-6>
   <COND (<NOT ,LDG-FILE-5-USED> <TELL "Tie the correction to the proper copy in the red thread room before stamping it." CR>)
         (T <TELL "Try to press clasp die." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-FILE-7>
   <TELL "Try to rub cabinet tally. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-FILE-8>
   <TELL "Try to touch empty name line. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-FILE-9>
   <COND (<NOT ,LDG-FILE-6-USED> <TELL "A legitimate correction needs an authenticated entry, not just a thread. Press the clasp die in the binder's room." CR>)
         (T <TELL "Try to read posted addendum." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PACK-1>
   <TELL "Try to turn fluted template. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PACK-2>
   <TELL "Try to open orange oilpot. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PACK-3>
   <COND (<NOT ,LDG-PACK-1-USED> <TELL "See which way the fluted template fits before pressing the parcel backing." CR>)
         (T <TELL "Try to press wooden backing." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PACK-4>
   <TELL "Try to touch pressed rosette. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PACK-5>
   <TELL "Try to pull felt stretcher. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PACK-6>
   <COND (<NOT <AND ,LDG-PACK-2-USED ,LDG-PACK-3-USED>> <TELL "Check the oilpot and fit the parcel backing before copying the crate’s traces." CR>)
         (T <TELL "Try to push trial board." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PACK-7>
   <TELL "Try to pull packing strap. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PACK-8>
   <COND (<NOT ,LDG-PACK-5-USED> <TELL "Find out how the felt tray collapses on the packing loom before matching the shadow of a sleeve." CR>)
         (T <TELL "Try to turn brass profile." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-PACK-9>
   <COND (<NOT ,LDG-PACK-6-USED> <TELL "Do the chalk trial before treating a click from a practice latch as a reconstruction." CR>)
         (T <TELL "Try to pull dented practice latch." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-BID-1>
   <TELL "Try to read copper reservation. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-BID-2>
   <TELL "Try to open blue opera glasses. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-BID-3>
   <TELL "Try to pull viewing screen. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-BID-4>
   <TELL "Try to unfold paper rostrum. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-BID-5>
   <COND (<NOT ,LDG-BID-1-USED> <TELL "Read the reservation tag before treating a guarantee as proof of a finished auction." CR>)
         (T <TELL "Try to read blue guarantee." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-BID-6>
   <TELL "Try to rub calling slate. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-BID-7>
   <COND (<NOT ,LDG-BID-5-USED> <TELL "Check the date on the blue guarantee before you try to decide which copy came first." CR>)
         (T <TELL "Try to open silver clasp." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-BID-8>
   <TELL "Try to touch dried brush. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-BID-9>
   <COND (<NOT ,LDG-BID-7-USED> <TELL "Read both contract copies first. An advantageous motive is not enough to know what each bidder expected." CR>)
         (T <TELL "Try to read muted schedule." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-DAWN-1>
   <TELL "Try to pull morning bell rope. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-DAWN-2>
   <COND (<NOT ,LDG-DAWN-1-USED> <TELL "Check which side of the concourse answers the bell before relying on the morning tray." CR>)
         (T <TELL "Try to search divided tray." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-DAWN-3>
   <TELL "Try to read carrier band. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-DAWN-4>
   <TELL "Try to open hooded lantern. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-DAWN-5>
   <COND (<NOT ,LDG-DAWN-2-USED> <TELL "Check the disputed cell of the felt tray before treating an empty tag as a signed departure." CR>)
         (T <TELL "Try to rub absent dispatch tag." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-DAWN-6>
   <TELL "Try to read plain receipt book. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-DAWN-7>
   <TELL "Try to touch tallow marker. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-DAWN-8>
   <COND (<NOT <AND ,LDG-DAWN-5-USED ,LDG-DAWN-6-USED>> <TELL "Check the empty dispatch tag and the receipt book before you open either side of the catch." CR>)
         (T <TELL "Try to pull double catch." CR>)>
   <RTRUE>)
  (<EQUAL? ,HERE ,LDG-DAWN-9>
   <TELL "Try to open dawn shutter. The route is optional; the original investigation is still open behind you." CR>
   <RTRUE>)
  (T <RFALSE>)>>

<ROUTINE LDG-RETURN-DETAIL ()
 <COND
  (,LDG-DAWN-8-USED <TELL "Venn uses the return slot you prepared. The astrolabe stays in public custody while the hearing closes." CR CR>)
  (,LDG-CREW-8-USED <TELL "Venn takes the wages appeal without asking Ives to sign away anything. Six hours go back beside his name." CR CR>)
  (,LDG-FILE-9-USED <TELL "The pressure on Ives gets its own addendum, on paper no one can quietly mistake for the theft finding." CR CR>)
  (,LDG-PULSE-9-USED <TELL "Beside the recovered brass Venn places the independent pulse test. The weigh clerk’s work remains on the record." CR CR>)
  (,LDG-PACK-9-USED <TELL "Venn writes down the distinction your trial established: an untouched dispatch mark was not an untouched crate." CR CR>)
  (,LDG-BID-9-USED <TELL "The motive stays in the margin where you put it. It puts no bidder’s name under an accusation." CR CR>)
  (,LDG-QUAY-8-USED <TELL "Venn adds that the quay admitted hand baggage without an inspection, not that everyone carrying a sleeve was guilty." CR CR>)
  (T <RFALSE>)>>

;"An impression is a real portable corroboration. No amount of guessing at
  the clock or signing the panel will make it evidence without the test."
<GLOBAL LDG-IMPRESSION-MATCHED <>>
<GLOBAL LDG-IMPRESSION-FILED <>>

<SYNTAX COMPARE OBJECT (HELD CARRIED HAVE) WITH OBJECT (ON-GROUND IN-ROOM) = V-LDG-COMPARE>

<ROUTINE V-LDG-COMPARE ()
 <COND
  (<NOT <EQUAL? ,PRSO ,LDG-PULSE-IMPRESSION>> <TELL "Those two things give you no comparable marks." CR>)
  (<NOT <EQUAL? ,PRSI ,MSCALE>> <TELL "An impression from the clock shop should be checked at the scale printer, not copied into any ledger you happen to find." CR>)
  (,LDG-IMPRESSION-MATCHED <TELL "The two pulse marks still match the scale printer's double notch." CR>)
  (T <SETG LDG-IMPRESSION-MATCHED T>
   <TELL "The double notch on the impression fits the scale printer's own mark. This corroborates the time without depending on the wall clock or Ives's word." CR>)>>

<ROUTINE LDG-PULSE-IMPRESSION-F ()
 <COND
  (<VERB? EXAMINE READ> <TELL "Two double notches mark 11:57 and 12:03. Venn would want this compared with the scale printer itself, not just another copy of the times." CR>)
  (<AND <VERB? GIVE> <EQUAL? ,PRSI ,MVENN>>
   <COND (,LDG-IMPRESSION-FILED <TELL "Venn finishes her comparison note and slides the impression back into your hand." CR>)
         (<NOT ,LDG-IMPRESSION-MATCHED> <TELL "“Compare it with the scale printer,” Venn says. “I won't put in another untested clock.”" CR>)
         (T <SETG LDG-IMPRESSION-FILED T>
            <TELL "Venn records an independently authenticated interval beside the weight. She leaves the impression with you until someone can sign for the lot itself." CR>)>)>>

<ROUTINE LDG-CREW-8-LOOK (RARG)
 <COND (<EQUAL? .RARG ,M-LOOK> <TELL "A dull tin union tube protrudes from between two bits of dark panelling in the postroom. Ways lead north to Piecework Alcove and up to Return Landing." CR>
  <COND (,LDG-FILE-6-USED <TELL "An open passage leads southwest to Arbitrator’s Return." CR>)
        (T <TELL "A closed passage runs southwest toward Arbitrator’s Return." CR>)>
  <RTRUE>)>>

;"Reader choices."
<ROUTINE SUGGEST-ACTIONS ()
 <LDG-SIDE-CHOICES>
 <LDG-CONNECTING-ROUTES>
 <LDG-IMPRESSION-CHOICES>
 <COND
  (<EQUAL? ,HERE ,VESTIBULE>
   <CHOICE "vestibule.1" "Read why the hearing was called" "read auction notice" ,CHOICE-INVESTIGATE 99>
   <CHOICE "vestibule.urn" "Look into the coffee urn" "look in coffee urn" ,CHOICE-INVESTIGATE 98>
   <CHOICE "vestibule.2" "Enter the hearing" "north" ,CHOICE-INVESTIGATE 98>
   <CHOICE "vestibule.3" "Find the porter" "east" ,CHOICE-INVESTIGATE 97>)
  (<EQUAL? ,HERE ,CHAMBER>
   <CHOICE "chamber.1" "Hear the clerk" "examine clerk venn" ,CHOICE-INVESTIGATE 99>
   <CHOICE "chamber.2" "Inspect the evidence panel" "examine evidence panel" ,CHOICE-INVESTIGATE 98>
   <COND (<NOT ,CASE-READY> <CHOICE "chamber.3" "Try to reconstruct the loss" "spin evidence panel" ,CHOICE-INVESTIGATE 97>)>
   <COND (,CASE-READY <CHOICE "chamber.4" "Consider the finding against Ives" "examine ives tab" ,CHOICE-INVESTIGATE 96>)>
   <COND (,CASE-READY <CHOICE "chamber.5" "Consider the finding against Orr" "examine orr tab" ,CHOICE-INVESTIGATE 95>)>
   <COND (,CASE-READY <CHOICE "chamber.6" "Record a finding against Ives" "spin ives tab" ,CHOICE-INVESTIGATE 94>)>
   <COND (,CASE-READY <CHOICE "chamber.7" "Record a finding against Orr" "spin orr tab" ,CHOICE-INVESTIGATE 93>)>
   <CHOICE "chamber.8" "Go to the scale" "west" ,CHOICE-INVESTIGATE 92>
   <CHOICE "chamber.9" "Check the records" "east" ,CHOICE-INVESTIGATE 91>
   <CHOICE "chamber.10" "Get to the registry" "north" ,CHOICE-INVESTIGATE 90>
   <CHOICE "chamber.11" "Return to the vestibule" "south" ,CHOICE-INVESTIGATE 89>)
  (<EQUAL? ,HERE ,CLOAKROOM>
   <CHOICE "cloakroom.1" "Hear how Ives accounted for himself" "examine porter ives" ,CHOICE-INVESTIGATE 99>
   <CHOICE "cloakroom.coat" "Go through the pockets of Ives's coat" "search wet coat" ,CHOICE-INVESTIGATE 98>
   <CHOICE "cloakroom.2" "Go back to the vestibule" "west" ,CHOICE-INVESTIGATE 98>)
  (<EQUAL? ,HERE ,SCALEHOUSE>
   <CHOICE "scalehouse.1" "Study the scale" "examine weigh scale" ,CHOICE-INVESTIGATE 99>
   <CHOICE "scalehouse.2" "Check the clock" "examine wall clock" ,CHOICE-INVESTIGATE 98>
   <CHOICE "scalehouse.3" "Return to the hearing" "east" ,CHOICE-INVESTIGATE 97>)
  (<EQUAL? ,HERE ,RECORDS>
   <CHOICE "records.1" "Read the midnight ledger" "read midnight ledger" ,CHOICE-INVESTIGATE 99>
   <CHOICE "records.2" "Check which key was taken" "examine key cabinet" ,CHOICE-INVESTIGATE 98>
   <CHOICE "records.3" "Look at the crate" "north" ,CHOICE-INVESTIGATE 97>
   <CHOICE "records.4" "Return to the hearing" "west" ,CHOICE-INVESTIGATE 96>)
  (<EQUAL? ,HERE ,CAGE>
   <CHOICE "cage.1" "Study the seal" "examine syndicate seal" ,CHOICE-INVESTIGATE 99>
   <CHOICE "cage.2" "Inspect the crate" "examine transit crate" ,CHOICE-INVESTIGATE 98>
   <CHOICE "cage.lid" "Lift the crate's lid" "open transit crate" ,CHOICE-INVESTIGATE 97>
   <CHOICE "cage.3" "Return to the records" "south" ,CHOICE-INVESTIGATE 97>)
  (<EQUAL? ,HERE ,REGISTRY>
   <CHOICE "registry.1" "Check the signed register" "read shift register" ,CHOICE-INVESTIGATE 99>
   <CHOICE "registry.2" "Hear the assessor" "examine assessor orr" ,CHOICE-INVESTIGATE 98>
   <CHOICE "registry.smell" "Step close enough to catch Orr's scent" "smell assessor orr" ,CHOICE-INVESTIGATE 97>
   <CHOICE "registry.3" "Return to the hearing" "south" ,CHOICE-INVESTIGATE 97>)
 >>

;"Additional choices for open routes and for the objects on them."
<ROUTINE LDG-SIDE-CHOICES ()
 <COND
  (<EQUAL? ,HERE ,VESTIBULE>
   <CHOICE "ldg.annex.quay" "Explore Ferry Arcade" "west" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,CLOAKROOM>
   <CHOICE "ldg.annex.crew" "Explore Drying Room" "east" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,SCALEHOUSE>
   <CHOICE "ldg.annex.pulse" "Explore Regulator Shop" "west" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,RECORDS>
   <CHOICE "ldg.annex.file" "Explore Filing Lobby" "east" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,CAGE>
   <CHOICE "ldg.annex.pack" "Explore Sample Bench" "north" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,REGISTRY>
   <CHOICE "ldg.annex.bid" "Explore Tally Lobby" "north" ,CHOICE-INVESTIGATE 76>
   <CHOICE "ldg.annex.dawn" "Explore Dispatch Concourse" "east" ,CHOICE-INVESTIGATE 76>)
  (<EQUAL? ,HERE ,LDG-QUAY-1>
   <CHOICE "ldg.quay.1.examine" "Inspect the folded tariff" "examine folded tariff" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.1.act" "Open the folded tariff" "open folded tariff" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.1.west" "Go west to Cobbled Ramp" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.1.east" "Go east to Auction Vestibule" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-QUAY-2>
   <CHOICE "ldg.quay.2.examine" "Inspect the dispatch groove" "examine dispatch groove" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.2.act" "Search the dispatch groove" "search dispatch groove" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.2.east" "Go east to Ferry Arcade" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.2.down" "Go down to Steps to Berth Nine" "down" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.2.north" "Go north to Public Crane" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-QUAY-3>
   <CHOICE "ldg.quay.3.examine" "Inspect the numbered mooring" "examine numbered mooring" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.3.act" "Rub the numbered mooring" "rub numbered mooring" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.3.up" "Go up to Cobbled Ramp" "up" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.3.south" "Go south to Quay Duty Box" "south" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-QUAY-4>
   <CHOICE "ldg.quay.4.examine" "Inspect the inspection flag" "examine inspection flag" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.4.act" "Pull the inspection flag" "pull inspection flag" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.4.north" "Go north to Steps to Berth Nine" "north" ,CHOICE-RETURN 85>
   <COND (,LDG-QUAY-8-USED
   <CHOICE "ldg.quay.4.west" "Go west to Harbour Exit" "west" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-QUAY-5>
   <CHOICE "ldg.quay.5.examine" "Inspect the crane clutch" "examine crane clutch" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.5.act" "Pull the crane clutch" "pull crane clutch" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.5.south" "Go south to Cobbled Ramp" "south" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.5.west" "Go west to Seaward Clock Peg" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-QUAY-6>
   <CHOICE "ldg.quay.6.examine" "Inspect the tide pin" "examine tide pin" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.6.act" "Turn the tide pin" "turn tide pin" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.6.east" "Go east to Public Crane" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.6.south" "Go south to Rain Shelter" "south" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-QUAY-7>
   <CHOICE "ldg.quay.7.examine" "Inspect the oilskin curtain" "examine oilskin curtain" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.7.act" "Pull the oilskin curtain" "pull oilskin curtain" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.7.north" "Go north to Seaward Clock Peg" "north" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.7.west" "Go west to Quay Lap" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-QUAY-8>
   <CHOICE "ldg.quay.8.examine" "Inspect the receipt clip" "examine receipt clip" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.8.act" "Open the receipt clip" "open receipt clip" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.8.east" "Go east to Rain Shelter" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.quay.8.down" "Go down to Harbour Exit" "down" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-QUAY-9>
   <CHOICE "ldg.quay.9.examine" "Inspect the worn turnplate" "examine worn turnplate" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.quay.9.act" "Turn the worn turnplate" "turn worn turnplate" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.quay.9.up" "Go up to Quay Lap" "up" ,CHOICE-RETURN 85>
   <COND (,LDG-QUAY-8-USED
   <CHOICE "ldg.quay.9.east" "Go east to Quay Duty Box" "east" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-CREW-1>
   <CHOICE "ldg.crew.1.examine" "Inspect the darning hoop" "examine darning hoop" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.1.act" "Feel the darning hoop" "touch darning hoop" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.1.east" "Go east to Relief Desk" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.1.west" "Go west to Cloakroom" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-CREW-2>
   <CHOICE "ldg.crew.2.examine" "Inspect the wage card" "examine wage card" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.2.act" "Turn the wage card" "turn wage card" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.2.west" "Go west to Drying Room" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.2.down" "Go down to Laundry Steps" "down" ,CHOICE-RETURN 85>
   <COND (,LDG-CREW-8-USED
   <CHOICE "ldg.crew.2.ne" "Go northeast to Return Landing" "northeast" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-CREW-3>
   <CHOICE "ldg.crew.3.examine" "Inspect the white chalk bar" "examine white chalk bar" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.3.act" "Rub the white chalk bar" "rub white chalk bar" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.3.up" "Go up to Relief Desk" "up" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.3.east" "Go east to Break Room" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-CREW-4>
   <CHOICE "ldg.crew.4.examine" "Inspect the accordion shelf" "examine accordion shelf" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.4.act" "Open the accordion shelf" "open accordion shelf" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.4.west" "Go west to Laundry Steps" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.4.north" "Go north to Window by the Bell" "north" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.4.east" "Go east to Witness Door" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-CREW-5>
   <CHOICE "ldg.crew.5.examine" "Inspect the enamel lid" "examine enamel lid" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.5.act" "Open the enamel lid" "open enamel lid" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.5.south" "Go south to Break Room" "south" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.5.up" "Go up to Porters' Stair" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-CREW-6>
   <CHOICE "ldg.crew.6.examine" "Inspect the loose bootplate" "examine loose bootplate" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.6.act" "Tap the loose bootplate and listen" "knock on loose bootplate" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.6.down" "Go down to Window by the Bell" "down" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.6.east" "Go east to Piecework Alcove" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-CREW-7>
   <CHOICE "ldg.crew.7.examine" "Inspect the overtime wheel" "examine overtime wheel" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.7.act" "Turn the overtime wheel" "turn overtime wheel" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.7.west" "Go west to Porters' Stair" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.7.south" "Go south to Staff Postroom" "south" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-CREW-8>
   <CHOICE "ldg.crew.8.examine" "Inspect the union tube" "examine union tube" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.8.act" "Open the union tube" "open union tube" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.8.north" "Go north to Piecework Alcove" "north" ,CHOICE-RETURN 85>
   <CHOICE "ldg.crew.8.up" "Go up to Return Landing" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-CREW-9>
   <CHOICE "ldg.crew.9.examine" "Inspect the wooden whistle" "examine wooden whistle" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.crew.9.act" "Listen to the wooden whistle" "listen to wooden whistle" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.crew.9.down" "Go down to Staff Postroom" "down" ,CHOICE-RETURN 85>
   <COND (,LDG-CREW-8-USED
   <CHOICE "ldg.crew.9.sw" "Go southwest to Relief Desk" "southwest" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-PULSE-1>
   <CHOICE "ldg.pulse.1.examine" "Inspect the pendulum catch" "examine pendulum catch" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.1.act" "Pull the pendulum catch" "pull pendulum catch" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.1.west" "Go west to Clock Vise" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.1.east" "Go east to Weigh Room" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PULSE-2>
   <CHOICE "ldg.pulse.2.examine" "Inspect the minute socket" "examine minute socket" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.2.act" "Feel the minute socket" "touch minute socket" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.2.east" "Go east to Regulator Shop" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.2.north" "Go north to Governor Steps" "north" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.2.up" "Go up to Tone Pipe" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PULSE-3>
   <CHOICE "ldg.pulse.3.examine" "Inspect the amber rotor" "examine amber rotor" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.3.act" "Wind the amber rotor" "wind amber rotor" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.3.south" "Go south to Clock Vise" "south" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.3.west" "Go west to Pulse Bench" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PULSE-4>
   <CHOICE "ldg.pulse.4.examine" "Inspect the tone striker" "examine tone striker" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.4.act" "Listen to the tone striker" "listen to tone striker" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.4.down" "Go down to Clock Vise" "down" ,CHOICE-RETURN 85>
   <COND (,LDG-PULSE-7-USED
   <CHOICE "ldg.pulse.4.north" "Go north to Proof Window" "north" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-PULSE-5>
   <CHOICE "ldg.pulse.5.examine" "Inspect the printer comb" "examine printer comb" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.5.act" "Push the printer comb" "push printer comb" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.5.east" "Go east to Governor Steps" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.5.down" "Go down to Cable Return" "down" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PULSE-6>
   <CHOICE "ldg.pulse.6.examine" "Inspect the moss gasket" "examine moss gasket" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.6.act" "Feel the moss gasket" "touch moss gasket" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.6.up" "Go up to Pulse Bench" "up" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.6.north" "Go north to Recorder's Landing" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PULSE-7>
   <CHOICE "ldg.pulse.7.examine" "Inspect the punched tape" "examine punched tape" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.7.act" "Search the punched tape" "search punched tape" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.7.south" "Go south to Cable Return" "south" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.7.west" "Go west to Quiet Dial" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PULSE-8>
   <CHOICE "ldg.pulse.8.examine" "Inspect the stop dial" "examine stop dial" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.8.act" "Turn the stop dial" "turn stop dial" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.8.east" "Go east to Recorder's Landing" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pulse.8.up" "Go up to Proof Window" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PULSE-9>
   <CHOICE "ldg.pulse.9.examine" "Inspect the calibrated slide" "examine calibrated slide" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pulse.9.act" "Push the calibrated slide" "push calibrated slide" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pulse.9.down" "Go down to Quiet Dial" "down" ,CHOICE-RETURN 85>
   <COND (,LDG-PULSE-7-USED
   <CHOICE "ldg.pulse.9.south" "Go south to Tone Pipe" "south" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-FILE-1>
   <CHOICE "ldg.file.1.examine" "Inspect the lockbox docket" "examine lockbox docket" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.1.act" "Read the lockbox docket" "read lockbox docket" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.1.east" "Go east to Copying Seat" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.1.west" "Go west to Records Room" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-FILE-2>
   <CHOICE "ldg.file.2.examine" "Inspect the double carbon" "examine double carbon" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.2.act" "Turn the double carbon" "turn double carbon" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.2.west" "Go west to Filing Lobby" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.2.south" "Go south to Mandate Landing" "south" ,CHOICE-RETURN 85>
   <COND (,LDG-FILE-6-USED
   <CHOICE "ldg.file.2.north" "Go north to Arbitrator's Return" "north" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-FILE-3>
   <CHOICE "ldg.file.3.examine" "Inspect the shutters clause" "examine shutters clause" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.3.act" "Read the shutters clause" "read shutters clause" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.3.north" "Go north to Copying Seat" "north" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.3.east" "Go east to Copper Vent" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-FILE-4>
   <CHOICE "ldg.file.4.examine" "Inspect the vent grille" "examine vent grille" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.4.act" "Open the vent grille" "open vent grille" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.4.west" "Go west to Mandate Landing" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.4.up" "Go up to Red Thread Room" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-FILE-5>
   <CHOICE "ldg.file.5.examine" "Inspect the fine red tie" "examine fine red tie" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.5.act" "Pull the fine red tie" "pull fine red tie" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.5.down" "Go down to Copper Vent" "down" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.5.ne" "Go northeast to Binder's Shelf" "northeast" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-FILE-6>
   <CHOICE "ldg.file.6.examine" "Inspect the clasp die" "examine clasp die" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.6.act" "Press the clasp die" "press clasp die" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.6.sw" "Go southwest to Red Thread Room" "southwest" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.6.down" "Go down to Window Seat Archive" "down" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-FILE-7>
   <CHOICE "ldg.file.7.examine" "Inspect the cabinet tally" "examine cabinet tally" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.7.act" "Rub the cabinet tally" "rub cabinet tally" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.7.up" "Go up to Binder's Shelf" "up" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.7.north" "Go north to Faded Bench" "north" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.7.east" "Go east to Copy Hatch" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-FILE-8>
   <CHOICE "ldg.file.8.examine" "Inspect the empty name line" "examine empty name line" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.8.act" "Feel the empty name line" "touch empty name line" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.8.south" "Go south to Window Seat Archive" "south" ,CHOICE-RETURN 85>
   <CHOICE "ldg.file.8.west" "Go west to Arbitrator's Return" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-FILE-9>
   <CHOICE "ldg.file.9.examine" "Inspect the posted addendum" "examine posted addendum" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.file.9.act" "Read the posted addendum" "read posted addendum" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.file.9.east" "Go east to Faded Bench" "east" ,CHOICE-RETURN 85>
   <COND (,LDG-FILE-6-USED
   <CHOICE "ldg.file.9.south" "Go south to Copying Seat" "south" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-PACK-1>
   <CHOICE "ldg.pack.1.examine" "Inspect the fluted template" "examine fluted template" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.1.act" "Turn the fluted template" "turn fluted template" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.1.north" "Go north to Pin Bath" "north" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.1.south" "Go south to Transit Cage" "south" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PACK-2>
   <CHOICE "ldg.pack.2.examine" "Inspect the orange oilpot" "examine orange oilpot" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.2.act" "Open the orange oilpot" "open orange oilpot" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.2.south" "Go south to Sample Bench" "south" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.2.north" "Go north to Double Form" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PACK-3>
   <CHOICE "ldg.pack.3.examine" "Inspect the wooden backing" "examine wooden backing" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.3.act" "Press the wooden backing" "press wooden backing" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.3.south" "Go south to Pin Bath" "south" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.3.west" "Go west to Wax Sample Room" "west" ,CHOICE-RETURN 85>
   <COND (,LDG-PACK-6-USED
   <CHOICE "ldg.pack.3.ne" "Go northeast to Release Counter" "northeast" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-PACK-4>
   <CHOICE "ldg.pack.4.examine" "Inspect the pressed rosette" "examine pressed rosette" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.4.act" "Feel the pressed rosette" "touch pressed rosette" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.4.east" "Go east to Double Form" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.4.up" "Go up to Packing Loom" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PACK-5>
   <CHOICE "ldg.pack.5.examine" "Inspect the felt stretcher" "examine felt stretcher" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.5.act" "Pull the felt stretcher" "pull felt stretcher" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.5.down" "Go down to Wax Sample Room" "down" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.5.ne" "Go northeast to Testing Table" "northeast" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PACK-6>
   <CHOICE "ldg.pack.6.examine" "Inspect the trial board" "examine trial board" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.6.act" "Push the trial board" "push trial board" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.6.sw" "Go southwest to Packing Loom" "southwest" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.6.east" "Go east to Sacking Stair" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PACK-7>
   <CHOICE "ldg.pack.7.examine" "Inspect the packing strap" "examine packing strap" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.7.act" "Pull the packing strap" "pull packing strap" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.7.west" "Go west to Testing Table" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.7.up" "Go up to Assay Window" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PACK-8>
   <CHOICE "ldg.pack.8.examine" "Inspect the brass profile" "examine brass profile" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.8.act" "Turn the brass profile" "turn brass profile" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.8.down" "Go down to Sacking Stair" "down" ,CHOICE-RETURN 85>
   <CHOICE "ldg.pack.8.east" "Go east to Release Counter" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-PACK-9>
   <CHOICE "ldg.pack.9.examine" "Inspect the dented practice latch" "examine dented practice latch" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.pack.9.act" "Pull the dented practice latch" "pull dented practice latch" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.pack.9.west" "Go west to Assay Window" "west" ,CHOICE-RETURN 85>
   <COND (,LDG-PACK-6-USED
   <CHOICE "ldg.pack.9.sw" "Go southwest to Double Form" "southwest" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-BID-1>
   <CHOICE "ldg.bid.1.examine" "Inspect the copper reservation" "examine copper reservation" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.1.act" "Read the copper reservation" "read copper reservation" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.1.north" "Go north to Side Parlour" "north" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.1.south" "Go south to Public Registry" "south" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-BID-2>
   <CHOICE "ldg.bid.2.examine" "Inspect the blue opera glasses" "examine blue opera glasses" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.2.act" "Open the blue opera glasses" "open blue opera glasses" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.2.south" "Go south to Tally Lobby" "south" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.2.west" "Go west to Registry Overlook" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-BID-3>
   <CHOICE "ldg.bid.3.examine" "Inspect the viewing screen" "examine viewing screen" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.3.act" "Pull the viewing screen" "pull viewing screen" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.3.east" "Go east to Side Parlour" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.3.up" "Go up to Auctioneer's Spare Room" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-BID-4>
   <CHOICE "ldg.bid.4.examine" "Inspect the paper rostrum" "examine paper rostrum" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.4.act" "Unfold the paper rostrum" "unfold paper rostrum" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.4.down" "Go down to Registry Overlook" "down" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.4.north" "Go north to Inspection Landing" "north" ,CHOICE-RETURN 85>
   <COND (,LDG-BID-7-USED
   <CHOICE "ldg.bid.4.sw" "Go southwest to Overlook Return" "southwest" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-BID-5>
   <CHOICE "ldg.bid.5.examine" "Inspect the blue guarantee" "examine blue guarantee" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.5.act" "Read the blue guarantee" "read blue guarantee" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.5.south" "Go south to Auctioneer's Spare Room" "south" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.5.west" "Go west to Clerk's Side Room" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-BID-6>
   <CHOICE "ldg.bid.6.examine" "Inspect the calling slate" "examine calling slate" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.6.act" "Rub the calling slate" "rub calling slate" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.6.east" "Go east to Inspection Landing" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.6.down" "Go down to Small Contract Room" "down" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.6.north" "Go north to Parlour Sink" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-BID-7>
   <CHOICE "ldg.bid.7.examine" "Inspect the silver clasp" "examine silver clasp" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.7.act" "Open the silver clasp" "open silver clasp" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.7.up" "Go up to Clerk's Side Room" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-BID-8>
   <CHOICE "ldg.bid.8.examine" "Inspect the dried brush" "examine dried brush" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.8.act" "Feel the dried brush" "touch dried brush" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.8.south" "Go south to Clerk's Side Room" "south" ,CHOICE-RETURN 85>
   <CHOICE "ldg.bid.8.west" "Go west to Overlook Return" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-BID-9>
   <CHOICE "ldg.bid.9.examine" "Inspect the muted schedule" "examine muted schedule" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.bid.9.act" "Read the muted schedule" "read muted schedule" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.bid.9.east" "Go east to Parlour Sink" "east" ,CHOICE-RETURN 85>
   <COND (,LDG-BID-7-USED
   <CHOICE "ldg.bid.9.ne" "Go northeast to Auctioneer's Spare Room" "northeast" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-DAWN-1>
   <CHOICE "ldg.dawn.1.examine" "Inspect the morning bell rope" "examine morning bell rope" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.1.act" "Pull the morning bell rope" "pull morning bell rope" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.1.east" "Go east to Sorting Table" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.1.west" "Go west to Public Registry" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-DAWN-2>
   <CHOICE "ldg.dawn.2.examine" "Inspect the divided tray" "examine divided tray" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.2.act" "Search the divided tray" "search divided tray" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.2.west" "Go west to Dispatch Concourse" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.2.south" "Go south to Sack Room" "south" ,CHOICE-RETURN 85>
   <COND (,LDG-DAWN-8-USED
   <CHOICE "ldg.dawn.2.ne" "Go northeast to Departure Arch" "northeast" ,CHOICE-RETURN 85> )>)
  (<EQUAL? ,HERE ,LDG-DAWN-3>
   <CHOICE "ldg.dawn.3.examine" "Inspect the carrier band" "examine carrier band" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.3.act" "Read the carrier band" "read carrier band" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.3.north" "Go north to Sorting Table" "north" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.3.up" "Go up to Floodlit Stair" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-DAWN-4>
   <CHOICE "ldg.dawn.4.examine" "Inspect the hooded lantern" "examine hooded lantern" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.4.act" "Open the hooded lantern" "open hooded lantern" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.4.down" "Go down to Sack Room" "down" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.4.east" "Go east to Landing of Empty Hooks" "east" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-DAWN-5>
   <CHOICE "ldg.dawn.5.examine" "Inspect the absent dispatch tag" "examine absent dispatch tag" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.5.act" "Rub the absent dispatch tag" "rub absent dispatch tag" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.5.west" "Go west to Floodlit Stair" "west" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.5.south" "Go south to Forward Registers" "south" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-DAWN-6>
   <CHOICE "ldg.dawn.6.examine" "Inspect the plain receipt book" "examine plain receipt book" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.6.act" "Read the plain receipt book" "read plain receipt book" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.6.north" "Go north to Landing of Empty Hooks" "north" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.6.up" "Go up to Witness Rail" "up" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-DAWN-7>
   <CHOICE "ldg.dawn.7.examine" "Inspect the tallow marker" "examine tallow marker" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.7.act" "Feel the tallow marker" "touch tallow marker" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.7.down" "Go down to Forward Registers" "down" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.7.west" "Go west to Holding Turn" "west" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-DAWN-8>
   <CHOICE "ldg.dawn.8.examine" "Inspect the double catch" "examine double catch" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.8.act" "Pull the double catch" "pull double catch" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.8.east" "Go east to Witness Rail" "east" ,CHOICE-RETURN 85>
   <CHOICE "ldg.dawn.8.north" "Go north to Departure Arch" "north" ,CHOICE-RETURN 85>)
  (<EQUAL? ,HERE ,LDG-DAWN-9>
   <CHOICE "ldg.dawn.9.examine" "Inspect the dawn shutter" "examine dawn shutter" ,CHOICE-INVESTIGATE 93>
   <CHOICE "ldg.dawn.9.act" "Open the dawn shutter" "open dawn shutter" ,CHOICE-INTERACT 91>
   <CHOICE "ldg.dawn.9.south" "Go south to Holding Turn" "south" ,CHOICE-RETURN 85>
   <COND (,LDG-DAWN-8-USED
   <CHOICE "ldg.dawn.9.sw" "Go southwest to Sorting Table" "southwest" ,CHOICE-RETURN 85> )>)
 >>

<ROUTINE LDG-IMPRESSION-CHOICES ()
 <COND
  (<AND <IN? ,LDG-PULSE-IMPRESSION ,HERE> <NOT <FSET? ,LDG-PULSE-IMPRESSION ,INVISIBLE>>>
   <CHOICE "ledger.impression.take" "Take the loose pulse impression" "take pulse impression" ,CHOICE-INVESTIGATE 94>)
  (<AND <EQUAL? ,HERE ,SCALEHOUSE> <HELD? ,LDG-PULSE-IMPRESSION> <NOT ,LDG-IMPRESSION-MATCHED>>
   <CHOICE "ledger.impression.compare" "Match the marks against the printer" "compare pulse impression with weigh scale" ,CHOICE-INVESTIGATE 96>)
  (<AND <IN? ,MVENN ,HERE> <HELD? ,LDG-PULSE-IMPRESSION> ,LDG-IMPRESSION-MATCHED <NOT ,LDG-IMPRESSION-FILED>>
   <CHOICE "ledger.impression.file" "Show Venn the authenticated impression" "give pulse impression to clerk venn" ,CHOICE-INTERACT 95>)>>

<ROUTINE LDG-CONNECTING-ROUTES ()
 <COND  (<AND <EQUAL? ,HERE ,LDG-DAWN-9> ,LDG-DAWN-8-USED>
   <CHOICE "ldg-dawn-9.through" "Take the southeast passage to Release Counter" "southeast" ,CHOICE-RETURN 84>)  (<AND <EQUAL? ,HERE ,LDG-PACK-9> ,LDG-DAWN-8-USED>
   <CHOICE "ldg-pack-9.through" "Take the northwest passage to Departure Arch" "northwest" ,CHOICE-RETURN 84>)  (<AND <EQUAL? ,HERE ,LDG-FILE-9> ,LDG-FILE-6-USED>
   <CHOICE "ldg-file-9.through" "Take the northeast passage to Staff Postroom" "northeast" ,CHOICE-RETURN 84>)  (<AND <EQUAL? ,HERE ,LDG-CREW-8> ,LDG-FILE-6-USED>
   <CHOICE "ldg-crew-8.through" "Take the southwest passage to Arbitrator’s Return" "southwest" ,CHOICE-RETURN 84>)
>>

;"The cuff in the slot belongs to a cover, not the coat in evidence."
<GLOBAL LDG-SAW-CUFF <>>
<GLOBAL LDG-TRIED-RACK <>>
<GLOBAL LDG-IVES-HEARD-COPY <>>

<ROUTINE LDG-WITNESS-NOTICE-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "RUNNERS WAIT AT THE SLOT. When you see a porter cross, write down who it was. In smaller type: Only what you saw. A pin goes through the O in Only." CR>)
       (<VERB? RUB> <TELL "The rain has lifted one corner. Only the wet underside is still white." CR>)
       (<VERB? TAKE> <TELL "You leave the notice where the next runner could read it." CR>)>>

<ROUTINE LDG-WITNESS-LOOKOUT-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "The sight slot is a long cut through the wall at shoulder height. The polished strip below it is just wide enough for both elbows.">
        <COND (<IN? ,LDG-NELL ,HERE>
               <TELL " Nell, the junior runner, has set her draft statement beside it. She's drawn little squares around two words, leaving just enough space to draw a third.">)
              (T <TELL " Nell has left the strip clear, with the old draft lying beside it.">)>
        <TELL " The witness door is south. East the wall turns, with steps leading behind it." CR>)>>

<ROUTINE LDG-WITNESS-SLOT-F ()
 <COND (<AND <EQUAL? ,HERE ,LDG-SHIFT-STAIR> <VERB? EXAMINE LOOK-INSIDE LOOK-THROUGH>>
        <TELL "From the back the slot is a narrow cut at the top of a much broader open bay. You can see light but not whoever pressed their face into it. To reach the bay floor, go east." CR>)
       (<VERB? EXAMINE LOOK-INSIDE LOOK-THROUGH>
        <COND (<FSET? ,LDG-AIRING-ARM ,TOUCHBIT>
               <TELL "There's only a white seam in the dark. You could swear to the seam, and nothing that might be standing behind it." CR>)
              (T <SETG LDG-SAW-CUFF T>
                 <TELL "A wet grey cuff hangs in the strip of light. It is just far enough away that you can't see the hand you expected to be in it. Below and above, there is only wood." CR>)>)
       (<VERB? LISTEN> <TELL "The wall gives you the scrape of the rack. It does nothing for voices." CR>)
       (<VERB? LOOK-UNDER RUB> <TELL "Two grooves mark where someone shorter than you rested her elbows." CR>)
       (<VERB? OPEN PUSH> <TELL "It's a hole cut through wood, not a window. You could try the steps on the other side." CR>)>>

<ROUTINE LDG-INITIAL-SLIP-F ()
 <COND (<VERB? EXAMINE READ>
        <COND (<IN? ,LDG-NELL ,HERE>
               <TELL "The draft reads I SAW THE PORTER GO OUT. Nell's pencil has gone twice round SAW and once round PORTER." CR>)
              (T <TELL "Nell left the draft crossed through once, still legible. At the foot: SEE CORRECTION. She hasn't torn it up." CR>)>)
       (<VERB? TAKE> <TELL "It's her draft. You can read it, but you can't carry her words off while she's still deciding on them." CR>)
       (<VERB? RUB> <TELL "Where the pencil has gone twice round, the paper is almost worn through." CR>)>>

<ROUTINE LDG-VARNISH-F ()
 <COND (<VERB? EXAMINE> <TELL "A single run of rust leads from a screw in the frame down to a puddle. There's no line leading out of the puddle." CR>)
       (<VERB? RUB> <TELL "Old rust dust, gritty rather than greasy. This isn't the orange oil by the crate." CR>)
       (<VERB? SMELL> <TELL "Wet iron. The orange is the colour, not the smell." CR>)>>

<ROUTINE LDG-WITNESS-RAIL-F ()
 <COND (<VERB? EXAMINE> <TELL "A smaller handrail was fitted below the old screw holes. From beside it you can see the slot from the back, but not a person standing at it." CR>)
       (<VERB? RUB> <TELL "Your hand covers the bit worn bright by the runners. It's no wider than three of your fingers." CR>)
       (<VERB? CLIMB-ON CLIMB-FOO> <TELL "Your weight would pull it out of the wall. You take the tread beside it." CR>)>>

<ROUTINE LDG-AIRING-BAY-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "The air coming through the wall dries the canvas sack they keep over the night staff's coats. The cover's hem has been rolled up to form a cuff. A swinging rack holds it">
        <COND (<FSET? ,LDG-AIRING-ARM ,TOUCHBIT> <TELL " against the wall, clear of the slot.">)
              (T <TELL " directly behind the slot.">)>
        <TELL " The shift stair is west, and the copy hatch is north." CR>)>>

<ROUTINE LDG-AIRING-ARM-F ()
 <COND (<VERB? EXAMINE LOOK-BEHIND>
        <TELL "A single iron arm carries the wet cover. You can push it flat against the wall or pull it back to the slit. There is nothing inside the cuff except the arm." CR>)
       (<AND <VERB? PUSH MOVE SPIN>
             <NOT <EQUAL? <GET ,P-VTBL 0> ,W?PULL ,W?TUG ,W?YANK>>>
        <COND (<FSET? ,LDG-AIRING-ARM ,TOUCHBIT> <TELL "It is already folded back." CR>)
              (T <FSET ,LDG-AIRING-ARM ,TOUCHBIT> <SETG LDG-TRIED-RACK T>
                 <TELL "You swing the arm flat. The empty cuff makes a little farewell that would pass for a wave from the other side of the wall." CR>)>)
       (<OR <VERB? PULL OPEN>
            <AND <VERB? MOVE> <EQUAL? <GET ,P-VTBL 0> ,W?PULL ,W?TUG ,W?YANK>>>
        <COND (<FSET? ,LDG-AIRING-ARM ,TOUCHBIT>
               <FCLEAR ,LDG-AIRING-ARM ,TOUCHBIT>
               <TELL "You pull the arm out again. The cuff hangs in the slot as if it had just come back." CR>)
              (T <TELL "The arm is already out, letting the cover dry." CR>)>)
       (<VERB? RUB SMELL> <TELL "Damp canvas, not coat wool. Up close no one would mistake one for the other." CR>)
       (<VERB? TAKE> <TELL "It belongs over the night staff's coats. The hinge will swing; it needn't come off." CR>)>>

<ROUTINE LDG-NELL-F ()
 <COND
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,LDG-WITNESS-SLOT ,LDG-INITIAL-SLIP>>
   <COND (<NOT ,LDG-SAW-CUFF>
          <TELL "“Try looking through it first,” Nell says. “I want to know which part you would have put down.”" CR>
          <COND (<FSET? ,LDG-AIRING-ARM ,TOUCHBIT>
                 <TELL "She squints. “It's empty now. Can you put back whatever was there?”" CR>)>)
         (<NOT ,LDG-TRIED-RACK>
          <TELL "“You saw a cuff too?” Her pencil goes back to the word PORTER. “There's a way round behind the wall. I couldn't see a hand from here.”" CR>)
         (T <MOVE ,LDG-NELL ,LDG-COPY-HATCH>
            <MOVE ,LDG-NELL-COPY ,LDG-COPY-LEDGE>
            <FCLEAR ,LDG-NELL-COPY ,INVISIBLE>
            <TELL "“A sleeve can go by when nobody goes by.” Nell says it once in a question and the second time without one. She strikes through her sentence instead of rubbing it away. “I'll keep the first copy with the mistake on. If I only leave the right part, it looks as if I never said the other.” She takes her pencil round to the copy hatch." CR>)>
   <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)
  (<AND <VERB? TELL> <EQUAL? ,PRSI ,LDG-NELL-COPY>>
   <TELL "“That one's for him,” Nell says. “I would bring it myself, but I think he has had enough people he doesn't know look in on him tonight.”" CR>
   <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)
  (<VERB? EXAMINE HELLO TELL>
   <COND (<IN? ,LDG-NELL ,LDG-COPY-HATCH>
          <TELL "Nell puts her pencil in her hair. “I'm going to remember what that felt like,” she says. “Not the mistake. The bit just before it, when I thought I was sure.”" CR>)
         (T <TELL "“They wrote my name on the line for witnesses.” Nell presses both her elbows into the polished strip. “It looked very fine there. I don't want it on the wrong line.”" CR>)>
   <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)
  (<VERB? LISTEN> <TELL "She says her sentence so quietly you can only hear where she stops for breath." CR>)>>

<ROUTINE LDG-COPY-HATCH-F (R)
 <COND (<EQUAL? .R ,M-LOOK>
        <TELL "At the copy hatch there is a stone ledge at the height of a piece of paper, not a face. The archive is west. The airing bay is south.">
        <COND (<IN? ,LDG-NELL ,HERE>
               <TELL " Nell stands with ink on the side of her hand where she steadied it.">)>
        <CRLF>)>>

<ROUTINE LDG-COPY-LEDGE-F ()
 <COND (<AND <EQUAL? ,PRSI ,LDG-COPY-LEDGE> <VERB? PUT PUT-ON>>
        <COND (<EQUAL? ,PRSO ,LDG-NELL-COPY>
               <MOVE ,LDG-NELL-COPY ,LDG-COPY-LEDGE>
               <TELL "You lay it flat on the copy ledge. The little lip holds the paper above the draught." CR>)
              (T <TELL "The lip of the ledge is narrow enough for one sheet of paper. You leave it clear." CR>)>)
       (<VERB? EXAMINE LOOK-INSIDE>
        <TELL "A shallow groove catches papers before they slip inward. From here, you can reach a copy without seeing anyone bent over the page behind it." CR>)
       (<VERB? KNOCK> <TELL "The ledge gives back the brief tick of a pen being laid down." CR>)
       (<VERB? RUB> <TELL "There are worn patches on both sides, where somebody held a sheet and somebody else took it." CR>)>>

<ROUTINE LDG-NELL-COPY-F ()
 <COND (<VERB? EXAMINE READ>
        <TELL "Nell has written, I SAW A GREY CUFF. I DID NOT SEE A HAND OR A FACE. Below it there is a smaller sentence: I am sorry I used your name for the words I didn't have." CR>)
       (<AND <VERB? GIVE> <EQUAL? ,PRSI ,MIVES>>
        <LDG-IVES-READ-COPY> <RTRUE>)
       (<AND <VERB? GIVE> <EQUAL? ,PRSI ,MVENN>>
        <TELL "Venn keeps her pen down. “That's addressed to Ives. Don't turn it into evidence that says more than she saw.” You keep the copy." CR>
        <RTRUE>)
       (<VERB? RUB LOOK-BEHIND>
        <TELL "The new ink has sunk through at the full stop, no farther." CR>)>>

<ROUTINE LDG-IVES-READ-COPY ()
 <COND (<NOT <HELD? ,LDG-NELL-COPY>>
        <TELL "Bring him her own words, not another version of them." CR>)
       (,LDG-IVES-HEARD-COPY
        <TELL "“I've read it.” Ives looks at the folded page. “Read that last line twice.” You still have the copy." CR>)
       (T <SETG LDG-IVES-HEARD-COPY T>
          <TELL "Ives puts one thumb on the paper to stop it curling. “She left my name out of the right sentence and put it in the right one.” He waits until you can read both lines too, then slides the copy back." CR>)>>
