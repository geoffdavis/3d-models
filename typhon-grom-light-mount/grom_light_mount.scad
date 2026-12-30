// Copyright (c) 2026 Geoff Davis
// SPDX-License-Identifier: CC-BY-SA-4.0
// Licensed under Creative Commons Attribution-ShareAlike 4.0 International:
// https://creativecommons.org/licenses/by-sa/4.0/

// Front and rear light mounts for an Arrma Typhon Grom.
//
// rear:  replaces the kit's 8-window tail light bracket, which tore through
//        both screw holes and cracked where the tab met the housing. Three
//        gussets join a thicker tab to a solid back wall.
//        x across the car, y rearward (the light shines +y), z up. The tab's
//        underside (z = 0) sits on the two gearbox posts; the gussets are on the
//        screw-head side and slope down to pass the hinge block in front of them.
// front: a bar holding two 5 mm LEDs wide apart, standing in front of the shocks on
//        a block that bolts to the two open holes in the shock tower and, through a
//        braced foot, to the two screws below them. Each LED sits
//        2.5 mm inside the bar. Modelled face down, as printed: x across the car,
//        z = 0 is the front face, +z points back at the car and -y is down.
// Both print as modelled, without supports, so layers run along the
// tab and the beam and a knock doesn't peel them apart.

/* [Part] */
part = "both"; // [both, rear, front, fit_test]

include <grom_dims.scad>   // every light and car dimension lives there

/* [Fit] */
strip_clr = 0.6;     // total, on the strip's length and height in its pocket
strip_t_clr = 1.0;   // on its thickness: room for solder joints and glue behind it
led_clr = 0.3;       // on the LED bore's diameter
head_clr = 0.5;      // on the head recess's diameter

/* [Rear] */
tab_t = 4.5;
tab_w = 24;
screw_back = 7.0;    // screw centres to the housing's back wall
rib_t = 2.4;
wall_f = 1.6;        // window face
wall_b = 2.6;        // back wall, which the gussets push on
wall_r = 2.2;        // floor, roof and closed end
plug_clr = 0.15;     // end plug to its opening, each side
root = 2.5;          // chamfer where the tab meets the back wall

/* [Front] */
beam_h = 12;
beam_end = 6.5;      // bar past each LED's centre
hood_over = 2.5;     // bar in front of the LED's tip
back_over = 1.5;     // bar behind the LED's flange
shock_clr = 1.5;     // bar to the front of the shocks
block_w = 32;
block_h = 10;
four_screws = true;  // also use the tower's lower screws (4 mm longer ones)
foot_w = 24;
foot_edge = 4.0;     // foot below the lower screws' centres: kept short, the bumper mount is close
front_grip = 4.0;    // plastic under the screw heads
flare = 2.5;         // chamfer where the block meets the bar
bridge = 0.3;        // skin over each screw hole so its ceiling prints: push the screw through
wire_w = 3.2;
wire_h = 2.0;

$fn = 48;
e = 0.01;

pk_l = strip_l + strip_clr;
pk_h = strip_h + strip_clr;
pk_t = strip_t + strip_t_clr;
hs_l = pk_l + 2 * wall_r;
hs_d = wall_f + pk_t + wall_b;
hs_h = pk_h + 2 * wall_r;
tab_l = screw_back + post_front;
beam_t = hood_over + led_len + back_over;
front_t = beam_t + shock_fwd + shock_clr;
foot_y = low_hole_drop + foot_edge;

mid_gap = rear_hole_sp - rear_slot - head_d - head_clr;
assert(mid_gap >= rib_t, "no room for the centre gusset between the screw heads");
assert(tab_w / 2 - rib_t >= (rear_hole_sp + rear_slot + head_d + head_clr) / 2,
       "outer gussets foul the screw heads: widen tab_w");
assert(hs_l / 2 - wire_edge - wire_hole_w >= tab_w / 2, "the wire hole is behind the outer gusset");
assert(win_pitch * (win_n - 1) + win_w <= pk_l, "windows are wider than the strip pocket");
assert(block_w / 2 + flare <= shock_in - 1, "the front block fouls the shocks");
assert(front_t <= bumper_fwd + 1.5, "the bar sticks out past the bumper");
assert(four_screws || block_h / 2 < low_hole_drop - head_d / 2, "the front block fouls the screws below the open holes");

module rounded(size, r) {
  linear_extrude(size[2]) offset(r) offset(-r) square([size[0], size[1]], center = true);
}

module slot(d, extra, h) {
  hull() for (s = [-1, 1]) translate([s * extra / 2, 0, 0]) cylinder(d = d, h = h);
}

module rear() {
  difference() {
    union() {
      // housing: back wall at y = 0
      translate([-hs_l / 2, 0, 0]) cube([hs_l, hs_d, hs_h]);
      // tab
      translate([0, -tab_l / 2 + 1, 0]) rounded([tab_w, tab_l + 2, tab_t], 2);
      // root chamfer
      translate([-tab_w / 2, 0, tab_t - e]) rotate([90, 0, 90])
        linear_extrude(tab_w) polygon([[e, 0], [-root, 0], [e, root]]);
      // gussets: both edges and between the screws
      for (x = [-(tab_w - rib_t) / 2, 0, (tab_w - rib_t) / 2])
        translate([x - rib_t / 2, 0, 0]) rotate([90, 0, 90]) linear_extrude(rib_t)
          polygon([[e, 1], [-tab_l + 1, 1], [-tab_l + 1, tab_t], [-screw_back + 2, tab_t + 4.4], [e, hs_h]]);
    }
    // LED strip pocket, open at the +x end to load it; end_plug() closes it
    translate([-pk_l / 2, wall_b, wall_r]) cube([hs_l, pk_t, pk_h]);
    // wires leave through the back wall. The slot is open to the end so the
    // strip slides in with its wires attached; the plug makes it a closed hole
    translate([hs_l / 2 - wire_edge - wire_hole_w, -e, (hs_h - wire_hole_h) / 2])
      cube([wire_edge + wire_hole_w + 1, wall_b + 1, wire_hole_h]);
    // windows
    for (i = [0 : win_n - 1])
      translate([(i - (win_n - 1) / 2) * win_pitch - win_w / 2, hs_d - wall_f - e, (hs_h - win_h) / 2])
        cube([win_w, wall_f + 1, win_h]);
    // screws, heads recessed to rear_grip
    for (s = [-1, 1]) translate([s * rear_hole_sp / 2, -screw_back, 0]) {
      translate([0, 0, -1]) slot(screw_d, rear_slot, 30);
      translate([0, 0, rear_grip]) slot(head_d + head_clr, rear_slot, 30);
    }
    // zip-tie hole for the wires, through the gusset at the open end
    translate([tab_w / 2 - rib_t - 1, -root - 2.2, tab_t + 0.3]) cube([rib_t + 2, 2, 2.8]);
  }
}

// Fills the pocket's open end and the outer part of the wire slot. Prints flat.
module end_plug() {
  c = plug_clr;
  linear_extrude(wire_edge) {
    translate([c, c]) square([pk_t - 2 * c, pk_h - 2 * c]);
    translate([-wall_b, (pk_h - wire_hole_h) / 2 + c]) square([wall_b + 1, wire_hole_h - 2 * c]);
  }
}

module rear_plate() {
  rear();
  translate([hs_l / 2 + 8, 0, 0]) end_plug();
}

module front_screw() {
  translate([0, 0, -1]) slot(tower_head_d + head_clr, tower_slot, front_t - front_grip + 1);
  translate([0, 0, front_t - front_grip + bridge]) slot(tower_screw_d, tower_slot, front_grip + 1);
}

module front() {
  difference() {
    union() {
      rounded([front_sp + 2 * beam_end, beam_h, beam_t], 3);
      translate([0, 0, 1]) rounded([block_w, block_h, front_t - 1], 2);
      hull() {
        translate([0, 0, beam_t - 1]) rounded([block_w + 2 * flare, block_h, 1], 2);
        translate([0, 0, beam_t]) rounded([block_w, block_h, flare], 2);
      }
      // foot, sloped at 45 degrees from the bar so it prints without support
      if (four_screws) translate([-foot_w / 2, 0, 0]) rotate([90, 0, 90]) linear_extrude(foot_w)
        polygon([[0, beam_t - 1], [-beam_h / 2, beam_t - 1], [-beam_h / 2, beam_t],
                 [-foot_y, beam_t + foot_y - beam_h / 2], [-foot_y, front_t], [0, front_t]]);
    }
    for (s = [-1, 1]) {
      translate([s * front_sp / 2, 0, 0]) {
        translate([0, 0, -1]) cylinder(d = led_d + led_clr, h = beam_t + 2);
        // flange seat, loaded from the back
        translate([0, 0, beam_t - back_over - led_flange_t])
          cylinder(d = led_flange_d + led_clr, h = 10);
      }
      // wires: along the back towards the block, then out of the top edge
      translate([s * (front_sp / 2 + block_w / 2 + flare + 2.5) / 2, 0, beam_t - wire_h / 2 + 1])
        cube([front_sp / 2 - block_w / 2 - flare - 2.5, wire_w, wire_h + 2], center = true);
      translate([s * (block_w / 2 + flare + 2.5 + wire_w / 2) - wire_w / 2, -wire_w / 2, beam_t - wire_h])
        cube([wire_w, beam_h, wire_h + 1]);
      // screws, driven from the front through the bar
      translate([s * tower_hole_sp / 2, 0, 0]) front_screw();
      if (four_screws) translate([s * low_hole_sp / 2, -low_hole_drop, 0]) front_screw();
    }
  }
}

// Thin plates for the rear and tower screw spacings, the open end of the strip
// pocket with its plug, and one end of the front bar.
module fit_test() {
  intersection() { rear(); translate([-50, -50.05, 0]) cube([100, 50, 1.6]); }
  translate([-8, 8, 0]) intersection() {
    translate([-hs_l / 2 + 9, 0, 0]) rear();
    translate([0, 0.05, 0]) cube([10, 20, 30]);
  }
  translate([-20, 8, 0]) end_plug();
  translate([-front_sp / 2 + 14, 14, 0]) intersection() {
    front();
    translate([front_sp / 2 - 6, -20, -1]) cube([20, 40, 40]);
  }
  translate([0, -24, -(front_t - 1.6)]) intersection() {
    front();
    translate([-50, -50, front_t - 1.6]) cube(100);
  }
}

if (part == "rear") rear_plate();
if (part == "front") front();
if (part == "fit_test") fit_test();
if (part == "both") {
  color("DimGray") rear();
  color("DimGray") translate([0, 45, front_t]) rotate([180, 0, 0]) front();
}
