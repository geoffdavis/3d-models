// Copyright (c) 2026 Geoff Davis
// SPDX-License-Identifier: CC-BY-SA-4.0
// What the front mount covers of the open valley between the tower's arms,
// over the finger's width: nearer the arms, the backs of the lights do overhang it.
// shift moves the mount up by that much, to prove that the check can fail.
include <../grom_light_mount.scad>
part = "none";
shift = 0;
linear_extrude(1) intersection() {
  translate([0, shift]) projection() front();
  difference() {
    translate([-finger / 2, valley_y]) square([finger, 20]);
    offset(0.05) tower2d();
    // below the arms, outside the V
    for (s = [-1, 1]) scale([s, 1]) polygon([[8, 0], [30, 0], [30, 8], [16, 8]]);
  }
}
