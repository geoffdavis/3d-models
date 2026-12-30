// Copyright (c) 2026 Geoff Davis
// SPDX-License-Identifier: CC-BY-SA-4.0
// Licensed under Creative Commons Attribution-ShareAlike 4.0 International:
// https://creativecommons.org/licenses/by-sa/4.0/

// Light and car dimensions (mm) for the Typhon Grom light mounts.
// MEASURED    = measured on the car or the lights
// PHOTO       = scaled off a photo of the kit's broken part on a ruler, +-0.5 or so
// PLACEHOLDER = a guess: measure it before printing the full part

/* [Rear mounting screws] */
rear_hole_sp = 10.0;  // MEASURED: centre to centre
rear_slot = 0.4;      // extra hole length across the car, for print tolerance
screw_d = 2.9;        // clearance hole for M2.5 (MEASURED: the car's screws)
head_d = 5.5;         // roomy for an M2.5 cap or button head (about 4.5 to 5)
post_front = 3.5;     // PLACEHOLDER: from the post holes forward to the hinge block (kit tab: ~2.8)
rear_grip = 3.0;      // PLACEHOLDER: plastic under the head; keep near the kit's tab thickness
                      //   so the original screws still reach

/* [Rear LED strip, removed from the kit's housing] */
strip_l = 28.64;      // MEASURED: length
strip_h = 5.73;       // MEASURED: height
strip_t = 2.0;        // MEASURED, approximate: thickness of the bare strip; add any old housing
                      //   still glued to its back
wire_edge = 2.0;      // MEASURED, approximate: wire hole to the housing's short edge
wire_hole_w = 2.5;    // PLACEHOLDER: wire hole along the housing
wire_hole_h = 3.0;    // PLACEHOLDER: ...and its height, for the two wires
win_n = 8;            // PHOTO
win_pitch = 3.45;     // PHOTO
win_w = 2.4;          // PHOTO
win_h = 4.0;          // PHOTO

/* [Front LEDs: two 5 mm round LEDs] */
led_d = 5.0;          // nominal lens diameter
led_flange_d = 5.8;   // nominal
led_flange_t = 1.0;   // nominal
led_len = 8.6;        // nominal: flange base to tip
front_sp = 60;        // PLACEHOLDER: between the two lights

/* [Front shock tower: two open holes, and two screws below them] */
tower_hole_sp = 19;   // MEASURED, rounded: centre to centre
tower_slot = 0.4;     // extra hole length, for print tolerance
tower_screw_d = 2.9;  // clearance hole for M2.5 (MEASURED)
tower_head_d = 5.5;   // roomy for an M2.5 cap or button head
shock_in = 20;        // PHOTO, rough: car centreline to the inside of a shock
shock_fwd = 11;       // shock bolt heads in front of the tower's face where the mount bolts on: about
                      //   9.5, from a photo scaled by a MEASURED 15.55 (bolt head to the back of the
                      //   tower's end), plus 1.5 for the error in that
bumper_fwd = 24;      // PHOTO, rough: bumper's front edge in front of the tower's face; the metal
                      //   skid plate reaches further
low_hole_sp = 14;     // MEASURED, approximate: the tower's lower screws, centre to centre
low_hole_drop = 8;    // MEASURED: from the open holes down to the lower screws
