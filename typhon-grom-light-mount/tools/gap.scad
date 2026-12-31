// Copyright (c) 2026 Geoff Davis
// SPDX-License-Identifier: CC-BY-SA-4.0
// Overlap of the front mount with the tower behind it.
// shift moves the mount back by that much, to prove that the check can fail.
include <../grom_light_mount.scad>
part = "none";
shift = 0;
intersection() {
  translate([0, 0, -shift]) front();
  tower();
}
