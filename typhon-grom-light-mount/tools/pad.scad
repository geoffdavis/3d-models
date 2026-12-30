// Copyright (c) 2026 Geoff Davis
// SPDX-License-Identifier: CC-BY-SA-4.0
// Overlap of a front pad with the tower and with the mount.
// shift moves the pad back by that much, to prove that the check can fail.
include <../grom_light_mount.scad>
part = "none";
shift = 0;
intersection() {
  translate([0, 0, -shift]) pad();
  union() { tower(); front_side(); }
}
