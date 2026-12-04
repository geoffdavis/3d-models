// Copyright (c) 2026 Geoff Davis
// SPDX-License-Identifier: CC-BY-SA-4.0
// Licensed under Creative Commons Attribution-ShareAlike 4.0 International:
// https://creativecommons.org/licenses/by-sa/4.0/

// CJMCU-4232 (FT4232HL, USB-A plug -> 4x UART) case with Dupont retention.
//
// The board mounts chip side DOWN, labelled side up, headers pointing up.
// Its 4 mounting holes hold everything together: an M3 screw goes down
// through a lid tube, through the board, into a heat-set insert in a tray
// standoff, so the same 4 screws clamp the board and close the case.
//
// Retention is two-stage:
//   1. Comb caps: a plate screwed over each 2x10 header (two 1x10 housings),
//      solid except for a short slot over the wired positions (wire_cols).
//      The slot runs out through the -x (USB) end: plug in, slide the cap on
//      from -x, screw it down. Wires pass; housing tops are held at both ends.
//   2. Zip-tie anchors: a pair of slots through the lid past the +x end of
//      each header. Lay the wires over the cap toward +x and tie the bundle
//      there, so a yank loads the tie, not the crimps.
//
// Board origin is its bottom-left corner seen from the labelled side, USB
// plug off the -x edge. Board outline and mounting holes are calipered;
// header positions were scaled off the vendor's drawing, so print
// part="fit_test" first.
//
// Hardware: 8x M3 heat-set inserts (Voron M3x5x4 style), 4x M3x8 for the
// case, 4x M3x6 for the caps.

/* [Board] */
board_l = 46.95;                   // x, without the USB plug (measured)
board_w = 34.10;                   // y (measured)
// Mounting holes, 3.07 mm, outer-to-outer 43.53 x 31.0 (measured), with the
// same margin at every corner, so the pattern is centred on the board.
hole_d = 3.07;
hole_dx = 43.53 - hole_d;          // 40.46 centre-to-centre, along the board
hole_dy = 31.0 - hole_d;           // 27.93 across
hole_x0 = (board_l - hole_dx) / 2; // 3.245
hole_y0 = (board_w - hole_dy) / 2; // 3.085
mount_holes = [for (x = [hole_x0, hole_x0 + hole_dx]) for (y = [hole_y0, hole_y0 + hole_dy]) [x, y]];
board_t = 1.6;
under_clear = 4;       // standoff height: chip-side parts and header solder tails
usb_y = board_w / 2;   // USB-A plug centre line
usb_w = 12.0;          // plug shell
usb_below = 1.14;      // shell straddles the board: proud of the chip side
usb_above = 1.0;       // ...and of the labelled side (measured)
// Header rows: [pin-1 x, pin-1 y, pins along, rows, angle]. In the header's
// own frame pins run +x and rows step +y; angle rotates that frame about
// pin 1 (90 = pins run +y, rows step -x).
headers = [
  [14.15, 1.86, 10, 2, 0],   // D (edge) + C, 3V3 GND x0..x7 each, pin 1 at USB end
  [14.15, board_w - 1.86 - 2.54, 10, 2, 0],   // A + B (edge), mirrored
];
// Row labels debossed in the lid, per header: [row 1, row 2]. Read with the
// labelled side up and the USB plug at the top: D C on the left, A B on the
// right. They sit at the USB end of each row, where the comb caps stop short.
labels = [["D", "C"], ["A", "B"]];
// Config/EEPROM header (RES/+5V, PWR, SUS, 1.8V, DATA): window only, so
// jumpers stay reachable. Set to [] to close it over.
open_headers = [[44.7, 11.9, 5, 2, 90]];

/* [Dupont] */
pitch = 2.54;
spacer_h = 2.5;        // male header plastic spacer
housing_h = 14;        // female housing height when seated
wire_d = 1.4;          // jumper insulation OD -- measure; slot = this + 0.1
// Housing positions that carry wires, 1-based along each row. Pi debug UART
// needs only GND, D0 (TX) and D1 (RX): positions 2-4 of 3V3 GND D0..D7.
wire_cols = [2, 4];
preload = 0.2;         // lid top sits this far below housing tops

/* [Case] */
wall = 2;
floor_t = 2;
lid_t = 2;
clr = 0.4;             // board-to-wall clearance
usb_clr = 0.4;         // around the plug shell
y_margin = 5;          // extra room each long side for the cap inserts
zip_anchors = true;    // false drops the anchors and pulls the far wall in to the board
seam_above_board = 2.5;
lip_h = 2;
lip_t = 1.2;
lip_gap = 0.2;         // lip-to-tray-wall clearance
// Heat-set inserts. Sources disagree on Voron M3x5x4 (5 OD x 4 long, or the
// reverse): measure yours. Hole is 1.2 mm deeper than the insert with a
// 1.6 mm wall, per common guidance.
insert_d = 4.0;
insert_l = 4.0;
insert_depth = insert_l + 1.2;
insert_wall = 1.6;
insert_chamfer = 0.4;
m3_clear = 3.4;
m3_head = 6.0;         // socket head 5.5 mm
standoff_d = insert_d + 2 * insert_wall;
tube_d = 8;
foot_d = 6;            // tube tip that clamps the board, kept to the pad area
foot_h = 1;
tube_floor = 3;
cap_t = 2.4;
boss_d = insert_d + 2 * insert_wall;
boss_h = 6;             // insert hole + cone tip + 0.8 mm under it, below lid_t
wclr = 0.35;           // housing-to-window clearance per side
zip_w = 4.2;           // zip-tie slot, along x
zip_t = 1.8;
zip_dy = 5.5;          // slot offset each side of the row centre
label_w = 2.0;         // letter box across the row (must clear the 2.54 pitch)
label_h = 2.8;         // letter box along the row
label_depth = 0.4;     // debossed into the lid top (its bed face as printed)
label_gap = 0.8;       // letter to cap edge

part = "print";        // [print, assembled, tray, lid, caps, fit_test, section, section_wall, section_usb, top_view]
$fn = 48;

// ---- derived ----
// Zip-tie anchors sit just past the far screw tubes: the tie runs under the
// lid across the board's width, and the tubes are the first thing in its way.
// This, not the board, sets how far the far wall is from the board edge.
zip_x = max([for (p = mount_holes) p[0]]) + tube_d / 2 + 0.5 + zip_w / 2;
x_margin = zip_anchors ? zip_x + zip_w / 2 + 0.6 - board_l - clr : 0;
z_bb = floor_t + under_clear;
z_bt = z_bb + board_t;
z_top = z_bt + spacer_h + housing_h - preload;
z_ceil = z_top - lid_t;
z_seam = z_bt + seam_above_board;
z_usb0 = z_bb - usb_below - usb_clr;   // plug opening, bottom
z_usb1 = z_bt + usb_above + usb_clr;   // plug opening, top
cx0 = -clr;
cx1 = board_l + clr + x_margin;
cy0 = -(clr + y_margin);
cy1 = board_w + clr + y_margin;
usb_open_w = usb_w + 2 * usb_clr;

// header-local geometry (pin 1 at the origin)
function wx0(h) = -pitch / 2 - wclr;
function wl(h) = h[2] * pitch + 2 * wclr;
function ww(h) = h[3] * pitch + 2 * wclr;
function wyc(h) = (h[3] - 1) * pitch / 2;
function wx1(h) = wx0(h) + wl(h);
function wxc(h) = (wx0(h) + wx1(h)) / 2;
function screw_dy(h) = ww(h) / 2 + 3.5;
function cap_x0(h) = wx0(h) - 1.5;  // short at the USB end to leave room for labels
function cap_x1(h) = wx1(h) + 1;

module at(h) translate([h[0], h[1], 0]) rotate([0, 0, h[4]]) children();
module cav2d() translate([cx0, cy0]) square([cx1 - cx0, cy1 - cy0]);
module outer2d() offset(r = wall) cav2d();
module cavity() translate([cx0, cy0, floor_t]) cube([cx1 - cx0, cy1 - cy0, z_ceil - floor_t]);
module window2d(h) translate([wx0(h), wyc(h) - ww(h) / 2]) square([wl(h), ww(h)]);
// one letter per row, centred on the row, between the screw counterbores and
// the cap's USB-end edge; upright with the USB end at the top
module labels2d() for (i = [0 : len(headers) - 1]) for (r = [0 : headers[i][3] - 1])
  translate([headers[i][0] + cap_x0(headers[i]) - label_gap - label_h / 2, headers[i][1] + r * pitch])
    rotate(90) offset(delta = 0.1) resize([label_w, label_h])
      text(labels[i][r], font = "Liberation Sans:style=Bold", halign = "center", valign = "center");
// box spanning the -x wall (and lip, for the lid) at the plug's y
module usb_box(x_in, z0, z1, shrink = 0)
  translate([cx0 - wall - 1, usb_y - usb_open_w / 2 + shrink, z0])
    cube([wall + 1 + x_in, usb_open_w - 2 * shrink, z1 - z0]);

// insert hole opening at z, going down, with a lead-in chamfer at the mouth.
// tip = cone at the blind end, for holes that print upside down (lid) where a
// flat end would be an unsupported ceiling; the tray's print upright.
module insert_hole(z, tip = false) translate([0, 0, z - insert_depth]) {
  cylinder(d = insert_d, h = insert_depth + 0.01);
  translate([0, 0, insert_depth - insert_chamfer])
    cylinder(d1 = insert_d, d2 = insert_d + 2 * insert_chamfer, h = insert_chamfer + 0.01);
  if (tip) translate([0, 0, -insert_d / 2]) cylinder(d1 = 0, d2 = insert_d, h = insert_d / 2 + 0.01);
}

module tray() {
  difference() {
    union() {
      difference() {
        linear_extrude(z_seam) outer2d();
        cavity();
      }
      // standoffs; one this close to a wall is hulled into it rather than
      // leaving a sliver of a gap the slicer can't fill
      for (p = mount_holes) hull() {
        translate([p[0], p[1], 0]) cylinder(d = standoff_d, h = z_bb);
        if (p[0] - standoff_d / 2 < cx0 + 1)
          translate([cx0 - 0.01, p[1] - standoff_d / 2, 0]) cube([0.01, standoff_d, z_bb]);
        if (p[0] + standoff_d / 2 > cx1 - 1)
          translate([cx1, p[1] - standoff_d / 2, 0]) cube([0.01, standoff_d, z_bb]);
      }
    }
    // plug notch, open to the seam so the board drops straight in
    usb_box(clr + 0.01, z_usb0, z_seam + 1);
    for (p = mount_holes) translate([p[0], p[1], 0]) insert_hole(z_bb);
  }
}

// Solid band just above the seam, from the lid wall in to the lip's inner
// face, with a 45-degree chamfer on top. Upside down on the bed, it grows
// inward from the wall at 45 degrees and the lip stands on it.
module lip_join() {
  w = lip_gap + lip_t;
  difference() {
    translate([0, 0, z_seam]) linear_extrude(w) cav2d();
    hull() {
      translate([0, 0, z_seam - 0.01]) linear_extrude(0.01) offset(delta = -w) cav2d();
      translate([0, 0, z_seam + w]) linear_extrude(0.01) offset(delta = 0.01) cav2d();
    }
  }
}

module lid() {
  difference() {
    union() {
      difference() {
        translate([0, 0, z_seam]) linear_extrude(z_top - z_seam) outer2d();
        cavity();
      }
      // alignment lip that drops inside the tray walls; lip_join() ties it
      // back to the lid wall it is inset from
      translate([0, 0, z_seam - lip_h]) linear_extrude(lip_h + 0.01) difference() {
        offset(delta = -lip_gap) cav2d();
        offset(delta = -(lip_gap + lip_t)) cav2d();
      }
      lip_join();
      // tab that fills the tray's plug notch down to just above the shell
      translate([cx0 - wall, usb_y - usb_open_w / 2 + 0.2, z_usb1])
        cube([wall + 0.01, usb_open_w - 0.4, z_seam - z_usb1 + 0.01]);
      // screw tubes: bottom face clamps the board onto the standoffs. Below
      // the seam they're trimmed to the lip's outer face, or the tubes near
      // the walls would hit the tray wall.
      intersection() {
        for (p = mount_holes) translate([p[0], p[1], z_bt]) {
          cylinder(d = foot_d, h = foot_h + 0.01);
          translate([0, 0, foot_h]) cylinder(d = tube_d, h = z_ceil - z_bt - foot_h + 0.01);
        }
        union() {
          linear_extrude(z_seam + 0.01) offset(delta = -lip_gap) cav2d();
          translate([0, 0, z_seam]) linear_extrude(z_top) outer2d();
        }
      }
      for (h = concat(headers, open_headers)) at(h)
        // skirt around each window steadies the housings sideways
        translate([0, 0, z_bt + spacer_h + 0.5]) linear_extrude(z_ceil - z_bt - spacer_h - 0.4)
          difference() {
            offset(delta = 1.2) window2d(h);
            window2d(h);
          }
      for (h = headers) at(h) for (s = [-1, 1])
        translate([wxc(h), wyc(h) + s * screw_dy(h), z_ceil - boss_h])
          cylinder(d = boss_d, h = boss_h + 0.01);
    }
    // clear the lip where the plug passes under it
    usb_box(lip_gap + lip_t + 0.5, z_usb0, z_usb1);
    for (p = mount_holes) translate([p[0], p[1], 0]) {
      translate([0, 0, z_bt - 1]) cylinder(d = m3_clear, h = 50);
      translate([0, 0, z_bt + tube_floor]) cylinder(d = m3_head, h = 50);
      // 45-degree step from head bore to clearance hole: the lid prints
      // upside down, so a flat step here would be an unsupported ledge
      cone_h = (m3_head - m3_clear) / 2;
      translate([0, 0, z_bt + tube_floor - cone_h])
        cylinder(d1 = m3_clear, d2 = m3_head, h = cone_h + 0.01);
    }
    for (h = concat(headers, open_headers)) at(h)
      translate([0, 0, z_bt + spacer_h]) linear_extrude(z_top) window2d(h);
    translate([0, 0, z_top - label_depth]) linear_extrude(label_depth + 1) labels2d();
    for (h = headers) for (s = [-1, 1]) {
      at(h) translate([wxc(h), wyc(h) + s * screw_dy(h), 0]) insert_hole(z_top, tip = true);
      // global x so every row's anchors line up past the board edge
      // (assumes angle 0, as both 2x10 rows are)
      if (zip_anchors)
        translate([zip_x - zip_w / 2, h[1] + wyc(h) + s * zip_dy - zip_t / 2, z_ceil - 1])
          cube([zip_w, zip_t, lid_t + 2]);
    }
  }
}

// one comb cap in header-local coordinates, flat at z=0
module cap(h) {
  half = ww(h) / 2 + 7;
  slot = (h[3] - 1) * pitch + wire_d + 0.1;
  difference() {
    linear_extrude(cap_t) offset(r = 1.5) offset(delta = -1.5)
      translate([cap_x0(h), wyc(h) - half]) square([cap_x1(h) - cap_x0(h), 2 * half]);
    // wire slot over the wired positions, open out the -x end, flared lead-in
    slot_x1 = (wire_cols[1] - 1) * pitch + wire_d / 2 + 0.2;
    translate([cap_x0(h) - 1, wyc(h) - slot / 2, -1]) cube([slot_x1 - cap_x0(h) + 1, slot, cap_t + 2]);
    translate([cap_x0(h), wyc(h), -1]) linear_extrude(cap_t + 2)
      polygon([[-0.01, -slot / 2 - 1], [-0.01, slot / 2 + 1], [1.5, slot / 2], [1.5, -slot / 2]]);
    for (s = [-1, 1]) translate([wxc(h), wyc(h) + s * screw_dy(h), -1])
      cylinder(d = m3_clear, h = cap_t + 2);
  }
}

// 1 mm plate with the windows and mount holes, to check the drawing-derived
// positions against the real board (labelled side up) before a full print
module fit_test() {
  linear_extrude(1) difference() {
    translate([-3, -3]) square([board_l + 6, board_w + 6]);
    for (h = concat(headers, open_headers)) at(h) window2d(h);
    for (p = mount_holes) translate(p) circle(d = m3_clear);
    translate([-4, usb_y - usb_open_w / 2]) square([5, usb_open_w]);
  }
}

module ghosts() {
  %translate([0, 0, z_bb]) cube([board_l, board_w, board_t]);
  %translate([-15.5, usb_y - usb_w / 2, z_bb - usb_below])
    cube([19, usb_w, usb_below + board_t + usb_above]);
  for (h = headers) at(h) %translate([-pitch / 2, -pitch / 2, z_bt + spacer_h])
    cube([h[2] * pitch, h[3] * pitch, housing_h]);
}

module both() { tray(); color("SteelBlue") lid(); }

if (part == "tray") tray();
else if (part == "lid") lid();
else if (part == "caps") for (i = [0 : len(headers) - 1]) translate([0, i * 26, 0]) cap(headers[i]);
else if (part == "fit_test") fit_test();
else if (part == "section") intersection() {  // y-slice through two mount holes
  both();
  translate([cx0 - 10, mount_holes[0][1], -1]) cube([100, 50, 50]);
}
else if (part == "section_wall") intersection() {  // x-slice: lip join on the long walls
  both();
  translate([25, cy0 - 10, -1]) cube([100, 100, 50]);
}
else if (part == "section_usb") intersection() {  // y-slice down the plug centre line
  union() { both(); color("Silver") translate([-15.5, usb_y - usb_w / 2, z_bb - usb_below]) cube([19, usb_w, usb_below + board_t + usb_above]); color("Green") translate([0, 0, z_bb]) cube([board_l, board_w, board_t]); }
  translate([cx0 - 20, usb_y, -1]) cube([100, 50, 50]);
}
else if (part == "top_view") {  // lid + caps, as seen from above
  color("SteelBlue") lid();
  for (h = headers) color("Orange") at(h) translate([0, 0, z_top]) cap(h);
  // preview only: fill the debossed letters so they show in a flat render
  color("Red") translate([0, 0, z_top - label_depth]) linear_extrude(label_depth - 0.05) labels2d();
}
else if (part == "assembled") {
  tray();
  color("SteelBlue", 0.6) lid();
  for (h = headers) color("Orange") at(h) translate([0, 0, z_top]) cap(h);
  ghosts();
} else {
  tray();
  // lid flipped onto its flat top
  translate([0, cy1 + (cy1 - cy0) + 4 * wall + 10, z_top]) rotate([180, 0, 0]) lid();
  for (i = [0 : len(headers) - 1]) translate([cx1 + 18, cy0 + 9 + i * 26, 0]) cap(headers[i]);
}
