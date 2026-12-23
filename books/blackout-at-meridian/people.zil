;"People, their conversation and other actions."

<OBJECT CREW (IN BRIDGE) (FLAGS ACTORBIT) (DESCFCN CREW-F) (ACTION CREW-F)
 (DESC "rescue crew")
 (SYNONYM CREW RESCUERS NET CHIEF FIREFIGHTERS)
 (ADJECTIVE RESCUE)>

<OBJECT MD-DECKHAND (IN MD-FERRY-LANDING) (DESC "deckhand")
 (SYNONYM DECKHAND INEZ PASSENGER) (ADJECTIVE STRANDED FERRY)
 (FLAGS ACTORBIT NDESCBIT) (DESCFCN MD-DECKHAND-F) (ACTION MD-DECKHAND-F)>

<OBJECT MD-PATIENTS (IN MD-CLINIC-WARD) (DESC "clinic patients")
 (SYNONYM PATIENT PATIENTS PEOPLE MARA) (ADJECTIVE CLINIC WARD)
 (FLAGS ACTORBIT NDESCBIT) (ACTION MD-PATIENTS-F)>

<OBJECT MD-STALLHOLDERS (IN MD-MARKET-HALL) (DESC "stallholders")
 (SYNONYM STALLHOLDER STALLHOLDERS VENDOR VENDORS PEOPLE TOMAS) (ADJECTIVE MARKET)
 (FLAGS ACTORBIT NDESCBIT) (ACTION MD-STALLHOLDERS-F)>

<ROUTINE CREW-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC> <COND (,RESCUED <TELL CTHE ,CREW " is below the bridge." CR>)
              (<MD-STRAP-TAUT?> <TELL CTHE ,CREW " holds the net just below the door." CR>)
              (T <TELL CTHE ,CREW " braces below." CR>)>)
       (.CONTEXT <RFALSE>)
       (<VERB? EXAMINE>
        <COND (,RESCUED <MSG-CREW-EXAMINE-RESCUED>)
              (T <MSG-CREW-EXAMINE>)>)
       (<OR <AND <VERB? TELL> <EQUAL? ,PRSO ,CREW>> <VERB? HELLO ANSWER YELL>>
        <COND (<AND <VERB? TELL> ,PRSI> <MSG-CREW-TOPIC ,PRSI>)
              (,RESCUED <MSG-CREW-TELL-RESCUED>)
              (T <MSG-CREW-TELL>)>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)
       (<VERB? RPG-ATTACK> <MSG-CREW-ATTACK>)
       (<VERB? LISTEN>
        <COND (<MD-BRIDGE-CALL-AVAILABLE?> <MD-NOTICE-BRIDGE-CALL>)
              (T <MSG-CREW-LISTEN>)>)>>

<ROUTINE MD-DECKHAND-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC> <MD-INEZ-APPEARANCE>)
       (.CONTEXT <RFALSE>)
       (<AND <VERB? RPG-RESCUE PULL MOVE> <EQUAL? ,PRSO ,MD-DECKHAND>>
        <COND (,MD-FERRY <TELL "Inez plants both boots on dry boards. 'I'm all right. Still work to do, though.'" CR>)
              (<NOT ,MD-PLATFORM> <TELL "The deckhand reaches up, but the platform is under water and there's nowhere for her to put a foot. 'The pump bay's flooded,' she says." CR>)
              (<NOT ,MD-LINE> <TELL "The ferry sheers away as the deckhand reaches for you. The loose end of the line skitters across the platform." CR>)
              (T <SETG MD-FERRY T>
                 <SCORE-UPD 5>
                 <FCLEAR ,MD-DECKHAND ,NDESCBIT>
                 <MOVE ,MD-DECKHAND ,MD-QUAY>
                 <TELL "You brace your boots as the deckhand steps off the ferry. 'Inez,' she says, wringing one mitt. 'My crew can get one district moving. The signal cabin is west. I'll wait in the quay shelter just south of it.'" CR>)>)
       (<AND <EQUAL? ,PRSI ,MD-DECKHAND> <EQUAL? ,PRSO ,MD-CHALK-TUBE> <VERB? MD-SHOW>>
        <TELL "Inez watches the chalk dust gather in the join of her thumb. “The old marks kept us off the wrong step, before they put lamps along the quay.” She presses her clear hand against your sleeve. “Keep it dry.”" CR>)
       (<AND <EQUAL? ,PRSO ,MD-DECKHAND> <VERB? EXAMINE TELL TALK LISTEN HELLO>>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <COND (<AND ,MD-CREW <L? ,MD-CREW-PHASE 3>>
               <COND (<EQUAL? ,MD-CREW 1>
                      <TELL "Inez walks briskly enough to keep the crew together. “Mara has a trolley full of patients. We're going to lift their ramp.”" CR>)
                     (T <TELL "Inez signals left with a wet mitt. “Tomas has people stranded on the high stalls. My crew will clear the dry aisle.”" CR>)>)
              (<EQUAL? ,MD-CREW 1>
               <COND (,MD-CLINIC <TELL "Inez shakes water out of the ward blankets and folds the dry sides in. “Mara counted everyone. I'm waiting to hear Tomas do the same.”" CR>)
                     (,MD-RAMP <TELL "Inez braces a hand on the raised ramp. “It'll hold. Mara has the trolley inside.”" CR>)
                     (T <TELL "Inez lifts her shoulder under the ramp rail. “I've got the crew in place. We can hear the intercom out here.”" CR>)>)
              (<EQUAL? ,MD-CREW 2>
               <COND (,MD-MARKET <TELL "Inez puts the baker's paper bag inside her jacket. “I'm only keeping the starter warm until Tomas gets the stoves going.”" CR>)
                     (,MD-BENCH <TELL "Inez's crew holds the dry aisle clear while Tomas counts people onto the bench." CR>)
                     (T <TELL "Inez's crew has cleared the dry aisle, but the floodwater still cuts it off from the stallholders." CR>)>)
              (,MD-FERRY <TELL "Inez points at the cabin windows. 'Two calls, one crew. We can lift the clinic's ramp or clear the dry aisle at the market.'" CR>)
              (<NOT ,MD-PLATFORM>
               <TELL "The deckhand has both hands on the rail. 'The ferry's afloat. It's the platform that's under. The pumps are below the landing.'" CR>)
              (,MD-LINE <TELL "'The line's holding,' the deckhand says. 'Can you help me onto the landing?'" CR>)
              (T <TELL "The deckhand keeps one foot braced against the ferry rail. The boat slides out each time she reaches for the landing." CR>)>)>>

<ROUTINE MD-INEZ-APPEARANCE ()
 <COND (<EQUAL? ,HERE ,MD-QUAY>
        <TELL "Inez is wringing the river out of one mitt, waiting for a call from the cabin." CR>)
       (<EQUAL? ,HERE ,MD-TRIAGE>
        <TELL "Inez waits while her crew catches up." CR>)
       (<EQUAL? ,HERE ,MD-AMBULANCE-BAY>
        <COND (,MD-RAMP <TELL "Inez keeps the ramp clear." CR>)
              (T <TELL "Inez shoulders the ramp rail." CR>)>)
       (<EQUAL? ,HERE ,MD-MARKET-HALL>
        <COND (,MD-BENCH <TELL "Inez holds the aisle clear beside the braced bench." CR>)
              (T <TELL "Inez clears the dry aisle." CR>)>)
       (<EQUAL? ,HERE ,MD-MARKET-ROOF>
        <TELL "Inez keeps the baker's starter warm inside her jacket." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE MD-PATIENTS-F ()
 <COND (<VERB? EXAMINE>
        <COND (,MD-CLINIC <TELL "The patients are safe upstairs. Mara stands at the foot of the stairs with her list." CR>)
              (,MD-TROLLEY <TELL "Mara folds a blanket around the smallest patient. The others stand by the braked trolley." CR>)
              (T <TELL "Mara grips the trolley handle with both hands. An empty blanket trails from the foot of the trolley into the water." CR>)>)
       (<VERB? TELL TALK HELLO LISTEN>
        <COND (,MD-CLINIC-REPORT <TELL "'Heights has our all-clear,' Mara says. 'I can get back to my patients.' " CR>)
              (,MD-CLINIC <TELL "'I've counted everyone,' Mara says. 'The Heights will be waiting for our all-clear on the bay intercom.' " CR>)
              (<NOT ,MD-RAMP> <TELL "'There's a drop at the end of the ramp,' Mara says. 'A trolley wheel would catch.' " CR>)
              (<NOT ,MD-TROLLEY> <TELL "'It keeps slipping out of my hands,' Mara says, gripping the trolley handle." CR>)
              (<NOT ,MD-MANIFEST-READ> <TELL "'Inez has the full list at the quay shelter,' Mara says. 'I need to know who I'm looking for.' " CR>)
              (T <TELL "'I have every name,' Mara says. She makes room beside the trolley." CR>)>)
       (<VERB? RPG-RESCUE PULL MOVE>
        <COND (,MD-CLINIC <TELL "The patients are already safe." CR>)
              (<NOT ,MD-RAMP> <TELL "The trolley stops at the drop to the receiving ramp. Mara draws it back before the front wheels can tip over." CR>)
              (<NOT ,MD-TROLLEY> <TELL "The trolley skids sideways as the first patient reaches for it. Mara hauls it back by the handle." CR>)
              (<NOT ,MD-MANIFEST-READ> <TELL "'I won't leave anyone behind,' Mara says. 'Inez has the manifest at the quay shelter.' " CR>)
              (T <SETG MD-CLINIC T>
                 <SCORE-UPD 5>
                 <COND (<EQUAL? ,MD-CREW 1> <MOVE ,MD-DECKHAND ,MD-MARKET-ROOF>)>
                 <TELL "Mara calls each name as you help the patients upstairs. She puts a boy in charge of two blankets. 'That's everyone. The Heights is waiting on the bay intercom.' She points out the ward's spare insulated link on the shelf." CR>)>)>>

<ROUTINE MD-STALLHOLDERS-F ()
 <COND (<VERB? EXAMINE>
        <COND (,MD-MARKET <TELL "Tomas looks up from his tally. All the stalls are empty now." CR>)
              (,MD-BENCH <TELL "The first stallholder balances a foot on the braced bench. Tomas keeps his eyes on her shoe." CR>)
              (T <TELL "Tomas counts the stallholders stranded on their ledges. One of them reaches a foot toward the aisle and draws it back from the water." CR>)>)
       (<VERB? TELL TALK HELLO LISTEN>
        <COND (,MD-MARKET-REPORT <TELL "'Even the baker made it,' Tomas says. 'The Heights saw our light.' " CR>)
              (,MD-MARKET <TELL "'Everyone's upstairs,' Tomas says. 'There's a beacon on the roof for our all-clear.' " CR>)
              (<NOT ,MD-BENCH> <TELL "'It's too far to step down from there,' Tomas says. 'The aisle on this side is dry.' " CR>)
              (<NOT ,MD-MANIFEST-READ> <TELL "'I want to count them against the names on Inez's manifest at the quay shelter,' Tomas says." CR>)
              (T <TELL "Tomas puts a finger against the first name on his list. 'I'm ready to count.' " CR>)>)
       (<VERB? RPG-RESCUE PULL MOVE>
        <COND (,MD-MARKET <TELL "The stallholders are upstairs and dry." CR>)
              (<NOT ,MD-BENCH> <TELL "You reach for a stallholder's hand, but the gap is too wide to step across." CR>)
              (<NOT ,MD-MANIFEST-READ> <TELL "Tomas wants to check his names against Inez's manifest at the quay shelter." CR>)
              (T <SETG MD-MARKET T>
                 <SCORE-UPD 5>
                 <COND (<EQUAL? ,MD-CREW 2> <MOVE ,MD-DECKHAND ,MD-MARKET-ROOF>)>
                 <TELL "You steady the bench while Tomas calls each name. A baker comes last with a bag held over her head. 'Tomorrow's starter,' she says. 'We can feed people with that.' Tomas counts her onto the roof stair. 'That's everyone. The beacon's up there, with the spare buffer cell.' " CR>)>)>>

<ROUTINE MSG-CREW-EXAMINE-RESCUED ()
 <TELL "The crew is wrapping the passengers in foil blankets on the riverbank. The chief gives you a thumbs-up." CR>>

<ROUTINE MSG-CREW-EXAMINE ()
 <COND (<MD-STRAP-TAUT?> <TELL "The firefighters brace their boots and stretch the net wide. The chief nods to the waiting passengers." CR>)
       (T <TELL "Firefighters in yellow coats strain at the net. Their chief looks from the overhead cable to the broken rails." CR>)>>

<ROUTINE MSG-CREW-TELL-RESCUED ()
 <COND (,MD-RELAY
        <TELL "\"Hear that?\" The chief stops halfway through folding the net. For a breath there's only rain. \"No rotors. My lot can use the river stairs now.\"" CR>)
       (T
        <TELL "\"Everybody's out,\" the chief calls, squeezing river water from a glove. \"That drone came from the relay station. Go and shut it down. I'll count them again.\"" CR>)>>

<ROUTINE MSG-CREW-TELL ()
 <COND (<MD-STRAP-TAUT?> <TELL "\"We've got the net right under them!\" the chief calls. \"One at a time!\"" CR>)
       (T <TELL "\"That cable won't hold for long,\" the chief calls. \"We can't keep the net under them while they're swinging!\"" CR>)>>

<ROUTINE MSG-CREW-TOPIC (TOPIC)
 <COND (<EQUAL? .TOPIC ,TRAM>
        <COND (,RESCUED
               <TELL "\"Leave the tram where it is.\" The chief keeps a corner of the blanket over a boy's boots. \"If he looks up, I want him to see you, not that thing swinging again.\"" CR>)
              (T <MSG-CREW-TELL>)>)
       (<EQUAL? .TOPIC ,MD-YELLOW-BOY>
        <COND (,RESCUED <TELL "The chief tucks the last blanket into the net basket. “He's down the stair. He wanted to know which way I'd send you.”" CR>)
              (T <TELL "The chief stops counting at the last window. “I see his yellow sleeves. When you've got the carriage steady, hold out an empty hand so he knows which one to take.”" CR>)>)
       (<EQUAL? .TOPIC ,CABLE ,RAILS ,MD-RESCUE-STRAP>
        <COND (,RESCUED
               <TELL "The chief tests the net line, then eases it off her wrist. \"Nobody on the cable now. We can let go one hand at a time.\"" CR>)
              (<MD-STRAP-TAUT?>
               <TELL "\"That's held it,\" the chief calls as the net comes up square. \"Keep the strap there. Pass them down one at a time.\"" CR>)
              (T <TELL "\"The cable moves with the tram!\" The chief points to the rail beside you. \"That one's still bolted down.\"" CR>)>)
       (<EQUAL? .TOPIC ,STATION ,STATION-DOOR>
        <COND (,MD-RELAY <MSG-CREW-TELL-RESCUED>)
              (,RESCUED
               <TELL "\"I saw the drone come out east,\" the chief says, shaking out a second blanket. \"They can wait here with me. You take the door while it's open.\"" CR>)
              (T <TELL "The chief keeps her hands on the net. \"Ask me about the station when I've got dry feet to count.\"" CR>)>)
       (T <TELL "The chief looks up, but doesn't loosen her grip. \"Ask me about the tram, the cable or the relay station. I haven't looked anywhere else tonight.\"" CR>)>>

<ROUTINE MSG-CREW-ATTACK ()
 <TELL "They are on your side." CR>>

<ROUTINE MSG-CREW-LISTEN ()
 <COND (,RESCUED
        <TELL "The chief calls the roll from below. One voice is so small she waits for it twice before reading the next name." CR>)
       (T <TELL "Radios crackle and somebody counts down the strands left on the cable." CR>)>>

<OBJECT MD-JUDE (IN MD-SORTING-LOFT) (DESC "Jude")
 (SYNONYM JUDE CLERK SORTER) (ADJECTIVE COAT LAUNDRY)
 (FLAGS ACTORBIT ARTICLEBIT) (DESCFCN MD-JUDE-F) (ACTION MD-JUDE-F)>

<ROUTINE MD-JUDE-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC> <TELL D ,MD-JUDE " is sorting coats." CR>)
       (.CONTEXT <RFALSE>)
       (<VERB? EXAMINE>
        <TELL "Jude has a pencil behind each ear and nowhere to dry his sleeves. He is looking over the coat hooks, as if counting the gaps." CR>)
       (<VERB? TELL HELLO>
        <COND (<EQUAL? ,PRSI ,MD-COAT-CLAIM>
               <COND (,MD-CLAIM-DRY
                      <TELL "Jude stops with his pencil halfway to the page. “Red button. The girl at the hatch asked for that one twice. She has her eye on the return clips.”" CR>)
                     (T <TELL "Jude keeps his fingers clear of the soggy corner. “Wet ink comes away on your thumb. My cuffs were blue the first night I did this.”" CR>)>)
              (<EQUAL? ,PRSI ,MD-SORTING-HOOKS>
               <TELL "Jude runs his finger along the empty hooks. “The tags count coats going in. The claims tell me who came back for them.”" CR>)
              (T
               <TELL "Jude pulls his sleeve out from under a hanger. “I've got the coats sorted. Now I've got to match the voices at the hatch to the claims.”" CR>)>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)>>

<OBJECT MD-SALMA (IN MD-INSPECTION-CRADLE) (DESC "Salma")
 (SYNONYM SALMA OPERATOR) (ADJECTIVE HOIST CRADLE)
 (FLAGS ACTORBIT ARTICLEBIT) (DESCFCN MD-SALMA-F) (ACTION MD-SALMA-F)>

<ROUTINE MD-SALMA-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC> <TELL "Salma braces herself against the rail." CR>)
       (.CONTEXT <RFALSE>)
       (<VERB? EXAMINE>
        <TELL "A grease line runs from Salma's little finger to the seam of her sleeve. She keeps one boot on a loose floorboard and looks for somewhere to hold on without reaching outside." CR>)
       (<VERB? TELL HELLO>
        <COND (<EQUAL? ,PRSI ,MD-CAGE-KEEPER ,MD-CHALK-TUBE>
               <COND (<IN? ,MD-CAGE-PIN ,MD-CAGE-KEEPER>
                      <TELL "Salma flicks the pin with one finger. “Now the beam can knock. It can't take the chalk with it.”" CR>)
                     (T <TELL "Salma rattles the loose keeper against the cup. “That joint opens right where we ride under the beam.”" CR>)>)
              (<NOT <0? ,MD-CAGE-PHASE>>
               <TELL "“Wait till you're level,” Salma says. She keeps her eyes on the uprights, not on you." CR>)
              (,MD-CAGE-HIGH <TELL "Salma sights along the sill. “I can see the underside from here. The mark goes on top of the beam, at the Feeder Landing inspection bench.”" CR>)
              (T <TELL "Salma looks up the guide track. “I need a fresh mark on the upper beam. The spare chalk isn't much good down here.”" CR>)>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)>>

<OBJECT MD-EDDA (IN MD-BELL-BENCH) (DESC "Edda")
 (SYNONYM EDDA CARPENTER) (ADJECTIVE CLINIC)
 (FLAGS ACTORBIT ARTICLEBIT) (DESCFCN MD-EDDA-F) (ACTION MD-EDDA-F)>

<ROUTINE MD-EDDA-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (<IN? ,MD-EDDA ,MD-BELL-BENCH> <TELL "Edda checks the jaws of the vise." CR>)
              (T <TELL "Edda stands beside the rehearsal curtain." CR>)>)
       (.CONTEXT <RFALSE>)
       (<AND <EQUAL? ,PRSO ,MD-EDDA> <VERB? EXAMINE>>
        <TELL "Edda uses the side of her hand to test a surface, like someone who has learned not to put splinters where she grips a tool." CR>)
       (<AND <EQUAL? ,PRSO ,MD-EDDA> <VERB? TELL HELLO>>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <COND (<EQUAL? ,PRSI ,MD-PRACTICE-BELL ,MD-FELT-PAD>
               <TELL "Edda squeezes the felt lining of the vise. “I need the clinic to hear the bell and still hear each other afterwards.”" CR>)
              (<EQUAL? ,PRSI ,MD-REHEARSAL-CURTAIN>
               <TELL "“The curtain isn't a door. It's insurance against a big voice being the only one you hear.”" CR>)
              (T
               <TELL "Edda sets her palm against the wall. “We're teaching the clinic how to walk out. Last time an alarm sounded, people ran straight past the landing.”" CR>)>)
       (<AND <EQUAL? ,PRSI ,MD-EDDA> <VERB? MD-SHOW GIVE>>
        <COND (<NOT <EQUAL? ,PRSO ,MD-PRACTICE-BELL>>
               <TELL "Edda wipes her hands, then waits to see what you mean to do with " THE ,PRSO ,PERIOD>)
              (<VERB? GIVE>
               <TELL "“Don't give it to me. I've got a grown-up reach.” Edda points low. “Let Mina decide what she can ring herself.”" CR>)
              (<AND ,MD-PRACTICE-HEARD <IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>>
               <TELL "Edda is quiet long enough to hear Mina shift her feet. “That's the note we needed.”" CR>)
              (<IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>
               <TELL "Edda traces the crescent with a finger without touching it. “The clapper still has room. I wonder what it'll sound like from the curtain.”" CR>)
              (T <TELL "Edda leans far enough to see the bare rim. “That's the edge that screamed last time.”" CR>)>)>>

<OBJECT MD-MINA (IN MD-COMMON-LANDING) (DESC "Mina")
 (SYNONYM MINA GIRL) (ADJECTIVE PATIENT)
 (FLAGS ACTORBIT ARTICLEBIT) (DESCFCN MD-MINA-F) (ACTION MD-MINA-F)>

<ROUTINE MD-MINA-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC> <TELL D ,MD-MINA " waits by the green stripe." CR>)
       (.CONTEXT <RFALSE>)
       (<AND <EQUAL? ,PRSO ,MD-MINA> <VERB? EXAMINE>>
        <TELL "Mina has put one foot on the green stripe and one off. She seems to be trying out how far apart two people ought to stand." CR>)
       (<AND <EQUAL? ,PRSO ,MD-MINA> <VERB? TELL HELLO>>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <COND (<IN? ,MD-PRACTICE-BELL ,MD-REHEARSAL-HOOK>
               <TELL "Mina looks up at the bell hook. “When they hear it, I'll wait here. Otherwise they'll follow whoever makes the most noise.”" CR>)
              (,MD-PRACTICE-HEARD
               <TELL "“I could hear my feet again afterwards.” Mina puts both feet on the line. “That's the kind I can ring.”" CR>)
              (T <TELL "“The last bell made everyone run.” She leans into the green stripe. “I didn't know which feet to follow.”" CR>)>)
       (<AND <EQUAL? ,PRSI ,MD-MINA> <VERB? MD-SHOW GIVE>>
        <COND (<NOT <EQUAL? ,PRSO ,MD-PRACTICE-BELL>>
               <TELL "Mina studies it from her side of the stripe. “Is it part of how we get out?”" CR>)
              (<VERB? MD-SHOW>
               <TELL "Mina measures the handle against her fist without taking it. “Will they still hear me when I say wait?”" CR>)
              (T <MD-HANG-PRACTICE-BELL>)>)>>

<OBJECT MD-NABIL (IN MD-TURN-ARCH) (DESC "Nabil")
 (SYNONYM NABIL WARDEN) (ADJECTIVE RIVER)
 (FLAGS ACTORBIT ARTICLEBIT) (DESCFCN MD-NABIL-F) (ACTION MD-NABIL-F)>

<ROUTINE MD-NABIL-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC> <TELL D ,MD-NABIL " watches the signal arm." CR>)
       (.CONTEXT <RFALSE>)
       (<AND <EQUAL? ,PRSO ,MD-NABIL> <VERB? EXAMINE>>
        <TELL "There is a patch of dry dust at the knee of Nabil's trousers. Wherever the flood has reached, he has found a place to kneel and look it in the eye." CR>)
       (<AND <EQUAL? ,PRSO ,MD-NABIL> <VERB? TELL HELLO>>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <COND (,MD-LOW-WALK-OPEN
               <TELL "“It'll stay open,” says Nabil. “I checked the far step myself. Leave the pennant if you can; from the water you can't see a gate.”" CR>)
              (T
               <TELL "Nabil keeps his eyes on the water. “The low step's for people getting off the ferry. From here I'd see a white flash over the pier before I'd see a passenger.”" CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-RIVER-PENNANT> <EQUAL? ,PRSI ,MD-NABIL>
             <VERB? MD-SHOW GIVE>>
        <COND (<VERB? GIVE>
               <TELL "He puts his palms up. “Keep it as high as you can. The arm by the pier stone is high enough.”" CR>)
              (T
               <TELL "Nabil finds the faded blue thread without turning the cloth over. “Your ferry's night pennant. White for standing room; blue for seated. It's been darned since I was the one allowed to tie it.”" CR>)>)>>

<GLOBAL MD-BOY-TAPPED <>>
<ROUTINE MD-BOY-FROM-BRIDGE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-YELLOW-BOY>> <RFALSE>)
       (<VERB? RPG-RESCUE LOWER> <PERFORM ,V?RPG-RESCUE ,TRAM> <RTRUE>)
       (<VERB? EXAMINE>
        <COND (,RESCUED <TELL "The boy has gone down with the crew. You can't see under the bridge from up here." CR>)
              (<MD-STRAP-TAUT?> <TELL "The boy stretches a hand out of his yellow sleeve. He can almost reach you." CR>)
              (T <TELL "A wet yellow sleeve is folded over the tram's high window. Now and then, you see the hand move." CR>)>)
       (<AND <VERB? WAVE> <NOT ,RESCUED>>
        <TELL "One yellow sleeve lifts off the sill. The boy is watching your hands." CR>)
       (<AND <VERB? WAVE TELL HELLO YELL> ,RESCUED>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <TELL "He is out of sight now, below the deck. A stair runs down beside the net." CR>)
       (<VERB? TELL HELLO YELL>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <TELL "The wind carries a speaking voice away up here. The chief beside the net cups a hand to one ear." CR>)>>

<OBJECT MD-YELLOW-BOY (IN TRAM) (DESC "boy in the yellow raincoat")
 (SYNONYM BOY CHILD PASSENGER) (ADJECTIVE YELLOW SMALL)
 (FLAGS ACTORBIT) (DESCFCN MD-YELLOW-BOY-F) (ACTION MD-YELLOW-BOY-F)>
<ROUTINE MD-YELLOW-BOY-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC>
        <COND (,MD-UNDERBRIDGE-OPEN
               <TELL CTHE ,MD-YELLOW-BOY " keeps one foot on each side of the open doorway. He is practising offering a hand without stepping out of the way." CR>)
              (T <TELL CTHE ,MD-YELLOW-BOY " is trying to turn his wet sleeve back without letting go of the rail." CR>)>
        <RTRUE>)
       (.CONTEXT <RFALSE>)
       (<AND <EQUAL? ,HERE ,BRIDGE> <EQUAL? ,PRSO ,MD-YELLOW-BOY>>
        <MD-BOY-FROM-BRIDGE-F>)
       (<AND <EQUAL? ,PRSO ,MD-YELLOW-BOY> <VERB? WAVE HELLO> ,MD-BOY-TAPPED>
        <TELL "He taps your glove twice. “You heard me through the glass,” he says. “I could tell because you stopped knocking to listen.”" CR>)
       (<AND <EQUAL? ,PRSI ,MD-YELLOW-BOY> <EQUAL? ,PRSO ,MD-ESCAPE-WHEEL> <VERB? MD-SHOW>>
        <TELL "He peers through the red circle. “Is that what opens the low door? The first step there is nearly at my height. I can help someone see over it.”" CR>)
       (<AND <EQUAL? ,PRSO ,MD-YELLOW-BOY> <VERB? EXAMINE>>
        <TELL "The raincoat's wet sleeves reach right past his fingers. It's the same boy who waited until both boots were on the ground before he let go." CR>)
       (<AND <EQUAL? ,PRSO ,MD-YELLOW-BOY> <VERB? TELL HELLO LISTEN>>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <COND (<AND <EQUAL? ,PRSI ,TRAM> <NOT ,MD-UNDERBRIDGE-OPEN>>
               <TELL "He looks at the floor instead of the bridge deck above. “When it stopped moving, I could see your glove. Before that I could only see what I might fall into.”" CR>)
              (,MD-UNDERBRIDGE-OPEN
               <TELL "He leans in the doorway, looking across instead of down. “Somebody has to show them the low handhold. I'll stay till the last person knows.”" CR>)
              (T <TELL "He finds the end of one sleeve and pushes his hand through. “Everyone keeps saying ‘hold my hand.’ Can I ask them to hold mine?”" CR>)>)>>
