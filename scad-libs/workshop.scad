// ============================================================================
// workshop/scad-libs/workshop.scad
// Machine envelope constants & verification helpers for Bambu Lab A1 and
// V1 Engineering LowRider v4 CNC (1200 x 2400 mm).
// Usage:
//   include <../workshop/scad-libs/workshop.scad>
// ============================================================================

// --- Bambu Lab A1 (FDM 3D Printer) ---
BAMBU_A1_ENVELOPE       = [256, 256, 256]; // [X, Y, Z] mm
BAMBU_A1_NOZZLE_DEFAULT = 0.4;             // mm
BAMBU_A1_LAYER_DEFAULT  = 0.20;            // mm

// --- V1 Engineering LowRider v4 CNC ---
LOWRIDER_V4_ENVELOPE    = [1200, 2400, 80]; // [X, Y, Z] mm
LOWRIDER_V4_MARGIN      = 15;               // Recommended perimeter margin (mm)
LOWRIDER_V4_SAFE_SHEET  = [
    LOWRIDER_V4_ENVELOPE[0] - 2 * LOWRIDER_V4_MARGIN,
    LOWRIDER_V4_ENVELOPE[1] - 2 * LOWRIDER_V4_MARGIN
]; // [1170, 2370] mm

// Returns true if [dx, dy, dz] fits inside envelope [ex, ey, ez]
// (allows 90-degree XY rotation on the print bed or CNC table).
function fits_envelope(part_dims, envelope) =
    (part_dims[0] > 0 && part_dims[1] > 0 && part_dims[2] > 0) &&
    (part_dims[2] <= envelope[2]) &&
    (
        (part_dims[0] <= envelope[0] && part_dims[1] <= envelope[1]) ||
        (part_dims[1] <= envelope[0] && part_dims[0] <= envelope[1])
    );

// Assert that a 3D-printed part fits on the Bambu Lab A1 bed.
module assert_fits_bambu_a1(part_dims, label = "3D printed part") {
    assert(
        fits_envelope(part_dims, BAMBU_A1_ENVELOPE),
        str("[WORKSHOP ERROR] ", label, " ", part_dims,
            " mm exceeds Bambu Lab A1 build volume ", BAMBU_A1_ENVELOPE, " mm!")
    );
}

// Assert that a CNC panel or nested sheet layout fits on the LowRider v4 CNC.
module assert_fits_lowrider_v4(part_dims, label = "CNC panel", enforce_margin = false) {
    limit = enforce_margin
        ? [LOWRIDER_V4_SAFE_SHEET[0], LOWRIDER_V4_SAFE_SHEET[1], LOWRIDER_V4_ENVELOPE[2]]
        : LOWRIDER_V4_ENVELOPE;
    assert(
        fits_envelope(part_dims, limit),
        str("[WORKSHOP ERROR] ", label, " ", part_dims,
            " mm exceeds LowRider v4 CNC envelope ", limit, " mm!")
    );
}

// Transparent visual reference for the Bambu Lab A1 build plate (centered at XY origin).
module ghost_bambu_a1_bed() {
    %translate([-BAMBU_A1_ENVELOPE[0] / 2, -BAMBU_A1_ENVELOPE[1] / 2, -1])
        cube([BAMBU_A1_ENVELOPE[0], BAMBU_A1_ENVELOPE[1], 1]);
}

// Transparent visual reference for a LowRider v4 full sheet (origin at [0, 0, 0]).
module ghost_lowrider_sheet(sheet = [1200, 2400], thickness = 18) {
    %cube([sheet[0], sheet[1], thickness]);
}
