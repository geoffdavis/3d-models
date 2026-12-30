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
// front: two 5 mm LEDs, one on each arm of the V-shaped shock tower, joined by a
//        plate below the V so that a finger can still reach through it to the
//        body latch. Bolts to the tower's two open holes and the two screws below.
//        x across the car, y up from the open holes, z forward; z = 0 is the
//        tower's face.
// Both print as modelled, without supports, so layers run along the
// tab and the beam and a knock doesn't peel them apart.

/* [Part] */
part = "both"; // [both, rear, front, front_on_tower, fit_test]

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
front_sp = 28;       // between the two lights: as wide as the shocks allow
light_y = 6.5;       // lights above the open holes: the hoods stay on the tower's arms
plate_t = 4.0;       // plastic under the screw heads
hood_wall = 1.9;
hood_over = 2.5;     // hood in front of the LED's tip
flange_z = 1.5;      // LED flange above the back face
boss_r = 4.2;        // around the open holes
web_t = 2.6;         // brace from each hood down the outside of the plate
web_h = 7.0;         // ...and its height at the hood
finger = 17;         // width to keep clear between the hoods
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
hood_od = led_d + led_clr + 2 * hood_wall;
hood_h = flange_z + led_len + hood_over;
web_x = (tower_hole_sp + tower_slot + tower_head_d + head_clr) / 2 + 0.3;

mid_gap = rear_hole_sp - rear_slot - head_d - head_clr;
assert(mid_gap >= rib_t, "no room for the centre gusset between the screw heads");
assert(tab_w / 2 - rib_t >= (rear_hole_sp + rear_slot + head_d + head_clr) / 2,
       "outer gussets foul the screw heads: widen tab_w");
assert(hs_l / 2 - wire_edge - wire_hole_w >= tab_w / 2, "the wire hole is behind the outer gusset");
assert(win_pitch * (win_n - 1) + win_w <= pk_l, "windows are wider than the strip pocket");

assert(front_sp - hood_od >= finger, "the hoods narrow the valley too much for a finger");
assert(front_sp / 2 + hood_od / 2 <= shock_in - 0.8, "the hoods foul the shocks");
assert(norm([front_sp / 2 - tower_hole_sp / 2, light_y]) >= (hood_od + tower_head_d + head_clr + tower_slot) / 2,
       "the hoods cover the upper screws");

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

module front_side() {   // the x > 0 half
  difference() {
    union() {
      linear_extrude(plate_t) {
        // below the valley's floor
        translate([0, hinge_y]) square([web_x + web_t, valley_y - 0.6 - hinge_y]);
        // up the tower's arm to the light
        hull() {
          translate([tower_hole_sp / 2, 0]) circle(boss_r);
          translate([front_sp / 2, light_y]) circle(d = hood_od);
          translate([web_x, -4]) square([web_t, 4]);
        }
      }
      translate([front_sp / 2, light_y, 0]) cylinder(d = hood_od, h = hood_h);
      translate([web_x, 0, 0]) rotate([90, 0, 90]) linear_extrude(web_t)
        polygon([[light_y, 0], [light_y, plate_t + web_h], [light_y - hood_od / 2, plate_t + web_h],
                 [hinge_y + 2, plate_t], [hinge_y + 2, 0]]);
    }
    translate([front_sp / 2, light_y, -1]) {
      cylinder(d = led_d + led_clr, h = hood_h + 2);
      // flange seat, loaded from the back
      cylinder(d = led_flange_d + led_clr, h = 1 + flange_z + led_flange_t);
      // wires: up and out behind the light
      translate([-wire_w / 2, 0, 0]) cube([wire_w, hood_od, 1 + wire_h]);
    }
    // upper screws, with room above the plate for their heads
    translate([tower_hole_sp / 2, 0, 0]) {
      translate([0, 0, -1]) slot(tower_screw_d, tower_slot, plate_t + 2);
      translate([0, 0, plate_t]) slot(tower_head_d + head_clr, tower_slot, 30);
    }
    // lower screws: slots open at the bottom, to drop over the loosened screws
    translate([low_hole_sp / 2, -low_hole_drop, 0]) {
      hull() for (y = [low_slot_up, -10]) translate([0, y, -1]) slot(tower_screw_d, tower_slot, plate_t + 2);
      translate([0, 0, plate_t]) slot(tower_head_d + head_clr, tower_slot, 30);
    }
  }
}

module tower2d() { polygon(tower_half); mirror([1, 0]) polygon(tower_half); }

module front() {
  front_side();
  mirror([1, 0, 0]) front_side();
}

// Rear only: a thin tab for the screw spacing, and the open end of the strip
// pocket with its plug. The front is small enough to print whole.
module fit_test() {
  intersection() { rear(); translate([-50, -50.05, 0]) cube([100, 50, 1.6]); }
  translate([-8, 8, 0]) intersection() {
    translate([-hs_l / 2 + 9, 0, 0]) rear();
    translate([0, 0.05, 0]) cube([10, 20, 30]);
  }
  translate([-20, 8, 0]) end_plug();
}

if (part == "rear") rear_plate();
if (part == "front") front();
if (part == "fit_test") fit_test();
if (part == "front_on_tower") {
  color("DimGray") front();
  color("Firebrick") translate([0, 0, -tower_t]) linear_extrude(tower_t) tower2d();
}
if (part == "both") {
  color("DimGray") rear();
  color("DimGray") translate([0, 45, 0]) front();
}
