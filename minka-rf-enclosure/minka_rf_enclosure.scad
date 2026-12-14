// Copyright (c) 2026 Geoff Davis
// SPDX-License-Identifier: CC-BY-SA-4.0
// Licensed under Creative Commons Attribution-ShareAlike 4.0 International:
// https://creativecommons.org/licenses/by-sa/4.0/

// Wall-mount enclosure for a Minka Aire RF fan bridge: a D1 Mini32 (ESP32)
// with a D1 mini protoshield carrying an Ebyte E07-M1101D-SMA (CC1101) and a
// D1 mini 0.66" OLED shield on top.
//
// Frame (as mounted on the wall):
//   x  along the wall, left to right. The antenna exits the LEFT wall, the
//      micro-USB the RIGHT wall.
//   y  up the wall.
//   z  out from the wall; z = 0 is the back face. The boards lie flat with
//      the D1 Mini32 nearest the wall and the OLED facing out.
// Board coordinates are measured from the D1 Mini32's bottom-left corner
// (seen from the OLED side, USB on the right) and its bottom face.
//
// Assembly: drop the stack in from the front (the SMA jack ends over the
// board and the USB socket sits at its edge, so both side holes are plain
// holes), screw the antenna on through the left hole, then screw the lid
// down: 4 M3 screws into heat-set inserts in corner posts outside the board
// area. Keyholes in the back hang it on two screws (big end down, slide down).
//
// !!! Every dimension marked PLACEHOLDER is a datasheet guess or a photo
// estimate, not measured. Print part="fit_test" before the full case.

/* [Part] */
part = "assembled"; // [assembled, tray, lid, fit_test]

/* [D1 Mini32 (bottom board)] */
base_l = 39.0;       // x. PLACEHOLDER
base_w = 31.4;       // y. PLACEHOLDER
pcb_t = 1.6;
under_clear = 5.0;   // below the Mini32: header pin tails, any parts on its underside. PLACEHOLDER
clr = 1.0;           // Mini32 to inside walls, each side

/* [Shields] */
shield_l = 34.2;     // D1 mini shield footprint, x. PLACEHOLDER
shield_w = 25.6;     // y. PLACEHOLDER
// Shield offset from the Mini32's corner. The shields sit flush with the
// Mini32's USB (right) end (photo); centred across. PLACEHOLDER
shield_dx = 39.0 - 34.2;
shield_dy = (31.4 - 25.6) / 2;
// Heights above the Mini32's bottom face, estimated from photos (end view,
// scaled by the Mini32's width).
proto_z = 14.0;      // protoshield bottom face. PLACEHOLDER
oled_z = 26.5;       // OLED shield bottom face. PLACEHOLDER
oled_top = 3.6;      // OLED shield bottom face to the top of the glass. PLACEHOLDER
pins_above = 3.0;    // stacking-header pins above the OLED shield's top face. PLACEHOLDER
left_overhang = 0;   // anything past the Mini32's left edge (wires, E07 module), mm

/* [OLED window] */
// 0.66" 64x48 panel, viewed rotated: 48 px across (x), 64 px up (y).
oled_win_w = 11.2;   // x. PLACEHOLDER (active area ~10.1 + margin)
oled_win_h = 14.4;   // y. PLACEHOLDER (active area ~13.4 + margin)
// Window centre relative to the shield's centre; the panel sits left of
// centre, "OLED Shield" printed to its right (photo). PLACEHOLDER
oled_cx = -3;
oled_cy = 0;

/* [USB (right wall)] */
usb_y = 31.4 / 2;    // plug centre along the right edge. PLACEHOLDER
usb_zc = 3.0;        // plug centre above the Mini32's bottom face. PLACEHOLDER
usb_open_w = 12.0;   // hole for the cable's overmould, y
usb_open_h = 8.0;    // ...and z

/* [SMA and antenna (left wall)] */
// The jack's threads stick out past the Mini32's left edge, so it slides
// down a narrow slot in the left wall (closed by a tongue on the lid) to a
// round hole that the tilt-swivel antenna's hex nut passes through. The
// antenna's hinge block sits outside, swivelled so the whip points up.
sma_y = 31.4 / 2;    // jack centre along the left edge. PLACEHOLDER
sma_zc = 18.5;       // jack centre above the Mini32's bottom face (photo estimate). PLACEHOLDER
sma_tip_x = -2.4;    // jack tip, from the Mini32's left edge (- = past it; photo). PLACEHOLDER
sma_thread_x = 2.4;  // where the jack's thread starts (the nut's front face). PLACEHOLDER
sma_thread_d = 6.35; // 1/4"-36
sma_slot_clr = 0.6;  // slot = sma_thread_d + this
ant_body_d = 9.5;    // antenna hex nut, across the corners. PLACEHOLDER
ant_nut_l = 6.0;     // nut's front face to the hinge block. PLACEHOLDER
ant_elbow = 8.0;     // hinge block size along x. PLACEHOLDER
ant_hole_clr = 0.6;  // round hole = ant_body_d + this

/* [Case] */
wall = 2.0;
floor_t = 4.0;       // back, holds the keyholes
lid_t = 3.0;
top_clear = 0.6;     // highest part (pins or glass) to lid underside
pad = 3.0;           // corner pads under the Mini32, square
press_d = 2.4;       // lid posts that press the OLED shield's short edges down
press_inset = 1.0;   //   ...this far in from those edges. PLACEHOLDER: check they miss parts
lip_h = 2.0;         // locating lip under the lid, inside the walls
lip_t = 1.2;
fit = 0.2;           // lip to wall

/* [Lid screws] */
insert_d = 4.0;      // heat-set insert hole (Voron M3x5x4 style); measure yours
insert_l = 4.0;
insert_depth = 4.0 + 1.2;
insert_wall = 1.6;
m3_clear = 3.4;
m3_head = 6.0;       // socket head 5.5
head_left = 1.2;     // lid under the screw head; M3x6 screws

/* [Keyholes] */
kh_spacing = 26;     // between the two keyholes, x
kh_head_d = 8.4;     // big end: screw head + clearance (#6 / M3.5 pan head)
kh_shank_w = 4.2;    // slot: shank + clearance
kh_slot = 7.0;       // big-end centre to slot end, up the wall
kh_lip = 1.6;        // back material the head hooks behind

$fn = 64;
eps = 0.01;

// ---- derived ----
cx0 = -clr - max(left_overhang, 0);
cx1 = base_l + clr;
cy0 = -clr;
cy1 = base_w + clr;
z_board = floor_t + under_clear;               // Mini32 bottom face, case frame
z_glass = z_board + oled_z + oled_top;
z_pins = z_board + oled_z + pcb_t + pins_above;
z_seam = max(z_glass, z_pins) + top_clear;     // tray top = lid underside
boss_d = insert_d + 2 * insert_wall;
post_off = insert_d / 2 + 0.8;                 // post centre past each cavity wall
posts = [for (x = [cx0 - post_off, cx1 + post_off]) for (y = [cy0 - post_off, cy1 + post_off]) [x, y]];
ox0 = cx0 - post_off - boss_d / 2; ox1 = cx1 + post_off + boss_d / 2;
oy0 = cy0 - post_off - boss_d / 2; oy1 = cy1 + post_off + boss_d / 2;
elbow_in = sma_thread_x - ant_nut_l;           // hinge block's inner face, board frame
sma_slot_w = sma_thread_d + sma_slot_clr;
oled_x = shield_dx + shield_l / 2 + oled_cx;    // window centre, board frame
oled_y = shield_dy + shield_w / 2 + oled_cy;
sma_hole_d = ant_body_d + ant_hole_clr;

echo(str("outer ", ox1 - ox0, " x ", oy1 - oy0, " x ", z_seam + lid_t, " mm"));
echo(str("antenna elbow clears the outer wall by ", cx0 - wall - elbow_in, " mm"));
assert(elbow_in <= cx0 - wall - 0.5, "antenna elbow hits the left wall: move the wall or use a longer plug");
assert(sma_tip_x > cx0 - wall - 1, "SMA jack reaches past the wall's outside");
assert(kh_spacing + kh_head_d < cx1 - cx0, "keyholes don't fit the back");

// Outline: a 2 mm wall around the cavity with the four corner posts as
// lobes, the inside corners between them filleted.
fillet = 2;
module outline2d()
  offset(r = -fillet) offset(r = 2 * fillet) offset(r = -fillet) union() {
    translate([cx0 - wall, cy0 - wall]) square([cx1 - cx0 + 2 * wall, cy1 - cy0 + 2 * wall]);
    for (p = posts) translate(p) circle(d = boss_d);
  }

module usb_hole()
  translate([cx1 - 1, usb_y - usb_open_w / 2, z_board + usb_zc - usb_open_h / 2])
    cube([wall + 2, usb_open_w, usb_open_h]);

// Round hole with a 45 degree peak on top so it prints without support
// (the tray prints on its back, so +z in the case is up on the printer).
module sma_hole()
  translate([cx0 - wall - 1, sma_y, z_board + sma_zc]) rotate([0, 90, 0])
    linear_extrude(wall + 2) {
      circle(d = sma_hole_d);
      // slot up to the seam for the jack's threads (2D -x = case +z)
      translate([-(z_seam - z_board - sma_zc) - 1, -sma_slot_w / 2]) square([z_seam - z_board - sma_zc + 1, sma_slot_w]);
    }

// Lid tongue that fills the slot down to where it meets the round hole.
sma_tongue_z = z_board + sma_zc + sqrt(pow(sma_hole_d / 2, 2) - pow(sma_slot_w / 2, 2));

module keyhole() {
  translate([0, 0, -1]) {
    cylinder(d = kh_head_d, h = floor_t + 2);
    hull() { cylinder(d = kh_shank_w, h = floor_t + 2); translate([0, kh_slot, 0]) cylinder(d = kh_shank_w, h = floor_t + 2); }
  }
  // pocket behind the lip for the head to slide into
  translate([0, 0, kh_lip]) hull() { cylinder(d = kh_head_d, h = floor_t); translate([0, kh_slot, 0]) cylinder(d = kh_head_d, h = floor_t); }
}

module tray() {
  difference() {
    union() {
      difference() {
        linear_extrude(z_seam) outline2d();
        translate([cx0, cy0, floor_t]) cube([cx1 - cx0, cy1 - cy0, z_seam]);
      }
      // corner pads the Mini32 rests on
      for (x = [0, base_l - pad]) for (y = [0, base_w - pad])
        translate([x, y, floor_t - eps]) cube([pad, pad, under_clear + eps]);
    }
    usb_hole();
    sma_hole();
    for (p = posts) translate([p[0], p[1], z_seam - insert_depth]) {
      cylinder(d = insert_d, h = insert_depth + 1);
      translate([0, 0, insert_depth - 0.4]) cylinder(d1 = insert_d, d2 = insert_d + 0.8, h = 0.4 + eps);
    }
    yc = (cy0 + cy1) / 2 - kh_slot / 2;
    for (s = [-1, 1]) translate([(cx0 + cx1) / 2 + s * kh_spacing / 2, yc, 0]) keyhole();
  }
}

module lid() {
  zl = z_seam;
  difference() {
    union() {
      translate([0, 0, zl]) linear_extrude(lid_t) outline2d();
      // locating lip just inside the walls
      difference() {
        translate([cx0 + fit, cy0 + fit, zl - lip_h]) cube([cx1 - cx0 - 2 * fit, cy1 - cy0 - 2 * fit, lip_h + eps]);
        translate([cx0 + fit + lip_t, cy0 + fit + lip_t, zl - lip_h - 1]) cube([cx1 - cx0 - 2 * (fit + lip_t), cy1 - cy0 - 2 * (fit + lip_t), lip_h + 2]);
      }
      // tongue that closes the SMA slot
      translate([cx0 - wall, sma_y - sma_slot_w / 2 + fit, sma_tongue_z + fit])
        cube([wall, sma_slot_w - 2 * fit, zl - sma_tongue_z - fit + eps]);
      // posts that hold the stack down by the OLED shield's short edges
      for (x = [shield_dx + press_inset, shield_dx + shield_l - press_inset])
        translate([x, shield_dy + shield_w / 2, z_board + oled_z + pcb_t]) cylinder(d = press_d, h = zl - (z_board + oled_z + pcb_t) + eps);
    }
    translate([oled_x - oled_win_w / 2, oled_y - oled_win_h / 2, zl - 1]) cube([oled_win_w, oled_win_h, lid_t + 2]);
    for (p = posts) translate([p[0], p[1], zl - 1]) {
      cylinder(d = m3_clear, h = lid_t + 2);
      translate([0, 0, 1 + head_left]) cylinder(d = m3_head, h = lid_t);
    }
  }
}

// Ghosted boards and antenna for the assembled view.
module stack() {
  color("seagreen", 0.5) translate([0, 0, z_board]) cube([base_l, base_w, pcb_t]);
  color("royalblue", 0.5) translate([shield_dx, shield_dy, z_board + proto_z]) cube([shield_l, shield_w, pcb_t]);
  color("dimgray", 0.5) translate([shield_dx, shield_dy, z_board + oled_z]) cube([shield_l, shield_w, pcb_t]);
  color("black", 0.6) translate([oled_x - oled_win_w / 2, oled_y - oled_win_h / 2, z_board + oled_z + pcb_t]) cube([oled_win_w, oled_win_h, oled_top - pcb_t]);
  for (y = [shield_dy + 1.3, shield_dy + shield_w - 1.3]) color("silver", 0.6)
    translate([shield_dx + 3, y - 0.3, z_board + oled_z + pcb_t]) cube([shield_l - 6, 0.6, pins_above]);
  color("gold", 0.7) translate([elbow_in, sma_y, z_board + sma_zc]) rotate([0, 90, 0]) cylinder(d = ant_body_d, h = ant_nut_l);
  color("gold", 0.7) translate([elbow_in - ant_elbow, sma_y - ant_elbow / 2, z_board + sma_zc - ant_elbow / 2]) cube(ant_elbow);
  color("black", 0.7) translate([elbow_in - ant_elbow / 2, sma_y + ant_elbow / 2, z_board + sma_zc]) rotate([-90, 0, 0]) cylinder(d = 9, h = 40);
  color("silver", 0.7) translate([base_l - 5, usb_y - 4, z_board + usb_zc - 1.5]) cube([5.5, 8, 3]);
}

if (part == "tray") tray();
else if (part == "lid") translate([0, 0, z_seam + lid_t]) mirror([0, 0, 1]) lid();   // face down
else if (part == "fit_test") intersection() {
  tray();   // the back, the pads and the bottom of the walls up past the USB hole
  translate([ox0 - 1, oy0 - 1, -1]) cube([ox1 - ox0 + 2, oy1 - oy0 + 2, z_board + usb_zc + usb_open_h / 2 + 3]);
}
else { color("lightgray") tray(); %lid(); stack(); }
