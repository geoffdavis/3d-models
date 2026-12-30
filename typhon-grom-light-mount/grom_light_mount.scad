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
//        Wedges behind the lights follow the arms where they bend back.
// Both print as modelled, so layers run along the tab and the beam and a knock
// doesn't peel them apart. The rear needs no supports. The front stands on its
// wedges and needs them under its back; front_flat leaves the wedges out and
// needs none.

/* [Part] */
part = "both"; // [both, rear, front, front_flat, front_on_tower, fit_test]

include <grom_dims.scad>   // every light and car dimension lives there

/* [Fit] */
strip_clr = 0.6;     // total, on the strip's length and height in its pocket
strip_t_clr = 1.0;   // on its thickness: room for solder joints and glue behind it
led_clr = 0.3;       // on the LED bore's diameter. TEST FIT: the LEDs slide freely and stop on their flange
head_clr = 0.5;      // on the head recess's diameter

/* [Rear] */
tab_t = 4.5;
tab_w = 24;
screw_back = 3.5;    // screw centres to the housing's back wall: as close as the screw heads allow
rib_t = 2.4;
wall_f = 1.6;        // window face
wall_b = 2.6;        // back wall, which the gussets push on
wall_r = 2.2;        // floor, roof and closed end
plug_clr = 0.15;     // end plug to its opening, each side
edge_r = 2.0;        // rounding of the housing's edges
edge_open = 1.0;     // ...but only this far in from the end the strip loads from, where the walls are open
edge_c = 0.8;        // chamfer along its bottom, which prints without supports
root = 2.5;          // chamfer where the tab meets the back wall

/* [Front] */
join_wires = true;   // carry one light's wires across, behind the plate, to leave beside the other
                     //   pair; false = each light has its own exit
exit_side = "right"; // [right, left] the car's side where both pairs leave
front_sp = 28;       // between the two lights: as wide as the shocks allow
aim = face_lean;     // degrees the lights tip down from the plate, to shine level on the car
tip_y = 6.5;         // front end of the hoods above the open holes, to clear their screws
plate_t = 4.0;       // plastic under the screw heads
hood_wall = 1.9;
hood_over = 1.0;     // hood in front of the LED's tip, to protect it
flange_z = 3.0;      // LED flange above the back face: sets how far forward the LED sits
boss_r = 4.2;        // around the open holes
web_t = 2.6;         // brace from each hood down the outside of the plate
web_h = 7.0;         // ...and its height at the hood
finger = 17;         // width to keep clear between the hoods
wire_out = 30;       // wires leave this many degrees outward from straight down: 5 and 7 o'clock
wire_w = 3.2;
wire_h = 2.0;
link_w = 2.6;        // channel for the x < 0 light's two wires: about 1.2 mm each, side by side
link_r = 3.55;       // its bend around the upper screw; it then crosses this far below them
rib_h = 2.5;         // rib on the plate's front, for what the channel takes out
bay_clr = 0.3;       // on the bay for the heat-shrunk wires, down the arm and around the bend
bay_x = 13.0;        // its inner side, clear of the upper screw's head
bay_t = 4.1;         // its depth
bay_end = 2.8;       // it ends this far from the car's centreline; plain wires go on from there
bay_wall = 1.1;
cross_w = 3.1;       // between the screws, where the two sleeves lie one above the other
cross_t = 3.9;       // on the deep side; it steps up to pass under the upper screw's head
gap_clr = 0.3;       // left between the wedges and the tower, so they can't lift the plate off its
                     //   flat face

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
light_y = tip_y + hood_h * sin(aim);   // where a light's axis meets the back of the plate
web_y = light_y - (plate_t + web_h) * tan(aim);   // the light's axis at the top of the brace
plate_top = valley_y - 0.6;
rib_x = (tower_hole_sp - tower_slot - tower_head_d - head_clr) / 2 - 0.3;
web_x = (tower_hole_sp + tower_slot + tower_head_d + head_clr) / 2 + 0.3;

mid_gap = rear_hole_sp - rear_slot - head_d - head_clr;
assert(mid_gap >= rib_t, "no room for the centre gusset between the screw heads");
assert(screw_back >= (head_d + head_clr) / 2 + 0.3, "the housing blocks the screw heads");
assert(tab_w / 2 - rib_t >= (rear_hole_sp + rear_slot + head_d + head_clr) / 2,
       "outer gussets foul the screw heads: widen tab_w");
assert(hs_l / 2 - wire_edge - wire_hole_w >= tab_w / 2, "the wire hole is behind the outer gusset");
assert(win_pitch * (win_n - 1) + win_w <= pk_l, "windows are wider than the strip pocket");

assert(bay_x + bay_w + bay_wall <= shock_in - 0.8, "the wire bay fouls the shock");
assert(led_d + led_clr < led_flange_d, "the LED's flange has nothing to stop on");
assert(front_sp - hood_od >= finger, "the hoods narrow the valley too much for a finger");
assert(front_sp / 2 + hood_od / 2 <= shock_in - 0.8, "the hoods foul the shocks");
assert(norm([front_sp / 2 - tower_hole_sp / 2, tip_y]) >= (hood_od + tower_head_d + head_clr + tower_slot) / 2,
       "the hoods cover the upper screws");

assert(link_r - (link_w + tower_screw_d + tower_slot) / 2 >= 0.5, "the wire channel cuts into the upper screw holes");
assert(low_hole_drop - low_slot_up - tower_screw_d / 2 - link_r - cross_w / 2 >= 0.4,
       "the wire channel cuts into the lower screw slots");

module rounded(size, r) {
  linear_extrude(size[2]) offset(r) offset(-r) square([size[0], size[1]], center = true);
}

module slot(d, extra, h) {
  hull() for (s = [-1, 1]) translate([s * extra / 2, 0, 0]) cylinder(d = d, h = h);
}

module housing() {
  // rx: how far the rounding reaches in from the end
  module ends(x, rx) for (y = [edge_r, hs_d - edge_r]) translate([x, y, 0]) scale([rx / edge_r, 1, 1]) {
    cylinder(r1 = edge_r - edge_c, r2 = edge_r, h = edge_c);
    translate([0, 0, hs_h - edge_r]) sphere(edge_r);
  }
  hull() { ends(-hs_l / 2 + edge_r, edge_r); ends(hs_l / 2 - edge_open, edge_open); }
}

module tab(h) { translate([0, -tab_l / 2 + 1, 0]) rounded([tab_w, tab_l + 2, h], 2.5); }

module rear() {
  difference() {
    union() {
      // housing: back wall at y = 0
      housing();
      // tab
      tab(tab_t);
      // root chamfer
      translate([-tab_w / 2, 0, tab_t - e]) rotate([90, 0, 90])
        linear_extrude(tab_w) polygon([[e, 0], [-root, 0], [e, root]]);
      // gussets: both edges and between the screws
      intersection() {
        tab(hs_h);
        for (x = [-(tab_w - rib_t) / 2, 0, (tab_w - rib_t) / 2])
          translate([x - rib_t / 2, 0, 0]) rotate([90, 0, 90]) linear_extrude(rib_t)
            polygon([[e, 1], [-tab_l + 1, 1], [-tab_l + 1, tab_t], [-screw_back + 2, tab_t + 4.4],
                     [e, hs_h - edge_r], [edge_r, hs_h - edge_r], [edge_r, 1]]);
      }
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
    // zip-tie hole for the wires, through the gusset at the open end and on
    // into the screw head's recess
    translate([tab_w / 2 - rib_t - 1.6, -2.3, tab_t + 0.3]) cube([rib_t + 3, 1.8, 2.5]);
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

// along a light's axis, from where it meets the back of the plate
module on_axis() { translate([front_sp / 2, light_y, 0]) rotate([aim, 0, 0]) children(); }

// up the tower's arm to the light
module arm2d(side = 1) {
  if (join_wires && side < 0) bay_outline2d();
  difference() {
    hull() {
      translate([tower_hole_sp / 2, 0]) circle(boss_r);
      translate([front_sp / 2, light_y]) scale([1, 1 / cos(aim)]) circle(d = hood_od);
      translate([web_x, -4]) square([web_t, 4]);
    }
    // keep to the tower's edge across the finger's width
    difference() {
      translate([-1, valley_y]) square([finger / 2 + 1, 30]);
      polygon(tower_half);
    }
  }
}

// Wires leave behind the light, down and outward past the arm's lower edge, so
// that the tower shields them in a flip. side = -1 is the x < 0 light, drawn
// mirrored: with join_wires its wires go through link2d() instead.
module wire2d(side) {
  if (join_wires && side < 0) mirror([1, 0]) link2d();
  else translate([front_sp / 2, light_y]) rotate(180 + wire_out)
    translate([-wire_w / 2, 0]) square([wire_w, hood_od]);
}

// From the x < 0 light, around its upper screw, between the two pairs of screws
// and out past the x > 0 edge. The tower's flat face covers most of it.
module link2d() {
  pts = concat([[-front_sp / 2, light_y]],
               [for (a = [180 : 10 : 270]) [-tower_hole_sp / 2 + link_r * cos(a), link_r * sin(a)]],
               [[web_x + web_t + link_w, -link_r]]);
  for (i = [1 : len(pts) - 1]) hull() for (p = [pts[i - 1], pts[i]]) translate(p) circle(d = link_w);
}

// Bay for the heat-shrunk wires of the light whose wires cross over, drawn at
// x > 0: down the arm, around the bend and part of the way across.
bay_w = bundle_d + bay_clr;
bay_y = -link_r - cross_w / 2 + bay_w;   // centre of the bend's outer curve
module bay_arm2d() {
  translate([bay_x, bay_y]) square([bay_w, 4 - bay_y]);
  intersection() {
    translate([bay_x, bay_y]) circle(bay_w);
    translate([bay_x, bay_y - 10]) square(10);
  }
  // ease the inner corner, clear of the screw head
  polygon([[bay_x + e, bay_y + 0.1], [bay_x - 1, -link_r + cross_w / 2], [bay_x - 1, -link_r - cross_w / 2],
           [bay_x + e, -link_r - cross_w / 2]]);
}
module bay_cross2d(w) {
  translate([bay_end, -link_r - cross_w / 2]) square([bay_x - bay_end + e, w]);
}
module bay_cut() {
  translate([0, 0, -10]) {
    linear_extrude(10 + bay_t) bay_arm2d();
    // stepped, to stay under the upper screw's head
    linear_extrude(10 + wire_h + 0.2) bay_cross2d(cross_w);
    linear_extrude(10 + cross_t) translate([0, 0.1]) bay_cross2d(cross_w - 1.15);
    // up to the LED, shallower to leave the stop for its flange
    linear_extrude(10 + wire_h + 0.4) translate([bay_x, 0]) square([bay_w, light_y]);
  }
}
module bay_outline2d() {
  offset(bay_wall) { bay_arm2d(); bay_cross2d(cross_w - 1.2); }
  translate([bay_x, 0]) square([bay_w + bay_wall, light_y]);
}

module front_side(side = 1, wedges = true) {   // the x > 0 half; side = -1 is the other, to be mirrored
  difference() {
    union() {
      if (wedges) wedge(side);
      if (join_wires && side < 0) linear_extrude(bay_t + 1.9) intersection() {
        bay_outline2d();
        translate([0, -20]) square([50, 24 + bay_wall]);
      }
      linear_extrude(plate_t) {
        // below the valley's floor
        translate([0, hinge_y]) square([web_x + web_t, plate_top - hinge_y]);
        arm2d(side);
      }
      // rib between the screw heads
      if (join_wires) translate([0, -link_r - link_w / 2 - 0.8, 0])
        cube([rib_x, plate_top + link_r + link_w / 2 + 0.8, plate_t + rib_h]);
      intersection() {
        on_axis() translate([0, 0, -10]) cylinder(d = hood_od, h = hood_h + 10);
        translate([0, -50, 0]) cube(100);
      }
      translate([web_x, 0, 0]) rotate([90, 0, 90]) linear_extrude(web_t)
        polygon([[light_y, 0], [web_y, plate_t + web_h], [web_y - hood_od / 2, plate_t + web_h],
                 [hinge_y + 2, plate_t], [hinge_y + 2, 0]]);
    }
    on_axis() translate([0, 0, -10]) {
      cylinder(d = led_d + led_clr, h = hood_h + 20);
      // flange seat, loaded from the back
      cylinder(d = led_flange_d + led_clr, h = 10 + flange_z + led_flange_t);
    }
    translate([0, 0, -10]) linear_extrude(10 + wire_h) wire2d(side);
    if (join_wires && side < 0) bay_cut();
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

lean = atan(arm_back / (bend2_u - bend_u));
wedge_h = arm_back - gap_clr;

// Everything ahead of the leaning face, moved up by d; u runs up the arm.
module ahead_of_arm(d, u0 = 0) {
  rotate([0, 0, 45]) rotate([90, 0, 0]) translate([0, 0, -50]) linear_extrude(100)
    polygon([[u0, 20], [u0, d - (u0 - bend_u) * tan(lean)], [40, d - (40 - bend_u) * tan(lean)], [40, 20]]);
}

// Fills the gap where the arm bends back, up to gap_clr from it.
module wedge(side) {
  intersection() {
    translate([0, 0, -10]) linear_extrude(10 + e) arm2d(side);
    ahead_of_arm(gap_clr, bend_u + gap_clr / tan(lean));
    // the arm levels off behind the top of the light
    translate([0, 0, -wedge_h]) cylinder(r = 50, h = 20);
  }
}

// The front parts are drawn with both exits at x > 0, the car's left.
module on_exit_side() { mirror([exit_side == "right" ? 1 : 0, 0, 0]) children(); }

module tower() {
  for (m = [0, 1]) mirror([m, 0, 0]) intersection() {
    translate([0, 0, -20]) linear_extrude(30) polygon(tower_half);
    rotate([0, 0, 45]) rotate([90, 0, 0]) translate([0, 0, -50]) linear_extrude(100)
      polygon([[-30, 0], [bend_u, 0], [bend2_u, -arm_back], [50, -arm_back],
               [50, -arm_back - tower_t], [bend2_u, -arm_back - tower_t], [bend_u, -tower_t], [-30, -tower_t]]);
  }
}

module front(wedges = true) {
  on_exit_side() difference() {
    union() {
      front_side(1, wedges);
      mirror([1, 0, 0]) front_side(-1, wedges);
    }
    if (join_wires) translate([0, 0, -10]) linear_extrude(10 + wire_h) link2d();
  }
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
if (part == "front") translate([0, 0, wedge_h]) front();
if (part == "front_flat") front(false);
if (part == "fit_test") fit_test();
if (part == "front_on_tower") {
  color("DimGray") front();
  color("Firebrick") tower();
}
if (part == "both") {
  color("DimGray") rear();
  color("DimGray") translate([0, 45, 0]) front();
}
