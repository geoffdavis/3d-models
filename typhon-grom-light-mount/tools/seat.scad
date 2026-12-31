// Copyright (c) 2026 Geoff Davis
// SPDX-License-Identifier: CC-BY-SA-4.0
// The end plug seated in the rear housing: whatever is left is a collision.
// shift moves the plug up by that much, to prove that the check can fail.
include <../grom_light_mount.scad>
part = "none";
shift = 0;
intersection() {
  rear();
  translate([hs_l / 2 - wire_edge, wall_b, wall_r + shift]) rotate([90, 0, 90]) end_plug();
}
