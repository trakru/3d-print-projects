// ===== Desk-riser front rail (dovetail track) =====
// Screws flat onto the TOP of the spanning board near its front edge and
// presents an upward-facing dovetail groove. Accessories (headphone hook,
// pen cup, phone/watch dock) print a matching male foot and slide in from the
// end. Recreates the "groove" look from the inspiration piece, but as a
// removable, reconfigurable track instead of fixed wooden dowels.
//
// Print one segment per <= ~250mm of front edge and butt them end-to-end.
// Recommended print orientation: ON ITS SIDE (groove facing sideways) so the
// undercut faces print without support.

// ---- Segment ----
rail_len        = 200;    // <= 256 bed; tile multiple segments along the edge
wall            = 5;      // groove wall thickness
floor_t         = 5;      // material under the groove (takes the mount screws)

// ---- Dovetail groove (KEEP IN SYNC with the accessory foot files) ----
dt_throat       = 12;     // opening width at the top
dt_base         = 18;     // width at the bottom of the groove (the undercut)
dt_depth        = 8;      // groove depth

// ---- Mount screws (vertical, down into the board) ----
mount_screw_dia = 3.5;    // #6 wood-screw shank clearance
mount_cbore_dia = 7.0;    // counterbore so the head sits flush in the groove floor
mount_cbore_h   = 2.0;
mount_screw_x   = [40, 160];   // along the segment

$fn = 64;

// --- Derived ---
rail_width  = dt_base + 2 * wall;       // front-back footprint
rail_height = dt_depth + floor_t;       // overall height
echo("Rail segment (X x Y x Z):", rail_len, rail_width, rail_height);
echo("Fits 256mm bed:", rail_len <= 256);

// Dovetail groove solid: wider at the bottom than the top (the undercut that
// captures the foot). Built as the hull of a narrow top slice and a wide
// bottom slice so it extrudes cleanly along the full length.
module dovetail_cut(len, throat, base, depth, top_z) {
    hull() {
        translate([-1, (rail_width - throat)/2, top_z - 0.1])
            cube([len + 2, throat, 1]);
        translate([-1, (rail_width - base)/2, top_z - depth])
            cube([len + 2, base, 0.1]);
    }
}

module tslot_rail() {
    difference() {
        cube([rail_len, rail_width, rail_height]);
        dovetail_cut(rail_len, dt_throat, dt_base, dt_depth, rail_height);

        // mount screws down through the floor, heads recessed into the groove floor
        for (xx = mount_screw_x) {
            translate([xx, rail_width/2, -0.1])
                cylinder(h = floor_t + 0.2, d = mount_screw_dia);
            translate([xx, rail_width/2, rail_height - dt_depth - mount_cbore_h])
                cylinder(h = mount_cbore_h + 0.02, d = mount_cbore_dia);
        }
    }
}

tslot_rail();
