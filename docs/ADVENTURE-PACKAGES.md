# Adventure packages

```
books/<book>/            book entry, rooms, objects, prose and local mechanics
  rulesets/classic/     Zork verb library, shared by every book
    world/base.zil     parser, loop, vocabulary and common verbs
      core/           runtime state and shared ZIL routines
```

The entry file loads the shared base before its own code:

```zil
<INSERT-FILE "rulesets.classic.init">
<INSERT-FILE "actions">
<INSERT-FILE "dungeon">
```

`world/base.zil` composes movement, room and object actions, parser, main loop,
and clock. `rulesets/classic/init.zil` adds standard Zork vocabulary and
defaults. Each book defines any special mechanics using those same ZIL
primitives. Blackwood queues cold exposure on the normal clock; Meridian's
ranks and checks live in Meridian. A book does not import another book or
choose a tabletop system. The reader may still offer
[character selection and printing](CHARACTER-SETUP.md) from data a book exports.

Keep story-specific names and `ZORK-NUMBER` branches in the story. Zork I
defines its own object responses and replaces a few world routines in
`infocom/zork1/actions.zil`. A later ROUTINE replaces an earlier one, but an
object's ACTION is bound when the object is defined. Where syntax for a verb
comes from both the world and the classic library, its syntax block grows as the files
load.

Plural nouns carry `PLURALBIT`. The `A` and `CA` tokens print "some", and
`AGREE` chooses the matching form for a reply.

Run `make test-adventure-packages` to check the dependency graph and load
original stories with access to imported game files blocked. Run
`make test-pure-zil` for parser and walkthrough coverage.

The shared world derives from the MIT-licensed November 2025 Zork I release.
Keep the notices shipped with the sources.


The reader's command-based checkpoints still use the same book and preset
IDs. Raw VM saves are different: they contain parser and object addresses.
Meridian, Battleworld and The Water That Answers reject raw saves from
before the switch to the shared Zork base instead of loading invalid
addresses. Those three books declare an explicit snapshot layout ID.
