;"People, their conversation and other actions."

<OBJECT CREW (IN BRIDGE) (FLAGS ACTORBIT) (DESCFCN CREW-F) (ACTION CREW-F)
 (DESC "rescue crew")
 (SYNONYM CREW RESCUERS NET CHIEF)
 (ADJECTIVE RESCUE)>

<OBJECT MD-DECKHAND (IN MD-FERRY-LANDING) (DESC "deckhand")
 (SYNONYM DECKHAND INEZ PASSENGER) (ADJECTIVE STRANDED FERRY)
 (FLAGS ACTORBIT NDESCBIT) (DESCFCN MD-DECKHAND-F) (ACTION MD-DECKHAND-F)>

<OBJECT MD-PATIENTS (IN MD-CLINIC-WARD) (DESC "clinic patients")
 (SYNONYM PATIENT PATIENTS PEOPLE) (ADJECTIVE CLINIC WARD)
 (FLAGS NDESCBIT) (ACTION MD-PATIENTS-F)>

<OBJECT MD-STALLHOLDERS (IN MD-MARKET-HALL) (DESC "stallholders")
 (SYNONYM STALLHOLDERS VENDORS PEOPLE) (ADJECTIVE MARKET)
 (FLAGS NDESCBIT) (ACTION MD-STALLHOLDERS-F)>

<ROUTINE CREW-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC> <COND (,RESCUED <TELL CTHE ,CREW " is below the bridge." CR>)
              (T <TELL CTHE ,CREW " holds a net below." CR>)>)
       (.CONTEXT <RFALSE>)
       (<VERB? EXAMINE>
        <COND (,RESCUED <MSG-CREW-EXAMINE-RESCUED>)
              (T <MSG-CREW-EXAMINE>)>)
       (<VERB? TELL HELLO ANSWER YELL>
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
        <COND (,MD-FERRY <TELL "Inez is already ashore. Her crew can answer one of the signals in the cabin." CR>)
              (<NOT ,MD-PLATFORM> <TELL "The boat is still below the landing. Use the pump walk to raise the ferry platform first." CR>)
              (<NOT ,MD-LINE> <TELL "The ferry slips out of reach. Secure its line with the hook from the pump store first." CR>)
              (T <SETG MD-FERRY T>
                 <SCORE-UPD 5>
                 <FCLEAR ,MD-DECKHAND ,NDESCBIT>
                 <MOVE ,MD-DECKHAND ,MD-QUAY>
                 <TELL "You bring the deckhand over the last strip of moving water. 'Inez,' she says as she climbs. 'My crew can get one district moving. Signal from the cabin. I'll check in at the quay shelter first.'" CR>)>)
       (<AND <EQUAL? ,PRSI ,MD-DECKHAND> <EQUAL? ,PRSO ,MD-CHALK-TUBE> <VERB? MD-SHOW>>
        <TELL "Inez watches the chalk dust gather in the join of her thumb. “The old marks kept us off the wrong step, before they put lamps along the quay.” She presses her clear hand against your sleeve. “Keep it dry.”" CR>)
       (<AND <EQUAL? ,PRSO ,MD-DECKHAND> <VERB? EXAMINE TELL TALK LISTEN HELLO>>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <COND (<AND ,MD-CREW <L? ,MD-CREW-PHASE 3>>
               <COND (<EQUAL? ,MD-CREW 1>
                      <TELL "Inez walks briskly enough to keep the rest of the crew together. “Clinic,” she says, without breaking step. “Mara's tram is a trolley and it needs a ramp.”" CR>)
                     (T <TELL "Inez signals left with a wet mitt. “We're going to take the weight at the market. If you get there first, read the load board before you touch the brake.”" CR>)>)
              (<EQUAL? ,MD-CREW 1>
               <COND (,MD-CLINIC <TELL "Inez shakes water out of the ward blankets and folds the dry sides in. “Mara counted everyone. I'm waiting to hear Tomas do the same.”" CR>)
                     (,MD-RAMP <TELL "Inez braces a hand on the raised ramp. “It'll hold. Mara will need you inside, where the cuts in the handrail are.”" CR>)
                     (T <TELL "Inez is on the clinic call. Her crew is spread across the ward." CR>)>)
              (<EQUAL? ,MD-CREW 2>
               <COND (,MD-MARKET <TELL "Inez puts the baker's paper bag inside her jacket. “I'm only keeping the starter warm until Tomas gets the stoves going.”" CR>)
                     (,MD-CART <TELL "Inez's crew has opened the stock passage. Tomas is waiting for you in the market hall." CR>)
                     (T <TELL "Inez's crew has the cart braced. Pull its brake when you've checked " THE ,MD-LOAD-BOARD ,PERIOD>)>)
              (,MD-FERRY <TELL "Inez is safe. Her crew can take one call from the signal cabin." CR>)
              (,MD-LINE <TELL "'The line's holding,' the deckhand says. 'Can you help me onto the landing?'" CR>)
              (T <TELL "The deckhand keeps one foot braced against the ferry rail. The boat slides out each time she reaches for the landing." CR>)>)>>

<ROUTINE MD-INEZ-APPEARANCE ()
 <COND (<EQUAL? ,HERE ,MD-QUAY>
        <TELL "Inez is wringing the river out of one mitt, waiting for a call from the cabin." CR>)
       (<EQUAL? ,HERE ,MD-TRIAGE>
        <TELL "Inez waits beside the incident board until the last person has reached the junction." CR>)
       (<EQUAL? ,HERE ,MD-AMBULANCE-BAY>
        <COND (,MD-RAMP <TELL "Inez stands clear of the raised ramp to leave Mara all its width." CR>)
              (T <TELL "Inez puts a shoulder beneath the ramp's lifting rail and waits for a voice on the intercom." CR>)>)
       (<EQUAL? ,HERE ,MD-MARKET-HALL>
        <COND (,MD-CART <TELL "Inez has both hands off the cart now. She checks the stock doorway with one boot." CR>)
              (T <TELL "Inez sets her heels against the street while the others take the cart's weight." CR>)>)
       (<EQUAL? ,HERE ,MD-MARKET-ROOF>
        <TELL "Inez holds her jacket closed around the baker's paper bag, as if the bread were already rising inside." CR>)
       (T <RFALSE>)>
 <RTRUE>>

<ROUTINE MD-PATIENTS-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (,MD-CLINIC <TELL "Mara is taking names upstairs. Everyone made it out of the ward." CR>)
              (T <TELL "Mara keeps a hand on the trolley. She needs a clear way upstairs and the names from " THE ,MD-MANIFEST ,PERIOD>)>)
       (<VERB? RPG-RESCUE PULL MOVE>
        <COND (,MD-CLINIC <TELL "The patients are already safe." CR>)
              (<NOT ,MD-MANIFEST-READ> <TELL "Mara won't leave anyone behind. Read Inez's manifest at the quay shelter." CR>)
              (<NOT ,MD-RAMP> <TELL "The ramp must be up first. Use the intercom or the hand pump in the bay." CR>)
              (<NOT ,MD-TROLLEY> <TELL "The trolley could skid. Set its catch before moving anybody." CR>)
              (T <SETG MD-CLINIC T>
                 <SCORE-UPD 5>
                 <COND (<EQUAL? ,MD-CREW 1> <MOVE ,MD-DECKHAND ,MD-MARKET-ROOF>)>
                 <TELL "Mara calls each name as you help the patients upstairs. At the last landing a boy asks if he can be in charge of the blankets. Mara gives him two and goes back for more. The cabinet in the linen store can now spare its insulated link." CR>)>)>>

<ROUTINE MD-STALLHOLDERS-F ()
 <COND (<VERB? EXAMINE LISTEN>
        <COND (,MD-MARKET <TELL "Tomas has walked the stallholders upstairs and gone back to count empty stalls." CR>)
              (T <TELL "Tomas takes the names of people waiting above the water. He needs a way down and a clear route out." CR>)>)
       (<VERB? RPG-RESCUE PULL MOVE>
        <COND (,MD-MARKET <TELL "The stallholders are upstairs and dry." CR>)
              (<NOT ,MD-MANIFEST-READ> <TELL "Tomas wants to check his names against Inez's manifest at the quay shelter." CR>)
              (<NOT ,MD-BENCH> <TELL "The stallholders need a step down. The rescue bench is nearby." CR>)
              (T <SETG MD-MARKET T>
                 <SCORE-UPD 5>
                 <COND (<EQUAL? ,MD-CREW 2> <MOVE ,MD-DECKHAND ,MD-MARKET-ROOF>)>
                 <TELL "You steady the bench while Tomas calls the first name. People come down in pairs. A baker comes last with a paper bag held over her head. 'Tomorrow's starter,' she says. 'We can feed people with that.' The cold store can spare its buffer cell now." CR>)>)>>

<ROUTINE MSG-CREW-EXAMINE-RESCUED ()
 <TELL "The crew is wrapping the passengers in foil blankets on the riverbank. The chief gives you a thumbs-up." CR>>

<ROUTINE MSG-CREW-EXAMINE ()
 <TELL "Firefighters in yellow coats hold a net over the river. Their chief looks from the overhead cable to the broken rails, then shouts up through the rain." CR>>

<ROUTINE MSG-CREW-TELL-RESCUED ()
 <COND (,MD-RELAY
        <TELL "\"Hear that?\" The chief stops halfway through folding the net. For a breath there's only rain. \"No rotors. My lot can use the river stairs now.\"" CR>)
       (T
        <TELL "\"Everybody's out,\" the chief calls, squeezing river water from a glove. \"That drone came from the relay station. Go and shut it down. I'll count them again.\"" CR>)>>

<ROUTINE MSG-CREW-TELL ()
 <TELL "\"We've got the net,\" the chief calls. She takes a wrap of wet rope around her wrist. \"That cable won't hold for long. Get the people out; leave the tram to the river.\"" CR>>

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
              (T <TELL "\"Don't pull on the cable,\" the chief says. She points past it, to the nearest rail. \"Clip the orange strap to that. The tram needs to stop swinging before little feet can find the step.\"" CR>)>)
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
                      <TELL "Jude presses his pencil down until the point breaks. “Red button. I know whose that is. Leave the ticket on the return clips; someone should get to say the coat is theirs.”" CR>)
                     (T <TELL "Jude catches the soggy corner before it tears. “Not over the kettle. There's dry heat under the drip rug. Give the paper time before you pick it up again.”" CR>)>)
              (<EQUAL? ,PRSI ,MD-SORTING-HOOKS>
               <TELL "Jude runs his finger along the empty hooks. “The tags count coats going in. The claims tell me who came back for them.”" CR>)
              (T
               <TELL "Jude pulls his sleeve out from under a hanger. “Try the hooks, or the wet claim on the bridge. I'll keep the empty hook for them.”" CR>)>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)>>

<OBJECT MD-SALMA (IN MD-INSPECTION-CRADLE) (DESC "Salma")
 (SYNONYM SALMA OPERATOR) (ADJECTIVE HOIST CRADLE)
 (FLAGS ACTORBIT ARTICLEBIT) (DESCFCN MD-SALMA-F) (ACTION MD-SALMA-F)>

<ROUTINE MD-SALMA-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC> <TELL D ,MD-SALMA " stands beside " THE ,MD-TOOL-CUP "." CR>)
       (.CONTEXT <RFALSE>)
       (<VERB? EXAMINE>
        <TELL "A grease line runs from Salma's little finger to the seam of her sleeve. She keeps one boot on a loose floorboard and looks for somewhere to hold on without reaching outside." CR>)
       (<VERB? TELL HELLO>
        <COND (<EQUAL? ,PRSI ,MD-CAGE-KEEPER ,MD-CHALK-TUBE>
               <COND (<IN? ,MD-CAGE-PIN ,MD-CAGE-KEEPER>
                      <TELL "Salma flicks the pin with one finger. “Now the beam can knock. It can't take the chalk with it.”" CR>)
                     (T <TELL "Salma holds up two fingers, as far apart as the pinholes. “We keep a retaining pin in the locker. Without it, anything in that cup will make the trip without us.”" CR>)>)
              (<NOT <0? ,MD-CAGE-PHASE>>
               <TELL "“Wait till you're level,” Salma says. She keeps her eyes on the uprights, not on you." CR>)
              (T <TELL "Salma tries a flake of chalk against her thumbnail; it powders white. “I need a fresh mark on the upper beam, not a guess made in the dark.”" CR>)>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>> <RTRUE>)>>

<OBJECT MD-EDDA (IN MD-BELL-BENCH) (DESC "Edda")
 (SYNONYM EDDA CARPENTER) (ADJECTIVE CLINIC)
 (FLAGS ACTORBIT ARTICLEBIT) (DESCFCN MD-EDDA-F) (ACTION MD-EDDA-F)>

<ROUTINE MD-EDDA-F ("OPT" (CONTEXT <>))
 <COND (<EQUAL? .CONTEXT ,M-OBJDESC> <TELL D ,MD-EDDA " is at the bell bench." CR>)
       (.CONTEXT <RFALSE>)
       (<AND <EQUAL? ,PRSO ,MD-EDDA> <VERB? EXAMINE>>
        <TELL "Edda uses the side of her hand to test a surface, like someone who has learned not to put splinters where she grips a tool." CR>)
       (<AND <EQUAL? ,PRSO ,MD-EDDA> <VERB? TELL HELLO>>
        <SETG P-CONT <>> <SETG QUOTE-FLAG <>>
        <COND (<EQUAL? ,PRSI ,MD-PRACTICE-BELL ,MD-FELT-PAD>
               <TELL "“It's not the sound we want to lose,” Edda says. “Just the bite at the end of it. Try a crescent of felt inside the bell.”" CR>)
              (<EQUAL? ,PRSI ,MD-REHEARSAL-CURTAIN>
               <TELL "“The curtain isn't a door. It's insurance against a big voice being the only one you hear.”" CR>)
              (T
               <TELL "Edda sets her palm against the wall. “Try the little bell, not an alarm bell. We're teaching the clinic how to walk out, not how to bolt.”" CR>)>)
       (<AND <EQUAL? ,PRSI ,MD-EDDA> <VERB? MD-SHOW GIVE>>
        <COND (<NOT <EQUAL? ,PRSO ,MD-PRACTICE-BELL>>
               <TELL "Edda wipes her hands, then waits to see what you mean to do with " THE ,PRSO ,PERIOD>)
              (<VERB? GIVE>
               <TELL "“Don't give it to me. I've got a grown-up reach.” Edda points low. “Let Mina decide what she can ring herself.”" CR>)
              (<IN? ,MD-FELT-PAD ,MD-PRACTICE-BELL>
               <TELL "Edda traces the crescent with a finger just short of touching it. “Now try a ring here. Can you hear anything afterwards?”" CR>)
              (T <TELL "Edda leans just far enough to see the bare rim. “That edge will scream. Put the felt pad in first.”" CR>)>)>>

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
               <TELL "He points at the white pier stone. “I can see a pennant on the signal arm from here. If I see someone needs the walk, I'll check the step and open it.”" CR>)>)
       (<AND <EQUAL? ,PRSO ,MD-RIVER-PENNANT> <EQUAL? ,PRSI ,MD-NABIL>
             <VERB? MD-SHOW GIVE>>
        <COND (<VERB? GIVE>
               <TELL "He puts his palms up. “Keep it as high as you can. The arm by the pier stone is high enough.”" CR>)
              (T
               <TELL "Nabil finds the faded blue thread without turning the cloth over. “Your ferry's night pennant. White for standing room; blue for seated. It's been darned since I was the one allowed to tie it.”" CR>)>)>>

<GLOBAL MD-BOY-TAPPED <>>
<ROUTINE MD-BOY-FROM-BRIDGE-F ()
 <COND (<NOT <EQUAL? ,PRSO ,MD-YELLOW-BOY>> <RFALSE>)
       (<VERB? EXAMINE>
        <COND (,RESCUED <TELL "The boy has gone down with the crew. You can't see under the bridge from up here." CR>)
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
