// Copyright (c) 2026 Geoff Davis
// SPDX-License-Identifier: CC-BY-SA-4.0
// Overlap of the front pads with the tower and with the mount.
// shift moves the pad back by that much, to prove that the check can fail.
include <../grom_light_mount.scad>
part = "none";
shift = 0;
for (side = [1, -1]) translate([side * 30, 0, 0]) intersection() {
  translate([0, 0, -shift]) pad(side);
  union() { tower(); front_side(side); }
}
