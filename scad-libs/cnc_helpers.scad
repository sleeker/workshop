// ============================================================================
// workshop/scad-libs/cnc_helpers.scad
// CNC router endmill constants, dogbone/T-bone inside-corner reliefs, and
// 2D/3D dual-mode sheet extrusion helpers for the LowRider v4 CNC.
// Usage:
//   include <../workshop/scad-libs/cnc_helpers.scad> // for bit constants + modules
//   use <../workshop/scad-libs/cnc_helpers.scad>     // for modules/functions only
// ============================================================================

ENDMILL_1_8_IN = 3.175; // 1/8 inch endmill (mm)
ENDMILL_1_4_IN = 6.35;  // 1/4 inch endmill (mm)
ENDMILL_6MM    = 6.00;  // 6 mm metric endmill (mm)
ENDMILL_8MM    = 8.00;  // 8 mm metric endmill (mm)

// Relief circle radius slightly oversized (8% default) so CAM toolpaths always
// enter the corner relief cleanly instead of skipping a zero-tolerance tangent.
function dogbone_radius(tool_dia = ENDMILL_1_4_IN, oversize = 1.08) =
    (tool_dia * oversize) / 2;

// 2D rectangle (mortise or through-pocket) with diagonal dogbone corner reliefs.
// corners = [bottom_left, bottom_right, top_right, top_left]
module dogbone_rect_2d(
    size = [80, 18],
    tool_dia = ENDMILL_1_4_IN,
    corners = [true, true, true, true],
    center = false,
    $fn = 28
) {
    w = size[0];
    h = size[1];
    r = dogbone_radius(tool_dia);
    inset = r / sqrt(2);

    ox = center ? -w / 2 : 0;
    oy = center ? -h / 2 : 0;

    translate([ox, oy]) {
        square([w, h]);
        if (corners[0]) translate([inset, inset])         circle(r = r);
        if (corners[1]) translate([w - inset, inset])     circle(r = r);
        if (corners[2]) translate([w - inset, h - inset]) circle(r = r);
        if (corners[3]) translate([inset, h - inset])     circle(r = r);
    }
}

// 2D edge notch / finger-joint slot opening at Y = 0 and extending +depth in +Y,
// centered on X = 0, with T-bone reliefs along X at the bottom corners (Y = depth).
module tbone_edge_slot_2d(
    width = 18.2,
    depth = 18.0,
    tool_dia = ENDMILL_1_4_IN,
    overcut = 0.5,
    $fn = 28
) {
    r = dogbone_radius(tool_dia);
    translate([-width / 2, -overcut])
        square([width, depth + overcut]);
    translate([-width / 2, depth - r])
        circle(r = r);
    translate([width / 2, depth - r])
        circle(r = r);
}

// Wraps 2D panel geometry so the exact same .scad file can:
//  - preview/export 3D assemblies & STL when export_2d = false
//  - export clean 1:1 mm DXF/SVG when called with -D export_2d=true
module sheet_panel_extrude(thickness = 18.0, export_2d = false) {
    if (export_2d) {
        children();
    } else {
        linear_extrude(height = thickness, convexity = 10)
            children();
    }
}
