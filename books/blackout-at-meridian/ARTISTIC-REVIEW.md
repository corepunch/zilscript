# Blackout at Meridian: rescue read-through

**Verdict: ready with optional exploration.** Retain the 70-room map: the
first bridge emergency, clinic and market rescues, and shared Heights
clearance already give it three changes of pace. Adding more connectors
would lengthen navigation without adding a new problem for the hero.

The first pass had a coherence defect, not a missing puzzle. After the
rescue the cable still sang, the crew was still counting strands, and
striking the empty tram was refused because people were inside. Returning
to dispatch played the same sound cue as before. The world now recognizes
who is out: the cable falls quiet, the chief waits for a small voice to
finish the roll, and foil blankets reflect in the window. From dispatch
the distant-tram command now recognizes that everybody is safe and
does not hand out a second rescue reward.

The opening aims at the same concrete idea: every clock has stopped, but a
single red light still swings. A passenger's two knocks on the glass return
as two taps on the hero's glove, so the rescue pays off an optional
interaction without requiring it. There is no change to the hero profile,
risk, route gates, or save layout. The parser-backed
[world test](test/test_walkthrough_world.lua) takes the full scene both
ways, revisits Dispatch, tries to attack and rescue the empty tram, and
verifies neither Health nor Karma changes. The
[exploration test](test/test_walkthrough_exploration.lua) covers all five
side routes, compound nouns, linked and typed navigation, object placement,
and a save/reload. There is no claim of an independent child playtest.

The change in affordances follows the departing boat/water level pattern
in Zork I; it does not borrow any historical text.
