// ===== Desk-riser shelf cleat bracket =====
// Screws to the INNER FACE of a walnut leg and carries a rigid spanning board.
// One bracket per leg (two per bay). The board (user-supplied: ply / acrylic /
// walnut offcut) does the spanning so PETG is never asked to bridge 300-650mm.
//
// Why a board, not a printed shelf:
//   - X1C bed is 256mm; both bays (337 / 645) exceed it -> can't print in one piece.
//   - PETG creeps under sustained load; a long printed span sags over weeks.
//   - The bracket only ever sees a short cantilever, carried by the diagonal web
//     in COMPRESSION -> the strong direction for FDM parts.

// ---- Walnut leg (the thing we screw into) ----
leg_thickness   = 20;     // board thickness = max screw penetration available
leg_face_depth  = 100;    // front-back width of the inner leg face

// ---- Mounting plate (sits flat on the leg face) ----
plate_thick     = 6;      // standoff of board face from leg face
plate_height     = 90;    // vertical extent on the leg (room for 2 screw rows + web)
plate_depth     = 90;     // front-back; keep < leg_face_depth

// ---- Ledge (horizontal arm the board rests on, at the TOP of the plate) ----
ledge_len       = 50;     // how far the board overlaps onto the bracket
ledge_thick     = 10;     // thickness of the support arm

// ---- Leg screws (horizontal, into the walnut face) ----
leg_screw_dia   = 4.5;    // #8 wood-screw shank clearance
leg_cs_dia      = 9.0;    // countersunk head dia
leg_cs_depth    = 2.6;    // countersink cone depth
leg_screw_y     = [22, 68];   // front-back positions on the plate
leg_screw_z     = [25, 65];   // heights up the plate

// ---- Board fixing screws (vertical, up through the ledge into the board) ----
board_screw_dia = 3.5;    // #6 wood-screw shank clearance
board_cbore_dia = 7.0;    // counterbore so head sits below the ledge underside
board_cbore_h   = 3.0;
board_screw_y   = [25, 65];

// ---- Detail ----
fillet_r        = 6;      // fillet at the plate/ledge inner corner (stress relief)
chamfer         = 1;
$fn = 96;

// --- Derived ---
total_len   = plate_thick + ledge_len;          // overall X footprint
shelf_top_z = plate_height;                      // board rests at this Z
web_top_z   = plate_height - ledge_thick;        // ledge underside
echo("Bracket footprint (X x Y x Z):", total_len, plate_depth, plate_height);
echo("Board rests at height Z =", shelf_top_z);
echo("Fits 256mm bed:", (total_len <= 256) && (plate_depth <= 256) && (plate_height <= 256));

// 2D side profile (XZ): mounting plate + top ledge + full diagonal web.
// Printing the part on this side face puts every load-path fibre IN-plane.
module bracket_profile() {
    union() {
        // vertical mounting plate
        square([plate_thick, plate_height]);
        // horizontal ledge at the top
        translate([0, web_top_z])
            square([total_len, ledge_thick]);
        // diagonal web: bottom-front of plate up to the ledge tip (compression brace)
        polygon([[plate_thick, 0],
                 [total_len,   web_top_z],
                 [plate_thick, web_top_z]]);
        // inner-corner fillet
        translate([plate_thick, web_top_z])
            difference() {
                translate([-0.01, -fillet_r]) square([fillet_r + 0.01, fillet_r + 0.01]);
                translate([fillet_r, -fillet_r]) circle(r = fillet_r);
            }
    }
}

module cleat_bracket() {
    difference() {
        // solid body
        rotate([90, 0, 0])
            translate([0, 0, -plate_depth])
                linear_extrude(plate_depth)
                    bracket_profile();

        // --- horizontal leg screws (driven from the bay side, head countersunk) ---
        for (yy = leg_screw_y, zz = leg_screw_z) {
            translate([0, yy, zz]) rotate([0, 90, 0]) {
                // shank: all the way through the plate and a touch into the leg
                translate([0, 0, -leg_thickness])
                    cylinder(h = leg_thickness + plate_thick + 0.2, d = leg_screw_dia);
                // countersink at the bay-side face (X = plate_thick)
                translate([0, 0, plate_thick - leg_cs_depth + 0.01])
                    cylinder(h = leg_cs_depth + 0.02,
                             d1 = leg_screw_dia, d2 = leg_cs_dia);
            }
        }

        // --- vertical board-fixing screws up through the ledge ---
        for (yy = board_screw_y) {
            translate([plate_thick + ledge_len/2, yy, 0]) {
                translate([0, 0, web_top_z - 0.1])
                    cylinder(h = ledge_thick + 0.2, d = board_screw_dia);
                // counterbore from the ledge underside
                translate([0, 0, web_top_z - 0.01])
                    cylinder(h = board_cbore_h, d = board_cbore_dia);
            }
        }
    }
}

cleat_bracket();
