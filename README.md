# tree-topper-mount

A 3D-printable mount that holds a heavy tin star tree topper (one with a conical metal sleeve) steady on an artificial tree whose top tip is short and floppy.

![Print plate](images/plate_preview.png)

## How it works

It comes in two kinds of part:

- **Top piece:** a tapered core that the star's cone slides over. It has a 40 mm base and ribs for grip. A short hub holds three pockets. An 18 mm bore and a side slot run through it for the star's power cord.
- **Sticks (×3):** 140 mm sticks that you zip-tie to the tree's trunk and branches below the tip. The top end of each stick slides 38 mm up into a pocket. A snap tab clicks into a window in the pocket wall.

To remove a stick, press the tab through the window and pull the stick out.

## Files

| File | What it is |
|---|---|
| `print/tree_topper_all_parts.3mf` | **The whole thing on one plate** (top piece + 3 sticks), sized for a Bambu Lab P2S (256 × 256 mm). |
| `print/sticks_only.3mf` | Just the 3 sticks, for re-printing or testing the snap. |
| `stl/topper_top.stl` | Top piece only. |
| `stl/topper_sticks_x3.stl` | The 3 sticks only. |
| `stl/tree_topper_all_parts.stl` | Everything as one STL. In the slicer, use **Split → To objects**. |
| `topper_mount.scad` | Parametric OpenSCAD source. Set `part` to `"top"`, `"sticks"` or `"assembly"`. |

## Print settings

- PLA, 0.20 mm layer height
- 3–4 walls
- Brim on, no supports
- Print order: "By layer"
- Top piece stands upright. Sticks lie on their side with the snap tab on the bed.

## Adjusting the fit (OpenSCAD)

These are the parameters to change most often:

- `core_base_d` and `cone_taper`: how the core fits inside the star's cone.
- `tab_t` and `tab_len`: how stiff the snap tab is.
- `hook_h`: how strongly the snap holds.
- `pocket_gap` and `win_gap`: clearance between the sticks and the pockets.
- `stick_len` and `slots`: stick length and the number of zip-tie slots.
