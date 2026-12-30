// Copyright (c) 2026 Geoff Davis
// SPDX-License-Identifier: CC-BY-SA-4.0
// Licensed under Creative Commons Attribution-ShareAlike 4.0 International:
// https://creativecommons.org/licenses/by-sa/4.0/

// Light and car dimensions (mm) for the Typhon Grom light mounts.
// MEASURED    = measured on the car or the lights
// PHOTO       = scaled off a photo of the kit's broken part on a ruler, +-0.5 or so
// ESTIMATE    = judged by eye on the car
// PLACEHOLDER = a guess: measure it before printing the full part

/* [Rear mounting screws] */
rear_hole_sp = 10.0;  // MEASURED: centre to centre
rear_slot = 0.4;      // extra hole length across the car, for print tolerance
screw_d = 2.9;        // clearance hole for M2.5 (MEASURED: the car's screws)
head_d = 5.5;         // roomy for an M2.5 cap or button head (about 4.5 to 5)
post_front = 2.0;     // tab in front of the hole centres. 3.5 hit the block on the car and held the
                      //   holes too far back; PHOTO: the kit's tab had 2.0 to 2.4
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
led_len = 8.1;        // TEST FIT: flange base to tip, from how far back the LEDs sat in a print (nominal 8.6)

bundle_d = 3.89;      // MEASURED: the wires of one LED where they are heat-shrunk over the resistor
bundle_l = 20;        // MEASURED: ...and how far that reaches from the LED. Beside the resistor it is 3.55 thick,
                      //   so the two sleeves are about 1.8 each, and 2.1 over the resistor

/* [Front shock tower: two open holes, and two screws below them] */
tower_hole_sp = 19;   // MEASURED, rounded: centre to centre
tower_slot = 0.4;     // extra hole length, for print tolerance
tower_screw_d = 2.9;  // clearance hole for M2.5 (MEASURED)
tower_head_d = 5.5;   // roomy for an M2.5 cap or button head
shock_in = 19.4;      // PHOTO, rough: car centreline to the inside of a shock's cap
face_lean = 10;       // ESTIMATE, by eye: the face leans back this many degrees on the car
valley_y = -0.4;      // PHOTO: floor of the tower's middle dip, above the open holes' centres
hinge_y = -9;         // the plate's lower edge, above the black block. TEST FIT: -10 made the screws hard to line up
low_hole_sp = 14;     // MEASURED, approximate: the tower's lower screws, centre to centre
low_hole_drop = 8;    // MEASURED: from the open holes down to the lower screws
low_slot_up = 1.0;    // the slots reach this much higher: a photo of a spare tower reads 7.2

// PHOTO: right half of the tower's outline, traced from a spare one on a ruler.
// Origin midway between the open holes. The face is flat around the
// four holes; each arm then bends back across a 45 degree line and levels off.
tower_t = 3.1;
tower_half = [[0, -0.4], [3.7, -0.4], [5.0, 0.9], [7.6, 5.1], [11.0, 10.5], [14.8, 12.8], [18.2,
  14.5], [26.4, 14.6], [27.1, 13.9], [27.1, 9.2], [25.2, 7.6], [19.5, 7.6], [16.8, 6.5],
  [14.3, 2.0], [8.9, -6.3], [8.2, -8.5], [6.7, -9.2], [5.3, -8.5], [4.6, -5.6], [3.7,
  -4.9], [0, -4.9]];
bend_u = 9.05;        // PHOTO: first bend, measured from the origin at 45 degrees up the arm
bend2_u = 19.45;      // PHOTO: second bend, where the arm levels off
arm_back = 3.0;       // PHOTO, +-0.4: how far the arm's end sits behind the flat face
