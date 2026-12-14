# Minka Aire RF bridge enclosure

![Assembled enclosure](images/assembled.png)

A wall-mount case for the ESP32 stack that bridges Minka Aire RF ceiling
fans to Home Assistant: a D1 Mini32, a D1 mini protoshield carrying an Ebyte
E07-M1101D-SMA (CC1101), and a D1 mini 0.66" OLED shield on top.

> **Not printed yet.** The board dimensions are placeholders from datasheets
> (every one is marked `PLACEHOLDER` in the source). Measure your stack, set
> them, and print `fit_test.stl` before the full case.

It mounts with the boards parallel to the wall:

- the **OLED** faces out through a window in the lid (the firmware rotates
  the display 90° for this);
- the **micro-USB** comes out of a hole in the right side, at the bottom
  board's level;
- the **antenna** screws on through a round hole in the left side, halfway up
  the stack. The SMA jack's threads stick out past the board, so they slide
  down a narrow slot above the hole as the stack goes in; a tongue on the lid
  closes it. The tilt-swivel antenna's hex nut passes through the hole and its
  hinge stays outside;
- two **keyholes** in the back hang it on screws: big end down, slide it down.

Take the antenna off, drop the stack in from the front (jack down the slot),
screw the antenna on through the left hole,
then screw the lid down with four M3 screws into heat-set inserts in the
corner posts, which sit outside the board area. The bottom board rests on four
corner pads; two posts on the lid hold the OLED shield down by its short
edges, clear of the header pins along its long edges.

![Tray](images/tray.png)

## Parts

| File | Notes |
| --- | --- |
| `fit_test.stl` | the back and the bottom of the tray, up past the USB hole; check that the D1 Mini32 fits and the USB lines up |
| `tray.stl` | prints on its back |
| `lid.stl` | prints face down |

## Hardware

- 4× M3 heat-set inserts (Voron M3×5×4 style; measure yours and set
  `insert_d` / `insert_l`)
- 4× M3×6 socket-head screws for the lid
- 2 screws for the keyholes, #6 or M3.5 pan head (set `kh_head_d` /
  `kh_shank_w` for others), 26 mm apart (`kh_spacing`)

## How this was made

Designed with AI help (Claude) in OpenSCAD. Not printed or test-fitted yet.

## Customizing

The `PLACEHOLDER` values in the `[D1 Mini32]`, `[Shields]`, `[OLED window]`,
`[USB]` and `[SMA]` sections describe the stack; set them from calipers.
`clr` (around the D1 Mini32) and `under_clear` (below it) are generous on
purpose until the board is measured. The model refuses to render if the
antenna's hinge would hit the left wall. `part` picks what to render.

`tools/check.sh` runs single-body, overhang and tray/lid collision checks.
