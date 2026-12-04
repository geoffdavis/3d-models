# Raspberry Pi DIN rail mount for M2.5 hex standoffs

![Printed all-in-one mount](images/print.jpg)

A plate that holds a Raspberry Pi (standard 58 × 49 mm hole pattern) on M2.5
hex standoffs and screws to a Voron 2.4 `pcb_din_clip`, for tool-free mounting
on a DIN rail.

This is a from-scratch parametric remake of
[Raspberry Pi DIN rail mount for M2.5 hex stand-offs](https://www.printables.com/model/140398-raspberry-pi-din-rail-mount-for-m25-hex-stand-offs)
by Greg K (CC BY 4.0). The overall shape and the nut-slot idea are his.
Changes from the original:

- Clip holes 31.5 mm apart, to fit the Voron 2.4r2 `pcb_din_clip` (the
  original's are 50.4 mm apart).
- Pi holes opened up to 3.3 mm so M2.5 screws pass freely; at 3.0 mm the
  screw cuts into the boss and can crack it.
- Bigger bosses (4.5 mm radius instead of 3.7), so the walls beside each nut
  slot are about 1.85 mm thick instead of about 1 mm.
- Bridging steps above the nut slots, so their ceilings print without
  loose strands.
- At least 2.5 mm of material between the clip counterbores and the
  lightening windows.
- Fully parametric in OpenSCAD.

## Which STL

![All-in-one mount, rendered](images/rpi_din_mount_all.png)

| File | Clip screw holes (x, mm) |
| --- | --- |
| `rpi_din_mount_all.stl` | all six below; the outer pair (±25.2) also fits the original 50.4 mm clip |
| `rpi_din_mount_left.stl` | −25.2 and +6.3 (reuses the original's left hole) |
| `rpi_din_mount_center.stl` | −15.75 and +15.75 |
| `rpi_din_mount_right.stl` | −6.3 and +25.2 (reuses the original's right hole) |

The all-in-one version has a solid bar, since there's no room for lightening
windows between that many holes.

![Left and all-in-one versions](images/print_left_and_all.jpg)

Top: the left version, screwed to a Voron 2.4r2 `pcb_din_clip`. Bottom: the
all-in-one version.

## Hardware

- 4× M2.5 nuts, in the slots in the bosses
- 4× M2.5 hex standoffs and screws for the Pi (and a HAT, if you use one)
- 2× small screws (M2-size) from the top of the plate into the clip's 1.9 mm
  pilot holes; open up `clip_hole_d` and `clip_cbore_d` for anything bigger

## Assembly

1. Screw the mount to the DIN clip.
2. Drop the nuts into the boss slots.
3. Run the standoffs through the Pi and finger-tighten them into the nuts.
4. Fit the HAT, if any, and screw it to the standoffs.

## Printing

Print flat, bosses up. The ceiling of each nut slot has two bridging steps
(a wall-to-wall strip, then a square) so the bridge isn't broken by the screw
hole. Set `bridge_layer_h` to your layer height; the STLs use 0.2 mm. If the
slots still sag on your printer, add supports in them.

## How this was made

Designed with AI help (Claude) in OpenSCAD, then printed and test-fitted
with a Raspberry Pi, M2.5 standoffs and a Voron 2.4r2 DIN clip. The first
prints showed screw holes that were too tight, nut-slot walls that
cracked, and loose strands hanging into the nut slots; all three were fixed
and confirmed in later prints.

![Two printed mounts](images/print_before_after.jpg)

Two test prints of the all-in-one version: top, before the nut-slot bridging
steps; bottom, with them.

## Customizing

Open `rpi_din_mount.scad` in OpenSCAD and use the Customizer:
`clip_position` picks the hole layout, and `clip_spacing` adapts it to a
different clip.
