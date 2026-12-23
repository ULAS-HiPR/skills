---
name: "hipr-board"
description: "HiPR (Ogma2) board rules on top of pcb-layout: where the rules live, commits, JLC, fire copper, holes, connectors, ordering. Use on any HiPR PCB."
---

# HiPR boards

For Burrito, Churro, Salsa, Fajita and any other HiPR PCB, on top of the `pcb-layout` skill and the
`hipr-avionics` skill. The rules came from Burrito and Churro and live in their repository, ULAS-HiPR/Ogma2. "The
owner" is the person who owns the board you're working on.

## Where the rules live

- Before any session, read in order, in Ogma2: `AGENTS.md`, `standing-rules.md`, `decisions.md`, `current-system.md`.
  Then the board's README, and its own repository if it has one.
- `standing-rules.md` is the live record: each rule with its date, its D-number and the words it was approved in,
  appended only. A later rule wins; a superseded entry stays, marked. This skill summarises it as of 22 Dec 2026: where
  the two differ, the file wins, and say so.
- Seán, who owns Ogma2, approves every rule in `standing-rules.md`. If a review teaches something every board should
  follow, write it up for the person to put to him. It goes in only after he approves, with his go-ahead quoted.

## Repository writes

- Show the board's owner the diff and wait for their yes before any commit, push, rename in the repo or order. Changes
  go on a branch, by pull request. The exception is Seán in Ogma2, who pushes reviewed work straight to main
  (D-23Nov.19).
- An architecture change updates `decisions.md`, `current-system.md`, the affected interface or chapter, and
  appends `project-log.md`, in one commit.
- The board repositories are public: no datasheets, private correspondence or personal data.

## Fab rules

- JLCPCB's published capabilities are the rule set, with no margin of our own (D-23Nov.17). Cite each number.
- Fire copper: 1.0 mm wide, 0.5 mm gaps, never loosened.
- Copper 0.4 mm from the board edge (Burrito Rev A, D-10Dec.1; also clears a V-cut).
- A thermal hole under a chip is a board via, not a plated hole in the footprint: JLC's via filling doesn't apply to
  pads (D-17Dec.3, D-17Dec.4).
- Filled and capped vias (D-22Nov.29). A pin boxed in by its neighbours may escape through a via between a 0402's two
  pads, under its body.
- Two vias of one net whose drills sit closer than 0.25 mm edge to edge lose one.
- Mounting holes: a 4 mm washer circle round each hole's centre keeps out outer-layer signal copper, courtyards and
  silk; TN0018's 2 mm from a screw hole counts from the hole's 6.4 mm pad, not the drill. Holes lie on a rectangle.
- LGA sensors: the keep-out is the rectangle between the pad rows; no via within 0.2 mm of an LGA courtyard; GND
  leaves each pad outward by a stub like its neighbour's. No via within 0.32 mm of a Tag-Connect's via keep-out.

## Board conventions

- Battery, CAN, pyro and servo use keyed, shrouded, positive-locking connectors, at the edge, facing out.
- Churro and Salsa slide into rails: 4 mm of bare PCB along both short edges, horizontal connectors on the long
  edges only (D-14Dec.1). Churro also has two plated M3 holes with GND rings, inboard of the rail bands (D-15Dec.3,
  which replaced D-14Dec.3's none). Vertical connectors only on Burrito and the CATS Vega.
- Every passive that serves a chip has its distance row in the board's layout spec, and the build checks every row
  (D-24Nov.1).
- Burrito's checks and solvers are in Ogma2, `hardware/burrito/tools/pcb/` (`necks.py`, `junctions.py`, `weird.py`,
  `dpcheck.py`, `wtrace/tees.py`, `silkcheck.py`, `labels.py`, `compact.py`, `tidy.py`, `rr.py`, `fixloss.py`,
  `dupvia.py`, `chk.py`, `bridge_scan.py`). Reuse them on other boards before writing new ones.

## Ordering

- Every board in an order goes in one JLC basket (D-10Dec.5). Before ordering, check each BOM against JLC's own
  stock and pick drop-ins (same footprint, same function); the board's owner approves the swaps; then the order
  goes. No JLC Global Sourcing, no brokers.
- UL finance approves every order before it's placed (since 18 Dec 2026). No approval, no order, even if the basket is
  ready.
- Seán places and pays for the order once it's approved. You never order, pay or email anyone on a person's behalf.
