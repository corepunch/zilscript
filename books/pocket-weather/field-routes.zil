;"Adventure-specific optional routes. None gates the main forecast."
<GLOBAL PW-COPPER-DISH-DONE <>>
<GLOBAL PW-DOUBLE-POINTER-DONE <>>
<GLOBAL PW-ROOF-SPYGLASS-DONE <>>
<GLOBAL PW-GREEN-STAMP-DONE <>>

<ROUTINE PW-TIN-PENNANT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-TIN-PENNANT> <TELL "The pennant shows a windy-side arrow and a still-side dot. It ought to show both, not point forever." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-TIN-PENNANT>
        <TELL "The dot comes out of the knot first. For a moment it points straight at you." CR> <RTRUE>)>>

<ROUTINE PW-ROOF-SPYGLASS-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-ROOF-SPYGLASS> <TELL "Through the glass you can see a child cover both ears when the drummer practices. The needlehouse lets you send a warning the drummer can see." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-ROOF-SPYGLASS>
        <COND (<NOT ,PW-DOUBLE-POINTER-DONE> <TELL "Set the needlehouse's double pointer toward the roofs after listening to the echo dish. Then the spyglass can tell you who the signal reaches." CR> <RTRUE>)>
        <COND (,PW-ROOF-SPYGLASS-DONE <TELL "It is already set. ">) (T <SETG PW-ROOF-SPYGLASS-DONE T>)>
        <TELL "You turn the glass down until the drummer is out of it and the child is still there." CR> <RTRUE>)>>

<ROUTINE PW-WICKER-POUCH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WICKER-POUCH> <TELL "One tag says HOME on both sides. These deliveries bring their own answers back." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-INSIDE LOOK-UNDER> <THIS-IS-IT ,PW-WICKER-POUCH>
        <TELL "The tiny appeal inside is written in seed prints: less noise at noon, please." CR> <RTRUE>)>>

<ROUTINE PW-COPPER-DISH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-COPPER-DISH> <TELL "Aster fitted the dish so signals could be heard across the roofs. The brass label asks for one quiet signal, not a louder one." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,PW-COPPER-DISH>
        <COND (,PW-COPPER-DISH-DONE <TELL "It is already set. ">) (T <SETG PW-COPPER-DISH-DONE T>)>
        <TELL "The dish throws back one knock, then two. The second pair is someone answering, not your echo." CR> <RTRUE>)>>

<ROUTINE PW-DOUBLE-POINTER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-DOUBLE-POINTER> <TELL "One arm marks wind; the other faces the people who must see STOP. The echo dish tells you whether the second line reaches them." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-DOUBLE-POINTER>
        <COND (<NOT ,PW-COPPER-DISH-DONE> <TELL "You need the roof acoustics first. Listen to the copper dish on the echo cornice if you cannot tell which way the stop arm should point." CR> <RTRUE>)>
        <COND (,PW-DOUBLE-POINTER-DONE <TELL "It is already set. ">) (T <SETG PW-DOUBLE-POINTER-DONE T>)>
        <TELL "You set the STOP arm to cross the rooftops instead of the sky." CR> <RTRUE>)>>

<ROUTINE PW-WOODEN-WEDGE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WOODEN-WEDGE> <TELL "The wedge is cut with the grain so the roof can swell in rain without breaking the glass." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-WOODEN-WEDGE>
        <TELL "You seat the wedge a finger deeper. The pane can shiver without clattering now." CR> <RTRUE>)>>

<ROUTINE PW-ORANGE-BRIDLE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-ORANGE-BRIDLE> <TELL "The crew ties one wide loop that anyone in mittens can find. They do not tie a knot that only one person knows." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-ORANGE-BRIDLE>
        <TELL "You pull the release end. The loose loop slides clear without a struggle." CR> <RTRUE>)>>

<ROUTINE PW-GREEN-STAMP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-GREEN-STAMP> <TELL "This is the roof crew's copy of the stop signal. The needlehouse pointer and the witness in the spyglass need to agree before you stamp it." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-GREEN-STAMP>
        <COND (<NOT ,PW-ROOF-SPYGLASS-DONE> <TELL "Find out who needs the stop, where to point it, and whether the signal can be heard first." CR> <RTRUE>)>
        <COND (,PW-GREEN-STAMP-DONE <TELL "It is already set. ">) (T <SETG PW-GREEN-STAMP-DONE T>)>
        <TELL "A bright green stop square appears on the paper. Aster studies it upside down, then carries the copy to the square." CR> <RTRUE>)>>

<ROUTINE PW-LEAD-SILL-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-LEAD-SILL> <TELL "The sunny end is smooth from small hands; the shady end carries the ridges that make a secure grip." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-LEAD-SILL>
        <TELL "You sweep grit from the ridge. The next person across won't have to feel for it in the fog." CR> <RTRUE>)>>

<ROUTINE PW-BLACK-LINK-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-BLACK-LINK> <TELL "The heavy link keeps most of the vibration at this end instead of sending it into the desks below." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-BLACK-LINK>
        <TELL "You cup the link. For one beat, the pencil upstairs doesn't roll." CR> <RTRUE>)>>

<ROUTINE PW-REED-MAT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-REED-MAT> <TELL "The roof crew walks on reed instead of tin here. The swallow nest underneath has an undisturbed feather lining." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-REED-MAT>
        <TELL "Dust slides out in a narrow fan. You lay the mat back without hitting the rail." CR> <RTRUE>)>>

<ROUTINE PW-FELT-STOP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-FELT-STOP> <TELL "It fits between the flap and the frame. A good stop is something soft in exactly the right place." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-FELT-STOP>
        <TELL "The flap closes as quietly as a big book set down flat." CR> <RTRUE>)>>
<GLOBAL PW-WHITE-DIPSTICK-DONE <>>
<GLOBAL PW-CARVED-DIVIDER-DONE <>>
<GLOBAL PW-COPPER-DIVERTER-DONE <>>
<GLOBAL PW-TIN-NOTICE-DONE <>>

<GLOBAL PW-SAUCER-TILTED <>>
<GLOBAL PW-TEST-WATER-ON-WAY <>>
<GLOBAL PW-SAUCER-WATER <>>
<GLOBAL PW-WET-BRICK <>>
<GLOBAL PW-BRIDGE-WEDGED <>>

;"The low branch makes a loop. The bead moves even if nobody follows it;
  print only where its landing can actually be heard or seen."
<ROUTINE I-PW-TEST-WATER ()
 <DISABLE <INT I-PW-TEST-WATER>>
 <SETG PW-TEST-WATER-ON-WAY <>>
 <COND (,PW-SAUCER-TILTED
        <SETG PW-SAUCER-WATER T>
        <SETG PW-WET-BRICK <>>
        <COND (<EQUAL? ,HERE ,PW-SILL-OF-TWELVE-SAUCERS>
               <TELL CR "Plink! A bead of water drops into " THE ,PW-CRACKED-SAUCER " and stays there, round as a glass button" ,PERIOD>
               <RTRUE>)>)
       (T
        <SETG PW-WET-BRICK T>
        <COND (<EQUAL? ,HERE ,PW-SILL-OF-TWELVE-SAUCERS>
               <TELL CR "Plink, splat! A bead strikes the saucer, slips out through the crack and darkens the brick." CR>
               <RTRUE>)>)>
 <COND (<EQUAL? ,HERE ,PW-BURROW-LOOKOUT>
        <TELL CR "The whistling stops below ground. “Did you hear it go past?” asks a very small voice." CR>
        <RTRUE>)>
 <RFALSE>>

<ROUTINE PW-CRACKED-SAUCER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-CRACKED-SAUCER>
        <TELL "Children used the rings to compare how much landed at different levels. Water cannot tell whether a mark is official. The lower channel ends directly above the saucer.">
        <COND (,PW-SAUCER-TILTED <TELL " The crack faces uphill, above the bottom of the bowl.">)
              (T <TELL " The crack faces downhill; even a single drop would run out.">)>
        <CRLF> <RTRUE>)
       (<VERB? LOOK-INSIDE SEARCH>
        <COND (,PW-SAUCER-WATER
               <TELL "One drop rolls around the white bowl. A moth with a ruff like a wool scarf has unrolled its tongue to drink." CR>)
              (,PW-WET-BRICK
               <TELL "The saucer is empty, but there is a dark streak from the crack to the brick below." CR>)
              (T <TELL "Only dust in the bottom. The crack reaches all the way to the rim." CR>)>
        <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-CRACKED-SAUCER>
        <COND (,PW-SAUCER-TILTED <TELL "The crack already faces uphill. You leave it there." CR>)
              (T <SETG PW-SAUCER-TILTED T>
                 <TELL "You turn the crack uphill. This time the saucer holds enough for one thirsty moth." CR>)>
        <RTRUE>)
       (<VERB? PUSH>
        <COND (,PW-SAUCER-TILTED
               <SETG PW-SAUCER-TILTED <>>
               <COND (,PW-SAUCER-WATER <SETG PW-SAUCER-WATER <>> <SETG PW-WET-BRICK T>
                      <TELL "You press on the cracked edge. The test drop runs out onto a patch of moss. No one will go thirsty." CR>)
                     (T <TELL "The saucer rocks back. Its cracked edge is downhill again." CR>)>)
              (T <TELL "You press the cracked edge against the brick. It can go no lower; turn the saucer to lift the crack." CR>)>
        <RTRUE>)>>

<ROUTINE PW-KNOTTED-GRIP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-KNOTTED-GRIP> <TELL "A single knot means deep water. There are three knots on the bottom step; a fast rain once made the stairs a little waterfall." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-KNOTTED-GRIP>
        <TELL "The grip still carries the weight of a hand. You move its loose end out of the sand." CR> <RTRUE>)>>

<ROUTINE PW-WHITE-DIPSTICK-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WHITE-DIPSTICK> <TELL "The low notch marks slow watering for roots. The high one is where burrow mouths flood." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,PW-WHITE-DIPSTICK>
        <COND (,PW-WHITE-DIPSTICK-DONE <TELL "It is already set. ">) (T <SETG PW-WHITE-DIPSTICK-DONE T>)>
        <TELL "You rub off just enough dirt to read both names. The high notch actually says MICE, not MAX." CR> <RTRUE>)>>

<ROUTINE PW-WOODEN-FLOAT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WOODEN-FLOAT> <TELL "The float slips easily toward the lower garden and sticks on the narrow way back. The land is lower down there, not the other way around." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-WOODEN-FLOAT>
        <TELL "You send it to the end of its tether. The lower branch takes it gently around the curve." CR> <RTRUE>)>>

<ROUTINE PW-COPPER-DIVERTER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-COPPER-DIVERTER> <TELL "Set low when the dipstick says roots and the sand table says a safe direction. A high setting floods the lookout at the far bend." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-COPPER-DIVERTER>
        <COND (<NOT ,PW-CARVED-DIVIDER-DONE> <TELL "Read the dipstick at Root Measure and test the route at the flood table first. Don't guess over somebody's front door." CR> <RTRUE>)>
        <COND (,PW-TEST-WATER-ON-WAY
               <TELL "It is already set at the low notch. You can see the test bead heading east, under the footbridge. It needs a little time." CR>)
              (,PW-SAUCER-WATER
               <TELL "The diverter is already low. One bead is enough; sending another would spill the saucer." CR>)
              (T <SETG PW-COPPER-DIVERTER-DONE T>
                 <SETG PW-TEST-WATER-ON-WAY T>
                 <ENABLE <QUEUE I-PW-TEST-WATER 4>>
                 <TELL "The diverter settles at the low notch. Only a bead of test water reaches each branch. The larger bead slips east under the footbridge, on its way to the saucers." CR>)>
        <RTRUE>)>>

<ROUTINE PW-SHARD-FOOTBRIDGE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-SHARD-FOOTBRIDGE> <TELL "A painted toe on the tile marks the way for an animal small enough to disappear under a raindrop." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-SHARD-FOOTBRIDGE>
        <COND (,PW-BRIDGE-WEDGED <TELL "The folded leaf still holds the tile level. You give it one last pat." CR>)
              (T <SETG PW-BRIDGE-WEDGED T>
                 <TELL "The tile shifts downward at the near edge. You slide a dry leaf under it and it holds." CR>)>
        <RTRUE>)
       (<VERB? CROSS>
        <COND (<NOT ,PW-BRIDGE-WEDGED>
               <TELL "The near edge tips as soon as you put a toe on it. You take your foot off before the tile can squash anything." CR>)
              (T <TELL "You walk across " THE ,PW-SHARD-FOOTBRIDGE ". A little slug goes under it in the other direction. Neither of you has to stop.">
                 <COND (,PW-TEST-WATER-ON-WAY <TELL " Behind the slug, the test drop shines in the runnel.">)>
                 <TELL " The trail to the lookout goes south." CR>)>
        <RTRUE>)>>

<ROUTINE PW-REED-SNORKEL-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-REED-SNORKEL> <TELL "A fact in tiny letters near the top: two grown mice and a nursery live below this line." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,PW-REED-SNORKEL>
        <COND (,PW-SAUCER-WATER
               <TELL "“One plink! No splash,” says a little voice under the reed. “That one went past the front door. Can I whistle now?”" CR>)
              (T <TELL "Someone below is teaching someone smaller to whistle. They keep coming in on one another's notes." CR>
                 <COND (,PW-TEST-WATER-ON-WAY <TELL "“Wait,” says the teacher. “Let's listen to where that drop lands.”" CR>)>)>
        <RTRUE>)>>

<ROUTINE PW-UNGLAZED-CUP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-UNGLAZED-CUP> <TELL "Damp clay smells like earth just before rain. An unglazed cup leaks slowly instead of spilling all at once." CR> <RTRUE>)
       (<VERB? SMELL> <THIS-IS-IT ,PW-UNGLAZED-CUP>
        <TELL "You find the oldest smell at the inside rim: wet earth and something like a ripe pear." CR> <RTRUE>)>>

<ROUTINE PW-SPIDER-LADDER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-SPIDER-LADDER> <TELL "Each of the lower strings goes tight and slack like a different note when a little water passes." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,PW-SPIDER-LADDER>
        <TELL "You hear two thin notes together when a beetle climbs onto the upper strings." CR> <RTRUE>)>>

<ROUTINE PW-CARVED-DIVIDER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-CARVED-DIVIDER> <TELL "The last cloud's drop went over the low bend in the foreground. The nursery should have been marked there." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-CARVED-DIVIDER>
        <COND (<NOT ,PW-WHITE-DIPSTICK-DONE> <TELL "Pause here first. Read the clues on the other side of the district before trying this again." CR> <RTRUE>)>
        <COND (,PW-CARVED-DIVIDER-DONE <TELL "It is already set. ">) (T <SETG PW-CARVED-DIVIDER-DONE T>)>
        <TELL "One marble follows the left channel and stops short of a row of seed husks. That is the safe route." CR> <RTRUE>)>>

<ROUTINE PW-TIN-NOTICE-F ()
 <COND (<VERB? EXAMINE READ> <THIS-IS-IT ,PW-TIN-NOTICE> <TELL "The old signal points above burrow level. At the fork, turn the copper diverter to send the water low. Then come back and raise the tin notice so the crews open only the lower route." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,PW-TIN-NOTICE>
        <COND (<NOT ,PW-COPPER-DIVERTER-DONE> <TELL "Set the low route at the fork first. A safe sign cannot make an unsafe stream safe." CR> <RTRUE>)>
        <COND (,PW-TIN-NOTICE-DONE <TELL "It is already set. The tin notice still points to the low route." CR> <RTRUE>)>
        <SETG PW-TIN-NOTICE-DONE T>
        <TELL "The notice rolls upright. At the lower bend a mouse waves with both paws, then ducks back in." CR> <RTRUE>)>>

<ROUTINE PW-TINY-RESERVOIR-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-TINY-RESERVOIR> <TELL "The reservoir's broken clock collects moisture one drop late. The extra time lets insects crawl out before the next drop." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,PW-TINY-RESERVOIR>
        <TELL "You hear a single drop make a long, clear note against the far side." CR> <RTRUE>)>>
<GLOBAL PW-COOLING-PLATE-DONE <>>
<GLOBAL PW-GLASS-BOB-DONE <>>
<GLOBAL PW-RUBBER-GASKET-DONE <>>
<GLOBAL PW-STRIPED-OVEN-DOOR-DONE <>>

<ROUTINE PW-ASH-POKER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-ASH-POKER> <TELL "Its handle is clean only where a small hand could reach. Someone shorter than you takes care of these coals." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-ASH-POKER>
        <TELL "You find a shallow dent shaped like a thumb on the grip." CR> <RTRUE>)>>

<ROUTINE PW-OILED-WHEEL-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-OILED-WHEEL> <TELL "The wheel once hauled bread uphill. Now it lets the baker decide how fast heat rises." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-OILED-WHEEL>
        <TELL "You turn it just far enough to see flour ripple back down the track." CR> <RTRUE>)>>

<ROUTINE PW-COOLING-PLATE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-COOLING-PLATE> <TELL "LOUD makes a hard crust. A steady leak makes a warm loaf. Underneath that: stop and listen before adding heat." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,PW-COOLING-PLATE>
        <COND (,PW-COOLING-PLATE-DONE <TELL "It is already set. ">) (T <SETG PW-COOLING-PLATE-DONE T>)>
        <TELL "The letters appear in the flour as you wet a fingertip and draw it across the plate." CR> <RTRUE>)>>

<ROUTINE PW-BRONZE-VALVE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-BRONZE-VALVE> <TELL "Open the cool limb part way and leave the dry limb shut. Somebody scratched a bread-shaped mark on the dial." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-BRONZE-VALVE>
        <TELL "You feel a pulse pass under the handle into the cool pipe." CR> <RTRUE>)>>

<ROUTINE PW-LINEN-CURTAIN-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-LINEN-CURTAIN> <TELL "A hem stitched with three different threads makes this a repair, not a replacement. The old holes are still square." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-LINEN-CURTAIN>
        <TELL "You draw the cloth across without catching the narrowest hem." CR> <RTRUE>)>>

<ROUTINE PW-GLASS-BOB-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-GLASS-BOB> <TELL "The bob rotates until steam leaks quietly along the edge. Pip's plate explains why the loud setting is never better." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-GLASS-BOB>
        <COND (<NOT ,PW-COOLING-PLATE-DONE> <TELL "Read the cooling plate. It explains what a loaf needs from its first breath of steam." CR> <RTRUE>)>
        <COND (,PW-GLASS-BOB-DONE <TELL "It is already set. ">) (T <SETG PW-GLASS-BOB-DONE T>)>
        <TELL "You slide the glass toward the quiet edge. Air slips through the gap without a whistle." CR> <RTRUE>)>>

<ROUTINE PW-WIRE-SIEVE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WIRE-SIEVE> <TELL "A spare peg lets crumbs slip outside without sending larger seeds down the flue." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-WIRE-SIEVE>
        <TELL "The crumbs rustle through, but both seeds stay." CR> <RTRUE>)>>

<ROUTINE PW-RUBBER-GASKET-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-RUBBER-GASKET> <TELL "The gasket holds only once the steam balance is set low. Fitting it sooner would trap the pressure." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-RUBBER-GASKET>
        <COND (<NOT ,PW-GLASS-BOB-DONE> <TELL "Set the glass bob at the steam balance before you press this into place." CR> <RTRUE>)>
        <COND (,PW-RUBBER-GASKET-DONE <TELL "It is already set. ">) (T <SETG PW-RUBBER-GASKET-DONE T>)>
        <TELL "You seat it evenly. Two tiny gusts become a steady breath that doesn't shake the rail." CR> <RTRUE>)>>

<ROUTINE PW-NOTCHED-PADDLE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-NOTCHED-PADDLE> <TELL "Each notch is too small for a baker's thumb, exactly the size of a cloud ribbon notch." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-NOTCHED-PADDLE>
        <TELL "You rub off a spot of flour and free the old notch underneath." CR> <RTRUE>)>>

<ROUTINE PW-SILVER-COIL-FIXTURE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-SILVER-COIL-FIXTURE> <TELL "The liquid running here is already cool again. The sound is the vapor losing heat, not the baking getting hotter." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,PW-SILVER-COIL-FIXTURE>
        <TELL "A low ping runs round one turn and stops." CR> <RTRUE>)>>

<ROUTINE PW-STRIPED-OVEN-DOOR-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-STRIPED-OVEN-DOOR> <TELL "Open the shallow vent only after the gasket holds. A vigorous blast would spoil the tender biscuit that proves the setting." CR> <RTRUE>)
       (<VERB? OPEN> <THIS-IS-IT ,PW-STRIPED-OVEN-DOOR>
        <COND (<NOT ,PW-RUBBER-GASKET-DONE> <TELL "Set the bob and seat the gasket before trying the test oven." CR> <RTRUE>)>
        <COND (,PW-STRIPED-OVEN-DOOR-DONE <TELL "It is already set. ">) (T <SETG PW-STRIPED-OVEN-DOOR-DONE T>)>
        <TELL "The vent gives one sigh, and a biscuit the shape of a comma slides onto the cooling shelf." CR> <RTRUE>)>>

<ROUTINE PW-WOODEN-CUP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WOODEN-CUP> <TELL "The cup is made of wood because metal would send the noise down all twelve rafters." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,PW-WOODEN-CUP>
        <TELL "You lift the cup a little way. The blurt of steam makes you put it back quite quickly." CR> <RTRUE>)>>
<GLOBAL PW-WOOL-BOOKMARK-DONE <>>
<GLOBAL PW-FROSTED-VIEWING-PANE-DONE <>>
<GLOBAL PW-CROOKED-LETTER-DONE <>>
<GLOBAL PW-BRASS-CATCH-DONE <>>

<ROUTINE PW-FOLDED-INTAKE-FORM-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-FOLDED-INTAKE-FORM> <TELL "Here are spaces for Forecaster, Witness and Date. The sky is only a place to put a stamp." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,PW-FOLDED-INTAKE-FORM>
        <TELL "You pencil a small fourth corner for Nimbus. It will be hard to claim there wasn't room." CR> <RTRUE>)>>

<ROUTINE PW-UNMAILED-TRAY-FIXTURE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-UNMAILED-TRAY-FIXTURE> <TELL "All three slips were sent back to the children who wrote them. Their content was judged too small to file." CR> <RTRUE>)
       (<VERB? SEARCH LOOK-INSIDE LOOK-UNDER> <THIS-IS-IT ,PW-UNMAILED-TRAY-FIXTURE>
        <TELL "Two have the same corner folded down. They probably came from the same little hand." CR> <RTRUE>)>>

<ROUTINE PW-WAX-CARBON-SHEET-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WAX-CARBON-SHEET> <TELL "The copied line is still there if the top sheet is gone. The numbers in the stamp don't copy well, but the words do." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-WAX-CARBON-SHEET>
        <TELL "You bring up the last word, pause. Its descender is deeper than the rest of the letters." CR> <RTRUE>)>>

<ROUTINE PW-FROSTED-VIEWING-PANE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-FROSTED-VIEWING-PANE> <TELL "Use the child's witness wording to locate the misfiled report. The archive once sorted by size of voice, not subject." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-FROSTED-VIEWING-PANE>
        <COND (<NOT ,PW-WOOL-BOOKMARK-DONE> <TELL "Find a child's own account on the high witness shelf before trying to identify the copy by its watermark." CR> <RTRUE>)>
        <COND (,PW-FROSTED-VIEWING-PANE-DONE <TELL "It is already set. ">) (T <SETG PW-FROSTED-VIEWING-PANE-DONE T>)>
        <TELL "The pane slides across the sheet. Behind the word DELAY is its real heading, REQUEST TO PAUSE." CR> <RTRUE>)>>

<ROUTINE PW-CLAY-PAPERWEIGHT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-CLAY-PAPERWEIGHT> <TELL "The artist has cut an open eye into the bottom. Even a very small cloud deserves to see where its papers go." CR> <RTRUE>)
       (<VERB? RAISE> <THIS-IS-IT ,PW-CLAY-PAPERWEIGHT>
        <TELL "A dry ring of soot surrounds the eye. You turn the cloud right side up again." CR> <RTRUE>)>>

<ROUTINE PW-CROOKED-LETTER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-CROOKED-LETTER> <TELL "There is an empty space to read from left to right. A reversed date should not be printed as though it were public memory." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-CROOKED-LETTER>
        <COND (<NOT ,PW-FROSTED-VIEWING-PANE-DONE> <TELL "The ink and date are wrong on the original. See what the viewing pane reveals before setting it as public record." CR> <RTRUE>)>
        <COND (,PW-CROOKED-LETTER-DONE <TELL "It is already set. ">) (T <SETG PW-CROOKED-LETTER-DONE T>)>
        <TELL "You put the Q down the right way. The reverse impression on the felt looks like a small ear." CR> <RTRUE>)>>

<ROUTINE PW-BLANK-SPINE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-BLANK-SPINE> <TELL "The forecasters used to put clean copies in front of any that admitted a mistake. This was the coat they put on the mistakes." CR> <RTRUE>)
       (<VERB? OPEN> <THIS-IS-IT ,PW-BLANK-SPINE>
        <TELL "An old forecast comes loose. It calls the sound of sobbing a minor interruption." CR> <RTRUE>)>>

<ROUTINE PW-FRINGE-INDEX-CARD-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-FRINGE-INDEX-CARD> <TELL "Someone sorted this stack by effect: crops, people, and things that never put their names on a form." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,PW-FRINGE-INDEX-CARD>
        <TELL "You trace PEOPLE down to the small-print direction to the high witness shelf." CR> <RTRUE>)>>

<ROUTINE PW-WOOL-BOOKMARK-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WOOL-BOOKMARK> <TELL "The attached sheet is light. It takes less courage to move it around the archive than to write it in the first place." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-WOOL-BOOKMARK>
        <COND (,PW-WOOL-BOOKMARK-DONE <TELL "It is already set. ">) (T <SETG PW-WOOL-BOOKMARK-DONE T>)>
        <TELL "The bookmark brings down the child's penciled account: I ASKED FOR THE RAIN TO WAIT. NO ONE WROTE ME DOWN." CR> <RTRUE>)>>

<ROUTINE PW-INK-ROLLER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-INK-ROLLER> <TELL "The printmaker can only see the letters backward; the person outside sees them the right way round." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-INK-ROLLER>
        <TELL "You roll a spot of ink onto the last letter. It makes an irregular mark exactly like a wet mitten." CR> <RTRUE>)>>

<ROUTINE PW-BRASS-CATCH-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-BRASS-CATCH> <TELL "The archive accepts full corrections, not scraps of embarrassing history. Send the reversed heading and a correctly placed witness to the public file." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-BRASS-CATCH>
        <COND (<NOT ,PW-CROOKED-LETTER-DONE> <TELL "Read the witness, expose the original heading and set the type first. This slot publishes whatever it receives." CR> <RTRUE>)>
        <COND (,PW-BRASS-CATCH-DONE <TELL "It is already set. ">) (T <SETG PW-BRASS-CATCH-DONE T>)>
        <TELL "The catch clicks shut on the correction. It carries the small voice in the top line, not the bottom margin." CR> <RTRUE>)>>

<ROUTINE PW-DAMP-BROADSHEET-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-DAMP-BROADSHEET> <TELL "The two blank inches were left for another account. Not an advertisement and not another official signature." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,PW-DAMP-BROADSHEET>
        <TELL "You find one hesitant first sentence written sideways: I could not quite hear." CR> <RTRUE>)>>
<GLOBAL PW-QUILT-TALLY-DONE <>>
<GLOBAL PW-CORK-KNOCKER-DONE <>>
<GLOBAL PW-OAK-SLIDER-DONE <>>
<GLOBAL PW-GREEN-NAME-PEG-DONE <>>

<ROUTINE PW-WOOL-LINE-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-WOOL-LINE> <TELL "The wool is strung loosely so birds will not get caught and children need not be lifted over it." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-WOOL-LINE>
        <TELL "It dips at the touch, then comes to rest just above your wrist." CR> <RTRUE>)>>

<ROUTINE PW-SHALLOW-HUSH-CUP-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-SHALLOW-HUSH-CUP> <TELL "It carries noises from the rooms below and lets them come out a little later. No surprise noises should land here." CR> <RTRUE>)
       (<VERB? LISTEN> <THIS-IS-IT ,PW-SHALLOW-HUSH-CUP>
        <TELL "A very muffled hiccup makes its way through the cup and into your thumb." CR> <RTRUE>)>>

<ROUTINE PW-QUILT-TALLY-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-QUILT-TALLY> <TELL "The shelter counts visitors with bright stitches. The last bright stitch has a note: ask before thunder, even an imitation." CR> <RTRUE>)
       (<VERB? READ> <THIS-IS-IT ,PW-QUILT-TALLY>
        <COND (,PW-QUILT-TALLY-DONE <TELL "It is already set. ">) (T <SETG PW-QUILT-TALLY-DONE T>)>
        <TELL "You trace the final stitch. Someone wrote PLEASE ASK before making their thumbprint." CR> <RTRUE>)>>

<ROUTINE PW-MINIATURE-DRUM-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-MINIATURE-DRUM> <TELL "There is a child's thumb mark on the muted side. Practice rain can be quiet without being pretend." CR> <RTRUE>)
       (<VERB? KNOCK> <THIS-IS-IT ,PW-MINIATURE-DRUM>
        <TELL "You tap one soft note. Nothing behind the stage flinches." CR> <RTRUE>)>>

<ROUTINE PW-QUIET-CANOPY-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-QUIET-CANOPY> <TELL "It is big enough for a group of people to wait beneath, and small enough to lower before rain." CR> <RTRUE>)
       (<VERB? MOVE> <THIS-IS-IT ,PW-QUIET-CANOPY>
        <TELL "You pull it down and find a clear strip where people started to sit yesterday." CR> <RTRUE>)>>

<ROUTINE PW-CORK-KNOCKER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-CORK-KNOCKER> <TELL "The instruction under the knocker says quiet does not mean silence. Three taps if you'd like to be heard." CR> <RTRUE>)
       (<VERB? KNOCK> <THIS-IS-IT ,PW-CORK-KNOCKER>
        <COND (<NOT ,PW-QUILT-TALLY-DONE> <TELL "The last mark on the quilt tells you whether to knock. Read it at the cot alcove." CR> <RTRUE>)>
        <COND (,PW-CORK-KNOCKER-DONE <TELL "It is already set. ">) (T <SETG PW-CORK-KNOCKER-DONE T>)>
        <TELL "The cork rings three soft knocks; a hand slides the inside hush bolt with no sudden noise." CR> <RTRUE>)>>

<ROUTINE PW-DRY-MIRROR-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-DRY-MIRROR> <TELL "Water has left a pale outline around a bare patch. A face as small as the missing reflection was here before." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-DRY-MIRROR>
        <TELL "You clean a strip enough to see your eyes, and move aside when it gets too bright." CR> <RTRUE>)>>

<ROUTINE PW-CHALK-MARK-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-CHALK-MARK> <TELL "People stop here before finishing a sentence. The comma is small enough to smudge out and draw again." CR> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-CHALK-MARK>
        <TELL "You soften the outer edge with a finger. The pause is still there." CR> <RTRUE>)>>

<ROUTINE PW-OAK-SLIDER-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-OAK-SLIDER> <TELL "A quiet visitor slides this after the approved knock. It makes a private cue visible outside without turning it into a public announcement." CR> <RTRUE>)
       (<VERB? PUSH> <THIS-IS-IT ,PW-OAK-SLIDER>
        <COND (<NOT ,PW-CORK-KNOCKER-DONE> <TELL "Knock at the soft stop first. Don't open the quiet side on a person who has not asked for company." CR> <RTRUE>)>
        <COND (,PW-OAK-SLIDER-DONE <TELL "It is already set. ">) (T <SETG PW-OAK-SLIDER-DONE T>)>
        <TELL "The oak bars separate. A bright patch reaches the child shelter slowly enough that no one turns away." CR> <RTRUE>)>>

<ROUTINE PW-CHIPPED-TEAPOT-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-CHIPPED-TEAPOT> <TELL "The steam smells sweet. The pot wasn't set aside because it leaks; it was left for whoever chooses to stay." CR> <RTRUE>)
       (<VERB? SMELL> <THIS-IS-IT ,PW-CHIPPED-TEAPOT>
        <TELL "The warmth reaches your cheek before any scent reaches your nose." CR> <RTRUE>)>>

<ROUTINE PW-GREEN-NAME-PEG-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-GREEN-NAME-PEG> <TELL "Fitted after the shelter agrees, this means wait for a question and leave room for a no. It does not mean that quiet visitors want no visitors." CR> <RTRUE>)
       (<VERB? SPIN TURN> <THIS-IS-IT ,PW-GREEN-NAME-PEG>
        <COND (<NOT ,PW-OAK-SLIDER-DONE> <TELL "Collect the quiet visitor's answer at Pairing Place before fitting their peg." CR> <RTRUE>)>
        <COND (,PW-GREEN-NAME-PEG-DONE <TELL "It is already set. ">) (T <SETG PW-GREEN-NAME-PEG-DONE T>)>
        <TELL "You turn it into the open space between the drawings. No one puts it under YES or NO." CR> <RTRUE>)>>

<ROUTINE PW-PATCHED-BLANKET-F ()
 <COND (<VERB? EXAMINE> <THIS-IS-IT ,PW-PATCHED-BLANKET> <TELL "Its patches all show hands facing open-side-up. The hands never touch the edges of " THE ,DETAIL-PICTURE ,PERIOD> <RTRUE>)
       (<VERB? RUB> <THIS-IS-IT ,PW-PATCHED-BLANKET>
        <TELL "Your fingers find yesterday's warmth where the blanket doubled back on itself." CR> <RTRUE>)>>

<ROUTINE PW-ROUNDS-EPILOGUE ()
 <COND (,PW-GREEN-STAMP-DONE <TELL "Aster brings the roof crews' stop signal into the square. Three pebbles click in his beak, and the drummer puts down her stick without waiting for someone to shout." CR>)>
 <COND (,PW-TIN-NOTICE-DONE <TELL "The bend crews set out their saucers where the route divides. One is for the smallest drinkers, and the last seedling gets wet before anybody calls for more rain." CR>)>
 <COND (,PW-STRIPED-OVEN-DOOR-DONE <TELL "The hot flues have a way to breathe without shouting. Pip's first soft biscuit comes out crooked, and Nimbus bumps it gently with a puff of steam." CR>)>
 <COND (,PW-BRASS-CATCH-DONE <TELL "Mica files the old report without hiding the small voices. In the morning the headline is not an excuse. It is a promise to put the quietest witness first." CR>)>
 <COND (,PW-GREEN-NAME-PEG-DONE <TELL "Nimbus takes the last drop over to the quiet shelters before joining you again. Down below, someone who had been afraid of thunder listens for more." CR>)>>

<ROUTINE PW-ROUNDS-CHOICES ()
 <COND
       (<EQUAL? ,HERE ,PW-GUTTER-CROWN>
        <CHOICE "pw.1.1.inspect" "Look closely at the tin pennant" "examine tin pennant" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.1.action" "Turn the tin pennant" "turn tin pennant" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.1.north" "Head north toward Eaves Observatory" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.1.east" "Head east toward Vane Needlehouse" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.1.south" "Head south toward Roof Signal Desk" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.1.west" "Head west toward Swallow Landing" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.1.down" "Head down toward Button Rookery" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-EAVES-OBSERVATORY>
        <CHOICE "pw.1.2.inspect" "Look closely at the roof spyglass" "examine roof spyglass" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.2.action" "Turn the roof spyglass" "turn roof spyglass" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.2.south" "Head south toward Gutter Crown" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.2.north" "Head north toward Pigeon Post" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.2.west" "Head west toward Apron Shelf" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-PIGEON-POST>
        <CHOICE "pw.1.3.inspect" "Look closely at the wicker pouch" "examine wicker pouch" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.3.action" "Search the wicker pouch" "search wicker pouch" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.3.south" "Head south toward Eaves Observatory" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.3.east" "Head east toward Echo Cornice" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-ECHO-CORNICE>
        <CHOICE "pw.1.4.inspect" "Look closely at the copper dish" "examine copper dish" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.4.action" "Listen to the copper dish" "listen to copper dish" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.4.west" "Head west toward Pigeon Post" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.4.south" "Head south toward Vane Needlehouse" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-VANE-NEEDLEHOUSE>
        <CHOICE "pw.1.5.inspect" "Look closely at the double pointer" "examine double pointer" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.5.action" "Turn the double pointer" "turn double pointer" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.5.north" "Head north toward Echo Cornice" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.5.west" "Head west toward Gutter Crown" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.5.east" "Head east toward Skylight Turn" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SKYLIGHT-TURN>
        <CHOICE "pw.1.6.inspect" "Look closely at the wooden wedge" "examine wooden wedge" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.6.action" "Push the wooden wedge" "push wooden wedge" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.6.west" "Head west toward Vane Needlehouse" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.6.south" "Head south toward Kite Loft" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-KITE-LOFT>
        <CHOICE "pw.1.7.inspect" "Look closely at the orange bridle" "examine orange bridle" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.7.action" "Pull the orange bridle" "pull orange bridle" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.7.north" "Head north toward Skylight Turn" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.7.west" "Head west toward Roof Signal Desk" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-ROOF-SIGNAL-DESK>
        <CHOICE "pw.1.8.inspect" "Look closely at the green stamp" "examine green stamp" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.8.action" "Press the green stamp" "press green stamp" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.8.east" "Head east toward Kite Loft" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.8.north" "Head north toward Gutter Crown" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.8.south" "Head south toward Gull Step" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-GULL-STEP>
        <CHOICE "pw.1.9.inspect" "Look closely at the lead sill" "examine lead sill" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.9.action" "Rub the lead sill" "rub lead sill" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.9.north" "Head north toward Roof Signal Desk" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.9.west" "Head west toward Quiet Service Walk" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-QUIET-SERVICE-WALK>
        <CHOICE "pw.1.10.inspect" "Look closely at the black link" "examine black link" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.10.action" "Touch the black link" "touch black link" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.10.east" "Head east toward Gull Step" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.10.north" "Head north toward Swallow Landing" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SWALLOW-LANDING>
        <CHOICE "pw.1.11.inspect" "Look closely at the reed mat" "examine reed mat" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.11.action" "Move the reed mat" "move reed mat" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.11.south" "Head south toward Quiet Service Walk" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.11.east" "Head east toward Gutter Crown" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.11.north" "Head north toward Apron Shelf" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-APRON-SHELF>
        <CHOICE "pw.1.12.inspect" "Look closely at the felt stop" "examine felt stop" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.1.12.action" "Push the felt stop" "push felt stop" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.1.12.south" "Head south toward Swallow Landing" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.1.12.east" "Head east toward Eaves Observatory" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SILL-OF-TWELVE-SAUCERS>
        <CHOICE "pw.2.1.inspect" "Look closely at the cracked saucer" "examine cracked saucer" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.1.action" "Turn the cracked saucer" "turn cracked saucer" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.1.north" "Head north toward Downpour Stair" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.1.east" "Head east toward Burrow Lookout" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.1.nw" "Head northwest toward Bend Notice" "nw" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.1.up" "Head up toward Thimble Rain Garden" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-DOWNPOUR-STAIR>
        <CHOICE "pw.2.2.inspect" "Look closely at the knotted grip" "examine knotted grip" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.2.action" "Pull the knotted grip" "pull knotted grip" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.2.south" "Head south toward Sill of Twelve Saucers" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.2.up" "Head up toward Root Measure" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-ROOT-MEASURE>
        <CHOICE "pw.2.3.inspect" "Look closely at the white dipstick" "examine white dipstick" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.3.action" "Read the white dipstick" "read white dipstick" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.3.down" "Head down toward Downpour Stair" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.3.east" "Head east toward Lichen Dock" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-LICHEN-DOCK>
        <CHOICE "pw.2.4.inspect" "Look closely at the wooden float" "examine wooden float" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.4.action" "Push the wooden float" "push wooden float" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.4.west" "Head west toward Root Measure" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.4.down" "Head down toward Runnel Fork" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-RUNNEL-FORK>
        <CHOICE "pw.2.5.inspect" "Look closely at the copper diverter" "examine copper diverter" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.5.action" "Turn the copper diverter" "turn copper diverter" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.5.up" "Head up toward Lichen Dock" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.5.east" "Head east toward Slug Verge" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SLUG-VERGE>
        <CHOICE "pw.2.6.inspect" "Look closely at the shard footbridge" "examine shard footbridge" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.6.action" "Touch the shard footbridge" "touch shard footbridge" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.6.west" "Head west toward Runnel Fork" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.6.south" "Head south toward Burrow Lookout" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-BURROW-LOOKOUT>
        <CHOICE "pw.2.7.inspect" "Look closely at the reed snorkel" "examine reed snorkel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.7.action" "Listen to the reed snorkel" "listen to reed snorkel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.7.north" "Head north toward Slug Verge" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.7.south" "Head south toward Droplet Kiln" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.7.west" "Head west toward Sill of Twelve Saucers" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-DROPLET-KILN>
        <CHOICE "pw.2.8.inspect" "Look closely at the unglazed cup" "examine unglazed cup" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.8.action" "Smell the unglazed cup" "smell unglazed cup" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.8.north" "Head north toward Burrow Lookout" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.8.west" "Head west toward Web Toll" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-WEB-TOLL>
        <CHOICE "pw.2.9.inspect" "Look closely at the spider ladder" "examine spider ladder" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.9.action" "Listen to the spider ladder" "listen to spider ladder" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.9.east" "Head east toward Droplet Kiln" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.9.north" "Head north toward Flood Table" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-FLOOD-TABLE>
        <CHOICE "pw.2.10.inspect" "Look closely at the carved divider" "examine carved divider" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.10.action" "Push the carved divider" "push carved divider" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.10.south" "Head south toward Web Toll" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.10.west" "Head west toward Bend Notice" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-BEND-NOTICE>
        <CHOICE "pw.2.11.inspect" "Look closely at the tin notice" "examine tin notice" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.11.action" "Raise the tin notice" "raise tin notice" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.11.east" "Head east toward Flood Table" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.11.south" "Head south toward Sundew Basin" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.2.11.se" "Head southeast toward Sill of Twelve Saucers" "se" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SUNDEW-BASIN>
        <CHOICE "pw.2.12.inspect" "Look closely at the tiny reservoir" "examine tiny reservoir" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.2.12.action" "Listen to the tiny reservoir" "listen to tiny reservoir" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.2.12.north" "Head north toward Bend Notice" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-CINDER-VESTIBULE>
        <CHOICE "pw.3.1.inspect" "Look closely at the ash poker" "examine ash poker" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.1.action" "Rub the ash poker" "rub ash poker" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.1.west" "Head west toward Dough Ramp" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.1.north" "Head north toward Steam Balance" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.1.east" "Head east toward Kneading Ledge" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.1.up" "Head up toward Steam Kitchen" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-DOUGH-RAMP>
        <CHOICE "pw.3.2.inspect" "Look closely at the oiled wheel" "examine oiled wheel" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.2.action" "Turn the oiled wheel" "turn oiled wheel" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.2.east" "Head east toward Cinder Vestibule" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.2.west" "Head west toward Loaf Laboratory" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-LOAF-LABORATORY>
        <CHOICE "pw.3.3.inspect" "Look closely at the cooling plate" "examine cooling plate" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.3.action" "Read the cooling plate" "read cooling plate" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.3.east" "Head east toward Dough Ramp" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.3.north" "Head north toward Flue Fork" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-FLUE-FORK>
        <CHOICE "pw.3.4.inspect" "Look closely at the bronze valve" "examine bronze valve" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.4.action" "Turn the bronze valve" "turn bronze valve" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.4.south" "Head south toward Loaf Laboratory" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.4.north" "Head north toward Butter Shelter" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-BUTTER-SHELTER>
        <CHOICE "pw.3.5.inspect" "Look closely at the linen curtain" "examine linen curtain" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.5.action" "Pull the linen curtain" "pull linen curtain" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.5.south" "Head south toward Flue Fork" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.5.east" "Head east toward Steam Balance" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-STEAM-BALANCE>
        <CHOICE "pw.3.6.inspect" "Look closely at the glass bob" "examine glass bob" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.6.action" "Turn the glass bob" "turn glass bob" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.6.west" "Head west toward Butter Shelter" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.6.east" "Head east toward Crumb Chute" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.6.north" "Head north toward Kettle Listening Stop" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.6.south" "Head south toward Cinder Vestibule" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-CRUMB-CHUTE>
        <CHOICE "pw.3.7.inspect" "Look closely at the wire sieve" "examine wire sieve" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.7.action" "Move the wire sieve" "move wire sieve" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.7.west" "Head west toward Steam Balance" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.7.south" "Head south toward Proofing Gallery" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-PROOFING-GALLERY>
        <CHOICE "pw.3.8.inspect" "Look closely at the rubber gasket" "examine rubber gasket" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.8.action" "Push the rubber gasket" "push rubber gasket" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.8.north" "Head north toward Crumb Chute" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.8.south" "Head south toward Kneading Ledge" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-KNEADING-LEDGE>
        <CHOICE "pw.3.9.inspect" "Look closely at the notched paddle" "examine notched paddle" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.9.action" "Rub the notched paddle" "rub notched paddle" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.9.north" "Head north toward Proofing Gallery" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.9.east" "Head east toward Silver Coil" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.9.west" "Head west toward Cinder Vestibule" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SILVER-COIL>
        <CHOICE "pw.3.10.inspect" "Look closely at the silver coil" "examine silver coil" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.10.action" "Listen to the silver coil" "listen to silver coil" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.10.west" "Head west toward Kneading Ledge" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.10.north" "Head north toward Test Oven" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-TEST-OVEN>
        <CHOICE "pw.3.11.inspect" "Look closely at the striped oven door" "examine striped oven door" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.11.action" "Open the striped oven door" "open striped oven door" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.11.south" "Head south toward Silver Coil" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.11.nw" "Head northwest toward Kettle Listening Stop" "nw" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-KETTLE-LISTENING-STOP>
        <CHOICE "pw.3.12.inspect" "Look closely at the wooden cup" "examine wooden cup" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.3.12.action" "Lift the wooden cup" "lift wooden cup" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.3.12.se" "Head southeast toward Test Oven" "se" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.3.12.south" "Head south toward Steam Balance" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-INTAKE-RAIL>
        <CHOICE "pw.4.1.inspect" "Look closely at the folded intake form" "examine folded intake form" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.1.action" "Read the folded intake form" "read folded intake form" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.1.east" "Head east toward Unmailed Tray" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.1.nw" "Head northwest toward Quiet Index" "nw" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.1.south" "Head south toward Footnote Press" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.1.sw" "Head southwest toward Proof Bench" "sw" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.1.down" "Head down toward Folded Yesterday Archive" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-UNMAILED-TRAY>
        <CHOICE "pw.4.2.inspect" "Look closely at the unmailed tray" "examine unmailed tray" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.2.action" "Search the unmailed tray" "search unmailed tray" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.2.west" "Head west toward Intake Rail" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.2.north" "Head north toward Carbon Stair" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-CARBON-STAIR>
        <CHOICE "pw.4.3.inspect" "Look closely at the wax carbon sheet" "examine wax carbon sheet" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.3.action" "Rub the wax carbon sheet" "rub wax carbon sheet" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.3.south" "Head south toward Unmailed Tray" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.3.east" "Head east toward Watermark Well" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-WATERMARK-WELL>
        <CHOICE "pw.4.4.inspect" "Look closely at the frosted viewing pane" "examine frosted viewing pane" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.4.action" "Turn the frosted viewing pane" "turn frosted viewing pane" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.4.west" "Head west toward Carbon Stair" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.4.up" "Head up toward Weight Shelf" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-WEIGHT-SHELF>
        <CHOICE "pw.4.5.inspect" "Look closely at the clay paperweight" "examine clay paperweight" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.5.action" "Lift the clay paperweight" "lift clay paperweight" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.5.down" "Head down toward Watermark Well" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.5.west" "Head west toward Typeset Cage" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-TYPESET-CAGE>
        <CHOICE "pw.4.6.inspect" "Look closely at the crooked letter" "examine crooked letter" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.6.action" "Press the crooked letter" "press crooked letter" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.6.east" "Head east toward Weight Shelf" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.6.west" "Head west toward Unissued Shelf" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-UNISSUED-SHELF>
        <CHOICE "pw.4.7.inspect" "Look closely at the blank spine" "examine blank spine" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.7.action" "Open the blank spine" "open blank spine" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.7.east" "Head east toward Typeset Cage" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.7.down" "Head down toward Quiet Index" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-QUIET-INDEX>
        <CHOICE "pw.4.8.inspect" "Look closely at the fringe index card" "examine fringe index card" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.8.action" "Read the fringe index card" "read fringe index card" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.8.up" "Head up toward Unissued Shelf" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.8.south" "Head south toward High Witness Shelf" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.8.se" "Head southeast toward Intake Rail" "se" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-HIGH-WITNESS-SHELF>
        <CHOICE "pw.4.9.inspect" "Look closely at the wool bookmark" "examine wool bookmark" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.9.action" "Pull the wool bookmark" "pull wool bookmark" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.9.north" "Head north toward Quiet Index" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.9.west" "Head west toward Footnote Press" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-FOOTNOTE-PRESS>
        <CHOICE "pw.4.10.inspect" "Look closely at the ink roller" "examine ink roller" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.10.action" "Turn the ink roller" "turn ink roller" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.10.east" "Head east toward High Witness Shelf" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.10.up" "Head up toward Correction Slot" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.10.north" "Head north toward Intake Rail" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-CORRECTION-SLOT>
        <CHOICE "pw.4.11.inspect" "Look closely at the brass catch" "examine brass catch" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.11.action" "Pull the brass catch" "pull brass catch" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.11.down" "Head down toward Footnote Press" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.11.west" "Head west toward Proof Bench" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-PROOF-BENCH>
        <CHOICE "pw.4.12.inspect" "Look closely at the damp broadsheet" "examine damp broadsheet" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.4.12.action" "Read the damp broadsheet" "read damp broadsheet" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.4.12.east" "Head east toward Correction Slot" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.4.12.ne" "Head northeast toward Intake Rail" "ne" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-HUSH-WALK>
        <CHOICE "pw.5.1.inspect" "Look closely at the wool line" "examine wool line" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.1.action" "Touch the wool line" "touch wool line" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.1.south" "Head south toward Sleeping Rail" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.1.north" "Head north toward Shelter Kitchenette" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.1.east" "Head east toward Caesura Arch" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.1.west" "Head west toward West Blanket Stop" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.1.down" "Head down toward Cloud Hollow" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SLEEPING-RAIL>
        <CHOICE "pw.5.2.inspect" "Look closely at the shallow hush cup" "examine shallow hush cup" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.2.action" "Listen to the shallow hush cup" "listen to shallow hush cup" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.2.north" "Head north toward Hush Walk" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.2.east" "Head east toward Cot Alcove" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-COT-ALCOVE>
        <CHOICE "pw.5.3.inspect" "Look closely at the quilt tally" "examine quilt tally" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.3.action" "Read the quilt tally" "read quilt tally" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.3.west" "Head west toward Sleeping Rail" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.3.up" "Head up toward Paper Weather Theater" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-PAPER-WEATHER-THEATER>
        <CHOICE "pw.5.4.inspect" "Look closely at the miniature drum" "examine miniature drum" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.4.action" "Knock on the miniature drum" "knock on miniature drum" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.4.down" "Head down toward Cot Alcove" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.4.west" "Head west toward Shade Frame" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SHADE-FRAME>
        <CHOICE "pw.5.5.inspect" "Look closely at the quiet canopy" "examine quiet canopy" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.5.action" "Pull the quiet canopy" "pull quiet canopy" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.5.east" "Head east toward Paper Weather Theater" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.5.north" "Head north toward Soft Knock Stop" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SOFT-KNOCK-STOP>
        <CHOICE "pw.5.6.inspect" "Look closely at the cork knocker" "examine cork knocker" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.6.action" "Knock on the cork knocker" "knock on cork knocker" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.6.south" "Head south toward Shade Frame" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.6.east" "Head east toward Rain Mantel" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-RAIN-MANTEL>
        <CHOICE "pw.5.7.inspect" "Look closely at the dry mirror" "examine dry mirror" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.7.action" "Rub the dry mirror" "rub dry mirror" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.7.west" "Head west toward Soft Knock Stop" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.7.down" "Head down toward Caesura Arch" "down" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-CAESURA-ARCH>
        <CHOICE "pw.5.8.inspect" "Look closely at the chalk mark" "examine chalk mark" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.8.action" "Rub the chalk mark" "rub chalk mark" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.8.up" "Head up toward Rain Mantel" "up" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.8.north" "Head north toward Pairing Place" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.8.west" "Head west toward Hush Walk" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-PAIRING-PLACE>
        <CHOICE "pw.5.9.inspect" "Look closely at the oak slider" "examine oak slider" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.9.action" "Push the oak slider" "push oak slider" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.9.south" "Head south toward Caesura Arch" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.9.west" "Head west toward Shelter Kitchenette" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-SHELTER-KITCHENETTE>
        <CHOICE "pw.5.10.inspect" "Look closely at the chipped teapot" "examine chipped teapot" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.10.action" "Smell the chipped teapot" "smell chipped teapot" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.10.east" "Head east toward Pairing Place" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.10.west" "Head west toward Consent Board" "west" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.10.south" "Head south toward Hush Walk" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-CONSENT-BOARD>
        <CHOICE "pw.5.11.inspect" "Look closely at the green name peg" "examine green name peg" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.11.action" "Turn the green name peg" "turn green name peg" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.11.east" "Head east toward Shelter Kitchenette" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.11.south" "Head south toward West Blanket Stop" "south" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)
       (<EQUAL? ,HERE ,PW-WEST-BLANKET-STOP>
        <CHOICE "pw.5.12.inspect" "Look closely at the patched blanket" "examine patched blanket" ,CHOICE-INVESTIGATE 92>
        <CHOICE "pw.5.12.action" "Touch the patched blanket" "touch patched blanket" ,CHOICE-EXPERIMENT 86>
        <CHOICE "pw.5.12.north" "Head north toward Consent Board" "north" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">
        <CHOICE "pw.5.12.east" "Head east toward Hush Walk" "east" ,CHOICE-RETURN 65> <CHOICE-DETAILS "group" "move">)>>

<ROUTINE SUGGEST-ACTIONS () <PW-ROUNDS-CHOICES>>
