// Fit checks: render one of these and measure its volume; anything but 0 is
// The tray is checked as it should print (tray(0)): see print_grow.
// a collision. infl grows every stack part (clearance margin).
use <../minka_rf_enclosure.scad>
check = "seated_tray"; // [seated_tray, seated_lid, press, drop_in, antenna_tray, antenna_lid]
infl = 0;
// lifted by infl so the Mini32 resting on its pads (by design) isn't counted
z = seat_z() + infl;
if (check == "seated_tray") intersection() { tray(0); translate([0, 0, z]) stack(infl); }
// the lid without its hold-down posts: those press on the OLED shield on purpose
else if (check == "seated_lid") intersection() { lid(false); translate([0, 0, z]) stack(infl); }
// the hold-down posts alone, against the stack as modelled: they reach press_extra into it
else if (check == "press") intersection() { lid(); translate([0, 0, seat_z() + 0.3]) stack(0); }
// the stack's path from 80 mm above down to its seat, without the antenna
else if (check == "drop_in") intersection() { tray(0); translate([0, 0, z]) stack(infl, 80); }
else if (check == "antenna_tray") intersection() { tray(0); translate([0, 0, z]) antenna(infl); }
else if (check == "antenna_lid") intersection() { lid(); translate([0, 0, z]) antenna(infl); }
