---
name: "pcb-layout"
description: "HiPR's PCB placement, routing and silkscreen method, learned on Burrito. Use for any board layout, placement, routing, silkscreen or layout review."
---

# PCB layout

Learned on Burrito, HiPR's flight computer (Nov-Dec 2026), and approved rule by rule by Seán, its owner. It carries to
every board. A project's own rule file wins where it is more specific (for HiPR boards: the `hipr-board` skill and
Ogma2's `standing-rules.md`). D-numbers are entries in Ogma2's `decisions.md` or `standing-rules.md`.

Below, "the owner" is the person who owns the board you're working on. You propose and draw; they approve.

## Before any part moves

1. Read the requirements, the schematic and the decided outline first. They are the source of truth. If something
   is missing or contradicts itself, ask; don't fill the gap with a guess.
2. The fab's published capabilities are the rule set: stack-up, track and space, vias, assembly. Look them up and
   cite where each number came from. No margins of our own. Current and safety decisions (fire copper widths and
   gaps) are not fab margin and stay.
3. Reserve the hard copper first: high-current paths, planes, keep-outs, RF.
4. For each chip: open the maker's layout section and cite it in the rule. Never work from memory.
5. Write one distance rule per passive that serves a chip: the part, the chip, the pin, and the distance its job
   needs ("how close can it be whilst still doing its job?"). Resistors, inductors and ferrites too, not only
   capacitors. A rule that any part on the net can satisfy doesn't count. A part that can't make its distance: say
   why and what it would take, and batch those for the owner.
6. A power passive's rule names the pins of both its pads, not one distance: one pad to the power pin it serves,
   the other to the ground pin that closes the loop (D-14Dec.15). In a boost, the SYS-to-GND loop is the one that
   switches.

## Placement

- One subsystem at a time, solved tight, then tessellate the blocks.
- A block is done when all of it is done: the chip, its own parts at their pins, then its copper. Lock it only when
  every rule in it passes.
- What leaves a high-energy rail leaves through its resistor, and that resistor sits at the rail (divider tops,
  sense and monitor lines). A divider's bottom and any filter cap sit at the pin.
- Scarce room goes by consequence: rank a chip's parts by what an upset costs and place them in that order.
- Every connector at the board edge, facing out.
- No free space: pack tighter and make the board shorter.
- Pack like a human board: courtyards nearly touching (they may touch, never overlap); never mix edge-to-edge parts
  with 0.5-2 mm gaps; no passive jutting out of its group; repeated channels laid out identically. Check each block
  for parts that look out of place before the owner opens it.
- Parts sit at 0, 90, 180 or 270 degrees. The one exception: a passive whose rule names both its pads may sit at 45 if
  that closes its loop shortest (D-14Dec.17).

## Copper

- You place vias and each subcircuit's copper, one subcircuit at a time, looking at each as it is solved. Then the
  routes between blocks, if the owner leaves those to you (on Burrito and Churro they do, D-15Dec.1): one connection at
  a time, with a stop for their review after each. The owner does the final clean-up.
- Angles: 0, 45 and 90 degrees only; every corner 45 (arcs allowed on RF); no V dips or peaks; a trace enters a pad
  straight; no jog under 0.25 mm; copper pulled taut between anchors (straight, or one 45 bend and a straight).
- Widths: one ladder (0.15, 0.2, 0.25, 0.3, 0.4, 0.6, 0.8, 1.0, 1.5, 2.0 mm, plus the impedance widths). One width
  between two anchors (pads or vias); a step happens only at a pad or via. A neck is one straight segment, no wider
  than the pad and no longer than 1 mm. No stacked segments of different widths.
- Branches: a T at a pad or via, or a pour. A T off a pad or via moves onto it when either leg is 0.4 mm or wider,
  or a same-net pad lies within 1 mm.
- Same-net pads in a row join with one straight bar along the row, or a pour; never crossing diagonals.
- Differential pairs run coupled at their width and gap from pad to pad; they uncouple only in the fan-out, mirrored.
- Repeated channels get identical copper.
- No pass may lose a net: a net joined before a pass and open after it gets its old copper back.

## Silkscreen

- No part names (reference designators) on the silkscreen by default (D-14Dec.16). A name goes back only where the
  bench needs it: connectors, test points, LED labels, the board's name. Pin-1 and polarity marks stay.
- Text 1 mm minimum, no silly names. LED labels beside their LEDs. Silk clears pads and other text by 0.15 mm, vias
  by 0.1 mm, the board edge by 0.3 mm. Art and text on the back may cross vias that are filled, capped and tented
  (D-16Dec.1).

## Checks

- Every check says how many things it measured and is proven on a planted miss first. Zero misses out of zero
  measured is a failure. A check passes at zero: a leftover nobody will fix gets an approved exception or leaves the
  check's scope.
- A miss has three suspects: the tool, the rule, the board. Clear them in that order. A re-rule that turns a miss
  into a pass goes to the owner.
- A written exception counts as a miss until the owner approves it and its mitigation is drawn or checked.
- A cause goes in the record only once a log or a measurement shows it; until then it is unknown or a labelled guess.
- Count every kind of connection the board needs (nets, rails, plane pads); name any kind not yet counted.

## How the work runs

- The board is the output of replayable scripts until the owner takes it over by hand. Work through code; renders check
  the result, they don't drive the work.
- At each stop: the DRC and ERC output, the unrouted count, a render of each layer, the decisions made and the ones
  you're unsure of, each marked as fixed by a requirement or as engineering judgement.
- A reader who didn't do the work closes each block: a teammate, or a new chat that gets only the files. On Burrito the
  two biggest finds of one day's review came that way.
- Learnings from a review become rules only once the owner approves, written into the project's rule file with their
  go-ahead quoted.
- A lever inside the rules: pick it and keep going. Stop for the owner only if it loosens a fire or safety rule, or at a
  stage boundary, with everything batched.
- Long jobs save as they go. One trial at a time, alone on the machine; nothing is reported or committed until it
  finishes.
