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
- the **micro-USB** comes out of the right side, at the bottom board's level;
- the **SMA** jack comes out of the left side, halfway up the stack, so a
  right-angle antenna screws on outside;
- two **keyholes** in the back hang it on screws: big end down, slide it down.

The stack drops in from the front. The USB and SMA openings are U-slots open
at the top, and tongues on the lid close them. The bottom board rests on four
corner pads; two posts on the lid hold the OLED shield down by its short
edges. Two latch tabs on the lid click into windows in the top and bottom
walls; push them in through the windows with a small screwdriver to open it.

![Tray](images/tray.png)

## Parts

| File | Notes |
| --- | --- |
| `fit_test.stl` | the tray up to the SMA's height; check the pads, USB and SMA before the full print |
| `tray.stl` | prints on its back |
| `lid.stl` | prints face down |

## Hardware

- 2 screws for the keyholes, #6 or M3.5 pan head (set `kh_head_d` /
  `kh_shank_w` for others), 26 mm apart (`kh_spacing`)

## How this was made

Designed with AI help (Claude) in OpenSCAD. Not printed or test-fitted yet.

## Customizing

The `PLACEHOLDER` values in the `[D1 Mini32]`, `[Shields]`, `[OLED window]`,
`[USB]` and `[SMA]` sections describe the stack; set them from calipers.
The model refuses to render if the SMA jack is too short to reach through the
wall with `sma_min_thread` mm of thread to spare. `part` picks what to render.

`tools/check.sh` runs single-body, overhang and tray/lid collision checks.
