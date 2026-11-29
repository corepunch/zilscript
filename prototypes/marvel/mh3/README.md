# MH3: The Unconvincing Battlefield

A six-room, roughly five-to-ten-minute parser prototype. You play Reed
Richards through his first trap in Murderworld, not through the full adventure.

From the repository root:

```sh
lua5.4 main.lua --text prototypes.marvel.mh3.mh3
lua5.4 prototypes/marvel/mh3/test_walkthrough.lua
```

Try ordinary Zork commands: `LOOK`, `EXAMINE GOBLIN`, `EAST`,
`SEARCH ANVIL`, `NORTH`, `LISTEN TO OUTLET`. Reed can also
`SQUEEZE THROUGH OUTLET` (`ENTER OUTLET` works too). No character sheet,
combat rounds, damage accounting, or dice. The opening has a definite end;
the ducts beyond it are not implemented.

<details>
<summary>Short walkthrough (spoilers)</summary>

1. `NORTH`, `LISTEN TO OUTLET`, `SQUEEZE THROUGH OUTLET`. Going in
   without listening stings but still gets you through.
2. `TURN CUE DIAL`, `DOWN`, `PULL CUTOUT LEVER`.
3. `UP`, `EAST`, `SOUTH`, `OPEN DUCT HATCH`, `WEST`.
4. `LISTEN TO SIGNAL GRILLE`, `PULL BRASS RING`.

Optional prop route, in place of step 1: `EAST`, `SEARCH ANVIL`,
`TAKE WEDGE`, `WEST`, `NORTH`, `PUT WEDGE IN FRAME`, `WEST`.
The latched flap remains open even if the wedge is set down. Putting it in
the stage outlet does nothing useful; the prop isn't electrical equipment.

</details>

## Source and adaptation

Jeff Grubb, [*Murderworld!* (MH-3, TSR, 1984)](https://mshgamer.com/wp-content/uploads/2013/03/TSR6855.MH3_.Murderworld.pdf),
chapter 3, Battle 1 (printed pp. 5–6). The episode takes these beats: the fake
battle with replaceable goblins, the tempting trapped sword, Reed's stretch
through a hazardous outlet, and the shutdown which exposes the duct entrance.
The text, six-room layout, prop wedge, cue dial, and answering taps are new
for this prototype. The source's agility check becomes an observable rhythm
or a recoverable mistake. The projector and port are fictional stage props,
not examples of real electrical work. The Baxter Building prologue, the
other heroes' traps, and the remainder of Murderworld are left out.

This is an unofficial prototype. Marvel characters belong to their
respective rights holders. No original map, boxed text, scan, or art is
included. The files intentionally sit outside `books/` with no catalog
manifest.

## Play and craft check

The cheering stops twice for different reasons: first you take its picture
away, then you take away its power. That makes the turn of the dial visible
without making it the solution. Fighting gives a real observation about
timing instead of a failure screen. Searching beneath an unconvincing anvil
gives a tangible way around the same trap, without requiring the player to
try the sword. The echo of the first recorded cheer is answered by three
irregular taps in the ducts, so the last puzzle has a human reason to exist.

The parser test covers both routes, a failed shortcut, the unsafe first
crossing, the cutout in both positions, hatch visibility and return routes,
saved inventory and latch state, and a fresh historical Zork mailbox. It
also traps random calls during the playable routes. This is an
implementation-author pass, not a blind playtest with the intended audience.
