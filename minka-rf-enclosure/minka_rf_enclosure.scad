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
// Assembly: drop the stack in from the front (the SMA jack's thread slides
// down a slot in the left wall to a round hole; the antenna screws on from
// outside), then press the lid on: four tabs on its skirt click into a groove
// inside the top and bottom walls (closure = "snap"; a notch at the bottom
// seam lets a fingernail or small screwdriver open it). closure = "screw"
// instead uses 4 M3 screws into heat-set inserts in corner posts. Keyholes in
// the back hang it on two screws (big end down, slide down).
//
// The boards, jack and antenna are modelled in minka_stack.scad; this file
// sizes the case from them. tools/check.sh runs the fit checks.
// !!! Stack dimensions marked PLACEHOLDER are photo estimates, not measured.
// Print part="fit_test" before the full case.

/* [Part] */
part = "assembled"; // [assembled, stack, tray, lid, fit_test]
closure = "snap";   // [snap, screw]

include <minka_stack.scad>   // the boards, jack and antenna: every stack dimension lives there

/* [Fit] */
under_clear = 3.2;   // floor to the Mini32's bottom face: tails_below (1.6) + 1.6 clear
clr = 1.0;           // Mini32 to inside walls, each side but the left
clr_left = 0.5;      // Mini32's antenna end to the left wall: keeps more SMA thread outside
// The first fit test printed 0.8 mm looser than modelled in both X and Y
// (2.3 / 2.8 mm of play for 1.5 / 2.0 designed): this printer makes inside
// walls ~0.4 mm bigger per side. So a low rim around the Mini32's PCB locates
// it, sized for that; the rest of the cavity keeps its clearance.
rim_gap = 0.3;       // PCB edge to the rim, each side, as printed
print_grow = 0.4;    // how much bigger per side this printer makes an inside wall

/* [OLED window] */
win_margin = 0.6;    // around the display's active area
oled_win_w = active_w + 2 * win_margin;
oled_win_h = active_h + 2 * win_margin;

/* [USB hole (right wall)] */
usb_open_w = 12.0;   // for the cable's overmould, y
usb_open_h = 9.0;    // ...and z

/* [Antenna hole (left wall)] */
// The jack's threads stick out past the Mini32's left edge, so they slide
// down a narrow slot in the left wall (closed by a tongue on the lid) to a
// round hole that the right-angle antenna's hex nut passes through. The
// right-angle elbow sits outside, turned so the whip points up the wall.
sma_slot_clr = 1.0;  // slot = sma_thread_d + this
ant_hole_clr = 1.0;  // round hole for the nut's smooth barrel = ant_barrel_d + this
min_engage = 3.5;    // SMA thread the antenna's nut must be able to cover
sma_z_slop = 1.0;    // +- on the jack's height: the E07's solder joints vary between units

/* [Case] */
wall = 1.5;
floor_t = 1.6 + 2.6 + 1.2;   // back: keyhole lip + head pocket + cap (kh_lip + kh_pocket + kh_cap)
lid_t = 2.0;
win_chamfer = 45;    // window flares out at this angle from straight through, for off-axis reading
top_clear = 0.6;     // highest part (pins or glass) to lid underside
pad = 3.0;           // corner pads under the Mini32, square
press_d = 2.4;       // lid posts that press the OLED shield down, right of the display
press_in = 5.0;      //   ...this far in from its long edges (clear of the pin rows)
press_extra = 1.0;   //   ...and reach this far past the modelled shield: the first lid-on test
                     //   rattled ~1 mm in z (header seating varies); the headers take the preload
left_post_x = 8.0;   // left screw posts sit this far along the top/bottom walls, clear of the antenna whip
whip_chan = 0;       // channel in the left wall's outside for the antenna whip, if it needs one
lip_h = 2.0;         // locating lip under the lid, inside the walls
lip_t = 1.2;
fit = 0.2;           // lip to wall

/* [Snap fit] */
skirt_h = 5.0;       // lid skirt depth inside the walls
skirt_t = 1.2;
tab_w = 9.0;         // latch tabs, two on each of the top and bottom walls
tab_slit = 0.8;      // slits that free each tab from the skirt
bump = 0.5;          // how far each tab's bump reaches into the groove
bump_h = 1.2;        // bump height (z); its lower face is a 45 degree lead-in
bump_up = 0.8;       // bump's bottom above the skirt's free edge
groove_clr = 0.1;    // groove = bump + this, all round
pry_w = 5.0;         // notch at the bottom seam for opening it
pry_h = 1.0;

/* [Lid screws (closure = "screw")] */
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
kh_pocket = 2.6;     // pocket the screw head slides along: head height + clearance
kh_cap = 1.2;        // closes the pockets from inside, so no screw can reach the Mini32's pins

$fn = 64;
eps = 0.01;

// ---- derived ----
cx0 = -clr_left;
cx1 = base_l + clr;
cy0 = -clr;
cy1 = base_w + clr;
z_board = floor_t + under_clear;               // Mini32 bottom face, case frame
z_seam = z_board + stack_top + top_clear;      // tray top = lid underside
boss_d = insert_d + 2 * insert_wall;
post_off = insert_d / 2 + 0.8;                 // post centre past each cavity wall
screw = closure == "screw";
posts = screw ? [for (y = [cy0 - post_off, cy1 + post_off]) each [[cx0 + left_post_x, y], [cx1 + post_off, y]]] : [];
ox0 = cx0 - wall; ox1 = screw ? cx1 + post_off + boss_d / 2 : cx1 + wall;
oy0 = screw ? cy0 - post_off - boss_d / 2 : cy0 - wall; oy1 = screw ? cy1 + post_off + boss_d / 2 : cy1 + wall;
tab_xs = [cx0 + (cx1 - cx0) / 4, cx0 + 3 * (cx1 - cx0) / 4];
bump_z = z_seam - skirt_h + bump_up;           // bottom of the tabs' bumps
elbow_in = ant_hinge_in;                       // hinge block's inner face, board frame
sma_slot_w = sma_thread_d + sma_slot_clr;
oled_x = active_cx;                            // window centre, board frame
oled_y = active_cy;
sma_hole_d = ant_barrel_d + ant_hole_clr;      // the nut's smooth barrel reaches into the wall through this
nut_front = ant_front_x;                       // screwed-on nut's inner face

echo(str(closure, " lid; outer ", ox1 - ox0, " x ", oy1 - oy0, " x ", z_seam + lid_t, " mm"));
assert(bump + groove_clr < wall - 0.6, "groove leaves too little wall");
echo(str("antenna elbow clears the outer wall by ", cx0 - wall - elbow_in, " mm; whip clears the channel by ",
  (cx0 - wall + whip_chan) - (elbow_in - ant_elbow / 2 + ant_whip_d / 2), " mm"));
assert(elbow_in <= cx0 - wall - 0.5, "antenna elbow hits the left wall");
echo(str("SMA thread: ", sma_thread_x - sma_tip_x, " mm, ", min(sma_thread_x - sma_tip_x, (cx0 - wall) - sma_tip_x), " of it outside the wall; the nut covers ", ant_engage, "; its hex clears the wall by ", (cx0 - wall) - ant_hex_x, " mm"));
assert(ant_engage >= min_engage, "the antenna's nut can't cover enough thread");
assert(ant_hex_x <= cx0 - wall - 0.3, "the antenna nut's hex hits the left wall: widen the hole for it");
assert(kh_spacing + kh_head_d < cx1 - cx0, "keyholes don't fit the back");
assert(kh_lip + kh_pocket + kh_cap <= floor_t, "keyhole pockets break through the back");

// Outline: the wall around the cavity, rounded outside corners; with screws,
// the four posts as lobes and the inside corners between them filleted.
fillet = 2;
corner_r = 1.5;
module outline2d()
  if (screw) offset(r = -fillet) offset(r = 2 * fillet) offset(r = -fillet) union() {
    translate([cx0 - wall, cy0 - wall]) square([cx1 - cx0 + 2 * wall, cy1 - cy0 + 2 * wall]);
    for (p = posts) translate(p) circle(d = boss_d);
  }
  else translate([ox0 + corner_r, oy0 + corner_r]) offset(r = corner_r) square([ox1 - ox0 - 2 * corner_r, oy1 - oy0 - 2 * corner_r]);

module usb_hole()
  translate([cx1 - 1, usb_y - usb_open_w / 2, z_board + usb_zc - usb_open_h / 2])
    cube([wall + 2, usb_open_w, usb_open_h]);

// Round hole with a 45 degree peak on top so it prints without support
// (the tray prints on its back, so +z in the case is up on the printer).
module sma_hole()
  translate([cx0 - wall - 1, sma_y, z_board + sma_zc]) rotate([0, 90, 0])
    linear_extrude(wall + 2) {
      hull() for (dz = [-sma_z_slop, sma_z_slop]) translate([-dz, 0]) circle(d = sma_hole_d);   // 2D -x = case +z
      // slot up to the seam for the jack's threads (2D -x = case +z)
      translate([-(z_seam - z_board - sma_zc) - 1, -sma_slot_w / 2]) square([z_seam - z_board - sma_zc + 1, sma_slot_w]);
    }

// Lid tongue that fills the slot down to where it meets the round hole.
sma_tongue_z = z_board + sma_zc + sma_z_slop + sqrt(pow(sma_hole_d / 2, 2) - pow(sma_slot_w / 2, 2));

module keyhole() {
  translate([0, 0, -1]) {
    cylinder(d = kh_head_d, h = 1 + kh_lip + kh_pocket);
    hull() { cylinder(d = kh_shank_w, h = 1 + kh_lip + eps); translate([0, kh_slot, 0]) cylinder(d = kh_shank_w, h = 1 + kh_lip + eps); }
  }
  // pocket behind the lip for the head to slide into
  translate([0, 0, kh_lip]) hull() { cylinder(d = kh_head_d, h = kh_pocket); translate([0, kh_slot, 0]) cylinder(d = kh_head_d, h = kh_pocket); }
}

module tray(pg = print_grow) {   // pg = 0: the tray as it should print, for fit checks
  difference() {
    union() {
      difference() {
        linear_extrude(z_seam) outline2d();
        translate([cx0, cy0, floor_t]) cube([cx1 - cx0, cy1 - cy0, z_seam]);
      }
      // corner pads the Mini32 rests on
      for (x = [0, base_l - pad]) for (y = [0, base_w - pad])
        translate([x, y, floor_t - eps]) cube([pad, pad, under_clear + eps]);
      // locating rim round the Mini32's PCB, up to its top face
      g = rim_gap - pg;
      difference() {
        translate([cx0 - eps, cy0 - eps, floor_t - eps]) cube([cx1 - cx0 + 2 * eps, cy1 - cy0 + 2 * eps, under_clear + pcb_t + eps]);
        translate([-g, -g, floor_t - 1]) cube([base_l + 2 * g, base_w + 2 * g, under_clear + pcb_t + 2]);
      }
    }
    usb_hole();
    sma_hole();
    // channel for the antenna whip, which runs up the outside of the left wall
    if (whip_chan > 0)
    translate([cx0 - wall - 1, sma_y - (ant_whip_d + 1) / 2, z_board + sma_zc - (ant_whip_d + 1) / 2])
      cube([1 + whip_chan, oy1 + 1 - (sma_y - (ant_whip_d + 1) / 2), ant_whip_d + 1]);
    for (p = posts) translate([p[0], p[1], z_seam - insert_depth]) {
      cylinder(d = insert_d, h = insert_depth + 1);
      translate([0, 0, insert_depth - 0.4]) cylinder(d1 = insert_d, d2 = insert_d + 0.8, h = 0.4 + eps);
    }
    yc = (cy0 + cy1) / 2 - kh_slot / 2;
    for (s = [-1, 1]) translate([(cx0 + cx1) / 2 + s * kh_spacing / 2, yc, 0]) keyhole();
    if (!screw) {
      // groove inside the top and bottom walls for the lid's tab bumps
      for (y = [cy0 - bump - groove_clr, cy1 - eps])
        translate([cx0, y, bump_z - groove_clr]) cube([cx1 - cx0, bump + groove_clr + eps, bump_h + 2 * groove_clr]);
      // pry notch at the bottom seam
      translate([(cx0 + cx1) / 2 - pry_w / 2, oy0 - 1, z_seam - pry_h]) cube([pry_w, wall + 2, pry_h + 1]);
    }
  }
}

module lid(press = true) {
  zl = z_seam;
  difference() {
    union() {
      translate([0, 0, zl]) linear_extrude(lid_t) outline2d();
      // skirt just inside the walls: a short locating lip with screws, or
      // with snap the deeper skirt carrying the latch tabs
      sh = screw ? lip_h : skirt_h;
      st = screw ? lip_t : skirt_t;
      difference() {
        translate([cx0 + fit, cy0 + fit, zl - sh]) cube([cx1 - cx0 - 2 * fit, cy1 - cy0 - 2 * fit, sh + eps]);
        translate([cx0 + fit + st, cy0 + fit + st, zl - sh - 1]) cube([cx1 - cx0 - 2 * (fit + st), cy1 - cy0 - 2 * (fit + st), sh + 2]);
        // slits either side of each tab, the skirt's full depth, so the tabs hang from the lid
        if (!screw) for (x = tab_xs) for (sgn = [-1, 1]) for (y = [cy0 - 1, cy1 - fit - st - 1])
          translate([x + sgn * (tab_w + tab_slit) / 2 - tab_slit / 2, y, zl - sh - 1]) cube([tab_slit, fit + st + 2, sh + 1]);
      }
      // the tabs' bumps: 45 degree lead-in below, flat catch on top
      if (!screw) for (x = tab_xs) for (side = [0, 1]) {
        yf = side == 0 ? cy0 + fit : cy1 - fit;           // tab's outer face
        out = side == 0 ? -1 : 1;
        translate([x - tab_w / 2, 0, 0]) rotate([90, 0, 90]) linear_extrude(tab_w)
          polygon([[yf, bump_z], [yf + out * bump, bump_z + bump], [yf + out * bump, bump_z + bump_h], [yf, bump_z + bump_h]]);
      }
      // tongue that closes the SMA slot
      difference() {   // its bottom follows the round hole
        translate([cx0 - wall, sma_y - sma_slot_w / 2 + fit, z_board + sma_zc])
          cube([wall, sma_slot_w - 2 * fit, zl - z_board - sma_zc + eps]);
        hull() for (dz = [-sma_z_slop, sma_z_slop])
          translate([cx0 - wall - 1, sma_y, z_board + sma_zc + dz]) rotate([0, 90, 0]) cylinder(d = sma_hole_d + 2 * fit, h = wall + 2);
      }
      // posts that hold the stack down on the OLED shield, right of the display
      if (press) for (y = [shield_dy + press_in, shield_dy + shield_w - press_in])
        translate([(disp_x + disp_l + shield_dx + shield_l) / 2, y, z_board + oled_top_z - press_extra]) cylinder(d = press_d, h = zl - (z_board + oled_top_z) + press_extra + eps);
    }
    // OLED window: the active area plus margin at the underside, flaring out
    // to the face so the text can be read off-axis
    flare = lid_t * tan(win_chamfer);
    hull() {
      translate([oled_x - oled_win_w / 2, oled_y - oled_win_h / 2, zl - 1]) cube([oled_win_w, oled_win_h, 1 + eps]);
      translate([oled_x - oled_win_w / 2 - flare, oled_y - oled_win_h / 2 - flare, zl + lid_t]) cube([oled_win_w + 2 * flare, oled_win_h + 2 * flare, 1]);
    }
    for (p = posts) translate([p[0], p[1], zl - 1]) {
      cylinder(d = m3_clear, h = lid_t + 2);
      translate([0, 0, 1 + head_left]) cylinder(d = m3_head, h = lid_t);
    }
  }
}

// Stack seat height in the case frame, for tools/fit.scad.
function seat_z() = z_board;

if (part == "tray") tray();
else if (part == "lid") translate([0, 0, z_seam + lid_t]) mirror([0, 0, 1]) lid();   // face down
else if (part == "fit_test") intersection() {
  tray();   // the back, the pads and the bottom of the walls up past the USB hole
  translate([ox0 - 1, oy0 - 1, -1]) cube([ox1 - ox0 + 2, oy1 - oy0 + 2, z_board + usb_zc + usb_open_h / 2 + 3]);
}
else if (part == "stack") { stack_view(); antenna_view(); }
else { color("lightgray") tray(); %lid(); translate([0, 0, z_board]) { stack_view(); antenna_view(); } }
