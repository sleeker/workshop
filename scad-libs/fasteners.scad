// ============================================================================
// workshop/scad-libs/fasteners.scad
// Metric bolts, counterbores, hex nut traps, heat-set insert bosses, and
// 2020 aluminum extrusion clearances calibrated for Bambu Lab A1 & CNC builds.
// Usage:
//   use <../workshop/scad-libs/fasteners.scad>
// ============================================================================

// Metric socket-head cap screw (DIN 912 / ISO 4762) + hex nut (ISO 4032) + heat-set table:
// [nominal_m, close_hole, std_hole, loose_hole, shcs_head_d, shcs_head_h, nut_af, nut_h, insert_hole_d, insert_boss_od]
function _metric_spec(m) =
    (m == 2)   ? [2.0, 2.20, 2.40, 2.60,  3.8, 2.0,  4.0, 1.6, 3.2,  6.5] :
    (m == 2.5) ? [2.5, 2.75, 2.90, 3.10,  4.5, 2.5,  5.0, 2.0, 3.6,  7.0] :
    (m == 3)   ? [3.0, 3.25, 3.40, 3.60,  5.5, 3.0,  5.5, 2.4, 4.0,  8.0] :
    (m == 4)   ? [4.0, 4.30, 4.50, 4.80,  7.0, 4.0,  7.0, 3.2, 5.6, 10.0] :
    (m == 5)   ? [5.0, 5.30, 5.50, 5.80,  8.5, 5.0,  8.0, 4.7, 6.4, 11.5] :
    (m == 6)   ? [6.0, 6.40, 6.60, 7.00, 10.0, 6.0, 10.0, 5.2, 8.0, 14.0] :
    (m == 8)   ? [8.0, 8.40, 8.60, 9.00, 13.0, 8.0, 13.0, 6.8, 9.6, 16.5] :
    assert(false, str("Unsupported metric fastener size M", m));

function metric_hole_dia(m = 3, fit = "standard") =
    let(s = _metric_spec(m))
    (fit == "close") ? s[1] :
    (fit == "loose") ? s[3] : s[2];

function metric_head_dia(m = 3, clearance = 0.5) = _metric_spec(m)[4] + clearance;
function metric_head_height(m = 3)               = _metric_spec(m)[5];
function metric_nut_af(m = 3, clearance = 0.25)  = _metric_spec(m)[6] + clearance;
function metric_nut_height(m = 3)                = _metric_spec(m)[7];
function heatset_hole_dia(m = 3)                 = _metric_spec(m)[8];
function heatset_boss_od(m = 3)                  = _metric_spec(m)[9];

// Negative volume: metric through-bolt clearance hole along +Z.
module bolt_clearance_hole(m = 3, length = 20, fit = "standard", $fn = 36) {
    d = metric_hole_dia(m, fit);
    translate([0, 0, -0.05])
        cylinder(d = d, h = length + 0.1);
}

// Negative volume: socket-head counterbore hole (head at Z = 0..head_depth, shaft upward).
// Set print_bridge = true when printing upside down on Bambu Lab A1 to leave a single
// 0.20 mm sacrificial bridge layer at the counterbore step (zero slicer supports needed).
module counterbore_hole(
    m = 3,
    length = 20,
    head_depth = undef,
    fit = "standard",
    print_bridge = false,
    layer_h = 0.20,
    $fn = 36
) {
    hd = is_undef(head_depth) ? metric_head_height(m) + 0.4 : head_depth;
    head_d = metric_head_dia(m);
    shaft_d = metric_hole_dia(m, fit);

    translate([0, 0, -0.05])
        cylinder(d = head_d, h = hd + 0.05);

    bridge_offset = print_bridge ? layer_h : 0;
    translate([0, 0, hd + bridge_offset - 0.01])
        cylinder(d = shaft_d, h = max(0.1, length - hd - bridge_offset + 0.06));
}

// Negative volume: hexagonal nut trap (across-flats converted to circumscribed cylinder $fn = 6).
module hex_nut_trap(m = 3, depth = undef, clearance = 0.25) {
    af = metric_nut_af(m, clearance);
    circum_d = af / cos(30);
    h = is_undef(depth) ? metric_nut_height(m) + 0.4 : depth;
    translate([0, 0, -0.05])
        cylinder(d = circum_d, h = h + 0.05, $fn = 6);
}

// Negative volume: brass heat-set insert bore with slight top chamfer lead-in (at Z = height).
module heatset_insert_hole(m = 3, depth = 6.0, chamfer = 0.6, $fn = 36) {
    d = heatset_hole_dia(m);
    translate([0, 0, -depth])
        cylinder(d = d, h = depth + 0.05);
    translate([0, 0, -chamfer])
        cylinder(d1 = d, d2 = d + 2 * chamfer, h = chamfer + 0.05);
}

// Positive + negative boss: ready-to-union heat-set insert standoff on Z = 0.
module heatset_insert_boss(m = 3, height = 8.0, insert_depth = 6.0, od = undef, $fn = 40) {
    boss_d = is_undef(od) ? heatset_boss_od(m) : od;
    difference() {
        cylinder(d = boss_d, h = height);
        translate([0, 0, height])
            heatset_insert_hole(m = m, depth = min(insert_depth, height - 1.2));
    }
}

// Negative/keepout volume for a 2020 aluminum extrusion profile (centered in XY, along +Z).
module profile_2020_clearance(length = 50, clearance = 0.25) {
    w = 20 + 2 * clearance;
    translate([-w / 2, -w / 2, 0])
        cube([w, w, length]);
}
