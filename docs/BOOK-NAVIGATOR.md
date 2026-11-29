# Elsewhere: book architecture navigator

**Author-facing, with spoilers.** Start here when changing a story or
looking for a design to reuse. Each `BOOK-MAP.md` is the book's architectural
overview, not a walkthrough or a transcript.

## How to find work

1. Find the book below. Read **Promise** and **Story spine** to understand the
   player's purpose and which state opens the next act.
2. Read **Districts and scenes** to find the area, its entrances, and what it
   hands back to the main story. “Optional” means it is not needed for an
   existing ending; it can still affect who is present, routes, or the coda.
3. Read **State and boundaries** before editing a gate, device, actor or
   timing routine. These are the things nearby scenes rely on.
4. **Where to edit** names actual files and searchable ZIL identifiers.
   **Reuse and regressions** points to proven patterns and what to rerun.
   Use `walkthrough.txt` when you need real player commands or sample prose.

## Find a book or a working pattern

| Book | Story at a glance | Useful architectural reference |
| --- | --- | --- |
| [Blackout at Meridian](../books/blackout-at-meridian/BOOK-MAP.md) | An anonymous responder reconnects a blacked-out city. | One crew with two real assignments; rooms, things and people split by Beyond Zork roles. |
| [The Pocket Weather Bureau](../books/pocket-weather/BOOK-MAP.md) | An apprentice learns when to use weather and when to let it work. | Independent jobs sharing heat; moving carriage and a shy animal with actual location. |
| [The Station at Minus One](../books/station-minus-one/BOOK-MAP.md) | A closed station has passengers who can still answer. | Verify a hidden presence before deciding its berth; keep personal goodbye separate from its destination. |
| [The Last Broadcast](../books/last-broadcast/BOOK-MAP.md) | A coastal radio investigation separates a record from what really happened. | Scope and corroboration in evidence; optional kindness does not count as proof. |
| [The Bell That Grew Leaves](../books/bell-grew-leaves/BOOK-MAP.md) | A child's ritual offers a way to make a season listen. | Teach failure gently; indirect physical action can affect someone on the other side of an opening. |
| [The Library of Borrowed Tomorrows](../books/borrowed-tomorrows/BOOK-MAP.md) | A day loan can be read for one person or made public. | Reversible possession versus public use; different people actually need different amounts of time. |
| [The Museum of Unsent Signals](../books/museum-unsent-signals/BOOK-MAP.md) | An archive sends a message back without imposing who receives it. | Physically distinguish private custody, public labels and listening. |
| [House of the Ebb](../books/house-of-the-ebb/BOOK-MAP.md) | A missing name and a beacon ask who should be heard. | One piece of evidence admits more than one physical discovery; final gesture and verdict are separate. |
| [Sanitarium](../books/blackwood-horror/BOOK-MAP.md) | A closed institution hides people behind records and warnings. | Build cautious investigation with restricted sight and sound; keep enough fallback evidence to finish. |
| [The Last Door of Battleworld](../books/last-door-of-battleworld/BOOK-MAP.md) | A superhero rescue leads from a strange landing to a choice at the Worldship. | Alternate rescues can converge at a real dilemma; legacy hero options are local, not a shared system. |
| [The Limehouse Killings](../books/limehouse-killings/BOOK-MAP.md) | A detective follows contradictory versions into the same neighborhood. | Optional evidence can add confidence and context without replacing the chain for arrest. |
| [The Silent Vector](../books/silent-vector/BOOK-MAP.md) | An isolated technical contact leaves a choice about disclosure. | Keep access, receipt of evidence and policy choice in separate physical stages. |
| [The Midnight Ledger](../books/the-midnight-ledger/BOOK-MAP.md) | A station record can tell the truth about someone it appears to condemn. | Qualify evidence against a material ledger; reserve judgement for the appropriate place and proof. |
| [The Water That Answers](../books/the-water-that-answers/BOOK-MAP.md) | A coastal investigation follows a warning which might be sent differently. | Observation and corroboration influence a later choice, not the existence of required evidence. |
| [The Last Toymaker's Apprentice](../books/wondertown/BOOK-MAP.md) | A workshop's small, fallible mechanisms help return a sleeping town to motion. | Learn from tools and people in workshops; leave alternative repairs open to the same finale. |

## The source layers

- **World**: for most books, `dungeon.zil` declares rooms, ordinary exits,
  object/actor placement and properties, including links to their behavior.
  Meridian uses `places.zil`, `things.zil`, `rarities.zil`, `people.zil`
  and `monsters.zil` for the corresponding roles.
- **Story behavior**: most books use `actions.zil` for object responses,
  actors, events and the ending. Meridian separates `events.zil`,
  `misc.zil` and local verb/syntax duties. Book-local state belongs here,
  not in a shared second RPG system.
- **Shared parser**: `zork/` supplies default grammar and world behavior.
  Change it only for a genuine parser/runtime issue, not to special-case
  a plot. Keep ordinary paths in real room exit declarations.
- **Evidence**: `test/` and `walkthrough.txt` show what was actually played.
  The [catalog QA](ADVENTURE-CATALOG-QA.md) has play coverage; the
  [Beyond Zork comparison](BEYOND-ZORK-FOUR-BOOK-PLAN.md) is where to compare
  depth, not a duplicate room count in each architecture map.

## Keep the maps useful

A feature chapter, gate or major story change should update the affected
map's spine/district/state row in the same patch. A new episode needs a
clear entry, its effect on the rest of the book, and a regression worth
running, not a line for every room. Correct story maps against tested
behavior, so they describe what ships rather than an old proposal. Put
solutions in the walkthrough and plot notes or scene prose where the
book already keeps them. Use the [storywriting skill](../.opencode/skills/storywriting/SKILL.md)
when drafting a new book or adapting one of these patterns.
