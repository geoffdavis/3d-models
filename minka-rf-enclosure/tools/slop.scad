// The SMA jack and the mounted antenna at the extremes of sma_z_slop (the
// E07's solder height varies between units), against the tray (with the
// jack's drop-in path) and the lid. Volume should be 0.
use <../minka_rf_enclosure.scad>
include <../minka_stack.scad>
dz = 1; target = "tray";
module jack() translate([0, 0, seat_z() + dz]) { cx([sma_tip_x, sma_y, sma_zc], sma_thread_d, sma_flange_x - sma_tip_x, 0, 0); antenna(0); }
module path() translate([0, 0, seat_z() + dz]) cx([sma_tip_x, sma_y, sma_zc], sma_thread_d, sma_flange_x - sma_tip_x, 0, 80);
if (target == "tray") intersection() { tray(0); union() { jack(); path(); } }
else intersection() { lid(); jack(); }
