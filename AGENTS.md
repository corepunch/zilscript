# Agent Guidance

Start with [ARCHITECTURE.md](ARCHITECTURE.md). It is the canonical high-level summary of how this repository is structured.

## Fast Orientation

For a book edit, start with the [book architecture navigator](docs/BOOK-NAVIGATOR.md) and the title’s `BOOK-MAP.md`. The walkthrough is the separate record of player commands.

- Entry point for interactive play: [main.lua](main.lua)
- Loader and require integration: [zilscript/base.lua](zilscript/base.lua) and [zilscript/init.lua](zilscript/init.lua)
- Runtime environment and module execution: [zilscript/runtime.lua](zilscript/runtime.lua)
- Parser: [zilscript/parser.lua](zilscript/parser.lua)
- Compiler pipeline: [zilscript/compiler](zilscript/compiler)
- Test orchestration: [Makefile](Makefile)
- Generic pure-ZIL test runner: [run-zil-test.lua](run-zil-test.lua)

## Working Rules For Agents

1. Read [ARCHITECTURE.md](ARCHITECTURE.md) before changing loader, runtime, parser, compiler, or content-loading behavior.
2. Prefer the narrowest layer that actually controls the behavior under change.
3. For compiler issues, start in the most specific emitter or lowering module under [zilscript/compiler](zilscript/compiler).
4. For content or gameplay issues, inspect the relevant adventure folder under [infocom](infocom) or [books](books) before changing engine code.
5. When debugging ZIL-related failures, prefer adding temporary `TELL`/print commands directly in the relevant ZIL routines to expose values, branch choices, and object locations while narrowing the problem. Remove or clearly quarantine this instrumentation before finishing unless it is intentionally part of a test.
6. Validate with the smallest relevant target from [Makefile](Makefile); for broad gameplay regressions, use `make test-pure-zil`.
7. Story prose withholds what must be examined. Follow "Withholding What Must Be Examined" in [docs/WRITING_ADVENTURES.md](docs/WRITING_ADVENTURES.md), and run `make lint-zil` to check vocabulary and object interactions.
8. Books start VERBOSE, so a revisited room never prints only its name, and every death ends the story through `FINISH`. See "The GO Routine" in [docs/WRITING_ADVENTURES.md](docs/WRITING_ADVENTURES.md).
9. Room text follows "Room Descriptions" in [docs/WRITING_ADVENTURES.md](docs/WRITING_ADVENTURES.md): say where the reader is in plain words, give a concrete detail or two, and name each exit with what lies there. Give every important object several verbs beyond EXAMINE ("Rich Interaction").

## Playing Games

To play a game programmatically (e.g. to test playability or run a walkthrough), see [PLAYING.md](PLAYING.md). It documents `llm.lua` for one-command-at-a-time game interaction.

## Writing Adventures

Start with [**storywriting**](.opencode/skills/storywriting/SKILL.md) for a new book, expansion, scene polish or independent craft review. In OpenCode use `skill storywriting`, or ask `@game-writer` to do the work. Design and play one connected moment before scaling. For release, `@qa` separates first-reader observations from technical inspection. A fresh save alone cannot make a spoiled reader blind.

## Generating Companion Choices

To generate and validate a state-aware `companion.zil` for an existing
adventure, invoke the **@companion-author** subagent:

```text
@companion-author Generate, validate, and document complete full-game companion coverage for <game-name>.
```

The agent inventories the world and its state families, plays the adventure,
implements authored choices for every reachable room, executes every emitted
hidden command through the parser from an isolated matching-state restore, and
produces a machine-readable coverage manifest plus coverage and transcript
evidence. A companion numeric-only route must reach an ending;
fallback-only support in a reachable room is not complete coverage. The
authoritative workflow is
[Generating `companion.zil`](docs/GENERATING-COMPANION-ZIL.md); the runtime API
and authoring format are specified in
[Companion ZIL Files](docs/COMPANION-ZIL.md).

## One Zork base

Every book imports the same `zork/` source files directly, in the same order
as Zork I. Do not add a ruleset or init wrapper. Put special mechanics,
vocabulary, rooms and objects in the book.
See [Adventure packages](docs/ADVENTURE-PACKAGES.md).

## Illustrating Adventures

When illustrations are in scope, use [the storybook art guide](ARTSTYLE.md). For a book-local example, see Wondertown's [art direction](books/wondertown/ARTSTYLE.zil), [character bible](books/wondertown/CHARACTER_DESIGN_BIBLE.md) and [action-based illustrations](books/wondertown/illustrations). Choose dramatic beats rather than automatically assigning an image to every room.

## Available Skills

The [adventure skill index](skills/README.md) links the authoring entry point and all specialist skills. Consult the [Beyond Zork feature atlas](docs/BEYOND-ZORK-FEATURES.md) when a scene or system needs a historical example, not a checklist to port into every game.

## Current Repo Notes

- Imported Infocom materials are vendored as regular folders, not git submodules.
- Skills and staged adventure-building guidance live under [skills](skills).
- The root [ARCHITECTURE.md](ARCHITECTURE.md) file is intended to be the first-stop overview for future agent runs.
