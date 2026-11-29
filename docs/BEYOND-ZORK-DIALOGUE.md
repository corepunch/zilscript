# Speaking characters in Beyond Zork

The unit to count is **an encounter the player can have**, not every object
whose description refers to somebody. A speaking role, a conversational
target, and a topic-aware interlocutor are different jobs.

| What the source supports | Count and examples |
| --- | --- |
| An actor with a dedicated topical `ASK … ABOUT …` dispatcher | **5.** [Old sailor](../infocom/beyondzork/people.zil#L139), [cook Grote Clutchcake](../infocom/beyondzork/people.zil#L279), [old shopkeeper Y'Gael](../infocom/beyondzork/people.zil#L594), [Mayor Grope](../infocom/beyondzork/people.zil#L1527), [cleric](../infocom/beyondzork/people.zil#L1925). Showing a real item, addressing an actor by name and meeting them later can form other parts of the same encounter. |
| Stock spoken or audible answers to an attempt to converse | At least **6 other targets**, using a broad definition: [bandits](../infocom/beyondzork/people.zil#L438), [hunter](../infocom/beyondzork/people.zil#L1237), [minx](../infocom/beyondzork/people.zil#L1341), [Implementors](../infocom/beyondzork/people.zil#L1795), [Monkey Grinder](../infocom/beyondzork/monsters.zil#L956), [Ur-grue](../infocom/beyondzork/monsters.zil#L1092). Some are groups or hostile; a noise or a refusal isn't a developed menu of topics. Neither the Queen's alarm nor the Froon crowd's protest at a particular insult makes them topic interviewees. |
| Voices the player may hear as things happen | **21** top-level `I-*` routines in [events.zil](../infocom/beyondzork/events.zil) contain an explicit quote escape or `QUOTATION` marker in their body. That is a source-text heuristic, not a speaker count: one speaker can have several routines, several speakers can share one routine, and the scan includes brief sounds. |
| `PERSON` flags | **37** declarations in the imported source, including the flag registry object and three player/pronoun helpers. The rest include mirrors, groups, animals and enemies; the flag is not a measure of how many people you can interview. |

The first category is reproducible by finding the `<ROUTINE ASK-…-ABOUT`
definitions in [people.zil](../infocom/beyondzork/people.zil), then following
the relevant actor handler to each definition. This measures authored
topic dispatch; it does not claim every possible utterance was replayed
in the original interpreter.

## Why the conductor works

The conductor is **not** one of the five. [CONDUCTOR-F and CONDUCTOR-BUSY](../infocom/beyondzork/people.zil#L2077)
decline interruptions differently at the dock and during the ride.
[I-GONDOLA](../infocom/beyondzork/events.zil#L867) speaks as the vehicle
opens its hatch, boards people, leaves the dock, or passes a sight. One
passenger interrupts the scripted account; another takes a forbidden
photograph. The announcement, the bored person's job and the crowd's
reaction occupy the same moment. The event checks where the player is:
being below the vehicle is not the same as being aboard to hear its tour.

The cook supplies a useful contrast. His bargains and reactions belong to
the objects and the kitchen work, and he can answer a question as well as
speak when something happens. Not every person has to do both. A witness
worth questioning deserves a real handler; a busy usher can say something
memorable without becoming an encyclopaedia.

## Transfer to our books

1. Write what the character is doing and what they want before writing the
   line. Put one physical beat next to the speech: a hand won't let go of
   a rope, a pen stops scratching, an answer is delayed until a door shuts.
2. Name real, visible topics. On our Zork substrate, `ASK X ABOUT Y`
   normally enters the actor's `ACTION` as `V?TELL`, with the topic in
   `,PRSI`. Try the typed command, not a direct routine call. Make the topic discoverable in the scene, not in an answer menu.
3. Change the answer after a fact the speaker can actually perceive. Let
   unrelated topics get a local refusal and give a second way to infer
   any required clue. Don't solve the puzzle for the player, move a hidden
   object by accident or print something they couldn't hear.
4. Separate a reply from an unsolicited beat. If a place is already in
   motion, a turn callback may be apt. If the hero did something decisive,
   let the action itself carry a line. Test repeats, departure/return, and
   save/resume if something can be pending. Do not add a timer just to add
   dialogue.

In *Blackout at Meridian*, the chief already existed. Ask her about the
overhead cable before tying the strap and she points beyond it toward the
rail. After the player steadies the carriage, the net comes up square and
she changes her instructions. Return after silencing the drone and she
stops folding the net to listen to its absence. Same person, same bridge,
three real conditions. The two knocks from the boy remain a separate
nonverbal exchange, not another entry in the conversation count.

| Adventure | People the player can address | Demonstrated conversation |
| --- | --- | --- |
| Blackout at Meridian | The rescue chief (one speaker represented by the rescue crew object). | Ask about the cable before and after tying the strap. After shutting down the drone, ask about the relay station again. |
| The Pocket Weather Bureau | Mica, Rook, baker Pip, and Nimbus/the cloud. | Ask Pip about yesterday, then read the dried report and ask again. The same person who made a joke about wet biscuits can now admit what he misunderstood. |
| The Station at Minus One | Nella on the old call box once the line is connected. The child is audible but is not a separate parser target. | Pull the signal handle, ask Nella about passengers, then compare her reply before and after using the answer key. The interview doesn't count as a signed witness record. |
| The Last Broadcast | Ruth Bell, Dr Edith Shaw, Tomas Vale and Ada Mercer. | Ask Ruth about the appeal before and after playing the record and showing her the disc. Her testimony changes from what she assumed to what she actually heard. |
