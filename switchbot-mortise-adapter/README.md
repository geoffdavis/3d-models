# SwitchBot Lock adapter for a mortise lock lever

![Adapter](images/switchbot-mortise-adapter.png)

Lets a SwitchBot Lock work a 1930s mortise lock whose inside control is a
flat brass lever rather than a thumb-turn. One face of the disc has a
rectangular pocket that slips over the stock lever; the other face has a fin,
parallel to the pocket, for the SwitchBot's thumb-turn gripper to grab.

## Fit it to your lock

The defaults are measurements from one lock. Measure yours and set them in
the OpenSCAD Customizer:

- `lever_w`, `lever_h`, `lever_depth`: the lever's width, length and how far
  it sticks out
- `fit_clearance`: added on each side of the pocket; tune it for your printer
- `fin_*`: the fin's size, if your SwitchBot's gripper wants something
  different
- `disc_d`: the disc diameter

## How this was made

Designed with AI help (Claude) in OpenSCAD from measurements of a real
lock, then printed. It's in daily use on that lock, worked by a SwitchBot
Lock.

## Printing

Pocket face down on the bed, fin pointing up. No supports are needed; the
pocket ceiling is a short bridge.
