# Scope, event threads, and the Zork clock

## Describe a book at design and at finish

One line or table in the existing design notes is sufficient. Before implementation, estimate clean-route and exploratory lengths and identify the districts that earn their space. At finish, replace estimates with tested ranges or actual samples. A prototype and a large book can both be complete.

- **Playable rooms:** distinct reachable locations; identify the primary route and the optional remainder, excluding the start menu and unused rooms. Have a command route for the latter, too.
- **Exercised objects:** count a unique object once when a parsed command reaches a useful clue, character response, choice, or state change. Parser recognition alone, aliases, and different states of the same entity don't count as separate objects. Short observational scenery can still belong in the story without being a counted item.
- **Event threads:** count independent processes with a premise, trigger and phase or consequence: e.g. an engine losing steam, a ferry making its rounds, or one conversation with two beats. Mark local or world-wide, optional or structural, expected spacing, and what the player can learn, change or recover. One thread can take a room callback, an interrupt and several helpers; that's **one** thread, not three. Don't count a line for each possible target as a separate event.
- **Implementation size:** if helpful in an audit, record raw routines and `I-*` routines separately. Neither is a requirement. Prefer “two optional local threads, at most one intrusion after a command; return later to hear the other voice” to “needs 20 events.” Plan one recognizable process for the vertical slice only when it earns its place. Add another when it serves a different purpose and the two don't drown each other out. No universal room-to-event or event-to-routine ratios.

The vendored [Beyond Zork `events.zil`](../../../../infocom/beyondzork/events.zil) has **4,481 lines, 131 ROUTINE definitions, 75 named `I-*`** (`wc -l` and anchored declaration counts in that source). This is one file of the development snapshot, not the number of unique incidents a player sees and not a score to match. Its length mixes clocks, phase logic and helpers; many events are quiet when offstage. It doesn't establish that a new story needs RPG stats, combat, an events file, or 75 interrupts.

## Where the behavior belongs

| Player-visible cause | Use | Reason |
| --- | --- | --- |
| They pull the handle, knock on the screen, or spend a carried charge touching somebody. | Object `ACTION`; share a small in-book helper between recipients if it prevents duplicated rule logic. | The reply belongs to the action and its actual target; no scheduler is needed. |
| They arrive or return and a changed scene becomes visible. | `M-ENTER` for one-time entry side effects, `M-LOOK` for current rendering. Leave repeated LOOK free of phase advancement in the description routine. | A doorway or observation is the trigger, not elapsed turns. A real successful LOOK may still let the normal turn clock advance. |
| The world would continue if the player never issued this particular command: a local conversation, hazardous resource, migrating actor, ferry. | Name and own one small book-local `I-*` interrupt with explicit state and an activation policy. | Time is a rule the player experiences and can plan around. |
| A repeating line serves neither inference, decision, consequence nor mood worth giving time to. | No event; cut it or render a quiet detail. | Interrupts aren't an inexpensive substitute for responsive objects or good pacing. |

The source provides distinct examples: `I-BANDITS` runs paced, location-gated gossip, independent of touching the bandits; `I-LANTERN` consumes a resource and announces only perceptible thresholds; `I-GONDOLA` updates actual travel state and tells different audiences what they can observe. Read those for **ownership**, not the old scheduler API. If information is essential, also provide a discoverable deliberate action or durable trace. Don't gate progress on waiting for a probability roll. Dangerous clocks need a visible warning and a way to respond, not just elegant code.

## Decide what time changes, not just what it says

| Kind of thread | State to write down | Playtest that distinguishes it |
| --- | --- | --- |
| Local performance (conversation or rehearsing) | Armed condition, heard/finished phase, pause, restart or resume policy. | Leave before a beat, wait outside, return. Is the absence of a line due to pause or only lack of an audience? |
| Independent process (spoilage, moving actor, ferry) | World facts change even without the player present; narrate only within perceptual scope. On return, leave a durable, reliable sign of what changed when it matters. | Leave before the change, wait out of range, re-enter from both sides. Compare current objects/exits and text. |
| Delayed consequence (after eating, sending a message, raising a signal) | Save the pending cause explicitly. Removing the source object or changing rooms doesn't necessarily cancel it. If the consequence is cancelable, say by what. | Save or leave just after triggering; test completion and cancellation. Is the effect still correct after losing the original item? |
| Intervention window (hunter finds tracks, a guard follows a signal) | Warning, mutable world condition, decision time, and two outcomes. Direct action and timeout can use the same transition helper when they converge. | Do nothing; intervene just in time; intervene too late. The description/ending must report the changed result, and neither phase should resolve twice. |

The [source audit](../../../../docs/BEYOND-ZORK-SOURCE-AUDIT.md#findings-that-change-how-we-write) traces Beyond Zork's hunter, market cake, truffle, Implementors and finale across object actions, rooms and interrupts. For each new consequential thread, mark **when it starts, what progresses, who notices, what can change the outcome, and how it ends**. If two threads overlap, exercise them on the same command with WAIT as well as normal movement; do not let an optional quip hide a warning, a choice or the final result. Keep variation separate from the ordering of meaningful beats.

## Our clock, not Beyond Zork's macros

Read [`zork/clock.zil`](../../../../zork/clock.zil), [macros](../../../../zork/macros.zil), the [main loop](../../../../zork/main.zil) and [movement/WAIT](../../../../zork/verbs.zil).

- `<ENABLE <QUEUE I-ROOM-EVENT 2>>` schedules and enables an entry for that routine. `QUEUE` sets the tick and returns the entry; it **does not enable** it. `INT` finds the entry by routine or creates it if absent. `ENABLE`/`DISABLE` set the entry's enabled bit; disable is not removal or a tick reset. To re-arm with a new delay, queue and enable explicitly.
- A positive tick fires on its Nth eligible clock pass and rests at zero unless rescheduled. The movement command that calls `M-ENTER` can already count as the first pass. Inside an enabled callback, plain `QUEUE` can set its next delay without allocating another slot. A negative tick is recurring on every eligible pass; prefer a finite event or explicitly spaced pulses to a permanent interrupt. `C-TABLE` has 30 entries on this base; stale distinct callback names still take slots. Avoid one interrupt per fixture.
- The main loop clocks successful parses with explicit exclusions such as SCORE and SAVE; visible “nothing useful happened” is not necessarily a parse failure. WAIT may call the clock multiple times and stop early when a callback reports output. Think in **eligible clock passes**, not commands, seconds or choice-menu openings.
- Our normal `GOTO` calls the destination's `M-ENTER`; it doesn't run Beyond Zork's `M-EXIT` lifecycle. Check location/state again when the callback runs and disable a local event without printing or advancing its story phase offstage. For intentionally independent processes, keep the simulation running and gate only what gets printed. For a local thread, on re-entry re-arm only if unfinished; choose explicitly whether to restart the lead-in or resume remaining time. Do not borrow the historical `DEQUEUE` calls.
- A separate callback queued from inside a callback can have different first timing depending on existing slot order: a new slot is allocated before the scan cursor, but an existing slot not yet visited can count this pass. For tightly spaced phases, prefer one callback with an explicit phase, or use a book-state deadline. Test the handoff after both a fresh run and a revisit/re-arm; do not assume `QUEUE ... 1` always waits until the next command.

## Small pattern: an offstage rehearsal

Add `(ACTION BOOTH-F)` to the relevant room, or merge the entry case with its existing room action. The scene has two optional beats, independent of the player's experiments; nothing is unlocked by waiting for them. This version starts a fresh lead-in on re-entry and remembers which beat has already been heard.

```zil
<GLOBAL REHEARSAL-HEARD 0>

<ROUTINE BOOTH-F (CTX)
 <COND (<AND <EQUAL? .CTX ,M-ENTER> <L? ,REHEARSAL-HEARD 2>>
        <ENABLE <QUEUE I-REHEARSAL 2>>)>
 <RFALSE>>

<ROUTINE I-REHEARSAL ()
 <COND (<OR <NOT <EQUAL? ,HERE ,BOOTH>> <G=? ,REHEARSAL-HEARD 2>>
        <DISABLE <INT I-REHEARSAL>>
        <RFALSE>)>
 <SETG REHEARSAL-HEARD <+ ,REHEARSAL-HEARD 1>>
 <COND (<EQUAL? ,REHEARSAL-HEARD 1>
        <TELL CR "Behind the stage, somebody tries the first note and stops." CR>
        <QUEUE I-REHEARSAL 3>)
       (T
        <TELL CR "The same note returns, held until another voice joins it." CR>
        <DISABLE <INT I-REHEARSAL>>)>
 <RTRUE>>
```

For an in-book example, read Station Minus One's [`SN-WINDOW-F` and `I-SN-WINDOW`](../../../../books/station-minus-one/sn-annex.zil). It arms only after proof of the train and gives two separately paced voices. The player can skip both and still investigate the coin deliberately; that discovery changes the reply at a different object. The voices don't acknowledge a command in place of its own response.

Verify through the parser: not on room entry too early; direct command text before the ambient paragraph; leave before/between beats and get no offstage line; persist heard phase **and pending schedule** through save/reload; return, finish, and don't repeat; test WAIT separately from ordinary actions and an excluded command. Verify the deliberate alternative and unchanged ending path. If the book has choice UI, opening/querying choices must not advance time or reveal knowledge the reader hasn't earned; a chosen command may. Station's [focused regression](../../../../books/station-minus-one/test/test_walkthrough_overheard.lua) checks the offstage, re-entry, persistence and companion cases. Keep also one reader-oriented transcript for cadence: is there room to think between the two lines?
