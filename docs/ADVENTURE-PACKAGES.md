# Adventure packages

```
books/<book>/   entry, rooms, objects, prose and local mechanics
zork/           shared Zork parser, turn loop, clock, syntax and verbs
infocom/zork1/  Zork I’s own rooms, objects and puzzle actions
```

Each entry file, including Zork I, loads the same Zork files directly,
in this order, before loading its own code. The original books then load
`zork.book-banner` for their shared [opening credits](WRITING_ADVENTURES.md#the-go-routine-game-entry-point).

```zil
<INSERT-FILE "zork.main">
<INSERT-FILE "zork.clock">
<INSERT-FILE "zork.parser">
<INSERT-FILE "zork.syntax">
<INSERT-FILE "zork.macros">
<INSERT-FILE "zork.objects">
<INSERT-FILE "zork.movement">
<INSERT-FILE "zork.verbs">
<INSERT-FILE "zork.globals">
<INSERT-FILE "zork.helpers">
<INSERT-FILE "zork.extra-syntax">
<INSERT-FILE "zork.extra-verbs">
<INSERT-FILE "zork.scenery">
<INSERT-FILE "actions">
<INSERT-FILE "dungeon">
```

There is no ruleset selector or initialization wrapper. Each book defines
its special mechanics using the shared ZIL routines. Blackwood queues cold exposure on the normal clock; Meridian's
ranks and checks live in Meridian. A book does not import another book or
choose a tabletop system. The reader may still offer
[character selection and printing](CHARACTER-SETUP.md) from data a book exports.

Keep story-specific names and `ZORK-NUMBER` branches in the story. Zork I
defines its own object responses and replaces shared routines in
`infocom/zork1/actions.zil`. A later ROUTINE replaces an earlier one, but an
object's ACTION is bound when the object is defined. Syntax declarations
in both `zork/syntax.zil` and `zork/extra-syntax.zil` accumulate as the files load.

Plural nouns carry `PLURALBIT`. The `A` and `CA` tokens print "some", and
`AGREE` chooses the matching form for a reply.

Run `make test-adventure-packages` to check the dependency graph and load
original stories with access to imported game files blocked. Run
`make test-pure-zil` for parser and walkthrough coverage.

The shared Zork code derives from the MIT-licensed November 2025 Zork I release.
Keep the notices shipped with the sources.


The reader's command-based checkpoints keep their book and preset IDs.
Raw VM saves contain addresses, action IDs and a copy of the dictionary.
The English and German editions of the 14 published originals have distinct
snapshot layout IDs after the vocabulary and scene revisions. They reject
older raw saves before changing the running game. The German edition of The Water That Answers also uses the revised
German grammar and has a separate layout ID from its English edition.
