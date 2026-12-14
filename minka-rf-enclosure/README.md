# Minka Aire RF bridge enclosure

![Assembled enclosure](images/assembled.png)

A wall-mount case for the ESP32 stack that bridges Minka Aire RF ceiling
fans to Home Assistant: a D1 Mini32, a D1 mini protoshield carrying an Ebyte
E07-M1101D-SMA (CC1101), and a D1 mini 0.66" OLED shield on top.

> **Not printed yet.** The stack is modelled from published sizes and photos;
> every unmeasured value is marked `PLACEHOLDER` in `minka_stack.scad`.
> Measure your stack, set them, run `tools/check.sh`, and print
> `fit_test.stl` before the full case.

It mounts with the boards parallel to the wall:

- the **OLED** faces out through a window in the lid (the firmware rotates
  the display 90° for this);
- the **micro-USB** comes out of a hole in the right side, at the bottom
  board's level;
- the **SMA jack's thread** sits in a round hole in the left wall, halfway up
  the stack, so the right-angle antenna screws on and off from outside without
  opening the box; its nut reaches into the hole to cover the thread. The
  thread drops down a narrow slot above the hole as the stack goes in; a
  tongue on the lid closes the slot;
- two **keyholes** in the back hang it on screws: big end down, slide it down.
  The screw heads sit in pockets sealed from the inside, so they can't touch
  the D1 Mini32's pins.

Drop the stack in from the front (the jack's thread down the slot), screw the
antenna on from outside, then press the lid on: four tabs on its skirt click
into a groove inside the top and bottom walls, with nothing showing outside.
A notch at the bottom seam takes a fingernail or small screwdriver to open it.
The bottom board rests on four corner pads; two posts on the lid hold the OLED
shield down to the right of the display, between the pin rows, and the SMA
jack in its slot holds the left end. (`closure = "screw"` builds the earlier
version instead: four M3 screws into heat-set inserts in corner posts.)

![Tray](images/tray.png)

## The stack model

![Stack model](images/stack.png)

`minka_stack.scad` models the stack itself: the D1 Mini32 (39.18 × 31.18 by calipers, with the
ESP32-WROOM-32 and micro-USB), its pin tails, the header columns, the
protoshield with the E07 and its SMA jack, the jumper wires, the OLED shield
with its display and pins, and the fixed right-angle antenna as mounted (whip up
the wall). The enclosure sizes itself from it, and `tools/check.sh` fits them
together:

- **seated**: the stack in place against the tray and the lid;
- **drop-in**: the stack's whole path from above to its seat, so the SMA jack
  has to clear the slot on the way down;
- **antenna**: the mounted antenna against the tray and the lid;
- each of those again with every part grown 0.3 mm, for real clearance;
- and the lid's hold-down posts, which must reach the OLED shield.

## Parts

| File | Notes |
| --- | --- |
| `fit_test.stl` | the back and the bottom of the tray, up past the USB hole; check that the D1 Mini32 fits and the USB lines up |
| `tray.stl` | prints on its back |
| `lid.stl` | prints face down |

## Hardware

- 2 screws for the keyholes, #6 or M3.5 pan head (set `kh_head_d` /
  `kh_shank_w` for others), 26 mm apart (`kh_spacing`)
- with `closure = "screw"` only: 4× M3 heat-set inserts (Voron M3×5×4 style)
  and 4× M3×6 socket-head screws

## How this was made

Designed with AI help (Claude) in OpenSCAD. Printed and test-fitted
(2026-12-14). The first print came out 0.8 mm looser than modelled in X and Y,
so a locating rim around the Mini32's PCB takes up that play (`rim_gap`,
`print_grow`). With the lid on, the stack also rattled about 1 mm in Z, so the
lid's hold-down posts reach `press_extra` past the modelled shield. The second
print fits.

## Customizing

The `PLACEHOLDER` values in the `[D1 Mini32]`, `[Shields]`, `[OLED window]`,
`[USB]` and `[SMA]` sections describe the stack; set them from calipers.
`clr` (around the D1 Mini32) and `under_clear` (below it) are generous on
purpose until the board is measured. The model refuses to render if the
antenna's elbow would hit the left wall, or if its nut can't cover
`min_engage` mm of the jack's thread. `part` picks what to render.

`tools/check.sh` runs single-body, overhang, tray/lid collision and stack fit
checks.
