// ===== Headphone hook (dovetail-foot accessory) =====
// Slides into the front rail (tslot-rail.scad). Demonstrates the accessory
// pattern: a male dovetail foot + a base flange that rests on the rail top to
// resist the forward tipping moment of a hung headset. Swap the part above the
// flange to make a pen cup, phone/watch dock, controller cradle, etc.
//
// Print orientation: lay it on its BACK (post face on the bed). The crossbar
// then prints as a bridge/overhang near the top — light support or a steep
// chamfer handles it. Do NOT print foot-down (crossbar would need a tower).

// ---- Dovetail (KEEP IN SYNC with tslot-rail.scad) ----
dt_throat   = 12;
dt_base     = 18;
dt_depth    = 8;
dt_clear    = 0.35;   // per-side slide clearance (0.4mm nozzle); 0.5 for 0.6mm
foot_len    = 45;     // slide engagement length
rail_width  = 28;     // = dt_base + 2*wall from the rail; foot/flange centre on this

// ---- Base flange (anti-tip; rests on the rail top surface) ----
flange_t    = 4;
flange_len  = 50;     // along the rail (X)

// ---- Post ----
post_h      = 62;     // height from flange top to the crossbar centre
post_x      = 26;     // along rail
post_y      = 18;     // front-back

// ---- Crossbar (the headband sits over this) ----
bar_dia     = 18;
bar_len     = 100;    // front-back span the headband drapes across
bar_forward = 14;     // push the bar forward of the post so cups clear the rail

$fn = 96;

// --- Derived ---
cy = rail_width / 2;                 // centre line, front-back
echo("Hook bounding (X x Y x Z):",
     max(flange_len, post_x, bar_dia),
     max(rail_width, bar_len),
     dt_depth + flange_t + post_h + bar_dia/2);

// Male dovetail: throat at top, base at bottom, shrunk by clearance all round.
module dovetail_foot() {
    hull() {
        translate([0, cy - (dt_base - 2*dt_clear)/2, 0])
            cube([foot_len, dt_base - 2*dt_clear, 0.1]);
        translate([0, cy - (dt_throat - 2*dt_clear)/2, dt_depth - 0.1])
            cube([foot_len, dt_throat - 2*dt_clear, 0.1]);
    }
}

module headphone_hook() {
    union() {
        // foot in the groove
        translate([(flange_len - foot_len)/2, 0, 0]) dovetail_foot();

        // base flange resting on the rail top (Z = dt_depth)
        translate([0, cy - rail_width/2, dt_depth])
            cube([flange_len, rail_width, flange_t]);

        // post
        translate([(flange_len - post_x)/2, cy - post_y/2, dt_depth + flange_t])
            cube([post_x, post_y, post_h]);

        // crossbar: a rounded horizontal bar the headband rests on
        bar_z = dt_depth + flange_t + post_h;
        translate([flange_len/2 + bar_forward, cy, bar_z])
            rotate([90, 0, 0])
                hull() {
                    cylinder(h = bar_len, d = bar_dia, center = true);
                    // gentle taper to rounded ends
                    for (s = [-1, 1])
                        translate([0, 0, s * bar_len/2])
                            sphere(d = bar_dia);
                }

        // web tying the bar back to the post (keeps the load path short)
        bar_z2 = dt_depth + flange_t + post_h;
        hull() {
            translate([flange_len/2, cy - post_y/2, bar_z2 - 18])
                cube([post_x*0.4, post_y, 0.1]);
            translate([flange_len/2 + bar_forward, cy - bar_dia/2, bar_z2 - bar_dia/2])
                cube([0.1, bar_dia, 0.1]);
        }
    }
}

headphone_hook();
