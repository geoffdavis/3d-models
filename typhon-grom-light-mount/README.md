# Arrma Typhon Grom light mounts

| Rear | Front |
| --- | --- |
| ![Rear mount](images/rear.png) | ![Front mount](images/front.png) |

Front and rear LED mounts meant to survive crashes that broke an off-the-shelf
light kit.

The brushed and brushless Typhon Grom share a chassis, so the mounts are meant
for both. The front one is shaped to a red metal shock tower, which may not
match the stock part.

> **Being test-fitted.** The LED strip fits the rear pocket. The first rear print
> reached too far forward to line up with its screw holes; cutting 1.5 mm off by
> hand let the screws in, and the tab is now that much shorter. The light has since moved
> 3.5 mm closer to the screws, which isn't printed yet. The first front
> print fitted, but left a gap behind each light and aimed them upward; the
> tilted lights and the wedges that fix this aren't printed yet. The screw spacings (rear 10 mm, front 19 mm, all M2.5) and the LED strip are
> measured, its thickness (2 mm) only roughly. Sizes marked `PHOTO` in `grom_dims.scad` are scaled off
> photos of the broken kit parts; those marked `PLACEHOLDER` are guesses.
> Check them against your car before driving.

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
front. The tab ends 2 mm in front of the hole centres (`post_front`) to clear
that block.

The light sits as close behind the screws as their heads allow (`screw_back`),
and reaches 10.7 mm behind the hole centres. Its edges are rounded so they catch
less.

The wires leave through the back wall, 2 mm from the end, so a crash can't catch
them as easily. The hole starts as a slot, so the strip slides in from the open
end with its wires still attached. Then glue in the small end plug, which holds
the strip and closes the slot. Zip-tie the wires to the hole in the gusset
beside them.

## Front

![Front mount on the shock tower](images/front_on_tower.png)

Two separate 5 mm LEDs, 28 mm apart, one on each arm of the V-shaped shock
tower, so you can see which way the car points. The kit's three LEDs are only
about 7 mm apart. The lights sit between the shocks, which limits how far apart
they can go, and the plate that joins them stays below the V so a finger can
still reach through to the body latch. There is about 19 mm between the hoods.
The backs of the lights overhang the sides of the V a little, but nothing covers
its middle 17 mm, going by the outline of a spare tower traced from a photo.

The tower's face leans back on the car, by about 10 degrees judged by eye, so the
lights tip down by the same amount to shine level. Change `face_lean` in
`grom_dims.scad` if they still aim too high or low.

It bolts to the tower's two open holes and to the two screws below them. The
lower pair are slots: loosen those screws and drop the mount over them. They
need to be about 4 mm longer than the originals. A brace runs from each hood
down to the plate, and each LED's tip sits 1 mm inside its hood.

The tower is flat around the four holes, then its arms bend back. Wedges on the
back of the mount follow that bend, so a knock pushes the lights against the
tower.

Push the LEDs in from the back and lay their wires in the grooves. Put heat
shrink on the legs, then fill the hole behind each LED with hot glue: that holds
it in and keeps its legs off the metal tower.

The wires leave down and outward, where the tower's arms shield them in a flip,
and both pairs come out on the same side. One light's exit is at 7 o'clock seen
from the front. The other's wires run through a channel in the back of the plate,
around the upper screw and across between the screws, and come out just below the
first pair. Lay them in before bolting the mount on; the tower's face then covers
most of the channel. Down the arm and around the bend it holds a bundle 3.9 mm
thick, for wires heat-shrunk over a resistor. Between the screws there is only
room for the two sleeves one above the other: put one in the deep side first and
the other on the step beside it. The sleeves can reach about 20 mm from the LED;
after that the channel is 2.6 by 2 mm, for two plain wires. A rib on the front
makes up for the plastic it takes out. Turn both pairs back behind the tower straight away, to keep them
off the shocks.

The wires come out on the car's right, beside the ESC; `exit_side = "left"` swaps
them over. `join_wires = false` gives each light its own exit, at 5
and 7 o'clock. Bare LEDs need a resistor each, sized for your supply; prewired ones
usually have it.

**Not checked:** clearance to the shocks as they move, and to the black block
below the lower screws.

## Parts

| File | Notes |
| --- | --- |
| `fit_test.stl` | rear only: a thin plate for the screw spacing, and the end of the strip pocket with its plug |
| `rear.stl` | mount, printed on the tab's underside, and its end plug |
| `front.stl` | prints on its back, standing on the wedges; needs supports, from the bed only |
| `front_flat.stl` | the same without the wedges, so it needs no supports but leaves the gap behind the lights |

Only `front.stl` needs supports. Printed this way up, the layers run along the tab and the front plate.
Suggested, untested: PETG or TPU, 4 or more walls.

## Measure first

1. Rear post holes: screw length.
2. Rear LED strip: thickness of any old housing still glued to its back. The
   pocket is 3 mm deep, for the 2 mm strip alone; add the backing to `strip_t`.
3. Front shock tower: whether the two open holes are threaded, or need nuts.

## How this was made

Designed with AI help (Claude) in OpenSCAD. `tools/check.sh` checks for
OpenSCAD warnings, stray bodies, overhangs, the end plug's fit,
that the front mount clears the tower, and that it leaves room for a finger in the tower's valley.
