// Copyright (c) 2026 Geoff Davis
// SPDX-License-Identifier: CC-BY-SA-4.0
// Licensed under Creative Commons Attribution-ShareAlike 4.0 International:
// https://creativecommons.org/licenses/by-sa/4.0/

// The Minka Aire RF bridge stack, for fit checks against the enclosure:
//   D1 Mini32 (MH-ET LIVE MiniKit style, ESP32-WROOM-32 on top)
//   D1 mini protoshield with an Ebyte E07-M1101D-SMA (CC1101) on top
//   D1 mini 0.66" OLED shield
// plus the fixed right-angle SMA antenna.
//
// Frame: origin at the Mini32's bottom-left corner seen from the OLED side,
// USB on the right (+x), antenna on the left; z up from the Mini32's bottom
// face. The enclosure places this at its seat height.
//
// Sources: Mini32 39.18 x 31.18 by calipers (published 39 x 31: espboards.dev,
// D1 Mini32 / MH-ET LIVE MiniKit); 0.66" OLED
// shield ~28 x 25.5 (vendor listings). Heights and the jack are read off ruler
// photos scaled by the 2.54 mm pin pitch. Values marked PLACEHOLDER still want
// calipers.
//
// stack(infl, sweep): infl grows every part by that much on each side (for
// clearance checks); sweep extrudes every part upward by that much (the path
// it takes when dropped in from the front).

/* [Stack: D1 Mini32] */
base_l = 39.18;      // x (calipers; published 39)
base_w = 31.18;      // y (calipers; published 31)
pcb_t = 1.6;
tails_below = 1.6;   // header pin tails under the Mini32 (calipers; part of stack_total)
// ESP32-WROOM-32 on top, PCB antenna at the left end
esp_l = 25.5; esp_w = 18.0; esp_h = 3.1;
esp_x = 0;           // PLACEHOLDER: flush with the left end
esp_y = (31.18 - 18.0) / 2;
// micro-USB on top at the right end
usb_l = 5.5;         // along x
usb_w = 7.5;         // along y
usb_h = 2.4;         // top 4.00 above the Mini32's bottom face (calipers)
usb_over = 0.6;      // past the Mini32's right edge. PLACEHOLDER
usb_y = 31.18 / 2;    // centred across the full width, keying notch included (confirmed)

/* [Stack: shields] */
shield_l = 28.7;     // x (vendor ~28; ruler photo 28.7). PLACEHOLDER
shield_w = 25.6;     // y
shield_dx = 6.0;     // shields' left edge from the Mini32's left edge (calipers)
shield_dy = (31.18 - 25.6) / 2;  // centred across (end photo)
stack_total = 30.8;  // pin tails under the Mini32 to pin tips on top (calipers)
// The OLED shield's height follows from stack_total.
oled_z = stack_total - 1.6 - 1.6 - 1.0;   // - tails_below - pcb_t - pins_above
proto_z = 1.6 + 12.0;  // protoshield bottom face: ~12 above the Mini32's top, +-connector slop (measured)
hdr_h = 8.5;         // female header body height
pin_row_dy = 1.37;   // header row centre from the shield's long edges (D1 mini: rows 22.86 apart)
hdr_x0 = 0.5;        // header body's left end from the shield's left edge. PLACEHOLDER
hdr_n = 8;
pins_above = 1.0;    // pins above the OLED shield's top face (ruler photo). PLACEHOLDER
// wire bundle between the Mini32 and the protoshield, right end (photo)
wires_x0 = 27.0; wires_x1 = 32.0;  // PLACEHOLDER

/* [Stack: OLED] */
// 0.66" module on top of the OLED shield, long side up the wall (y).
disp_l = 15.0;       // x (photo). PLACEHOLDER
disp_w = 18.4;       // y (photo). PLACEHOLDER
disp_h = 2.0;        // glass + frame above the shield. PLACEHOLDER
disp_dx = 0.0;       // display's left edge from the shield's left edge (photo: flush). PLACEHOLDER
active_w = 10.1;     // 48 px across (x)
active_h = 13.4;     // 64 px up (y)

/* [Stack: E07 and SMA jack] */
// The E07 stands off the protoshield; the jack straddles its short edge.
sma_bottom_above = 2.8;  // jack body's bottom above the protoshield's top face (calipers)
e07_bottom_above = 3.7;  // E07's bottom face above the protoshield's top face (calipers)
sma_zc = proto_z + 1.6 + sma_bottom_above + 6.58 / 2;   // jack centre above the Mini32's bottom face
sma_y = 31.18 / 2;    // PLACEHOLDER
// All of the thread sits outside the Mini32's footprint, on purpose: it pokes
// through the case wall so the antenna comes off without opening the box.
sma_thread_x = -1.5; // thread starts 1.5 out from the Mini32's edge (measured)
sma_len = 7.85;      // flange to tip, thread included (calipers, 7.8-7.9)
sma_barrel = sma_len - 5.2;   // plain barrel before the 5.2 of thread (~2.6 measured directly)
sma_flange_x = sma_thread_x + sma_barrel;   // flange's outer face: ~1.15 inside the Mini32's edge
sma_tip_x = sma_flange_x - sma_len;   // jack tip: 5.2 of thread out from sma_thread_x
sma_thread_d = 6.35; // 1/4"-36
sma_body = 6.58;     // square body, total height (calipers)
sma_body_l = 1.55;   // square flange's thickness along x (calipers); the E07's edge butts against it
e07_l = 16.0;        // E07 PCB along x, from the jack's flange. PLACEHOLDER
e07_w = 14.0;        // along y. PLACEHOLDER
e07_t = 1.0;
e07_zc = proto_z + 1.6 + e07_bottom_above + e07_t / 2;

/* [Stack: antenna] */
// Fixed right-angle plug. Screwed on, its straight section (knurled sleeve
// and hex nut) runs from the elbow to where the nut covers the jack's thread;
// the elbow is turned so the whip points up the wall.
ant_far = 18.5;      // elbow's far edge from the Mini32's antenna-end edge (measured)
ant_elbow = 8.0;     // elbow block, cube. PLACEHOLDER
// From the board edge outward, screwed on: the nut's smooth barrel, then its
// hex out to the elbow.
ant_barrel_d = 7.7;  // smooth barrel OD (measured)
ant_hex_d = 8.9;     // hex across the corners (measured)
// The plug threads on only as deep as the jack's thread, so its front face
// sits where the thread starts; the hex begins 2.6 further out (measured).
ant_front_x = sma_thread_x;
ant_hex_x = ant_front_x - 2.6;
ant_whip_d = 10.0;   // rubber sleeve at the elbow (end photo ~10-11). PLACEHOLDER
ant_whip_l = 60;     // only the first bit matters for fit

$fn = 48;
assert(abs(tails_below + oled_z + pcb_t + pins_above - stack_total) < 0.01, "oled_z formula is out of step with tails_below / pcb_t / pins_above");

// ---- derived (stack frame) ----
proto_top = proto_z + pcb_t;
oled_top_z = oled_z + pcb_t;
glass_top = oled_top_z + disp_h;
pins_top = oled_top_z + pins_above;
stack_top = max(glass_top, pins_top);
usb_zc = pcb_t + usb_h / 2;
disp_x = shield_dx + disp_dx;
disp_y = shield_dy + (shield_w - disp_w) / 2;
active_cx = disp_x + disp_l / 2;   // active area centre, assumed centred on the module
active_cy = disp_y + disp_w / 2;
ant_hinge_in = -ant_far + ant_elbow;       // elbow block's inner face
ant_engage = ant_front_x - sma_tip_x;      // jack the nut covers, from the tip
assert(ant_front_x <= sma_flange_x, "antenna nut runs into the jack's flange");
assert(ant_hinge_in < ant_hex_x && ant_hex_x < ant_front_x, "antenna sections out of order");
assert(ant_hinge_in < sma_tip_x, "elbow overlaps the jack");

// a box grown by i on every side and swept up by s
module bx(p, d, i, s) hull() for (z = [0, s]) translate([p[0] - i, p[1] - i, p[2] - i + z]) cube([d[0] + 2 * i, d[1] + 2 * i, d[2] + 2 * i]);
// a cylinder along x
module cx(p, d, l, i, s) hull() for (z = [0, s]) translate([p[0] - i, p[1], p[2] + z]) rotate([0, 90, 0]) cylinder(d = d + 2 * i, h = l + 2 * i);

module stack(infl = 0, sweep = 0) {
  i = infl; s = sweep;
  // Mini32
  bx([0, 0, 0], [base_l, base_w, pcb_t], i, s);
  bx([shield_dx, shield_dy, -tails_below], [hdr_n * 2.54, shield_w, tails_below], i, s);   // pin tails
  bx([esp_x, esp_y, pcb_t], [esp_l, esp_w, esp_h], i, s);
  bx([base_l - usb_l + usb_over, usb_y - usb_w / 2, pcb_t], [usb_l, usb_w, usb_h], i, s);
  // headers: Mini32 -> protoshield -> OLED shield, both long edges
  for (y = [shield_dy + pin_row_dy, shield_dy + shield_w - pin_row_dy]) {
    bx([shield_dx + hdr_x0, y - 1.27, pcb_t], [hdr_n * 2.54, 2.54, proto_z - pcb_t], i, s);
    bx([shield_dx + hdr_x0, y - 1.27, proto_top], [hdr_n * 2.54, 2.54, oled_z - proto_top], i, s);
    bx([shield_dx + hdr_x0, y - 0.32, oled_top_z], [hdr_n * 2.54, 0.64, pins_above], i, s);
  }
  bx([wires_x0, shield_dy, pcb_t], [wires_x1 - wires_x0, shield_w, proto_z - pcb_t], i, s);
  // protoshield, E07, jack
  bx([shield_dx, shield_dy, proto_z], [shield_l, shield_w, pcb_t], i, s);
  bx([sma_flange_x + sma_body_l, sma_y - e07_w / 2, e07_zc - e07_t / 2], [e07_l, e07_w, e07_t], i, s);
  bx([sma_flange_x, sma_y - sma_body / 2, sma_zc - sma_body / 2], [sma_body_l, sma_body, sma_body], i, s);
  cx([sma_tip_x, sma_y, sma_zc], sma_thread_d, sma_flange_x - sma_tip_x, i, s);   // thread and plain barrel
  // OLED shield and display
  bx([shield_dx, shield_dy, oled_z], [shield_l, shield_w, pcb_t], i, s);
  bx([disp_x, disp_y, oled_top_z], [disp_l, disp_w, disp_h], i, s);
}

// The antenna as mounted: nut over the jack's thread, elbow block outside,
// whip turned to point up the wall (+y).
module antenna(infl = 0) {
  i = infl;
  cx([ant_hinge_in, sma_y, sma_zc], ant_hex_d, ant_hex_x - ant_hinge_in, i, 0);   // hex
  cx([ant_hex_x, sma_y, sma_zc], ant_barrel_d, ant_front_x - ant_hex_x, i, 0);      // smooth barrel
  bx([ant_hinge_in - ant_elbow, sma_y - ant_elbow / 2, sma_zc - ant_elbow / 2], [ant_elbow, ant_elbow, ant_elbow], i, 0);
  translate([ant_hinge_in - ant_elbow / 2, sma_y + ant_elbow / 2 - i, sma_zc]) rotate([-90, 0, 0]) cylinder(d = ant_whip_d + 2 * i, h = ant_whip_l);
}

// Coloured, for pictures.
module stack_view() {
  color("seagreen") translate([0, 0, 0]) cube([base_l, base_w, pcb_t]);
  color("silver") translate([esp_x, esp_y, pcb_t]) cube([esp_l, esp_w, esp_h]);
  color("silver") translate([base_l - usb_l + usb_over, usb_y - usb_w / 2, pcb_t]) cube([usb_l, usb_w, usb_h]);
  color("dimgray") for (y = [shield_dy + pin_row_dy, shield_dy + shield_w - pin_row_dy]) {
    translate([shield_dx + hdr_x0, y - 1.27, pcb_t]) cube([hdr_n * 2.54, 2.54, proto_z - pcb_t]);
    translate([shield_dx + hdr_x0, y - 1.27, proto_top]) cube([hdr_n * 2.54, 2.54, oled_z - proto_top]);
  }
  color("orange", 0.6) translate([wires_x0, shield_dy, pcb_t]) cube([wires_x1 - wires_x0, shield_w, proto_z - pcb_t]);
  color("royalblue") translate([shield_dx, shield_dy, proto_z]) cube([shield_l, shield_w, pcb_t]);
  color("darkgreen") translate([sma_flange_x + sma_body_l, sma_y - e07_w / 2, e07_zc - e07_t / 2]) cube([e07_l, e07_w, e07_t]);
  color("gold") { translate([sma_flange_x, sma_y - sma_body / 2, sma_zc - sma_body / 2]) cube([sma_body_l, sma_body, sma_body]);
    translate([sma_tip_x, sma_y, sma_zc]) rotate([0, 90, 0]) cylinder(d = sma_thread_d, h = sma_flange_x - sma_tip_x); }
  color("steelblue") translate([shield_dx, shield_dy, oled_z]) cube([shield_l, shield_w, pcb_t]);
  color("black") translate([disp_x, disp_y, oled_top_z]) cube([disp_l, disp_w, disp_h]);
  color("silver") for (y = [shield_dy + pin_row_dy, shield_dy + shield_w - pin_row_dy]) for (k = [0 : hdr_n - 1])
    translate([shield_dx + hdr_x0 + 1.27 + k * 2.54 - 0.32, y - 0.32, oled_top_z]) cube([0.64, 0.64, pins_above]);
}

module antenna_view() color("gold") antenna();
