---
name: content-writing
description: Write and revise ZIL room, object, character and hint prose whose concrete promises work through the parser.
---

## Put something at stake in the sentence

Start where the reader stands. Give them a spatial anchor, something specific enough to act on and honest information about where the exits lead. Withhold what's hidden until they look under, search, read, listen or otherwise earn it. A detail needn't be a clue; it can distinguish a place, register a consequence or make an NPC worth visiting again.

Write the verbs the detail invites. A refusal from a reluctant witness should sound unlike a jammed machine. Let a costly mistake be legible in advance; language mustn't imply harm when a harmless experiment was meant. A quiet NPC need not have three topics. What is the character doing here when we don't question them, what might change their mind, and what would *they* notice about our actions? Pick a behavior that expresses this life; don't build a conversation tree or daemon just to satisfy a count.

For direct speech, put the character's words in quotation marks and give
one telling physical beat: what their hands are doing, what interrupts
them, or how they speak differently once the pressure lifts. Let another
person answer, mishear, or finish the line if it reveals a relationship.
Prefer a small action to an adverb that merely labels the emotion. A
question should get the answer this person would give about that subject
*at this moment*, not a paragraph the author wants every reader to see.
Use `THE`/`CTHE` for actual actor references where it reads naturally;
keep authored speech and its punctuation intact. See the
[conductor and conversation audit](../../../docs/BEYOND-ZORK-DIALOGUE.md).

For an ending, pay off a verb, place, person or question the player remembers. Offer choice if the alternatives express a real tension. For hints, direct attention before naming the action. For [companion choices](../../../docs/GENERATING-COMPANION-ZIL.md), label the intention in natural language and test its actual hidden command in the matching state. Never promise success before the player can know the outcome.

## Give each visible fact one owner

- Introduce fixed geometry and relationships in room text; let a portable or newly discovered focal item own its first appearance. Do not describe one arrival twice. Use an object's `LDESC` for presence after movement, not its whole EXAMINE paragraph.
- Keep changing states in dynamic room `M-LOOK` or a single object `DESCFCN`. Untouched `FDESC` can shadow `DESCFCN`; `NDESCBIT` suppresses ordinary listings. Test before and after change, TAKE/DROP and the return visit. Hidden items do not appear on LOOK just because the author knows they're there.
- Words teach input. Give conspicuous objects, people and clues `SYNONYM` head nouns and `ADJECTIVE` modifiers taken from their actual descriptions, including changed states. Use real scoped scenery when it needs verbs or aliases; use `PSEUDO` for genuinely trivial, single-word scenery. Distinguish lookalikes by perceivable features, not internal IDs.
- When sound or smell is a clue, try the bare sensory verb before the source is known, the named verb once identified, and both from just out of perceptual range. An audible thing may still be out of reach. A partition or silenced source should change what the player can sense as well as what LOOK says. See the [Beyond Zork source audit](../../../docs/BEYOND-ZORK-SOURCE-AUDIT.md#findings-that-change-how-we-write).
- Repeat a full phrase lifted from the output through the real parser: if the bell is described as small and brass, try `RING SMALL BRASS BELL`. Test a reasonable second phrasing, a repeat and a failed approach. Verify the intended object reacted, not merely that something printed. Run `make test-book-vocabulary` and applicable interaction checks.
- Object identity is not a fixed English string. Refer to the right recipient and set the salient pronoun when appropriate; don't assume article/case/link behavior the substrate hasn't implemented. A reader link must do what the visible phrase leads a player to expect. Typed commands remain first-class.
- Prefer `<TELL "It is lying across " THE ,TRENCH ,PERIOD>` when a sentence refers to an actual exposed object by its current display name. Use `CTHE` to start a sentence; use `,PRSO` or `,PRSI` only when that operand really is the referent. `,PERIOD` ends a sentence **and** adds a line break; don't add another `CR` or use it mid-paragraph. Specific descriptive epithets, exact quotations and localized grammatical forms can stay authored. See [object names in prose](../../../docs/BEYOND-ZORK-FEATURES.md#dynamic-prose-is-not-a-hyperlink-protocol). For many existing replies, use the [review-and-render tool](../../../docs/BEYOND-ZORK-FEATURES.md#review-a-batch-of-existing-object-references); never approve replacements solely on a matching string.

Use [Writing Adventures](../../../docs/WRITING_ADVENTURES.md) for description ownership, vocabulary and discovery details, or the [living scene dissection](../storywriting/references/living-scenes.md) for a source-backed example of ambient hints alongside object interaction.
