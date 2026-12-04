// Copyright (c) 2026 Geoff Davis
// SPDX-License-Identifier: CC-BY-SA-4.0
// Licensed under Creative Commons Attribution-ShareAlike 4.0 International:
// https://creativecommons.org/licenses/by-sa/4.0/

// SwitchBot Lock adapter for a 1930s mortise lock
//
// One face of the disc has a rectangular pocket that slips over the stock
// brass lever/spindle; the other face carries a fin, parallel to the pocket,
// for the SwitchBot's thumb-turn gripper to grab.
//
// Print orientation: pocket face down on the bed, fin pointing up.
// No supports needed (the pocket ceiling is a ~7 mm bridge).

/* [Disc] */
disc_d        = 39.33;  // cylinder diameter
floor_t       = 2.5;    // solid material between pocket bottom and fin face
edge_chamfer  = 0.6;    // chamfer on the disc's outer edges

/* [Pocket for stock lever] */
lever_w       = 6.2;    // measured lever width
lever_h       = 28.65;  // measured lever length (runs parallel to the fin)
lever_depth   = 9.8;    // measured lever protrusion (pocket depth)
fit_clearance = 0.2;    // added per side; tune for your printer
pocket_lead   = 0.5;    // entry chamfer so it slides on easily

/* [Fin] */
fin_w         = 4.65;   // fin thickness
fin_h         = 30.2;   // fin length across the disc
fin_depth     = 10.35;  // fin height off the disc face
fin_round     = 1.0;    // corner radius on the fin's free edges
fin_fillet    = 1.5;    // fillet where the fin meets the disc

/* [Hidden] */
$fn = 96;
eps = 0.01;

pocket_w = lever_w + 2 * fit_clearance;
pocket_h = lever_h + 2 * fit_clearance;
pocket_d = lever_depth + fit_clearance;  // a little extra so it bottoms on the lever, not the face
disc_t   = pocket_d + floor_t;

// Disc with chamfered top and bottom edges.
module disc() {
    r = disc_d / 2;
    c = edge_chamfer;
    rotate_extrude()
        polygon([
            [0, 0], [r - c, 0], [r, c],
            [r, disc_t - c], [r - c, disc_t], [0, disc_t]
        ]);
}

// Rectangular pocket with a lead-in chamfer at the opening (z = 0).
module pocket_with_lead() {
    translate([-pocket_w / 2, -pocket_h / 2, -eps])
        cube([pocket_w, pocket_h, pocket_d + eps]);
    hull() {
        translate([-(pocket_w / 2 + pocket_lead), -(pocket_h / 2 + pocket_lead), -eps])
            cube([pocket_w + 2 * pocket_lead, pocket_h + 2 * pocket_lead, eps]);
        translate([-pocket_w / 2, -pocket_h / 2, pocket_lead])
            cube([pocket_w, pocket_h, eps]);
    }
}

// Fin: long axis along X (same as the pocket's long axis), rounded free
// edges, standing on z = 0.
module fin() {
    r = fin_round;
    hull() {
        // base: sharp so it fuses flat to the disc
        translate([-fin_h / 2, -fin_w / 2, 0])
            cube([fin_h, fin_w, eps]);
        // rounded top edges/corners
        for (x = [-fin_h / 2 + r, fin_h / 2 - r], y = [-fin_w / 2 + r, fin_w / 2 - r])
            translate([x, y, fin_depth - r]) sphere(r = r, $fn = 32);
        // rounded vertical corners down the ends
        for (x = [-fin_h / 2 + r, fin_h / 2 - r], y = [-fin_w / 2 + r, fin_w / 2 - r])
            translate([x, y, 0]) cylinder(r = r, h = fin_depth - r, $fn = 32);
    }
    // root fillet along both long sides
    for (s = [-1, 1])
        translate([0, s * (fin_w / 2), 0])
            fillet_strip(fin_h - 2 * r, s);
}

// Concave fillet strip running along X, on side s (+1 / -1) of the fin.
module fillet_strip(len, s) {
    f = fin_fillet;
    rotate([90, 0, 90])
        translate([0, 0, -len / 2])
            linear_extrude(len)
                difference() {
                    translate([s > 0 ? 0 : -f, 0]) square([f, f]);
                    translate([s * f, f]) circle(r = f, $fn = 48);
                }
}

module adapter() {
    difference() {
        disc();
        rotate([0, 0, 90]) pocket_with_lead();  // long axis along X, parallel to the fin
    }
    translate([0, 0, disc_t - eps]) fin();
}

adapter();
