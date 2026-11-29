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
