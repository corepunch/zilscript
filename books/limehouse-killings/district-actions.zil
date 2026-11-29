<GLOBAL LH-DEBT-TRACED <>>
<GLOBAL LH-DRUG-PROVED <>>
<GLOBAL LH-DUPLICATE-READ <>>
<GLOBAL LH-FERRY-PROVED <>>
<GLOBAL LH-HOUR <>>
<GLOBAL LH-STAIR-PROVED <>>
<GLOBAL LH-WITNESS-LOGGED <>>

<ROUTINE LH-FOG-LANDING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The fog lens was turned by hand to expose a mark on its mounting." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "A flap on the mounting reveals a chalked instruction: signal from the shore on the short stroke, never the long." CR> <RTRUE>)>>

<ROUTINE LH-BONDED-STEPS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The toll box has a hinged top and a slit wide enough for a penny." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "Inside are late-boat slips punched in both corners. Nobody used the fare window after eight; they paid on the water instead." CR> <RTRUE>)>>

<ROUTINE LH-BOUGH-FERRY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The rack goes by house number, not by surname. A small copper guide hangs underneath." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-UNDER>
        <TELL "The late boat belongs to number nine in the doctor's lane. Someone wiped wet boot prints from its assigned blade." CR> <RTRUE>)>>

<ROUTINE LH-MOORING-QUAY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A pencilled row is partly covered by a strip of river ice stuck to the edge of the board." CR> <RTRUE>)
       (<VERB? READ>
        <COND (T <SETG LH-HOUR T> <TELL "The slip records a lone paid return after nine. The boat only went as far as the west gate of Ashworth Manor." CR>)> <RTRUE>)>>

<ROUTINE LH-COAL-RAMP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The iron lug has a flat edge over which a canvas cover would be drawn tight." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "A fresh dark wool thread pulls out. The boat was covered even though the weather was clearing." CR> <RTRUE>)>>

<ROUTINE LH-CANDLE-DOCK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The dial was meant for counting short strokes between mooring knocks." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "The last tally is late enough to contradict a recital made at the manor. Whoever kept the time kept it to the minute." CR> <RTRUE>)>>

<ROUTINE LH-WINCH-BANK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The drum teeth are fresher on one side. It wound inward after standing idle all night." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "As the pulley catches, its worn hitch slides inside a strip of cloth. A small card identifies the landing for the strand receipt." CR> <RTRUE>)>>

<ROUTINE LH-TICKET-BENCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "This is half of a return ticket. The torn edge could fit an issued receipt exactly." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,LH-TICKET-BENCH-PROP ,WINNER>>>
        <TELL "The bit at the edge shows how a short notch was cut into a long notch, after the ticket was issued." CR> <RFALSE>)>>

<ROUTINE LH-STRAND-OFFICE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The binder holds the counterfoil halves of the late tickets. Reading the river sheet would give the time to compare." CR> <RTRUE>)
       (<VERB? READ>
        <COND (,LH-FERRY-PROVED <TELL "You have the correct ferry hour and altered destination in your notes." CR>) (<NOT <AND ,LH-HOUR <IN? ,LH-TICKET-BENCH-PROP ,WINNER>>> <TELL "The register has too many entries. Read the landing’s ferry sheet and bring the return half from the ticket bench." CR>) (T <SETG LH-FERRY-PROVED T> <TELL "The ferry ticket fits the counterfoil exactly. The altered number is after nine, to Ashworth's gate. The returned passenger signed only M." CR>)> <RTRUE>)>>

<ROUTINE LH-COACH-MOUTH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A tool-width streak rises at the edge as if a wheel was dragged sideways." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "The streak is damp. Someone turned by pulling the front of the vehicle around, not driving it through the gate." CR> <RTRUE>)>>

<ROUTINE LH-NIGHT-COACH-YARD-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Mud has dried under the footboard, where a driver stepping to the ground cannot see it." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-UNDER>
        <TELL "The clay is the bright riverbank stuff, not manor gravel. A passenger could have boarded this coach away from the house." CR> <RTRUE>)>>

<ROUTINE LH-WHEEL-LOFT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The shoe can be lifted to slide a thin plate over a wheel in the raised position." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "A crescent-shaped scratch inside the shoe would be made by a broken hub nail. A wheel here could have left that mark twice on the coach road." CR> <RTRUE>)>>

<ROUTINE LH-MEWS-BLIND-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The lower laths are angled to show the alley and hide the street lamps." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "Through the first gap you can see where the wheel rut crosses the trolley groove. The coach passed after the supply cart." CR> <RTRUE>)>>

<ROUTINE LH-TACK-SLIP-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The lead is smooth at the new end and ragged farther along, where it has been pulled from a standing animal." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Someone wanted to lead without being heard. The brass part that would have jingled was cut away cleanly and tied off." CR> <RTRUE>)>>

<ROUTINE LH-LIVERY-COUNTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The booking is entered by destination rather than driver. One line was copied over with fresher ink." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "The doctor's pickup was moved to the river after the domestic coach should have gone down to the manor. It is no longer a second alibi." CR> <RTRUE>)>>

<ROUTINE LH-ADJOINING-FORGE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The angle guide was adjusted while the last hinge was hot." CR> <RTRUE>)
       (<VERB? PUSH>
        <TELL "A fine scarf beside the jig is wide enough to take the loose plate from the coach. A short piece of the plate was cut away so its number no longer read as issued." CR> <RTRUE>)>>

<ROUTINE LH-HORSE-TROUGH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The valve handle runs freely except at the final quarter turn." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Damp has risen from its collar under a black string. One side bears fresh dried clay matching the footboard." CR> <RTRUE>)>>

<ROUTINE LH-STABLE-PASSAGE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The lid is held by a loose strap, not a lock." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "The strap unrolls from a last-mile luggage tag. It has two destination stamps and the second was hurriedly smeared with tar." CR> <RTRUE>)>>

<ROUTINE LH-APOTHECARY-FRONT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The frame is graduated in small fractions useful for a narrow parcel, not a bottle." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "The last drawer is empty. A regular customer could take a matched sample off without changing the total apparent weight." CR> <RTRUE>)>>

<ROUTINE LH-GLAZER-S-BENCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "This little gauge measures the pointed stopper cut to order for small vials." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "It catches on a small red stain where a wide cork was trimmed again. The manor vial was not bought as a standard measuring bottle." CR> <RTRUE>)>>

<ROUTINE LH-GLASS-COUNTER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "An order number was printed before the bottle's label was trimmed." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "There are two orders. The second used the same number and was entered to a different purchaser." CR> <RTRUE>)>>

<ROUTINE LH-BOTTLE-RINSE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "One channel has a clean groove along its bottom." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-UNDER>
        <TELL "You find the last batch number pressed into warm wax just below the groove. The shipment can be traced even if a label is lifted." CR> <RTRUE>)>>

<ROUTINE LH-DOSAGE-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The sheet distinguishes look-alike labels. The printer kept one impression for the court." CR> <RTRUE>)
       (<VERB? READ>
        <COND (T <SETG LH-DUPLICATE-READ T> <TELL "The label numbered 17 was set for a harmless tonic. The peeled corner belongs to a duplicate slip printed afterward to look the same." CR>)> <RTRUE>)>>

<ROUTINE LH-COLE-S-OFFICE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The order stub has all but one of its lines ruled out. The small stamp gives the hour and weight." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,LH-COLE-S-OFFICE-PROP ,WINNER>>>
        <TELL "It comes away like damp fabric. Under the final hour is an embossed M that matches the doctor's correspondence." CR> <RFALSE>)>>

<ROUTINE LH-CORK-CELLAR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The drum can separate two widths at once. One pocket has been stopped up by a thin paper number." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "The paper unfurls at the next stop. It identifies the defective mouth that would leave a notch under the bottle's lip." CR> <RTRUE>)>>

<ROUTINE LH-SEALER-ANNEX-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The face could be compared to an embossed order stub, but there is no trace of hand oil from recent use." CR> <RTRUE>)
       (<VERB? RUB>
        <TELL "The numbers are mirror cut. The fresh ink on the stub did not come from here; someone applied the right number elsewhere with a copied stamp." CR> <RTRUE>)>>

<ROUTINE LH-BOND-CELL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Unfilled orders are crossed in green, charged samples in black. The uncancelled duplicate has no name." CR> <RTRUE>)
       (<VERB? READ>
        <COND (,LH-DRUG-PROVED <TELL "You have already matched and noted the duplicate order." CR>) (<NOT <AND ,LH-DUPLICATE-READ <IN? ,LH-COLE-S-OFFICE-PROP ,WINNER>>> <TELL "Use the printed instructions in the dosage room and compare the order stub from Cole’s office." CR>) (T <SETG LH-DRUG-PROVED T> <TELL "The order stub pins down a reweighing after closing. The balance was operated by the doctor himself, and the original counter order was left intact." CR>)> <RTRUE>)>>

<ROUTINE LH-RATES-VESTIBULE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Three properties were listed under private street addresses rather than one manor account." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "One of the charges is for a stair outside the main house. Its continuation runs under the study's inner wall." CR> <RTRUE>)>>

<ROUTINE LH-COUNTER-OFFICE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The bottom index has been neatly excised, leaving a sticky gutter under H." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-UNDER>
        <TELL "In the gutter is a house name written upside down. It is the manner in which a clerk filed unpaid property under a different ratepayer." CR> <RTRUE>)>>

<ROUTINE LH-COPY-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The frame clamps two originals accurately enough for their folds to line up." CR> <RTRUE>)
       (<VERB? PUSH>
        <TELL "It closes over a mismatch in the fold. Someone resealed a rate book with the wrong signature page inside." CR> <RTRUE>)>>

<ROUTINE LH-SEAL-PRESS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The mark can be read only from the underside of the lower leaf." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "After the leaf turns, a very late inspection year stands out in fresh lead. This impression could not have certified the older sale." CR> <RTRUE>)>>

<ROUTINE LH-SUBLEASE-CAGES-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The thin flap leaves a corner of the registered notice visible through cloudy glass." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "Consent to alter the property was denied for everyone except a mortgagee named only in a footnote." CR> <RTRUE>)>>

<ROUTINE LH-INQUEST-DESK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The backing carries indentations deep enough to read with sideways light." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-UNDER>
        <TELL "An unsigned question was copied here: could his visitor leave without opening the study door? It was never asked in the public room." CR> <RTRUE>)>>

<ROUTINE LH-COPY-LEDGER-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The tracing shows an interior wall rebuilt over a narrow servants' stair." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,LH-COPY-LEDGER-ROOM-PROP ,WINNER>>>
        <TELL "The lines for the false wall do not quite meet the original floor. At one end someone has written ACCESS RETAINED." CR> <RFALSE>)>>

<ROUTINE LH-PLANS-WELL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The cylinder holds a print that can be aligned with a survey copy." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <COND (,LH-STAIR-PROVED <TELL "The certified plan and the survey copy agree that the passage was deliberately omitted." CR>) (<NOT <IN? ,LH-COPY-LEDGER-ROOM-PROP ,WINNER>> <TELL "Bring the survey copy from the desk in the copy ledger room to compare it properly against the roller." CR>) (T <SETG LH-STAIR-PROVED T> <TELL "The measurements line up with the copy. An architect certified a second passage on the original but not on the version released to the household." CR>)> <RTRUE>)>>

<ROUTINE LH-DEBT-CLERK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The schedule links two notes of debt to the same creditor without repeating his name." CR> <RTRUE>)
       (<VERB? READ>
        <COND (,LH-DEBT-TRACED <TELL "The clerk’s schedule ties the hidden stair to the two debts." CR>) (<NOT ,LH-STAIR-PROVED> <TELL "Without a certified comparison from the plans well, this tells you who held a debt, not which route it bought." CR>) (T <SETG LH-DEBT-TRACED T> <TELL "The survey stair was part of the security. If the debt became public the doctor would lose his house as well as his licence." CR>)> <RTRUE>)>>

<ROUTINE LH-MARKET-MOUTH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The soft brass fish mark is one the wick market uses to identify a night delivery." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "The wide edge has a nick cut in it. It would register at the river as an empty bushel, no matter what the bearer carried." CR> <RTRUE>)>>

<ROUTINE LH-MARROW-STALL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The rib is strong enough to be hooked back without dropping the whole awning." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "Covered by the folded cloth is a stack of borrowed empty medicine boxes. A delivery boy could pass unnoticed with one under his arm." CR> <RTRUE>)>>

<ROUTINE LH-BAKERS-CORNER-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The bakery adds deliveries to the doctor's lane after the ordinary orders." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "The scheduled stop for tonight was cancelled after the bread had already left. A witness waited at the lane and saw no doctor arrive." CR> <RTRUE>)>>

<ROUTINE LH-CHANDLERY-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The wick is coarser than a candle intended to burn in front of anyone's window." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "The end of the cord smells of wet tar. It burned on a boat, not in the doctor's parlour." CR> <RTRUE>)>>

<ROUTINE LH-FLOWER-SHED-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The dead heads have a sharp earthy smell even before they are crushed." CR> <RTRUE>)
       (<VERB? SMELL>
        <TELL "One stem is split to tie a shipping note to it. The strong smell that witnesses attributed to the study might have been put there on purpose." CR> <RTRUE>)>>

<ROUTINE LH-SCALE-SHED-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The wedge is stopping the smaller pan from returning to zero." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-UNDER>
        <TELL "A chalk mark shows the amount of the mismatch. Someone weighed a tiny packet on the empty side without anyone seeing its weight rise." CR> <RTRUE>)>>

<ROUTINE LH-LANE-CROSS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Blue lines are deliveries made before the fog; red are jobs reassigned after dark." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "The stable and surgery were both sent one fresh delivery notice after nine. The same hand is responsible for the name on the river ticket." CR> <RTRUE>)>>

<ROUTINE LH-CRATE-WALK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The edge away from the grain has a fleck of pale green paint in it." CR> <RTRUE>)
       (<VERB? RUB>
        <TELL "Rubbed edge on, the mark shows an upper-case A. The crate last sat against the window at Ashworth Manor." CR> <RTRUE>)>>

<ROUTINE LH-FIRE-BASKET-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Someone fed only the address end to the fire. The market's count is still legible along the other end." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,LH-FIRE-BASKET-PROP ,WINNER>>>
        <TELL "The remaining digits match the marked order at the apothecary, not the ordinary bread run." CR> <RFALSE>)>>

<ROUTINE LH-LOWER-WALL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The socket is at knee height where an old outside step would fit." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-UNDER>
        <TELL "Fresh steel splinters lie under the rim; somebody used a step last night and removed it from the public side." CR> <RTRUE>)>>

<ROUTINE LH-WALLED-BEDS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The screen slides between two iron stops. One stop is freshly marked with rust powder." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "When moved, the screen hides the only lit window from the coach road. The someone in the garden could watch the house without showing against it." CR> <RTRUE>)>>

<ROUTINE LH-SEED-LOFT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The lid is marked NOT FOR KITCHEN in a neat level hand." CR> <RTRUE>)
       (<VERB? OPEN>
        <TELL "The paper under the lid notes where bittercuttings were kept, away from the household pots and reachable from the alley." CR> <RTRUE>)>>

<ROUTINE LH-FRUIT-WALL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The outer bracket has bent in only one direction." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "A strong arm pulled it toward the house. The paint on a second fork has been torn off at the height of a stepping boot." CR> <RTRUE>)>>

<ROUTINE LH-WEST-TOOL-CELL-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Tool handles all pass through holes in an oak strip under the bench." CR> <RTRUE>)
       (<VERB? PUSH>
        <TELL "The back stops short of the wall. Beneath it is a mess of wool where the housekeeper hid coveralls from a guest, not a servant." CR> <RTRUE>)>>

<ROUTINE LH-DRAIN-WALK-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A squared end still opens the inspection grille without lifting the rest of the gutter." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "The dry underside carries a heel print with an odd missing point. The same print continues toward the secret stair's outer wall." CR> <RTRUE>)>>

<ROUTINE LH-COLD-PEACH-HOUSE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The net was rolled along the lower frame to shade would-be fruit." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "It has stopped a little green wing in its track, the dried skin of a greenhouse cutting. The net is not where it used to be." CR> <RTRUE>)>>

<ROUTINE LH-KEEPER-STEPS-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The pockets hang to different lengths. One seam was stitched by someone in a hurry." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-UNDER>
        <TELL "The old gardener used the left pocket for dues. A dried strip of paper names a visitor from the doctor's address, charged to the conservatory." CR> <RTRUE>)>>

<ROUTINE LH-BOUNDARY-ALCOVE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A well-drilled cable would have hung off the curled iron without buckling the fence." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "By feel it has one hidden hook, out of sight from both the garden and the street. It holds the spare key wire in a place no passerby could find." CR> <RTRUE>)>>

<ROUTINE LH-WATCH-NICHE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "Each tick is doubled for one minute of overtime after the public bell." CR> <RTRUE>)
       (<VERB? LISTEN>
        <TELL "It is set four minutes ahead of the manor clock, to record a patrol leaving from a visibly wrong time." CR> <RTRUE>)>>

<ROUTINE LH-WATCH-KITCHEN-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The casting is warmer next to the side away from the pipe. Only one watcher would have been sitting there." CR> <RTRUE>)
       (<VERB? TOUCH FIDDLE RUB>
        <TELL "Your right palm finds a recess filled with a day's worth of burned matches. The watchman was awake, not settling in after midnight." CR> <RTRUE>)>>

<ROUTINE LH-WOMEN-S-LANDING-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The lines record who waited for news, and which public promises were passed indoors." CR> <RTRUE>)
       (<VERB? READ>
        <TELL "A late visitor asked about the library and was told the injured man was still awake. They did not ask whether the doctor was in the house." CR> <RTRUE>)>>

<ROUTINE LH-WITNESS-COURT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The shallow curve makes low objects visible to someone waiting on the other side of the gate." CR> <RTRUE>)
       (<VERB? TURN-BARE TURN SPIN>
        <TELL "When angled down, only the lower coach step appears. A woman's earlier description of a gloved hand from outside is perfectly possible." CR> <RTRUE>)>>

<ROUTINE LH-TAPE-ROOM-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The metal tray is lined with cheap wrapping tissue, printed on one side." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-UNDER>
        <TELL "The wrapping names the apothecary and the debt clerk on adjacent business slips. Somebody regularly carried messages for both." CR> <RTRUE>)>>

<ROUTINE LH-PORTICO-FLAT-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The ring can part from the rail, letting half the curtain hang freely." CR> <RTRUE>)
       (<VERB? MOVE>
        <TELL "A witness could watch the upstairs corridor without showing from below. A fresh notch on the inner sill marks where she stood on tiptoe." CR> <RTRUE>)>>

<ROUTINE LH-WORK-BENCH-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The template is made to copy a stamp backwards, away from the original flat face." CR> <RTRUE>)
       (<VERB? RUB>
        <TELL "The impression in the pasteboard spells a set of initials and the clinic address. A discarded letter seal could have been mistaken for an invitation." CR> <RTRUE>)>>

<ROUTINE LH-COMMON-TABLE-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "The statement identifies an independent witness and says where she was standing, without naming anyone she could not see." CR> <RTRUE>)
       (<AND <VERB? TAKE> <NOT <IN? ,LH-COMMON-TABLE-PROP ,WINNER>>>
        <TELL "The seam faces inward. The witness had a way to stay anonymous until someone agreed to put her name in the public file." CR> <RFALSE>)>>

<ROUTINE LH-DELIVERY-STAIR-PROP-F ()
 <COND (<VERB? EXAMINE> <TELL "A hinged rail catches statements rather than letters; it would admit proof without saying whose hand put it there." CR> <RTRUE>)
       (<VERB? OPEN>
        <COND (,LH-WITNESS-LOGGED <TELL "The signed statement is safe. You keep the contents in your notes." CR>) (<NOT <IN? ,LH-COMMON-TABLE-PROP ,WINNER>> <TELL "The file will need a signature. Bring the witness’s intact statement from the common table." CR>) (T <SETG LH-WITNESS-LOGGED T> <TELL "You slide her statement under the keeper bar. The signed line stays intact. The clerk can consult it even if she will not come to the manor." CR>)> <RTRUE>)>>

<ROUTINE LH-DISTRICT-CHOICES ()
 <COND
  (<EQUAL? ,HERE ,LH-FOG-LANDING>
   <CHOICE "lh-fog-landing.observe" "Examine the striped lantern" "examine striped lantern" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-fog-landing.act" "Turn the striped lantern" "turn striped lantern" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-fog-landing.east" "Go east to Bonded Steps" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-fog-landing.south" "Go south to Mooring Quay" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-fog-landing.north" "Go north to Ashworth Manor Gate" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-BONDED-STEPS>
   <CHOICE "lh-bonded-steps.observe" "Examine the toll box" "examine toll box" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-bonded-steps.act" "Open the toll box" "open toll box" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-bonded-steps.west" "Go west to Fog Landing" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-bonded-steps.east" "Go east to Bough Ferry" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-bonded-steps.south" "Go south to Coal Ramp" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-BOUGH-FERRY>
   <CHOICE "lh-bough-ferry.observe" "Examine the oar rack" "examine oar rack" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-bough-ferry.act" "Search the oar rack" "look under oar rack" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-bough-ferry.west" "Go west to Bonded Steps" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-bough-ferry.south" "Go south to Candle Dock" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-bough-ferry.up" "Go up to Delivery Stair" "up" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-MOORING-QUAY>
   <CHOICE "lh-mooring-quay.observe" "Examine the ferry sheet" "examine ferry sheet" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-mooring-quay.act" "Read the ferry sheet" "read ferry sheet" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-mooring-quay.east" "Go east to Coal Ramp" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-mooring-quay.north" "Go north to Fog Landing" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-mooring-quay.south" "Go south to Winch Bank" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-COAL-RAMP>
   <CHOICE "lh-coal-ramp.observe" "Examine the iron lug" "examine iron lug" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-coal-ramp.act" "Feel the iron lug" "touch iron lug" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-coal-ramp.west" "Go west to Mooring Quay" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-coal-ramp.east" "Go east to Candle Dock" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-coal-ramp.north" "Go north to Bonded Steps" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-CANDLE-DOCK>
   <CHOICE "lh-candle-dock.observe" "Examine the time case" "examine time case" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-candle-dock.act" "Open the time case" "open time case" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-candle-dock.west" "Go west to Coal Ramp" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-candle-dock.north" "Go north to Bough Ferry" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-candle-dock.south" "Go south to Strand Office" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-WINCH-BANK>
   <CHOICE "lh-winch-bank.observe" "Examine the tow drum" "examine tow drum" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-winch-bank.act" "Turn the tow drum" "turn tow drum" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-winch-bank.east" "Go east to Ticket Bench" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-winch-bank.north" "Go north to Mooring Quay" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-TICKET-BENCH>
   <COND (<IN? ,LH-TICKET-BENCH-PROP ,HERE>
   <CHOICE "lh-ticket-bench.observe" "Examine the ferry ticket" "examine ferry ticket" ,CHOICE-INVESTIGATE 72>
          )>
   <COND (<IN? ,LH-TICKET-BENCH-PROP ,HERE>
   <CHOICE "lh-ticket-bench.act" "Take the ferry ticket" "take ferry ticket" ,CHOICE-PROGRESS 85>
          )>
   <CHOICE "lh-ticket-bench.west" "Go west to Winch Bank" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-ticket-bench.east" "Go east to Strand Office" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-STRAND-OFFICE>
   <CHOICE "lh-strand-office.observe" "Examine the receipt binder" "examine receipt binder" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-strand-office.act" "Read the receipt binder" "read receipt binder" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-strand-office.west" "Go west to Ticket Bench" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-strand-office.north" "Go north to Candle Dock" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-strand-office.down" "Go down to Coach Mouth" "down" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-COACH-MOUTH>
   <CHOICE "lh-coach-mouth.observe" "Examine the turning stone" "examine turning stone" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-coach-mouth.act" "Feel the turning stone" "touch turning stone" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-coach-mouth.east" "Go east to Night Coach Yard" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-coach-mouth.south" "Go south to Mews Blind" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-coach-mouth.up" "Go up to Strand Office" "up" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-NIGHT-COACH-YARD>
   <CHOICE "lh-night-coach-yard.observe" "Examine the tarred footboard" "examine tarred footboard" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-night-coach-yard.act" "Search the tarred footboard" "look under tarred footboard" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-night-coach-yard.west" "Go west to Coach Mouth" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-night-coach-yard.east" "Go east to Wheel Loft" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-night-coach-yard.up" "Go up to Marrow Stall" "up" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-WHEEL-LOFT>
   <CHOICE "lh-wheel-loft.observe" "Examine the wheel shoe" "examine wheel shoe" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-wheel-loft.act" "Pull the wheel shoe" "pull wheel shoe" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-wheel-loft.west" "Go west to Night Coach Yard" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-wheel-loft.south" "Go south to Livery Counter" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-MEWS-BLIND>
   <CHOICE "lh-mews-blind.observe" "Examine the slatted blind" "examine slatted blind" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-mews-blind.act" "Open the slatted blind" "open slatted blind" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-mews-blind.east" "Go east to Tack Slip" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-mews-blind.north" "Go north to Coach Mouth" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-mews-blind.south" "Go south to Adjoining Forge" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-TACK-SLIP>
   <CHOICE "lh-tack-slip.observe" "Examine the cropped bridle" "examine cropped bridle" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-tack-slip.act" "Feel the cropped bridle" "touch cropped bridle" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-tack-slip.west" "Go west to Mews Blind" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-tack-slip.east" "Go east to Livery Counter" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-tack-slip.south" "Go south to Horse Trough" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-LIVERY-COUNTER>
   <CHOICE "lh-livery-counter.observe" "Examine the night docket" "examine night docket" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-livery-counter.act" "Read the night docket" "read night docket" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-livery-counter.west" "Go west to Tack Slip" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-livery-counter.north" "Go north to Wheel Loft" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-livery-counter.south" "Go south to Stable Passage" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-ADJOINING-FORGE>
   <CHOICE "lh-adjoining-forge.observe" "Examine the hinge jig" "examine hinge jig" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-adjoining-forge.act" "Push the hinge jig" "push hinge jig" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-adjoining-forge.east" "Go east to Horse Trough" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-adjoining-forge.north" "Go north to Mews Blind" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-HORSE-TROUGH>
   <CHOICE "lh-horse-trough.observe" "Examine the trough handle" "examine trough handle" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-horse-trough.act" "Pull the trough handle" "pull trough handle" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-horse-trough.west" "Go west to Adjoining Forge" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-horse-trough.east" "Go east to Stable Passage" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-horse-trough.north" "Go north to Tack Slip" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-STABLE-PASSAGE>
   <CHOICE "lh-stable-passage.observe" "Examine the strap chest" "examine strap chest" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-stable-passage.act" "Open the strap chest" "open strap chest" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-stable-passage.west" "Go west to Horse Trough" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-stable-passage.north" "Go north to Livery Counter" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-stable-passage.south" "Go south to Apothecary Front" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-APOTHECARY-FRONT>
   <CHOICE "lh-apothecary-front.observe" "Examine the ounce weights" "examine ounce weights" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-apothecary-front.act" "Feel the ounce weights" "touch ounce weights" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-apothecary-front.east" "Go east to Glazer's Bench" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-apothecary-front.south" "Go south to Bottle Rinse" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-apothecary-front.north" "Go north to Stable Passage" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-GLAZER-S-BENCH>
   <CHOICE "lh-glazer-s-bench.observe" "Examine the cork gauge" "examine cork gauge" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-glazer-s-bench.act" "Turn the cork gauge" "turn cork gauge" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-glazer-s-bench.west" "Go west to Apothecary Front" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-glazer-s-bench.east" "Go east to Glass Counter" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-GLASS-COUNTER>
   <CHOICE "lh-glass-counter.observe" "Examine the label stock" "examine label stock" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-glass-counter.act" "Read the label stock" "read label stock" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-glass-counter.west" "Go west to Glazer's Bench" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-glass-counter.south" "Go south to Cole's Office" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-BOTTLE-RINSE>
   <CHOICE "lh-bottle-rinse.observe" "Examine the copper trough" "examine copper trough" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-bottle-rinse.act" "Search the copper trough" "look under copper trough" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-bottle-rinse.east" "Go east to Dosage Room" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-bottle-rinse.north" "Go north to Apothecary Front" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-bottle-rinse.south" "Go south to Cork Cellar" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-DOSAGE-ROOM>
   <CHOICE "lh-dosage-room.observe" "Examine the fact sheet" "examine fact sheet" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-dosage-room.act" "Read the fact sheet" "read fact sheet" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-dosage-room.west" "Go west to Bottle Rinse" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-dosage-room.east" "Go east to Cole's Office" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-COLE-S-OFFICE>
   <COND (<IN? ,LH-COLE-S-OFFICE-PROP ,HERE>
   <CHOICE "lh-cole-s-office.observe" "Examine the order stub" "examine order stub" ,CHOICE-INVESTIGATE 72>
          )>
   <COND (<IN? ,LH-COLE-S-OFFICE-PROP ,HERE>
   <CHOICE "lh-cole-s-office.act" "Take the order stub" "take order stub" ,CHOICE-PROGRESS 85>
          )>
   <CHOICE "lh-cole-s-office.west" "Go west to Dosage Room" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-cole-s-office.north" "Go north to Glass Counter" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-cole-s-office.south" "Go south to Bond Cell" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-CORK-CELLAR>
   <CHOICE "lh-cork-cellar.observe" "Examine the sorter drum" "examine sorter drum" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-cork-cellar.act" "Turn the sorter drum" "turn sorter drum" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-cork-cellar.east" "Go east to Sealer Annex" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-cork-cellar.north" "Go north to Bottle Rinse" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-SEALER-ANNEX>
   <CHOICE "lh-sealer-annex.observe" "Examine the seal mould" "examine seal mould" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-sealer-annex.act" "Rub the seal mould" "rub seal mould" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-sealer-annex.west" "Go west to Cork Cellar" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-sealer-annex.east" "Go east to Bond Cell" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-BOND-CELL>
   <CHOICE "lh-bond-cell.observe" "Examine the chemist ledger" "examine chemist ledger" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-bond-cell.act" "Read the chemist ledger" "read chemist ledger" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-bond-cell.west" "Go west to Sealer Annex" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-bond-cell.north" "Go north to Cole's Office" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-bond-cell.up" "Go up to Rates Vestibule" "up" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-RATES-VESTIBULE>
   <CHOICE "lh-rates-vestibule.observe" "Examine the district plate" "examine district plate" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-rates-vestibule.act" "Read the district plate" "read district plate" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-rates-vestibule.east" "Go east to Counter Office" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-rates-vestibule.south" "Go south to Seal Press" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-rates-vestibule.down" "Go down to Bond Cell" "down" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-COUNTER-OFFICE>
   <CHOICE "lh-counter-office.observe" "Examine the file index" "examine file index" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-counter-office.act" "Search the file index" "look under file index" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-counter-office.west" "Go west to Rates Vestibule" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-counter-office.east" "Go east to Copy Room" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-COPY-ROOM>
   <CHOICE "lh-copy-room.observe" "Examine the copy frame" "examine copy frame" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-copy-room.act" "Push the copy frame" "push copy frame" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-copy-room.west" "Go west to Counter Office" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-copy-room.south" "Go south to Inquest Desk" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-SEAL-PRESS>
   <CHOICE "lh-seal-press.observe" "Examine the tile matrix" "examine tile matrix" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-seal-press.act" "Turn the tile matrix" "turn tile matrix" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-seal-press.east" "Go east to Sublease Cages" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-seal-press.north" "Go north to Rates Vestibule" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-seal-press.south" "Go south to Copy Ledger Room" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-SUBLEASE-CAGES>
   <CHOICE "lh-sublease-cages.observe" "Examine the register window" "examine register window" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-sublease-cages.act" "Open the register window" "open register window" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-sublease-cages.west" "Go west to Seal Press" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-sublease-cages.east" "Go east to Inquest Desk" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-INQUEST-DESK>
   <CHOICE "lh-inquest-desk.observe" "Examine the witness blotter" "examine witness blotter" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-inquest-desk.act" "Search the witness blotter" "look under witness blotter" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-inquest-desk.west" "Go west to Sublease Cages" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-inquest-desk.north" "Go north to Copy Room" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-inquest-desk.south" "Go south to Debt Clerk" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-COPY-LEDGER-ROOM>
   <COND (<IN? ,LH-COPY-LEDGER-ROOM-PROP ,HERE>
   <CHOICE "lh-copy-ledger-room.observe" "Examine the survey copy" "examine survey copy" ,CHOICE-INVESTIGATE 72>
          )>
   <COND (<IN? ,LH-COPY-LEDGER-ROOM-PROP ,HERE>
   <CHOICE "lh-copy-ledger-room.act" "Take the survey copy" "take survey copy" ,CHOICE-PROGRESS 85>
          )>
   <CHOICE "lh-copy-ledger-room.east" "Go east to Plans Well" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-copy-ledger-room.north" "Go north to Seal Press" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-PLANS-WELL>
   <CHOICE "lh-plans-well.observe" "Examine the plan cylinder" "examine plan cylinder" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-plans-well.act" "Turn the plan cylinder" "turn plan cylinder" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-plans-well.west" "Go west to Copy Ledger Room" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-plans-well.east" "Go east to Debt Clerk" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-DEBT-CLERK>
   <CHOICE "lh-debt-clerk.observe" "Examine the debt schedule" "examine debt schedule" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-debt-clerk.act" "Read the debt schedule" "read debt schedule" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-debt-clerk.west" "Go west to Plans Well" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-debt-clerk.north" "Go north to Inquest Desk" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-debt-clerk.south" "Go south to Market Mouth" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-MARKET-MOUTH>
   <CHOICE "lh-market-mouth.observe" "Examine the fish token" "examine fish token" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-market-mouth.act" "Feel the fish token" "touch fish token" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-market-mouth.east" "Go east to Marrow Stall" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-market-mouth.south" "Go south to Chandlery" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-market-mouth.north" "Go north to Debt Clerk" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-MARROW-STALL>
   <CHOICE "lh-marrow-stall.observe" "Examine the awning rib" "examine awning rib" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-marrow-stall.act" "Pull the awning rib" "pull awning rib" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-marrow-stall.west" "Go west to Market Mouth" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-marrow-stall.east" "Go east to Bakers' Corner" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-marrow-stall.south" "Go south to Flower Shed" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-marrow-stall.down" "Go down to Night Coach Yard" "down" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-BAKERS-CORNER>
   <CHOICE "lh-bakers-corner.observe" "Examine the slate order" "examine slate order" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-bakers-corner.act" "Read the slate order" "read slate order" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-bakers-corner.west" "Go west to Marrow Stall" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-bakers-corner.south" "Go south to Scale Shed" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-CHANDLERY>
   <CHOICE "lh-chandlery.observe" "Examine the wick frame" "examine wick frame" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-chandlery.act" "Feel the wick frame" "touch wick frame" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-chandlery.east" "Go east to Flower Shed" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-chandlery.north" "Go north to Market Mouth" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-chandlery.south" "Go south to Lane Cross" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-FLOWER-SHED>
   <CHOICE "lh-flower-shed.observe" "Examine the dry posy" "examine dry posy" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-flower-shed.act" "Smell the dry posy" "smell dry posy" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-flower-shed.west" "Go west to Chandlery" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-flower-shed.east" "Go east to Scale Shed" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-flower-shed.north" "Go north to Marrow Stall" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-SCALE-SHED>
   <CHOICE "lh-scale-shed.observe" "Examine the birch shim" "examine birch shim" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-scale-shed.act" "Search the birch shim" "look under birch shim" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-scale-shed.west" "Go west to Flower Shed" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-scale-shed.north" "Go north to Bakers' Corner" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-scale-shed.south" "Go south to Fire Basket" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-LANE-CROSS>
   <CHOICE "lh-lane-cross.observe" "Examine the messenger board" "examine messenger board" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-lane-cross.act" "Read the messenger board" "read messenger board" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-lane-cross.east" "Go east to Crate Walk" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-lane-cross.north" "Go north to Chandlery" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-CRATE-WALK>
   <CHOICE "lh-crate-walk.observe" "Examine the crate ring" "examine crate ring" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-crate-walk.act" "Rub the crate ring" "rub crate ring" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-crate-walk.west" "Go west to Lane Cross" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-crate-walk.east" "Go east to Fire Basket" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-FIRE-BASKET>
   <COND (<IN? ,LH-FIRE-BASKET-PROP ,HERE>
   <CHOICE "lh-fire-basket.observe" "Examine the delivery label" "examine delivery label" ,CHOICE-INVESTIGATE 72>
          )>
   <COND (<IN? ,LH-FIRE-BASKET-PROP ,HERE>
   <CHOICE "lh-fire-basket.act" "Take the delivery label" "take delivery label" ,CHOICE-PROGRESS 85>
          )>
   <CHOICE "lh-fire-basket.west" "Go west to Crate Walk" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-fire-basket.north" "Go north to Scale Shed" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-fire-basket.down" "Go down to Boundary Alcove" "down" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-LOWER-WALL>
   <CHOICE "lh-lower-wall.observe" "Examine the wall socket" "examine wall socket" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-lower-wall.act" "Search the wall socket" "look under wall socket" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-lower-wall.east" "Go east to Walled Beds" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-lower-wall.south" "Go south to Fruit Wall" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-lower-wall.up" "Go up to Garden" "up" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-WALLED-BEDS>
   <CHOICE "lh-walled-beds.observe" "Examine the holly screen" "examine holly screen" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-walled-beds.act" "Move the holly screen" "move holly screen" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-walled-beds.west" "Go west to Lower Wall" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-walled-beds.east" "Go east to Seed Loft" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-SEED-LOFT>
   <CHOICE "lh-seed-loft.observe" "Examine the seed tin" "examine seed tin" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-seed-loft.act" "Open the seed tin" "open seed tin" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-seed-loft.west" "Go west to Walled Beds" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-seed-loft.south" "Go south to Drain Walk" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-FRUIT-WALL>
   <CHOICE "lh-fruit-wall.observe" "Examine the fruit bracket" "examine fruit bracket" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-fruit-wall.act" "Feel the fruit bracket" "touch fruit bracket" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-fruit-wall.east" "Go east to West Tool Cell" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-fruit-wall.north" "Go north to Lower Wall" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-fruit-wall.south" "Go south to Cold Peach House" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-WEST-TOOL-CELL>
   <CHOICE "lh-west-tool-cell.observe" "Examine the tool stand" "examine tool stand" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-west-tool-cell.act" "Push the tool stand" "push tool stand" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-west-tool-cell.west" "Go west to Fruit Wall" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-west-tool-cell.east" "Go east to Drain Walk" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-west-tool-cell.south" "Go south to Keeper Steps" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-DRAIN-WALK>
   <CHOICE "lh-drain-walk.observe" "Examine the grille bolt" "examine grille bolt" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-drain-walk.act" "Turn the grille bolt" "turn grille bolt" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-drain-walk.west" "Go west to West Tool Cell" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-drain-walk.north" "Go north to Seed Loft" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-drain-walk.south" "Go south to Boundary Alcove" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-COLD-PEACH-HOUSE>
   <CHOICE "lh-cold-peach-house.observe" "Examine the peach net" "examine peach net" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-cold-peach-house.act" "Pull the peach net" "pull peach net" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-cold-peach-house.east" "Go east to Keeper Steps" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-cold-peach-house.north" "Go north to Fruit Wall" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-KEEPER-STEPS>
   <CHOICE "lh-keeper-steps.observe" "Examine the dry smock" "examine dry smock" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-keeper-steps.act" "Search the dry smock" "look under dry smock" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-keeper-steps.west" "Go west to Cold Peach House" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-keeper-steps.east" "Go east to Boundary Alcove" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-keeper-steps.north" "Go north to West Tool Cell" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-keeper-steps.se" "Go southeast to Witness Court" "se" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-BOUNDARY-ALCOVE>
   <CHOICE "lh-boundary-alcove.observe" "Examine the iron braid" "examine iron braid" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-boundary-alcove.act" "Feel the iron braid" "touch iron braid" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-boundary-alcove.west" "Go west to Keeper Steps" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-boundary-alcove.north" "Go north to Drain Walk" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-boundary-alcove.up" "Go up to Fire Basket" "up" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-WATCH-NICHE>
   <CHOICE "lh-watch-niche.observe" "Examine the watch clock" "examine watch clock" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-watch-niche.act" "Listen to the watch clock" "listen to watch clock" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-watch-niche.east" "Go east to Watch Kitchen" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-watch-niche.south" "Go south to Witness Court" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-WATCH-KITCHEN>
   <CHOICE "lh-watch-kitchen.observe" "Examine the warm stove" "examine warm stove" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-watch-kitchen.act" "Feel the warm stove" "touch warm stove" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-watch-kitchen.west" "Go west to Watch Niche" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-watch-kitchen.east" "Go east to Women's Landing" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-WOMEN-S-LANDING>
   <CHOICE "lh-women-s-landing.observe" "Examine the landing log" "examine landing log" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-women-s-landing.act" "Read the landing log" "read landing log" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-women-s-landing.west" "Go west to Watch Kitchen" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-women-s-landing.south" "Go south to Portico Flat" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-women-s-landing.down" "Go down to Pantry" "down" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-WITNESS-COURT>
   <CHOICE "lh-witness-court.observe" "Examine the street reflector" "examine street reflector" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-witness-court.act" "Turn the street reflector" "turn street reflector" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-witness-court.east" "Go east to Tape Room" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-witness-court.north" "Go north to Watch Niche" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-witness-court.south" "Go south to Work Bench" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-witness-court.nw" "Go northwest to Keeper Steps" "nw" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-TAPE-ROOM>
   <CHOICE "lh-tape-room.observe" "Examine the pin tray" "examine pin tray" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-tape-room.act" "Search the pin tray" "look under pin tray" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-tape-room.west" "Go west to Witness Court" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-tape-room.east" "Go east to Portico Flat" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-PORTICO-FLAT>
   <CHOICE "lh-portico-flat.observe" "Examine the curtain ring" "examine curtain ring" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-portico-flat.act" "Pull the curtain ring" "pull curtain ring" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-portico-flat.west" "Go west to Tape Room" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-portico-flat.north" "Go north to Women's Landing" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-portico-flat.south" "Go south to Delivery Stair" "south" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-WORK-BENCH>
   <CHOICE "lh-work-bench.observe" "Examine the rubbing template" "examine rubbing template" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-work-bench.act" "Rub the rubbing template" "rub rubbing template" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-work-bench.east" "Go east to Common Table" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-work-bench.north" "Go north to Witness Court" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-COMMON-TABLE>
   <COND (<IN? ,LH-COMMON-TABLE-PROP ,HERE>
   <CHOICE "lh-common-table.observe" "Examine the sealed statement" "examine sealed statement" ,CHOICE-INVESTIGATE 72>
          )>
   <COND (<IN? ,LH-COMMON-TABLE-PROP ,HERE>
   <CHOICE "lh-common-table.act" "Take the sealed statement" "take sealed statement" ,CHOICE-PROGRESS 85>
          )>
   <CHOICE "lh-common-table.west" "Go west to Work Bench" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-common-table.east" "Go east to Delivery Stair" "east" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)
  (<EQUAL? ,HERE ,LH-DELIVERY-STAIR>
   <CHOICE "lh-delivery-stair.observe" "Examine the witness box" "examine witness box" ,CHOICE-INVESTIGATE 72>
   <CHOICE "lh-delivery-stair.act" "Open the witness box" "open witness box" ,CHOICE-PROGRESS 85>
   <CHOICE "lh-delivery-stair.west" "Go west to Common Table" "west" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-delivery-stair.north" "Go north to Portico Flat" "north" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move">
   <CHOICE "lh-delivery-stair.down" "Go down to Bough Ferry" "down" ,CHOICE-RETURN 68>
   <CHOICE-DETAILS "group" "move"> <RTRUE>)>>
