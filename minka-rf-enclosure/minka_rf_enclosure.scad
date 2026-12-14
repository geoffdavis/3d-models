// Copyright (c) 2026 Geoff Davis
// SPDX-License-Identifier: CC-BY-SA-4.0
// Licensed under Creative Commons Attribution-ShareAlike 4.0 International:
// https://creativecommons.org/licenses/by-sa/4.0/

// Wall-mount enclosure for a Minka Aire RF fan bridge: a D1 Mini32 (ESP32)
// with a D1 mini protoshield carrying an Ebyte E07-M1101D-SMA (CC1101) and a
// D1 mini 0.66" OLED shield on top.
//
// Frame (as mounted on the wall):
//   x  along the wall, left to right. The SMA jack exits the LEFT wall, the
//      micro-USB the RIGHT wall.
//   y  up the wall.
//   z  out from the wall; z = 0 is the back face. The boards lie flat with
//      the D1 Mini32 nearest the wall and the OLED facing out.
// Board coordinates are measured from the D1 Mini32's bottom-left corner
// (seen from the OLED side, USB on the right) and its bottom face.
//
// The stack drops in from the front: the USB and SMA openings are U-slots
// open at the lid seam, and the lid's tongues close them from above. Two
// latch tabs on the lid's skirt click into windows in the top and bottom
// walls; push them in through the windows to open it. Keyholes in the back
// hang it on two screws (big end down, slide down onto them).
//
// !!! Every dimension marked PLACEHOLDER is a datasheet guess, not measured.
// Print part="fit_test" before the full case.

/* [Part] */
part = "assembled"; // [assembled, tray, lid, fit_test]

/* [D1 Mini32 (bottom board)] */
base_l = 39.0;       // x, PLACEHOLDER
base_w = 31.4;       // y, PLACEHOLDER
pcb_t = 1.6;
under_clear = 3.0;   // below the D1 Mini32: solder tails, parts. PLACEHOLDER

/* [Shields] */
shield_l = 34.2;     // D1 mini shield footprint, x. PLACEHOLDER
shield_w = 25.6;     // y. PLACEHOLDER
// Shield offset from the D1 Mini32's corner. The shields sit flush with the
// Mini32's USB (right) end (photo); centred across. PLACEHOLDER
shield_dx = 39.0 - 34.2;
shield_dy = (31.4 - 25.6) / 2;
// Heights above the Mini32's bottom face, estimated from a side photo.
proto_z = 16.0;      // protoshield bottom face. PLACEHOLDER
oled_z = 27.0;       // OLED shield bottom face. PLACEHOLDER
oled_top = 3.6;      // OLED shield bottom face to the top of the glass. PLACEHOLDER
pins_above = 5.0;    // stacking-header pins above the OLED shield's top face. PLACEHOLDER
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
usb_open_w = 12.0;   // opening for the cable's overmould, y
usb_open_h = 8.0;    // ...and z

/* [SMA and antenna (left wall)] */
// The jack ends over the board; the antenna's straight plug section (hex and
// knurled sleeve) passes through the left wall and its elbow sits outside.
sma_y = 31.4 / 2;    // jack centre along the left edge. PLACEHOLDER
sma_zc = 23.0;       // jack centre above the Mini32's bottom face (photo estimate). PLACEHOLDER
sma_tip_x = 7.5;     // jack tip, from the Mini32's left edge (+ = over the board). PLACEHOLDER
ant_body_d = 9.5;    // widest part of the plug's straight section (hex corners / sleeve). PLACEHOLDER
ant_bend = 17.0;     // jack tip to the elbow's axis. PLACEHOLDER
ant_elbow = 10.0;    // elbow block size along x. PLACEHOLDER
sma_slot_w = 9.5 + 1.0;  // ant_body_d + clearance

/* [Case] */
wall = 2.0;
floor_t = 4.0;       // back, holds the keyholes
lid_t = 2.0;
clr = 0.5;           // boards to inside walls
top_clear = 0.6;     // glass to lid underside
pad = 3.0;           // corner pads under the Mini32, square
press_d = 2.4;       // lid posts that press the OLED shield's short edges down
press_inset = 1.0;   //   ...this far in from those edges. PLACEHOLDER: check they miss parts
corner_r = 2.0;

/* [Snap fit] */
fit = 0.2;           // lid skirt to tray wall
skirt_h = 4.0;
skirt_t = 1.2;
latch_w = 8.0;       // latch tab width
latch_bump = 0.6;    // how far the hook reaches into the wall window
latch_win_h = 1.6;   // window height (z)
slit = 0.8;          // slits that free the latch tab from the skirt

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
z_seam = max(z_glass, z_pins) + top_clear;      // tray wall top = lid underside
ox0 = cx0 - wall; ox1 = cx1 + wall; oy0 = cy0 - wall; oy1 = cy1 + wall;
outer_l = ox1 - ox0; outer_w = oy1 - oy0;
elbow_in = sma_tip_x - ant_bend + ant_elbow / 2;   // elbow's inner face, board frame
oled_x = shield_dx + shield_l / 2 + oled_cx;    // window centre, board frame
oled_y = shield_dy + shield_w / 2 + oled_cy;

echo(str("outer ", outer_l, " x ", outer_w, " x ", z_seam + lid_t, " mm"));
echo(str("antenna elbow clears the outer wall by ", ox0 - elbow_in, " mm"));
assert(elbow_in <= ox0 - 0.5, "antenna elbow hits the left wall: move the wall or use a longer plug");
assert(kh_spacing + kh_head_d < cx1 - cx0, "keyholes don't fit the back");

module rbox(x0, y0, x1, y1, h, r = corner_r)
  linear_extrude(h) translate([x0 + r, y0 + r]) offset(r = r) square([x1 - x0 - 2 * r, y1 - y0 - 2 * r]);

module usb_slot()
  translate([cx1 - 1, usb_y - usb_open_w / 2, z_board + usb_zc - usb_open_h / 2])
    cube([wall + 2, usb_open_w, z_seam + 10]);

module sma_slot()
  translate([cx0 + 1, 0, 0]) mirror([1, 0, 0])
    rotate([90, 0, 90]) linear_extrude(wall + 2) hull() {
      translate([sma_y, z_board + sma_zc]) circle(d = sma_slot_w);
      translate([sma_y - sma_slot_w / 2, z_seam + 5]) square([sma_slot_w, eps]);
    }

// Latch windows: through the top (y1) and bottom (y0) walls, centred in x.
module latch_windows()
  for (y = [oy0 - 1, cy1 - 1]) translate([(cx0 + cx1) / 2 - latch_w / 2 - 0.3, y, z_seam - skirt_h + 1.2])
    cube([latch_w + 0.6, wall + 2, latch_win_h]);

module keyhole() {
  // through: head hole + shank slot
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
        rbox(ox0, oy0, ox1, oy1, z_seam);
        translate([cx0, cy0, floor_t]) cube([cx1 - cx0, cy1 - cy0, z_seam]);
      }
      // corner pads the Mini32 rests on
      for (x = [0, base_l - pad]) for (y = [0, base_w - pad])
        translate([x, y, floor_t - eps]) cube([pad, pad, under_clear + eps]);
    }
    usb_slot();
    sma_slot();
    latch_windows();
    yc = (cy0 + cy1) / 2 - kh_slot / 2;
    for (s = [-1, 1]) translate([(cx0 + cx1) / 2 + s * kh_spacing / 2, yc, 0]) keyhole();
  }
}

module lid() {
  zl = z_seam;
  difference() {
    union() {
      translate([0, 0, zl]) rbox(ox0, oy0, ox1, oy1, lid_t);
      // skirt inside the walls, interrupted at the side slots
      difference() {
        translate([cx0 + fit, cy0 + fit, zl - skirt_h]) cube([cx1 - cx0 - 2 * fit, cy1 - cy0 - 2 * fit, skirt_h + eps]);
        translate([cx0 + fit + skirt_t, cy0 + fit + skirt_t, zl - skirt_h - 1]) cube([cx1 - cx0 - 2 * (fit + skirt_t), cy1 - cy0 - 2 * (fit + skirt_t), skirt_h + 2]);
        // slits either side of each latch tab, from the skirt's free edge up
        for (y = [cy0 - 1, cy1 - skirt_t - fit - 1]) for (s = [-1, 1])
          translate([(cx0 + cx1) / 2 + s * (latch_w / 2 + slit / 2) - slit / 2, y, zl - skirt_h - 1]) cube([slit, skirt_t + fit + 2, skirt_h - 0.4]);
      }
      // latch hooks on the tabs, reaching into the wall windows
      for (side = [0, 1]) {
        y = side == 0 ? cy0 + fit - latch_bump : cy1 - fit;
        translate([(cx0 + cx1) / 2 - latch_w / 2, y, zl - skirt_h + 1.3])
          hull() {
            cube([latch_w, latch_bump, eps]);
            translate([0, side == 0 ? latch_bump : 0, latch_win_h - 0.3]) cube([latch_w, eps, eps]);
          }
      }
      // tongues that close the USB and SMA slots from above
      translate([cx1 - fit, usb_y - usb_open_w / 2 + fit, z_board + usb_zc + usb_open_h / 2 + fit])
        cube([wall + fit, usb_open_w - 2 * fit, zl - (z_board + usb_zc + usb_open_h / 2 + fit) + eps]);
      translate([cx0 - wall, sma_y - sma_slot_w / 2 + fit, 0]) intersection() {
        cube([wall + fit, sma_slot_w - 2 * fit, zl + eps]);
        translate([0, -sma_y + sma_slot_w / 2 - fit, 0]) rotate([90, 0, 90]) linear_extrude(wall + fit) difference() {
          translate([sma_y - sma_slot_w, z_board + sma_zc]) square([2 * sma_slot_w, zl]);
          translate([sma_y, z_board + sma_zc]) circle(d = sma_slot_w + 2 * fit);
        }
      }
      // posts that hold the stack down by the OLED shield's short edges
      for (x = [shield_dx + press_inset, shield_dx + shield_l - press_inset])
        translate([x, shield_dy + shield_w / 2, z_board + oled_z + pcb_t]) cylinder(d = press_d, h = zl - (z_board + oled_z + pcb_t) + eps);
    }
    translate([oled_x - oled_win_w / 2, oled_y - oled_win_h / 2, zl - 1]) cube([oled_win_w, oled_win_h, lid_t + 2]);
  }
}

// Ghosted boards for the assembled view.
module stack() {
  color("seagreen", 0.5) translate([0, 0, z_board]) cube([base_l, base_w, pcb_t]);
  color("royalblue", 0.5) translate([shield_dx, shield_dy, z_board + proto_z]) cube([shield_l, shield_w, pcb_t]);
  color("dimgray", 0.5) translate([shield_dx, shield_dy, z_board + oled_z]) cube([shield_l, shield_w, pcb_t]);
  color("black", 0.6) translate([oled_x - oled_win_w / 2, oled_y - oled_win_h / 2, z_board + oled_z + pcb_t]) cube([oled_win_w, oled_win_h, oled_top - pcb_t]);
  color("gold", 0.7) translate([sma_tip_x - ant_bend, sma_y, z_board + sma_zc]) rotate([0, 90, 0]) cylinder(d = ant_body_d, h = ant_bend);
  color("gold", 0.7) translate([sma_tip_x - ant_bend - ant_elbow / 2, sma_y - ant_elbow / 2, z_board + sma_zc - ant_elbow / 2]) cube(ant_elbow);
  color("black", 0.7) translate([sma_tip_x - ant_bend, sma_y + ant_elbow / 2, z_board + sma_zc]) rotate([-90, 0, 0]) cylinder(d = 9, h = 40);
  // stacking-header pins above the OLED shield, along its long edges
  for (y = [shield_dy + 1.3, shield_dy + shield_w - 1.3]) color("silver", 0.6)
    translate([shield_dx + 3, y - 0.3, z_board + oled_z + pcb_t]) cube([shield_l - 6, 0.6, pins_above]);
  color("silver", 0.7) translate([base_l - 5, usb_y - 4, z_board + usb_zc - 1.5]) cube([5.5, 8, 3]);
}

if (part == "tray") tray();
else if (part == "lid") translate([0, 0, z_seam + lid_t]) mirror([0, 0, 1]) lid();   // face down
else if (part == "fit_test") intersection() { tray(); translate([ox0 - 1, oy0 - 1, -1]) cube([outer_l + 2, outer_w + 2, z_board + sma_zc + 1]); }
else { color("lightgray") tray(); %lid(); stack(); }
