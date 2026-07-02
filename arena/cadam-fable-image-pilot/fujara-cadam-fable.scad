/* Fujara — Slovak overtone fipple flute (study model)
   Three distinct bodies: main bore tube, side air-delivery tube, bridge/flue block.
   Flue geometry is a placeholder for later measurement. */

$fn = 64;

/* [Main Bore] */
// Overall length of the main bore tube
bore_length_mm = 1551;        // [800:1:2000]
// Inner diameter of the main bore
bore_id_mm = 31.75;           // [20:0.25:50]
// Uniform wall thickness of both tubes
wall_mm = 6;                  // [3:0.5:10]

/* [Finger Holes] */
// Hole 1 position as fraction of bore length from the top
hole_1_fraction = 0.68;       // [0.5:0.01:0.95]
// Hole 2 position as fraction of bore length from the top
hole_2_fraction = 0.73;       // [0.5:0.01:0.95]
// Hole 3 position as fraction of bore length from the top
hole_3_fraction = 0.83;       // [0.5:0.01:0.95]
// Finger hole diameter
finger_hole_diameter_mm = 11; // [6:0.5:16]

/* [Side Air Tube] */
// Length of the side air-delivery tube (runs along upper half)
side_tube_length_mm = 775;    // [300:5:1200]
// Inner diameter of the side air tube
side_tube_id_mm = 12;         // [6:0.5:20]
// Gap between main bore and side tube outer walls
tube_gap_mm = 4;              // [0:0.5:15]

/* [Labium Window (placeholder)] */
// Window width (across the tube)
labium_window_width_mm = 12;  // [6:0.5:20]
// Window height (along the tube axis)
labium_window_height_mm = 10; // [5:0.5:25]
// Distance from top of bore to window center
labium_window_from_top_mm = 45; // [20:1:120]

/* [Bridge / Flue Block (placeholder)] */
// Height of the bridge block at the top
bridge_block_height_mm = 30;  // [15:1:60]
// Flue channel width
flue_width_mm = 9;            // [4:0.5:16]
// Flue channel height
flue_height_mm = 2.5;         // [1:0.25:5]
// Flue channel depth below the top end
flue_below_top_mm = 12;       // [5:1:25]

/* [Colors] */
main_tube_color = "DarkSlateGray";
side_tube_color = "ForestGreen";
bridge_block_color = "Peru";

/* ---------- Derived dimensions ---------- */
bore_od = bore_id_mm + 2 * wall_mm;
side_od = side_tube_id_mm + 2 * wall_mm;
side_center_x = bore_od / 2 + tube_gap_mm + side_od / 2;
side_bottom_z = bore_length_mm - side_tube_length_mm;
window_center_z = bore_length_mm - labium_window_from_top_mm;
flue_z = bore_length_mm - flue_below_top_mm;

/* ---------- Shared cut geometry ---------- */
module flue_channel_cut() {
    // Horizontal placeholder flue from side tube bore into main bore near the top
    translate([0, -flue_width_mm / 2, flue_z - flue_height_mm / 2])
        cube([side_center_x + side_tube_id_mm / 2, flue_width_mm, flue_height_mm]);
}

module labium_window_cut() {
    translate([bore_id_mm / 2 - 1,
               -labium_window_width_mm / 2,
               window_center_z - labium_window_height_mm / 2])
        cube([wall_mm + 3, labium_window_width_mm, labium_window_height_mm]);
}

module finger_hole_cut(fraction_from_top) {
    translate([0, 0, bore_length_mm * (1 - fraction_from_top)])
        rotate([0, 90, 0])
            cylinder(h = bore_od, d = finger_hole_diameter_mm);
}

/* ---------- Bodies ---------- */
module main_bore_tube() {
    color(main_tube_color)
    difference() {
        cylinder(h = bore_length_mm, d = bore_od);
        translate([0, 0, -1])
            cylinder(h = bore_length_mm + 2, d = bore_id_mm);
        finger_hole_cut(hole_1_fraction);
        finger_hole_cut(hole_2_fraction);
        finger_hole_cut(hole_3_fraction);
        labium_window_cut();
        flue_channel_cut();
    }
}

module side_air_tube() {
    color(side_tube_color)
    difference() {
        translate([side_center_x, 0, side_bottom_z])
            cylinder(h = side_tube_length_mm, d = side_od);
        translate([side_center_x, 0, side_bottom_z - 1])
            cylinder(h = side_tube_length_mm + 2, d = side_tube_id_mm);
        flue_channel_cut();
    }
}

module bridge_flue_block() {
    color(bridge_block_color)
    difference() {
        // Block spanning between the two tubes at the top
        translate([bore_od / 2 - 2,
                   -side_od / 2,
                   bore_length_mm - bridge_block_height_mm])
            cube([side_center_x + side_od / 2 - (bore_od / 2 - 2),
                  side_od,
                  bridge_block_height_mm]);
        // Hug the tube walls (slight overlap kept for a printable joint)
        translate([0, 0, bore_length_mm - bridge_block_height_mm - 1])
            cylinder(h = bridge_block_height_mm + 2, d = bore_od - 0.6);
        translate([side_center_x, 0, bore_length_mm - bridge_block_height_mm - 1])
            cylinder(h = bridge_block_height_mm + 2, d = side_od - 0.6);
        flue_channel_cut();
    }
}

/* ---------- Assembly ---------- */
main_bore_tube();
side_air_tube();
bridge_flue_block();

