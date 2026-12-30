# Arrma Typhon Grom light mounts

| Rear | Front |
| --- | --- |
| ![Rear mount](images/rear.png) | ![Front mount](images/front.png) |

Front and rear LED mounts meant to survive crashes that broke an off-the-shelf
light kit.

> **Not printed yet.** The screw spacings (rear 10 mm, front 19 mm, all M2.5) and the LED strip are
> measured, its thickness (2 mm) only roughly. Sizes marked `PHOTO` in `grom_dims.scad` are scaled off
> photos of the broken kit parts; those marked `PLACEHOLDER` are guesses.
> Measure them, then print `fit_test.stl` before the full parts.

## Rear

Takes the LED strip out of the kit's eight-window tail light. The kit's bracket
tore through both screw holes and cracked where its tab met the housing, so:

- three gussets tie the tab to a solid back wall;
- the tab is 4.5 mm thick, with the screw heads recessed to leave 3 mm under
  them, so the original screws may still reach;
- the tab is wider, 24 mm against about 18, for more plastic beside the holes.
  They fit M2.5 screws 10 mm apart.

It screws to the tops of the two gearbox posts below the wing mount, where the
kit's light appears to have gone. The gussets are on the screw-head side, so the
tab sits flat on the posts, and they slope down to pass the hinge block just in
front. **Not checked:** clearance to that block.

The wires leave through the back wall, 2 mm from the end, so a crash can't catch
them as easily. The hole starts as a slot, so the strip slides in from the open
end with its wires still attached. Then glue in the small end plug, which holds
the strip and closes the slot. Zip-tie the wires to the hole in the gusset
beside them.

## Front

A bar with two separate 5 mm LEDs, 60 mm apart (`front_sp`), so you can see
which way the car points. The kit's three LEDs are only about 7 mm apart. The
bar bolts to the two open holes in the front shock tower and to the two screws
below them, so a hit can't twist it as easily. The lower screws need to be about
4 mm longer than the originals. (`four_screws = false` uses only the open
holes.) The bar stands forward of the shocks (`shock_fwd`), because there is only
about 40 mm between them. Each LED sits 2.5 mm inside the bar. Judging by a photo, the bar's face is about level
with the bumper's front edge, so the bumper shares a head-on hit.

Push the LEDs in from the back, lay the wires in the grooves, and glue them in.
Bare LEDs need a resistor each, sized for your supply; prewired ones usually
have it. The screws go in from the front, down the four deep holes, with 4 mm of
plastic under their heads. A 0.3 mm skin covers each screw hole so it prints
without support: push the screw through it.

**Not checked:** whether the lower screws seat level with the tower's face, and
clearance to the bumper mount below them and to the shocks as they move. The body
shell's nose ends behind the tower, so it is out of the way.

## Parts

| File | Notes |
| --- | --- |
| `fit_test.stl` | thin plates for the rear and tower screw spacings, the end of the strip pocket with its plug, and one LED socket |
| `rear.stl` | mount, printed on the tab's underside, and its end plug |
| `front.stl` | prints face down |

No supports. Printed this way up, the layers run along the tab and the beam.
Suggested, untested: PETG or TPU, 4 or more walls.

## Measure first

1. Rear post holes: screw length, and distance forward to the hinge block.
2. Rear LED strip: thickness of any old housing still glued to its back. The
   pocket is 3 mm deep, for the 2 mm strip alone; add the backing to `strip_t`.
3. Front shock tower: whether the two open holes are threaded, or need nuts, and
   whether the lower screws seat level with the tower's face.
4. How far the shocks' bolt heads stick out in front of the tower's face.

## How this was made

Designed with AI help (Claude) in OpenSCAD. `tools/check.sh` checks for
OpenSCAD warnings, stray bodies, overhangs and the end plug's fit.
