# Desk-riser shelf system

Add under-shelf storage and accessory mounts to a 20mm walnut monitor riser by
screwing 3D-printed **cleat brackets** to the inner leg faces. The bracket pair
in each bay carries a **rigid spanning board** (you supply it); a **dovetail
front rail** then accepts slide-in **accessories** (headphone hook, pen cup,
phone/watch dock, etc.).

Printer: Bambu Lab X1C, PETG. Nozzle 0.4mm default (clearances note 0.6mm).

## The core decision: print brackets, not the span

The riser bays are **645mm** and **337mm** wide. Two facts kill the obvious
"print a long shelf box and screw it to the legs" idea:

1. **Build volume.** The X1C bed is 256mm. Neither bay fits in one piece, so a
   printed shelf would have to be glued/bolted from segments — joints right
   where the bending stress peaks.
2. **PETG creep.** PETG deforms slowly under sustained load. A thin printed
   shelf bridging 500mm+ sags over weeks even if it survives day one. A quick
   beam check: a 205×5mm PETG strip over the 533mm free span deflects ~**27mm**
   under a 2kg point load — before creep.

So the printed parts only ever take a **short cantilever** at each leg, carried
by a diagonal web in **compression** (FDM's strong direction). The long span is
handled by a stiff board:

- 12mm plywood over the same 533mm span under 5kg: **~0.8mm** deflection.
- 18mm plywood / walnut: **~0.2mm**.

That is the mechanical advantage you asked about — keep the plastic near the
supports and let a cheap rigid board do the spanning.

## Parts

| File | What it is | Qty |
|---|---|---|
| `cleat-bracket.scad` | L-bracket w/ diagonal web; screws to inner leg face, board rests on the ledge | 2 per bay |
| `tslot-rail.scad` | Dovetail front-rail segment; screws to board top, accepts accessories | ceil(edge / 200mm) |
| `headphone-hook.scad` | Example slide-in accessory (dovetail foot + post + headband bar) | as wanted |

## Key dimensions

Bracket (per leg): footprint **56 × 90 × 90mm**. Mounts with 4× #8 wood screws
into the 20mm walnut face (countersunk from the bay side). Ledge supports the
board over a 50mm overlap and can pin it with 2× #6 screws from below.

Rail segment: **200 × 28 × 13mm**, dovetail groove 12mm throat / 18mm base /
8mm deep, 2× #6 mount screws. Tile segments end-to-end.

Accessory foot: same dovetail, shrunk 0.35mm/side for a sliding fit (use 0.5mm
if you print it with the 0.6mm nozzle).

## Board cut list (you supply — ply, acrylic, or a walnut offcut)

| Bay | Span | Board (L × D) | Free center span |
|---|---|---|---|
| Big | 645mm | **633 × ~205mm** | 533mm |
| Small | 337mm | **325 × ~205mm** | 225mm |

Use **12mm minimum**, 18mm to match the walnut look. Board butts both bracket
plate faces and rests on the two 50mm ledges; depth ~205mm leaves the front/back
overhang the riser top has.

## Install sequence

1. Decide the shelf height on the legs. Hold a bracket so the **ledge top** is
   at that line, mark the 4 leg-screw holes through the plate, pilot-drill
   ~12mm into the walnut, screw it on. Repeat on the opposite leg — use a level
   so both ledges share a height.
2. Drop the board onto the ledges, butted against both plates. Optionally pin it
   with 2× #6 screws up through each ledge.
3. Screw rail segments along the board's front edge; slide accessories in from an
   open end.

## Print settings

- PETG, 0.4mm nozzle, 0.2mm layers.
- **Bracket: 4+ walls, 30–40% infill.** Print **on its side** (the 90×90 face on
  the bed) so the load-path fibres run in-plane, not across layers.
- Rail: 3 walls, 20% infill; print on its side (groove facing sideways) to avoid
  support in the undercut.
- Hook: print on its back; the crossbar bridges near the top (light support or
  rely on the rounded profile).

## Other ideas considered

- **No-drill clamp brackets** — possible but the moment from a loaded shelf wants
  positive fastening; screws into 20mm walnut are far stronger.
- **Printed-only segmented tray** — viable for the small bay only; still creeps,
  so the board approach wins.
- **Tension rod under the board** — unnecessary once a 12mm+ board is used.

## Design history

- v1: cleat + supplied-board + dovetail-rail accessory system. Geometry and bed
  fit verified; STLs build in CI.
