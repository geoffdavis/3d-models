// Copyright (c) 2026 Geoff Davis
// SPDX-License-Identifier: CC-BY-SA-4.0
// Licensed under Creative Commons Attribution-ShareAlike 4.0 International:
// https://creativecommons.org/licenses/by-sa/4.0/
//
// A from-scratch remake of "Raspberry Pi DIN rail mount for M2.5 hex
// stand-offs" by Greg K, CC BY 4.0:
// https://www.printables.com/model/140398-raspberry-pi-din-rail-mount-for-m25-hex-stand-offs

// Raspberry Pi DIN rail mount for M2.5 hex standoffs: parametric remake
// of rpi_mount_slot_standoffs.stl, re-spaced for the Voron 2.4r2
// pcb_din_clip (screw holes 31.5 mm apart, 1.9 mm pilot holes).
//
// The DIN rail runs along Y. The clip sits under the centre bar, along X.
// The plate's bottom face (where the clip goes) is z = 0.

/* [DIN clip] */
clip_spacing = 31.5;       // centre to centre of the clip's two screw holes (the original was 50.4)
clip_hole_d = 2.0;         // through hole for the clip screw
clip_cbore_d = 3.75;       // screw head counterbore, top side
clip_cbore_depth = 1.75;
// Where the clip goes: centred on the bar, or offset so one screw reuses the
// original mount's hole at x = +/-25.2 (right puts the clip nearer the Pi's centre).
// "all" drills all three pairs; its outer pair also fits the original 50.4 mm clip.
clip_position = "all";  // [all, left, center, right]
original_hole_x = 25.2;

/* [Raspberry Pi] */
pi_hole_dx = 58;           // standard Pi mounting-hole pattern
pi_hole_dy = 49;
pi_x0 = -11.4;             // X of the Pi's left hole pair
pi_hole_d = 3.3;           // M2.5 clearance plus FDM shrink (the original was 3.0, too tight)
pi_hole_chamfer = 0.4;     // bottom-side chamfer on the Pi holes

/* [Standoff bosses] */
boss_r = 4.5;              // the original 3.7 left ~1 mm walls beside the hex slot
boss_h = 3.0;              // height above the plate
boss_top_r = boss_r - 0.8;  // radius at the top of the tapered upper part
boss_taper_h = 1.5;
hex_af = 5.3;              // across flats of the slot (M2.5 standoff hex / nut)
hex_z0 = 1.9;              // slot bottom, measured from the plate bottom
hex_z1 = 4.3;              // slot top
// Bridging steps above each slot so its ceiling prints clean: one layer with
// the screw hole widened to a strip wall to wall (the bridge lines run past
// the hole instead of being cut by it), then one with a square hole, which
// bridges the other way. Set to your slicer's layer height; 0 turns it off.
bridge_layer_h = 0.2;

/* [Plate] */
plate_t = 3.0;
bar_half_len = 28.4;
bar_half_w = 9.0;
bar_corner_r = 4.0;
arm_w = 4.4;               // width of the arms and struts
fillet_r = 4.0;            // concave fillets where arms meet the bar
window_half_w = 5.0;       // lightening window in the bar
window_r = 2.5;
window_wall = 2.5;         // material left between a window and a clip counterbore
window_extent = 22;        // windows stay within x = +/-window_extent, as in the original
min_window_len = 6;        // drop window pieces shorter than this

$fn = 64;

pi_center = [pi_x0 + pi_hole_dx / 2, 0];
left_holes = [for (s = [-1, 1]) [pi_x0, s * pi_hole_dy / 2]];
right_holes = [for (s = [-1, 1]) [pi_x0 + pi_hole_dx, s * pi_hole_dy / 2]];
function sort(v) = len(v) <= 1 ? v :
  let(p = v[0], rest = [for (i = [1 : len(v) - 1]) v[i]])
  concat(sort([for (x = rest) if (x < p) x]), [p], sort([for (x = rest) if (x >= p) x]));

function pair_x(c) = [c - clip_spacing / 2, c + clip_spacing / 2];
pair_centers = [
  ["left", -original_hole_x + clip_spacing / 2],
  ["center", 0],
  ["right", original_hole_x - clip_spacing / 2]];
clip_hole_xs = sort([for (pc = pair_centers)
  if (clip_position == "all" || clip_position == pc[0]) each pair_x(pc[1])]);
clip_holes = [for (x = clip_hole_xs) [x, 0]];

// Lightening windows: the span +/-window_extent, minus a keep-out around each
// clip hole, as [x_start, x_end] pieces.
keepout = clip_cbore_d / 2 + window_wall;
window_edges = concat([-window_extent],
  [for (x = clip_hole_xs) each [x - keepout, x + keepout]], [window_extent]);
windows = [for (i = [0 : 2 : len(window_edges) - 2])
  let(a = max(window_edges[i], -window_extent), b = min(window_edges[i + 1], window_extent))
  if (b - a >= min_window_len) [a, b]];

// Direction a boss's arm leaves it, pointing away from the bar: left arms run
// straight out in Y, right struts aim back at the Pi's centre.
function out_dir(p) =
  p[0] < pi_center[0] ? [0, sign(p[1])] : (p - pi_center) / norm(p - pi_center);

module rrect(hx, hy, r) {
  offset(r = r) square([2 * (hx - r), 2 * (hy - r)], center = true);
}

module strip(a, b, w) {
  hull() for (p = [a, b]) translate(p) circle(d = w);
}

module outline() {
  // Close concave corners only: grow, then shrink by the fillet radius.
  offset(r = -fillet_r) offset(r = fillet_r) union() {
    rrect(bar_half_len, bar_half_w, bar_corner_r);
    for (p = left_holes) strip([p[0], 0], p, arm_w);
    for (p = right_holes) strip(pi_center, p, arm_w);
  }
  for (p = concat(left_holes, right_holes)) translate(p) circle(r = boss_r);
}

module boss() {
  cylinder(r = boss_r, h = plate_t + boss_h - boss_taper_h);
  translate([0, 0, plate_t + boss_h - boss_taper_h])
    cylinder(r1 = boss_r, r2 = boss_top_r, h = boss_taper_h);
}

module hex_slot(p) {
  d = out_dir(p);
  a = atan2(d[1], d[0]);
  translate([p[0], p[1], hex_z0]) rotate(a) {
    linear_extrude(hex_z1 - hex_z0)
      hull() for (x = [0, 2 * boss_r]) translate([x, 0])
        circle(d = hex_af / cos(30), $fn = 6);  // a vertex points back at the bar
    if (bridge_layer_h > 0) translate([0, 0, hex_z1 - hex_z0 - 0.01]) {
      // the slot's side walls are the flats at y = +/-hex_af/2
      translate([-pi_hole_d / 2, -hex_af / 2, 0])
        cube([pi_hole_d, hex_af, bridge_layer_h + 0.01]);
      translate([-pi_hole_d / 2, -pi_hole_d / 2, 0])
        cube([pi_hole_d, pi_hole_d, 2 * bridge_layer_h + 0.01]);
    }
  }
}

module mount() {
  difference() {
    union() {
      linear_extrude(plate_t) outline();
      for (p = concat(left_holes, right_holes)) translate(p) boss();
    }
    for (w = windows) translate([(w[0] + w[1]) / 2, 0, -1]) linear_extrude(plate_t + 2)
      rrect((w[1] - w[0]) / 2, window_half_w, window_r);
    // clip screws: through hole and a counterbore from the top
    for (p = clip_holes) translate(p) {
      translate([0, 0, -1]) cylinder(d = clip_hole_d, h = plate_t + 2);
      translate([0, 0, plate_t - clip_cbore_depth])
        cylinder(d = clip_cbore_d, h = clip_cbore_depth + 1);
    }
    // Pi holes with a bottom chamfer, and the standoff hex slots
    for (p = concat(left_holes, right_holes)) {
      translate(p) {
        translate([0, 0, -1]) cylinder(d = pi_hole_d, h = plate_t + boss_h + 2);
        translate([0, 0, -0.01])
          cylinder(d1 = pi_hole_d + 2 * pi_hole_chamfer, d2 = pi_hole_d, h = pi_hole_chamfer);
      }
      hex_slot(p);
    }
  }
}

echo(clip_holes = clip_holes, windows = windows);
mount();
