# Water monitor riser

A piezo microphone on the toilet supply line picks up vibrations during refills.
A Raspberry Pi can log those events overnight. Repeated refills during quiet
hours are a reason to investigate a possible leak. This project covers the
enclosure only. The removable tray leaves room for your own electronics mount.

## Print files

Choose the [2 mm lid](stl/riser-lid.stl) for stiffness or the [1.2 mm lid](stl/riser-lid-thin.stl) for the original wall thickness. Both use the same [bottom tray](stl/riser-cover.stl).
Import separately into Bambu Studio at 100% in millimetres. Print one of each
with the large flat face down, as exported. Start with PETG, a 0.4 mm nozzle,
0.2 mm layers, four wall loops, five top and bottom layers and 20% infill.
Preview the horizontal holes before printing. Try without supports first.

| Feature | Dimension |
|---|---|
| Assembled exterior excluding screws | 180 × 140 × 55 mm |
| Tray | 174.4 × 134.4 × 24 mm |
| Top and slopes | 2 mm or 1.2 mm |
| Skirt and tray walls | 2.4 mm |
| Floor | 3 mm, recessed 0.5 mm |
| Clearance | 0.4 mm per side |
| Cable entry | 6 mm centered on one long side |
| Side fasteners | Eight black M3 × 10 mm pan head screws |

## Assembly

1. Dry-fit the tray inside the skirt with the two cable slots aligned.
   Check the board, power routing and connector clearance before mounting.
   The enclosure has no dedicated Pi standoffs or separate power port.
2. Remove the tray and tap the eight 2.6 mm pilot holes M3 × 0.5.
   Clear chips before adding electronics.
3. Secure the electronics to the tray and lay the mic lead in its slot.
   Lower the lid over the tray and check the cable moves freely.
4. Start all eight screws through the 3.6 mm holes and tighten gently by hand.
   The plastic threads can strip. Keep the enclosure dry. It is vented.

## Design history and source

V7 tested the sloped PETG shell. V8 added a screw-on tray. V9 tucked that
tray inside the skirt to hide the seam. V10 increases the top and sloped
walls from 1.2 to 2 mm to reduce flex while keeping the V9 tray and screw
locations. The thicker shell still needs a physical print test.

Adjust [geometry.inc](geometry.inc) and export each SCAD separately.
Regenerate all three downloadable files after geometry changes.

```sh
openscad --export-format binstl -o stl/riser-lid.stl riser-lid.scad
openscad --export-format binstl -o stl/riser-lid-thin.stl riser-lid-thin.scad
openscad --export-format binstl -o stl/riser-cover.stl riser-cover.scad
```
